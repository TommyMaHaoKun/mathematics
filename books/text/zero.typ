#import "../press.typ": *
#show: course.with("zero", 5, 8, [How can an empty basket, the start of a race and the number 105 all need the same mark?])
#start[You can count a short row of things. Read together. Bring a pencil, a sheet of paper and ten big cards you can slide around.][Use zero for an empty count, a starting place and an empty place in a number. Find out when zero changes an answer.]
#import "../harbor.typ": *
#let tray(items, w: 144pt) = block(width:w, height:62pt, inset: 5pt, stroke: 1pt+muted, radius:14pt,
  align(center+horizon, if items.len()>0 {row(items,size:34pt)} else {none}))

= What is on the tray?

Here are two trays from the market stall. Point to every apple on the first tray. Then try the other tray.

#plate[#pair(tray(("apple","apple")),tray(()))][Two trays waiting for a count]

The first has two apples. On the next tray there is no apple to tap. Do we leave the answer out?

#worked[A number for none][
  Mina writes *0* on the list beside the empty tray. Say *zero*. Zero tells us exactly how many apples she found.
  #align(center)[#text(size:46pt,fill:accent)[0]]
]

Make a large loop in the air with your finger. Draw the loop on paper. Close it at the top. You have written a zero.

#pagebreak(weak:true)
== Count one kind at a time

#plate[#tray(("pear","pear","pear"),w:212pt)][Three pears for sale]

How many pears are on this tray? How many apples? The tray can hold three pears and zero apples at the same time.

#idea[Finish the question][Say what you are counting. “How many apples?” and “How many pieces of fruit?” can have different answers.]

#practice[
+ Count the apples on the pear tray. Write your answer.
+ How many boats are on the same tray? Explain your answer.
+ Draw a box with zero stars and two circles inside it. Is your box empty?
+ A shop has three empty baskets. How many baskets are there? How many pears are in the baskets?
][
+ Zero apples. Write 0. Each piece of fruit there is a pear.
+ Zero boats. None of the things in the tray is a boat.
+ Draw two circles and leave out the stars. The box has zero stars, but the circles are in it.
+ Three baskets. The baskets are empty, so altogether they hold zero pears.
]

= A cover on the box

Mina knows how many apples are in two of these boxes. Which two?

#plate[
 #grid(columns:3,gutter:13pt,
  tray(("apple",),w:96pt),tray((),w:96pt),
  block(width:96pt,height:62pt,radius:14pt,fill:muted,inset:7pt,align(center+horizon,text(fill:white)[Lid])))
][You can see inside the first two boxes.]

One apple is in the first box. No apple is in the second. The last box has a lid. You cannot see inside.

#worked[What should we write?][
  #align(center)[#grid(columns:(96pt,96pt,96pt), column-gutter:13pt, align:center+horizon, ..(1,0,"?").map(n=>badge(n,size:39pt)))]
  The question mark says, “Find out.” A zero would say, “I checked. There are none.”
]

#pagebreak(weak:true)
== Test two guesses

Put a sheet of paper on your table. Imagine it is the lid. Ask a partner to hide some paper cards under it. Your partner can choose to hide none.

Before you lift the sheet, say whether you know the count. Now lift it and write what you see.

#idea[An empty record][If you find no cards, write zero. A blank space might mean you forgot to look.]

#practice[
+ The lid comes off. You find two apples. Can zero go in your record?
+ Bo counts apples in an open box. He writes 0. Ana has yet to look inside her box. Should they use the same mark?
+ A chart reads “Monday 3, Tuesday 0, Wednesday ?” for boats that came in. When did no boats arrive for sure?
+ Could Wednesday have a count of zero when you check? What else could happen?
][
+ No. Two apples need the number 2. A zero would mean the box holds no apples.
+ No. Bo checked. Ana still needs to look. She can use a question mark for now.
+ Tuesday. The zero records what someone saw. Wednesday’s count is still unknown.
+ Yes. The count could be zero, one, two or any other whole number. The question mark does not tell us which.
]

= The last bird flies away

Point to a bird. Imagine it flying out of sight. Each time a bird leaves, read the next row.

#plate[
 #table(columns:(auto,auto),align:(center,left),inset:5pt,
    [3],tray(("bird","bird","bird")), [2],tray(("bird","bird")), [1],tray(("bird",)), [0],tray(()))
][Start with three. End with an empty perch.]

Use three fingers for the birds. Fold down one at a time. Say “three, two, one, zero.” What is your hand doing when you say zero?

#pagebreak(weak:true)
== Walk the count backward

#plate[#track(range(6),dots:(0,3),width:82%)][Begin at 3 and step left until you reach 0.]

Touch 3. Hop back one place to 2. Hop to 1. Hop to 0. That is three hops in all.

#worked[All of them go][
  We can write $3 - 3 = 0$. The first three tells how many birds were sitting there. The next three tells how many flew away. Zero tells how many are left.
]

#practice[
+ Hold up two fingers. Fold one down and then the other. Say each count, including the last.
+ Four pears are in a bag. All four come out. How many are in the bag now?
+ Ana has five stars. She gives away four. Has she reached zero? How can she tell?
+ How many steps take you from 0 back to 3 on the path? What changed?
][
+ Two, one, zero. No finger stays up.
+ Zero. Every pear in the bag came out, so $4 - 4 = 0$.
+ One star is still there. She needs to give that last one away to reach zero.
+ Three steps. You go right this time. The length of the path stays the same.
]

= Nothing comes in

Bo is collecting shells. He finds three before lunch. He finds zero after lunch.

#plate[
  #pair(tray(("shell","shell","shell")),tray(()))
][Before lunch and after lunch]

Slide the shells onto one big tray. How many will be on it?

#worked[Add the two finds][
  Start with three shells. Put in the shells from the second tray. Your hand moves no shells. You still have three.
  $ 3 + 0 = 3 $
]

What if Bo went to the empty beach first? Slide the shells from the full tray in last. Now $0 + 3 = 3$ too.

#pagebreak(weak:true)
== Nothing goes out

Put six cards on your table. Take away zero cards. Point to the cards that stay. All six stay.

#plate[#track(range(8),dots:(6,))][A jump of zero leaves you where you started.]

#idea[Watch what moves][Adding zero brings nothing new. Taking away zero removes nothing. If you take away *all six* cards, you have zero left.]

#practice[
+ You have five cards. Add zero. How many do you have?
+ Find $4 - 0$ and $4 - 4$. Use the cards to show how the stories differ.
+ What goes in the empty place in $2 + square = 2$? How can you check?
+ Start at zero. Add zero and then take away zero. Where do you finish?
][
+ Five. You keep the five and add no new cards.
+ $4 - 0 = 4$ because no card leaves. $4 - 4 = 0$ because every card leaves.
+ Zero. Two cards are already enough. Any extra card would give you more than two.
+ Zero. You began with none and nothing changed.
]

= Empty bags

Four customers come to the market. Each has a bag. Each bag holds two pears.

#plate[#grid(columns:4,gutter:7pt,..range(4).map(i=>tray(("pear","pear"),w:84pt)))][Count the pears in pairs.]

Each customer takes out one pear to eat. Look at the new count.

#plate[#grid(columns:4,gutter:7pt,..range(4).map(i=>tray(("pear",),w:84pt)))][Four bags with one pear each]

Now each customer takes out the last pear. How many pears stay in the bags?

#plate[#grid(columns:4,gutter:7pt,..range(4).map(i=>tray((),w:84pt)))][Four bags with zero pears each]

#pagebreak(weak:true)
== A zero in every bag

Count the bags. Four. Count the pears still in the bags. Zero. You can say “four groups of zero.” Read $times$ as “groups of” in the number story below.

#worked[Count what is inside][
  $ 4 times 0 = 0 $
  Four bags hold no pears each. No matter how many more empty bags arrive, there will be no pears inside them.
]

In a second story the shop has no bags at all. Each bag would have held four pears. There are zero bags to open. Zero groups of four also give zero pears, so $0 times 4 = 0$.

#practice[
+ How many pears were there in the four bags at the start?
+ What is the total in three bags with no pears in each? Count the bags too.
+ Five empty boats come in. How many passengers arrive in them?
+ Compare $5 + 0$ and $5 times 0$. Tell a bag story for each one.
][
+ Eight. Touch two pears four times. Count two, four, six, eight.
+ Zero pears, three bags. The number of bags does not tell you the number of pears in each.
+ Zero passengers. None of the boats brings even one passenger.
+ Five pears in one bag and none in another give five pears. Five bags each holding zero pears give zero pears.
]

= On the starting line

You are at the start of a race. How many steps have you taken in the race so far?

#plate[#track(range(8),dots:(0,))][The mark labeled 0 is the starting place.]

Move a paper square along this path. Put it on the 0. Wait for your partner to say “go.” Move one space. You land on 1.

#worked[Counting spaces][
  #align(center)[#track(range(8),dots:(0,1,2,3))]
  Step three times from the start. You touch four marks, counting the starting mark. You cross three spaces. That is why your number is 3.
]

Mina wants to know how far her toy boat can slide. She puts its nose beside 0. Why does that make the slide easy to read?

#pagebreak(weak:true)
== A different start

#plate[#track(range(3,10),dots:(0,4))][Start at 3 and stop at 7.]

A leaf covers the beginning of a ruler. Can you still find the length of a paper strip? Put one end at 3. The other end reaches 7. Count the spaces.

#idea[Two kinds of counting][A label tells where you are. Count the spaces between two places to find how far you moved.]

#practice[
+ Start on 0 and cross five spaces. Where do you land?
+ Start on 2 and cross five spaces to the right. Where do you land now?
+ How long is the strip from 3 to 7? Is it seven spaces long?
+ A toy rests on 6 and stays there. How many spaces did it move?
][
+ You land at 5. Starting at zero makes the number on the last mark equal to the number of steps.
+ You land at 7. Count 3, 4, 5, 6, 7 for the five steps.
+ Four spaces. The strip misses the first three spaces of a ruler that starts at zero.
+ Zero spaces. Its place is 6, but it has not moved.
]

= A place for the ones

Two friends are packing ten tickets. They fill a frame with five pockets on top and five below.

#plate[#ten(10,k:"ticket",size:38pt)][A full frame makes one group of ten.]

Write the number of full frames first and the number of loose tickets next.

#plate[
  #table(columns:2, [Full tens], [Loose ones], text(size:28pt)[1],text(size:28pt)[0])
][One ten and zero ones make 10.]

#worked[Keep the zero][
  One ticket is written 1. One whole frame of tickets is written 10. The zero lets the 1 sit in the tens place. Read the two marks together as “ten.”
]

#pagebreak(weak:true)
== Another full frame

#plate[
  #pair(ten(10,k:"dot",size:22pt),ten(10,k:"dot",size:22pt))
][Each dot stands for one ticket.]

There are two tens here. No loose tickets. That is twenty. Write 20. Bring three loose tickets and the new count is 23.

#plate[
  #table(columns:3,[Tens],[Ones],[Number], [2],[0],[20], [2],[3],[23])
][Cover the last column. Can you read each number?]

#practice[
+ Make 10 with cards. How many groups of ten do you have? How many loose ones?
+ Tell the difference between 2 tickets and 20 tickets.
+ One full frame and four loose tickets are on the table. What number do they make?
+ Your friend reads 30 as “three.” Use your hands to explain what the 3 counts.
][
+ One full ten. All ten cards belong to that group, so there are zero loose cards.
+ Two is two loose tickets. Twenty is two full tens. You would need eighteen more tickets to turn two into twenty.
+ Fourteen, written 14. The 1 counts tens and the 4 counts loose ones.
+ Hold up all ten fingers three times. The 3 in 30 counts three groups of ten. The 0 says no ones are left loose.
]

= The space in the middle

Ten full frames can sit on a big board. What would ten groups of ten make?

#plate[
  #grid(columns:2,gutter:4pt,..range(10).map(i=>box(stroke: .65pt+muted,inset:2.5pt,toys("dot",10,size:13pt,gap:1pt))))
][One small strip holds ten dots.]

Count one strip at a time. Ten, twenty, thirty, forty, fifty, sixty, seventy, eighty, ninety, one hundred.

#worked[A new place][
  Store ten strips as one board. Write *100*. That is one hundred, zero extra tens and zero loose ones. Both zeros tell us something.
]

#pagebreak(weak:true)
== Two labels to sort out

A box has one board of a hundred and five loose tickets. Another has one strip of ten and five loose tickets.

#plate[
  #table(columns:4, [Hundreds],[Tens],[Ones],[Label],
    [1],[0],[5],[105],
    [0],[1],[5],[15])
][Read each place before you read the label.]

In 105, the zero holds the tens place. If you rub it out, 15 says the 1 stands for ten. In the last row nobody needs to write a zero before the 1. It is still one ten.

#practice[
+ Which label means one hundred and five, 15 or 105?
+ What does the zero in 120 tell you?
+ Write one hundred and two with marks. In which place does zero go?
+ Which is bigger, 40 or 104? Explain without counting every ticket.
][
+ Write 105. The 1 belongs two places to the left of the ones, in the hundreds place.
+ There are no loose ones. There is one hundred and there are two extra tens.
+ Write 102. The zero sits between the 1 and the 2 because there are no extra tens.
+ 104 is bigger. It contains a whole hundred. Four tens make just forty, less than one hundred.
]

= Check the market stall

Mina has a price sign, a ruler, and a list of what is left. Find every zero on her table.

#plate[
  #table(columns:2,align:(left,center),[Tickets left],[20],[Free maps, price in coins],[0],[Apples left],[0],[Pears left],[?])
  #v(.8em)
  #track(range(7),dots:(0,))
][Four written zeros with different jobs]

Does a map cost anything? Do the zeros on the ruler and the ticket sign say that the stall has no tickets?

#worked[Read the whole line][
  The sign 20 means two tens and zero extra ones. The zero on the ruler marks the start. The price 0 means you pay no coins for a map. The apple tray is empty.
]

#pagebreak(weak:true)
== Open the last box

Now you can see the last box. Check the old list. Which mark should you change?

#plate[#tray(("pear","pear","pear","pear"),w:204pt)][The last box holds all the pears still for sale.]

A visitor asks for a map and all the pears. Bo gives away no tickets. Draw a new list for the end of the day.

#practice[
+ Why did the pear row need a question mark before the lid came off?
+ How many pears remain after the visitor leaves with them all? Write the number story.
+ How many tickets are left? Read the zero in the ticket number.
+ The map is four spaces wide on the ruler. One side is at 0. Where is the other? Give another pair of marks that would fit.
][
+ A lid hid the count. When it came off there were four pears. A question mark let us wait for evidence.
+ None. Four pears leave a group of four. Write $4 - 4 = 0$.
+ Twenty are left. No tickets went away. The zero in 20 says there are zero ones outside the two tens.
+ From 0 the map reaches 4. It can also reach from 1 to 5, or from 2 to 6. Every pair is four spaces apart.
]
