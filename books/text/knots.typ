#import "../press.typ": *
#show: course.with("knots", 15, 19, [Can a drawing prove that a closed cord will never come untied?])
#start[You can solve linear equations, use negative exponents, and explain why a whole number divides another. Bring colored pencils and a few lengths of string.][You will read knot diagrams, prove that some links cannot separate, detect a knot’s handedness, and certify how few crossings a drawing can have.]

= What the gap means

A necklace lies tangled on a table. Its clasp has been welded shut. How much of the mess could you remove just by picking it up?

Trace the lines in each drawing, continuing straight through every little gap. Mark a start with a pencil dot. If you return to that dot and there are still untraced lines, pick another start. Count how many starts you need. Then count the places where one strand passes over another.

#plate[
  #image("../art/knots-gallery.svg", width: 99%, alt: "A is a sideways loop with one crossing where the upward-right diagonal passes over. B has three lobes and three alternating crossings. In C one oval passes over at the left intersection and under at the right.")
][At a meeting, follow the smooth direction. Turning onto the other strand would require a junction in the cord.]

You should need one start for A, one for B and two for C. Their numbers of crossings are one, three and two. The two counts measure different features. In particular, C is a pair of closed cords, even though the ink looks like one connected picture from a distance.

== The object in space

A mathematical cord has a centerline and no thickness. Imagine having enough slack and all the space around the table. We may bend, stretch or shrink the cord, always keeping distinct points apart.

#idea[Knots and links][
  A *knot* is one simple closed curve in three-dimensional space. Simple means that in a single trip around the curve you visit each point just once before coming back to the start. A *link* consists of one or more mutually disjoint such curves. Each whole curve is a *component*.
]

We study cords that can be made from finitely many straight sticks joined end to end, allowing the corners to be rounded. This rules out infinitely many tiny tangles accumulating at one point. Such knots are called *tame*.

Two links are equivalent when we can move all of space continuously, starting with the identity and ending with one link in the position of the other. At every stage the change of space must be reversible and continuous in both directions, including as the time varies. This is an *ambient isotopy*. Think of the cord set in a block of perfectly stretchable jelly. Its surroundings come along for the ride.

The *unknot* is the type of a round circle. A collection of round circles in separate little balls is an *unlink*. A knot can look intricate and still be an unknot.

== Losing a dimension

Project straight down onto paper. In a *regular projection* no tangent points straight down the viewing line. There are finitely many crossings, away from corners. Exactly two strands meet at each, with different tangent lines. Such a meeting is *transverse*. A small tilt usually repairs a bad view.

#plate[
  #image("../art/knots-projection.svg", width: 98%, alt: "Two marked points lie on the same projection line. The upper strand becomes an unbroken rising diagonal, the lower a falling diagonal with a gap.")
][The two marked points have the same shadow. The higher strand keeps its ink. The small break records the lower strand.]

The projection with this extra information is a *diagram*. We can make a spatial model from a diagram. Lay the arcs on the table, then lift the indicated overpasses on short bridges. The height of a bridge can change freely as long as the same strand stays above.

To see why, imagine two models with exactly the same diagram. Give each point its height in each model, $h_0$ and $h_1$. At time $t$ put it at height $(1-t)h_0+t h_1$ for $0 <= t <= 1$. At a crossing the height difference between the upper and lower points is a weighted average of two positive differences. It stays positive. Away from crossings the shadows are distinct. Even during the motion, the cords never collide.

#pagebreak(weak: true)
This shows that the cords themselves can move. To pass from this picture to a motion of the surrounding space we use a theorem called *isotopy extension*. For our smoothly rounded cords a smooth motion through nonintersecting embedded curves extends to an ambient isotopy.

#worked[Reading the trefoil][
  Start at the very top of B and head left. Record O at an overpass and U at an underpass. The list is O U O U O U. Each of the three crossings appears twice, once in each role. This is a *trefoil* diagram.

  At the top of C head left again. You encounter the left crossing above and the right crossing below, then return to your start. The other component visits both crossings in the opposite roles. This two-component diagram is called a *Hopf link*.
]

Make A with string by crossing the sides of a loop. Let the smaller of the two lobes turn up out of the plane and straighten the crossing. You can recover a circle. With B, a long struggle that ends in a tangle gives little evidence. A proof will need to rule out every possible way of moving the cord.

#practice[
+ How many overpasses and underpasses in total will you record if you trace every component of a diagram with seven crossings once?
+ Draw two round rings with overlapping shadows and two crossings. Put the first ring above the second at both crossings. Explain how to separate them.
+ Compare your rings with C. What has to change at a crossing to get the C pattern?
+ A sketch shows three strands through a single projected point. Explain what information a single little gap would lose. How could the artist repair the view?
+ Suppose you interchange the upper and lower strands at every crossing of a diagram. Describe a single geometric operation in three dimensions that produces the new diagram. Does its number of components change?
][
+ Each crossing has two preimages on the cords, one higher and one lower. The complete record contains seven of each, fourteen visits altogether.
+ Model the first circle in a plane above the second. Move it sideways in that plane until their shadows are separate. No point ever touches the lower circle.
+ In C a given ring is above at one encounter and below at the other. Keep one crossing and switch the other. A change of crossing information is a change of the model and needs justification if claimed as a legal motion.
+ A single gap could identify the bottom strand but leave the order of the other two unresolved. Tilt the viewing direction so that the three pairwise comparisons appear at separate crossings. Mark the lower strand at each.
+ Reflect space in the plane of the diagram. Each height changes sign, so every comparison reverses. Reflection carries each entire circle to another circle, preserving the number of components. Whether a motion starting at the identity can give the same result is a harder question.
]

= Three moves in a small window

Take two diagrams of the same twisted string from slightly different viewpoints. Slide the paper drawings around until the ordinary bends match. Where does the crossing pattern itself have to change?

Imagine watching the shadow as a loop tips up. For one instant it is seen edge on. A crossing can disappear. If instead two curved shadows just touch and then move through each other, two crossings can appear at once. A third event happens when a strand passes across a crossing.

#plate[
  #image("../art/knots-moves12.svg", width: 95%, alt: "Move I replaces one unbroken strand by a strand with a single curled crossing. Move II replaces parallel strands by a bend across the other strand, going over both times.")
][Move I makes or removes a curl. Move II passes one strand across a bend in another. The same strand is higher at both crossings of II.]

#plate[
  #image("../art/knots-move3.svg", width: 89%, alt: "Three strands descend, with the leftmost always above the other two and the rightmost always below. Swaps occur at positions one, two, one before the slide and two, one, two afterward.")
][Move III slides the strand starting at the upper left over the crossing of the others. Check all three pairs. Their height comparisons stay the same.]

The pictures show only a disk of the diagram. Keep the points on its rim fixed during each change. Inside the disk there must be just the strands shown. A little loop with another strand running through its middle needs further work before move I can be used.

== Why a short list matters

We also allow *plane isotopy*, continuously bending and stretching the entire page, keeping it one-to-one throughout and carrying its crossing information along. We can use each local picture either way around, turn it, or use its reflected version with the corresponding height information.

#idea[Reidemeister’s theorem][
  Two regular diagrams of tame links describe equivalent links exactly when one diagram can be taken to the other by plane isotopy and a finite sequence of moves I, II and III.
]

One direction is visible. Perform the change inside a little ball, moving strands apart in height until the room for the move is clear. The converse is a substantial theorem we use here. The idea is to vary the projection during a motion so that exceptional views occur one at a time, then classify these events.

A successful string of moves is a certificate of equivalence. To certify a difference, look for a quantity with the same value on both sides of every move. Such a quantity is called an *invariant*. If its values on the two diagrams differ, even a million moves cannot connect them.

#plate[
  #image("../art/knots-twist.svg", width: 88%, alt: "P has three crossings in a vertical column, always with the left strand passing over. Q reverses the middle crossing. In R the top two crossings have been removed, leaving one curl.")
][P and Q differ only at the middle crossing. A legal move connects Q to R.]

#worked[Two very similar pictures][
  The upper left strand in Q stays above at the first two crossings. Pull that pair straight by II to get R. Erase the right loop by I to get a circle. Q represents the unknot.
]

In P the same strand goes over, then under. Pulling these two crossings straight would require one cord to pass through another. This particular plan fails. Perhaps there is a much longer plan, beginning by adding crossings. To settle the question we will develop an invariant in Lesson 4.

== Two counts of crossings

For a diagram $D$ write $c(D)$ for the number of crossings on the page. A move I changes it by one, II by two and III by zero. The *crossing number* of a link $L$ is
$ c(L) = min lr({c(D) : D " is a diagram of " L}). $
There is at least one finite diagram, and the nonnegative integers have a least element in every nonempty subset. So the definition makes sense. An eight-crossing drawing gives the upper bound $c(L) <= 8$. A lower bound must cover every drawing of $L$.

A related experiment keeps the shadow fixed. Switch just the middle crossing of P and do the legal moves for Q. The single switch suffices to unknot P. We have yet to prove a switch was needed. A crossing switch is an operation we can count separately from the three moves.

#practice[
+ A sequence starts with five crossings. It adds two curls, removes one pair by II and makes four moves of type III. What is the final count?
+ Show that a sequence from a seven-crossing drawing to a four-crossing drawing must use move I an odd number of times.
+ Draw a narrow loop crossed by a separate strand through its interior. Why does the empty-disk condition matter when you try to erase the loop?
+ Can you simplify P to R by a single move II on either adjacent pair of twists? Check the overpasses of both possible pairs.
+ A classmate finds an invariant that has value $8$ on both P and Q. Another finds an invariant with values $9$ and $3$ respectively. Assuming both proofs are correct, what follows?
][
+ Each curl adds one and removing a pair subtracts two. Slides keep all three crossings involved. The result is $5+2-2=5$.
+ The parity of the crossing count changes only at a move I. The endpoints have opposite parity, so the number of flips must be odd. Adding and removing a curl have identical effects on parity.
+ In your drawing, erasing the curl could also erase or move crossings with the extra strand. A legal move I acts inside a disk meeting just the curled arc. First account for the extra strand by some separate moves.
+ At each crossing of P the strand on the left goes over to the right. It is now on the right and goes under at the next crossing. Both pairs fail the requirement that the higher strand stay the same.
+ The second invariant proves the links inequivalent. The first one groups several types under the same value, just as component count does for all knots. Equality for a particular invariant is compatible with a difference detected by another.
]

= How two rings hold each other

Slip a pencil through one ring of a chain. Suppose you could puff up that ring to the size of a hula hoop. Would the neighboring ring slip free? We need to count how the rings pass one another, allowing an excursion one way and a return the other way to cancel.

Choose a direction around each component and add arrows. This *orientation* of a link supplies a sign at each crossing. Draw a little arrow in the direction of the lower strand and another in the direction of the upper strand, both starting at the crossing.

#idea[Our sign convention][
  Turn the lower arrow into the upper by the smaller turn. Counterclockwise gives $+1$, clockwise $-1$. The two arrows are tangent to the strands, so look at the directions right at the crossing.
]

#plate[
  #image("../art/knots-signs.svg", width: 94%, alt: "With both strands pointing down, the left strand on top gives plus one. Switching the heights gives minus one. Starting again and reversing the lower arrow also gives minus one.")
][Left to middle switches which strand is higher. Left to right reverses one arrow. Either change reverses the sign.]

Check the first picture. The lower arrow points down and left. Turning counterclockwise toward the bottom of the page, then toward the right, brings it to the upper arrow. If you point both arrows the other way, the same turn still works.

The *writhe* $w(D)$ is the sum of all crossing signs. A curl adds a sign of its own, so writhe changes under move I. What if we count only crossings involving two different rings? These are called *mixed crossings*. No curl on a single ring can affect that count.

== Why divide by two?

Take two components $X$ and $Y$. Forget heights. Surround each self-crossing of $X$ with a tiny disk missing $Y$ and all other strands.

#pagebreak(weak: true)
Inside each disk reconnect adjacent ends into two disjoint bends. This leaves disjoint simple closed curves in place of the shadow of $X$. All its meetings with $Y$ remain intact.

#plate[
  #image("../art/knots-parity.svg", width: 96%, alt: "A figure eight and an oval meet four times. Reconnecting the strands inside a disk around the self-crossing gives two loops, each meeting the oval twice.")
][Replacing the X-shaped intersection inside the dashed disk leaves the four marked mixed crossings alone.]

A simple closed plane curve separates inside from outside. This is the Jordan curve theorem. Follow $Y$ once, starting away from a crossing. Each time you cross one chosen curve you switch sides of it. You end on your starting side, so the number of switches is even. Sum over all the curves. The number of mixed crossings is even, hence so is their signed sum.

For an oriented pair define its *linking number*
$ "lk"(X,Y) = 1/2 sum_("mixed crossings") "sign of crossing". $
In a larger link focus only on the chosen pair. The evenness argument makes the result an integer.

== The move test

Move I contributes no mixed crossing. In II the same strand goes over twice. Check the down-pointing version in Lesson 2. The first crossing is positive and the second negative. Reversing either local strand changes both signs, so they still cancel. The pair is either both mixed for $X,Y$ or both irrelevant. In III each pair of strands retains its height order and its directions of passage. Its crossing keeps its sign. Plane isotopy preserves the cyclic order of the four directed ends around each crossing, which determines the sign once the higher strand is known.

This proves invariance for oriented links. Reversing just one of $X,Y$ negates the answer. Taking the absolute value gives an invariant even when the rings arrive without arrows.

#plate[
  #image("../art/knots-link.svg", width: 98%, alt: "H has two overlapping counterclockwise loops. The upper loop passes over at the left and under at the right. J reverses the lower loop. In K a tall loop and a wide loop cross four times with alternating overpasses.")
][Trace each ring in the direction of its own arrows. In H both crossings have the same sign. J has one ring reversed.]

#worked[The enlarged chain][
  Both crossings of H are positive, giving $(1+1)/2=1$. In J both are negative, giving $-1$. For two rings lying in separate balls we can move the balls apart and view the rings in disjoint parts of the paper. Their linking number is zero. The neighboring rings of H cannot reach that position, however large the hoop grows.
]

K has four positive crossings and linking number two. In any diagram of K, if there are $m$ mixed crossings, their signed sum is between $-m$ and $m$. Thus $m >= 2 abs("lk")=4$. Its picture already uses just four crossings, so we have found an exact crossing number.

#practice[
+ A drawing has four positive mixed crossings, two negative mixed crossings and three positive self-crossings. Find its writhe and linking number for the two components.
+ Switch one crossing of H while keeping the arrows. Compute the new linking number. Can you actually separate the rings?
+ Why does the absolute linking number of a pair give no information about whether one of its individual components is knotted?
+ A pair has linking number $-3$. Give a lower bound on the number of mixed crossings. How many mixed crossing switches are needed at least to separate the components?
+ For three labeled, oriented rings the three pairwise linking numbers are $2,-1,3$. Show that at least twelve crossings are needed. Could reversing the first ring alone lower your bound?
][
+ Writhe counts all nine signs, giving $4-2+3=5$. The mixed sum is $4-2=2$, giving linking number one.
+ One positive sign becomes negative. The sum and its half are zero. One ring is now over at both crossings. Lift that ring into a higher plane and slide it to the side.
+ Tie a knot in a small arc of one component inside a ball that misses the other component. Draw the new detail in an empty disk. All the added crossings are self-crossings, so the linking number stays put. Lesson 4 supplies a knot one can use.
+ A signed sum of $-6$ requires at least six terms. Switching a mixed crossing adds or subtracts two from that sum, so the linking number changes by one step. At least three switches are needed to reach zero.
+ Each crossing between different components belongs to just one pair. Add the lower bounds $2(2+1+3)=12$. Reversing the first ring flips the signs for the two pairs involving it. Neither absolute value changes.
]

= A coloring that survives every move

The trefoil is one component. Any plan based on counting crossings between different components has run out of data. Bring back the gaps. Cut the *drawing* into arcs by stopping at every underpass. An arc continues unbroken over as many bridges as it meets. A component with no underpasses counts as one arc.

Give each arc one of three labels, $0,1,2$. These can stand for three pencil colors. At a crossing there are three jobs, the overpass and the two ends underneath. The same arc may fill several jobs.

#plate[
  #image("../art/knots-color.svg", width: 99%, alt: "With 0 on the overpass, two 0s underneath work, as do 1 and 2. The pair 0 and 1 fails.")
][Use either one color or all three at every crossing. In the middle example the upper strand keeps its label all the way across.]

Count every allowed labeling, including the three constant ones. We will prove that this number, the *Fox tricoloring count* $F_3$, survives all three moves. The label names stay fixed, so interchanging two colors that occur gives another labeling.

Try the rule on A in Lesson 1. Start just after the gap. Can you reach the other side of that same gap by following the cord? Yes, and the path takes in the overpass on the way. The entire drawing is a single arc. Its one color automatically passes the crossing test. Counting visible pieces of ink between successive crossings would have given you too many choices.

== Try to color a trefoil

#plate[
  #image("../art/knots-coloring.svg", width: 96%, alt: "The top, lower-left and lower-right arcs of B carry 2, 1 and 0. In P the color rows are 0 and 1, then 2 and 0, then 1 and 2, then 0 and 1.")
][B from Lesson 1 and P from Lesson 2. Trace each uninterrupted arc. At each crossing you should see each of the three colors.]

In each diagram there are three arcs, and every crossing involves all three. Choose a label for the first arc and another for the second. There are $3 dot 3$ choices if repeats are allowed. Equal labels force that same color on the third arc. Unequal labels force the one missing color. The assignment works at every crossing because the same three arcs meet again each time. Both diagrams have nine colorings, six of them nonconstant.

A crossing-free circle has just one arc, so it has three colorings. As soon as we prove invariance, this comparison will show that both B and P are knotted.

== A rule for following one strand

Calculating *modulo* $3$ means identifying numbers that differ by a multiple of three. The answers live on a clock with just the readings $0,1,2$. Thus $5 equiv 2$ and $-1 equiv 2$ modulo three. You can add, subtract and multiply before or after taking the remainder. Adding three to an input changes any of these results by a multiple of three.

If the overpass has color $b$ and the two lower ends are $a,c$, the pencil rule says exactly
$ a+c equiv 2 b quad ("mod " 3). $
Indeed, all equal works. All different gives $a+b+c=3$, so $a+c equiv -b equiv 2b$. Conversely, if any two agree, the third must agree. When $a=c$, use the fact that doubling permutes $0,1,2$, taking them to $0,2,1$.

#idea[The update at a gap][
  Enter the underpass with color $a$. Exit with
  $ R_(b)(a) = 2 b - a quad ("mod " 3). $
  Under color $2$ an incoming $1$ becomes $4-1=3$, which reads $0$ on this clock. Going back gives $4-0 equiv 1$.
]

The update is reversible. In fact $R_(b)(R_(b)(a)) = 2b-(2b-a)=a$. That is why you can start reading a diagram at either end of a little strand.

== A proof by extending colors

Fix the colors outside the disk of a move. We must show that the valid ways to fill the inside correspond exactly, including how the strands meet the rim.

*Move I.* One lower end continues around the curl to the overpass without a gap. These two jobs have the same color. The remaining end is forced to match, just as on a straight piece. There is exactly one choice inside for each compatible outside.

*Move II.* The higher strand keeps color $b$ throughout. The other goes from $a$ to $R_(b)(a)$ and back to $a$. Only that one middle color works. Both colored strands leave exactly as they would after removing the two crossings.

*Move III.* Call the top strand’s color $a$. Start along the middle strand at its end of color $b$, so it changes to $R_(a)(b)$. Follow the lowest strand from the end of color $c$ that, in one of the pictures, meets the middle strand of color $b$ first.

#plate[
  #image("../art/knots-three.svg", width: 90%, alt: "The left diagram changes row 012 to 202, then 210, then 020. The right diagram changes 012 to 001, then 001, then 020.")
][An example with top row $(a,b,c)=(0,1,2)$. At the lower right the highest strand still has color $0$. It traveled over both others.]

Look at the strand starting at the upper right in each panel. It is the lowest strand and must pass twice through gaps. In the right panel it passes under $b$ and then $a$. On the left it passes under $a$ and then the updated middle color.

Read each formula from the innermost parentheses out. The two possible outputs are
$ R_(a)(R_(b)(c)) = 2a-2b+c, $
$ R_(R_(a)(b))(R_(a)(c)) = 2(2a-b)-(2a-c). $
They agree. The top and middle outputs already match. Reading an arc backward works by reversibility, so the argument uses only the relative heights, regardless of where the ends sit on the rim. In each case the updates uniquely determine the inside.

We have built a one-to-one correspondence of full colorings across every move. The theorem in Lesson 2 now gives the promised proof. Neither P nor B is an unknot. Since one switch takes P to Q, the minimum number of crossing changes needed for P, its *unknotting number*, is exactly one.

#worked[What if a color disappears?][
  The middle arc in a move II can be the only appearance of its color in the disk. Removing that arc is harmless. Invariance concerns whole assignments, paired one for one before and after. Moreover, the three globally constant assignments always match their own constant partners, so a nonconstant coloring stays nonconstant.
]

#practice[
+ A strand of color $1$ passes under $0$, then $2$, then $1$. Find its three successive colors.
+ A knot diagram has six crossings. How many arcs does it have? What changes for two components if one of them never goes under anything?
+ Find $F_3$ of H in Lesson 3 and of two separate circles. How do the counts compare with the two linking numbers?
+ In move III use the starting colors $(a,b,c)=(2,0,1)$. Show all updates on the bottom strand for the two routes.
+ Show that any knot with a nonconstant tricoloring needs at least three crossings. Use this to determine the crossing number of B.
][
+ Compute $2 dot 0-1 equiv 2$, then $2 dot 2-2 equiv 2$, then $2 dot 1-2 equiv 0$. An underpass can keep a color if the overpass already matches.
+ There are six gaps on one circle. The stretches between consecutive gaps give six arcs. With a second, never-broken component and six gaps total, count the six stretches on the broken component and one extra arc for the whole unbroken component, giving seven.
+ In H each component has one gap, hence a single arc. At a crossing both lower ends have that arc’s color, forcing the overpass to match. So $F_3=3$. The separate circles choose independently, giving $3 dot 3=9$. The counts distinguish these examples, as did the absolute linking numbers one and zero.
+ On the route under $b$ first, color $1$ becomes $-1 equiv 2$ and then $4-2=2$. On the other it becomes $4-1 equiv 0$ first. The middle strand now has color $4-0 equiv 1$, so the last update gives $2-0=2$. The intermediate values differ.
+ If no crossing uses three colors, walking around the knot never changes the color. A nonconstant coloring therefore uses all three colors at some crossing, requiring at least three different arcs. A knot with one or two crossings has just one or two arcs. A circle has one. Invariance forces at least three crossings in every diagram of B. Its given diagram reaches three.
]

= Braids you can read aloud

Give a friend the following instructions. Pin three strands at the top of a board. Keep all the strands heading down. Pass the left strand over its neighbor. Now pass the right strand over its neighbor. Finish by passing the left strand over its neighbor again. Which starting end connects to the middle at the bottom?

Label the starting ends $1,2,3$. Write the order of the labels from left to right below each instruction. The first gives $2,1,3$, the next $2,3,1$, the last $3,2,1$. The middle strand comes home, but only after leaving the middle.

== Letters for crossings

A *braid* on $n$ strands runs from $n$ marked positions on a top line to corresponding positions below. Each strand passes every intermediate level once. We may move strands while keeping the ends fixed, maintaining this downward condition and keeping the cords apart.

Use $sigma_i$ for passing the strand in position $i$ over the next one to its right, swapping their positions. Use $sigma_i^(-1)$ for passing the right one over the left. Read a product from left to right as instructions from top to bottom. Our opening braid is $sigma_1 sigma_2^(-1) sigma_1$.

#plate[
  #image("../art/knots-generators.svg", width: 98%, alt: "Three strands are read downward. In the first panel position 1 crosses over 2, in the second 2 crosses over 1, and in the third 2 crosses over 3.")
][The indices count current positions. On downward strands the first and third generators pictured have positive crossing signs.]

A sequence of these letters is a *word*. Stacking braids joins bottom position $i$ of the first to top position $i$ of the next. We can write $sigma_i^3$ for three copies, and a zero power for straight strands.

The inverse pair $sigma_i sigma_i^(-1)$ cancels by move II, as does the reverse order. Thus to undo a word, reverse its order and change every exponent’s sign.

Letters on disjoint pairs commute. Slide either crossing above the other.

#pagebreak(weak: true)
For neighbors, move III gives
$ sigma_1 sigma_2 sigma_1 = sigma_2 sigma_1 sigma_2. $
Trace the two pictures in Lesson 2 to check the letters. The same relation works on any three consecutive positions. These equalities are tools for rewriting a braid while all its ends stay fixed.

== How to make a link

Join bottom position $i$ to top position $i$ by an outside arc. Nest the arcs around the right so they introduce no new crossings. This is the *closure* of the braid. The downward arrows inside are compatible with upward arrows along every return.

#plate[
  #image("../art/knots-closure.svg", width: 91%, alt: "Strands starting at 1, 2 and 3 finish at 3, 2 and 1. Closing the ends joins strands 1 and 3 together and leaves strand 2 in its own component.")
][On the left colors follow individual strands. On the right they follow entire components. Return arcs always join corresponding positions.]

Follow strand $1$ down. It reaches position $3$ at the bottom, so you go back to position $3$ at the top. That strand leads to position $1$, closing a component. The middle strand goes back to itself. We have found two components.

#idea[Cycles count components][
  A braid gives a *permutation*, the rearrangement taking each starting position to its finishing position. Repeatedly applying the permutation until you get back to a start makes a *cycle*. Each closure arc leads to the next entry of the cycle. The cycles, including one-entry cycles, correspond exactly to the components.
]

A row of labels at the bottom lists which start arrived at each position. To find where $1$ goes, look for the *position* of the label $1$. An easy check is to write both lists for a braid with bottom row $2,3,1$. The map is $1 arrow.r 3$, $2 arrow.r 1$, $3 arrow.r 2$.

== A round braid

#plate[
  #image("../art/knots-cut.svg", width: 96%, alt: "The dashed slit crosses both return arcs in P. In B it crosses the two tracks above the center. Arrows show both tracks running counterclockwise.")
][Imagine a slit along the dashed line. Straightening the annular strip on either side gives one strip with three positive swaps.]

In P the returns occupy the right side of an annulus, a band shaped like a ring. Round the corners and distribute the three crossings evenly around the band. Each swaps the outer strand over the inner. This gives B. Check B by slitting at the dashed line. Unroll so counterclockwise travel goes down the page. The outer track is now in the left column. At each swap the left strand passes over. Reading $sigma_1^3$ gives an equivalence to go with our equal coloring counts.

#worked[A family with a simple code][
  Write $T(2,k)$ for the closure of the two-strand word $sigma_1^k$. An odd $k$ gives one cycle of length two, hence a knot. An even $k$ gives two components. In the latter case every crossing is mixed, and the linking number with the braid orientations is $k/2$. The absolute value of $k$ is then the exact crossing number by Lesson 3. This includes $k=0$.
]

The permutation forgets which strand passed over. Straight strands and a pair of positive twists have the same permutation, yet their closures have different linking numbers.

== Adding a strand without adding a ring

Beside P add a third strand going straight down. Closing now would give an extra ring. Make one final swap between positions two and three before closing.

#plate[
  #image("../art/knots-extra.svg", width: 85%, alt: "A third strand to the right of P exchanges places once with the second strand. The dashed window follows a long empty curl containing the third return.")
][Trace the long loop inside the dashed window. The new crossing at its foot is the only place where the two sides meet.]

All of the third strand and its return fit into a long empty curl. Shrink the curl and apply move I. The result is P again. Either sign at the new crossing works. This *stabilization* works on the right of a braid with any strand count. The two open braids have different numbers of ends, yet their closures agree. The permutation counts the cycles that matter in the closure. It remembers much more than the closure does about the positions visited on the way.

#practice[
+ Write the bottom row and cycles for $sigma_1 sigma_2$ on three strands. How many components appear after closure?
+ Give a word that undoes $sigma_2^(-1) sigma_1^2 sigma_3$ on four strands. Show where the first cancellation occurs.
+ Find the writhe and the linking number of the closure of the opening braid. Identify the self-crossing.
+ On four strands, draw the closures of $sigma_1 sigma_3^(-1)$ and $sigma_3^(-1) sigma_1$. Why is it safe to exchange these letters? Try exchanging $sigma_1$ and $sigma_2$ in the same way.
+ Show that closing a word $U V$ gives the same link as closing $V U$ when both words have the same strand count. Use the annular picture. Must the two open braids have the same permutation?
][
+ The rows are $1,2,3$, then $2,1,3$, then $2,3,1$. Start $1$ reaches position $3$, which reaches $2$, which reaches $1$. The single cycle $(1,3,2)$ gives one component.
+ Use $sigma_3^(-1) sigma_1^(-2) sigma_2$. Stacking it below the original word puts $sigma_3$ and $sigma_3^(-1)$ together. They cancel, exposing the two opposite pairs of first-position letters, then the second-position pair.
+ The signs are $+1,-1,+1$, giving writhe one. The middle crossing is between strands labeled $1$ and $3$, in the same component. The two mixed crossings are both positive, giving linking number one.
+ Positions $1,2$ and $3,4$ are disjoint. The first crossing can be moved down on its own side, leaving all the returns fixed. The other suggested exchange involves a shared position. For instance $sigma_1 sigma_2$ and $sigma_2 sigma_1$ on three strands yield rows $2,3,1$ and $3,1,2$. Fixed-end moves preserve the row.
+ Arrange the two blocks around one band. Reading just before $U$ gives $U V$. Move the reading cut to just before $V$ and you read $V U$ on the same closed diagram. Taking $U=sigma_1$ and $V=sigma_2$ gives the distinct rows just calculated for open braids.
]

= Bigger clocks for harder knots

Two closed braids can pass exactly the same tricoloring test. To look more closely, keep the update rule and change the clock. With $n >= 2$ available colors we still require
$ a+c equiv 2b quad ("mod " n) $
at a crossing with lower colors $a,c$ and upper color $b$. We count assignments that use any subset of the $n$ colors. Write this count as $F_n$.

On a four-hour clock, $a=c=0$ and $b=2$ is allowed. Our three-pencil description would forbid it. Fortunately the update proof works for any $n$. The curl uses $R_(b)(b)=b$, the double move uses $R_(b)(R_(b)(a))=a$ and the slide compares two expansions of $2a-2b+c$. Each identity is true in ordinary integers before taking any remainder. Thus $F_n$ is a link invariant.

== Carry a pair down a braid

#plate[
  #image("../art/knots-update.svg", width: 90%, alt: "The left crossing sends x and y to 2x minus y and x. The right crossing sends the same pair to y and 2y minus x.")
][On the left the strand of color $x$ goes over. On the right the strand of color $y$ goes over. The positions swap in both pictures.]

Place a pair $(x,y)$ at the top of a two-strand braid. Write $d=x-y$, always working modulo $n$. The picture on the left sends the pair to
$ (2x-y,x) = (x+d,y+d). $
The picture on the right subtracts $d$ from both entries. Either way their difference stays $d$. Every following step therefore uses the very same increment.

#worked[One test for all twists][
  For $sigma_1^k$ the bottom colors are $(x+k d,y+k d)$, even when $k$ is negative. Each closing arc runs straight back to its own position, with no more gaps. Both entries must return to their initial values. This happens exactly when $k d equiv 0$ modulo $n$.
]

#pagebreak(weak: true)
Try $n=6$ and $k=3$. The allowed differences are $0,2,4$. For each difference there are six choices of $y$, after which $x=y+d$ and every remaining color are forced. So $F_6=18$ for the trefoil.

== How many differences work?

Let $g=gcd(n,abs(k))$, the greatest common divisor. Write $n=g m$ and $k=g r$. The condition that $n$ divide $k d$ says exactly that $m$ divides $r d$. Now $m$ and $r$ share no prime factor. Every prime power needed for $m$ must come from $d$, so $d$ is a multiple of $m$. Conversely these multiples work. In the list $0,1,dots,n-1$ they are
$ 0,m,2m,dots,(g-1)m. $
For $k=0$ take $g=n$. All differences work in that case as expected.

#idea[The two-strand formula][
  Since there are $g$ differences and $n$ second entries,
  $ F_(n)(T(2,k)) = n gcd(n,abs(k)). $
  We canceled a common factor from the integer divisibility statement. Canceling a factor in a congruence while keeping the same modulus can lose solutions. In the example $3d equiv 0$ modulo six, $d=2$ would get lost.
]

Try to predict the picture for eight colors and four twists. The four possible differences are $0,2,4,6$. A choice such as $d=2$ sends the top pair $(3,1)$ around the cycle
$ (3,1) arrow.r (5,3) arrow.r (7,5) arrow.r (1,7) arrow.r (3,1). $
The pigments on a single component may vary, even though the ends of each outside arc have to match. The count for this link is $8 dot 4=32$.

The following pictures both accept nonconstant colorings modulo five. One has five crossings and the other has four. Could there be a sequence of moves between them?

#plate[
  #image("../art/knots-five.svg", width: 97%, alt: "Five positive crossings take 32 through 43, 04, 10 and 21 back to 32. On three strands the rows are 013, 403, 431, 041 and 013.")
][On the left the difference stays one on a five-hour clock. On the right check the successive rows from top to bottom, then follow each return.]

== The figure-eight knot

On the right read $E=(sigma_1 sigma_2^(-1))^2$ and close the braid. Its bottom row of strand labels is $3,1,2$, a single cycle. This is a diagram of the *figure-eight knot*. To count colorings start with any triple. Subtract its first color from every entry to write it as $(0,u,v)$. This works because subtracting the same color from both lower ends and from the upper strand keeps $a+c equiv 2b$ true. At the end restore the common color in $n$ possible ways.

#plate[
  #table(columns: 4,
    [After], [Left], [Middle], [Right],
    [start], [$0$], [$u$], [$v$],
    [$sigma_1$], [$-u$], [$0$], [$v$],
    [$sigma_2^(-1)$], [$-u$], [$v$], [$2v$],
    [$sigma_1$], [$-2u-v$], [$-u$], [$2v$],
    [$sigma_2^(-1)$], [$-2u-v$], [$2v$], [$4v+u$]
  )
][At each step change just the two affected columns. All entries are read modulo $n$.]

Set the last row equal to the first. The first position gives $v equiv -2u$. The second now gives $-4u equiv u$, or $5u equiv 0$. The third requires $3v+u equiv 0$, which after substitution is $-5u equiv 0$ again. Thus one condition on $u$ suffices, and $v$ is forced.

There are $gcd(n,5)$ choices of $u$ by the argument above. Restoring the common color gives
$ F_(n)(E) = n gcd(n,5) = F_(n)(T(2,5)). $
For $n=3$ the figure-eight knot looks like an unknot to the coloring test. For $n=5$ its count is $25$, five times the unknot’s count. Yet no choice of $n$ here will separate the two drawings in the figure. We will return to them with a different invariant.

#practice[
+ Starting with $(4,2)$ modulo seven, follow two positive crossings and one negative crossing. Check your result by the difference rule.
+ Find $F_6$ and $F_9$ for $T(2,9)$. Which of those clocks distinguishes it from the trefoil?
+ Give the four intermediate and final rows in the figure-eight picture, starting at $(0,1,3)$ modulo five. Verify closure.
+ Prove that on a two-hour clock $F_2=2^r$ for every link with $r$ components. Does that agree with the two-strand formula?
+ Prove that $T(2,k)$ and $T(2,j)$ are different whenever $k$ and $j$ are distinct positive odd integers. Choose a clock that must work, even when both numbers are composite.
][
+ The difference is two. The rows are $(6,4)$, then $(1,6)$, then $(6,4)$. The net exponent is one, so adding two once to both starting entries gives the same answer.
+ The counts are $6 gcd(6,9)=18$ and $9 gcd(9,9)=81$. For $k=3$ they are $18$ and $27$. The nine-hour clock distinguishes them.
+ The rows are $(4,0,3)$, $(4,3,1)$, $(0,4,1)$ and $(0,1,3)$. For instance, $2 dot 3-0=6 equiv 1$ in the second step. The last row returns the starting colors to their own positions.
+ Modulo two, $2b-a equiv a$, so a component never changes color at a gap. Each component independently chooses a color because every constant-on-components assignment satisfies the rule. For two-strand closures the count is two for odd exponent and four for even, exactly $2 gcd(2,abs(k))$.
+ Suppose $j>k$ and take $n=j$. Then $F_(j)(T(2,j))=j^2$ while $F_(j)(T(2,k))=j gcd(j,k) <= j k < j^2$. The larger clock reveals a difference even if the two numbers share several factors. In particular there are infinitely many knot types.
]

= A sheet of paper with a knotted edge

Can you make a piece of paper with a trefoil for its entire boundary? Take two rectangular cards and three narrow strips. Put the cards side by side, with space for the strips between them. Mark three intervals on each facing edge, leaving gaps between the marks.

Tape the left end of a strip to a mark on the left card. Give the strip half a turn and tape the other end to the corresponding mark on the right card. Look from above. The edge running from upper left to lower right should go over its partner. Repeat with the other two strips. Allow each strip room to twist.

#plate[
  #image("../art/knots-disks.svg", width: 99%, alt: "Two upright cards have three opposed marks on their facing edges. Adding three bands makes three crossings with the same overpass. Boundary arrows run down the inner edges and up the outer ones.")
][The dotted lines on the right are seams. Trace only the dark outer edge, following the arrows. Count your trips across the space between the cards.]

You cross the space six times before returning to the start. The edge contains the three positive swaps of P with its two returns on opposite sides. You can move the left return around to the right by lifting it clear of the rest and taking it around the outside. The resulting knot is our trefoil.

Walk with the paper on your left. This selects opposite faces of the two cards. Every half twist agrees with that choice. The sheet is *orientable*, meaning you can carry a choice of face continuously across it without returning reversed.

== From any diagram to a sheet

A *Seifert surface* is a compact, connected, orientable sheet in space whose whole boundary is the given oriented knot, with its prescribed direction. We use polygonal sheets, possibly rounded, with no self-intersections.

#plate[
  #image("../art/knots-smooth.svg", width: 97%, alt: "Two incoming arrows at the top of a crossing continue straight downward in the smoothing. The two sides of a twisted band restore the original crossing.")
][First erase the crossing by matching incoming ends to outgoing ends without crossing. Later the two edges of a half-twisted strip put it back.]

Near each crossing there are two ways to reconnect adjacent ends without making an intersection. Exactly one carries the arrows through. To see this, turn the picture until the two incoming ends are at the top. A connection across the top would join two inputs. So make the two vertical connections. This is *oriented smoothing*.

Do this at every crossing, remembering each site and which strand was above. The result is a collection of disjoint oriented circles in the plane, called *Seifert circles*. Each can be a very irregular shape.

The two smoothed arcs at one site belong to different circles. If they belonged to a single circle, the narrow space between them would be on its right along one arc and on its left along the other. A simple oriented circle has its inside consistently on one side. The narrow space is connected and avoids the curve, so this is impossible.

Fill the circles with disks, lifting inner disks higher than enclosing ones. At each site attach a strip between the two marked intervals. Let it rise steeply near both ends and make the half twist above both disks. Choose the twist by the original overpass. Keep each strip over its own small window. Any other disk covering that window encloses both circles, so lies lower than both attachments.

The original arrows induce a choice of face on each disk, keeping the disk to the walker’s left. These choices extend over a strip since the two arrows at its ends run in parallel and the strip makes half a turn. The boundary now follows the original diagram, including every height comparison. Following the one boundary visits every disk and band, so the surface is connected.

#pagebreak(weak: true)
== Counting the handles

A polygonal surface cut into disk faces has *Euler characteristic* $chi=V-E+F$, where $V,E,F$ count vertices, edges and faces. Splitting an edge adds one vertex and one edge. Dividing a face by a new edge adds one edge and one face. Both leave $chi$ unchanged. We use the standard surface theorem that this number is independent of the subdivision, and that a connected orientable surface with $g$ handles and $b$ boundary circles has
$ chi = 2-2g-b. $
A sphere starts with $2$. Removing a disk drops the count by one. Adding a handle removes two disks and joins their rims by a tube, which contributes zero. The *genus* $g$ counts handles.

#plate[
  #image("../art/knots-bandcount.svg", width: 97%, alt: "The marked ends of the two facing intervals already supply four vertices. A rectangular strip adds two long edges and one face.")
][Mark the attachment intervals before counting. The two short edges are already on the cards. A twist changes the placement in space but keeps these counts.]

Each disk contributes one. A strip adds two long edges, one face and no vertices, changing $chi$ by $-1$. With $s$ Seifert circles and $c$ crossings the result is $s-c$. For a knot $b=1$, so the genus of the constructed surface is
$ g = (1-s+c)/2. $

#worked[Does the trefoil need its handle?][
  Our two disks and three bands give $chi=-1$ and $g=1$. The *genus of a knot* is the minimum genus among all its Seifert surfaces. Usually one construction gives just an upper bound.

  A genus-zero orientable sheet with one boundary is a disk, by the classification of surfaces. A knot bounding such a disk is unknotted. Round off the sheet and shrink its boundary along nested circles in disk coordinates until it sits in one tiny flat patch. The motion extends to space by isotopy extension from Lesson 1. The tricoloring proof forbids this for the trefoil. Its genus is exactly one.
]

== The same cards, a different boundary

Turn the middle strip the other way. Before tracing, predict which counts will change. The cards still contribute two, the strips subtract three and the permutation is still a swap. This sheet has one boundary and one handle.

#plate[
  #image("../art/knots-reverse.svg", width: 90%, alt: "Only the middle strip now passes its upper right edge over its upper left. In the boundary diagram the swaps are positive, negative and positive.")
][The new middle twist reverses the crossing. The outside arcs return the left and right positions separately.]

The first two crossings of the edge now cancel by move II. The last comes out as a curl. An unknot can bound both a flat disk and this much more elaborate sheet. This illustrates why the minimum matters in the definition of knot genus.

The general construction is useful even for complicated braid words. The downward orientations smooth every crossing to vertical strands. On closing an $n$-strand braid this gives exactly $n$ circles. Whenever the closure is a knot we can read the genus of this particular surface straight from the word length and the number of strands.

#practice[
+ Smooth a drawing of a single curl on an otherwise round circle. Find $s,c$ and the genus of the resulting surface.
+ Apply the braid rule to $T(2,5)$ and the figure-eight word in Lesson 6. Find an upper bound for each knot’s genus. For which can you already prove equality?
+ Connect two disks by just two of the strips in the card experiment. Count the boundary components and determine the surface type.
+ A proposed Seifert circle count for a knot with eight crossings is four. Give a numerical reason to check the count again.
+ Add a canceling pair of letters to $sigma_1^3$ on two strands. Compare the resulting surface genus to that of the original trefoil surface. What would happen instead if you added one crossing by the stabilization of Lesson 5?
][
+ The smoothing separates a tiny circle from the main one. With $s=2,c=1$ the genus is $(1-2+1)/2=0$. Two disks joined by a single strip form a disk.
+ For $T(2,5)$ the bound is $(1-2+5)/2=2$. For the figure-eight it is $(1-3+4)/2=1$. The five-color test rules out a disk for both, so the figure-eight genus is one. For $T(2,5)$ our present bounds still allow one or two.
+ The two swaps give the identity permutation, so there are two boundary circles. The surface is connected and orientable with $chi=2-2=0$. Thus $0=2-2g-2$ gives $g=0$. A sphere with two disks removed is an annulus. Here its boundary circles form a Hopf link.
+ The formula gives $(1-4+8)/2=5/2$. A handle count is a whole number. Either the diagram is being misread, the smoothing does not follow the orientation everywhere, or the boundary has more than one component.
+ The word has length five on two strands, giving genus two. The canceling pair leaves the knot type alone, so the knot still has genus one. Stabilization gives length four on three strands, yielding $(1-3+4)/2=1$. It adds both a disk and a strip.
]

= Add up every smoothing

The two knots in Lesson 6 have equal coloring counts on every clock. Both have one component. Look again at their crossings. In making a Seifert surface we always chose the smoothing that followed the arrows. What information could we collect by trying *both* choices, everywhere?

Erase the arrows on the link for now. At a crossing, start from each ray of the overpass and turn counterclockwise to the next ray underneath. Join each pair you have just matched. Call this the A choice. The other pairing of adjacent ends is the B choice.

#plate[
  #image("../art/knots-resolve.svg", width: 92%, alt: "When the descending left strand goes over, A pairs each side vertically and B joins the two top ends and the two bottom ends. The opposite crossing interchanges these rules.")
][Follow each curved arrow, starting on the overpass. Switching the crossing exchanges the two choices. Turning the whole page preserves them.]

Draw the two smoothings of a crossing on two scraps of paper and rotate each scrap a quarter turn. A vertical pairing has become a cap at the top and a cup at the bottom. This explains why naming a choice by the direction of its lines alone would depend on how you held the page.

== From pictures to powers

A *state* is a complete list of choices, one at each crossing. On a diagram with $c$ crossings each new choice doubles the list, giving $2^c$ states. Once we carry out all choices we have a collection of disjoint circles.

Count the A choices $a$, B choices $b$ and resulting circles $k$. While $a+b=c$, finding $k$ requires tracing the circles.

#pagebreak(weak: true)
A change at one crossing can merge two circles or split one into two.

Give every A choice a factor $A$ and every B choice a factor $A^(-1)$. Here $A$ is a letter for arithmetic, like the $x$ of algebra. The label B stands for the other choice. All the factors together give $A^(a-b)$. A sum of terms with positive, zero or negative integer exponents is called a *Laurent polynomial*. Combine matching exponents in the usual way. For example,
$ (A^3 + 2 A^(-1)) A^(-2) = A + 2 A^(-3). $

We also give each circle beyond the first a factor
$ delta = -A^2-A^(-2). $
Why this peculiar price for a circle? With it, two opposite crossings will cancel. We will prove that in the next lesson.

#idea[The Kauffman bracket][
  For a nonempty closed diagram $D$, add the state weights
  $ ⟨ D ⟩ = sum_("states") A^(a-b) delta^(k-1). $
  A single circle has bracket one. Two circles have bracket $delta$. In both cases there is one state, the empty list of choices.
]

It helps to evaluate the bracket one crossing at a time. Group all states according to the choice at a designated crossing. After removing that choice the remaining lists are precisely the states of the two smaller diagrams $D_A$ and $D_B$. Thus
$ ⟨ D ⟩ = A ⟨ D_A ⟩ + A^(-1) ⟨ D_B ⟩. $
A circle already free of crossings stays a circle in every state. If the remaining diagram is nonempty, deleting that free circle multiplies the smaller diagram’s bracket by $delta$ to recover the original.

== A complete four-state calculation

Take the two positive swaps of $T(2,2)$. Give each swap either the two vertical connections, A, or the cap and cup, B. Keep both returns fixed.

#plate[
  #image("../art/knots-states.svg", width: 99%, alt: "AA has two nested circles. AB and BA each have one circle. BB has two circles, one of them between the two rows of choices.")
][The first letter is for the upper crossing. In BB a cup meets a cap to make the small circle in the middle.]

#worked[The Hopf link][
  AA gives $A^2 delta$. The middle states give $A A^(-1) = 1$ each. BB gives $A^(-2) delta$. Altogether
  $ ⟨ D ⟩ &= (A^2 + A^(-2)) delta + 2 \
    &= -(A^2+A^(-2))^2 + 2 \
    &= -A^4-A^(-4). $
  The mixed term in the square contributed $-2$, canceling the $+2$. Counting a factor for the first circle as well would multiply the whole answer by an unwanted $delta$.
]

== What a curl costs

Compare a simple arc with one formed into a positive curl. We put arrows back just to identify the sign. Keep the rest of the closed diagram fixed.

#plate[
  #image("../art/knots-curl.svg", width: 99%, alt: "A strand travels up and right over the crossing, loops left and passes underneath toward the right. A smoothing leaves a circle above the strand and B leaves just a bent strand.")
][The A choice separates a circle. The B choice gives an ordinary bent arc. Straighten either remaining arc to match the outside.]

Write $Q$ for the bracket of the diagram with no curl at that spot. The diagram with the positive curl has bracket
$ A delta Q+A^(-1)Q = (-A^3-A^(-1)+A^(-1))Q = -A^3 Q. $
Switching the crossing gives a negative curl. Its factor is $A + A^(-1)delta = -A^(-3)$. The two factors are reciprocals. The bracket records a curl in a particularly simple way, by flipping the sign and shifting every exponent by the same amount.

We already know exactly how to count the signed total of curls introduced by a sequence of moves. Writhe changes by $+1$ for each new positive curl and $-1$ for each negative one, while II and III leave it alone. Keep that fact in mind as we test the bracket at the other moves.

#practice[
+ A state of a seven-crossing drawing has five A choices and three circles. Give its weight, then expand all powers of $delta$.
+ A drawing consists of three separate circles. Find its bracket. How does adding a positive curl to one of the circles change it?
+ Check the bracket of the closure of $sigma_1$ directly from its two states. Compare with the positive curl rule.
+ The two-swap word $sigma_1 sigma_1^(-1)$ closes to an unlink. List the four state weights and show their sum is $delta$.
+ For the three positive swaps of P, group states by the number $r$ of B choices. Find the circle count for each group and write the bracket as a sum of four terms involving $delta$.
][
+ There are two B choices, so the weight is $A^3 delta^2$. Since $delta^2=A^4+2+A^(-4)$, the expanded weight is $A^7+2 A^3+A^(-1)$.
+ With three circles each beyond the first contributes $delta$, hence $delta^2$. A positive curl multiplies that by $-A^3$, giving $-A^3 delta^2$.
+ The A choice leaves two vertical strands and two circles on closing. Its weight is $A delta$. The B choice joins the two returns into a single circle, of weight $A^(-1)$. Their sum is $-A^3$, as expected for a circle with a positive curl.
+ The lower swap has A and B exchanged compared with the four pictures. Thus AA contributes $A^2$, AB contributes $delta$, BA contributes $delta$ and BB contributes $A^(-2)$. Their sum is $A^2+A^(-2)+2delta=delta$.
+ No B gives two circles. A single B joins the returns into one. Each further B creates a circle between consecutive cap-and-cup levels, with straight pieces extending it as needed. Thus $r=1,2,3$ give $1,2,3$ circles. There are three possible locations of a single B or a single A. The total is $A^3 delta+3A+3A^(-1)delta + A^(-3) delta^2$.
]

= Why the bracket works

A crossing in a diagram with twenty crossings is part of more than a million states. If two of those crossings cancel in a small window, do we really have to list the states again?

Cover everything except the window. A list of choices inside the window can produce little closed circles, plus paths joining the ends on the rim. Remove the little circles at a cost of $delta$ each. Every way of completing the drawing outside will supply at least one further circle through those ends. This is why we can remove *all* the interior circles even though the first circle in a closed diagram costs nothing.

== Keep the ends in view

Let $I$ name two vertical strands and $E$ the cap and cup. We will add such pictures with polynomial coefficients. Read $p I+q E$ as an instruction to complete the outside first with the picture $I$, then with $E$, and add the two brackets weighted by $p$ and $q$.

Multiply pictures by stacking the first above the second. Distribute over sums because a state of the stack makes independent choices in the two windows, and the weights multiply before we count circles.

#plate[
  #image("../art/knots-e.svg", width: 96%, alt: "I is two vertical strands. E joins the top ends to each other and the bottom ends to each other. Stacking E on E gives E with one closed circle in the middle.")
][Stack two copies of $E$. A middle circle comes away and the four ends are paired as in $E$. Hence $E^2 = delta E$.]

Inserting $I$ above or below just lengthens strands. So $I I=I$ and $I E=E I=E$. For crossing pictures let $X$ be the left-over-right swap and $Y$ the reverse. Use the smoothing chart in Lesson 8 to check that
$ X=A I+A^(-1)E, quad Y=A^(-1)I+A E. $

#worked[Move II determines the circle factor][
  Distribute the four terms, then use the stacking rule.
  $ X Y &= I+A^2 E + A^(-2) E + E^2 \
    &= I + (A^2+A^(-2)+delta)E. $
  The unwanted $E$ term vanishes precisely with our choice $delta=-A^2-A^(-2)$. The same computation gives $Y X=I$. These are exactly the canceling pairs in move II, and the equalities work with any fixed exterior.
]

== Three positions

On three vertical strands write $E_1$ for the cap and cup in positions one and two, with position three left straight. Let $E_2$ act in positions two and three instead. Now $I$ means three straight strands. We still have $E_i^2=delta E_i$. But exchanging the order of two different pictures can change which free ends they join.

#plate[
  #image("../art/knots-efe.svg", width: 94%, alt: "In the three-layer stack the outer layers cap the left two positions. The middle layer caps the right two. The surviving pairing joins both left pairs separately and connects the right ends.")
][Follow the long arc from the top right of the stack. It emerges at the bottom right. The other four ends and the lack of internal circles confirm the equality.]

The picture proves $E_1 E_2 E_1=E_1$. Exchanging left and right gives $E_2 E_1 E_2=E_2$. We can now test III without drawing eight separate states on each side.

Let $X_i=A I+A^(-1)E_i$. In $X_1 X_2 X_1$ choose the number of $E$ terms used. Zero gives $A^3 I$. One gives $A(2 E_1+E_2)$ because the first and third factors both offer $E_1$. Two and three contribute, respectively,
$ A^(-1)(E_1 E_2 + E_1^2 + E_2 E_1), quad A^(-3)E_1 E_2 E_1. $
Substitute the two stacking identities. The coefficient of $E_1$ becomes
$ 2 A + A^(-1) delta + A^(-3) = A. $
Thus the whole expansion is
$ A^3 I + A(E_1+E_2) + A^(-1)(E_1 E_2+E_2 E_1). $
Now interchange subscripts one and two. The expression stays put. This proves $X_1 X_2 X_1=X_2 X_1 X_2$, the slide of Lesson 2.

== All ways of sliding

A slide has one highest strand, one middle and one lowest. Since each pair crosses once, the six ends around the rim occur in the order $a,b,c,a,b,c$. Bend the window to put the first three above the other three. The previous calculation treats the case $a$ over $b$ over $c$.

#plate[
  #image("../art/knots-mixed.svg", width: 92%, alt: "Top positions are a, b and c. On the left the crossings are positive in positions 1 then 2, then negative in 1. On the right they are negative in 2, then positive in 1 and 2.")
][Here $a$ is above $c$, and $c$ is above $b$. The signs under each picture list the swaps from top to bottom with all strands read downward.]

For this new height order start with the proven equality. Stack $Y_2$ above both sides and $Y_1$ below both. The inverse pairs disappear and leave
$ Y_2 X_1 X_2 = X_1 X_2 Y_1. $
The picture shows these sides in reverse order. Interchanging subscripts gives the case in which $b$ is above $a$ above $c$. These three cases and their height reversals exhaust the six orders. Height reversal just exchanges $A$ and $A^(-1)$ throughout an identity, keeping $delta$ fixed. Since the bracket ignores arrows, we have covered every orientation too.

#pagebreak(weak: true)
== Correct the curls

Move II adds opposite signs, and III keeps all signs. The only remaining change to account for is move I.

Suppose we try a correction factor $f(w)$ depending just on writhe. We want a circle to keep value one, giving $f(0)=1$. We want a positive curl to have no effect after correction, giving
$ f(w+1)(-A^3)=f(w). $
Thus increasing writhe by one must multiply the correction by $(-A^3)^(-1)$. Starting from zero, step forward for positive writhe and backward for negative writhe. This determines the correction for every integer.

#idea[The normalized bracket][
  For an oriented diagram put
  $ P_(D)(A) = (-A^3)^(-w(D)) ⟨ D ⟩. $
  A positive curl multiplies the bracket by $-A^3$ and increases writhe by one. This inserts the reciprocal factor in front. A negative curl does the reverse. Thus $P_D$ is unchanged by all moves and is an invariant of the oriented link.
]

For a knot, reversing its orientation reverses both arrows at every crossing. Every sign remains the same and the bracket has no arrows in its definition. The normalized polynomial is therefore an invariant of the knot even if we leave its orientation unspecified.

#practice[
+ Reduce $E^4$ to a multiple of $E$. How many internal circles would you see in the stack?
+ Use $X=A I+A^(-1)E$ to compute $X E$ and $E X$. Simplify both coefficients.
+ Explain with a drawing or by tracing ends why $E_1 E_2$ and $E_2 E_1$ are different pairings.
+ Reduce $E_1 E_2 E_2 E_1 E_2 E_1$. Check the number of leftover circle factors.
+ A diagram has writhe $-2$ and bracket $-A^4-A^(-4)$. Compute the normalized expression. Add a negative curl to these data and check directly that the result stays put.
][
+ Each additional $E$ after the first creates a new circle where a cup meets a cap. Repeating $E^2=delta E$ gives $E^4=delta^3 E$, with three circles.
+ Both products give $(A + A^(-1)delta)E$. Substitution gives $(A-A-A^(-3))E=-A^(-3)E$. This is the factor for a negative curl.
+ The top left end in $E_1 E_2$ joins the top middle end immediately. In $E_2 E_1$ it runs down through the left position, across the lower cap, then around the upper cup and out at the bottom right. The two partners differ.
+ Replace the adjacent $E_2^2$ by $delta E_2$. What remains is $delta E_1 E_2 E_1 E_2 E_1$. Twice replace the first three letters by $E_1$. The result is $delta E_1$, with one internal circle.
+ The correction is $(-A^3)^2=A^6$, so the result is $-A^10-A^2$. A negative curl gives writhe $-3$ and bracket $A+A^(-7)$. Multiply by $(-A^3)^3=-A^9$ to get $-A^10-A^2$ again.
]

= Which hand tied the knot?

Hold a trefoil up to a mirror. A right glove becomes a left glove. A flexible loop has much more freedom than a glove. Could it twist into the reflected shape?

Reflect the cord in the plane of its diagram. This switches every overpass with the underpass beneath it. Our mirror pictures keep the projected curve in place, so the arrows are easy to compare.

#plate[
  #image("../art/knots-mirror.svg", width: 96%, alt: "In the first trefoil the strand descending on the upper left goes over. All three crossing heights are switched in its mirror, changing writhe from 3 to −3.")
][Every height comparison is reversed. Check one crossing in each diagram with the smaller-turn test.]

A knot is *chiral* if it is inequivalent to its mirror. If the two are equivalent the knot is called *amphichiral*. To detect chirality we want an invariant that sometimes changes under reflection.

== Reflection in algebra

Write $D^*$ for the mirror diagram. The state that made a particular collection of circles in $D$ still makes those circles in $D^*$ if we exchange every A and B. Its exponent $a-b$ changes sign. Replacing $A$ with $A^(-1)$ keeps $delta=-A^2-A^(-2)$ fixed. Consequently
$ ⟨ D^* ⟩ (A) = ⟨ D ⟩ (A^(-1)). $
The writhe also changes sign. Inverting $A$ in the correction factor sends $(-A^3)^(-w)$ to $(-A^(-3))^(-w)=(-A^3)^w$. Thus the *normalized* polynomial behaves just as simply. Reverse all its exponents to get the polynomial of the mirror.

Turning all arrows around on one knot preserves the signs. Both tangent directions reverse while the overpasses stay above.

#worked[The two trefoils][
  Return to the last problem of Lesson 8. For the three positive swaps the bracket is
  $ A^3 delta+3A+3A^(-1)delta+A^(-3)delta^2. $
  Substitute $delta=-A^2-A^(-2)$ and group the contributions.
  $ (-A^5-A)+3A+(-3A-3A^(-3)) $
  $ + (A+2 A^(-3)+A^(-7)). $
  The plain $A$ terms cancel. We get $-A^5-A^(-3)+A^(-7)$. The writhe is three, so multiply by $-A^(-9)$ to get
  $ P_(D)(A)= A^(-4)+A^(-12)-A^(-16). $
  Its mirror has $A^4+A^12-A^16$. They differ, so the trefoil is chiral.
]

#plate[
  #image("../art/knots-axis.svg", width: 98%, alt: "The first trefoil has coefficients −1 at power −16, 1 at −12 and 1 at −4. In its mirror the same heights sit at powers 16, 12 and 4.")
][The dot at each power gives its coefficient. The trefoil’s three dots to the left of zero reflect into the mirror’s three dots on the right.]

This polynomial gives the *Jones polynomial* in a common variable convention by putting $A=t^(-1/4)$, so $A^(-4)=t$. The trefoil just studied has Jones polynomial $t+t^3-t^4$. Under reflection replace $t$ by $t^(-1)$. We will keep $A$ in our calculations because the two smoothing factors are particularly easy to see.

== Sixteen states with a surprise

Now try the figure-eight knot $E$ from Lesson 6, the closure of $(sigma_1 sigma_2^(-1))^2$. The two negative crossings have the opposite smoothing chart from the other two. For instance AAAA now means vertical, cap and cup at positions two and three, vertical, then the same cap and cup. Count the circles in each of the following states.

#plate[
  #image("../art/knots-estates.svg", width: 98%, alt: "In AAAA three circles include a small oval between the two right-side smoothings. ABAB gives three nested circles. All four cap and cup pairs in BABA close into one long loop.")
][AAAA has a middle circle and two others. ABAB is entirely vertical before closure. BABA has a single long circle.]

The table counts states grouped by how many B choices they use, with the single exception in the middle row separated out. To reproduce it, begin with the four-letter lists, replace a letter in position one or three by $I$ for A and $E_1$ for B, and one in position two or four by $E_2$ for A and $I$ for B. Trace the three returns.

#plate[
  #table(columns: 4,
    [B choices], [Number of states], [Circles], [Contribution],
    [0], [1], [3], [$A^4 delta^2$],
    [1], [4], [2], [$4A^2 delta$],
    [2], [5], [1], [$5$],
    [2 in ABAB], [1], [3], [$delta^2$],
    [3], [4], [2], [$4A^(-2)delta$],
    [4], [1], [3], [$A^(-4)delta^2$]
  )
][Check that the counts sum to sixteen. The writhe is zero, so the contributions already sum to the normalized polynomial.]

Use $A^2+A^(-2)=-delta$. The two rows with four states contribute $-4 delta^2$ together. The sum becomes
$ (A^4+A^(-4)-3) delta^2 + 5. $
Substitute $delta^2=A^4+2+A^(-4)$ to obtain
$ P_(E)(A)=A^8-A^4+1-A^(-4)+A^(-8). $
This time reversing the exponents gives the same answer. A difference would prove chirality. For a positive proof of equivalence we need a way of moving the knot.

== A braid proof of symmetry

Write $p=sigma_1$, $q=sigma_2$ and $H=p q p=q p q$, using the slide move. Then
$ H p=(q p q)p=q H, quad H q=(p q p)q=p H. $
Multiplying on the right by $H^(-1)$ shows that sandwiching $p$ between $H$ and $H^(-1)$ turns it into $q$, and vice versa. The same holds for the inverses. Insert $H^(-1)H$ between neighboring letters to see that the sandwich exchanges the letters of a whole word one by one.

The mirror of our braid is $(p^(-1)q)^2$. Give it this sandwich. Its closure is unchanged because we can move the reading cut past $H$ and cancel $H^(-1)H$. The new word is $(q^(-1)p)^2$. Move the cut past the first letter. The word is now $(p q^(-1))^2$, exactly our original. This proves the figure-eight knot is amphichiral.

#practice[
+ Write the Jones polynomial of the mirror of the three-positive-swap trefoil in the variable $t$. Evaluate both trefoil polynomials at $t=1$. What information has that substitution lost?
+ Find the normalized polynomial for the closure of $sigma_1^2$ with both strands directed down. Reverse just one component and find it again.
+ Trace the AABB and ABBA states of the figure-eight braid. Which entries of the table do they account for?
+ Prove $H p^(-1)H^(-1)=q^(-1)$ by multiplying it by a known expression. Why can we exchange the two letters in a long word without changing its closure?
+ A knot has normalized polynomial $A^8-A^4+1-A^(-4)+A^(-8)$. Can this test distinguish it from either trefoil? What question about its mirror remains if you have only this polynomial?
][
+ Replace $t$ with $t^(-1)$ to get $t^(-1)+t^(-3)-t^(-4)$. At one both give $1+1-1=1$. That single numerical value loses the directions of the exponents which detected the two hands.
+ The bracket is $-A^4-A^(-4)$. Writhe two gives a factor $A^(-6)$, hence $-A^(-2)-A^(-10)$. Reversing one component changes both signs but leaves the bracket unchanged. Now the factor is $A^6$, giving $-A^10-A^2$.
+ AABB gives $I E_2 E_1 I$, and ABBA gives $I I E_1 E_2$. In each case the top cap and bottom cup use different pairs of positions. On closing, the remaining long arc joins these pairs through the third position into one circle. They contribute two of the five unit terms.
+ Multiply $H p^(-1)H^(-1)$ by $H p H^(-1)=q$. The middle pairs cancel to give the identity, so the first expression is $q^(-1)$. Adjoining $H$ above and $H^(-1)$ below does this exchange letter by letter. Cyclically moving the top block to the bottom of the closure allows the two extra blocks to cancel.
+ The exponent zero has coefficient one, while each trefoil has coefficient zero there. This distinguishes the knot from both trefoils. Its polynomial agrees with its own reversal. We still need either an equivalence with its mirror or a different invariant that separates the pair.
]

= How small can a diagram be?

The figure-eight polynomial runs from exponent $-8$ to exponent $8$. Its *span*, the largest exponent with nonzero coefficient minus the smallest, is sixteen. The trefoil polynomial runs from $-16$ to $-4$, a span of twelve. In both cases dividing by four gives the crossing count on the page. Is there a reason?

Multiplying by any one nonzero term shifts all exponents by the same amount, so the normalization factor leaves the span alone. We can study the uncorrected bracket. Our goal is an upper bound for the span of *any* drawing with $c$ crossings. Turned around, it will give a lower bound for the crossing number.

== Switch one smoothing

For a state of $k$ circles and choices counted by $a,b$, the weight is $A^(a-b)(-A^2-A^(-2))^(k-1)$. Choose $-A^2$ from every parenthesis to get the highest exponent $a-b+2(k-1)$. The lowest is $a-b-2(k-1)$.

#plate[
  #image("../art/knots-switch.svg", width: 92%, alt: "Outside the window the left ends join one another, and so do the right ends. Vertical pairings inside complete two loops. A cap and cup inside give one.")
][Change only the inside of the dashed window. Reading toward the right merges two circles. Reading back splits one.]

In every state, switching one choice changes the circle count by exactly one. Inside the window, two disjoint paths pair the four ends in one of two ways. Outside the window, there are again two disjoint paths among those ends, plus any circles that never reach the window. The outside can only have the same two pairing options. To see this, think of the page as part of a sphere. The outside of the little disk on the sphere is another disk. Paths joining alternating ends there would have to meet. Of the two inside pairings one matches the outside, making two circles, and the other makes one long circle.

== Two special states

Write $s_A$ for the number of circles in the all-A state. Write $s_B$ for the all-B count. Begin with all A and switch one choice at a time to B. With each switch $a-b$ drops by two and $2(k-1)$ changes by two in either direction. So the highest available exponent either stays put or drops by four. Starting at all B and going the other way, the lowest exponent stays put or rises by four.

Every state can be reached in this fashion. Adding the terms may cause cancellations, keeping all surviving exponents inside the interval
$ -c-2(s_B-1) <= "exponent" <= c+2(s_A-1). $
Our span is at most $2c + 2(s_A+s_B-2)$. Now we need to relate the two circle counts. Merely bounding them one at a time would waste information.

== A graph of the circles

Make a vertex for each all-A circle. At each smoothed crossing draw an edge between the vertices of the two arcs in that window. If both arcs lie on the same circle, this edge goes back to its starting vertex. Several edges are allowed between a pair of vertices.

#plate[
  #image("../art/knots-graph.svg", width: 89%, alt: "Vertices X, Y and Z represent the outer, second and middle circles of the all-A state. Site 1 joins X to Y, site 3 joins X to Z, and sites 2 and 4 both join Y to Z.")
][The all-A state of the figure-eight has circles $X,Y,Z$. Dashed connectors mark the original crossing sites, numbered from the top of the braid.]

For a knot this graph is connected. Follow the original cord. At every crossing you can move between the two smoothed arcs by the corresponding graph edge. The cord visits the whole drawing, so the graph links all its circles.

Start at one vertex, then pick an edge reaching a new vertex. Keep adding one edge to a new vertex until all have been reached. Connectedness guarantees you can continue. The $s_A-1$ chosen edges form a *spanning tree*. In the example, edges 1 and 2 suffice.

Switch those sites from A to B in the order chosen. At each step a new circle joins the one formed so far. Indeed, the new vertex’s circle has never been touched by any earlier switch. After $s_A-1$ mergers there is exactly one circle. Now switch every remaining site to B. Each can add at most one. Thus
$ s_B <= 1 + (c-(s_A-1)), quad s_A+s_B <= c+2. $

#idea[The span bound][
  A knot diagram with $c$ crossings and nonzero bracket satisfies
  $ "span" <= 2c+2(s_A+s_B-2) <= 4c. $
  Every diagram of the knot has the same normalized polynomial, so every diagram needs at least one quarter of its span in crossings.
]

This proves that four crossings are necessary for the figure-eight. It also supplies a method for recognizing exact minima in whole families without expanding large polynomials.

== Making the highest and lowest terms survive

Suppose at every all-A site the two arcs belong to different circles. Then the *first* switch toward any other state has to merge two circles. Its highest available exponent drops by four, and no further switch can raise it. So the top term of all A is alone and survives. The analogous test for all B saves the lowest term. A diagram satisfying both tests is called *adequate*.

#plate[
  #image("../art/knots-extremes.svg", width: 96%, alt: "A five-swap braid sits between its two extreme states. All A leaves two nested circles. All B makes four small ovals and one longer circle.")
][For five positive swaps the all-A state has two circles. All B gives four little circles between levels and one long outside circle.]

#worked[All positive two-strand knots][
  Let $k$ be odd and at least three. For $T(2,k)$ the all-A count is two. Every site uses both circles. The all-B count is $k$, with one circle between each consecutive pair of levels and one outside. At any site the cap and cup belong to different circles.

  Both end terms survive, and $s_A+s_B=2+k$ reaches the tree bound. The span is exactly $4k$, proving the drawing minimal. Taking $k=5$ finally separates the two knots from Lesson 6. One has span twenty and the other sixteen, even though all our clock counts agree.
]

#practice[
+ A knot polynomial has nonzero end terms in powers $-28$ and $-8$. What diagrams can you exclude? What additional evidence would give the exact crossing number?
+ In the graph shown, switch sites 1 and 2 first. What are the circle counts after each switch? Why do both remaining switches have to split a circle?
+ For a positive two-strand knot with odd $k >= 3$, find the greatest and least exponents after normalizing. Deduce chirality.
+ Add one positive curl to the adequate three-crossing diagram P. How do its span and crossing count change? Which of the two first-switch tests fails?
+ Prove that every power appearing in the normalized polynomial of any knot is a multiple of four. Begin with the oriented smoothing from Lesson 7 and track a switch. What does this say about the substitution $A=t^(-1/4)$?
][
+ The span is $-8-(-28)=20$, requiring at least five crossings. This excludes every drawing with four or fewer. An actual five-crossing drawing of the knot would attain the lower bound.
+ Site 1 joins $X,Y$, leaving two circles. Site 2 adds $Z$ to the merger, leaving one. To reach the all-B count of three in two switches, both must split.
+ The bracket extremes are $k+2$ and $-k-2(k-1)=2-3k$. Writhe $k$ shifts both by $-3k$. Thus the greatest normalized exponent is $2-2k$ and the least $2-6k$. Both are negative. Their reflected partners are positive, so the mirror has a different polynomial.
+ The crossing count rises from three to four, while the span remains twelve because the curl only shifts and negates the bracket. For a positive curl, A gives an extra tiny circle, and B gives one bent arc. In the all-B state the switch at that curl splits a circle, failing the B test.
+ At the oriented smoothing a positive crossing uses A and a negative one B. Thus $a-b=w$. With $s$ Seifert circles the highest normalized power of this state is $w+2(s-1)-3w=2(s-1-w)$. The genus formula makes $s-1-c$ even, and $c-w$ is twice the number of negative signs. The exponent is a multiple of four. Each switch changes it by zero or four in either direction, and lower terms in a state differ by multiples of four. Summing and canceling preserve the property. The resulting Jones polynomial therefore uses integer powers of $t$.
]

= Two knots on one cord

Tie one trefoil in a long piece of string. Tie a second farther along. Fasten the ends together. Can two trefoils of opposite hands cancel, as two opposite braid letters do?

Begin with oriented knot diagrams $K,L$ drawn in disjoint disks. Cut away a tiny outside arc of each. Join the four loose ends by two parallel paths respecting the arrows, with no new crossings. The result is a *connected sum*, written $K \# L$. Think of splicing two cords as a way to create a new problem. Once the connections are in place our equivalence rules again forbid all cutting.

#plate[
  #image("../art/knots-sum.svg", width: 90%, alt: "Two trefoils face each other. Remove a short upward arc from the left and a downward arc from the right. The upper bridge runs leftward and the lower bridge rightward.")
][Remove the little arcs inside the dashed boxes. Travel through one knot, across the join, through the other and back. The sum has one component.]

The direction on each original arc matters for the assembly. One arrow rises and the other descends, so the top bridge goes one way and the bottom bridge goes the other. We work with the splices just described and keep these directions fixed.

== Where the missing circle goes

Any state of the joined diagram is the same data as a state of $K$ paired with one of $L$. If the two states had $u$ and $v$ circles, the joined state has $u+v-1$. Just one circle of each state meets a removed arc, and the joining connects those two circles into one.

Look at the exponent on the circle factor. It is
$ (u+v-1)-1=(u-1)+(v-1). $
The exponent $a-b$ also adds. Consequently the weight of the joined state is the product of the two old weights. Summing over every pair of states gives the product of the brackets, by ordinary distribution of multiplication over addition.

The writhe adds, since no crossing is introduced or switched. Thus the normalization factors multiply too.

#idea[The product rule][
  Write $P(K)$ for the normalized polynomial of a knot. Then
  $ P(K \# L)=P(K) P(L). $
  Highest powers add when we multiply two nonzero Laurent polynomials. The product of the two highest coefficients is nonzero and no other pair reaches that power. The same holds for lowest powers. Thus spans add.
]

#worked[Can opposite hands cancel?][
  A trefoil and its mirror both have span twelve. Their sum has span twenty-four. The unknot has constant polynomial one, hence span zero. The two trefoils cannot cancel.

  Moreover the sum needs at least six crossings by the span bound, and a joined pair of three-crossing diagrams supplies exactly six. This establishes the crossing number of this sum. The same reasoning works whenever each piece already has a drawing with crossing count equal to one quarter of its span.
]

== A color that always comes back

Cut a knot open on the outside of its drawing and bring the two ends to the top and bottom of a rectangle. A coloring of the original knot gives a coloring of the opened string with equal end colors. Could an opened string admit *extra* colorings with different ends?

Sweep a level line down through the rectangle. At an ordinary level read colors left to right, modulo $n$, and form the alternating sum
$ x_1-x_2+x_3-x_4+dots. $
Slightly tilt or bend the diagram so each exceptional level has just one crossing, local peak or local valley.

#plate[
  #image("../art/knots-row.svg", width: 94%, alt: "Both ends of the opened trefoil have color zero. Four rows read 011, 201, 121 and 011. In each row first minus second plus third is zero modulo three.")
][A trefoil opened along one return. Sweep the horizontal line from the lone end at the top to the lone end at the bottom.]

At a peak two adjacent points appear with the same color. At a valley such a pair vanishes. Their signs are opposite and the signs on all later positions stay unchanged, so neither event affects the alternating sum. At a crossing two adjacent colors undergo exactly one of the updates from Lesson 6. Their difference stays the same. The two places contribute either that difference or its negative, with the same sign before and after.

At the top and bottom, just one term remains. The two end colors must agree, on any clock. So every coloring of the open string closes up.

== Matching the two pieces

Adding a fixed number modulo $n$ to all colors gives a reversible correspondence between any two specified end colors. Each of the $n$ possible end colors therefore occurs in $(F_(n)(K))/n$ assignments for the first piece and $(F_(n)(L))/n$ for the second. Pick their common color and then choose the assignments independently. The joining arcs have no more choices to make. This gives
$ F_(n)(K \# L) = n dot (F_(n)(K))/n dot (F_(n)(L))/n
  = (F_(n)(K) F_(n)(L))/n. $

#plate[
  #image("../art/knots-granny.svg", width: 99%, alt: "G and S have the same overpasses on the left-hand trefoil. Every crossing in the right-hand trefoil of S reverses the corresponding one in G.")
][The granny knot G uses two trefoils of the same hand. The square knot S uses opposite hands. Compare the right halves.]

For both knots $F_3=(9 dot 9)/3=27$. In fact the counts agree for every $n$ since changing the sign of the two-strand exponent does not change the greatest common divisor. To tell the knots apart, keep the actual highest and lowest powers of the normalized polynomial. For G they are $-8$ and $-32$. For S they are $12$ and $-12$. Equal spans hide that difference.

#practice[
+ Join P to a circle with two removable curls. Predict the normalized polynomial, the tricoloring count and the exact crossing number of the sum.
+ Find the span and exact crossing number of the sum of a trefoil and a figure-eight knot. Compute its counts on clocks of size three and five.
+ On a sweep line modulo seven read $(2,5,4,1,6)$. Let the second position cross over the third toward the right. Find the next row and check the alternating sum. Insert an equal pair after the third position and check again.
+ Use the highest and lowest powers to show that G is chiral. Does the same argument settle this question for S?
+ Join $m$ trefoils of arbitrary hands. Prove a formula for the crossing number and for $F_3$. Explain how to recover $m$ from the latter without knowing the hands.
][
+ The circle contributes polynomial one and three constant colorings. The product rules therefore give $A^(-4)+A^(-12)-A^(-16)$ and $(9 dot 3)/3=9$. Span gives at least three crossings. Remove the curls and shrink the added round detour to recover the three-crossing drawing.
+ The span is $12+16=28$, giving at least seven crossings. Join the minimal diagrams to attain seven. The counts are $(9 dot 3)/3=9$ and $(5 dot 25)/5=25$, using the figure-eight formula.
+ In positions two and three the pair $(5,4)$ becomes $(6,5)$. The new row is $(2,6,5,1,6)$. The old sum is $2-5+4-1+6=6$ and the new one is $2-6+5-1+6=6$. Inserting, for example, $(3,3)$ after the third position adds $-3+3$ and leaves the final signs alone.
+ Its mirror has end powers $32,8$, both positive. G has both negative, so the knots differ. The ends for S exchange on reflection and still give $12,-12$. This comparison leaves the symmetry question for S open.
+ The span sums to $12m$, so the lower bound is $3m$, attained by joining $m$ standard trefoils. Starting with three colorings of a circle, each trefoil multiplies the count by $9/3=3$, giving $3^(m+1)$. Repeatedly divide by three down to one. The number of divisions minus one gives $m$.
]

= The lost knot catalog

A school exhibition has a box of closed cords. Each was built by joining copies of five standard knots, in the order shown below, using the splices from Lesson 12. A type could be skipped, or repeated as often as desired. The exhibition team kept the results of some tests but lost the assembly cards.

#plate[
  #image("../art/knots-library.svg", width: 99%, alt: "In order these closed braids have three positive swaps, three negative swaps, two repeats of a positive first and negative second swap, five positive swaps and five negative swaps.")
][The available pieces are the two trefoils, the figure-eight knot and the two hands of the five-swap knot. A plus denotes positive two-strand swaps.]

Use $x,y,z,u,v$ for the five counts in that order. Your job is to recover all five counts and certify the least crossing number. The promise about the catalog matters. We can solve this identification problem even though we have no rule saying that these tests distinguish every pair of knots.

Here is the first surviving test record. Try to extract some information before reading on.

#plate[
  #table(columns: 2,
    [Three-color count], [$81$],
    [Five-color count], [$15 thin 625$],
    [Lowest power in $P$], [$-56$],
    [Terms at powers $h$ and $h-4$], [$-A^72+5 A^68$]
  )
][Here $h$ denotes the highest power in the polynomial. Record a zero for a missing term four powers below it.]

== What can the clocks tell us?

Put $a=x+y$ for the number of trefoils, $b=z+u+v$ for all other pieces, and $c=u+v$ for the five-swap pieces. Begin with a plain circle, with $n$ colorings. Each splice multiplies that count by the new piece’s $F_n$ divided by $n$.

Only the trefoils contribute an extra factor of three on the three-hour clock. On the five-hour clock, only the remaining pieces contribute an extra factor of five. Hence
$ F_3 = 3^(a+1), quad F_5 = 5^(b+1). $
Our numbers are $3^4$ and $5^6$, so $a=3$ and $b=5$. This leaves the figure-eight pieces mixed up with the five-swap ones.

== Widths and centers

For a nonzero polynomial write $h$ and $l$ for its highest and lowest exponents. Both the width $s=h-l$ and midpoint $m=(h+l)/2$ add on joining knots, because the end powers themselves add.

#plate[
  #image("../art/knots-intervals.svg", width: 99%, alt: "T plus spans −16 to −4 and T minus spans 4 to 16. E spans −8 to 8. Q plus spans −28 to −8 and Q minus spans 8 to 28.")
][Each line extends from the lowest power to the highest. Hollow dots mark midpoints. A reflection changes the sign of the midpoint and preserves the width.]

The individual widths are $12,12,16,20,20$. If all $b$ remaining pieces were figure-eights, they would contribute $16 b$. Each five-swap piece contributes four more. Therefore
$ s=12a + 16b + 4c. $
For the test record, $s=72-(-56)=128$. Subtract $36+80=116$ to get $4c=12$, giving $c=3$. There are $z=b-c=2$ figure-eights.

The midpoint of a trefoil is $-10$ or $10$, that of a five-swap piece is $-18$ or $18$, and the figure-eight contributes zero. We obtain
$ m = 10(y-x)+18(v-u). $
In the record the midpoint is $8$. With small totals one could try each split between positive and negative pieces. For arbitrarily many pieces we need one more relation.

== Just below the highest power

Recall that the powers of a knot polynomial are multiples of four. Use $r$ for the coefficient at $h-4$ divided by the coefficient at $h$. Include a zero if that next term is missing. When multiplying two polynomials, a term four places below the top can only arise by dropping four in one factor and staying at the top in the other. In symbols, with leading coefficients $d,e$ and next coefficients $d',e'$, the new ratio is
$ (d'e+d e')/(d e) = d'/d + e'/e. $
Thus $r$ adds too.

For $T_+$ the coefficients at $h$ and $h-4$ give $A^(-4)+0 A^(-8)$, so $r=0$. For $T_-$ they give $-A^16+A^12$, so $r=-1$. For the figure-eight the corresponding terms are $A^8-A^4$, also giving $-1$. We still need the five-swap polynomial.

#worked[Five swaps without thirty-two states][
  From Lesson 9 use $X=A I+A^(-1)E$ and $E X=-A^(-3) E$. Write $X^j=A^j I+d_j E$. Multiplying by one more $X$ gives
  $ d_(j+1)=A^(j-1)-A^(-3)d_j, quad d_0=0. $
  The first three values are $A^(-1)$, $1-A^(-4)$ and $A-A^(-3)+A^(-7)$. The next two are
  $ d_4 = A^2-A^(-2)+A^(-6)-A^(-10), $
  $ d_5 = A^3-A^(-1)+A^(-5)-A^(-9)+A^(-13). $
  Closing $I$ gives two circles, closing $E$ gives one. Thus the bracket is $A^5 delta+d_5$. Multiply by $-A^(-15)$ to get
  $ P(Q_+) = A^(-8)+A^(-16)-A^(-20)+A^(-24)-A^(-28). $
  Its first drop is eight, giving $r=0$. On reversing exponents for $Q_-$ the leading terms are $-A^28+A^24$, giving $r=-1$.
]

== Rebuild the first cord

Our full ratio is now $r=-(y+z+v)$. The first record has $r=5/(-1)=-5$. We know there are two figure-eights, so $y+v=3$. Also $x=3-y$ and $u=3-v$. Substitute these facts into the midpoint relation.
$ 8 &= 10(2y-3)+18(2v-3) \
    &= 20(3-v)+36v-84. $
We have used both the number and the types of the negative-hand pieces. The ratio gave the total after removing the figure-eights. The midpoint weights each negative five-swap piece more heavily than a negative trefoil.

Simplifying gives $16v=32$. We find $v=2$ and $y=1$. The recovered assembly card is
$ (x,y,z,u,v)=(2,1,2,1,2). $

Check it two ways. The three negative-hand pieces have negative leading coefficients, explaining the leading sign. The standard drawings use $3 dot 3+2 dot 4+3 dot 5=32$ crossings. The span bound requires $128/4=32$. No redrawing of the completed cord can save even one.

The remaining records below are yours to restore. For each valid card, draw a row of the indicated pieces and mark the joins. A short piece of thread laid along the route will help you see why repeated splicing still gives one component.

#practice[
+ A card records $F_3=27$, $F_5=25$, $l=0$, $h=40$ and $r=-3$. Recover the recipe and certify the crossing number.
+ Another card gives $F_3=27$, $F_5=125$, $l=-68$, $h=-4$ and $r=-1$. Which pieces appear? How many crossings must any drawing have?
+ One recorder wrote $F_3=9$, $F_5=25$, $l=-24$ and $h=12$. Show that no assembly in this catalog can give those data.
+ Compare nine $T_+$ joined to five $Q_-$ with nine $T_-$ joined to five $Q_+$. Verify that the clock counts, span and midpoint coincide. Use a coefficient to distinguish the knots.
+ Prove that the five numbers $F_3,F_5,h,l,r$ determine every promised recipe uniquely. After finding $a,b,c,z$, let $q=-r-z$. Express $v$ in terms of $q,m,a,c$, then recover the remaining counts. Prove the formula for the least crossing number of every recipe.
][
+ The clocks give $a=2,b=1$. The width $40=24+16$ leaves $c=0$, hence $z=1$. The ratio says $y+1=3$, so $y=2$. The midpoint is $20$, as two negative trefoils require. The recipe is $(0,2,1,0,0)$. Its ten-crossing drawing reaches the lower bound $40/4$.
+ The clocks give $a=2,b=2$. Since $64=24+32+4c$, we have $c=2,z=0$. The ratio gives $y+v=1$. The midpoint $-36$ equals $10(2y-2)+18(2v-2)$. Substituting $y=1-v$ leaves $-36=-36+16v$, hence $v=0$. The list is $(1,1,0,2,0)$. Its $6+10=16$ crossings attain $64/4$.
+ Here $a=1,b=1$. The width is $36$, so $4c=36-12-16=8$. This would give two five-swap pieces among only one non-trefoil piece. At least one entry or the assembly description must change.
+ Both have $a=9,b=c=5$, giving $F_3=3^10$, $F_5=5^6$ and width $108+100=208$. Their midpoints are $-90+90$ and $90-90$, both zero. Their ratios are $-5$ and $-9$ because they contain different numbers of negative pieces. They have different polynomials, even though the same endpoints $-104,104$ give the same exact crossing number $52$.
+ The powers of three and five give $a,b$. The width gives $c=(h-l-12a-16b)/4$ and then $z=b-c$. From $q=y+v$ we have $m=20q+16v-10a-18c$. Therefore $v=(m+10a+18c-20q)/16$, followed by $y=q-v$, $x=a-y$, $u=c-v$. Every entry is forced. For a promised card each is a nonnegative integer. Joining standard drawings uses $3a+4z+5c$ crossings, exactly one quarter of the total width. The span bound proves minimality for the whole catalog.
]
