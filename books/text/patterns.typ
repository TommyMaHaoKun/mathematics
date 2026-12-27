#import "../press.typ": *
#show: course.with("patterns", 5, 8, [Can you send a friend a short message that tells them how to draw a very long border?])
#start[Read with a partner. Count small groups and point to two things that match. Have paper, a pencil and room to clap.][Find what repeats, copy the same rule in a new way, repair a missing piece and design a border that fits all the way around.]
#import "../harbor.typ": *

#let strip(items, size: 33pt, gap: 3pt) = row(items, size: size, gap: gap)
#let unit(items,size:32pt) = box(stroke: .9pt+accent,radius:3pt,inset:4pt, strip(items,size:size))
#let blue=("shell","leaf")
#let three=("round","round","triangle")

= Say it and clap it

Listen to the sound of someone walking on a wet path. Splash, step, splash, step. Tap the table for *splash*. Clap your hands for *step*.

#plate[#strip(blue*4,size:38pt)][Touch a shell for a tap. Touch a leaf for a clap.]

Start at the left end. Say the names as you go. When you find another shell, what do you expect to see next?

#worked[A little piece that comes back][
  Mina draws a box around a shell and a leaf. She slides the box to the right. She finds the same two pictures in the same order.
  #align(center)[#unit(blue) #unit(blue) #unit(blue)]
  Say the two names in the box. Keep saying them. You can make the row as long as you like.
]

#pagebreak(weak:true)
== Finish the row

#plate[#strip(("star","fish")*3+("star","blank"),size:37pt)][The little piece here is star, fish.]

Cover the first two pictures. Can you still hear the rule? Say the pattern from the start. Every star needs a fish after it.

#idea[The rule][To repeat a piece, copy all of it, in the same order. Then go back to its start.]

#practice[
+ What belongs in the empty space after the last star?
+ What would you draw in the next two places after that?
+ Make the sound for a star a clap and the sound for a fish a tap. Play the first six places.
+ Bo draws a star and a fish, then a fish and a star. Did he copy the piece exactly?
][
+ A fish. Each two-picture piece starts with a star and ends with a fish.
+ A star and then a fish. Finishing one piece means you can begin it again.
+ Clap, tap, clap, tap, clap, tap. Three copies of the piece fill six places.
+ No. He used the same pictures, but changed the order in the second pair.
]

= More than two beats

A band plays two short taps and one long clap. Make that sound three times. Can you point to a picture for every sound?

#plate[#strip(three*3,size:34pt)][A circle is a tap. A triangle is a clap.]

The circles arrive in pairs. Cover the last two pairs and the claps after them. What do you see at the start?

#worked[Where to cut][
  #align(center)[#unit(three) #unit(three) #unit(three)]
  Mina cuts after every triangle. On each strip there are two circles, then one triangle. She puts the strips on top of each other. Each picture has a match.
]

Try cutting after every two pictures instead. Do the little strips all look the same?

#pagebreak(weak:true)
== Same pictures, new music

#plate[
  #strip(three*3)
  #v(.68em)
  #strip(("round","triangle","round")*3)
][Start both rows from the left.]

Play the top row. Now play the bottom row. In the second song the clap is the middle sound of each three-beat piece.

#practice[
+ Point to the first place where the two rows differ.
+ What sound is in place six in each row?
+ In the lower row, two circles sit side by side where two pieces meet. Why do we still put only one circle at the end of a piece?
+ Make a three-beat piece with one tap and two claps. Can a partner make a different piece with the same sounds?
][
+ Place two. The top row has a circle there. The bottom row has a triangle.
+ A clap above and a tap below. The sixth place ends the second piece in each row.
+ The other circle starts the next piece. Each piece is tap, clap, tap.
+ For example, tap, clap, clap and clap, tap, clap both work. Clap, clap, tap is a third order.
]

= A very short message

Mina wants to tell Bo how to make this border. She does not want to name every picture.

#plate[#strip(("apple","pear")*5,size:32pt)][The border has ten fruits.]

“Draw apple, pear, apple, pear. Repeat from the start until you have ten fruits.” Does her message work? Try it.

#worked[Can the message be shorter?][
  #align(center)[#unit(("apple","pear")) #unit(("apple","pear"))]
  The four fruits are already two copies of the same pair. Mina only needs to say “Repeat apple, pear five times.”
]

Could she say “Repeat apple ten times”? Point to the first place where that would give the wrong fruit.

#pagebreak(weak:true)
== Find the smallest piece

#plate[#strip(("diamond","square","star")*3)][Try pieces of one, two and three.]

Take the first diamond by itself. Is the next picture a diamond? No. Try the first two. Does the next pair begin with a diamond? No. Try the first three. All three copies fit.

#idea[Smallest repeat][The shortest piece that makes the whole row by repeating is called its repeating unit.]

#practice[
+ What is the repeating unit of the row above?
+ Bo says to copy the first six pictures, then stop at nine. Would that give the right row?
+ Draw six squares all alike. What is the smallest repeating unit?
+ Make a border that repeats every four pictures but does not repeat every two. How will you check?
][
+ Diamond, square, star. Neither one picture nor the first two can make the row.
+ Yes. His six pictures make two copies of the unit. Start that piece again and stop after three more pictures. It works but needs a longer message.
+ One square. Six copies make the row.
+ Try star, star, star, leaf twice. The first pair has two stars and the next pair has a star and a leaf. Two pictures cannot make the whole row.
]

= The missing tile

The sea washed out a tile from the middle of this path. The pattern repeats every three tiles.

#plate[#strip(("shell","fish","leaf","shell","blank","leaf","shell","fish","leaf"),size:35pt)][Look for the same place in another piece.]

Cover the last six places. What comes between a shell and a leaf? Uncover the next three. Point to that same middle place.

#worked[Stack the pieces][
  #align(center)[
    #grid(columns:1,gutter:3pt,
      unit(("shell","fish","leaf")),
      unit(("shell","blank","leaf")),
      unit(("shell","fish","leaf")))
  ]
  The hole is under one fish and above another. Put a fish in it. Read all the way across the path to check.
]

#pagebreak(weak:true)
== More than one hole

#plate[#strip(("blank","star","star","leaf","star","blank","leaf","star","star"),size:34pt)][Each piece still has three places.]

Begin with a complete piece. Here the last three pictures are all in place. Say their names. Point to the first place in each group as you start the names again.

#practice[
+ What goes in the very first place?
+ Which picture is missing from the second group?
+ A friend puts a leaf in both holes. Which part of the pattern goes wrong?
+ If you see only a star, can you tell whether it is in the second or third place of its piece? What else could you look at?
][
+ A leaf. Each complete piece starts with a leaf.
+ A star. The second group needs a star at its end, just like the third group.
+ The middle piece would be leaf, star, leaf. Its last tile should match the last star in the good piece.
+ One star alone could be in either place. Look at the previous picture. A leaf comes before the first star and another star comes before the second.
]

= A pattern in disguise

Look across each row. If you give the two matching pictures the same sound, can you play the same song twice?

#plate[
  #strip(("fish","shell","shell")*3)
  #v(.7em)
  #strip(("star","round","round")*3)
][Clap for the fish and star. Tap for the others.]

The objects changed. The order of the sounds stayed the same. We can use letters to write the order down.

#worked[Letters instead of pictures][
  Give the first kind the name *A*. Give the other kind the name *B*.
  #align(center)[#text(font:sans,fill:accent)[A B B #h(1em) A B B #h(1em) A B B]]
  The two rows tell the same story. One of a kind, then two alike.
]

#pagebreak(weak:true)
== Two jobs for your feet

Tap your left foot once. Tap your right foot twice. Keep going. That is another way to play A B B. Now try A A B. Do you hear the change?

#plate[#strip(("square","square","diamond")*3)][Which way of tapping fits this border?]

#practice[
+ Which letter pattern fits the border of squares and diamonds, A B B or A A B?
+ Use a bird for A and a leaf for B. Say two copies of A B B.
+ Is apple, pear, apple the same letter rule as shell, fish, shell? Give each picture a letter.
+ Make an A B C piece with three different moves. Let someone copy it twice. Where does the second copy start?
][
+ A A B. The first two shapes are the same. The last one is different.
+ Bird, leaf, leaf, bird, leaf, leaf. Begin again with a bird after two leaves.
+ Yes. Apple and shell each play A in their own piece. Pear and fish play B. Both pieces say A B A.
+ For example, wave, clap, tap. Do those moves again. The second wave is move four and starts the next copy.
]

= A necklace with no end

A row starts at one end. A necklace comes back to its start. Try making this necklace with paper squares. Mark some with dots and the others with rings.

#let necklace(kinds) = scatter(260,240,kinds.enumerate().map(((i,k))=>{
  let a=i*360deg/kinds.len()
  (k,111+96*calc.sin(a),101-96*calc.cos(a),.63)
}),width:172pt,background:"<circle cx='130' cy='120' r='96' fill='none' stroke='#486069' stroke-width='1.6'/>",desc:"A string of beads arranged in a circle")
#plate[#necklace(("dot","ring")*4)][Start at the top. Go toward the right.]

#worked[Check the join][
  Say “dot, ring” as you go around once. The last bead is a ring. The first is a dot. They are good neighbors. Every dot has a ring on each side.
]

What happens if you start at a ring instead? Does the rule that neighbors are different still work?

#pagebreak(weak:true)
== Try one fewer bead

#plate[#necklace(("dot","ring")*3+("dot",))][Follow the string to the very last gap.]

Seven beads filled this necklace. Look at the last dot and the first dot. They become neighbors when you close the necklace. Can you make pairs of one dot and one ring with no bead left over?

#practice[
+ How many dot-and-ring pairs fit the first necklace?
+ Which kind of bead should you add between the two dots on the second necklace?
+ Could you make a dot-ring necklace with six beads? Show the pairs.
+ Could you make it with nine beads? Try using a ring first.
][
+ Four pairs. Two beads make a pair, and all eight beads are used.
+ Add a ring. It separates the two dots and gives eight beads.
+ Yes. Three copies of dot, ring make six beads. The last ring can sit next to the first dot.
+ No. Four pairs use eight beads. The ninth bead has no partner. If the first bead is a ring, the last will be a ring too.
]

= A tower grows

Look at these towers. Point to the part that stays the same each time. What is new?

#let tower(n, added:1) = grid(rows:n, row-gutter:1pt, ..range(n).map(i=>rect(width:28pt,height:21pt,fill:if i < added {rgb("#f0be6b")} else {wash},stroke:1pt+ink)))
#let towers(ns, added:1) = grid(columns:ns.len(),column-gutter:27pt,align:center+bottom,..ns.map(n=>tower(n,added:added)))
#plate[#towers((1,2,3,4))][Build each tower with one more block than the last.]

The top block shows the new block. The towers keep changing. We can make a *growing pattern* by using the same change over and over.

#worked[Try the next tower][
  Build the tower of four again. Put one more block on top. How many blocks do you have? Count to check. The next tower has five.
]

If a friend placed a tower of one after the four, what rule might the friend be using?

#pagebreak(weak:true)
== Grow by two

#plate[#towers((1,3,5,7),added:2)][After the first tower, each new pair is gold.]

Try saying each count as you touch a tower. Tap your knee twice to get from one tower to the next. Say “one, then two more is three, then two more is five.”

#practice[
+ Following the same rule, how tall is the next tower after seven?
+ Someone built a tower of six after the tower of five. What would you change to keep the rule?
+ Build a pattern that starts at two and grows by two. Name the first four heights.
+ A tower has nine blocks and loses two at every turn. Show the heights for three turns. Does the same change work at every turn?
][
+ Nine. Add two blocks to seven. Count eight, nine.
+ Add one more block to the six. The rule calls for two more than five, which makes seven.
+ Two, four, six, eight. Each new tower gains a pair.
+ Seven, five, three. Yes, for these three turns each change takes away a pair. You would need to stop before you tried to take two from a tower of one.
]

= Look farther ahead

There will be twelve flags on a rope. They go in copies of this piece.

#plate[#unit(("triangle","star","square"),size:51pt)][The rule for every three flags]

What will flag twelve look like? You could draw the whole rope. Try another way with four fingers.

#worked[Use the ends][
  Each finger stands for a whole piece of three. Say “three, six, nine, twelve.” Touch one finger for each number.

  #align(center)[#grid(columns:4,gutter:6pt,..range(4).map(i=>unit(("triangle","star","square"),size:21pt)))]
  Each piece ends in a square. Twelve ends a piece, so flag twelve is a square.
]

Check by pointing to each flag and counting to twelve. What comes just *before* the square at the end?

#pagebreak(weak:true)
== One step farther

Mina wants to keep going past twelve. Cover all the finished pieces. Imagine starting the pattern again.

#plate[
  #grid(columns:5, gutter:4pt, ..range(4).map(i=>unit(("triangle","star","square"),size:19pt)),unit(("blank","blank","blank"),size:19pt))
][The first blank is place thirteen. Begin the piece again.]

#practice[
+ What shape is flag eleven? Explain using the end of a piece.
+ Which flags fill places thirteen and fourteen?
+ How many stars will there be in the first twelve flags?
+ Suppose you use only two kinds, star and leaf, and keep repeating star, leaf. What comes in place twelve now? Show your check.
][
+ A star. A star comes just before each square. Twelve is a square, so eleven is a star.
+ A triangle and a star. Thirteen begins the next piece.
+ Four. Twelve flags use four pieces of three. Each piece uses one star.
+ A leaf. Six pairs fill twelve places. Each pair ends in a leaf, including the last pair.
]

= Two rules can fit

Mina has started a new border. She says it will repeat. Look at what she has drawn so far.

#plate[#strip(("star","leaf","star","leaf"),size:51pt)][What do you expect to see next?]

Bo says “star.” Ana says “fish.” Look at their two rules.

#plate[
  #strip(("star","leaf")*5,size:31pt)
  #v(.6em)
  #strip(("star","leaf","star","leaf","fish")*2,size:31pt)
][Compare only the first four places in each row.]

#idea[Ask for the rule][Bo repeats a pair. Ana repeats a piece of five. Their first four pictures agree. Their next pictures differ.]

#pagebreak(weak:true)
== Which rule did you mean?

A friend starts a row of towers. The first has one block. The next has two blocks. The next has three blocks.

#plate[#towers((1,2,3))][One, two, three. Then what?]

You could repeat all three heights. You could also keep adding one block. Tell someone what to build. Give enough information to make your choice clear.

#practice[
+ What is the fourth height if you repeat the first three?
+ What is the fourth height if you keep adding one?
+ Suppose Mina says every *pair* in her border is star, leaf. Does that choose between Bo and Ana? How?
+ Draw the start of a row of your own. Find two different rules for it. Say the next picture for each rule.
][
+ One. Start the three towers again from the beginning.
+ Four. Put one more block on a copy of the three-block tower.
+ Yes. The first picture of each pair must be a star. Bo’s fifth picture is a star. Ana’s is a fish.
+ For example, draw two stars. One rule repeats a single star, so the next picture is a star. Another repeats star, star, shell, so the next is a shell.
]

= A border for the market

Design a sign with a frame of twelve spaces. Put a finger on the top left space. Go across the top, down the right, back along the bottom and up the left.

#let frame(items) = {
  let order=(0,1,2,3,11,-1,-1,4,10,-1,-1,5,9,8,7,6)
  grid(columns:4,gutter:4pt,..order.map(i=>if i < 0 {box(width:37pt,height:37pt)} else {sign(items.at(i),length:37pt)}))
}
#plate[#frame(("blank",)*12)][Count a corner only once.]

Try a piece with three different pictures. Draw each piece in the same order. When you reach the last space, check that the piece is complete.

#pagebreak(weak:true)
== Read the corners

Here is a finished frame. Find its repeating unit. Check the corners as well as the sides.

#plate[#frame(("shell","fish","leaf")*4)][Start at the top left and travel the same way as before.]

#practice[
+ What picture is on every corner? How many steps go from one corner to the next?
+ How many fish do you need for the whole frame?
+ Cover the bottom row. Tell a partner what to draw from left to right along the bottom. Check the direction first.
+ Could you use a repeating piece of four different pictures instead? Would all corners match then? Draw it and check.
][
+ Each corner has a shell. It takes three steps to get to the next corner. Three steps return you to the same place in the piece.
+ Four. Each side starts one complete group of three before you reach the next corner.
+ Shell, leaf, fish, shell. You traveled across the bottom from right to left. Turn that order around to read it left to right.
+ Yes. Three pieces of four fill twelve spaces. For A B C D, the corners are places 1, 4, 7 and 10. Those hold A, D, C and B. All four corners differ.
]
