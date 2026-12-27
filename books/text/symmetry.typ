#import "../press.typ": *
#show: course.with("symmetry", 12, 15, [Which turns, flips and slides make a design fit its own outline and every mark inside?])
#start[You can measure an angle in degrees, plot ordered pairs with negative numbers, and multiply and divide whole numbers.][You will test a design for symmetry, combine motions, and count different tiles when a turn or flip can disguise a copy.]

= Will the tracing fit?

Find a pencil and a scrap of thin paper. Trace one of the three designs below, including the dot. Turn your paper a quarter turn about the center of the square. Then try turning it over as if the paper were a page in a book. Which tracings still match?

#plate[
  #image("../art/symmetry-dots.svg", width: 98%, alt: "Three squares of side eight on grids. A has a central dot. B has a dot two right and two up from the center. C has a dot two right and one up.")
][The pale grids help you place the dots. Compare the square outlines and dots. The letters stay on the page.]

All three *outlines* match after the quarter turn. Only A keeps its dot in place. If you turn the tracing over across a vertical line through the center, A still fits. The other dots move to the left. Try a different flip for B, along the diagonal running up from the lower left corner. The dot lies on that line, so the entire design matches.

== Which moves count?

A *rigid motion* takes a figure to a new position without changing distances. A translation slides it, a rotation turns it around a center, and a reflection flips it across a line. You can also perform several rigid motions in sequence. A *symmetry* of a design is a rigid motion that carries the whole design exactly onto itself.

Before testing a motion, decide what belongs to the design. If only a square frame is printed, ignore a finger mark on the paper. If the dot is part of a logo, it must land on a dot of the same size and color. A stretch that makes a square twice as wide changes distances, so it is outside our rules.

#idea[Staying put counts][
  The *identity* motion leaves every point where it was. Every design has this symmetry. A full turn about any center gives the same identity motion. We count the final action on the plane, regardless of how you moved your hand.
]

#worked[Can the dot in C survive a flip?][
  A flip of a square onto itself preserves the two diagonals as a pair, so it fixes their meeting point, the center. It can fix a corner, in which case its mirror line goes through that corner and the center, a diagonal. If it exchanges a corner with a neighboring corner, the line passes halfway between them and through the center, giving a horizontal or vertical midline. Exchanging opposite corners gives the other diagonal.

  These four lines are the only possibilities. C's dot lies on none of them. With just one dot there is no other dot to swap with, so no flip works.
]

== Points may trade places

Imagine adding a second dot to C in the position two squares left and one square up from the center. A vertical flip now swaps the two dots. The finished design fits even though neither dot stayed put. This is why tracing the whole design is more reliable than watching just one corner.

#practice[
+ Start with A. Replace its dot by an upright arrow with matching left and right halves. Which of a vertical flip, a horizontal flip and a half turn still works?
+ On B, try a half turn. Describe the new dot position using the center as your reference. Where could you add a second dot so the half turn works?
+ For a square with no dot, mark every line along which you could fold the paper so the halves match. Which lines go through vertices?
+ A designer adds a red dot on the left of a vertical mirror line and a blue dot exactly opposite on the right. The boundary matches under reflection. What must change for the colored design to match as well?
][
+ A vertical flip works because the arrow has equal left and right halves. The horizontal flip and half turn both point the arrow down. The position of its center alone misses that change.
+ The dot moves two squares left and two down from the center. Place a matching dot there. A half turn now exchanges the two dots.
+ Both diagonals and the two midlines work. Only the diagonals pass through vertices. The midlines join midpoints of opposite sides. The corner argument in the lesson rules out other lines.
+ The dots exchange positions, so their colors must agree. Recolor either dot to match the other. If the colors are ignored from the start, the two positions already match.
]

= Build a mirror image

Draw a line at right angles to a fold. Mark a point on the line, fold the sheet and press the mark through. Its copy lies on that same line, equally far from the fold.

#plate[
  #image("../art/symmetry-mirror.svg", width: 76%, alt: "Reflection in the line x equals three. A at (1,1) goes to (5,1), B at (2,4) goes to (4,4), and C at (3,2) stays on the mirror.")
][The mirror cuts each dashed segment in half at a right angle.]

The mirror line is the *perpendicular bisector* of the segment from any moved point to its image. Perpendicular means meeting at a right angle. A bisector cuts the segment in half. A point already on the mirror stays fixed.

#worked[Reflect a triangle in the line $x=3$][
  A is at $(1,1)$, two units left of the mirror. Cross two units beyond the line, keeping the height one. Its image $A'$ is $(5,1)$. B at $(2,4)$ is one unit left, so $B'$ is $(4,4)$. C at $(3,2)$ sits on the mirror. Join the three images with straight segments.
]

== From distance to a rule

Across $x=a$, the old and new horizontal coordinates average to $a$. Since $x+x'=2a$, we get $x'=2a-x$. The height stays fixed. Across $y=b$, only the height changes, becoming $2b-y$.

For instance, reflecting $(7,2)$ in $x=3$ gives $(6-7,2)=(-1,2)$. The negative coordinate is useful. The point was four units to the right of the mirror and must go four units to the left of it.

#plate[
  #image("../art/symmetry-slant.svg", width: 46%, alt: "Points (1,4) and (4,1) are reflections across the slanted line y equals x. Their joining segment meets the mirror at a right angle.")
][A slanted mirror needs a slanted measuring line. Counting only horizontally would miss the image.]

Reflection in $y=x$ exchanges the coordinates. To check $(1,4)$ and $(4,1)$, look at the midpoint $(2.5,2.5)$. It lies on $y=x$. The joining segment runs down one unit for each unit right. That direction is perpendicular to the mirror, which runs up one for each unit right.

== Find the mirror from a pair

If a reflection sends P to a different point Q, draw segment PQ, mark its midpoint and draw the perpendicular through that midpoint. There is only one candidate mirror. A second pair of points can test it. If P and Q coincide, we learn only that the line passes through P.

#practice[
+ Reflect $(2,5)$ twice in $x=4$. Explain why you return.
+ Find the reflection of $(-2,3)$ in $y=-1$. Check which coordinate changes.
+ A proposed reflection takes $(2,6)$ to $(6,2)$ and $(1,3)$ to $(2,1)$. Can one line do both? Identify the candidate and test it.
+ A horizontal segment runs from $(-3,2)$ to $(5,2)$. Find both reflection lines of the segment. Why does each work in a different way?
][
+ The first image is $(8-2,5)=(6,5)$. The next is $(8-6,5)=(2,5)$. The same perpendicular segment works in both directions, so two reflections in one line undo each other.
+ The height changes from 3 to $2(-1)-3=-5$. The image is $(-2,-5)$. Both heights are four units from the line, on opposite sides.
+ The midpoint of the first pair is $(4,4)$ and the joining direction goes down one for every unit right. The only mirror is $y=x$. It takes $(1,3)$ to $(3,1)$, so the second pair fails.
+ Reflection in $y=2$ fixes every point of the segment. Reflection in $x=1$, its perpendicular bisector, exchanges the endpoints. Any symmetry must either fix both endpoints or exchange them, so these are the only two mirrors.
]

= Turns need a center

Trace the pinwheel below. Hold the center with one finger and turn the tracing until it first fits again. Try turning the paper over. Do the longer and shorter sides of a blade still come in the same order as you go around?

#plate[
  #image("../art/symmetry-turn.svg", width: 97%, alt: "A four-bladed pinwheel with unequal blade edges. On a coordinate grid, a counterclockwise quarter turn takes (3,1) to (-1,3) around the origin.")
][A quarter turn carries each blade to the next. A mirror swaps the order of the long and short edges of each blade.]

A *rotation* specifies a center, an angle and a direction. A point moves around a circle centered there, keeping its distance from the center. The pinwheel has a turn symmetry of $90 degree$. The four outer tips allow only whole quarter turns. A mirror would put each blade's longer edge on the wrong side, so no reflection works.

== Count positions in a full turn

Starting with the pinwheel unmoved, the angles $0 degree$, $90 degree$, $180 degree$ and $270 degree$ all work. At $360 degree$ we are back at the identity already counted. We say the pinwheel has *rotational order* four about its center.

When a design has finitely many matching turns about a center, let $a$ be the least positive matching angle, using a full turn if there is no earlier match. Repeating that turn keeps matching. If a full turn left a smaller positive remainder after as many $a$ turns as possible, that remainder would undo the accumulated turn and also match. That contradicts minimality. The same argument divides any matching angle into whole steps of $a$.

#idea[Rotational order][
  For finite order, the smallest positive angle times the order equals $360 degree$. A plain disk matches at *every* angle around its center, with no smallest positive matching angle.
]

== A quarter turn on a grid

Turn counterclockwise about the origin. A step right becomes a step up. A step up becomes a step left. So three right and one up become three up and one left, taking $(3,1)$ to $(-1,3)$. In general $(x,y)$ goes to $(-y,x)$. Apply this rule twice to get the half turn $(-x,-y)$.

#worked[Move the center before using the rule][
  Turn P at $(5,4)$ a quarter turn counterclockwise about C at $(2,3)$. Measure from C first. P is three right and one up. Turn this offset into one left and three up. Put that offset back at C. You get #box[$(2-1,3+3)=(1,6)$].

  Check the distance. The right triangle from C to the point still has legs one and three. Using $(5,4)$ directly would turn around the wrong center.
]

== Recover a missing center

For each moved point, the center lies on the perpendicular bisector between the point and its image. Draw two such lines. If they coincide, try another pair. If they cross, test that the angles and directions about their crossing agree. A point fixed by a nonidentity turn is itself the center.

#practice[
+ A star first matches at $72 degree$. Give its order and matching angles from $0 degree$ up to but excluding $360 degree$.
+ Turn $(-2,5)$ a quarter turn about the origin, first counterclockwise and separately clockwise. Give both results.
+ A half turn sends $(1,6)$ to $(7,2)$. Find the center. Where does the same turn send $(0,0)$?
+ A designer says the *first* matching angle of a motif is $100 degree$. Use the remainder argument to find a smaller matching angle.
][
+ There are $360/72=5$ matches. The angles are $0 degree$, $72 degree$, $144 degree$, $216 degree$ and $288 degree$. The next step returns to the starting position.
+ Counterclockwise gives $(-5,-2)$. Clockwise changes a step right into a step down and a step up into a step right, giving $(y,-x)=(5,2)$.
+ Under a half turn the center is halfway between the point and its image. The midpoint is $(4,4)$. The origin lies four left and four down from there. Its image is four right and four up at $(8,8)$.
+ Three matching turns give $300 degree$. Undoing that motion also preserves the design. Its inverse is a forward turn of $60 degree$, contradicting the proposed first match. Two $60 degree$ turns followed by the reverse of $100 degree$ give a $20 degree$ match too.
]

= A border that keeps going

Cut two matching triangles from paper. Slide one to a new spot without turning it. Draw an arrow from each old corner to the corresponding new one. Do all the arrows have the same length and direction?

#plate[
  #image("../art/symmetry-shift.svg", width: 75%, alt: "A triangle on a grid is translated four units right and two units up. Each arrow joins corresponding vertices and shows the same movement.")
][Follow the dashed right-angle path to measure the slide. Every point moves four units right and two up.]

A *translation* moves every point by the same directed step. We record the step as a *vector* $(h,k)$, the horizontal change followed by the vertical change. A point $(x,y)$ moves to $(x+h,y+k)$. Negative changes mean left or down.

#worked[Find the slide from a pair of points][
  The corner A moves from $(1,1)$ to $(5,3)$. Subtract old coordinates from new to get $(5-1,3-1)=(4,2)$. The corner $(3,1)$ should then land at $(7,3)$ and $(1,3)$ should land at $(5,5)$. They do. A reverse slide of $(-4,-2)$ puts the triangle back.
]

#pagebreak()
== Can a single paper triangle slide onto itself?

Suppose a nonzero slide made the entire triangle match. Doing that slide again would also give a match. Keep repeating. A marked point from inside the triangle would eventually travel beyond any edge of the paper. But every repetition is supposed to leave it somewhere inside the original triangle. This is impossible.

The argument works for any nonempty design that fits inside a finite circle. An endless border changes the question. We can draw a short sample and imagine its repeated design extending forever in both directions.

#plate[
  #image("../art/symmetry-repeat.svg", width: 98%, alt: "A repeating border has circles at positions 1, 4, 7 and 10 and triangles at all other integer positions. A slide by three units matches the pattern.")
][The numbers are measuring marks. Only the circles and triangles belong to the endless design.]

The circle at 1 must land on a circle. Its nearest circle to the right is at 4, so the shortest possible rightward slide is three units. Check the triangles too. The pair immediately after each circle lands on the corresponding pair after the next circle. Three units work. This smallest positive distance is the *period* along the border.

#idea[Test more than one symbol][
  Finding a match for one distinctive mark gives a candidate translation. Check a complete repeating block to decide if the whole pattern matches. A longer repeated block may contain several copies of the shortest one.
]

#pagebreak()
== Combine two slides

Move four right and two up, then three left and five up. The horizontal changes give $4-3=1$ and the vertical changes give $2+5=7$. The overall motion is one slide by $(1,7)$. Performing the slides in reverse order gives exactly the same result. This feature will change when we combine other motions.

#worked[Two reports about one border][
  One student reports a rightward match after six units. Another finds a rightward match after ten units. Is there a shorter slide that must work?

  Undoing a successful slide also works. Move right ten, then left six. The result is a rightward match of four. Move right six, then left four. Now we have a match of two units. The period may be shorter still. A row of identical dots one unit apart would pass both students' tests and have period one.
]

#practice[
+ A translation sends $(4,-1)$ to $(1,3)$. Find its vector and the image of $(-2,0)$.
+ In the pictured endless border, do rightward slides of 6, 8 and 15 units work? What if the slide is to the left?
+ Return to the border and color its circles alternately red and blue. Keep all triangles identical. What is the new shortest period? Explain why a slide of three fails.
+ A border repeats the block circle, triangle, circle, triangle. A friend says the period is four positions. Test shorter translations and decide.
][
+ The change is $(1-4,3-(-1))=(-3,4)$. Add it to $(-2,0)$ to obtain $(-5,4)$.
+ Six and fifteen are multiples of three, so they work. Eight sends the circle at 1 to a triangle at 9. The same distances work or fail in the reverse direction, since a successful slide can always be undone.
+ A three-unit slide takes red to blue. A six-unit slide takes each circle to the next of its own color and matches the triangles. Any shorter possibility would have to move circles to circles, leaving only three as a candidate. The period is six.
+ A slide of one sends a circle to a triangle, while two sends every symbol to the same kind. The shortest period is two. Four is a valid slide containing two repeats.
]

= What two mirrors can do

Draw two parallel mirrors on a grid at $x=1$ and $x=4$. Start at the point $(0,0)$. Reflect it in the first line and then in the second, always moving the *latest* image. How far has it gone?

#plate[
  #image("../art/symmetry-parallel.svg", width: 98%, alt: "A point at zero reflects across the line at one to reach two. Reflecting across the line at four takes it to six.")
][The curved arrows track the two operations. The point's images all lie on the same horizontal line.]

The first reflection lands at 2. The second sends 2 to 6. Now start at horizontal coordinate 5. The first reflection gives $2-5=-3$. The next gives $8-(-3)=11$. Again the total change is six units to the right. Does the starting point matter?

#worked[Two parallel reflections make a slide][
  Take an arbitrary point $(x,y)$. Reflect in $x=a$ to get horizontal coordinate $2a-x$. Reflect this result in $x=b$ to obtain
  $ 2b-(2a-x)=x+2(b-a). $
  The height never changes. We have translated the entire plane by $(2(b-a),0)$. Reversing the mirror order reverses the slide. Tilt both mirrors together and the same argument works along the direction perpendicular to them.
]

#pagebreak()
== When the mirror lines meet

Make the first mirror horizontal through the origin and the next the diagonal $y=x$. The lines meet at $45 degree$. Keep an eye on the origin. It is fixed by both reflections, which rules out a nonzero translation.

#plate[
  #image("../art/symmetry-intersect.svg", width: 53%, alt: "Reflection in the horizontal axis takes (2,1) to (2,-1). Reflection in the line y equals x then takes it to (-1,2).")
][The dashed arrows take the point down across the first mirror, then up and left across the second.]

Reflecting in the horizontal axis sends $(x,y)$ to $(x,-y)$. Exchanging the coordinates in the second mirror gives $(-y,x)$. Recognize the rule? The combined motion is a counterclockwise quarter turn. Its angle is twice the angle from the first mirror to the second.

#worked[Try a different starting direction][
  Take $(1,-2)$, a point below the first line. The first mirror gives $(1,2)$. The second gives $(2,1)$. The quarter-turn rule gives the same image. The two mirrors act on every ray from the origin, even on rays outside the small angle between the lines.
]

#pagebreak()
== Why the angle doubles

Measure directions from the first mirror, counting counterclockwise as positive and clockwise as negative. Let the second mirror have direction $a$. A ray from the intersection starts at direction $u$. The first flip sends it to $-u$. Its new direction differs from the second mirror's by $-u-a$.

Reflection reverses that difference. Add the reversed difference $u+a$ to the second mirror's direction $a$. We finish at $u+2a$, a change of $2a$ for every ray. Both flips preserve distance from the intersection. Turning every ray by the same amount while keeping those distances is a rotation about the intersection.

#idea[Which operation comes first?][
  Performing one motion and then another is called *composition*. For intersecting mirrors the turn goes from the first line toward the second through twice the directed angle. Reversing the order gives the inverse turn.
]

#practice[
+ Reflect $(3,2)$ first in $x=0$, then in $x=5$. Predict the overall slide and check both images.
+ In the intersecting picture, reflect $(2,1)$ in $y=x$ first and then in the horizontal axis. What single motion gives this result for every point?
+ Two mirror lines meet at $30 degree$. How many repetitions of this pair of flips give the first full turn?
+ Design two reflections that translate a drawing eight units downward. Give two different pairs of mirrors that work.
][
+ The mirrors are five units apart, so the slide is ten units right. The successive images are $(-3,2)$ and $(10-(-3),2)=(13,2)$.
+ The images are $(1,2)$ and $(1,-2)$. For a general point the two steps give $(y,x)$ then $(y,-x)$, a clockwise quarter turn.
+ The pair gives a $60 degree$ turn in one direction. Six repetitions give $360 degree$, and fewer positive repetitions cannot complete it.
+ Reflect first in $y=0$ and then in $y=-4$, or first in $y=7$ and then in $y=3$. In each case the second line lies four units below the first, giving a slide twice as far down.
]

= Footsteps along a strip

A trail of prints in snow alternates left and right shoes. A slide keeps the same shoe. How can you move the trail one step ahead?

#plate[
  #image("../art/symmetry-glide.svg", width: 98%, alt: "A border of arrows all pointing right. At positions zero, four and eight the arrow is above the line with a dot above its center. At two, six and ten the arrow and its dot are reflected below.")
][Arrows replace shoes. Imagine the strip continuing in both directions.]

Reflect in the dashed center line and then slide two units right. The upper arrow at position zero falls below the line with its dot on the lower side. It then lands on the arrow at position two. The arrow at two moves above the line to position four. Every other arrow follows the same rule.

#idea[A glide reflection][
  A reflection followed by a nonzero translation *parallel* to the mirror is a glide reflection. Choose the horizontal axis as mirror and let the slide length be $s$ to the right. The rule is $(x,y) -> (x+s,-y)$.
]

Which points stay in place? Even a point on the mirror moves along it by $s$. Every other point changes sides too. Thus this motion has no fixed point. A single reflection would have a whole line of fixed points.

#worked[Two steps of the trail][
  Reflect in $y=0$ and slide two units right. The point $(1,3)$ goes to $(3,-3)$. Gliding again gives $(5,3)$. The vertical changes cancel.

  In symbols the second glide sends $(x+s,-y)$ to $(x+2s,y)$. Repeating the same glide doubles its slide. Here four units work. Any shorter positive slide would put the upper arrow at zero in a gap.
]

== Rule out a hidden mirror

Look at the tips. Every arrow points right, so a mirror symmetry would have to preserve the rightward direction. Only a horizontal mirror does that. To carry the two rows of arrow centers onto themselves, a horizontal mirror would have to exchange the rows. Its only possible position is halfway between them.

Test that line. The arrow above zero would move to an empty place below zero. The reflection alone fails. A half turn fails too, because it sends every tip to the left. In fact any turn smaller than a full turn and greater than zero changes the direction of the tips.

== A small test for a reversed image

Put three stickers A, B, C around a paper triangle so their order is clockwise. Slides and turns keep that order. A reflection exchanges clockwise and counterclockwise, and the slide in a glide reflection keeps the new order. We say that a reflection or glide reflection *reverses orientation*. This test works with any three labeled points that do not lie on one line.

#practice[
+ Does the border match under a slide of two units? Under a glide of six units? Explain using the arrow above zero.
+ A glide reflects in the horizontal axis and slides three units left. Find the image of $(-1,-4)$ after one glide and after two.
+ Write the inverse of the glide $(x,y) -> (x+2,-y)$. Check it on a general point.
+ Three labeled corners were clockwise before a motion and counterclockwise afterward. A classmate proposes a sequence of one turn, two reflections and three slides. Can that sequence work? Explain.
][
+ The slide puts the upper arrow above two, an empty location. A glide of six puts it below six with its dot below, which fits. All arrows swap rows and land six units farther right.
+ Subtract three from the first coordinate and reverse the second sign. The first image is $(-4,4)$. The second is $(-7,-4)$, a net slide of six left.
+ The inverse maps $(x,y)$ to $(x-2,-y)$. Applied after the original glide this gives $(x+2-2,-(-y))=(x,y)$. The same cancellation works in the opposite order.
+ The sequence cannot work. Turns and slides preserve the order. Each reflection reverses it, so the two reversals together restore clockwise order. A reversed final image needs an odd number of reversals.
]

= The square's eight moves

Cut out a square and pencil A, B, C and D at its corners in clockwise order, starting at the top left. The letters are trackers, so ignore the way the letters themselves look after a flip. Hold the outline fixed on the table. How many ways can you put your square back on it?

== Count before listing

Corner A can reach any of the four corners. Then B must end at a neighbor of A, giving two choices. The next corner C must be B's remaining neighbor, and D has the last spot. Every point is located by its distances from A, B and C. Two possible locations would put all three corners on the same perpendicular bisector. The corner positions therefore determine the whole motion. So there are at most $4 times 2=8$ motions.

#plate[
  #table(columns: 2, align: center,
    [Motion], [Destinations of A, B],
    [Identity], [A, B],
    [Clockwise quarter turn], [B, C],
    [Half turn], [C, D],
    [Clockwise three-quarter turn], [D, A],
    [Vertical reflection], [B, A],
    [Horizontal reflection], [D, C],
    [Reflection in AC], [A, D],
    [Reflection in BD], [C, B])
][All eight ordered neighbor pairs occur. The two-letter test distinguishes the motions without tracking every corner.]

The four turns and four reflections reach the upper bound. These are *all* symmetries of the square. Keep the reference letters for the starting positions on the table. B's spot keeps its name even when A lands there.

#pagebreak()
== The order of the moves matters

Let $R$ mean a clockwise quarter turn and $V$ a flip across the vertical midline of the table outline. Compare doing $R$ first with doing $V$ first.

#plate[
  #image("../art/symmetry-composition.svg", width: 99%, alt: "From a labeled square, turning clockwise and then flipping vertically leaves A in its original spot. Flipping first and then turning sends A to C's spot.")
][Follow the red A in both rows. Mirror lines stay fixed on the table while the labeled square moves.]

#worked[Identify both combined motions][
  Turn, then flip. A visits B's position and returns to A. B visits C and ends at D. The pair A, D identifies reflection in AC.

  Flip, then turn. A visits B and ends at C. B visits A and ends at B. The pair C, B identifies reflection in BD. The same two moves in reverse order gave a different mirror.
]

#pagebreak()
== Why the list holds together

Doing one symmetry after another leaves the outline matched, so the combined motion is on our list. Each move can be undone by a move on the list. The inverse of a quarter turn is a quarter turn the other way, and each mirror undoes itself. To undo a sequence, reverse its order and undo each step.

These motions form a *group* under composition. They include an identity and inverses, and the list is closed under composition. We can also group steps without changing the result. If we do three moves in order, treating the first pair as one instruction or the last pair as one instruction changes nothing about any corner's journey. This property is called *associativity*.

#practice[
+ Which symmetry sends A to D and B to A? Where does it send C?
+ Do a vertical flip followed by a horizontal flip. Identify the result by following A and B. Does reversing the order change it?
+ A motion sends A to C. What possibilities remain? Which extra observation would distinguish them?
+ A student turns a square clockwise a quarter turn, flips across AC in the fixed outline, then makes a half turn. Give an undo sequence. Check the return of corner A.
][
+ The pair D, A gives a clockwise three-quarter turn, also a counterclockwise quarter turn. C moves one place counterclockwise into B's position.
+ A goes to B then C. B goes to A then D. The pair C, D gives a half turn. Reversing the flips also gives C, D because the two mirrors meet at a right angle. Both directions of a half turn coincide.
+ A half turn and reflection in BD both send A to C. Observe B. Under the half turn it goes to D, while reflection in BD fixes it.
+ Do a half turn, reflect in AC, then turn a quarter turn counterclockwise. In the original sequence A travels to B, then D, then B. The undo steps take it to D, then B, then A. Each inverse cancels the last remaining step.
]

= From squares to many sides

Draw a regular pentagon and a regular hexagon. Join one vertex to the center and extend the line across the polygon. What does the line meet on the opposite side? Try this at every vertex.

#plate[
  #image("../art/symmetry-axes.svg", width: 99%, alt: "Five lines on the pentagon connect vertices to opposite side midpoints. On the hexagon three solid lines pass through opposite vertices and three dashed lines connect opposite side midpoints.")
][On the hexagon, starting only at vertices finds just half of the mirror lines.]

A *regular polygon* has equal side lengths and equal interior angles. Its vertices are equally spaced around a circle. From the center the angle to the next vertex is $(360 degree)/n$ when there are $n$ sides. Turning by one such step carries each vertex to the next, giving $n$ matching turns including the identity.

== Mirror lines and parity

If $n$ is odd, a line from a vertex through the center meets the midpoint of the opposite side. Reflection pairs the vertices equally far around the two sides of the starting vertex. There are $n$ such lines.

If $n$ is even, a vertex faces another vertex, and the two give the same line. This makes $n/2$ lines. Through each pair of opposite side midpoints is another mirror, giving $n/2$ more. The total is again $n$.

#block(breakable: false)[
Could there be still more motions? Pick two consecutive vertices. The first can land at any of $n$ vertices and the second must land on one of its two neighbors. The rest follow in order, just as for the square. We have found $n+n=2n$ motions and the ordered pair bound allows no more.
]

== When color removes some motions

#plate[
  #image("../art/symmetry-hex.svg", width: 94%, alt: "A hexagon has alternating dark and white vertices. Lines through opposite vertices preserve the coloring. Lines through opposite edge midpoints exchange colors.")
][Each picture tests three mirrors. A dark point must finish on another dark point or stay put.]

#worked[An alternating hexagon][
  A single vertex step is $60 degree$. That turn sends every dark point to a white point. Two steps preserve the colors. Among the six original turns, three survive, at $0 degree$, $120 degree$ and $240 degree$.

  Each mirror through opposite vertices fixes those vertices and pairs points of the same color. Each midpoint mirror swaps the different colors at the ends of a side. Thus three mirrors survive. We have six symmetries altogether.
]

#pagebreak()
== Make your own design

Draw an equilateral triangle and center identical small arrows on its sides, all running clockwise around its rim. The arrows prevent reflection, because a flip reverses the direction around the rim. The three turns still match. If you want just one mirror instead, remove the arrows and mark a single corner with a disk. Only the identity and the flip fixing that corner now work.

#plate[
  #image("../art/symmetry-triangle.svg", width: 88%, alt: "An equilateral triangle with three clockwise arrows and one with its top corner marked and its only mirror vertical.")
][The same outline can have different symmetry groups as the markings change.]

#practice[
+ Give the smallest positive matching turn, number of mirror lines and total number of symmetries of a regular nonagon, which has nine sides.
+ A regular octagon has a single gold vertex. Find all remaining symmetries. How does the count change if the opposite vertex is also gold?
+ On a regular decagon, color vertices alternately dark and white. Find the surviving turns and mirrors.
+ A regular pentagon has one side painted green. All other sides are black. Describe its mirror line and explain why there is exactly one. Does a turn smaller than a full turn survive?
][
+ The angle is $(360 degree)/9=40 degree$. There are nine mirror lines, each joining a vertex to an opposite side midpoint. With nine turns the total is 18.
+ One gold vertex allows the identity and the mirror through it and the center. For two opposite gold vertices also allow the half turn and the perpendicular midline, both exchanging them. These four exhaust the two gold destinations and two choices of neighboring corner.
+ The smallest matching nonzero turn is two steps, or $72 degree$. The five turns have angles $0 degree$, $72 degree$, $144 degree$, $216 degree$ and $288 degree$. Five mirrors through pairs of opposite vertices preserve the colors. The other five swap the colors.
+ The mirror through the midpoint of the green side and the opposite vertex exchanges the endpoints of that side. A symmetry must preserve the unique green side. No other mirror of the pentagon does so, and no positive turn smaller than a full turn returns the side to itself.
]

= A floor of repeating tiles

Imagine a floor of identical square tiles continuing forever in every direction. Ignore the walls. A quarter turn of a single tile about its center leaves its outline unchanged. Would the same turn carry *all* the grout lines onto grout lines? Try the three marked centers.

#plate[
  #image("../art/symmetry-floor.svg", width: 91%, alt: "A square grid with a vertex V, a face center F and an edge midpoint M marked. Curved arrows suggest a quarter turn at V and F and a half turn at M.")
][The letters and arrows are guides. The repeating design consists of the grid lines.]

Take the side length as one unit. A slide by one unit right or one unit up maps the whole floor onto itself. So does any combination of whole horizontal and vertical steps. A half unit right would take a corner, where four tile edges meet, to an edge midpoint. The crossing at the corner would have nowhere to go.

#worked[Three candidates for a quarter turn][
  At V, the horizontal and vertical lines passing through the corner exchange directions. Every parallel line one, two or more units away rotates to a line at the same distance. The whole grid matches.

  At F, the nearest lines in both directions are half a unit away. The next are one and a half units away, then two and a half. Again horizontal and vertical lines can trade places.

  At M, there is a horizontal line through the center, but no vertical line through it. A quarter turn fails. A half turn works, pairing parallel lines equally far on opposite sides.
]

== Add a checkerboard of colors

Color the square tiles alternately dark and light along every row and column. A unit slide right swaps colors. So does a unit slide up. Doing both sends each tile to a diagonally touching tile of the original color, so a translation by $(1,1)$ survives.

For an integer slide $(h,k)$, each unit step changes the color. An even total number of steps restores the starting color. Even when some steps go left or down, the parity of the step count is the parity of $h+k$, since changing the sign of an integer changes it by an even number. Thus the allowed slides have $h+k$ even.

The corner V now has two dark and two light squares around it. A quarter turn swaps the colors, while a half turn preserves them. Around the center F, a quarter turn keeps the central tile fixed. Its four side neighbors share the opposite color, and the checkerboard continues to match outward.

== Why do only some regular tiles fit?

A *tiling* covers the plane without gaps or overlapping interiors. Suppose we want to use just one kind of regular polygon, matching whole sides edge to edge. The angles around each vertex must total $360 degree$.

#plate[
  #image("../art/symmetry-vertex.svg", width: 97%, alt: "Six equilateral triangles, four squares and three regular hexagons each fit around a point. Interior angles are 60, 90 and 120 degrees respectively.")
][The shading separates the pieces. Extend each patch by continuing the same rows of polygons.]

Split a regular $n$-gon into triangles by joining its center to every vertex. Each triangle has equal sides from the center and a central angle of $(360 degree)/n$. Its two equal base angles add to $180 degree-(360 degree)/n$. Two such base angles meet at each polygon corner. That gives the interior angle.

#worked[Try five sides, then more than six][
  A regular pentagon has interior angle $180 degree-72 degree=108 degree$. Three corners leave $36 degree$ unfilled, and four overlap. It cannot make this tiling.

  A regular hexagon has angle $120 degree$, so exactly three fit. With more than six sides the central angle shrinks, so the interior angle exceeds $120 degree$. Three already exceed a full turn and two still fall short. The only successful side counts are three, four and six.
]

The condition on regularity matters. A rectangle whose sides have unequal lengths makes a perfectly good floor in rows. The calculation also assumed all the tiles had the same shape. Mixing shapes creates new angle combinations.

#practice[
+ Test the translations $(3,2)$, $(2,-4)$ and $(-1,-1)$ on the plain square grid, then on the checkerboard.
+ On the checkerboard, does a half turn about M work? Test the two tiles sharing M's edge.
+ A floor uses rectangles three units wide and two units high. All seams line up and the rectangles face the same way. Which turns about a tile center work from $0 degree$ up to but excluding $360 degree$?
+ Could one square and two regular octagons fit around a point with equal edge lengths? Compute the angle sum. Describe a way to obtain such a pattern by cutting the corners off a square grid.
][
+ All three use whole steps and preserve the grid. Their coordinate sums are 5, $-2$ and $-2$. The first changes colors. The other two preserve them.
+ The half turn exchanges the tiles immediately above and below the shared edge. Their colors differ, so this symmetry of the plain grid fails on the checkerboard.
+ The identity and a half turn work, pairing parallel lines. Other possible turns would have to send horizontal lines to vertical ones, since no other directions occur. A quarter turn or three-quarter turn exchanges line spacings two and three, so neither works.
+ A regular octagon has angle $180 degree-45 degree=135 degree$. The sum is $90 degree+2 times 135 degree=360 degree$. Cut equal right isosceles triangles from every square corner so each cut edge equals the remaining straight part of a side. The original squares become regular octagons and four cut corners around each old vertex form one tilted square.
]

= Turning a cube

Draw this net on stiff paper, cut along its outside and fold it into a cube with the letters facing out. Tape the free edges together. The letters name faces, so ignore which way the writing points. Put U on top and F toward you. Which face is on your right?

#plate[
  #image("../art/symmetry-cube.svg", width: 93%, alt: "A net made of a row L F R B with U above F and D below it. Folded, the cube presents U on top, F at the front and R on the right.")
][Opposite faces are U and D, F and B, L and R. Keep this cube for the experiments below.]

Let the cube turn freely in space, then put it back into the same cubic space on the desk. We will count *rotations*, including the identity. A mirror image is outside this count unless a physical turn can produce it.

== Choose the top, then the front

Any of six faces can be on top. With the top fixed, the opposite face must be at the bottom. Four remaining faces can each come to the front by turning about the vertical axis. Once the top and front are fixed, every other face is determined. Try to trade left and right while keeping both top and front unchanged.

Each rotation gives an ordered pair of adjacent faces, top and front. Each such pair can be achieved by the two steps above. Thus there are #box[$6 times 4=24$] rotations.

#worked[The mirror test][
  Look at the pictured cube in a vertical mirror that swaps left and right. U is still on top and F still faces you, but L now appears on the right. Could you turn the paper cube to get that picture?

  With U on top and F in front, the paper cube has R on the right. Our pair of face choices already pins down the rotation. There is no further turn that exchanges just L and R.
]

== Where could the axis go?

In space, a rotation turns around a line called its *axis*. Every point of this line stays fixed. Try balancing your cube mentally along each of the three lines below.

#plate[
  #image("../art/symmetry-axes-cube.svg", width: 99%, alt: "Three cube drawings show axes through opposite face centers, opposite vertices, and midpoints of opposite parallel edges.")
][Each dashed line passes through the cube's center. The circles mark the two places where the axis crosses its surface.]

*Face centers.* There are three opposite face pairs. The face around each axis is a square. Turns of $90 degree$, $180 degree$ and $270 degree$ fit it and the other faces. This gives $3 times 3=9$ nonidentity turns.

*Corners.* The eight corners pair into four opposite pairs. Three equal edges meet at each corner and cycle around the axis. A turn by $120 degree$ sends each of those edges into the next one's position, carrying the cube along with them. A turn by $240 degree$ cycles the other way. This gives $4 times 2=8$ turns.

*Edge midpoints.* Twelve edges form six opposite parallel pairs. Through the two midpoints, a half turn swaps the ends of each edge and exchanges the two faces meeting it. Try holding the midpoints and giving the cube half a turn. Each axis gives one such turn, for six.

Each nonidentity rotation has just one fixed axis, so these lists do not overlap. The count is $9+8+6=23$. Return the identity once to get 24. Our top-and-front count proves the list leaves nothing out.

#idea[If a mirror is allowed too][
  If a motion may reverse the cube as in the mirror experiment, there are two ways to fill the right-hand position after choosing the top and front. The two remaining faces adjacent to both can switch sides. Every other face is fixed by the opposite pairs. Each physical orientation and its left-right mirror realize these two choices. The full count is then $6 times 4 times 2=48$, including the original 24 rotations.
]

#practice[
+ With F on top, which faces could appear at the front? Why can B never appear there?
+ How many orientations have U on top or F at the front, including those with both? Check for double counting.
+ A cube has just one red face and all other faces blue. How many positions can the red face occupy, including hidden ones? How many rotations leave the coloring unchanged?
+ Two adjacent faces are red and all others blue. How many placements of the red pair are possible? Count by edges and explain why each can be reached. How many rotations preserve the original red pair?
][
+ U, D, L and R all touch F and can be at the front. B is opposite F, so B must be at the bottom.
+ Four orientations put U on top. Four put F at the front, since any neighbor can be on top. One has both. Count it once to get $4+4-1=7$.
+ The red face can occupy any of six positions. To preserve the coloring it must stay in its original position. The four turns about its face axis, including the identity, do this.
+ #block(breakable: false)[Each shared edge gives one pair, hence twelve placements. Any ordered adjacent pair can move to top and front. Reverse such a move to reach any other pair. To preserve the pair, keep its two faces in place or exchange them. Each choice determines the rotation, giving two.]
]

= How many readings of one tile?

Four dots mark the corners of a square tile. Paint each dot dark or white. You may spin the tile on the table, but you must keep its painted face up. Are there sixteen different designs, four different designs or some other number?

#plate[
  #image("../art/symmetry-binary.svg", width: 90%, alt: "Six representative square tiles with zero, one, two adjacent, two opposite, three and four dark corners.")
][The number of dark corners separates most designs. With two dark corners, check whether they share a side.]

With the corners named we have two choices at each of four corners, giving $2^4=16$ colorings. Once turns are free, every single dark dot can be moved to the top left. All six ways to place two dark dots fall into two types. Adjacent dots stay adjacent under rotation, and opposite dots stay opposite. Within each type turns connect all the placements.

Counting the cases in the picture gives six designs. Dividing sixteen by four would give only four. Why do the four turns fail to give four different readings of every design?

#pagebreak()
== Follow the turns of one coloring

Start with opposite dark dots at the top left and bottom right. A quarter turn changes which diagonal is dark. A half turn brings the dark pair back. A three-quarter turn gives the second diagonal again. Among the four turns, we see just two readings, each twice.

#plate[
  #table(columns: 3, align: center, inset: (x: .46em, y: .42em),
    [Dark dots], [Readings], [Turns that keep it],
    [None], [1], [4],
    [One], [4], [1],
    [Two neighbors], [4], [1],
    [Two opposite], [2], [2],
    [Three], [4], [1],
    [Four], [1], [4])
][The middle column adds to 16. In every row the last two entries multiply to four.]

The collection of readings obtained from a coloring by the allowed motions is its *orbit*. The motions that preserve the starting coloring form its *stabilizer*. They are a group because we can combine or undo them and still preserve the coloring.

#worked[Why the product is always four][
  With two opposite dark dots, exactly two turns preserve the coloring. Pick one particular turn that carries it to a desired reading. We could first use either of the two preserving turns, then do that particular turn. These give two different motions leading to the desired reading.

  Could there be a third? Follow any motion to the desired reading by the reverse of our particular turn. This leaves the start unchanged, so it must be one of the two preserving turns. Thus there are exactly two ways to reach each reading.
]

#pagebreak()
== The product behind the table

The reasoning uses no special feature of the number two or of rotations. With any finite group of allowed symmetries, each reading is reached by as many motions as preserve the starting design. Sorting all motions by their resulting readings gives

$ "readings" times "preserving motions" = "all motions". $

This is the *orbit–stabilizer rule*. A design that has many symmetries of its own uses up many motions just to repeat one reading.

#worked[Try a cube instead][
  Color one cube face dark. The dark face can move to six positions. Each position can be reached in four ways, since any of four neighboring faces can then be turned toward a chosen adjacent position. The product is $6 times 4=24$, the number of cube rotations.
]

#practice[
+ For a tile with two neighboring dark dots, list the sides that can have both endpoints dark as the tile turns. How many turns keep the starting coloring?
+ Allow all eight square symmetries. How many readings and preserving motions does a tile with exactly one dark dot have? Name its preserving motions.
+ In the two-color picture, would allowing the tile to be turned over merge any of the six designs? Give a reason covering every case.
+ A regular pentagon has one gold corner and four white ones. Use all ten symmetries of the outline. Predict the number of preserving motions using the product rule, then name them.
][
+ The dark edge can lie on the top, right, bottom or left. The four readings leave $4/4=1$ preserving turn, the identity.
+ The dark dot has four possible positions. The product rule gives $8/4=2$ preserving motions. They are the identity and the diagonal reflection through the dark corner.
+ No. A flip preserves the number of dark dots. With exactly two dark dots it also preserves whether they are adjacent or opposite. These tests already separate all six designs.
+ There are five possible readings, one for each position of the gold corner. The ten motions therefore give $10/5=2$ preserving motions. These are the identity and the mirror through the gold corner and the center.
]

= The tile maker's order

A tile maker offers three colors for every corner of a transparent square. Colors may repeat. A customer orders one of every different tile, allowing rotations and flips. Drawing all $3^4=81$ named-corner colorings and looking for duplicates sounds slow. Could the symmetries count the order for us?

== Put one motion in charge

For each motion, count the colorings that *stay unchanged* under it. A corner carried to another corner must have the same color as its destination. Following the motion repeatedly ties a whole set of corners together. Use one color choice for each set.

#plate[
  #image("../art/symmetry-fixed.svg", width: 99%, alt: "A quarter turn groups all corners together. A half turn gives opposite pairs. A diagonal mirror gives two single corners and one pair. A vertical mirror gives two pairs.")
][Matching numbers require matching colors. Different numbers are free to take the same color or different colors.]

#worked[The diagonal has a bigger collection][
  Reflect in the diagonal from top left to bottom right. Its two corners are fixed and can be colored separately. The other two exchange places and must agree. The three independent choices give $3 times 3 times 3=27$ colorings.

  A vertical reflection exchanges both pairs. It fixes no individual corner, yet $3 times 3=9$ whole colorings still match. A fixed coloring can have moving dots.
]

#pagebreak()
== Count agreements in two orders

Imagine a table with one row per named-corner coloring and one column per motion. Put a dot in a cell when that motion preserves that coloring. In a column, the dot count is exactly the number we have been calculating. What should a row count?

For a given coloring, its row has a dot for each preserving motion. Group together all rows that are readings of a single tile. Each row has the same number of possible readings, namely the size of that group of rows. By the product rule, its number of dots equals eight divided by that size.

So the entire group of rows contributes exactly eight dots. Each distinct tile contributes the same eight, however much symmetry it has. Count all dots by columns and divide by eight. This averaging method is called *Burnside's lemma*.

#plate[
  #table(columns: 4, align: center, inset: (x: .38em, y: .46em),
    [Motion], [How many], [Fixed each], [Dots],
    [Identity], [1], [$3^4=81$], [81],
    [Quarter turns], [2], [$3^1=3$], [6],
    [Half turn], [1], [$3^2=9$], [9],
    [Diagonal flips], [2], [$3^3=27$], [54],
    [Midline flips], [2], [$3^2=9$], [18])
][Both directions of a quarter turn are included. Each row in this shorter table combines motions with the same corner behavior.]

The identity allows all 81 colorings. Each quarter turn requires every corner to agree. A half turn exchanges opposite pairs. Adding the five contributions gives $81+6+9+54+18=168$ dots. The order contains $168/8=21$ tiles.

#pagebreak()
== Check the order by sorting colors

With one color on a tile, there are three possibilities. With exactly two colors, choose which of the three colors to omit. For each pair we have the four mixed designs from the previous lesson. This gives $3 times 4=12$ tiles.

If all three colors occur, one must appear twice. Choose that repeated color in three ways. Its two corners are neighbors or opposites. In either case a reflection preserving that pair as a set can exchange the other two corners. Thus the two arrangements of the remaining colors give the same tile. We obtain $3 times 2=6$ designs.

The sum $3+12+6=21$ agrees with the motion count. Sorting by colors makes the actual order easy to produce. The motion count has a different advantage. To change the size of the palette, we can keep the same table and change the base in each power.

#practice[
+ Repeat the table for two available colors with rotations and flips. Check the result against the six designs you drew earlier.
+ Keep the three colors but allow only turns. Find the number of tiles using the first three rows of the table. What number should you divide by?
+ The maker offers four colors. Find the number of different square tiles with rotations and flips allowed. How many use exactly one color?
+ An equilateral triangle has three dots, one per corner, each with three color options. Allow its three turns and three flips. Count the fixed colorings for each kind of motion and find the number of tiles. Check by grouping the tiles by how many colors they use.
][
+ The identity fixes 16 colorings. The two quarter turns fix two each. The half turn fixes four. The two diagonal mirrors fix eight each and the two midline mirrors fix four each. The total is $16+4+4+16+8=48$. Dividing by eight gives six designs.
+ The turn columns contribute $81+6+9=96$. We have four allowed motions, so each group of rows contributes four dots. Dividing by four gives 24 tiles. Allowing flips had merged some of these.
+ The total is $4^4+2 times 4+4^2+2 times 4^3+2 times 4^2=440$. Divide by eight to get 55. Exactly four use a single color, one per available shade.
+ The identity fixes $3^3=27$. Each nonidentity turn ties all three corners together and fixes three colorings. Each mirror has one fixed corner and one exchanged pair, giving nine. The result is $(27+2 times 3+3 times 9)/6=10$. Directly there are three single-color tiles, $3 times 2=6$ choices of repeated and single color, and one tile with all three colors. All six orders of three different colors agree because the triangle's motions realize every corner order.
]
