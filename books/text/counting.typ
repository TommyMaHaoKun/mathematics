#import "../press.typ": *
#show: course.with("counting", 4, 6, [Can you find out how many boats came home, even after they move?])
#start[Read together. You can point to a picture or tap beside it. Make twenty big paper squares to move as you count.][Count up to twenty things, find a way to check, and keep a record when the things you count go away.]
#import "../harbor.typ": *

= A boat comes home

Mina sits on the sea wall. Here comes a boat. Point to it. Say *one*.

#plate[#sign("boat", length: 72pt)][One boat]

Another boat comes in. Give each boat a tap. Say a word with each tap. “One, two.”

#plate[#toys("boat", 2, size: 57pt, gap: 15pt)][Two boats]

Now listen. “Toot! Toot! Toot!” How many boats can you find now?

#plate[#toys("boat", 3, size: 50pt, gap: 12pt)][Start at one end. Tap all the way across.]

#idea[One word for one tap][Say “one” on the first boat, “two” on the next boat and “three” on the last boat. Then stop.]

#pagebreak(weak: true)
== Count with your hands

Put three paper squares in a row. Slide one toward you. Say “one.” Slide the next. Say “two.” Slide the last. Say “three.”

#worked[A tap too many][
  Mina taps the first square twice. She says “one, two” but has moved just one square.

  She puts it back. This time she says a word only when a square moves. Now the taps and the words fit.
]

#plate[#toys("bird", 3, size: 43pt, gap: 32pt)][Try the same slow taps on the birds.]

#practice[
+ Hold up one finger. Find one beak in the picture. Touch it.
+ How many birds are on this page? Tap each one as you count.
+ Say “one, two.” Clap once for each word. How many claps did you make?
+ Make a row of two squares. What goes wrong if you say “one, two, three”?
][
+ Touch the pointed end of any one bird’s head. One touch picks out one beak.
+ Three. One tap on each bird takes three taps.
+ Two. The first clap goes with “one” and the next with “two.”
+ There are only two squares to move. The word “three” has no new square to go with it.
]

= The whole crew

A bird sits on each post. Count along the top row.

#plate[
  #toys("bird", 4, size: 46pt, gap: 18pt)
  #v(.3em)
  #grid(columns: 4, column-gutter: 18pt, ..range(1,5).map(n=>box(width:46pt,align(center,badge(n)))))
][One, two, three, four]

How many birds are there? Sweep your hand over the whole row and say *four birds*.

#worked[Which bird is four?][
  Mina’s last tap lands on the bird at the right. The word “four” tells her how many birds she touched in all. Hold up four fingers together.
]

One more bird lands on the wall. Say the count up to “five.”

#plate[#toys("bird", 5, size: 40pt, gap: 12pt)][The last word now is five.]

#pagebreak(weak: true)
== Match a mark to a number

Each number has a way to write it. Look at a mark on the left. Check the shells beside it.

#align(center)[
  #table(columns: (32pt, 179pt), align: (center, left), stroke: none, inset: 3pt,
    ..range(1,6).map(i=>(badge(i), toys("shell",i,size:29pt))).flatten())
]

#idea[How many?][Touch each thing once. The last number you say tells how many things are in the whole group.]

#practice[
+ Point to the row that has three shells. Trace the mark next to it in the air.
+ Hide one shell in the row of five. How many can you still see?
+ Make four boats out of paper squares. Does the word “four” tell about one boat or the whole crew?
+ Ask a friend to tap a table up to five times. Put down a square for each tap. How will you check?
][
+ The mark is 3. The row takes three touches.
+ Four. Tap the shells that are still in sight and stop after “four.”
+ The whole crew. Each of the four squares helped you reach the last word.
+ Count the squares. Ask your friend to repeat the taps and touch one square for each. You should run out of squares and taps together.
]

= Shells in the sand

The wind has blown the shells about. Where will you start?

#plate[
  #scatter(340,155,(("shell",9,13,.8,337),("shell",165,83,1.1,23),("shell",88,47,.8,11),("shell",266,16,1.05,17),("shell",35,99,.73,5)),
    background:"<path d='M7 42Q39 -1 147 15T323 26Q360 126 265 142T16 142Z' fill='#fcf2dc'/>",desc:"Five scattered seashells in a patch of sand")
][Plan a path before you count.]

Tap from the left edge to the right edge. Move up and down to catch each shell.

#worked[Keep a place][
  Mina puts one paper square just below each shell. She counts the squares as she moves them into a row. She gets five. She can check the row.
]

#plate[#toys("square",5, size:34pt)][One square stands for one shell.]

#pagebreak(weak: true)
== Around a rock

#plate[
  #scatter(300,139,(("shell",130,0,.71),("shell",212,36,.83,50),("shell",186,86,.79,100),("shell",69,85,.78,300),("shell",42,28,.88,330),("flag",96,3,.53)),
    background:"<ellipse cx='150' cy='71' rx='57' ry='26' fill='#bad0d4'/>",desc:"Five shells in a ring around a rock with a flag by the top shell")
][A little flag marks the start.]

Start at the shell by the flag. Count around the rock. When your finger gets back to the flag, stop before you tap that shell again.

#practice[
+ How many shells are around the rock?
+ Mina says “six.” She tapped the shell by the flag at the start and at the end. Which tap should she leave out?
+ Make a ring of four squares. Put a mark on one square. How can it help you?
+ Count the shells again, going the other way. What did you find?
][
+ Five. Tap the top shell and then the four others.
+ Leave out the last tap. The first tap already counted that shell.
+ Start there. On reaching the mark again, stop. There are four squares.
+ Five again. Both paths visit each shell once.
]

= A quick look

Sometimes you see a small group all at once. Look at the dots on the left. Close your eyes and show how many on your fingers. Try again with the dots on the right.

#plate[
  #pair(toys("dot",2,size:45pt),scatter(120,84,(("dot",42,1,.6),("dot",6,44,.6),("dot",78,44,.6)),width:125pt),gap:46pt)
][Check by tapping when you open your eyes.]

#worked[Two little pairs][
  #align(center)[#grid(columns:2,gutter:5pt,..range(4).map(i=>sign("dot",length:35pt)))]

  Mina sees two dots above two dots. Tap the top pair, “one, two,” and the next pair, “three, four.” The pairs help her see four.
]

Try making four with your fingers. Can you show two on each hand? Can you show all four on one hand?

#pagebreak(weak: true)
== Which picture moved?

#plate[
  #pair(
    scatter(130,112,(("dot",5,4,.58),("dot",89,4,.58),("dot",5,72,.58),("dot",89,72,.58)),width:130pt),
    scatter(130,112,(("dot",15,32,.58),("dot",57,4,.58),("dot",44,75,.58),("dot",93,42,.58)),width:130pt),gap:36pt)
][A square of dots and a loose group]

Look at the picture on the left. Move one paper square onto each dot. Now slide those same squares onto the dots on the right.

#idea[Move and check][Spreading the squares out changes the spaces. If none came in or went away, the count stays the same.]

#practice[
+ Which picture has four dots?
+ Show three fingers quickly. Now count them slowly.
+ Make two pairs of squares. Move one pair far away. Count all the squares together.
+ A friend says that a longer row must have more. Can you show a row of three longer than a row of four?
][
+ Both pictures have four. You can match the dots one by one.
+ Touch a finger for “one,” another for “two” and the last for “three.”
+ Four. Each pair has two, even when one pair is far away.
+ Put three squares far apart. Put four close together below them. The row of three can reach farther.
]

= Five and a few more

Fish swim into a net. There are five spaces in the top row. Touch each space as you count.

#plate[#ten(5,k:"fish",size:39pt)][Five fish fill the top row.]

A fish swims into the next row. Now try saying “five” for the full row and “six” for the new fish.

#plate[#ten(6,k:"fish",size:39pt)][Five and one more make six.]

#worked[Listen for the next word][
  Tap the next empty space. If another fish came, its word would be “seven.” Try the words in order. “Five, six, seven, eight, nine, ten.”
]

#pagebreak(weak: true)
== Fill the net

#plate[#ten(8,k:"fish",size:39pt)][How far will you get?]

Mina sees a full row first. She touches each fish below it as she says “six, seven, eight.” She can count from one to check.

#plate[#ten(10,k:"fish",size:34pt)][A full net holds ten fish.]

#practice[
+ How many fish are in the first net on this page? How many spaces are empty there?
+ Make two rows of five squares. Cover the last square in the second row. How many are still showing?
+ Put seven squares into two rows with five at the top. How many are below?
+ Mina says “five, five, six” as she points to a full row and two more fish. What should she say?
][
+ Eight fish. The lower row has room for two more.
+ Nine. Count the top row as five, then six, seven, eight, nine.
+ Two below. Your words for them are “six, seven.”
+ Say “five” once for the full row. Each extra fish needs a new word, so say “six, seven.”
]

= Stop at the right time

Mina wants to take *six* pears to her boat. Here is the fruit stall. Which pears will she choose?

#plate[
  #grid(columns: 3,column-gutter: 14pt,row-gutter: 0pt,..range(9).map(i=>sign("pear",length:39pt)))
][Point to six pears. Leave the others behind.]

#worked[Make a group of six][
  Put a square down for each pear you pick. Say the words as you put the squares down. “One, two, three, four, five, six.” Stop when you hear “six.” Move your hands away.
]

Touch each square once more. Is six your last word? If you find only five, take one more pear.

#pagebreak(weak: true)
== Make a shop

Draw two baskets. Give a friend ten squares to use as pears. Ask for four pears in one basket and three in the other.

#plate[
  #pair([#sign("basket",length:69pt) #badge(4)], [#sign("basket",length:69pt) #badge(3)], gap:42pt)
][Use the numbers as shopping lists.]

Move the pears back to the shop, counting as you go. Empty both baskets. How many pears are in the baskets now? No pears. The word is *zero*. We write 0.

#practice[
+ Pick six pears at the fruit stall. How many did you leave there?
+ Put five pears in a basket. What word tells you to stop?
+ Make a basket of zero pears. What did you put inside?
+ Mina gives a friend four pears. The friend asked for three. What can she do?
][
+ Three. You can choose two complete rows and see three pears left in the other row.
+ “Five.” When you place the fifth pear, stop.
+ Leave it empty. Zero counts how many pears are there when there are none.
+ Take one pear back. Count the three that remain to check the order.
]

= Past ten

The first net is full. A second net waits beside it. How many fish are there?

#plate[
  #pair(ten(10,k:"fish",size:23pt),ten(2,k:"fish",size:23pt),gap:13pt)
][Start by saying “ten.”]

Touch the two new fish. Say “eleven, twelve.” We write eleven as *11* and twelve as *12*.

#worked[Read a new number][
  #align(center)[#text(size:36pt)[#text(fill:accent)[1]#text(fill:rust)[2]]]

  The mark on the left tells us we have one full net of ten. The mark on the right tells us we have two extra fish. Say the whole name, *twelve*.
]

#plate[
  #row(range(11,16).map(i=>badge(i,size:34pt)),gap:12pt)
][Eleven, twelve, thirteen, fourteen, fifteen]

#pagebreak(weak: true)
== Two full nets

#plate[
  #pair(ten(10,k:"fish",size:23pt),ten(7,k:"fish",size:23pt),gap:13pt)
][How many fish are in the second net?]

Start at ten. Tap each fish in the next net. “Eleven, twelve, thirteen, fourteen, fifteen, sixteen, seventeen.” The nets hold *17* fish.

#plate[
  #row(range(16,21).map(i=>badge(i,size:34pt)),gap:12pt)
][Sixteen, seventeen, eighteen, nineteen, twenty]

Three more fish would fill the spaces. Say their words. Both nets full make *twenty*, written 20.

#practice[
+ Show ten squares and one more. Say the number. Find the two marks for it on the page before this one.
+ Tap the seven fish in the second net. What number comes just after fifteen as you count from ten?
+ Make a group of fourteen. How many squares go with the full ten?
+ How many full tens can you make with twenty squares?
][
+ Eleven. Look for 11. One ten and one more make eleven.
+ Sixteen. Tap the sixth extra fish as you say it.
+ Four extra squares. Say “eleven, twelve, thirteen, fourteen” as you set them down.
+ Two full tens. Put ten in each net. No loose squares are left.
]

= Who goes first?

The cats are waiting to board a boat. Start by the flag.

#plate[
  #row(("flag","cat","cat","cat","cat"),size:49pt,gap:9pt)
][Point from the flag toward the cats.]

The cat beside the flag is *first*. Touch it. The next cat is *second*. Can you point to the third cat? Now the fourth?

#worked[Three or third?][
  Give the first *three* cats a ticket each. You need three tickets.

  Now give only the *third* cat a ticket. Pass the first cat, pass the second and stop at the next cat. This time you need just one ticket.
]

#plate[#row(("","cat","cat","cat","cat"),size:40pt,gap:8pt) \
#row(("","","","ticket",""),size:40pt,gap:8pt)][The third cat has the ticket.]

#pagebreak(weak: true)
== Move the flag

#plate[
  #row(("apple","leaf","pear","shell","star","flag"),size:40pt,gap:10pt)
][Begin at the flag on the right. Count toward the left.]

The star is first. The shell is second. Point to each thing in turn as you say “first, second, third, fourth, fifth.”

Now put your finger at the apple end. Imagine the flag is there instead. Say the names in the new order.

#practice[
+ When you start by the flag on the right, what comes third?
+ What comes second if the apple is first?
+ How many things are in the row if you leave out the flag? Count from both ends.
+ Your friend asks you to touch the first thing. What question might you ask before you start?
][
+ The pear. The star and shell come before it.
+ The leaf is the next thing after the apple.
+ There are five objects. Either way you count each one once.
+ “Which end shall I start at?” Where you start can change which thing comes first.
]

= A mark for each boat

Boats go past. They do not stay in a row for us. How can Mina remember how many went by?

#plate[
  #toys("boat",4,size:42pt,gap:16pt)
  #v(.2em)
  #marks(4)
][Make one mark as each boat goes past.]

#worked[The fifth boat][
  Mina draws a tall mark for each of four boats. When a fifth boat passes, she draws a sloping mark across the four. Count the four tall marks and the one across.
  #align(center)[#marks(5)]
]

We call these *tally marks*. The sloping line stands for one boat too. A full bundle means five.

#pagebreak(weak: true)
== Listen and draw

Ask a friend to tap a table, slowly, up to ten times. Draw a mark for each tap. Compare the number of taps with your marks. Swap jobs.

#plate[#marks(8)][Say “five” for the bundle. Count on from there.]

#idea[Check a bundle][A bundle has four tall marks and a fifth across them. Start a new bundle with the next mark.]

#practice[
+ How many boats do the marks above stand for?
+ Draw a record for six boats. How many tall marks come after the first bundle?
+ A page has two full bundles. How many boats went by?
+ Mina makes a mark and then hears a second horn from the very same boat. Should she draw another mark if she is counting boats?
][
+ Eight. The bundle stands for five. The three loose marks take you to six, seven and eight.
+ One tall mark comes after the full bundle. That makes six marks.
+ Ten. Count the first five and then the second five.
+ No. The rule is one mark for each boat. If Mina were counting horn sounds she would make two marks.
]

= A busy morning

You are running the little harbor. First find all the boats. Then find the birds. Take care. Some birds are smaller than others.

#plate[
  #scatter(360,205,(("boat",10,65,.88),("boat",114,17,.72),("boat",220,30,.84),("boat",289,88,1.07),("boat",148,83,.96),("boat",57,124,.82),("boat",240,133,.9),("bird",14,10,.67),("bird",75,29,.53),("bird",124,153,.64),("bird",285,11,.54),("bird",197,144,.71),("bird",74,86,.56)),
    background:"<path d='M4 70Q28 15 155 23T345 58Q377 168 267 192T23 162Z' fill='#def2ef'/>",desc:"Boats on the water and birds among them")
][Cover each boat with a square to keep your place.]

Make a record for the boats. Use a second row of marks for the birds. Move all your squares off the page. Start at the other side and check your two counts.

#worked[Make a plan][
  Mina has to count two kinds of things. She draws a tiny boat by the first row of marks and a bird by the second. Now she knows which row is which.
]

#pagebreak(weak: true)
== Open the ticket booth

Put ten squares in a row. These are tickets. Each boat gets one ticket. No bird needs one. Slide a ticket to each boat in the picture.

#plate[#ten(10,k:"ticket",size:35pt)][Pass them out one at a time.]

Look at the tickets still on your table. Imagine a new boat comes in. Show what you would do.

#practice[
+ How many boats came home in the picture? What would your marks look like?
+ How many birds did you count? Do the little ones count too?
+ How many tickets stayed on the table after each boat in the picture got one?
+ The new boat gets a ticket. How many tickets are left now? Show your answer in two ways.
][
+ Seven. Count the boats in small groups, then check. Make a bundle of five and two tall marks.
+ Six. Each bird counts once, large or small.
+ Three. Move seven tickets from a group of ten and touch the three that stay behind.
+ Two. Slide one of the three tickets away. Show two fingers or draw two tall marks to match the tickets that remain.
]
