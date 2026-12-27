#import "../press.typ": *
#show: course.with("fractals", 14, 17, [How can a shape fit on a postcard and still have an edge of infinite length?])
#start[You can work with fractions and powers, read coordinates, use the Pythagorean theorem and find areas of squares and triangles.][You will draw patterns at many scales, calculate what survives repeated cutting, measure dimension and design a screen from a repeating rule.]

#let panel(h, body, w: 124, alt: none) = figure(kind: image, numbering: none, alt: alt,
  box(width: w*1mm, height: h*1mm, body))
#let seg(a, b, c: ink, w: 0.65pt, dash: "solid") = place(top+left,
  line(start: (a.at(0)*1mm, a.at(1)*1mm), end: (b.at(0)*1mm, b.at(1)*1mm),
    stroke: (paint: c, thickness: w, dash: dash)))
#let trace(ps, c: accent, w: 1.5pt, dash: "solid") = {
  let pts = ps.map(p => (p.at(0)*1mm, p.at(1)*1mm))
  place(top+left, curve(stroke: (paint: c, thickness: w, dash: dash, join: "round"),
    curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
}
#let mark(x, y, s, c: ink) = place(top+left, dx: x*1mm, dy: y*1mm, text(size: 9.5pt, fill: c, s))
#let point(x, y, c: rust, r: 0.88) = place(top+left, dx: (x - r)*1mm, dy: (y - r)*1mm, circle(radius: r*1mm, fill: c))
#let solid(ps, c: accent, outline: none) = {
  let pts=ps.map(p=>(p.at(0)*1mm,p.at(1)*1mm))
  place(top+left,curve(fill:c,stroke:outline,
    curve.move(pts.first()),..pts.slice(1).map(p=>curve.line(p)),curve.close()))
}
#let tile(x,y,s,c:accent,outline:none) = place(top+left,dx:x*1mm,dy:y*1mm,rect(width:s*1mm,height:s*1mm,fill:c,stroke:outline))
#let gridlines(x,y,w,h,d,c:rulecolor) = {
  for i in range(w+1) {seg((x+i*d,y),(x+i*d,y+h*d),c:c,w:.44pt)}
  for j in range(h+1) {seg((x,y+j*d),(x+w*d,y+j*d),c:c,w:.44pt)}
}
#let corners(a,b) = {
  let (x,y)=a
  let u=b.at(0) - x
  let v=b.at(1) - y
  let k=calc.sqrt(3)/6
  (a,(x+u/3,y+v/3),(x+u/2+v*k,y+v/2 - u*k),(x+2*u/3,y+2*v/3),b)
}
#let koch(points,n) = {
  if n==0 {return points}
  let more=()
  for i in range(points.len() - 1) {
    more+=corners(points.at(i),points.at(i+1)).slice(0,4)
  }
  more.push(points.last())
  koch(more,n - 1)
}
#let triangle(x,y,s,c:accent) = solid(((x,y),(x+s,y),(x+s/2,y - s*calc.sqrt(3)/2)),c:c)
#let gasket(x,y,s,n,c:accent) = {
  if n==0 {triangle(x,y,s,c:c)}
  else {
    gasket(x,y,s/2,n - 1,c:c)
    gasket(x+s/2,y,s/2,n - 1,c:c)
    gasket(x+s/4,y - s*calc.sqrt(3)/4,s/2,n - 1,c:c)
  }
}
#let digit-tiles(x,y,s,n,keep,c:accent) = {
  if n==0 {tile(x,y,s,c:c)}
  else {
    for (i,j) in keep {digit-tiles(x+s*i/3,y+s*j/3,s/3,n - 1,keep,c:c)}
  }
}

= Two measurements of the same trail

Take a sheet of squared paper. Mark $A=(0,0)$ and $B=(8,0)$. Step along a square’s diagonal up and right. On the next diagonal, step down and right. Keep alternating until you reach $B$. Predict the answer to two questions before measuring. How far apart are the endpoints? How far would a beetle travel along the path?

#plate[
  #panel(46, alt: "Four peaks rise one square above the line from A to B. The path climbs one diagonal then descends another between each pair of survey marks.", {
    gridlines(10,4,8,2,13)
    trace(range(9).map(i=>(10+i*13,30 - calc.rem(i,2)*13)),w:1.6pt)
    seg((10,30),(114,30),c:rust,w:1.15pt,dash:"dashed")
    for j in range(5) {point(10+26*j,30,r:1.04)}
    mark(7,34,[$A$])
    mark(113,34,[$B$])
    mark(32,37,[distance in grid units])
    mark(21,7,[1])
    mark(34,7,[2])
    mark(47,7,[3])
    mark(60,7,[4])
    mark(73,7,[5])
    mark(86,7,[6])
    mark(99,7,[7])
  })
][The red survey marks lie two squares apart. Between any two successive marks, the beetle must climb and descend.]

The straight distance is 8 units. Each sloping piece is the diagonal of a unit square, with length $sqrt(1^2+1^2)=sqrt(2)$. The beetle travels $8sqrt(2) approx 11.31$ units.

A surveyor given just the red marks would join them by straight lines and report 8. Another surveyor who sees all nine corners reports the longer distance. Both used a sensible procedure. Their measurements depend on the spacing of the observations.

== Keep the old marks

Take three consecutive survey points $P,Q,R$. The triangle inequality says
$ abs(P Q)+abs(Q R)>=abs(P R), $
where the bars denote lengths. Inserting an extra mark between two old marks cannot reduce the total. The total increases if the new mark lies off their straight segment. This is a way to compare measurements without walking the entire route.

#worked[When more measurements stop helping][
  Mark the midpoint of every sloping piece. We now have 16 pieces of length $sqrt(2)/2$, totaling $8sqrt(2)$ again. We have found all the bends of this particular path. More points on those same straight pieces leave the length unchanged.
]

== A different sort of edge

Now draw one straight segment of length 9. Divide it into three equal parts. Replace the middle part by the other two sides of an equilateral triangle. Do this to every new segment, with each triangle pointing to the left as you travel along its segment.

#plate[
  #panel(75, alt: "Stage zero is a straight line. Stage one replaces its middle third with two sides of a triangle. Stages two and three repeat that change on each short line.", {
    for (j,n) in ((0,0),(1,1),(2,2),(3,3)) {
      let x=5+61*calc.rem(j,2)
      let y=24+36*calc.floor(j/2)
      trace(koch(((x,y),(x+51,y)),n),w:1.1pt)
      mark(x+18,y+4,[stage #n])
    }
  })
][The same starting segment grows more bends at every stage. Compare the large bump in stage 1 with the four smaller versions introduced in stage 2.]

Now no fixed spacing will catch every bend we plan to add. *Fractal* is an informal name for a shape that reveals new detail across scales. Many of our examples repeat a precise construction at every smaller scale. The mathematical object comes from continuing a rule forever. A printed picture always stops at a finite amount of detail.

== Read a scale factor

A reduced copy with scale factor $r$ multiplies every length by $r$. To make a triangle half as wide and half as high, use $r=1/2$. Its area becomes $1/4$ of the original because both base and height change. More generally, areas scale by $r^2$.

#worked[Which copy saves more ink?][
  A solid square stamp has side 6 centimeters. A smaller version has side 2 centimeters. Its outline needs one third as much line, since $8/24=1/3$. Its solid face covers only $4/36=1/9$ as much paper. Nine such small faces tile the original square.
]

#plate[
  #panel(43, alt: "Three square grids have four, two and one cells per side. Their total cell counts are 16, 4 and 1.", {
    for (j,n) in ((0,4),(1,2),(2,1)) {
      let x=10+42*j
      let h=6*n
      tile(x,29 - h,h,c:wash)
      gridlines(x,29 - h,n,n,6,c:accent)
      mark(x,34,if n==1 {[1 cell]} else {[#(n*n) cells]})
    }
  })
][Halving the side of a square twice gives 16 cells, 4 cells, then just 1 cell. The unit cell has the same size in each drawing.]

This difference between scaling a length and scaling an area will let us investigate an edge that grows without bound while the area it surrounds remains finite.

#practice[
+ Draw the beetle’s path from $(0,0)$ to $(6,0)$ with the same alternating rule. Compare the length using marks at every second corner with the full length.
+ Replace a horizontal segment of length 12 by two straight segments through its midpoint raised 8 units. Find the new length and its ratio to the old one.
+ A route has length 20 through its marked corners. One new survey point splits a segment of length 5 into two lengths 3 and 4. What is the revised length?
+ Make the first triangular bump on a segment of length 9. How many straight pieces are there and what is the new length? Repeat once.
+ A small copy of a poster has three fifths of the original width and the same proportions. Its area is 54 square centimeters. Find the original area.
][
+ The coarser survey joins four marked points along the horizontal axis and gives 6 units. The full path has six unit-square diagonals and length $6sqrt(2) approx 8.49$.
+ Each half has horizontal extent 6 and rise or fall 8. Its length is $sqrt(36+64)=10$. The total 20 is $20/12=5/3$ times the original.
+ Replace 5 by $3+4=7$. The total becomes $20-5+7=22$. The added bend increases the measurement.
+ Four pieces of length 3 give 12. Each then produces four pieces of length 1. There are 16 pieces totaling 16.
+ The area factor is $(3/5)^2=9/25$. Thus the original area was $54 dot 25/9=150$ square centimeters.
]

= One bend, four copies

Take a strip of paper 27 centimeters long. Imagine a line along its bottom edge from left to right. Build the first stage of the triangular bump pattern. Each of the four strokes is 9 centimeters long. At stage two each stroke has length 3. At stage three you can still draw the new strokes with a ruler marked in centimeters.

== Keep three counts separate

Let stage zero be the line of length 27. The number of segments multiplies by four at each step. The length of each segment divides by three. Multiplying these two quantities gives the length of the entire path.

#plate[
  #table(columns: 4, align: center,
    table.header([Stage],[Segments],[One length],[Total length]),
    [0],[1],[27],[27],
    [1],[4],[9],[36],
    [2],[16],[3],[48],
    [3],[64],[1],[64],
    [4],[256],[$1/3$],[$256/3$],
  )
][Both length columns use centimeters. Check the last row by multiplying the number of strokes by the length per stroke.]

For a starting length $s$ and stage $n$, the same pattern gives
$ N_n=4^n, quad l_n=s/3^n, quad L_n=s(4/3)^n. $
Consecutive total lengths have the ratio $4/3$. This is *geometric growth*. The number of short strokes grows fast enough to more than compensate for their shrinking size.

#worked[Set a target without drawing every stroke][
  When does the path first exceed twice the starting length? Divide by $s$. The factor at stage two is $16/9<2$, and at stage three it is $64/27>2$. Every three further stages more than double the current length. We can beat any proposed bound by repeating enough groups of three stages.
]

#pagebreak(weak: true)
== Why the edge stays on the page

The limit is called the *Koch curve*. Join the two endpoints to the peak of the first bump. The resulting wide, low triangle has height $sqrt(3)s/6$, the altitude of an equilateral triangle of side $s/3$.

#plate[
  #panel(61, alt: "Four small triangles rest on the four strokes. The two outside triangles have horizontal bases. The inner two have bases that slope up to the peak and back down.", {
    let a=(7,41)
    let b=(117,41)
    let ps=corners(a,b)
    let P=ps.at(2)
    solid((a,P,b),c:wash)
    for j in range(4) {
      let sub=corners(ps.at(j),ps.at(j+1))
      solid((sub.first(),sub.at(2),sub.last()),c:if calc.rem(j,2)==0 {rgb("9BD0C6")} else {rgb("EBBAA2")})
      let x=(ps.at(j).at(0)+ps.at(j+1).at(0))/2
      mark(x - 1,45,str(j+1))
    }
    trace((a,P,b,a),c:muted,dash:"dashed",w:.7pt)
    trace(ps,w:1.2pt)
    mark(53,1,[peak])
    mark(35,52,[four smaller triangles])
  })
][Each new stroke is the base of a smaller enclosing triangle. The shaded triangles fit inside the large one. Adjacent ones share just their joining point.]

Here is a way to check the drawing. Choose the starting length to be 6. The large peak is at $(3,sqrt(3))$. The left sloping side of its enclosure has height $x/sqrt(3)$ above horizontal coordinate $x$.

The smaller peak on the first stroke is at $(1,1/sqrt(3))$. The smaller peak on the second stroke is at $(2,2/sqrt(3))$. To check that second position, start at the midpoint $(5/2,sqrt(3)/2)$ of the stroke. Move left by $1/2$ and up by $sqrt(3)/6$. This move is perpendicular to the stroke and has length $1/sqrt(3)$. Both peaks lie on the large enclosing side. Reflection checks the other two.

The four triangles span horizontal ranges $[0,2]$, $[2,3]$, $[3,4]$, $[4,6]$. At each join they share just one point. Repeat inside each scaled, rotated enclosure. All later bends stay inside, with no crossings.

== What it means to continue forever

Choose stroke 2, then stroke 4 inside it, then another, and keep going. Such a string of choices is an *address*. After $n$ choices your enclosing triangle has longest span $s/3^n$, which tends to zero. The nested closed triangles pin down exactly one point.

#plate[
  #panel(49, alt: "In a winding path, the second large piece climbs to the top. Its last quarter of the strokes is highlighted as a smaller copy of the whole path.", {
    let base=((5,38),(115,38))
    let first=koch(base,1)
    let second=koch(first,1)
    trace(koch(base,4),c:muted,w:.77pt)
    trace(koch((first.at(1),first.at(2)),3),c:accent,w:1.55pt)
    trace(koch((second.at(7),second.at(8)),2),c:rust,w:2.2pt)
    mark(62,2,[2 then 4],c:rust)
    mark(27,7,[stroke 2],c:accent)
    mark(35,43,[the whole path])
  })
][The teal and red portion is a one-third copy. The red portion is a one-third copy inside it, so its endpoints are one ninth of the original span apart.]

Track horizontal and vertical ranges separately. In each sequence of nested intervals the left ends approach a limit no greater than any right end. The widths shrink to zero. The resulting pair is arbitrarily close to points of every triangle, so lies in each, edges included.

Each main portion is a reduced copy of the whole. This property is *self-similarity*. To put the points in order, allot each stroke a quarter of its parent’s travel time. At a join, both addresses lead to the same corner. All old corners stay in place.

#idea[Why the limiting length is infinite][
  The length of a curve must be at least the distance obtained by joining any finite selection of its points in travel order. Choose every corner of stage $n$. This gives a lower bound of $s(4/3)^n$. We can make this lower bound as large as we like while the whole curve stays inside one triangle.
]

#practice[
+ Starting from 81 millimeters, find the number of strokes, the length of one stroke and the total length at stage four.
+ A computer drawing shows 4096 equal segments of a Koch construction. Which stage is it? If each is 1 millimeter long, what was the starting span?
+ The length is 120 centimeters. Find it two stages later.
+ Replace each segment by five, each one quarter as long. From length 16, find the length after three steps. Does it grow without bound?
+ In a Koch curve of span 9, how many initial address choices must two points share to guarantee a distance below 0.01?
][
+ There are $4^4=256$ strokes. Each has length $81/3^4=1$ millimeter and the total is 256 millimeters.
+ Since $4^6=4096$ it is stage six. Reversing six divisions by three gives the original span $3^6=729$ millimeters.
+ Two steps multiply by $(4/3)^2=16/9$, giving $120 dot 16/9=213 1/3$ centimeters.
+ Each stage multiplies total path length by $5/4$. After three steps the result is $16(5/4)^3=125/4=31.25$. Repeated powers of $5/4>1$ grow without bound.
+ We need $9/3^n<0.01$, or $3^n>900$. Six choices allow a span $9/729>0.01$, while seven give $9/2187<0.01$. Seven choices suffice.
]

= A snowflake with a finite area

Start with an equilateral triangle. Travel around its sides clockwise. On each side make a Koch bump pointing outward. Then make smaller bumps on every new side. The closed shape that grows from this rule is the *Koch snowflake*.

#plate[
  #panel(100, alt: "An upside-down triangle grows three outward points to become a six-pointed star. Each new stage adds smaller points to every straight part of the outline.", {
    for n in range(4) {
      let x=12+60*calc.rem(n,2)
      let y=12+50*calc.floor(n/2)
      let base=((x,y),(x+39,y),(x+19.5,y+19.5*calc.sqrt(3)),(x,y))
      solid(koch(base,n),c:wash,outline:.8pt+accent)
      if n>0 {trace(koch(base,n - 1),c:rust,w:.47pt,dash:"dashed")}
      mark(x - 6,y+28,str(n))
    }
  })
][Stages zero through three. In each new stage the dashed outline shows the previous boundary. The new triangles fit between the old boundary and the new one.]

If the initial side length is $s$, the perimeter starts at $3s$. Each of the three sides becomes a Koch curve. After $n$ stages the perimeter is $3s(4/3)^n$, growing beyond every fixed number.

For area, the key is to count only the new triangles. Each outward bump fills a region previously outside the shape. The three enclosing triangles from the first sides meet only at the original corners. Inside each one, the smaller enclosures from the last lesson sit outside the new bump. This keeps the interiors of all added triangles disjoint.

== What is added at each stage?

Let $A$ be the starting area. Stage one adds three triangles of side $s/3$ and area $A/9$ each, a total of $A/3$.

Each stage produces four times as many additions as the last. The sides are one third as long, so each new triangle has one ninth the area of an earlier one. The *total* addition scales by $4/9$.

#plate[
  #table(columns: 4, align: center,
    table.header([Stage],[New triangles],[Area of each],[Total added]),
    [1],[3],[$A/9$],[$A/3$],
    [2],[12],[$A/81$],[$(4A)/27$],
    [3],[48],[$A/729$],[$(16A)/243$],
  )
][More triangles are added each time. Their combined area shrinks.]

#worked[Find the area after two stages][
  Use a starting triangle of side 6. Dropping an altitude splits it into right triangles with base 3 and hypotenuse 6, so its height is $sqrt(6^2-3^2)=3sqrt(3)$. Its area is $A=9sqrt(3)$.

  Add the first two batches. The area becomes
  $ A+A/3+(4A)/27=(40A)/27=(40sqrt(3))/3. $
  With the same starting side, the perimeter at stage two is $18(4/3)^2=32$.
]

== Add an endless sequence by canceling

Suppose we add $n$ terms starting with 1 and multiplying by $q$ each time. Write
$ S_n=1+q+q^2+dots.c+q^(n-1). $
Multiplying by $q$ shifts each term one position. Subtracting gives
$ S_n-q S_n=1-q^n, quad S_n=(1-q^n)/(1-q) $
for $q!=1$. For $0<q<1$ the last power approaches zero. The sums approach $1/(1-q)$. This limit is the sum of the infinite geometric series.

For the snowflake the first addition is $A/3$ and $q=4/9$. All the additions together approach
$ A/3 dot 1/(1-4/9)=A/3 dot 9/5=(3A)/5. $
Include the starting triangle to obtain the full limiting area $(8A)/5$. The added paper amounts to just 60 percent of the original area.

#plate[
  #panel(47, alt: "Nine bars for stages 0 through 8 rise from one starting area toward the line at 1.6. Each increase is smaller than the last.", {
    let p(n,v)=(10+12.3*n,38 - 20*v)
    seg(p(0,0),p(8.7,0))
    seg(p(0,0),p(0,1.79))
    seg(p(0,1.6),p(8.4,1.6),c:rust,dash:"dashed")
    for n in range(9) {
      let a=1.6 - .6*calc.pow(4/9,n)
      let x=p(n,0).at(0)
      seg((x+3,38),(x+3,18),c:accent,w:11pt)
      if n>0 {seg((x+3,18),(x+3,38 - 20*a),c:rust,w:11pt)}
      mark(x+1.8,41,str(n))
    }
    mark(4,16,[1])
    mark(0,4,[1.6])
    mark(119,39,[$n$])
  })
][Total area in multiples of the starting area. The teal part is the original triangle. The red part is all the added area so far.]

== Stop when a drawing is good enough

The part still missing after stage $n$ is the sum of the remaining additions. Its first term is $(A/3)(4/9)^n$. Summing this term and all the rest gives
$ "missing area"=(3A)/5 (4/9)^n. $
Could the limiting edge itself add area? The three original enclosing triangles have area $A/3$ each. After $n$ steps there are $3 dot 4^n$ enclosures of area $A/(3 dot 9^n)$ each. Their combined area $A(4/9)^n$ tends to zero. They still cover the entire edge, so including it adds no area.

#worked[Within one percent of the starting area][
  We want the missing area below $0.01A$. At stage five the missing fraction of $A$ is $(3/5)(4/9)^5 approx 0.01040$. At stage six it is about 0.00462. Stage six is the first to meet the requirement, while the perimeter has already grown by a factor $(4/3)^6 approx 5.62$.
]

#practice[
+ For an initial side of 9 centimeters find the number of sides, length per side and total perimeter at stage three.
+ Find the number of new triangles at stage four and the area of one as a fraction of $A$.
+ A starting triangle has area 45 square units. Find the ultimate area and the total area added after the initial triangle.
+ Sum $1+1/4+1/16+dots.c$ by multiplying and subtracting. What fraction of the sum is missing after the first three terms?
+ A modeler stops when the missing area is below one percent of the *final* area. Is stage five sufficient? Is stage four?
][
+ There are $3 dot 4^3=192$ sides. Each has length $9/3^3=1/3$ centimeter. The perimeter is $192/3=64$ centimeters.
+ Each side at stage three gets one new triangle, giving $3 dot 4^3=192$ triangles. A side is scaled by $1/3^4=1/81$ from the original, so the area of each new triangle is $A/6561$.
+ The ultimate area is $45 dot 8/5=72$ square units. The difference $72-45=27$ square units is added after stage zero.
+ If the sum is $S$, then $S/4$ matches every term after the first. Hence $3S/4=1$ and $S=4/3$. The remaining terms are a copy of the whole series scaled by $(1/4)^3=1/64$, so that fraction is missing.
+ Divide the missing area by $(8A)/5$ to obtain $(3/8)(4/9)^n$. At stage five this is about $0.00650$, below 0.01. At stage four it is about $0.01463$, too large.
]

= Three corners survive

Sketch a large equilateral triangle. Join the midpoints of its sides. The joining lines cut the triangle into four smaller equilateral triangles. Remove the inside of the one that points down, keeping its edges. Now repeat the rule on each of the three upright triangles.

#plate[
  #panel(99, alt: "An upright triangle loses its middle quarter, leaving three corner triangles. Each corner repeats the cut. By stage 5 there are gaps at five different scales.", {
    for n in (0,1,2,5) {
      let j=if n==5 {3} else {n}
      let x=9+60*calc.rem(j,2)
      let y=41+49*calc.floor(j/2)
      gasket(x,y,45,n)
      mark(x+14,y+3,[stage #n])
    }
  })
][The first three stages and a later one. Look at any corner of the last picture. At half the side length, the pattern begins again.]

This is the *Sierpiński triangle*. The first cut leaves three copies, each scaled by $1/2$. This time the shrinking pieces meet at corners. The edges of every triangular hole remain visible however many stages we draw.

== How much material remains?

Each small triangle has area $1/4$ of its parent. We keep three, so the remaining area is multiplied by $3/4$ each time. With starting area $A$ the amount left at stage $n$ is $A(3/4)^n$. This approaches zero. For example, every three stages less than half remains since $(3/4)^3=27/64<1/2$.

The limiting set lies inside every stage. Since the stages have arbitrarily small area, the limiting set has area zero. Yet every point of the outer three edges survives. We can even walk from one corner to another along one of those edges.

#worked[Total length of the visible edges][
  At stage $n$ there are $3^n$ upright triangles, each with three sides of length $s/2^n$. Two of these triangles can meet at a corner but share no edge. Counting all their edges once therefore gives
  $ 3^n dot 3 dot s/2^n=3s(3/2)^n. $
  This includes the outside and all the hole boundaries. The outer perimeter alone stays $3s$. A question about length must say which edges count.
]

== Find the same rule in a table of numbers

Start with 1. In each new row put a 1 at each end and fill each interior entry by adding its two parents in the row above. This is *Pascal’s triangle*. Circle the odd entries in the first eight rows.

#plate[
  #panel(68, alt: "In eight rows of Pascal’s triangle the odd entries are circled. Showing only these positions in 32 rows reveals a large central gap and smaller matching gaps.", {
    for (j,row) in ((0,(1,)),(1,(1,1)),(2,(1,2,1)),(3,(1,3,3,1)),(4,(1,4,6,4,1)),(5,(1,5,10,10,5,1)),(6,(1,6,15,20,15,6,1)),(7,(1,7,21,35,35,21,7,1))) {
      let y=5+7.5*j
      for (k,v) in row.enumerate() {
        let x=22+(k - j/2)*5.4
        if calc.rem(v,2)==1 {point(x,y,c:wash,r:2.62)}
        mark(x - (if v>9 {1.8} else {.9}),y - 1.55,str(v),c:if calc.rem(v,2)==1 {accent} else {muted})
      }
    }
    let row=(1,)
    for j in range(32) {
      for (k,v) in row.enumerate() {
        if v==1 {point(87+(k - j/2)*2.0,4+1.74*j,c:accent,r:.79)}
      }
      let r=(1,)
      for i in range(1,row.len()) {r.push(calc.rem(row.at(i - 1)+row.at(i),2))}
      r.push(1)
      row=r
    }
    mark(9,63,[eight rows])
    mark(70,63,[odd entries in 32 rows])
  })
][After the top row, an odd entry has exactly one odd parent if we treat positions outside the triangle as zero. On the right the even entries have been left blank.]

Even plus even and odd plus odd are both even. Only a mixed pair gives an odd sum. This lets us work with two symbols. Use 1 for odd and 0 for even. We can ignore large numbers completely.

#pagebreak(weak: true)
== Why the little triangles repeat

Count rows and positions from zero. Use powers of a letter $z$ to mark positions across a row. For instance
$ (1+z)^3=1+3z+3z^2+z^3 $
stores the row $1,3,3,1$. Multiplying by $1+z$ adds a shifted copy of the row to itself, exactly Pascal’s rule.

Use the symbol $equiv$ here to mean that matching coefficients have the same parity. Squaring a sum creates cross terms with a factor of 2. They vanish in the parity picture. Thus
$ (1+z)^2 equiv 1+z^2, quad (1+z)^4 equiv 1+z^4. $
Squaring again gives $1+z^8$ in the parity picture, and the same argument works at every power of two.

#worked[Make sixteen rows from eight][
  For $0<=k<8$ we have
  $ (1+z)^(8+k) equiv (1+z^8)(1+z)^k. $
  The row at $8+k$ therefore contains two copies of the odd pattern from row $k$. One starts at position zero and the other at position 8. They cannot overlap since row $k$ ends before position 8.

  The original eight rows above and their two copies below form the same three-corner arrangement as the geometric construction.
]

#practice[
+ A triangle has side 32. At stage four, how many upright triangles remain and what is the side length of each?
+ Find the first stage at which less than one quarter of the original area remains.
+ For starting side 8, find the total length of all hole boundaries at stage three. Check by counting holes of each size.
+ Find the odd positions in row 10 of Pascal’s triangle without calculating its large entries. Number positions from zero.
+ Prove that the first $2^n$ rows contain exactly $3^n$ odd entries. How many are there in the first 64 rows?
][
+ Four stages give $3^4=81$ triangles of side $32/2^4=2$.
+ The fractions after four and five stages are $81/256>1/4$ and $243/1024<1/4$. Since the area decreases, stage five is first.
+ All visible edges total $24(3/2)^3=81$. Subtract the outside 24 to obtain 57. One hole of side 4, three of side 2 and nine of side 1 give $12+18+27=57$.
+ Row $10=8+2$ takes two copies of row 2. Its odd entries are at 0 and 2. Shifting the second copy by 8 gives positions $0,2,8,10$.
+ One row has one odd entry. Each doubling of the row count gives the old triangle and two disjoint copies below, by the same parity argument with $2^n$ replacing 8. Thus each doubling triples the count. For $64=2^6$ rows the count is $3^6=729$.
]

= Enough points to defeat every list

Take the closed interval $[0,1]$. Remove the open middle third, the points strictly between $1/3$ and $2/3$. Keep both cut ends. Now remove the open middle third of each of the two remaining intervals. Keep cutting, always preserving the new endpoints.

#plate[
  #panel(70, alt: "Stages zero through five show 1, 2, 4, 8, 16 and 32 intervals. Guides at zero, one third, two thirds and one touch a surviving interval in every row.", {
    for j in range(6) {
      let y=6+11*j
      mark(0,y - 2,[#j])
      let spans=((0,1),)
      for n in range(j) {
        let parts=()
        for (a,b) in spans {
          parts.push((a,a+(b - a)/3))
          parts.push((b - (b - a)/3,b))
        }
        spans=parts
      }
      for (a,b) in spans {
        seg((9+108*a,y),(9+108*b,y),c:accent,w:5.4pt)
      }
    }
    for x in (0,1/3,2/3,1) {
      let z=9+108*x
      seg((z,3),(z,63),c:rust,w:.5pt,dash:"dotted")
    }
    mark(8,65,[0])
    mark(42,65,[$1\/3$])
    mark(77,65,[$2\/3$])
    mark(116,65,[1])
  })
][Stage numbers run down the left. The dotted lines pass through four points that survive every cut. Each surviving interval contains two smaller copies at the next stage.]

The *Cantor set* $C$ consists of the numbers that survive every stage. At stage $n$ there are $2^n$ intervals of length $3^(-n)$ each. They cover $C$ and have combined length $(2/3)^n$. Given any positive allowance for length, some stage covers the entire set with less than that allowance. In this precise sense $C$ has length zero.

== Addresses in thirds

We need a way to describe one point among the surviving pieces. Write L to keep the left third and R to keep the right. For example, RL picks the left third of $[2/3,1]$, namely $[2/3,7/9]$.

#plate[
  #panel(53, alt: "Starting with a unit interval, keep the right third, then the left third of that, then the right third again. Its right endpoint is seven ninths.", {
    let x(v)=8+108*v
    let spans=((0,1),(2/3,1),(2/3,7/9),(20/27,7/9))
    for (n,span) in spans.enumerate() {
      let (a,b)=span
      let h=8+11*n
      seg((x(a),h),(x(b),h),c:accent,w:4.6pt)
      if n>0 {
        mark(13,h - 1.4,([R],[RL],[RLR]).at(n - 1),c:rust)
      }
      if n < 3 {
        let q=spans.at(n+1)
        for t in q {seg((x(t),h+1),(x(t),h+10),c:rust,w:.65pt,dash:"dashed")}
      }
    }
    seg((88,42),(79,48),c:muted,w:.54pt)
    seg((92,42),(100,48),c:muted,w:.54pt)
    mark(68,47,[$20\/27$])
    mark(101,47,[$7\/9$])
  })
][The interval for RLR is $[20/27,21/27]$. The next choice takes a third of that interval. Widths shrink, so infinitely many choices specify one point.]

Each choice divides the width by three. An R at the first step adds $2/3$ to the left endpoint. An R at the second adds $2/9$, at the third $2/27$, and so on. An L adds zero. Write a 0 for L and a 2 for R. An address becomes a number in *base three*, or ternary,
$ (0.d_1 d_2 d_3 dots.c)_3=d_1/3+d_2/9+d_3/27+dots.c. $
The digits $d_j$ are each 0 or 2. Every infinite choice sequence gives a point of $C$, and every point of $C$ comes from such a sequence. A point in $C$ has a unique L or R choice at every stage since the surviving intervals are separated by a gap.

#worked[A point that is never a cut end][
  The repeating address LRLRLR… gives
  $ x=2/9+2/81+2/729+dots.c=(2/9)/(1-1/9)=1/4. $
  So $1/4$ survives every cut. A cut end always has a tail made entirely of L or entirely of R. This sequence keeps alternating.
]

There is a small trap with ordinary ternary notation. The point $1/3$ is $(0.1000 dots.c)_3$, but it is also $(0.0222 dots.c)_3$, since $2/9+2/27+dots.c=1/3$. Membership means having *at least one* ternary writing with no digit 1. The L and R address uses that writing.

For comparison, $(0.11000 dots.c)_3=4/9$ is cut out at the very first stage. Rewriting its last 1 by a tail of 2s still leaves the first 1. No alternative address can cross the gap between the two first-stage intervals.

#pagebreak(weak: true)
== Try to list all the survivors

A set is *countable* if its members can be listed in a finite list or a sequence numbered $1,2,3,dots.c$ with every member included. We can list all the cut endpoints stage by stage because each cut makes only finitely many. Can the same be done for every survivor?

#plate[
  #table(columns: 7, align: center,
    table.header([Row],[1],[2],[3],[4],[5],[]),
    [1],[#text(fill:rust)[L]],[R],[R],[L],[R],[…],
    [2],[R],[#text(fill:rust)[L]],[L],[L],[L],[…],
    [3],[L],[R],[#text(fill:rust)[R]],[L],[R],[…],
    [4],[L],[L],[L],[#text(fill:rust)[R]],[R],[…],
    [5],[R],[R],[R],[R],[#text(fill:rust)[L]],[…],
    [New],[R],[R],[L],[L],[R],[…],
  )
][Take one letter from each row along the diagonal. Switch every L to R and every R to L. The bottom row gives the first five choices of a missing address.]

Suppose someone claims to list all survivors. Write each number by its L and R address. Build a new address by choosing the opposite of row 1’s first letter, row 2’s second letter, and so on. The new point differs from row $n$ in at least the $n$th choice. It belongs to $C$ and misses every row. This contradiction is the *diagonal argument*. The Cantor set is uncountable, even though it has length zero.

#practice[
+ At stage four find the number of intervals, one interval’s length and the combined length.
+ Which of $0,1/2,2/3,5/6,1$ survive? For every removal give a stage.
+ Find the interval for LRR. Give both endpoints using fractions with denominator 27.
+ Find the number in $C$ with repeating address RLRLRL… by summing a series. Check it by reflecting the previous worked example.
+ The first four rows of a proposed list begin RLLL, LRLR, LLRL and RLRR. Find the first four letters produced by the diagonal argument. Explain why the remaining choices must continue to depend on the list.
][
+ There are $2^4=16$ intervals of length $1/3^4=1/81$, so the combined length is $16/81$.
+ The outer endpoints 0 and 1 and the cut endpoint $2/3$ survive. The midpoint $1/2$ is removed at stage one. The number $5/6$ lies strictly between $7/9$ and $8/9$, the missing middle of the right interval at stage two.
+ The first L gives $[0,1/3]$. Then R gives $[2/9,1/3]$. Taking its right third gives $[8/27,9/27]$.
+ The series $2/3+2/27+2/243+dots.c$ sums to $(2/3)/(1-1/9)=3/4$. Reflection interchanges left and right, sending $1/4$ to $1-1/4=3/4$.
+ The diagonal is RRRR. Switching gives LLLL. This excludes the first four rows. A later row could still start with LLLL, so we continue switching its own diagonal letter to guarantee a different infinite address.
]

= A dimension between one and two

Cut a line segment into thirds. You get three small copies. Draw a three-by-three grid on a square. You get nine small copies. Now slice a cube into thirds in each direction. How many small copies fill the cube?

#plate[
  #panel(51, alt: "A line splits into three equal parts, a square into three rows of three smaller squares, and a cube into three layers of nine smaller cubes.", {
    seg((3,31),(36,31),c:accent,w:1.6pt)
    for j in range(4) {point(3+11*j,31,r:.8)}
    mark(13,43,[3])
    gridlines(46,9,3,3,9,c:accent)
    mark(58,43,[9])
    let o=(83,38)
    let p(x,y,z)=(83+8*x+4*y,38 - 8*z - 3*y)
    for j in range(4) {
      seg(p(0,0,j),p(3,0,j),c:accent)
      seg(p(j,0,0),p(j,0,3),c:accent)
      seg(p(0,j,3),p(3,j,3),c:rust)
      seg(p(j,0,3),p(j,3,3),c:rust)
      seg(p(3,j,0),p(3,j,3),c:muted)
      seg(p(3,0,j),p(3,3,j),c:muted)
    }
    mark(98,43,[27])
  })
][Each linear size is reduced by the same factor of three. Count all cubes, including those hidden behind the visible layer.]

The counts are $3^1,3^2,3^3$. The exponent picks out the familiar dimensions of a line, a square and a solid cube. Could we reverse the reasoning and get an exponent from a count?

== The balancing exponent

Suppose a pattern is made of $N$ smaller copies of itself, each reduced in length by a factor $r$ between zero and one. Assign a copy of size $r$ a weight $r^d$. We want the total weight of all the small pieces to match the weight 1 of the whole.
$ N r^d=1, quad (1/r)^d=N. $
The exponent $d$ that solves this equation is the *similarity dimension* of the construction.

For the Koch curve, $N=4$ and $r=1/3$. We need $3^d=4$. Since $3^1=3$ and $3^2=9$, the answer lies between one and two. It has more pieces than a line can fit end to end and fewer than needed to tile a square.

Can we narrow the range? Compare $3^(5/4)$ with 4 by raising both to the fourth power. Since $3^5=243<256=4^4$, the exponent $5/4$ is too small. Cubing shows $3^(4/3)>4$ because $81>64$. Thus $5/4<d<4/3$.

#plate[
  #panel(54, alt: "The curve of 3 to the power d passes through (0, 1), (1, 3) and (2, 9). The highlighted point at height 4 has horizontal coordinate about 1.26.", {
    let p(d,y)=(11+47*d,43 - 4.1*y)
    seg(p(0,0),p(2.28,0))
    seg(p(0,0),p(0,9.8))
    trace(range(201).map(i=>p(i/100,calc.pow(3,i/100))))
    let z=calc.ln(4)/calc.ln(3)
    seg(p(0,4),p(z,4),c:rust,dash:"dashed")
    seg(p(z,4),p(z,0),c:rust,dash:"dashed")
    point(..p(z,4))
    for n in (0,1,2) {
      mark(10+47*n,47,str(n))
      point(..p(n,calc.pow(3,n)),c:accent,r:.8)
    }
    for v in (1,4,9) {mark(5,41.5 - 4.1*v,str(v))}
    mark(66,47,[1.26],c:rust)
    mark(70,9,[$3^d$])
    mark(119,41,[$d$])
  })
][The horizontal line at 4 meets the curve above a number slightly larger than 1.25. This is the exponent in $3^d=4$.]

== Use a logarithm to find an exponent

A logarithm answers an exponent question. If $b^d=N$ with $b>1$, we write $d=log_b N$. A calculator’s $log$ button usually gives the exponent for base 10. To use it for any base, take $log$ of both sides. The rule $log(b^d)=d log b$ gives
$ d=(log N)/(log b), quad b=1/r. $
To see why the logarithm rule works, put $b=10^u$. Then $b^d=(10^u)^d=10^(u d)$, and the exponent on 10 is $u d$.

#worked[Compare three dimensions][
  The Cantor set keeps two thirds as separate pieces of scale $1/3$, giving $(log 2)/(log 3) approx 0.631$. The Koch curve has $(log 4)/(log 3) approx 1.262$. The Sierpiński triangle gives $(log 3)/(log 2) approx 1.585$.

  At half scale, a full triangle would require four copies. Keeping only three gives an exponent smaller than two, in agreement with the geometric construction.
]

== Unequal copies
A cut can make parts of different sizes. Keep the left half of a segment and its rightmost quarter. Repeat inside each part. The same balancing idea gives
$ (1/2)^d+(1/4)^d=1. $
Let $u=(1/2)^d$. Then $u+u^2=1$. The positive solution is $(sqrt(5)-1)/2 approx 0.618$. Since $2^d=1/u$, the dimension is $(log(1/u))/(log 2) approx 0.694$. A quick check shows that $0.618+0.618^2$ is very close to one.

#plate[
  #panel(42, alt: "Each interval keeps its left half and its right quarter. The second stage has a quarter, two eighths and a sixteenth of the original length.", {
    let spans=((0,1),)
    for j in range(4) {
      let y=4+10*j
      mark(1,y - 2,str(j))
      let parts=()
      for (a,b) in spans {
        seg((10+107*a,y),(10+107*b,y),c:accent,w:4.6pt)
        parts.push((a,(a+b)/2))
        parts.push((b - (b - a)/4,b))
      }
      spans=parts
    }
  })
][A half and a quarter leave a gap of one quarter. By stage two the pieces have three different lengths. One common reduction factor would miss this information.]

== Check for overlap

If two instructions draw the same small copy, the equation counts that copy twice. For instance, take the left half of a segment, its right half and its left half again. The drawing is still a segment of dimension one. Counting three half-sized copies would predict $log_2 3$. Similarity dimension describes a copying rule. To interpret it geometrically we must consider separation. The next lesson measures a set directly.

#practice[
+ A construction has nine copies of scale $1/4$. Find its similarity dimension and locate it between two whole numbers.
+ A three-dimensional pattern keeps 20 of the 27 cubes of side $1/3$. What is its similarity dimension? What fraction of the volume remains after two steps?
+ A drawing is built from 16 copies of scale $1/9$. Show that it has the same similarity dimension as the Koch curve. Explain the connection between the two descriptions.
+ Keep two separated copies of scale $1/4$ in a segment. Without a calculator find the similarity dimension.
+ On a segment, keep one half and two quarters that exactly fill the other half. Find the balancing exponent for this unequal rule and explain it from the drawing.
][
+ Here $4^d=9$. Since $4<9<16$, we have $1<d<2$. The quotient $(log 9)/(log 4)$ gives about $1.585$.
+ The exponent is $(log 20)/(log 3) approx 2.727$. Each step keeps $20/27$ of the volume, so after two steps the fraction is $400/729$.
+ The equation $9^d=16$ is $(3^d)^2=4^2$. Taking positive square roots gives $3^d=4$. Two successive stages of the Koch rule produce exactly 16 pieces at one ninth the scale.
+ Solve $4^d=2$. Since the square root of 4 is 2, $d=1/2$.
+ At $d=1$ the weights are $1/2+1/4+1/4=1$. Each weight decreases as $d$ increases, so this solution is unique. The pieces tile the full segment without any gap, matching dimension one.
]

= Count the occupied boxes

A class receives an unfamiliar pattern with no instructions for making it. One student lays a transparent square grid on top and colors every box containing a mark. Another repeats the count with a finer grid. What could they learn from the rate at which the count grows?

#plate[
  #panel(52, alt: "Sixteen dots appear on each grid. They occupy all four boxes of the first, 13 out of 16 boxes of the second and 16 out of 64 boxes of the third.", {
    let pts=((0,0),(1,1),(3,0),(0,2),(3,3),(5,1),(6,1),(7,2),(5,3),(0,4),(1,5),(2,7),(3,6),(4,6),(6,5),(7,7))
    for j in range(3) {
      let x=2+42*j
      let n=calc.pow(2,j+1)
      let s=36/n
      for (a,b) in pts {
        tile(x+s*calc.floor(a*n/8),3+s*calc.floor(b*n/8),s,c:wash)
      }
      gridlines(x,3,n,n,s,c:muted)
      for (a,b) in pts {point(x+4.5*(a+.5),3+4.5*(b+.5),c:accent,r:.78)}
      mark(x+8,43,[#(n) by #(n)])
    }
  })
][The marked points stay fixed. Count the tinted boxes before reading on. At the finest of these three scales each dot lies in a separate box.]

The counts are 4, 13 and 16. Once the boxes are small enough to separate all sixteen points, the count stays at 16. A continuous drawing could behave quite differently.

== Box size and count

For a bounded nonempty set in the plane let $M(h)$ count occupied boxes of a grid with side length $h$. To settle ties, assign points on a vertical grid line to the box on the right and points on a horizontal grid line to the box above. The grid extends in all directions. On the number line use intervals instead of squares.

If each time the box size is divided by $b$ the count multiplies by $b^d$, the balancing exponent from the last lesson suggests a dimension $d$. When the count does not follow an exact law, look at
$ (log M(h))/(log(1/h)) $
as $h$ decreases toward zero. If this ratio approaches one number, that limit is the *box-counting dimension*.

#worked[Check the definition on familiar objects][
  For a fixed collection of sixteen distinct points, $log M(h)$ eventually stays at $log 16$ while $log(1/h)$ keeps growing. The ratio approaches zero.

  A unit square without its top and right edges uses $m^2$ aligned boxes of side $h=1/m$ for integer $m>=2$. Thus $(log(m^2))/(log m)=2$. We must still check intermediate sizes.
]

== Does sliding the grid matter?

Let $N(h)$ be the fewest *closed* squares of side $h$ that cover the set. Place them freely with sides parallel to the axes. Closing each occupied grid box gives a cover, so $N(h)<=M(h)$.

#plate[
  #panel(51, alt: "A square the size of one grid box straddles a crossing in the grid. Parts of it fall into each of four neighboring cells.", {
    gridlines(1,3,4,3,13,c:muted)
    for (x,y) in ((14,3),(14,16),(27,3),(27,16)) {
      tile(x,y,13,c:wash,outline:.45pt+muted)
    }
    tile(21,11,13,c:none,outline:1.3pt+rust)
    mark(64,5,[one freely placed square],c:rust)
    mark(64,20,[four grid boxes],c:accent)
    mark(64,31,[same side length])
    seg((35,9),(60,7),c:rust,w:.6pt)
    seg((41,22),(60,22),c:accent,w:.6pt)
  })
][The freely placed square spans at most two columns and at most two rows under our boundary convention.]

A single covering square can contribute points to at most four grid boxes. Thus
$ N(h)<=M(h)<=4N(h). $
The logarithms differ by at most $log 4$. After dividing by $log(1/h)$ that difference tends to zero. We can use either count for dimension. On the line the same argument uses a factor of two.

#worked[Finish the square argument][
  For $1/(m+1)<h<=1/m$ with $m>=2$, area forces at least $m^2$ squares even if two edges are omitted. Arranging $(m+1)^2$ suffices. The ratio for $N$ lies between
  $ (2log m)/(log(m+1)) quad "and" quad (2log(m+1))/(log m). $
  Both approach 2 since $log(m+1)-log m=log(1+1/m)$ tends to zero. This settles the intermediate sizes.
]

== Measure the Cantor set exactly

At stage $n$, the $2^n$ remaining intervals of length $h=3^(-n)$ form a cover of $C$. So $N(h)<=2^n$. Their left endpoints belong to $C$ and any two are at least $2h$ apart. No interval of length $h$ can contain two of these endpoints. Hence $N(h)=2^n$.

#plate[
  #panel(31, alt: "Four surviving intervals each have length h. Their left endpoints are separated in order by twice h, four times h and twice h.", {
    for i in (0,2,6,8) {
      seg((9+12*i,13),(21+12*i,13),c:accent,w:3.7pt)
      point(9+12*i,13,r:1.17)
    }
    seg((9,5),(33,5),c:rust)
    for x in (9,33) {seg((x,3),(x,7),c:rust)}
    mark(37,3,[$2h$],c:rust)
    mark(12,20,[$h$])
    mark(108,20,[$h$])
  })
][At stage two, four red endpoints force at least four covering intervals of length $1/9$. The four teal intervals attain that minimum.]

For intermediate sizes $3^(-(n+1))<h<=3^(-n)$ with $n>=1$, a smaller box can never improve the minimum cover count. Therefore
$ 2^n<=N(h)<=2^(n+1). $
The denominator $log(1/h)$ lies between $n log 3$ and $(n+1)log 3$. Taking the smallest possible numerator with the largest denominator and then the opposite gives
$ n/(n+1) (log 2)/(log 3)
  <=(log N(h))/(log(1/h))
  <=(n+1)/n (log 2)/(log 3). $
Both bounds approach the same number. The box-counting dimension of the Cantor set is $(log 2)/(log 3)$, exactly its similarity dimension.

#worked[Why a grid may give twice the count][
  Take $h=1/3$ and put grid lines at all multiples of $h$. The free cover uses two intervals. Our grid gives four occupied boxes. The endpoints of the left piece $[0,1/3]$ survive and are assigned to different boxes. Likewise $[2/3,1]$ reaches a fourth box because the point 1 goes to its right.

  More precisely, each stage-$n$ interval starts on a grid line when $h=3^(-n)$. Its left endpoint occupies one box, its right endpoint the next. Different intervals have a gap of at least $h$, so these pairs never share a box. Thus $M(h)=2^(n+1)$. The extra factor of two adds only $(log 2)/(n log 3)$ to the ratio, and this tends to zero.
]

#pagebreak(weak: true)
== A finite drawing has its own dimension

Compare the infinite Cantor set with two drawings based on stage three. For the first drawing keep the eight closed intervals as they are. For the second keep only their eight left endpoints. At the first few scales the counts agree.

#plate[
  #table(columns: 4, align:center,
    table.header([Length $h$],[Limit set],[Intervals],[Left endpoints]),
    [$1/3$],[2],[2],[2],
    [$1/9$],[4],[4],[4],
    [$1/27$],[8],[8],[8],
    [$1/81$],[16],[24],[8],
    [$1/243$],[32],[72],[8],
  )
][Minimum cover counts agree through the three stages that the drawings share. Below that scale each follows a different rule.]

Once $h$ is shorter than $1/27$, each of the eight intervals needs about $(1/27)/h$ covering intervals. This gives dimension one, as for any finite collection of nonzero line segments. The eight points need just eight covers, giving dimension zero. Calculating the dimension of the intended infinite construction requires knowing what the rule does beyond the detail of the picture.

#practice[
+ For the sixteen dots at the start, find the grid count for a matching 16-by-16 grid. How does your answer fit dimension zero?
+ A unit segment lies along the horizontal axis. Find its minimum interval cover count at $h=1/10$ and $h=1/100$. Explain why its dimension is one.
+ If one grid uses 80 boxes for a planar drawing, what lower and upper bounds can you give for $N(h)$ at that size? What if we use a different grid of the same size shifted by half a box?
+ For $C$, find $N(1/81)$ exactly. Give bounds for $N(1/100)$, then consider both endpoints of each stage-four interval to sharpen the answer.
+ Replace each interval by its outer quarters at every cut. Prove the resulting set has box-counting dimension $1/2$.
][
+ Each finer box lies inside a coarser one under the tie rule, and the coarser occupied boxes contain one point apiece. Thus 16 remain occupied. A fixed count divided on the log scale by an ever-growing denominator gives limit zero.
+ Covering a unit length takes at least 10 or 100 intervals at the stated sizes. End-to-end intervals achieve those bounds. In general the count lies between $1/h$ and $1/h+1$, with logarithmic ratio tending to one.
+ Since $N<=80<=4N$ we have $20<=N<=80$. The freely placed minimum is unchanged by a grid shift. A shifted count lies between $N$ and $4N$, so it is between 20 and 320.
+ At $h=3^(-4)$ the minimum is $2^4=16$. Since $1/243<1/100<1/81$, the count lies between 16 and 32. All 32 ends of the stage-four intervals belong to $C$ and are separated by at least $1/81$. No interval of length $1/100$ can cover two. We need exactly 32.
+ The $2^n$ surviving intervals at stage $n$ have length $4^(-n)$, and their left endpoints are separated by more than that length. Thus $N(4^(-n))=2^n$. Between adjacent scales the same two bounds as for $C$ apply with 4 replacing 3. The ratio tends to $(log 2)/(log 4)=1/2$.
]

= Build a shape with coordinate rules

A copying machine takes any picture inside the unit square. It makes three half-size versions, one tucked into the lower left corner, one into the lower right and one into the upper left. The space above and to the right of the center stays empty. Feed the output back in. What shape will emerge? How much will the first picture matter?

#plate[
  #panel(53, alt: "The first square loses its upper right quarter. At stages 2 and 5 each retained square contains smaller L shapes, forming a stepped diagonal edge.", {
    let stamp(x,y,d,n) = {
      if n==0 {tile(x,y,d)}
      else {
        for (i,j) in ((0,0),(0,1),(1,1)) {
          stamp(x+i*d/2,y+j*d/2,d/2,n - 1)
        }
      }
    }
    for (j,n) in ((0,1),(1,2),(2,5)) {
      let x=2+42*j
      stamp(x,3,36,n)
      tile(x,3,36,c:none,outline:.6pt+muted)
      mark(x+9,44,[stage #n])
    }
  })
][Start with the full square. The copied squares eventually outline a right triangle with triangular gaps. Compare these gaps with those of the Sierpiński triangle.]

== Write the instructions in coordinates

Use $x$ to measure distance right and $y$ to measure distance up from the bottom left. The three copying maps are
$ A(x,y)=(x/2,y/2), quad
  B(x,y)=((x+1)/2,y/2), $
$ C(x,y)=(x/2,(y+1)/2). $
Each halves any distance. For example, the horizontal and vertical differences between two points are both halved under $B$. The Pythagorean theorem then divides the full distance by two as well.

For a picture $S$, write $A(S)$ for all the images of its points under $A$. One round produces
$ F(S)=A(S) union B(S) union C(S). $
The symbol $union$ means to keep every point in any of the listed pictures. A collection of shrinking maps used together in this way is an *iterated function system*.

#worked[Read an address from outside to inside][
  The address BC means the upper-left copy inside the lower-right copy. Apply $C$ to the full square first and then apply $B$ to that result. The point $(0,0)$ goes to $(0,1/2)$ and then to $(1/2,1/4)$. This is the lower-left corner of the piece BC. Its side length is $1/4$.

  The reversed address CB puts a square at $(1/4,1/2)$. Order matters. The outside map is the last operation performed on the point.
]

#plate[
  #panel(60, alt: "Address BC marks a square with lower left corner at (one half, one quarter). Address CB swaps these coordinates to (one quarter, one half).", {
    for (j,w) in ((0,[BC]),(1,[CB])) {
      let x=8+62*j
      gridlines(x,2,4,4,11,c:muted)
      let i=if j==0 {2} else {1}
      let k=if j==0 {1} else {2}
      tile(x+11*i,2+11*(3 - k),11,c:rust)
      tile(x+22*(1 - j),2+22*(1 - j),22,c:none,outline:1.55pt+accent)
      point(x+11*i,2+11*(4 - k),c:ink,r:1.1)
      mark(x+18,50,w)
    }
  })
][The first letter chooses the teal outline. The second chooses the red square within it. The dot is the image of the origin.]

== Why the start fades away

Imagine that one student begins with a star and another with a single dot. They both apply the three rules to their entire pictures. Choose any point from each starting picture. Their distance is at most $sqrt(2)$, the diagonal of the unit square. If we apply the same $n$ maps to both points, their final distance is at most
$ sqrt(2)/2^n. $

Every image of a star point has a nearby image of the dot using the same choices. Conversely every image of the dot has a partner from the star. The bound works both ways.

#worked[How many rounds for a screen?][
  For a 512-pixel square, when are partners less than a pixel apart? At nine rounds the bound is $512sqrt(2)/2^9=sqrt(2)$ pixels. At ten it is $sqrt(2)/2<1$ pixel. Two close dots can still lie on opposite sides of a pixel boundary.
]

== The picture fixed by the copying machine

Begin with the full closed unit square. After one round we have a subset of it. Applying the maps preserves inclusion, so each stage lies inside the one before. Call the points that survive all stages $K$. Any infinite address gives one such point because the nested closed squares have diameters approaching zero.

A surviving point belongs to at least one infinite chain of copies. To see this, among the three first letters choose one whose piece contains the point through arbitrarily many later stages. Such a choice exists because there are only three letters. Repeat inside that piece. A point on a shared corner may have more than one address.

The first letter of an infinite address puts its point into $A(K)$, $B(K)$ or $C(K)$. Conversely, adding a first letter to an address produces another address. Hence
$ K=F(K). $
This limiting picture is called the *attractor* of the copying rules. Compare any nonempty starting picture with $K$ itself. After $n$ rounds $K$ is unchanged and each point in either picture has a partner in the other within $sqrt(2)/2^n$.

Could another nonempty *closed* picture stay fixed? A closed picture contains every limit of its points. If both were fixed, each point of $K$ would have points of the other arbitrarily close, so would belong to it. The reverse holds since $K$ is closed, being the intersection of closed stages. Thus the two pictures coincide.

#practice[
+ Apply $A,B,C$ separately to $(0.4,0.8)$. Check the three new positions against the first picture.
+ Find the lower-left corner and side length of the piece BAC.
+ Which single point has address BBB…? Show that the same point is fixed by $B$.
+ Find two different addresses for $(1/2,0)$. Why can this happen here while the Cantor L and R address is unique?
+ A new machine uses copies of scale $1/3$ or $1/4$ inside the unit square. Bound the distance between corresponding points after five rounds. Which scale controls this guarantee?
][
+ The outputs are $(0.2,0.4)$, $(0.7,0.4)$ and $(0.2,0.9)$. They lie in the three occupied half-sized squares.
+ Apply $C$, then $A$, then $B$ to the origin. The intermediate points are $(0,1/2)$ and $(0,1/4)$. The result is $(1/2,1/8)$. The side is $(1/2)^3=1/8$.
+ Each B brings a point halfway to the bottom right. The address gives $(1,0)$. Substitution gives $B(1,0)=(1,0)$, and each application halves the distance to it.
+ ABB… means $A$ applied to $(1,0)$, giving $(1/2,0)$. BAA… means $B$ applied to $(0,0)$ and gives the same point. Here first-level copies meet at that corner. The Cantor thirds are separated by a gap.
+ Each round multiplies any distance by at most $1/3$, the larger of the two factors. The initial distance is at most $sqrt(2)$, so the bound is $sqrt(2)/3^5=sqrt(2)/243$.
]

= Draw a triangle by rolling a die

Mark three corners $A=(0,0)$, $B=(8,0)$ and $C=(0,8)$. Start your pencil at any point of the surrounding square. Roll a die. For a 1 or 2 choose A, for a 3 or 4 choose B, and for a 5 or 6 choose C. Move halfway from your current point to the chosen corner and make a dot. Roll again, starting at the dot you just drew.

After a few moves the page may look disorganized. After hundreds of moves a recognizable pattern appears. This procedure is often called the *chaos game*.

#plate[
  #panel(72, alt: "Four moves take point zero toward the bottom right, top left, bottom left and bottom right in turn. The plot of 2,300 later dots has a right triangle outline and repeated triangular holes.", {
    let q(u,v)=(10+6.2*u,57 - 6.2*v)
    trace((q(0,0),q(8,0),q(0,8),q(0,0)),c:muted,w:.72pt)
    let ps=((6,6),(7,3),(3.5,5.5),(1.75,2.75),(4.875,1.375))
    trace(ps.map(p=>q(..p)),c:rust,w:.88pt,dash:"dashed")
    for (j,(x,y)) in ps.enumerate() {
      let (a,b)=q(x,y)
      point(a,b,c:accent)
      mark(a+1.9,b - 1.5,str(j))
    }
    for (x,y,s) in ((5,57,[A]),(60,58,[B]),(5,4,[C])) {mark(x,y,s)}
    let t=37501
    let x=.75
    let y=.75
    for i in range(2312) {
      t=calc.rem(t*48271,2147483647)
      let letter=calc.rem(t,3)
      x=(x+(if letter==1 {1} else {0}))/2
      y=(y+(if letter==2 {1} else {0}))/2
      if i>=12 {point(69+51*x,57 - 51*y,c:accent,r:.22)}
    }
    mark(14,65,[four moves])
    mark(83,65,[2,300 dots])
  })
][At left the sequence of chosen corners is B, C, A, B. The number beside a point gives its time. At right one simulated run leaves the first twelve moves unplotted.]

#worked[Keep track of both coordinates][
  From $(6,6)$, a move toward B gives $((6+8)/2,(6+0)/2)=(7,3)$. A move toward C gives $(7/2,(3+8)/2)=(3.5,5.5)$. Toward A we get $(1.75,2.75)$. One more move toward B gives $(4.875,1.375)$.

  Each step averages the current point with the chosen corner. These are exactly the copying rules from the last lesson, enlarged by a factor of eight.
]

#pagebreak(weak: true)
== Why the gaps appear

Compare two players who follow the same rolls, one beginning anywhere in the square and the other starting at A. The second player is always on the limiting triangle pattern. The first player’s distance from the second halves at each step.

After $n$ moves the distance between them is at most $8sqrt(2)/2^n$. After twelve it is less than 0.003 in our coordinate units. Thus dots after that point can be only a small distance from the limiting set. This explains why we set aside the earliest moves.

#idea[Getting close and spreading out][
  The distance argument works even if every roll chooses corner A. In that case the dots cluster near A. To see all the pieces we need plenty of different sequences of corners.
]

== Aim for a small piece

Think about the two-letter address BC. It means C inside B. To place a dot inside that square, choose C first and B second. Whatever the previous position in the surrounding square, these last two moves put the result inside BC.

#plate[
  #panel(49, alt: "Choosing C takes the whole square to the top left quarter. Choosing B next puts this image in the top left part of the bottom right quarter.", {
    for (j,p) in ((0,[any start]),(1,[choose C]),(2,[choose B])) {
      let x=3+42*j
      tile(x,3,34,c:none,outline:.65pt+muted)
      if j==0 {tile(x,3,34,c:wash,outline:.7pt+accent)}
      if j==1 {tile(x,3,17,c:wash,outline:1pt+accent)}
      if j==2 {
        tile(x+17,20,17,c:none,outline:.9pt+accent)
        tile(x+17,20,8.5,c:rust)
      }
      mark(x+6,42,p)
    }
  })
][A pair of moves carries the entire starting square into a fixed small square. The last choice supplies the first letter of the address.]

Assume a fair die and independent rolls. Each corner has probability $1/3$. The specified pair has probability $1/9$. Split the rolls into separate pairs. The probability of missing this pair in every one of $m$ blocks is $(8/9)^m$. For 40 blocks the chance of missing it this way is about 0.009. A visit could also come from a pair crossing a block boundary.

#pagebreak(weak: true)
#worked[See every three-letter piece][
  There are $3^3=27$ possible three-letter words. In 180 independent blocks of three moves, a particular word is absent with probability $(26/27)^180$.

  The probability that *at least one* word is missing is at most the sum of the 27 individual failure probabilities. This is the union bound. Adding counts an outcome with several missing words several times, which can only raise the result.

  The bound is $27(26/27)^180 approx 0.0303$. With probability above 96 percent all 27 words have appeared in just these blocks. Each of the 27 small pieces then has a dot within its enclosing square.
]

== Choose the size of the detail

At depth $k$ there are $3^k$ words. Any one has probability $1/3^k$ per block of $k$ rolls. Using $m$ independent blocks gives the bound
$ P("at least one word missing")<=3^k (1-1/3^k)^m. $
For any fixed $k$ the right side tends to zero as $m$ grows. Once every word has appeared, each point of the limiting triangle shares a square of side $8/2^k$ with a plotted dot. Their distance is at most $8sqrt(2)/2^k$. To use this guarantee after discarding the first few dots, start counting blocks after the discarded moves.

#practice[
+ From $(2,6)$ apply the rolls 1, 4, 6. Give the three successive points.
+ What last three choices guarantee that a dot lies in the square with address BAC? What is the side length of this square?
+ How many moves ensure two players following identical rolls stay less than 0.1 unit apart from then on, whatever their starts in the square?
+ Split 30 independent rolls into ten blocks of three. Find the probability of choosing B, A, C in that order in at least one block.
+ A different die rule chooses A with probability $1/2$, B with probability $1/3$ and C with probability $1/6$, independently. Compare the probabilities of AAA and CCC. Which regions of the pattern should receive more dots?
][
+ The choices are A, B and C. Averaging coordinates gives $(1,3)$, then $(4.5,1.5)$, then $(2.25,4.75)$.
+ Use C, A, B in that order. The final B acts on the outside. Three halvings give side $8/2^3=1$.
+ We need $8sqrt(2)/2^n<0.1$. At six moves the bound is about 0.177 and at seven about 0.0884. Seven moves suffice, and every later move halves the distance again.
+ Each block has probability $1/27$ of that word. Missing all ten has probability $(26/27)^10$. Taking the complement gives $1-(26/27)^10 approx 0.3144$.
+ The probabilities are $(1/2)^3=1/8$ and $(1/6)^3=1/216$. Thus AAA is 27 times as likely as CCC. Pieces whose addresses favor A receive more dots than comparable pieces favoring C. Every finite word still has positive probability.
]

= The shadow of a Cantor dust

Start with the unit square. Keep the four closed corner squares of a three-by-three grid and discard the other five. Repeat inside every survivor. Seen straight from above, much of the picture is empty. Could the same pattern cast a completely solid shadow from a different direction?

#plate[
  #panel(52, alt: "Only the four corner squares remain after the first cut. They contain 16 smaller corner squares at stage 2 and 256 at stage 4.", {
    let keep=((0,0),(2,0),(0,2),(2,2))
    for (j,n) in ((0,1),(1,2),(2,4)) {
      let x=2+42*j
      digit-tiles(x,3,36,n,keep)
      tile(x,3,36,c:none,outline:.5pt+rulecolor)
      mark(x+9,44,[stage #n])
    }
  })
][Each choice of left or right for the horizontal coordinate can be combined with either bottom or top for the vertical coordinate. Four choices survive.]

Call the limiting set $D$. For a point $(x,y)$ to survive, the horizontal coordinate must pass every Cantor cut. So must the vertical coordinate. Those are the only two restrictions. Thus
$ D=C times C=\{(x,y) " with " x in C " and " y in C\}. $
The symbol $times$ here means to form all ordered pairs. This is called the *Cartesian product*. Since it consists of separated pieces in both directions, this example is called a Cantor dust.

== A dimension for the dust

At stage $n$ there are $4^n$ squares of side $3^(-n)$, covering the dust. The lower-left corner of each survives. Two distinct corners differ in at least one coordinate by at least twice the side length. Thus no covering square of that side length can contain two corners. The minimum cover count is exactly $4^n$.

As with the Cantor set, intermediate scales are squeezed between adjacent counts. The box-counting dimension is therefore
$ (log 4)/(log 3)=2 (log 2)/(log 3) approx 1.262. $
This happens to match the Koch curve’s similarity dimension. The pictures differ dramatically. The Koch curve connects its endpoints. The dust has gaps between any two of its distinct points in at least one coordinate direction.

#worked[How small can the area get?][
  The covered area at stage $n$ is $4^n (1/3^n)^2=(4/9)^n$ of the original square. At stage four only about 3.90 percent remains. Continuing the rule brings this fraction arbitrarily close to zero.
]

== Change the direction of the shadow

Project the dust onto the horizontal axis by dropping each point vertically. The shadow consists of all possible $x$ values. Every $x$ in $C$ occurs because $(x,0)$ survives, so that shadow is exactly $C$.

Now project onto the diagonal $y=x$ by moving each point along a line of slope $-1$. The sum $x+y$ stays constant. The projected point therefore has coordinates $(s,s)$ where $s=(x+y)/2$.

#plate[
  #panel(74, alt: "A line of slope minus one from (eight ninths, two ninths) meets the rising diagonal at (five ninths, five ninths). The coordinate sum is ten ninths at each point.", {
    let p(x,y)=(7+62*x,66 - 62*y)
    let keep=((0,0),(2,0),(0,2),(2,2))
    digit-tiles(7,4,62,2,keep)
    tile(7,4,62,c:none,outline:.6pt+muted)
    let b=(8/9,2/9)
    let s=5/9
    seg(p(0,0),p(1,1),c:rust,w:1.45pt)
    seg(p(1,1/9),p(1/9,1),c:muted,dash:"dashed")
    point(..p(..b),r:1.36,c:ink)
    point(..p(s,s),r:1.41,c:rust)
    seg((65,51),(75,51),c:muted,w:.6pt)
    seg((43,30),(75,20),c:rust,w:.6pt)
    mark(77,48,[$(8\/9,2\/9)$])
    mark(77,16,[$(5\/9,5\/9)$],c:rust)
    mark(76,31,[$x+y=10\/9$])
    mark(5,68,[0])
    mark(68,68,[1])
  })
][A point of the dust and its diagonal shadow share the same coordinate sum. The dashed line contains all points with that sum.]

At the first cut, pairs of coordinates from the lower thirds yield $0<=s<=1/3$. Choosing opposite thirds gives $1/3<=s<=2/3$. Two upper thirds give $2/3<=s<=1$. No gap appears. We must check that every possible $s$ survives the infinitely many later cuts.

== Split every ternary digit

Write a desired shadow coordinate $s$ in base three. We can obtain its digits by choosing the successive thirds containing it. At a shared endpoint choose either side and continue. Use $(0.222 dots.c)_3$ for 1.

For each digit of $s$, assign one digit to $x$ and one to $y$ according to this table.

#plate[
  #table(columns: 4, align:center,
    table.header([Digit of $s$],[Digit of $x$],[Digit of $y$],[Average]),
    [0],[0],[0],[0],
    [1],[0],[2],[1],
    [2],[2],[2],[2],
  )
][Both new numbers use only 0 and 2. At each place their average contribution gives exactly the requested ternary digit.]

The resulting $x$ and $y$ are in $C$. Adding their contributions at each position and dividing by two gives $s$ exactly, because the digits are multiplied by the same powers of one third. Thus every point of the unit square’s diagonal is a shadow of some point of $D$.

#worked[Make a specified shadow][
  Let $s=(0.12000 dots.c)_3=1/3+2/9=5/9$. The table gives $x=(0.02000 dots.c)_3=2/9$ and $y=(0.22000 dots.c)_3=8/9$. Their average is $5/9$. Reversing the two choices produces the point in the drawing.
]

#practice[
+ At stage three of the dust, find the square count, side length and total area for a unit starting square.
+ Is $(1/4,1/2)$ in the dust? What about $(1/4,3/4)$? Use Cantor addresses.
+ Find two numbers in $C$ whose average is $(0.102)_3$. Give ordinary fractions as a check.
+ Use the diagonal-shadow result to prove that all sums $x+y$ with $x,y$ in $C$ fill exactly $[0,2]$.
+ Reflection takes $C$ onto itself. Use this and the preceding sum result to show that all differences $x-y$ fill $[-1,1]$. Interpret this as a statement about distances.
][
+ The $4^3=64$ squares have side $1/27$ and area $1/729$ each. The combined area is $64/729$.
+ The first pair fails because $1/2$ lies in the first gap. For the second, $1/4$ has the alternating address LRLR… and $3/4$ has RLRL…, so both survive.
+ Splitting the digits gives $(0.002)_3=2/27$ and $(0.202)_3=20/27$. Their average is $11/27=1/3+2/27$ as desired.
+ The averages fill $[0,1]$. Multiplying them all by two gives every sum from 0 to 2. No larger or smaller sum is possible since both coordinates lie in $[0,1]$.
+ If $y$ ranges over $C$ then $1-y$ does too. The expression $x-y=x+(1-y)-1$ therefore fills $[0,2]$ shifted left by one. Every distance from 0 to 1 occurs between two members of a set of length zero.
]

= A graph that keeps its corners

Some fractals arise by adding smaller and smaller changes to a graph. Let $h(x)$ be the distance from $x$ to the nearest integer. For example, $h(0.2)=0.2$, $h(0.8)=0.2$ and $h(1.5)=0.5$. On each interval between consecutive integers the graph makes a tent.

== Stack the tents

On $0<=x<=1$ draw $h(x)$, then add $h(2x)/2$, then $h(4x)/4$. Each new row contains twice as many tents of half the height. To add the graphs, keep the same horizontal coordinate and add the vertical heights.

#plate[
  #panel(78, alt: "The first row has one tent, the second two and the third four. Their peak heights halve at each step. A vertical line at three eighths cuts each row.", {
    for n in range(3) {
      let y=20+24*n
      let m=calc.pow(2,n)
      seg((17,y),(115,y),c:muted,w:.62pt)
      trace(range(2*m+1).map(i=>(17+98*i/(2*m),y - 17*calc.rem(i,2)/m)),w:1.25pt)
      mark(2,y - 5,([first],[second],[third]).at(n))
      seg((53.75,y),(53.75,y - 18),c:rust,w:.66pt,dash:"dashed")
      point(53.75,y - 34*(if n==0 {.375} else if n==1 {.125} else {.125}))
    }
    mark(16,72,[0])
    mark(51,72,[$3\/8$])
    mark(114,72,[1])
  })
][The red dots lie over the same input, $3/8$. Their three heights are $3/8,1/8,1/8$. The sum at that input is $5/8$.]

Call the sum of the first $n$ rows $T_n (x)$. Row $j+1$ has the form $h(2^j x)/2^j$. The *Takagi function* $T(x)$ adds all the rows forever.

#worked[Know the exact value from three rows][
  At $x=3/8$ the fourth row uses $h(8x)=h(3)=0$. Doubling that input keeps giving integers, so every later row is zero too. Thus $T(3/8)=5/8$ exactly.

  At $x=1/3$, doubling makes the fractional parts alternate between $1/3$ and $2/3$. Each has distance $1/3$ to the nearest integer. Thus $T(1/3)=(1/3)(1+1/2+1/4+dots.c)=2/3$.
]

== How much can later rows change?

The first row reaches height $1/2$, the next $1/4$, and so on. After $n$ rows the missing height at every input is bounded by
$ 1/2^(n+1)+1/2^(n+2)+dots.c=1/2^n. $
The endless sum makes sense because its partial sums increase and stay bounded. Ten rows give an error at most $1/1024$ everywhere.

#plate[
  #panel(73, alt: "All three graphs reach one half at the middle. The later sums rise higher on both sides of this point. The nine-row curve has many small paired peaks.", {
    let p(x,y)=(10+104*x,61 - 79*y)
    let tent(u)=calc.abs(u - calc.round(u))
    let value(x,n)=range(n).map(k=>tent(calc.pow(2,k)*x)/calc.pow(2,k)).sum()
    seg(p(0,0),p(1.04,0),c:muted)
    seg(p(0,0),p(0,.75),c:muted)
    for (n,c,w) in ((1,rulecolor,1.1pt),(3,rust,.9pt),(9,accent,.86pt)) {
      let m=calc.pow(2,n)
      trace(range(m+1).map(i=>p(i/m,value(i/m,n))),c:c,w:w)
    }
    for x in (0,.25,.5,.75,1) {mark(8+104*x,65,str(x))}
    for v in (.25,.5) {mark(0,59 - 79*v,str(v))}
    mark(44,2,[nine rows],c:accent)
    mark(48,41,[three rows],c:rust)
  })
][The pale first tent, the sum of three rows and the sum of nine rows. Later rows add visible bends, but their total height is small.]

Each row has slope 1 or $-1$ between its corners. Moving horizontally by a distance $d$ changes one row by at most $d$ in height, even if we pass a corner. The first $n$ rows together change by at most $n d$. The missing tail at either point lies between zero and $2^(-n)$, so the difference in their tails is at most $2^(-n)$.

Thus $abs(T(x)-T(y))<=n abs(x-y)+2^(-n)$. Want a height difference below 0.01? Take $n=8$, then take $abs(x-y)<0.0007$. The bound is less than $0.0056+0.003907<0.01$. Any tolerance can be met by first shrinking the tail and then the horizontal gap. This is *continuity*.

#pagebreak(weak: true)
== Can the graph settle on a slope?

Choose an input $x$ and enclose it between consecutive multiples of $1/2^n$. Use a closed interval, choosing the one on the right at interior grid points. At 1 take the final interval. Each of the first $n$ rows is a straight segment across that interval, because all its corners fall on this grid. Later rows vanish at both endpoints.

#plate[
  #table(columns: 4, align:center,
    table.header([Input],[Interval],[Row slopes],[Chord slope]),
    [$1/3$],[$[0,1/2]$],[$+1$],[1],
    [$1/3$],[$[1/4,1/2]$],[$+1,-1$],[0],
    [$1/3$],[$[1/4,3/8]$],[$+1,-1,+1$],[1],
    [$1/3$],[$[5/16,3/8]$],[$+1,-1,+1,-1$],[0],
  )
][A chord joins two points of the graph. Its slope is the height difference divided by the horizontal gap. At $1/3$ these slopes keep alternating.]

Halving the interval around any $x$ preserves all the old row slopes and adds one new slope, either 1 or $-1$. The chord slopes change by exactly one each time. They cannot settle on a finite number.

If a graph had a finite tangent slope at $x$, the slopes from $x$ to nearby endpoints would approach it. If the two horizontal gaps are $a,b>0$ and their slopes are $u,v$, the vertical changes add. The slope across the whole interval is
$ (a u+b v)/(a+b)=a/(a+b) u+b/(a+b) v. $
This weighted average lies between $u$ and $v$ and must approach the same number. If $x$ is an endpoint we use the one adjoining chord. This proves that the continuous graph has no finite tangent slope anywhere.

#practice[
+ Find $T(1/2)$ and $T(1/4)$ exactly by listing the nonzero rows.
+ Show that $T(1-x)=T(x)$ for $0<=x<=1$. Use symmetry to find $T(5/8)$.
+ How many rows guarantee an error of at most $0.0001$ everywhere by the tail estimate?
+ At the input $x=0$, calculate the chord slope from 0 to $1/2^n$. Explain how the behavior differs from the example at $1/3$.
+ A chord spans horizontal gaps of 0.02 to the left of a point and 0.03 to its right. The slope on the left part is 4 and on the right part 5. Find the full chord slope and explain the weights.
][
+ At $1/2$ only $h(1/2)=1/2$ contributes. At $1/4$ the contributions are $1/4$ and $h(1/2)/2=1/4$. Both sums equal $1/2$.
+ For any integer $m$, distance to the nearest integer is unchanged by replacing $u$ by $m-u$. Apply this with $m=2^j$ to each row. Thus $T(5/8)=T(3/8)=5/8$.
+ We need $2^n>=10000$. The values $2^13=8192$ and $2^14=16384$ show that fourteen rows suffice.
+ Every one of the first $n$ tents rises at slope 1 on the interval from 0 to $1/2^n$. The later rows are zero at its ends. The slope is therefore $n$, growing without bound. At $1/3$ the slopes instead oscillate between 0 and 1.
+ The two vertical rises are $0.02(4)=0.08$ and $0.03(5)=0.15$. Divide their sum by 0.05 to obtain 4.6. The two weights are $0.02/0.05=0.4$ and $0.03/0.05=0.6$, giving $0.4(4)+0.6(5)=4.6$.
]

= One rule for a plane of starting dots

Imagine a plane covered in dots. Some move closer to the origin. Some repeat a cycle and some race away forever. Give each starting dot a color according to the fate of its journey. A single algebraic rule can produce an intricate boundary between the colors.

== A pair of coordinates as one number

Use a *complex number* $z=x+y i$ for a point $(x,y)$. The symbol $i$ follows the rule $i^2=-1$. The horizontal coordinate is the real part and the vertical coordinate is the imaginary part. Addition combines matching coordinates. To square the number, expand and use the rule for $i^2$,
$ (x+y i)^2=x^2-y^2+2x y i. $
For instance, $(2+i)^2=4+4i-1=3+4i$. Thus squaring moves the point $(2,1)$ to $(3,4)$.

#plate[
  #panel(64, alt: "On axes marked real and imaginary, two lines from zero reach (2, 1) and (3, 4). Squaring the first complex number gives the second.", {
    let p(x,y)=(32+10*x,50 - 10*y)
    for r in range(-1,6) {
      seg(p(r,-.5),p(r,4.4),c:rulecolor,w:.41pt)
      if r>0 {mark(31+10*r,54,str(r))}
    }
    for j in range(5) {
      seg(p(-1.2,j),p(5.3,j),c:rulecolor,w:.41pt)
      if j>0 {mark(15,48 - 10*j,str(j))}
    }
    seg(p(-1.3,0),p(5.5,0))
    seg(p(0,-.6),p(0,4.8))
    seg(p(0,0),p(2,1),c:accent,w:1.35pt)
    seg(p(0,0),p(3,4),c:rust,w:1.35pt)
    point(..p(2,1),c:accent)
    point(..p(3,4))
    mark(54,33,[$2+i$],c:accent)
    mark(67,4,[$3+4i$],c:rust)
    mark(2,1,[imaginary])
    mark(90,49,[real])
    mark(29,55,[0])
  })
][The first point has distance $sqrt(5)$ from zero. Its square has distance 5. These are distances measured along the two straight segments.]

The distance $abs(z)=sqrt(x^2+y^2)$ from zero is the *modulus*. Squaring a complex number squares its modulus. Check the algebra,
$ abs(z^2)^2=(x^2-y^2)^2+(2x y)^2=(x^2+y^2)^2. $
Taking the nonnegative square root gives $abs(z^2)=abs(z)^2$.

== Repeat the square

Pick a constant $c$ and repeat the rule $z_(n+1)=z_n^2+c$. The resulting journey from $z_0$ is its *orbit*. Call the orbit bounded if a single disk of finite radius centered at zero contains all its points. The set of starting points with bounded orbits is the *filled Julia set* for $c$. Its boundary is the *Julia set*.

A boundary point has both kinds of starting positions arbitrarily close to it. A tiny disk around that point, however small, contains a starting value in the filled set and another outside it.

#worked[An exact picture when $c=0$][
  The successive distances from zero are $r,r^2,r^4,r^8,dots.c$, where $r=abs(z_0)$. For $r<1$ they decrease to zero. For $r=1$ the distance stays one. For $r>1$ the distances grow beyond any bound. The filled set is the closed unit disk. The Julia set is the unit circle.
]

#plate[
  #panel(63, alt: "With repeated squaring the inner dot tends to the origin, the boundary dot stays on the unit circle and the outer dot escapes.", {
    let p(x,y)=(32+23*x,31 - 23*y)
    let pts=range(121).map(i=>p(calc.cos(3deg*i),calc.sin(3deg*i)))
    solid(pts,c:wash,outline:1.15pt+accent)
    seg(p(-1.22,0),p(1.36,0),c:muted,w:.55pt)
    seg(p(0,-1.25),p(0,1.25),c:muted,w:.55pt)
    for (x,y,c) in ((.4,.38,accent),(.8,.6,ink),(1.15,.82,rust)) {point(..p(x,y),c:c,r:1)}
    seg(p(.4,.38),(72,40),c:accent,w:.55pt)
    seg(p(.8,.6),(72,24),c:ink,w:.55pt)
    seg(p(1.15,.82),(72,8),c:rust,w:.55pt)
    mark(74,6,[escapes],c:rust)
    mark(74,22,[on the circle])
    mark(74,38,[tends to zero],c:accent)
  })
][For pure squaring, the distance test classifies the whole plane. A point on the boundary can have a bounded orbit.]

== How to certify escape

Adding $c$ after every square breaks the simple distance rule. But adding a vector of length $abs(c)$ can reduce distance from zero by at most that length. If $abs(c)<=2$ and $r=abs(z)>2$, the next distance is at least
$ r^2-2>r^2-r=r(r-1). $
Once the distance is $r>2$, every later step increases it by at least a factor of $r-1>1$, since the distances themselves increase. The orbit must escape to infinity. This is why a strict crossing of radius 2 can settle an infinite-time question.

#worked[Three starts for $c=-1$][
  Starting from 0 gives $0,-1,0,-1,dots.c$, a bounded cycle. Starting from 1 gives $1,0,-1,0,dots.c$, joining the cycle. Starting from $i$ gives $i,-2,3,8,dots.c$. The value $-2$ is exactly on the test circle. The next value 3 certifies escape.
]

#plate[
  #image("../art/fractals-julia.svg",width:84%,alt:"Nested escape-time contours for z squared minus one, with a large central lobe around zero flanked by two smaller lobes around minus one and one.")
][A sample of 660 by 440 starting points for $c=-1$, from $-1.8$ to $1.8$ horizontally and $-1.2$ to $1.2$ vertically. Pale regions escape quickly. Copper marks slower escapes. Dark teal means no escape detected through 60 steps.]

A verified crossing settles escape. The picture uses rounded calculations and a finite test, so the dark region may include slow escapes. A proof of boundedness can come from a cycle, a distance formula or a region that the orbit can never leave.

#practice[
+ Find $(1+2i)^2$ and its modulus. Compare with $abs(1+2i)^2$.
+ With $c=0$, classify the starting values $1/2+i/2$, $i$ and $1+i$. For $i$, list the first few terms.
+ For $c=-1$, show that $z_0=-i$ escapes. Why do $i$ and $-i$ have matching fates?
+ Put $p=(1+sqrt(5))/2$. Check $p^2-1=p$ and prove that every real $x$ in $[-p,p]$ has a bounded orbit for $c=-1$.
+ A student uses the rule “escape if the distance reaches 2.” Test it on $c=-2$ from $z_0=0$. Explain the correct inequality.
][
+ Expanding gives $1+4i-4=-3+4i$. Its modulus is $sqrt(9+16)=5$, which agrees with $(sqrt(1+4))^2=5$.
+ The moduli are $sqrt(1/2)$, 1 and $sqrt(2)$. Their fates are convergence to zero, remaining on the unit circle and escape. The middle orbit is $i,-1,1,1,dots.c$.
+ Both $i$ and $-i$ square to $-1$, so their next value is $-2$ and then 3. In general opposite starting points have the same square and hence the same future after one step.
+ Expansion gives $p^2=(3+sqrt(5))/2=p+1$. For $abs(x)<=p$ we have $-1<=x^2-1<=p^2-1=p$. Since $p>=1$, the whole interval maps inside itself. This bounds every later term.
+ The orbit is $0,-2,2,2,dots.c$, bounded forever. With $abs(c)<=2$ the sufficient escape condition is distance *greater* than 2.
]

= One starting dot and a plane of rules

In the Julia experiment the constant $c$ stayed fixed and we moved the starting point. Now fix the start at $z_0=0$. Each dot on the page supplies a different value of $c$. Repeat
$ z_(n+1)=z_n^2+c. $
The *Mandelbrot set* consists of the values of $c$ for which this particular orbit stays bounded forever.

#plate[
  #image("../art/fractals-mandelbrot.svg",width:90%,alt:"Parameter plane with a large heart-shaped region, a round region to its left and many smaller satellites.")
][A grid of 700 by 500 parameter values. The horizontal real part ranges from $-2.18$ to $0.90$. The vertical imaginary part ranges from $-1.10$ to $1.10$. Dark teal marks parameters with no escape observed in 100 steps.]

Locate zero on the real axis by the ranges in the caption. It lies inside the large central region. At $c=0$ every term is zero. The parameter $c=-1$ is also in the set, since its orbit alternates between 0 and $-1$. At $c=1$ the terms are $0,1,2,5,dots.c$ and escape is certain.

#pagebreak(weak: true)
== Why a circle of radius two is enough

When $abs(c)<=2$, we already know that an orbit crossing strictly outside radius 2 escapes. If $abs(c)>2$, the first value $z_1=c$ is outside. Write $R=abs(c)$. From any current distance $r>=R$ the next distance is at least
$ r^2-R>=r^2-r=r(r-1)>=r(R-1). $
The fixed factor $R-1$ exceeds one, forcing growth without bound. The same test therefore works across the full parameter plane for the starting point zero.

== A close look at a slow escape

For $c=a+b i$ start at $x=y=0$ and use the old pair to update both,
$ x_"new"=x^2-y^2+a, quad y_"new"=2x y+b. $
Check whether $x_"new"^2+y_"new"^2>4$. If so, mark the parameter as escaping. Otherwise continue until the chosen step limit.

#worked[Trace a dot near the edge][
  At $a=-0.75$ and $b=0.1$ the first point is $(-0.75,0.1)$. The next point has
  $ x=0.5625-0.01-0.75=-0.1975, $
  $ y=2(-0.75)(0.1)+0.1=-0.05. $
  Reusing the new $x$ in the second line would change the rule. With both old values, the distance is about 1.581 after 32 steps and 2.704 after 33. A 30-step test misses this escape.
]

#plate[
  #image("../art/fractals-inlet.svg",width:62%,alt:"An enlarged portion of the parameter plane showing a branching channel and repeated rounded shapes.")
][Real parts run from $-0.82$ to $-0.68$ and imaginary parts from $0.055$ to $0.16$. Of these 480 by 360 samples, dark teal points remain undecided at step 180.]

== Exactly which real numbers belong?

A picture suggests that an entire stretch of the real axis belongs to the set. We can settle the question algebraically. For real $c$, every iterate is real. Write it as $x_n$. Then
$ x_(n+1)-x_n=(x_n-1/2)^2+c-1/4. $
If $c>1/4$, every step increases by at least the positive amount $c-1/4$. This eventually sends $x_n$ past 2. If $c< -2$, the first step already certifies escape.

#worked[Trap every remaining real orbit][
  For $-2<=c<=1/4$, take the larger solution of $p=p^2+c$,
  $ p=(1+sqrt(1-4c))/2. $
  This gives $1/2<=p<=2$. For $-p<=x<=p$ the quantity $x^2+c$ lies between $c$ and $p^2+c=p$. Its lower bound also fits because
  $ c+p=(p-p^2)+p=p(2-p)>=0. $
  Thus the interval $[-p,p]$ maps into itself. It contains the starting point 0 and every later term. Thus the real parameters in the Mandelbrot set form exactly the interval $[-2,1/4]$.
]

#plate[
  #table(columns: 3,align:center,
    table.header([Real $c$],[At step 20],[First step above 2]),
    [0.26],[0.6022],[30],
    [0.251],[0.4684],[97],
    [0.2501],[0.4608],[312],
  )
][Each parameter in the table exceeds $1/4$. The proof predicts escape for all three. Near the threshold a short calculation can miss it.]

== Prove a whole patch belongs

One can prove membership for many complex parameters at once. If $abs(c)<=1/4$ and $abs(z)<=1/2$, the triangle inequality gives
$ abs(z^2+c)<=abs(z)^2+abs(c)<=1/4+1/4=1/2. $
Thus a disk of starting points stays trapped for every parameter in a smaller disk. In particular zero stays trapped. The entire disk $abs(c)<=1/4$ lies in the Mandelbrot set.

#pagebreak(weak: true)
#worked[Can rounding change an escape verdict?][
  Check the example $c=-0.75+0.1i$. Start at zero. At each step use both old coordinates, rounding only the two new results to 32 decimal places. Through step 32 the absolute values of both coordinates stay below 1.48. At step 33 the new vertical coordinate exceeds 2.59.

  Suppose the exact orbit stayed bounded. Its coordinates would stay between $-2$ and 2. Let $e$ bound both coordinate errors at a step up to 32. If $x,y$ are exact and $X,Y$ are rounded, then
  $ abs(X^2-x^2)=abs(X+x)abs(X-x)<=4e, $
  $ abs(X Y-x y)<=abs(X)abs(Y-y)+abs(y)abs(X-x)<=4e. $
  Both update formulas therefore give new errors at most $8e+10^(-32)$ including rounding. Starting from zero error, the bound at step 33 is
  $ (1+8+dots.c+8^32)10^(-32)<8^33 dot 10^(-32)<0.007. $
  The true vertical coordinate must exceed $2.59-0.007>2$, a contradiction. This dot escapes even after allowing for rounding.
]

#idea[Which plane are you looking at?][
  Write $K_c$ for the filled Julia set with parameter $c$. Then $c$ belongs to the Mandelbrot set exactly when $0$ belongs to $K_c$. For example, $-2$ belongs to the Mandelbrot set because $0,-2,2,2,dots.c$ stays bounded. A start at $i$ under that same rule goes straight to $-3$, so $i$ lies outside $K_(-2)$. The starting point and the parameter play different roles.
]

#practice[
+ For $c=i$, compute the orbit from zero until a value repeats. Does $i$ belong to the Mandelbrot set?
+ For $c=1+i$ find the first two iterates and decide membership.
+ Show that reflecting a parameter across the real axis reflects the whole orbit across that axis. What symmetry does this predict in a correctly calculated picture?
+ Find a trapping interval for $c=-3/4$ using the real-axis proof. Check the smallest and largest possible outputs on your interval.
+ Show that $c=1/4$ gives a bounded orbit while $c=0.25001$ must escape. Give an upper bound on the number of steps needed to exceed 2 for the second value using the minimum increase per step.
][
+ The orbit is $0,i,-1+i,-i,-1+i,dots.c$. The last two distinct values alternate thereafter, so the orbit stays bounded and $i$ belongs.
+ The first value is $1+i$ and the next is $(1+i)^2+1+i=1+3i$. Its squared modulus is 10, above 4, so the parameter is outside.
+ Replace $b$ by $-b$ in the coordinate update. If the two current pairs are $(x,y)$ and $(x,-y)$, the new real coordinates match and the new imaginary coordinates have opposite signs. They begin at zero, so induction proves the reflection at every step. Escape times are symmetric about the horizontal axis.
+ The larger root is $(1+sqrt(4))/2=3/2$. On $[-3/2,3/2]$ the minimum output is $-3/4$ at zero, and the maximum is $9/4-3/4=3/2$ at the endpoints. The interval stays invariant.
+ At $c=1/4$ take $p=1/2$, so $[-1/2,1/2]$ traps the orbit. At $0.25001$ the increase is at least $0.00001$ each time. After 200001 steps this lower bound puts the value strictly above 2. The actual escape can occur much earlier.
]

= Measure a pattern with limited detail

A designer supplies a square image of 243 dots. A label on the design gives the number 1.585 for its dimension. These are distinct points, so we know that at extremely small box sizes the count must stop growing. Can we find out which measurements support the label?

== Make a sample you can check

Use a square of side 32. Divide it into four equal smaller squares and discard the upper right. Repeat in each retained square for five rounds in all, ending with $3^5=243$ squares of side 1. Place a dot at the center of each. The dot positions alone form our data.

#plate[
  #panel(68, alt: "On the same triangular patch of dots, the aligned grid has 9 occupied boxes and the shifted grid has 15. The shifted boxes extend past the patch.", {
    let pts=((0,0),)
    for j in range(5) {
      let sub=()
      for (x,y) in pts {
        for (a,b) in ((0,0),(0,1),(1,0)) {sub.push((2*x+a,2*y+b))}
      }
      pts=sub
    }
    for j in range(2) {
      let x=9+62*j
      let y=9
      let k=1.38
      let s=8*k
      let r=4*j*k
      for (u,v) in pts {
        let a=calc.floor((u+.5)/8 - j*.5)
        let b=calc.floor((v+.5)/8 - j*.5)
        tile(x+a*s+r,y+(3 - b)*s - r,s,c:wash)
      }
      gridlines(x - r,y - r,4+j,4+j,s,c:muted)
      for (u,v) in pts {point(x+(u+.5)*k,y+(31.5 - v)*k,c:accent,r:.33)}
      if j==0 {mark(x+7,62,[aligned grid])}
      else {mark(x+7,62,[shifted grid])}
    }
  })
][Two grids of box width 8. The second is offset by 4 in both directions. The paper extends beyond the original square, so include all partially overlapping boxes.]

With the grid aligned to the original square, the first two cuts in the construction give exactly nine occupied boxes of side 8. Each contains 27 dots. The shifted grid counts 15 occupied boxes at that same size.

To reproduce the count without a picture, label the bottom left of the original square $(0,0)$. For box width $h$ and offset $t$ in both directions, a dot $(x,y)$ belongs to the box labeled
$ (floor((x-t)/h),floor((y-t)/h)). $
The floor of a number is the greatest integer no larger than it. Thus $floor(-0.2)=-1$. Count distinct label pairs. A box contributes once even if many dots lie inside it.

== Estimate an exponent across a range

Let $M_1,M_2$ be counts for sizes $h_1>h_2$. A power law $M(h)=C(1/h)^d$ with constant $C>0$ predicts
$ M_2/M_1=(h_1/h_2)^d. $
We can estimate the exponent without knowing $C$,
$ d_"estimate"=(log(M_2/M_1))/(log(h_1/h_2)). $

#plate[
  #table(columns: 4,align:center,
    table.header([Halvings $k$],[Box width $h$],[Aligned],[Shifted by $h/2$]),
    [0],[32],[1],[3],
    [1],[16],[3],[6],
    [2],[8],[9],[15],
    [3],[4],[27],[42],
    [4],[2],[81],[123],
    [5],[1],[243],[243],
    [6],[$1/2$],[243],[243],
    [7],[$1/4$],[243],[243],
  )
][The same points were used throughout. For each shifted count the offset is half that row’s box width. A dot exactly on a line belongs to the box to its right or above.]

#worked[One design, several estimates][
  From $h=8$ down to $h=2$, the aligned count rises from 9 to 81. The estimate is $(log 9)/(log 4) approx 1.585$. With the shifted grid the estimate is $(log(123/15))/(log 4) approx 1.518$.

  From $h=1$ to $h=1/4$, both counts stay fixed. That gives an estimate of zero. The first range detects the repeated design. The second resolves the individual data points.
]

#pagebreak(weak: true)
== Look for a straight stretch on a log plot

The box width is $32/2^k$. Under a power law each step in $k$ multiplies the count by $2^d$, so $log_2 M$ increases by $d$. Its slope against $k$ estimates the dimension.

#plate[
  #panel(69, alt: "The shifted count starts at 3 and the aligned count at 1. By step 5 both reach 243. Their base-two logarithms then stay just below 8.", {
    let p(k,v)=(11+14*k,57 - 5.7*v)
    seg(p(0,0),p(7.5,0))
    seg(p(0,0),p(0,9.2))
    for v in (0,2,4,6,8) {
      if v>0 {seg(p(0,v),p(7.1,v),c:rulecolor,dash:"dotted")}
      mark(4,55.5 - 5.7*v,str(v))
    }
    for j in range(8) {mark(10+14*j,60,str(j))}
    for (c,counts) in ((rust,(3,6,15,42,123,243,243,243)),(accent,(1,3,9,27,81,243,243,243))) {
      let pts=counts.enumerate().map(((j,m))=>p(j,calc.ln(m)/calc.ln(2)))
      trace(pts,c:c,w:1pt)
      for pt in pts {point(..pt,c:c,r:if c==rust {1.05} else {.73})}
    }
    mark(22,6,[$log_2 M$])
    mark(26,24,[shifted],c:rust)
    mark(57,41,[aligned],c:accent)
    mark(118,56,[$k$])
  })
][Each step to the right halves the box size. The aligned counts lie on a straight line through five halvings and then level off. The shifted counts approach the same plateau.]

When reporting a measurement, name the range of box sizes, the counting convention and the feature being counted. A useful description of these dots is that they follow the three-corner pattern from widths 32 down to 1 on the aligned grid. At finer scales the picture is a finite point sample. Giving both observations explains the label.

#practice[
+ Give the box label for $(3.5,9.5)$ with width 8, first aligned and then shifted by 4.
+ On the shifted grid find the exponent estimate between widths 4 and 2 and between widths 2 and 1. Which is closer to $log_2 3$?
+ Why can no two dots in this sample share a box of width 1 under the stated boundary rule, whatever the offset?
+ A second pattern has occupied counts 18, 54 and 162 for box widths 12, 6 and 3. Estimate its exponent. Find the next count predicted by continuing the same law to width 1.5.
+ A student uses only the first and last aligned counts in the table. Find the resulting estimate. Why does it miss both of the simple slopes in the plot?
][
+ For the aligned grid the floors of $3.5/8$ and $9.5/8$ are 0 and 1. For the shifted grid the floors of $-0.5/8$ and $5.5/8$ are $-1$ and 0, giving $(-1,0)$.
+ The estimates are $log_2(123/42) approx 1.550$ and $log_2(243/123) approx 0.982$. The first is closer to 1.585.
+ Distinct centers differ by at least 1 in some coordinate. An interval of width 1 that excludes one endpoint cannot contain both values.
+ Each halving triples the count, giving $log_2 3 approx 1.585$. A further halving predicts $162 dot 3=486$ occupied boxes if that range continues to follow the law.
+ The estimate $(log_2 243)/7 approx 1.132$ averages five rises of $log_2 3$ and two zero rises. It falls between the two actual slopes.
]

= Design a patterned screen

A model theater needs a dark pattern on a clear square screen. Backlighting makes the uncovered area glow. Two designs use the same number of opaque squares at the same scale. Will they need the same length of trim around their edges?

== Two candidates

Start with a solid square of side 243 millimeters. Cut it into a three-by-three grid. Design P keeps the center square and the four squares sharing its sides. Design X keeps the center square and the four corners. Repeat the chosen rule inside every retained square for a whole number of stages. Stage zero is the uncut square.

#plate[
  #panel(98, alt: "At stages 1, 2 and 4 the top pattern repeats a plus sign. The bottom one repeats an X. Each starts with the center square and four other squares in a three by three grid.", {
    let plus=((0,1),(1,0),(1,1),(1,2),(2,1))
    let cross=((0,0),(0,2),(2,0),(2,2),(1,1))
    for (j,rule) in ((0,plus),(1,cross)) {
      let y=2+47*j
      for (k,n) in ((0,1),(1,2),(2,4)) {
        let x=11+39*k
        digit-tiles(x,y,33,n,rule,c:if j==0 {accent} else {rust})
        tile(x,y,33,c:none,outline:.55pt+muted)
        if n==1 {gridlines(x,y,3,3,11,c:muted)}
        if j==1 {mark(x+8,y+37,[stage #n])}
      }
      mark(1,y+14,if j==0 {[P]} else {[X]})
    }
  })
][A retained square is opaque. The rest transmits light. Count how many full sides are shared by neighboring opaque squares in each first stage.]

Each small square must have side at least 3 millimeters. The opaque area must be from 5000 to 7000 square millimeters, inclusive. At most 4000 millimeters of exposed edges are allowed. Every opaque square must link to every other by a chain of shared sides. Corners alone do not count.

== Count trim without tracing the outline

Every small square with side $h$ contributes four sides. Shared sides lie inside the opaque material. Counting four sides for each square includes a shared side twice, so remove both copies. If $N$ is the square count and $E$ is the number of side-sharing pairs, the exposed length is
$ P_"edge"=(4N-2E)h. $
The outer edge of the sheet counts wherever it borders opaque material. The same rule counts the edges around every gap.

#worked[Check the count on a different stamp][
  Arrange six squares of side 4 millimeters in a two-by-three rectangle. There are two shared sides in each of two rows and one in each of three columns. Thus $E=7$. The formula gives $(4 dot 6-2 dot 7)4=40$ millimeters. A direct check on the 8-by-12 rectangle gives $2(8+12)=40$.
]

#plate[
  #panel(52, alt: "Six squares form two rows of three. Four shared sides run vertically and three run horizontally. Only the edges of the outside rectangle are trimmed.", {
    gridlines(8,8,3,2,17,c:muted)
    for x in (25,42) {
      for y in (8,25) {seg((x,y+1),(x,y+16),c:rust,w:1.8pt)}
    }
    for x in (8,25,42) {seg((x+1,25),(x+16,25),c:rust,w:1.8pt)}
    trace(((8,8),(59,8),(59,42),(8,42),(8,8)),c:accent,w:1.5pt)
    mark(68,10,[outside edge],c:accent)
    mark(68,23,[seven shared sides],c:rust)
    mark(68,38,[six opaque squares])
  })
][The red interior joins have no trim. Counting the separate boundaries of six loose squares would overestimate the length.]

== Inspect one join at higher magnification

At stage one of P, the center square touches four neighbors along sides. Zoom in on one of those contacts after further stages. How many of the smallest squares touch across the old join?

#plate[
  #panel(50, alt: "Two plus signs meet along a vertical edge one third as high as each sign. After the next cut the two groups touch along just the middle third of that edge.", {
    let keep=((0,1),(1,0),(1,1),(1,2),(2,1))
    for n in range(2) {
      let x=3+61*n
      for k in range(2) {
        digit-tiles(x+27*k,6,27,n+1,keep)
        tile(x+27*k,6,27,c:none,outline:.52pt+muted)
      }
      let h=27/calc.pow(3,n+1)
      seg((x+27,19.5 - h/2),(x+27,19.5+h/2),c:rust,w:2.4pt)
      mark(x+6,39,if n==0 {[one more cut]} else {[two more cuts]})
    }
  })
][Two neighboring pieces of P. The red bar marks the shared edge between them. Each further cut shortens that edge while keeping it centered.]

On each outer side of the stage-one P pattern, a single square touches the middle third. Repeating the rule leaves a single smallest square centered on that outer side at every depth. Use that fact to count joins across large pieces as well as those inside them.

#practice[
+ For each design, find the number $N_n$ of opaque squares, their common side $h_n$ and total area $A_n$ at stage $n$. Which stages meet both the minimum side and area requirements?
+ For P let $E_n$ count side-sharing pairs of smallest squares at stage $n$. Explain why $E_0=0$ and $E_(n+1)=5E_n+4$. Use this to prove $E_n=5^n-1$.
+ Prove that P has a connected chain of side contacts at every finite stage. How many side contacts occur in X? Explain what happens across the boundaries of its five large copies.
+ Find the trim length for both designs at the stage selected in question 1. Recommend a design that meets all four conditions.
+ For the recommended design, calculate the percentage of light-transmitting area to the nearest tenth of a percent. Would one more cutting stage improve that percentage? Which conditions would it break?
+ Find the similarity dimensions of the two infinite designs. Prove that each equals its box-counting dimension. As a hint, consider the centers of retained squares. Can the dimension alone settle the choice between P and X?
][
+ Each stage keeps five copies at one third the side. Hence $N_n=5^n$, $h_n=243/3^n$ and $A_n=243^2(5/9)^n$. To have $h_n>=3$, we need $n<=4$. At stage three the area is $125 dot 9^2=10125$. At stage four it is $625 dot 3^2=5625$. The area decreases at every step, so only stage four meets both requirements.
+ One square gives $E_0=0$. Five copies have $5E_n$ internal joins. Four pairs of copies meet, each with one centered join. Thus $E_(n+1)=5E_n+4$. The formula $5^n-1$ starts at zero and satisfies the recurrence since $5(5^n-1)+4=5^(n+1)-1$. Induction proves it.
+ P starts connected. Each outer copy joins the center by one side contact. If each copy is connected inside, these joins connect the whole, proving the claim by induction. X copies only meet at corners or stay separated. Smaller pieces cannot share sides across a corner. This holds at every scale, so X has zero joins.
+ At stage four, $N=625$ and $h=3$. Design P has $E=624$, so its trim length is $(2500-1248)3=3756$ millimeters. X needs $2500 dot 3=7500$ millimeters. Choose P at stage four. It meets the side and area conditions, stays below 4000 millimeters of trim and has a connected network.
+ The clear fraction is $1-5625/243^2 approx 0.90474$, about 90.5 percent. Another stage increases this fraction, but $h_5=1$ and $A_5=3125$ both fall below the allowed minima. Its trim is $(2 dot 3125+2)1=6252$ millimeters, also too long. Side connectivity survives.
+ Both similarity dimensions are $(log 5)/(log 3) approx 1.465$. Normalize the sheet to unit side. The $5^n$ squares of side $3^(-n)$ cover the limiting pattern. Both rules preserve each center. A closed, axis-aligned square of this size can cover at most four such centers, since at most two center coordinates fit in each direction. Thus $5^n/4<=N(3^(-n))<=5^n$ for the minimum cover count. Between scales the bounds are $5^n/4$ and $5^(n+1)$. In the log ratio the constant factor has vanishing effect. Both limits equal $(log 5)/(log 3)$, though trim and connectivity differ.
]
