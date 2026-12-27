#import "../press.typ": *
#show: course.with("surfaces", 14, 18, [How can a traveler tell the shape of a world by following its edges and counting its tiles?])
#start[You can measure angles, work with fractions, use coordinates, and solve simple equations. A strip of paper and tape will help.][You will read gluing diagrams, predict cuts, count handles, and reconstruct an unfamiliar surface from a list of triangles.]

= The view from a tiny patch

Imagine a tiny traveler who can walk on a sheet but cannot lift off it. The sheet can bend. A fold may look sharp from across the room, yet the traveler can step across it. A place where three pages meet gives quite a different choice.

#plate[
  #image("../art/surfaces-patches.svg", width: 100%, alt: "A marks an inside point and B an edge point on flat sheets. C marks a fold where two flaps meet. D marks a spine shared by three flaps.")
][Focus on the marked point in each drawing. How many directions can a traveler explore nearby?]

Before reading further, try sorting these four patches. Which can be spread flat around the marked point, allowing stretching but no cutting, tearing or overlapping? Which have an actual edge there? Trace a tiny route around the point, keeping about the same distance from it.

On A a route can go all the way around. At B the edge stops it at both ends. At C we can unfold the two sheets into one ordinary sheet. D has three flaps sharing a spine. Opening two flaps flat leaves a third one competing for room. It will fail our test for a surface.

== What counts as a surface?

A *disk* includes a circle and everything inside it. For a local map we use an *open disk*, leaving off its outer circle. For an edge point we use half of an open disk, keeping the straight diameter but leaving off the curved rim.

#idea[Local maps][
  In the paper and tile models of this book, a *surface* has a small neighborhood of each point that can be mapped onto an open disk or a half-disk with its straight edge. A one-to-one, onto map that is continuous in both directions is called a *homeomorphism*. We require such a map here.

  A point modeled on the center of an open disk is an *interior point*. A point modeled on the middle of a half-disk's straight edge is a *boundary point*.
]

Continuous means that nearby positions map to nearby positions, to whatever accuracy we request. More precisely, near any one point we can make the change in the output as small as we wish by restricting the input sufficiently close to that point. The inverse condition applies the same rule when returning from the map to the surface. A map may stretch lengths and change angles.

We will study finite models assembled from polygons and familiar curved sheets. We count the skin of a ball as a surface, the filled ball as a solid, and a wire circle as a curve. A *sphere* here means the skin.

#worked[Is the tip of a cone a hole?][
  Cut a quarter from a paper disk and join the two exposed radii. The remaining angle around the tip is $270 degree$. To make a local map on a flat disk, leave distance from the tip unchanged and multiply every angular position measured from the seam by $360/270=4/3$.

  The two angular addresses of the seam become $0 degree$ and $360 degree$, which name the same ray. All rays meet at the center. Multiplying the angles by $3/4$ reverses the construction. The tip is an interior point even though it is sharp.
]

#plate[
  #image("../art/surfaces-cone.svg", width: 97%, alt: "Two arrows point outward along the straight edges of a 270 degree sector. The joined edges give a cone with one seam, and the dashed arc closes around its tip.")
][The two straight cuts become one seam. A short arc centered at the tip closes into a loop.]

== A test for tiled surfaces

Inside a triangle there is room for a little disk. Along an edge, one incident triangle gives a boundary and two give an interior seam. Three or more incident sheets give branching.

We use one deeper fact, called *invariance of domain*. A continuous one-to-one map of an open disk into the plane has an open image. At a branching edge two pages already form a disk. In any proposed plane map, even a half-disk map, its image would fill a neighborhood of the marked point. The third page must enter that same neighborhood by continuity, violating the one-to-one rule.

#pagebreak(weak: true)
At a vertex, follow the corners of all triangles that touch it. In each corner draw a short segment between the two sides close to the vertex. When sides are paired, join the matching ends of these segments. This little drawing is the *link* of the vertex.

#plate[
  #image("../art/surfaces-fans.svg", width: 100%, alt: "The first link is a pentagon around a point. In the half-fan the link is an open chain. Two fans sharing only a vertex have two disjoint chains.")
][The link is drawn in rust. Two fans touching just at a point fail the test even if their individual edges look fine.]

One cycle of corners can be spread through a full turn. One chain can be spread through a half turn. These are exactly the disk and half-disk cases. With two separate chains there are two independent fans. Removing their common point splits every sufficiently small patch, while a disk or half-disk with its central point removed stays in one piece. At a branching edge the link itself branches.

#practice[
+ A square of paper has four corners. Are those four points boundary points? Explain how a local map changes the angle at a corner.
+ At a vertex of a regular tetrahedron, three equilateral triangles meet. What is the total angle? By what factor can we rescale angular position to make a flat local map?
+ Two closed triangular sheets share only one corner. Every edge belongs to just one sheet. Why does the combined object fail to be a surface?
+ Six triangular corners meet in a cycle at a point. Each angle is $75 degree$. Can this still be an interior point? Explain the local map.
+ Four triangles meet along the same entire edge. Describe what a little route around a point halfway along that edge would look like. Which test fails?
][
+ Each corner is on the boundary. Its quarter-disk patch has angle $90 degree$. Doubling angular positions gives a half-disk of angle $180 degree$ with the two paper edges forming the straight diameter.
+ The total is $3 dot 60 degree=180 degree$. The three corners form a cycle, so use the factor $360/180=2$. The cycle, together with that rescaling, gives an interior map.
+ The link of the shared point has two separate segments. Removing the common point from a small patch disconnects the two fans. A single disk or half-disk cannot have that behavior at its center.
+ The angle sum is $450 degree$. The corners form one cycle, so compress angular positions by $360/450=4/5$. The amount of angle affects lengths and shapes but the cycle still gives a disk.
+ A small route has four possible semicircular arcs, one on each page, joining the same two points on the spine. The link has four branches at each of those points. It is neither a single cycle nor a single chain.
]

= Two ways to tape a strip

Make two paper strips, each about as long as a hand and a few fingers wide. Draw a dashed line along the center of each strip. Copy the corner letters and arrows from the figure onto one face. On each strip match the short ends, joining A to A and B to B. Tape just those ends together.

#plate[
  #image("../art/surfaces-strips.svg", width: 98%, alt: "On the untwisted rectangle both short arrows run upward from A to B. For the half twist the left arrow runs down to A and the right one runs up to A.")
][The arrowheads must meet. On the right the end letters force a half twist.]

The first strip becomes the side wall of a cylinder with no lids. The second becomes a *Möbius band*. The tape is a seam. At an ordinary point of the seam two half-disk patches fit to make a disk. At the joined corners the two quarter-disk patches make a half-disk. Both models pass the local surface test.

#plate[
  #image("../art/surfaces-bands.svg", width: 100%, alt: "The cylinder has a separate rim at top and bottom. On the half-twisted strip one rim continues all the way around. Both center lines close after one pass.")
][The thin rust line follows the middle of each strip. The heavier curves are the paper edges left free.]

== How many trips around an edge?

Place a pencil at a point of a free edge. Follow that edge as far as you can until you return to the starting point, without crossing the paper to another edge. Then look for any edge the pencil missed.

A *boundary component* is one whole connected piece of the boundary. On the cylinder, one trip along the bottom edge returns to A and stays on that edge. The top edge gives a separate trip through B. On the twisted band, the bottom edge goes from A to B. At B the same boundary continues along the top edge, from B back to A. There is just one boundary component.

#idea[Count after matching][
  A drawing of the unrolled strip has four sides. Two are joined and disappear into the interior, except at their endpoints. The other two become either two closed routes or one longer route. Count the actual routes on the finished surface.
]

An open disk patch cannot fit around the straight edge of a half-disk. By Lesson 1 its image must be open in the plane. Thus homeomorphisms match boundary points and whole components. The counts distinguish our surfaces.

== Keep track of a sideways step

Label the strip by coordinates $(t,s)$. Let $t$ run from $0$ at the left end to $1$ at the right end. Let $s$ run from $-1$ along the bottom to $1$ along the top. The center is at $s=0$.

On the cylinder, arriving at $(1,s)$ puts you back at $(0,s)$. On the twisted band, arriving at $(1,s)$ puts you at $(0,-s)$. The rule applies at every height. Checking one pair of corners gives the sign, then we can compute a whole journey.

#plate[
  #image("../art/surfaces-route.svg", width: 98%, alt: "A horizontal path at s returns to s on the cylinder. On the Möbius band it continues at −s for a second crossing.")
][Start above the center. On the twisted band the next pass lies below the center in the original rectangle.]

#worked[Follow a stripe at height $3/5$][
  Draw straight across from $(0,3/5)$ to $(1,3/5)$. On the cylinder you are done. On the Möbius band the endpoint is the point labeled $(0,-3/5)$. The stripe continues at that height until its next seam crossing. Negating twice gives $3/5$ again.

  The two horizontal lines on the rectangle become *one* closed stripe. At height zero the answer changes. Since $-0=0$, the center line closes after just one pass on either surface.
]

Try a second experiment. Walk along the center of the twisted band with one finger on the line and another finger a little to one side. Keep both fingers moving together. On the first return the main finger is back at the start, but the second finger has changed sides. This observation will give us a test for orientation.

#practice[
+ A strip is $24$ cm long and $5$ cm wide. Ignore the tape's thickness. Give the number and length of the boundary components after joining the short ends with no twist and with one half twist.
+ Start at $(0,-2/3)$ on the Möbius band. Give the height just after each of the first five seam crossings, moving along a horizontal stripe.
+ On the flat rectangle draw the three stripes at heights $-1/2,0,1/2$. How many closed curves do they form on each model?
+ A student gives the strip a full turn before taping it. What is the endpoint matching rule? How many boundary components result? Explain why a picture of the twist alone might mislead.
+ Cut a narrow opening straight across the cylinder along its taped seam. Do the same with the Möbius band. Describe each resulting surface and explain what happened to its boundary.
][
+ With no twist, each long edge makes its own $24$ cm circle. With a half twist both long edges form one $48$ cm circle. The short ends became the seam, so they add no length to the boundary.
+ The heights are $2/3,-2/3,2/3,-2/3,2/3$. A crossing negates the height, so an even number restores the starting value.
+ On the cylinder there are three separate circles. On the Möbius band the two outer stripes continue into each other and the middle closes on its own. There are two circles.
+ A full turn gives two sign reversals, so $(1,s)$ is matched to $(0,s)$. The two long edges close separately. The strip can look twisted in the room while its matching rule is the same as the cylinder's.
+ Opening the seam recovers a rectangle in both cases. It has one boundary running around all four sides. On the cylinder the cut connects the two old boundary routes. On the Möbius band the single route gets rearranged with two new copies of the seam and still gives one boundary.
]

= Worlds made from one square

In a square game world a traveler leaves through the right edge and enters through the left at the same height. A traveler who crosses the top enters at the bottom at the same horizontal position. What is the shape of the entire world?

First join the vertical sides to get a cylinder. Now bring its two boundary circles together, bending the tube around until the ends match. This gives the skin of a ring-shaped tube, called a *torus*. The square is a map of the torus with some positions shown more than once.

#plate[
  #image("../art/surfaces-torus.svg", width: 99%, alt: "The top and bottom arrows point right and the two vertical arrows point up. On the torus a circuit around the hole meets a circuit around the tube at the point p shared by all corners.")
][The horizontal edges become one long circuit. The vertical edges become one trip around the tube. They meet at $p$.]

== A recipe for reading a diagram

Give edges to be joined the same letter. The arrow tells us how to match. A tail joins a tail and a head joins a head. Between them, points the same fraction of the way along their arrows match. A traveler crossing a seam arrives at the matching point.

Number the corners $0,1,2,3$, beginning at the lower left and walking counterclockwise. In the torus diagram the two $a$ arrows match $0$ to $3$ and $1$ to $2$. The two $b$ arrows match $1$ to $0$ and $2$ to $3$. Each match is permanent. If $0$ matches $3$ and $3$ matches $2$, then $0$ also matches $2$. Following the chain gives one *vertex* from all four corners.

#plate[
  #image("../art/surfaces-worlds.svg", width: 100%, alt: "Beginning at bottom left, corners are 0, 1, 2, 3 in counterclockwise order. Both horizontal arrows point right and both vertical arrows up for the torus. Reverse the left arrow for the Klein bottle, then reverse the top arrow too for the projective plane.")
][Read the arrows carefully. A single reversed arrow can change the whole surface.]

#plate[
  #image("../art/surfaces-corners.svg", width: 98%, alt: "The lower left corner 0 makes the upper right sector of the disk. Going counterclockwise around the center, the remaining sectors are 1, 2 and 3.")
][The four little patches near the torus corners assemble into one disk. The colors track the pieces.]

An instruction to match corners alone would leave us unsure how their nearby points fit. We also know which *edges* are joined. Following the paired sides of the corner patches gives a single cycle, so the vertex passes the link test.

== Two other square worlds

#worked[Turn one vertical arrow around][
  In the middle diagram, the $a$ arrows still give the pairs $0,3$ and $1,2$. The $b$ arrows now give $1,3$ and $2,0$. There is still one vertex. Its four patches follow the cycle $0,3,1,2,0$.

  The world is the *Klein bottle*. Leaving through the right at height $y$ on a unit square brings you to the left at height $1-y$. The top and bottom still meet without a reversal. A traveler can keep using ordinary disk maps, even though a narrow path around the middle behaves like the center of a Möbius band.
]

#pagebreak(weak: true)
In the last diagram both pairs reverse parallel positions. Both letters match $0$ to $2$ and $1$ to $3$. This time there are two vertices, each with a cycle of two corners. Two quarter-turn sectors glued along both pairs of rays form a cone patch, which we know how to flatten.

The resulting surface is the *projective plane*. Each boundary point of the original square has been matched to the point directly opposite through the center. Round the square symmetrically to get a disk with opposite rim points matched. All three worlds have no boundary left. We can still read the diagram when the finished object would pass through itself in space.

== A way to write the arrows

Walk around the square counterclockwise starting at corner $0$. Write the letter when you travel with its arrow and attach a superscript $-1$ when traveling against it. The superscript records direction. Read $a^(-1)$ as “backward along $a$.”

#plate[
  #table(columns: (44%,56%),
    [*Square world*], [*Boundary word*],
    [Torus], [$a b a^(-1) b^(-1)$],
    [Klein bottle], [$a b a^(-1) b$],
    [Projective plane], [$a b a b$],
  )
][The word records the walk before gluing. After gluing these edges are seams inside the surface.]

#practice[
+ Start the torus boundary walk at corner $1$ instead of $0$. Write the new word. Does the surface change?
+ A traveler exits the right edge at height $0.3$. Give the new height on the left edge for all three diagrams. Repeat for a traveler leaving the top at horizontal coordinate $0.3$.
+ On the projective plane, draw the two corners belonging to the vertex of corner $0$. Explain why their total angle does not force a boundary there.
+ Draw the arrows for the word $a a^(-1) b b^(-1)$. List the joined corner groups. Are there any free edges?
+ On the Klein bottle, a traveler goes straight to the right at height $1/4$. How many square widths are needed to return to the same position? Find a height that behaves differently.
][
+ Starting at $1$ gives $b a^(-1) b^(-1) a$. Only the starting point of the walk changes. The matches stay the same.
+ Crossing right to left gives $0.3$ on the torus and $0.7$ on the other two. Crossing top to bottom gives $0.3$ on the torus and Klein bottle, and $0.7$ on the projective plane.
+ The lower left and upper right corners meet. Both pairs of short sides of their corner patches are joined, so the link is a closed cycle. The total angle $180 degree$ spreads to $360 degree$ just as at a cone tip.
+ The bottom arrow runs $0$ to $1$ and the right one $2$ to $1$. The top arrow runs $2$ to $3$ and the left one $0$ to $3$. Thus $0$ and $2$ merge, while $1$ and $3$ each stay in a group of their own. All four edges have partners.
+ The first pass changes the height to $3/4$, the second back to $1/4$. Two widths are necessary. At $1/2$ the reflected height equals the original height, so one width suffices.
]

= Can everyone agree on clockwise?

Draw a small curved arrow on a scrap of paper. Hold it against a table and move it around without lifting or turning it over. It still indicates the same sense of rotation. Now imagine carrying a tiny local map around the center line of a Möbius band. Could it return as its mirror image?

#plate[
  #image("../art/surfaces-transverse.svg", width: 99%, alt: "Small arrows point up along the middle as a traveler walks rightward. The half twist brings the last arrow beside the first, pointing down.")
][Carry a short arrow sideways as you walk forward. At the seam, the arriving arrow and the starting arrow point to different sides.]

The direction of travel returns to itself, yet the sideways arrow reverses. The ordered pair “forward, then sideways” has changed its sense of rotation. A traveler using this pair to decide which way to turn would come home with the opposite meaning of left.

#idea[Orientation][
  A surface is *orientable* if it is possible to choose a sense of rotation on every small patch so that the choices agree wherever the patches overlap. One such consistent choice is an *orientation*. A surface with no such choice is *nonorientable*.
]

On a sphere, looking at each patch from outside gives a consistent choice. A flat circular ring of paper inherits the choice of its sheet. On the Möbius band a single journey contradicts any starting choice. To decide the question on complicated diagrams we need an exact test.

== The shared-edge rule

Give a triangle a cyclic order of its vertices. The order $A B C$ directs its edges from A to B, B to C, and C to A. Starting at B gives the same order $B C A$. Swapping two letters reverses the order.

#plate[
  #image("../art/surfaces-orient.svg", width: 99%, alt: "Triangles ABC and CBD direct their common side in opposite directions. Reversing only the second triangle makes both walks go from B to C.")
][Watch the two arrows immediately beside the common edge BC. Consistent rotation makes them run in opposite directions.]

Lay two neighboring triangles flat on one sheet. If both are walked around clockwise, each walk keeps its own triangle on the right. Along the shared edge their interiors are on opposite sides. Their walks must run in opposite directions there.

#worked[Spread one choice through a mesh][
  Suppose one face is ordered $A B C$ and a neighbor has vertices B, C, D. The first walk uses B to C, so give the second the order $C B D$. It now uses B to D. A third face sharing that edge with extra vertex E must use D to B, hence may be ordered $D B E$.

  Continue across every edge with a neighbor. If you reach an already marked face, compare what it has with what is required. A conflict forces failure. Reversing the very first triangle would reverse every forced choice and leave the same conflict.
]

Why does success suffice? Across each joined edge the choices agree when unfolded. At a vertex the link is one chain or cycle. Its fan connects all incident faces by edge steps, so the check reaches them all and orients the whole patch. Continue on each connected piece.

== One polygon can tell the story

Suppose a whole surface comes from one polygon with pairs of sides joined. Choose a direction to walk around the polygon. Compare the walk to the matching arrows, recording a plus for traveling with an arrow and a minus for going against it.

#plate[
  #image("../art/surfaces-signs.svg", width: 99%, alt: "The interior arrows travel counterclockwise in each square. On the torus each pair of labels receives opposite signs. On the Klein bottle both b sides have plus signs.")
][The inner arrows show the walk. The colored arrows give the matches. Each seam needs one plus and one minus.]

The polygon interior is a single piece. Its orientation fixes the direction on every side. After matching, each pair must carry opposite walks, so its two occurrences must have opposite signs. Conversely, when all pairs pass, the orientation fits across every seam. Free boundary edges have no partner to check.

The torus word passes for $a$ and $b$. The Klein bottle word fails for $b$. Both pairs fail in $a b a b$ for the projective plane. Two conflicts on different seams do not cancel. Either one already contradicts a consistent choice.

#practice[
+ List the three cyclic orders that give the same orientation as $P Q R$. List the three that reverse it.
+ Orient the triangle with vertices $1,2,3$ by $1,2,3$. Give consistent cyclic orders for its neighbors with vertex sets $1,2,4$ and $2,3,4$. Check their shared edge.
+ Test the words $a b c a^(-1) b^(-1) c^(-1)$ and $a b c a^(-1) b c^(-1)$ for orientability, assuming the vertex tests pass.
+ Explain why a surface containing a Möbius band as a strip cannot be orientable. Locate such a strip on the Klein bottle square.
+ Two separate triangular faces each have edges labeled A, B, C. Every A is matched to the other A, and likewise for B and C. Walking around each triangle in its printed order gives the word $A B C$ on both. Does this force a conflict? Explain why the one-polygon rule needs its hypothesis.
][
+ The same orders are $P Q R$, $Q R P$, $R P Q$. The opposite orders are $P R Q$, $R Q P$, $Q P R$. Moving the starting point preserves all directed edges. Reversing the walk reverses them all.
+ Use $2,1,4$ along the first shared edge and $3,2,4$ along the second. The first uses $4$ to $2$ while the second uses $2$ to $4$, so the new neighbors also agree.
+ In the first word every letter appears once forward and once backward, so it passes. In the second both occurrences of $b$ are forward. Reversing the polygon's orientation changes them both to backward and leaves the conflict.
+ A global orientation would restrict to one along the strip, contradicting the trip around its center. In the Klein square take the horizontal strip $0.4<=y<=0.6$ crossing the vertical seam. The rule $y mapsto 1-y$ reverses its two sides.
+ Reverse the orientation chosen for the second triangle. Its walk now uses every matched edge in the direction opposite the first walk. The triangles form an orientable double of a disk. Two separate interiors allow two initial choices, whereas one polygon's interior fixes all its sides together.
]

= A number that survives redrawing

Draw a square on paper and count four vertices, four edges and one face. Add a diagonal. The two drawings have different numbers of edges and faces. How can a count tell us about the surface itself if every new line changes the count?

#plate[
  #image("../art/surfaces-refine.svg", width: 100%, alt: "Four ways to tile a square give the counts 4 − 4 + 1, 5 − 5 + 1, 4 − 5 + 2 and 5 − 8 + 4. Each gives one.")
][Compare the arithmetic for the original square, a split edge, a diagonal and a new center vertex.]

Count the corners and junctions as *vertices*, the stretches between them as *edges*, and the remaining open regions as *faces*. We require a tiling in which every face has an interior like an open disk. An edge may loop back to its starting vertex. We include the boundary in the network of edges. Only the drawn surface counts, so the paper outside the square contributes no face.

#idea[Euler characteristic][
  For a tiled surface, let $V$ be the number of vertices, $E$ the number of edges and $F$ the number of faces. The *Euler characteristic*, written with the Greek letter chi, is
  $ chi=V-E+F. $
  Count matched parts only once after gluing.
]

Splitting one edge gives one new vertex and one extra edge. Adding a diagonal across a face gives one extra edge and one extra face. Neither changes $chi$. A new vertex inside a polygon joined to its $k$ corners gives one extra vertex, $k$ new edges and $k-1$ extra faces. Again the change is zero.

== Why a whole triangulation works

#plate[
  #image("../art/surfaces-diskcount.svg", width: 100%, alt: "A hexagon has two inner vertices joined to one another and each joined to four rim vertices. Six rim edges and nine internal edges bound eight triangles.")
][A hexagonal disk has been divided into eight triangles. Try counting its edges using the triangle sides.]

Suppose a convex polygon has $b$ boundary vertices and $i$ interior vertices after drawing a straight-edged triangulation. Let $T$ be the triangle count. We can count the sum of all angles in two ways. The triangles give $180 degree$ each. Each interior vertex contributes $360 degree$ and the boundary angles total $(b-2) dot 180 degree$. This last formula follows by drawing diagonals from one corner in a convex polygon. If new points split straight sides, each adds $180 degree$ to the sum. Dividing by $180 degree$ gives
$ T=2i+b-2. $

Counting triangle sides gives $3T=2E-b$, since each interior edge occurs twice and each of the $b$ boundary edges occurs once. Put these facts together.

#worked[The value for any such tiled polygon][
  There are $i+b$ vertices. Substitute the edge count to obtain
  $ chi=i+b-(3T+b)/2+T=i+(b-T)/2. $
  Now use $T=2i+b-2$. We obtain $chi=1$, independent of how many triangles were drawn. For the hexagon, $8-15+8=1$.
]

We can replace one polygonal face in a larger model by such a triangulation. Split its boundary edges first, a move already checked. The new interior vertices, interior edges and triangles together contribute $1$, since the polygon's boundary has equally many vertices and edges. They replace one face, whose contribution was also $1$.

This explains why refining our polygonal drawings preserves the answer. Overlay two drawings made of finitely many straight pieces. Split at crossings and triangulate to get a refinement of both. Their counts must agree.

#pagebreak(weak: true)
The general *invariance theorem for Euler characteristic* says any two homeomorphic tiled surfaces have the same value. We use the full theorem without proof. A *closed* surface in our finite models has no boundary.

== Count on the finished surface

A cube's skin has $8$ vertices, $12$ edges and $6$ faces, giving $chi=2$. Expanding it outward from its center until every ray meets a round sphere gives a homeomorphism. A tetrahedron confirms the same value with $4-6+4=2$.

#plate[
  #table(columns: (42%,12%,12%,12%,16%),
    [*Model*], [$V$], [$E$], [$F$], [$chi$],
    [Cylinder], [2], [3], [1], [0],
    [Möbius band], [2], [3], [1], [0],
    [Torus], [1], [2], [1], [0],
    [Klein bottle], [1], [2], [1], [0],
    [Projective plane], [2], [2], [1], [1],
  )
][Each row uses the single rectangle or square before gluing. Its interior supplies one face.]

On a cylinder the two free edges are separate edges. The other two become one seam. On the twisted band the two free edges still count as two edges even though they form one boundary component. On the torus both pairs become seams. Their endpoints all name one vertex.

Erasing a cylinder’s seam seems to leave one face. But the remaining region wraps around the cylinder. The seam is what made the face a disk.

#practice[
+ Count $V,E,F$ for a rectangle divided into three columns and two rows of equal rectangles. Check $chi$ before and after drawing a diagonal in each small rectangle.
+ A closed surface is tiled by $20$ triangles and has $12$ vertices. How many edges does it have? Find $chi$.
+ A disk made of $10$ triangles has $8$ boundary edges. Find the numbers of edges, vertices and interior vertices.
+ Compute $chi$ for the model $a a^(-1) b b^(-1)$ from Lesson 3. Which familiar closed surface shares its value?
+ A classmate claims that two models with equal $chi$ must be homeomorphic. Give an example that can be distinguished by boundary count, then one that needs a different test.
][
+ The grid has $4 dot 3=12$ vertices, $3 dot 3+4 dot 2=17$ edges and $6$ faces. Thus $12-17+6=1$. Six diagonals give $23$ edges and $12$ faces, leaving $12-23+12=1$.
+ Every edge has two incident triangle sides, so $2E=60$. We get $E=30$ and $chi=12-30+20=2$.
+ From $30=2E-8$ we get $E=19$. Then $V-19+10=1$ gives $V=10$. Eight vertices lie on the boundary, so two are interior.
+ The vertex groups are $lr({0,2})$, $lr({1})$ and $lr({3})$. There are two matched edges and one face. Thus $chi=3-2+1=2$, the value for a sphere.
+ The cylinder and Möbius band both have $chi=0$ but have two and one boundary components respectively. The torus and Klein bottle have $chi=0$ and no boundary. Only the torus is orientable.
]

= Predict the result of a cut

Draw a line across a disk from one boundary point to a different boundary point. Cut along the line. You obtain two disks, each with Euler characteristic $1$. How did the total grow from $1$ to $2$?

#plate[
  #image("../art/surfaces-arc.svg", width: 99%, alt: "A vertical arc across the disk has two edges meeting at a marked midpoint. The cut leaves a copy of each edge and all three vertices on each piece.")
][Each point of the cut, including its endpoints, now has a copy on each side. Here one extra vertex marks the middle.]

We will cut along simple paths that follow edges of a tiling. A *simple arc* has no self-intersections and has distinct endpoints. For this cutting rule only its endpoints touch the boundary. A *simple closed curve* returns to where it starts, meets itself nowhere else and lies in the interior. We can add edges to the tiling first to mark the cuts.

#idea[The count along a cut][
  An arc of $k$ edges has $k+1$ vertices. Cutting duplicates them, so the total change in $chi$ is $(k+1)-k=1$. A closed curve of $k$ edges has $k$ vertices. Cutting it gives a change of $k-k=0$. In either case the interiors of the old faces are untouched.

  When the surface falls into pieces, add the Euler characteristics of all pieces.
]

An arc need not separate the surface. Cut a cylinder along a seam from one rim to the other. It becomes a single rectangle, with $chi$ rising from $0$ to $1$. A closed curve can separate. Cut a sphere along its equator and the two disks have total $2$, exactly the old value.

== Gluing in reverse

If two tiled pieces $A$ and $B$ meet along a shared part $C$ made of whole vertices and edges, summing their counts includes the shared items twice. Subtract one copy of each shared contribution. This gives
$ chi(A union B)=chi(A)+chi(B)-chi(C). $
A circle has equal numbers of vertices and edges, so its contribution is zero. An interval has one more vertex than edges, so its contribution is one.

#worked[A lid for a tube][
  Attach a disk to one rim of a cylinder. The two pieces meet in a circle, so $chi=0+1-0=1$. We obtain a cup with a single rim that can spread into a disk. Close the other end with a second disk and $chi$ rises to $2$. Now we have a sphere.
]

When two distinct boundary circles of one model are joined, the count also stays unchanged. Matching two copies of a tiled circle removes equal numbers of vertices and edges. We can join the two rims of a cylinder into a torus or reverse the pairing to get a Klein bottle.

== A cut that comes back on the other side

Before cutting a Möbius band, predict the number of pieces after a cut along its center line. In the flat rectangle, the cut divides the sheet into an upper half and a lower half. The matching rule still connects them.

#plate[
  #image("../art/surfaces-middlecut.svg", width: 100%, alt: "The upper half runs from A pointing down to B pointing up. Turning the lower half over puts the two upward B arrows together and leaves the outer A arrows both pointing down.")
][Cut along the dashed line. Flip the lower half top to bottom and place it to the right of the upper half. The B ends now match.]

#pagebreak(weak: true)
Follow the upper half right into the lower half. A second pass returns to the first. Both A arrows in the longer drawing point down. Taping them gives a cylinder, twice as long and half as wide. Even twisted in the room, it has two boundary components and $chi=0$.

The center line of a Möbius band is *one-sided*. Its small strip of nearby points is itself a Möbius band. A cut there creates one new boundary circle that goes twice around the old route. A *two-sided* curve has a small cylindrical strip around it and cutting creates two new boundary circles. Both operations duplicate the same number of vertices and edges.

== A cut one third of the way across

On the band of Lesson 2 start one third of the width in from an edge. The height is $1/3$ or $-1/3$. Draw the line all the way around until it closes. In the unrolled strip you have drawn both horizontal lines. Only now imagine the cut.

The middle portion keeps the reversal and forms a narrower Möbius band. The outer portions continue into each other, forming a cylinder by the same two-pass argument. Draw these three portions with their arrow labels before trying it with paper. The matching rule predicts which pieces will stay together even when the actual bands are hard to untangle.

#practice[
+ A disk is cut along three disjoint simple arcs, each with distinct endpoints on its rim and no other boundary contact. If all the pieces are disks, how many are there? Use the count.
+ A cylinder is cut along a circle halfway between its rims and parallel to them. How many pieces, boundary components in total and units of $chi$ result?
+ Cut a torus along the circle represented by its two identified vertical edges. Describe the result. Cut that result along the remaining horizontal seam. What changes?
+ Two disks are taped together along one boundary interval of each. Compute $chi$ and describe the finished shape. What if their entire rims are matched instead?
+ A one-sided curve runs around the center of a Möbius band. A student says a single new boundary circle means the cut contains only one copy of each old edge. Explain the error using a center curve tiled with six edges.
][
+ The disk starts with $chi=1$. Each cut increases the total by one, giving $4$. Each resulting disk contributes one unit, so there are four disks.
+ The two halves are cylinders. Each has two boundary circles, for a total of four, and each contributes zero to $chi$. The closed cut changed the number of pieces but kept the total at zero.
+ Undoing the vertical seam gives a cylinder with two boundary circles and $chi=0$. The horizontal seam is now an arc joining those circles. Cutting it yields a square, one boundary and $chi=1$.
+ The interval contributes $1$, so the total is $1+1-1=1$. The remaining boundary arcs form one rim and the two disks spread into a larger disk. Matching full rims subtracts zero and gives a sphere with $chi=2$.
+ Following the new boundary takes two passes around the old center. It has twelve edges and twelve vertices. Relative to the six old edges and vertices, the cut has added six of each. The two copies belong to one circuit.
]

= Handles, crosscaps and missing disks

Imagine a box of surfaces whose labels have fallen off. You may count boundary circles, carry a little arrow around, and count vertices, edges and faces. Are these tests enough to restore every label?

Restrict attention to connected surfaces built from finitely many closed polygon tiles with their sides matched or left as boundary. There are no missing limit points or endless trails of smaller and smaller tiles. Such surfaces are *compact*. In this setting a *closed surface* means a compact surface with no boundary.

== Three operations on a sphere

Removing the interior of a small disk leaves its rim behind. This increases the boundary count by one and reduces $chi$ by one, because putting the disk back adds one. Remove three disjoint disk interiors from a sphere and the result has $chi=2-3=-1$.

#plate[
  #image("../art/surfaces-pants.svg", width: 93%, alt: "A disk with two smaller disks removed stretches into a pair of trousers. The outer rim becomes the waist and the two smaller rims become cuffs.")
][One missing disk makes the sphere into a disk. Remove two more inside it. The three-rimmed result is called a pair of pants.]

To add a *crosscap*, remove one disk interior and glue the boundary of a Möbius band to the new rim. The band contributes zero and uses up the rim. The net effect is to reduce $chi$ by one without changing the number of boundary circles. The resulting surface is nonorientable because it contains the band.

To add a *handle*, remove two disjoint disk interiors. Connect the two rims with a cylinder. Choose the joins so that a sense of rotation on the old sheet extends over the tube. We have subtracted two, then added the cylinder's zero. The two new rims have been used up, so the final boundary count is unchanged.

#plate[
  #image("../art/surfaces-handle.svg", width: 100%, alt: "Remove two disks from the same sphere and attach the two ends of an arched tube to the exposed rims.")
][Adding one handle to a sphere gives a torus. The two circles of attachment become interior seams.]

== The classification theorem

#idea[The two families][
  Every connected compact surface in our course is homeomorphic to exactly one of the following types.

  - An orientable surface made by adding $g>=0$ handles to a sphere and removing $b>=0$ disk interiors. Its Euler characteristic is $2-2g-b$.
  - A nonorientable surface made by adding $k>=1$ crosscaps to a sphere and removing $b>=0$ disk interiors. Its Euler characteristic is $2-k-b$.

  The handle count $g$ is called the *orientable genus*. The crosscap count $k$ is the *nonorientable genus*.
]

Our arithmetic proves the formulas for the listed models. The deeper part, that every connected compact surface can be put into one of these forms, is the *classification theorem for compact surfaces*. We use that theorem here. Once the family is known, the arithmetic also explains uniqueness. Boundary count and Euler characteristic determine the remaining number.

#worked[Identify an unfamiliar mesh][
  A connected orientable surface has $26$ vertices, $81$ edges, $52$ faces and one boundary circle. First compute
  $ chi=26-81+52=-3. $
  Now $-3=2-2g-1$ gives $2g=4$. We have a two-handle surface with one disk interior removed.
]

#pagebreak(weak: true)
As a check, triangular faces would give $2E-3F=162-156=6$ boundary edges. Six edges can make one boundary circle. A walk along the boundary tests how they fit together.

When a calculation gives half a handle, stop. The data conflict. Recheck the directions around paired edges, count the vertex groups after matching, and follow each entire boundary. Changing a boundary count by one can change the parity of the answer.

== Joining two different surfaces

Remove a disk interior from each of two connected surfaces and join the new circles. This operation is called a *connected sum*. Each opening costs one unit of Euler characteristic and joining the circles costs none. The result has
$ chi = chi_1+chi_2-2. $
For orientable inputs choose compatible orientations along the new seam. If a Möbius band remains in either piece, the combined surface is nonorientable.

#worked[A handle meets a crosscap][
  Take a torus with $chi=0$ and a projective plane with $chi=1$. Their connected sum has $chi=0+1-2=-1$ and no boundary. The projective plane is a sphere with one crosscap by the theorem. Open the disk away from its Möbius band, so the band stays.

  Use the nonorientable formula $-1=2-k$. This surface belongs to the three-crosscap family. A description mixing handles and crosscaps can hide a simpler label.
]

#practice[
+ Classify a connected closed orientable surface with $chi=-6$. How many crosscaps would a nonorientable surface with the same counts have?
+ A sphere with three disk interiors removed and a torus with one disk interior removed have equal $chi$. Which test separates them?
+ A connected closed mesh has $chi=1$. Can it be orientable? Identify it. Repeat for a connected nonorientable closed mesh with $chi=0$.
+ Two pairs of pants are joined along one boundary circle from each. Classify the result. Then join the four remaining circles in pairs so the result is orientable. Classify it again.
+ A connected orientable surface has two boundary components and Euler characteristic $-3$. Decide whether the report is consistent. If only the word “orientable” was wrong, find the correct shape.
][
+ For the orientable surface, $2-2g=-6$ gives $g=4$. In the other family $2-k=-6$ gives $k=8$. Both calculations use $b=0$.
+ Both have $chi=-1$ and both are orientable. Following the boundary gives three circles for the first and one for the second.
+ The orientable equation $2-2g=1$ has no integer solution. The nonorientable equation gives $k=1$, a projective plane. For $chi=0$ the nonorientable formula gives $k=2$, the Klein bottle by its earlier square model.
+ Joining along a circle gives $chi=-1-1=-2$. Four boundary circles remain, and the two separate pieces can be oriented to agree. Thus $2-2g-4=-2$, giving a sphere with four disks removed. The remaining joins keep $chi=-2$ and leave no boundary. The orientable closed result has $g=2$.
+ With $b=2$ the orientable formula gives $-2g=-3$, impossible for integer $g$. In the nonorientable family $-k=-3$, so three crosscaps with two disk interiors removed fit.
]

= Curvature with a protractor

Place three square corners together. One quarter turn is missing. Add a fourth and the corners fill a flat disk. A fifth would force an overlap in the plane. On a surface assembled from tiles, these possibilities measure how much turning is concentrated at a vertex.

#plate[
  #image("../art/surfaces-defect.svg", width: 93%, alt: "Three square corners leave an empty quadrant, four fill a turn, and the fifth covers the first quadrant a second time.")
][The fifth square would lie on top of the first in a flat drawing. The hatched part is counted twice.]

At an interior vertex, add all angles of incident faces measured in their own flat tiles. Include a corner every time it occurs, even if several corners of one tile are glued to the same vertex.

#idea[Angle defect][
  At an interior vertex the *angle defect* is $360 degree$ minus the total face angle there. At a boundary vertex use $180 degree$ instead. A positive defect marks a shortage of angle, a negative defect an excess. A flat interior point and a straight boundary point both have zero defect.
]

The cube has three right angles at each vertex. Its defect there is $90 degree$. Adding over eight vertices gives $720 degree$. A regular tetrahedron has three angles of $60 degree$ at each vertex. Its four defects of $180 degree$ also total $720 degree$. Why do the two answers agree?

== Count every angle once

Start with a closed surface tiled by flat triangles. Each edge occurs twice among triangle sides, so $3F=2E$. Subtract the total of all face angles from the full turns available at all vertices. The total defect $D$ is
$ D=360 degree dot V - 180 degree dot F. $
We can rewrite this as
$ D=360 degree (V-E+F)=360 degree dot chi, $
since $E=3F/2$. This is a discrete form of the *Gauss–Bonnet theorem*. The global total is determined by the surface. The amount at each vertex depends on the shapes and arrangement of tiles.

For a square or another convex polygon, draw diagonals to make triangles. The corner angles of the new triangles add back to the angle of the old polygon. The diagonals change neither total defect nor Euler characteristic, so the result still works.

#worked[What about the boundary?][
  Write $b$ for the number of boundary *edges* in this calculation. There are also $b$ boundary vertices because the boundary is a disjoint union of circuits. Each boundary vertex contributes only half a full turn to the starting budget. The face count gives $3F=2E-b$.

  Therefore
  $ D=360 degree dot V-180 degree dot b-180 degree dot F. $
  Substituting $b=2E-3F$ gives the same rule $D=360 degree dot chi$. A rectangular sheet has four boundary defects of $90 degree$, totaling $360 degree$ as expected for a disk.
]

== Design a ball from two kinds of panels

Suppose a sphere is tiled by regular pentagons and hexagons, with exactly three panels meeting at every vertex and matching edge lengths. A pentagon has interior angle $108 degree$ and a hexagon $120 degree$, by the polygon angle formula.

#plate[
  #image("../art/surfaces-football.svg", width: 99%, alt: "A ball of pentagons and hexagons sits beside one opened corner. Sectors of 108, 120 and 120 degrees leave a 12 degree gap.")
][One regular pentagon and two regular hexagons use $348 degree$. At this corner the angular gap is $12 degree$.]

Begin with three hexagon corners at a vertex. Their total is $360 degree$. Each pentagon corner in place of a hexagon corner adds $12 degree$ of defect. This counting rule still works if two pentagons meet.

#worked[How many pentagons?][
  Each pentagon contributes five corners, hence $5 dot 12 degree=60 degree$ to the total. Hexagons contribute no shortage relative to the three-hexagon budget. A sphere requires $720 degree$, so there must be $720/60=12$ pentagons.

  The argument determines the number of pentagons without giving a unique hexagon count. To determine that count we would need more information, such as the total number of vertices.
]

On an orientable closed surface with two handles, $chi=-2$, so the defects must sum to $-720 degree$. Even if many vertices have small positive defects, somewhere the angle budget has to run over. Bending a paper tile without stretching it cannot change its measured corner angles.

#practice[
+ Eight equilateral triangles meet at an interior vertex. Find the defect. What would happen if you tried to lay them flat without overlaps?
+ A connected closed orientable tiled surface has total defect $-1440 degree$. Find its genus.
+ A sphere made of pentagons and hexagons as above has $60$ vertices. Find the number of hexagons and check the edge count.
+ A flat L-shaped polygon has five $90 degree$ corners and one $270 degree$ corner. Add its boundary defects and compare with its Euler characteristic.
+ Suppose every face of a closed surface is a square. Let $n_j$ count the vertices incident to exactly $j$ square corners. Prove that the sum of $(4-j)n_j$ over all $j$ is $4chi$. What does this require on a sphere if only three or four squares meet at any vertex?
][
+ The total is $8 dot 60 degree=480 degree$, giving defect $-120 degree$. After six triangles the turn is full. The two extra triangles overlap the first two if the fan is kept flat.
+ Divide by $360 degree$ to get $chi=-4$. The closed orientable equation $2-2g=-4$ gives $g=3$.
+ There are $12$ pentagons. Count all panel corners to get $12 dot 5+6H=3 dot 60$, so $H=20$. The $180$ sides pair into $90$ edges. Indeed $60-90+32=2$.
+ The five convex corners each contribute $90 degree$. The inward corner contributes $180 degree-270 degree=-90 degree$. The sum is $360 degree$, matching a disk with $chi=1$.
+ A vertex of type $j$ contributes $90 degree (4-j)$. Sum the contributions and divide the total $360 degree dot chi$ by $90 degree$. For a sphere the right side is $8$. Vertices with four corners contribute zero and those with three contribute one each, so there are eight vertices of the latter kind.
]

= Straight trips on a flat torus

A traveler in a unit square walks straight through the right edge and appears at the left, still walking in the same direction. The top and bottom also match. Suppose the traveler moves three units right and two units up per hour. Where will the traveler be after an hour? How soon will the starting point reappear?

Measure distances using the flat squares themselves. The bent tube illustration tells us the topology of a torus. Lengths on that curved drawing would give a different geometry. Here every little square stays flat, even when it crosses a seam.

#plate[
  #image("../art/surfaces-orbit.svg", width: 100%, alt: "A straight segment from (0.1, 0.2) to (3.1, 2.2) crosses vertical, horizontal, vertical, horizontal and vertical grid lines in order. Its pieces in one square run parallel.")
][Start at $(0.1,0.2)$. The five numbered crossings in the tiled plane explain how the pieces in one square connect.]

Lay out copies of the square, edge against edge. A straight trip can continue into each new copy. Afterward subtract whole numbers from each coordinate to return to the original square. For instance $(2.5,1.8)$ and $(0.5,0.8)$ name the same position.

#idea[Coordinates on the flat torus][
  Two plane points describe the same torus position exactly when both coordinate differences are integers. A straight route returns to its starting position when its horizontal and vertical displacements are both integers.
]

#worked[The first return][
  After $t$ hours the displacements are $3t$ and $2t$. At $t=1$ they are both integers. Could they also be integers earlier? If so their difference $3t-2t=t$ would be a positive integer smaller than one.

  The first return takes one hour. The length is $sqrt(3^2+2^2)=sqrt(13)$ square widths because the route is straight in the tiled plane. Starting somewhere else changes the crossing times but leaves the first return unchanged.
]

For velocity $(6,4)$ the same route takes half as long. In general, if $p,q$ are positive integers and the velocity is $(p,q)$, divide both by their greatest common divisor $d$. The smaller pair $(p/d,q/d)$ describes one circuit.

To see this, first take numbers $m,n$ with no common factor greater than one. If $m t$ is an integer, then $t$ is a fraction. Write it in lowest terms. For $m t$ and $n t$ both to be integers, its denominator must divide both $m$ and $n$. It must therefore be one. For the original velocity, apply this argument to $d t$. The first return occurs at $t=1/d$.

== Find the nearest copy

#plate[
  #image("../art/surfaces-shortcut.svg", width: 99%, alt: "The long dashed route goes up and right from A to B. The short route goes down and left, crossing the left and bottom edges. In the grid it ends at B′ just below and left of zero.")
][The dashed trip stays in the square. The short route in rust heads toward a different copy of the same destination.]

From $A=(0.1,0.2)$ to $B=(0.9,0.9)$ the direct displacement is $(0.8,0.7)$. But $B'=(-0.1,-0.1)$ describes the same destination. The new displacement is $(-0.2,-0.3)$ and the distance is just $sqrt(0.13)$.

Any piecewise straight route ends at a copy of B. By the triangle inequality it costs at least the straight distance to that copy. Squared distance adds the squared changes, so minimize each separately. Subtracting one on each axis works. The straight segment to that copy attains the bound.

== A trip that visits every neighborhood

Take velocity $(1,sqrt(2))$. A return would require a positive integer time $n$ with $n sqrt(2)$ an integer. Dividing by $n$ would make $sqrt(2)$ rational. Why is this impossible? If $sqrt(2)=a/b$ in lowest terms, then $a^2=2b^2$ forces $a$ even. Writing $a=2k$ gives $b^2=2k^2$, forcing $b$ even too. Thus the traveler never returns exactly.

Start at $(0,0)$. Can we come as close as we want to *any* chosen target? Watch the heights at integer times, retaining only the fractional part. We can force a very small step among those heights.

#worked[Find a tiny step][
  Choose a positive integer $N$ and mark the heights at times $0,1,...,N$. Split the height range $[0,1)$ into $N$ equal bins. Two of the $N+1$ marks must occupy one bin.

  Let $q$ be the positive difference of their times. Their heights cannot agree exactly. It follows that $q sqrt(2)$ differs from an integer by a nonzero amount of magnitude $h<1/N$. Advancing $q$ hours at a time moves the traveler up by $h$ or down by $h$, with wraparound, while restoring the same horizontal coordinate.
]

For a target $(x,y)$ with $0<=x<1$, first travel $x$ hours. Take $q$-hour steps, stopping just before the next step would complete or exceed a full turn. The sampled heights are $h$ apart along the circle and the last gap back to the start is at most $h$. Some sample lies within $1/N$ of $y$. We can make $N$ as large as we like. The route is *dense*, meaning every open patch contains a visited point.

Even so, the trip misses $(0,1/2)$ forever.

#practice[
+ A traveler starts at $(0.3,0.8)$ and moves at velocity $(2,-3)$. Find the position after $0.6$ hours and the first return time.
+ Find the first return time, displacement in the tiled plane and length of one circuit at velocity $(12,8)$.
+ Starting at $(0,0)$, travel to $(1/2,1/2)$ by a shortest route. How many different nearest copies of the destination are there?
+ The route from $(0,0)$ at velocity $(1,sqrt(2))$ is dense. Prove it never visits $(0,1/2)$.
+ A light travels with velocity $(1,3/5)$. Find the first return. Give a general rule for a velocity $(1,a/b)$ with positive integers $a,b$ sharing no factor greater than one.
][
+ The plane position is $(1.5,-1)$, so the torus position is $(0.5,0)$. If $2t$ and $-3t$ are integers, so is their sum $-t$. The first positive return is therefore at one hour.
+ The greatest common divisor is $4$, so the first return takes $1/4$ hour. The displacement is $(3,2)$ and the distance is $sqrt(13)$.
+ Each coordinate can be either $1/2$ or $-1/2$. The four choices give four nearest copies, each at distance $sqrt(1/2)$. Follow a straight segment to any of them.
+ A visit would require a positive integer time $n$ with $n sqrt(2)=k+1/2$ for an integer $k$. This gives the impossible rational expression $sqrt(2)=(2k+1)/(2n)$.
+ The time must be an integer to restore the first coordinate. For the second, $(3t)/5$ must be an integer, so the first time is $5$. In general $b$ must divide $a t$. Since it shares no factor with $a$, it must divide $t$. Time $b$ works and is the earliest.
]

= How many colors does a world need?

Seven stations share a network. Every pair needs a direct track and tracks may meet only at the stations. Could you draw this on a sphere? Would a torus give enough routes? We will find a drawing on one world and prove an obstruction on the other.

A *simple graph* has vertices and edges. It allows no edge from a vertex to itself and at most one edge per pair. A drawing on a surface puts vertices at distinct points and lets edges meet only at common endpoints. Use simple paths made of finitely many straight pieces in our tile maps. The *degree* of a vertex is the number of its incident edges. Adding all degrees gives twice the number of edges.

== Turn a drawing into a narrow surface

It is tempting to use $V-E+F$ immediately. A leftover region might wrap around a handle, so counting it as one disk would be a mistake. Instead, thicken the graph. Replace each vertex by a tiny disk and each edge by a narrow rectangular band between its endpoint disks. Make the bands disjoint and narrow enough to meet just their endpoint disks.

#plate[
  #image("../art/surfaces-bands-graph.svg", width: 99%, alt: "A triangle with a short extra edge becomes a thick ring with one projection. A small inner boundary follows the triangle, and a longer outer boundary travels out and back along the projection.")
][The narrow surface follows the graph. Its outer boundary passes along both sides of the short edge on the right.]

Start with $V$ disks. Adding one band contributes its own $1$ to $chi$ but attaches along two disjoint intervals. Each interval subtracts $1$. The net change is $-1$, giving
$ chi("narrow surface")=V-E. $

#pagebreak(weak: true)
Suppose every vertex of a nonempty graph has degree at least two. A boundary walk needs at least three band sides. One side cannot close because there are no loops. Another edge at the endpoint disk prevents an immediate turn back on the same band. Two bands joining the same pair are forbidden.

#worked[Bound the number of circuits][
  There are $2E$ long sides available, one on each side of each band. If there are $b$ boundary circuits, then $3b<=2E$. The picture has a degree-one vertex. It allows an immediate return on the other side of the same band.
]

== Recover the rest of the surface

Work on a sphere or a torus, denoted by $S$. Each leftover region with its rim has at least one boundary circle since $S$ is connected and the drawing nonempty. By the classification formulas it contributes at most $1$ to $chi$. There are at most $b$ such pieces. Reattaching them along circles costs zero. Therefore
$ chi(S) <= V-E+b <= V-E/3. $

On the sphere $chi=2$, so $E<=3V-6$. On the torus $chi=0$, so $E<=3V$. These inequalities were proved for simple drawings with minimum degree at least two. That is enough for our purposes.

#worked[Color by taking vertices out][
  Give neighboring vertices different colors. On the sphere some vertex always has degree at most five. If every degree were at least six, then $2E>=6V$, contradicting $E<=3V-6$.

  Remove a vertex of degree at most five and its incident edges. Repeat on what remains. A vertex of degree zero or one is already easy to remove. Otherwise the bound applies again. Now restore the vertices in reverse order. Each faces at most five already colored neighbors, so a sixth color always suffices.
]

The sphere bound here is six colors. On the torus the same proof finds a vertex of degree at most six at each stage, so *seven* colors suffice.

== A network that needs all seven

Joining all pairs of seven stations needs $7 dot 6/2=21$ edges. The sphere allows at most $15$. The torus bound permits $21$. Can we attain it?

Split every unit grid square along the diagonal from lower left to upper right. Label $(i,j)$ by the remainder of $i+2j$ on division by seven.

Moving right increases the label by one, with $6$ followed by $0$. Moving up increases it by two.

#plate[
  #image("../art/surfaces-seven.svg", width: 100%, alt: "The highlighted parallelogram has sides two right and one down, then one right and three up. The six neighbors about 0 run counterclockwise from the right in order 1, 3, 2, 6, 4, 5.")
][The teal parallelogram has four corners labeled zero. Opposite edges match by translation. The right drawing shows the cyclic order of the six neighbors.]

The parallelogram has side vectors $(2,-1)$ and $(1,3)$. Joining opposite sides by translation gives a torus, just as for a square. Both translations preserve labels. The grid edges cross the outline freely and continue at matching positions. The outline itself is a seam in the map, separate from the network of tracks.

#worked[Why exactly seven stations remain][
  Suppose two grid points with the same label differ by $(x,y)$. Then $x+2y$ is a multiple of seven. Put $c=(x+2y)/7$ and $d=3c-y$. Both are integers, and
  $ d(2,-1)+c(1,3)=(7c-2y,y)=(x,y). $
  Thus whole steps along the two side vectors take one point to the other. Every copy of a given label becomes the same station and distinct labels remain distinct.
]

At any station the two horizontal neighbors change the label by $plus.minus 1$, the vertical neighbors by $plus.minus 2$ and the diagonal neighbors by $plus.minus 3$. Those are all six other labels. The grid has no crossing inside any triangle and the translations exactly preserve it. We have drawn the entire network. Every pair of vertices is adjacent, so seven different colors are necessary.

== Turn stations into countries

Mark each triangle’s center and join it to the three edge midpoints. Give each corner region to its station.

#plate[
  #image("../art/surfaces-dual.svg", width: 96%, alt: "Joining the center of triangle 013 to the side midpoints cuts out three quadrilaterals. Six such pieces around station 0 make a hexagon with neighbors 1, 3, 2, 6, 4 and 5.")
][The six pieces around zero make one country. Only the outer hexagon is its border.]

Each old edge runs between two stations. The line from one triangle center through the edge midpoint to the next triangle center becomes a shared border between their countries. Thus every two of our seven countries share a whole border, even if touching at one point would not count as being neighbors. The station puzzle has produced a map on the torus that needs seven colors.

#practice[
+ A simple graph on five stations joins every pair. Use the sphere inequality to decide whether it can be drawn on a sphere.
+ A simple torus drawing has $12$ vertices, all of degree at least two. Find the largest edge count the inequality permits. What is the average degree at equality?
+ Describe the removal and restoration method on a six-vertex cycle. Can you use fewer colors than the general sphere bound?
+ In the seven-station drawing, find the labels of the neighbors of station $4$ in the directions right, up-right, up, left, down-left, down. How many triangular faces are on the torus?
+ A closed orientable surface has two handles. Adapt the thickening bound to show that a drawing joining every pair of nine vertices is impossible. Does the same computation settle the case of eight vertices?
][
+ Five stations would require $(5 dot 4)/2=10$ edges. The minimum degree is four, so the inequality applies and permits only $3 dot 5-6=9$. The drawing is impossible.
+ The bound is $3 dot 12=36$ edges. Counting two endpoints per edge gives average degree $72/12=6$ at equality.
+ Remove one vertex. What remains is a path. Repeatedly remove an endpoint. Restore that path in reverse order, alternating two colors. Its five vertices start and finish with the same color, so the last vertex of the cycle can take the other color. Two suffice.
+ Add $1,3,2,-1,-3,-2$ to $4$, reducing to get $5,0,6,3,1,2$. There are $21$ edges and each is incident to two triangles. Thus $3F=42$ and $F=14$, also giving $7-21+14=0$.
+ For two handles $chi=-2$, so $-2<=V-E/3$ gives $E<=3V+6$. Nine vertices would require $36$ edges and allow only $33$. Eight vertices require $28$ and allow $30$. The bound leaves the eight-vertex drawing question open.
]

= The space of two identical beads

Two beads move on a circular track. They are allowed to occupy the same position. A setting consists of the two positions, with no record of how the beads got there. What kind of map shows *every possible setting* exactly once, allowing the usual seam identifications?

If one bead is red and one is blue, each has its own position measured in turns. A pair of numbers from $0$ to $1$ gives a square, and each coordinate wraps at $1$. The setting space is a torus.

Now make the beads identical. The setting with positions $0.1$ and $0.4$ is the same as the setting with positions $0.4$ and $0.1$. Marking these two points on the old square would count the same setting twice. We need new coordinates.

== An arc with two ends

Choose one of the two arcs between the beads. Use its *midpoint* $m$ in turns and half its length $r$ in turns. The bead positions are $m-r$ and $m+r$. We may add or subtract whole turns to bring them into $[0,1)$.

#plate[
  #image("../art/surfaces-midpoint.svg", width: 97%, alt: "Beads at 0.10 and 0.40 have a short arc with midpoint 0.25 and half-length 0.15. The long arc has midpoint 0.75 and half-length 0.35.")
][The same two positions have two arc descriptions. The midpoint moves half a turn and the two half-lengths add to $0.5$.]

The complementary arc has length $1-2r$ and midpoint half a turn away. Wrap midpoints by whole turns. The two descriptions are
$ (m,r) quad "and" quad (m+1/2,1/2-r). $

The second pair gives endpoints $m+r$ and $m+1-r$, the same as $m+r$ and $m-r$ on the circle.

When the two beads coincide we count a zero-length arc and a full-circle arc. Their midpoints are the bead position and its opposite. Even here the same rule works. When the two beads are opposite, both arcs have length $1/2$. The two midpoints are still distinct.

== Half a range of midpoints

The two midpoints are always half a turn apart, so keep only the range $0<=m<=1/2$. Keep all heights $0<=r<=1/2$. An interior midpoint has no other representative in this range. At the left and right ends the two descriptions meet by the rule
$ (0,r) quad "matches" quad (1/2,1/2-r). $

#plate[
  #image("../art/surfaces-beadmap.svg", width: 100%, alt: "In the rectangle of midpoints m and half-lengths r, both ranging from 0 to 0.5, opposite vertical arrows match (0, 0.1) with (0.5, 0.4). The dashed middle line marks opposite beads.")
][The left and right edges are matched with a reversal. The two blue marks describe the same setting.]

There it is again, the rule for a Möbius band. Both horizontal edges describe coincident beads. On the bottom they meet at $m$. On the top they meet half a turn away from $m$. Together those edges form one boundary, a copy of the original circular track. On the center line $r=1/4$ the beads are opposite.

#worked[Cross a seam without moving a bead far][
  Place the beads at $0.9$ and $0.1$. The short arc through zero has midpoint $0$ and half-length $0.1$. The long arc has midpoint $0.5$ and half-length $0.4$. The seam rule matches these descriptions.

  Rotate the pair backward by $0.01$ turn. The new short midpoint would be $0.99$, outside the chosen rectangle. Use the long midpoint $0.49$ instead. The height is now $0.4$. The seam lets this small physical motion stay small on the map.
]

== Why the map fits continuously

Two settings are close when we can match their beads so that both matched pairs are close along the circle. We may choose either matching. Small changes of $(m,r)$ give small changes of $m-r$ and $m+r$, including across the track's zero mark. The formulas agree at the glued seam.

For the reverse check, choose addresses for the beads on an unrolled track. For distinct beads, sufficiently small motions let us keep following the same arc between them. Its midpoint and half-length change continuously. If the midpoint crosses an end of the chosen range, the alternate arc gives exactly the seam match.

At a collision, use a short unrolled interval around the collision site, allowing negative addresses near zero. For nearby bead addresses $a,b$ take
$ m=(a+b)/2, quad r=abs(a-b)/2. $
These are continuous even when the beads exchange order. Use the alternate description if needed. Thus the map and its inverse preserve small changes, proving that the setting space is homeomorphic to the band.

#practice[
+ Recover the two bead positions from $(m,r)=(0.2,0.35)$. Find the midpoint and half-length of the other arc.
+ A pair occupies $0.2$ and $0.8$. Give both addresses in the chosen rectangle. Why does this setting have two?
+ Locate the setting with both beads at $0.7$. Which edge of the rectangle contains its representative?
+ Starting with opposite beads, rotate them together by half a turn. What happens to the unordered setting and to the individual beads? Relate the result to the center line of the band.
+ Suppose beads may never coincide. Which part of the setting surface is removed? Does the remaining surface become orientable? Explain by tracing a route.
][
+ The endpoints are $-0.15$ and $0.55$, equivalent to $0.85$ and $0.55$. The alternate midpoint is $0.7$ and the alternate half-length is $0.15$. Those give $0.55$ and $0.85$ in reverse order.
+ The short arc through zero gives $(0,0.2)$. Its complement gives $(0.5,0.3)$. Both are present because the two midpoints lie exactly at the ends of the selected range. They are one point after gluing.
+ The zero-length arc has midpoint $0.7$ outside our range. The other description gives midpoint $0.2$ and height $0.5$, on the top edge. Indeed the two endpoints are $-0.3$ and $0.7$, the same point.
+ Each bead moves to the other's starting point. The unordered setting returns to itself. In the rectangle $m$ has advanced by $1/2$ at height $1/4$, precisely one trip around the center line.
+ Remove the boundary circle, represented by the top and bottom edges. A thin strip around the center line remains. The opposite-bead journey still reverses a short sideways arrow, so the remaining surface is nonorientable.
]

= Rebuild a missing tile

A box contains triangles with numbers on their corners. A record such as $135$ means a triangle with vertices $1,3,5$. Join edges carrying the same two numbers, with identical endpoint numbers matched. The order in a record tells us which vertices occur, with no prescribed orientation. Every edge in these puzzles has distinct endpoints.

Can we recognize a surface from a list alone? Begin with a practice collection of five triangles.
$ 123 quad 234 quad 345 quad 145 quad 125 $

#plate[
  #image("../art/surfaces-mesh.svg", width: 100%, alt: "Five triangular tiles form a strip with top labels 1, 3, 5, 2 and bottom labels 2, 4, 1. The end arrows run from top to bottom on the left and bottom to top on the right.")
][Place the triangles in a row by matching consecutive edges. Only one more pair of edges, marked with arrows, needs joining.]

== Read the mesh without folding it

The five edges $12,23,34,45,15$ occur twice. The others occur once each. For instance $13$ occurs only in $123$, so it is on the boundary. Follow all five single edges to get
$ 1 arrow.r 3 arrow.r 5 arrow.r 2 arrow.r 4 arrow.r 1. $
That is one boundary circuit. Now check the corners. At vertex $1$ take every triangle containing $1$ and erase that digit. The remaining pairs give $23,45,25$. As a link these form the chain $3,2,5,4$.

If we increase all vertex numbers by one, with $5$ followed by $1$, the collection stays the same. So every vertex has the same kind of link. The five triangles form a connected surface. Counting vertices, edges and faces gives $chi=5-10+5=0$.

#worked[Identify the strip from the counts][
  An orientable surface with one boundary circle would have $chi=2-2g-1=1-2g$. That number is odd, while our result is zero. So the surface must be nonorientable.

  The equation $0=2-k-1$ gives $k=1$. This is a Möbius band, as the reversed end arrows in the drawing also show. The arrow test agrees.
]

For an orientation check, walk around the first face in order $123$. The next triangle must walk from $3$ to $2$, so use $324$. Continue with $345$, then $154$, then $512$. Now both the last and first triangles take edge $12$ from $1$ to $2$. The contradiction occurs exactly where the two ends join.

== A damaged record

The next collection was supposed to describe a connected closed surface. One triangular record was lost. The other nine were copied accurately. No pair of vertex numbers labels more than one edge in the finished mesh, and the missing triangle uses three of the six existing vertices.

#plate[
  #table(columns: (23%,23%,23%,23%),
    [*Row*], [*First*], [*Second*], [*Third*],
    [A], [$123$], [$124$], [$135$],
    [B], [$146$], [$156$], [$236$],
    [C], [$245$], [$256$], [$345$],
  )
][Copy each triangle's three unordered pairs onto a tally sheet. A closed surface needs two incident faces per edge.]

We can perform one useful check before finding the lost record. The five known faces containing $1$ give the pairs $23,24,35,46,56$ when that digit is removed. Arrange them into a cycle.

Even with two faces per edge, two separate fans might meet at one vertex. The link check is how we catch such a pinch. For each vertex, every pair left by erasing its number must appear exactly once in your chain or cycle.

#plate[
  #image("../art/surfaces-link.svg", width: 94%, alt: "The five triangles around vertex 1 form a fan. Joining the other two labels from each triangle gives a pentagon in order 2, 3, 5, 6, 4 and back to 2.")
][The neighbors of vertex $1$ run in order $2,3,5,6,4,2$. The link is a single closed walk.]

== A second way to audit the record

Since all triangles are abstract tiles, we can choose each to be an equilateral triangle of side one before joining. Every matched edge then has equal length. A vertex with $m$ triangular corners has total angle $60 degree dot m$. A finished closed surface should give the same total defect by the angle method and the count $360 degree dot chi$.

The following investigation uses all three kinds of evidence. Keep the edge tally, the link walks and the angular calculation separate so that a disagreement points to the step worth rechecking.

#practice[
+ Restore the missing record. Explain why the three pairs force the answer, even without a drawing.
+ List one link walk at each of vertices $2,3,4,5,6$ in the restored collection. Explain why these walks and the edge tally verify that it is a connected closed surface.
+ Compute $V,E,F$ and $chi$. Determine orientability and give the surface's name. Then classify the nine-triangle surface before repair, explaining why it still has valid local patches.
+ Make every triangle equilateral. Find the defect at each vertex of the restored surface. Check the total against $chi$. Repeat for the nine-triangle surface, accounting for boundary vertices.
+ Suppose the repair shop had inserted a second copy of $345$ instead. Which edges would have too many triangles and which would still have too few? Why could a count using only $V,E,F$ miss the error?
][
+ The single occurrences are $34$ from $345$, $36$ from $236$, and $46$ from $146$. The other twelve pairs each occur twice. A new triangle must supply precisely those three missing incidences. They are the sides of $346$, so that is the unique repair.
+ At $2$ use $1,3,6,5,4,1$. At $3$ use $1,2,6,4,5,1$. At $4$ use $1,2,5,3,6,1$. At $5$ use $1,3,4,2,6,1$. At $6$ use $1,4,3,2,5,1$. Together with the supplied link at $1$, these are single cycles. All edges have two incident triangles and all pairs of vertices are joined by edges, giving a connected closed surface.
+ With $V=6$, $E=15$ and $F=10$ we get $chi=1$. Its odd value excludes orientability. The genus is $k=2-1=1$, giving the projective plane. Removing just the interior of face $346$ leaves all edges and vertices. Its three vertices now have links obtained by deleting one edge from a cycle, leaving chains. The new boundary is one triangular circuit, and $chi=0$. The surface is a Möbius band.
+ Each restored vertex has five triangular corners, so each defect is $360 degree-300 degree=60 degree$. The total $360 degree$ agrees with $chi=1$. Without the face, vertices $3,4,6$ have four corners each and lie on the boundary. Each gives $180 degree-240 degree=-60 degree$. Vertices $1,2,5$ still give $60 degree$ each. The sum is zero, as required.
+ Before the attempted repair, edge $34$ needs one incidence, but $35$ and $45$ already have two. A repeated $345$ overfills $35$ and $45$, while $36$ and $46$ still have just one face each. There would still be six vertices, fifteen labeled pairs and ten triangle records. The local incidence test fails even though their alternating count is unchanged.
]
