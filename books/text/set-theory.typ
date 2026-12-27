#import "../press.typ": *
#show: course.with("set-theory", 13, 17, [A club of eight offers two workshops. Why might adding the two group sizes give the wrong head count?])
#start[Count, multiply and read simple equations. Be ready to explain why a claim works for any object and to look for a case in which it fails.][Use sets to describe choices, prove identities, count overlapping groups, and connect relations and functions to the idea of matching.]
#import "../harbor.typ": graphic

#let venn(a:false,b:false,both:false,out:false,entries:true) = {
  let shade(on) = if on {"#a4dacf"}else{"#ffffff"}
  let label(x,y,t,em:false) = ("<text x='"+str(x)+"' y='"+str(y)+"' text-anchor='middle' font-family='DM Sans 9pt' font-size='14' stroke='none' fill='"+(if em{"#994421"}else{"#153541"})+"'>"+t+"</text>")
  let lens = "M146 36A60 60 0 0 1 146 132A60 60 0 0 1 146 36Z"
  let frames = ("<rect x='3' y='3' width='298' height='162' fill='"+shade(out)+"' stroke='#91a9ac'/>"+
    "<circle cx='110' cy='84' r='60' fill='"+shade(a)+"'/>"+
    "<circle cx='182' cy='84' r='60' fill='"+shade(b)+"'/>"+
    "<path d='"+lens+"' fill='"+shade(both)+"'/>"+
    label(65,32,"A",em:true)+label(228,32,"B",em:true)+label(285,23,"U",em:true))
  let marks = if entries {label(85,71,"1")+label(94,111,"7")+label(146,74,"2")+label(146,107,"4")+label(197,69,"3")+label(210,107,"6")+label(270,68,"5")+label(35,140,"8")}else{""}
  let state = (" Shaded areas "+(if a{"left only "}else{""})+(if b{"right only "}else{""})+(if both{"overlap "}else{""})+(if out{"outside"}else{""}))
  graphic(304,168,frames+marks,"Two overlapping sets. A alone has 1, 7. Both have 2, 4. B alone has 3, 6. Outside are 5, 8."+state,width:71%)
}

= The attendance puzzle

The kite club has eight members. Instead of writing names, the club gives each person one number from 1 to 8. A sign-up sheet records these messages in order.

#plate[
 #table(columns:2,align:left, [Workshop],[Messages],
 [Frame building],[7, 1, 2, 4, 1],
 [Sail painting],[4, 6, 3, 2])
][A second message from a member means “count me in” again. Nobody cancels.]

How many different people need a seat at frame building? How many need a club badge if each person attending either workshop gets one? Make your own list first.

#worked[From a record to a set][
  For frames, member 1 sent the same request twice. There are four different people. Put a pair of braces around the member numbers and call the result $A$.
  $ A = {1,2,4,7}, quad B = {2,3,4,6}. $
  The letter $B$ names the painting group. For badges, go through the second group and add only the people missing from the first. These are 3 and 6. Six members get badges.
]

A *set* specifies which objects belong to it. Those objects are its *elements* or *members*. The symbol $∈$ reads “is an element of.” We have $7 ∈ A$ and $7 ∉ B$. We write $|A|$ for the number of elements in a finite set, its *cardinality*. Here $|A|=4$.

#pagebreak(weak:true)
== What a set remembers

Two sets are equal exactly when they have the same elements. The lists ${7,1,2,4}$ and ${4,2,7,1,1}$ describe one set. The order and the extra appearance of 1 leave membership unchanged.

This choice matters. A set of people answers “who came?” A list of arrivals answers “who came first?” For an order of drinks we may need a *multiset*, in which a repeated choice carries a count. A mathematical description earns its place by keeping the information our question needs.

#idea[Equality by membership][
  To disprove that two sets are equal, find an object in just one. Equal sizes by themselves leave that possibility open. Both workshops have four people, yet member 7 separates the groups.
]

#practice[
+ Write the set of different letters in the word “level.” What is its size?
+ For the two workshop lists, decide the truth of $4 ∈ A$, $6 ∉ B$, $2 ∈ B$ and $8 ∈ A$.
+ Two routes visit stops 1, 4, 5, 1 and 1, 5, 4, 1. What does the set of stops tell you? What does it lose?
+ A volunteer adds the two group sizes to get eight badges. Show how to correct the count by naming each person counted twice.
][
+ The set is ${l,e,v}$. The second e and l were already included. There are three letters.
+ The values are true, false, true, false. Four is a frame builder, six is a painter, two is a painter and eight signed up for neither.
+ Both give ${1,4,5}$. The set tells us all the stops visited. It loses their order and the return to stop 1.
+ Members 2 and 4 are in both groups. Each needs one badge, so take away one extra count for each. This gives $4+4-2=6$.
]

= A test instead of a list

Imagine the club adds a thousand new numbers. Writing long lists will get tiresome. A rule that decides membership can describe a set even when a complete list would be impossible to finish.

For the original puzzle our *universal set* is the collection of objects under consideration, $U={1,2,3,4,5,6,7,8}$. Consider
$ E = {x ∈ U mid(|) x "is even"}. $
Read the vertical bar as “such that.” In *set-builder notation* the part on the left of the bar supplies candidates. The part on the right is the test that keeps or rejects each one.

#plate[
 #table(columns:9,
 [Candidate],[1],[2],[3],[4],[5],[6],[7],[8],
 [Even?],[No],[Yes],[No],[Yes],[No],[Yes],[No],[Yes])
][Each input has one decision. The accepted candidates give the roster of $E$.]

#worked[Combine tests][
  Let $D={x ∈ U mid(|) x "is even and" x < 7}$. The even candidates are 2, 4, 6, 8. The last test rejects 8, leaving $D={2,4,6}$. Reversing the order of these two tests gives the same final membership.
]

Here the domain protects us from an easy mistake. Zero and negative even numbers also satisfy the words “even and less than seven.” Neither belongs to $U$.

#pagebreak(weak:true)
== What if the test never passes?

There is no member of $U$ larger than ten. The result of this filter is the *empty set*, written $∅$. All empty sets have exactly the same members, since there are none to distinguish them.

A set may itself be an element. An empty box has no contents. A box containing one empty box has one item inside. Braces provide a precise way to keep track of these levels.

#plate[
 #table(columns:3,[Set],[What is inside?],[Size],
 [$∅$],[Nothing],[0],
 [${0}$],[The number zero],[1],
 [${∅}$],[The empty set],[1],
 [${∅,{∅}}$],[Two different sets],[2])
][Read just inside the outermost braces. In this course we treat numbers as ordinary number labels.]

#practice[
+ List ${x ∈ U mid(|) x^2 < 20}$. Where does the test first fail as you count upward?
+ Describe ${3,6}$ with a divisibility test on $U$. What would happen on a domain that also included 9?
+ Find the elements and size of ${x ∈ U mid(|) x+1=x}$.
+ For $T={1,{2},∅}$, test $2 ∈ T$, ${2} ∈ T$ and $∅ ∈ T$. Give $|T|$.
][
+ The first four squares are 1, 4, 9 and 16. The square of 5 is 25 and the remaining squares are larger. The set is ${1,2,3,4}$.
+ Use “$x$ is a multiple of three.” Adding 9 to the domain adds 9 to the answer because $9=3·3$.
+ Adding one increases each candidate, so no candidate works. The set is $∅$ and its size is zero.
+ At the outer level we see 1, the set containing 2 and the empty set. The tests are false, true, true. The size is three.
]

= Sets inside sets

Let $T={2,4}$ be a pair of people assigned to prepare the workshop. Every member of $T$ also belongs to $A={1,2,4,7}$. We express the relationship as $T ⊆ A$ and call $T$ a *subset* of $A$.

#plate[
 #graphic(320,145,"<rect x='7' y='5' width='306' height='134' rx='32' fill='#edf5f3'/><ellipse cx='115' cy='79' rx='77' ry='42' fill='#a4dacf'/><g fill='#173642' font-family='DM Sans 9pt' font-size='17' stroke='none'><text x='44' y='28'>A</text><text x='111' y='59'>T</text><text x='83' y='93'>2</text><text x='136' y='93'>4</text><text x='244' y='57'>1</text><text x='218' y='107'>7</text></g>","The region T lies inside A. Two and four are in both, while one and seven are outside T.",width:74%)
][The outline of $T$ encloses numbers already inside the outline of $A$.]

There are two different questions to ask about a set. “Is $T$ one of the objects on the roster of $A$?” asks about membership. The roster contains four numbers. “Does every element of $T$ belong to $A$?” asks about inclusion. Our pair answers no to the first question and yes to the second.

#idea[One test for every candidate][
  $T ⊆ A$ means “for every $x$, if $x ∈ T$ then $x ∈ A$.” To disprove it, exhibit one $x ∈ T$ outside $A$. To prove it, take an arbitrary $x ∈ T$ and give a reason that puts it in $A$.
]

#pagebreak(weak:true)
== Two useful boundary cases

Every set is a subset of itself. Also $∅ ⊆ A$ for every set $A$. A failure would require an element of the empty set, which does not exist. We say $T$ is a *proper subset* of $A$ if $T ⊆ A$ and $T ≠ A$. Our example is proper because $1 ∈ A$ and $1 ∉ T$.

#worked[Prove that inclusion chains join][
  Suppose $C ⊆ D$ and $D ⊆ E$. Choose any $x ∈ C$. The first inclusion puts $x$ in $D$. The second puts that same object in $E$. This accounts for every possible $x ∈ C$, so $C ⊆ E$. This property is called transitivity.
]

For equality, try two inclusions. If $C ⊆ D$, nothing in $C$ is missing from $D$. If $D ⊆ C$ as well, neither side has an extra member. Equality follows from the test in Lesson 1.

#practice[
+ Which are subsets of $A={1,2,4,7}$? Try $∅$, ${7}$, ${4,6}$ and $A$. Which are proper?
+ Give a set $X$ for which both $∅ ∈ X$ and $∅ ⊆ X$ hold. Find one where only the second holds.
+ Let $P={x ∈ U mid(|) 2 < x < 6}$ and $Q={3,4,5}$. Prove $P=Q$ by two inclusions.
+ Is membership transitive? Test $7 ∈ {7}$ and ${7} ∈ {{7}}$. What would transitivity demand?
][
+ The empty set, ${7}$ and $A$ are subsets. The first two are proper since 1 is missing. Six excludes ${4,6}$. The full set equals itself.
+ Take $X={∅}$ for both. Take $X=∅$ for the second alone. The empty set has no members, while its own subset condition holds.
+ The only integers of $U$ strictly between 2 and 6 are 3, 4, 5. Thus $P ⊆ Q$. Each of the three listed numbers belongs to $U$ and satisfies the inequalities, so $Q ⊆ P$.
+ Both given memberships hold. Transitivity would demand $7 ∈ {{7}}$. The only member of this last set is ${7}$, so the demand fails.
]

= Two circles, four regions

A *Venn diagram* gives a place to each possible combination of two answers. Our workshop universe is still $U={1,…,8}$. The left circle encloses frame builders $A$ and the right one sail painters $B$. Find the position of each member before reading the shaded region.

#plate[#venn(both:true)][The intersection $A ∩ B$ contains everyone who signed up for both.]

The *intersection* asks for two yes answers. In symbols, $x ∈ A ∩ B$ means $x ∈ A$ and $x ∈ B$. Here $A ∩ B={2,4}$. If two sets have empty intersection we call them *disjoint*.

#plate[#venn(a:true,b:true,both:true)][The union $A ∪ B$ contains everyone who signed up for at least one.]

The *union* accepts either answer, including both. We have $A ∪ B={1,2,3,4,6,7}$. The central region belongs to the union just once.

#pagebreak(weak:true)
== What remains?

#plate[#venn(a:true)][The difference $A ∖ B$ selects the frame builders who did not choose painting.]

The *difference* $A ∖ B$ keeps the members of $A$ outside $B$. Order matters. We have $A ∖ B={1,7}$ but $B ∖ A={3,6}$. The *complement* of $A$, written $A^c$, is $U ∖ A$. Its meaning depends on the universe.

#worked[Exactly one workshop][
  Select the two outer pieces $(A ∖ B) ∪ (B ∖ A)$. Together they give ${1,3,6,7}$. This operation is called *symmetric difference*. Another way to build it is to take the whole union and remove the intersection.
]

#practice[
+ List $A^c$, $B^c$ and $(A ∪ B)^c$ using the eight club numbers.
+ Name the operation that finds painters who need a frame-building lesson. Assume only those already in $A$ have arranged one.
+ Set $L={1,3,5,7}$ and $E={2,4,6,8}$. Find their intersection and union. Are they disjoint?
+ Member 9 joins the club but neither workshop. Which of $A ∩ B$, $A ∪ B$, $A ∖ B$ and $A^c$ changes?
][
+ The numbers outside frames are ${3,5,6,8}$, and those outside painting are ${1,5,7,8}$. The members outside both circles are ${5,8}$.
+ Take $B ∖ A$. Begin with painters and remove 2 and 4 to leave ${3,6}$.
+ No number here is both odd and even. The intersection is empty, so the sets are disjoint. Every member belongs to one of them, so the union is $U$.
+ Only $A^c$ gains 9. The three operations using just $A$ and $B$ see exactly the same two inputs as before.
]

= A proof that fits every diagram

The shaded area below is outside both $A$ and $B$. Describe it by first drawing a union, then taking a complement. Now describe it by first taking two complements, then intersecting.

#plate[#venn(out:true)][The two descriptions pick exactly members 5 and 8 in this example.]

Could the same identity fail for other lists? Name any universe $U$ and any subsets $A,B$. Choose one arbitrary $x$ in $U$. Follow its membership through both descriptions.

#worked[De Morgan’s first law][
  If $x ∈ (A ∪ B)^c$, then $x$ belongs to neither $A$ nor $B$. It therefore belongs to both $A^c$ and $B^c$. This proves the first inclusion.

  Conversely, if $x ∈ A^c ∩ B^c$, it lies outside $A$ and outside $B$. It cannot be in their union. Thus it belongs to $(A ∪ B)^c$. This proves the reverse inclusion. Together the two give
  $ (A ∪ B)^c = A^c ∩ B^c. $
]

A diagram helped us guess the identity. The argument uses just the meanings of union, intersection and complement, so it also works for sets too large to list.

#pagebreak(weak:true)
== A table with every possibility

Write 1 when $x$ belongs and 0 when it does not. Inside any universe, every possible element must have one of the following four pairs of answers. Some rows may never occur for particular sets.

#plate[
 #table(columns:5,[$A$],[$B$],[$A ∩ B$],[$(A ∩ B)^c$],[$A^c ∪ B^c$],
 [1],[1],[1],[0],[0],
 [1],[0],[0],[1],[1],
 [0],[1],[0],[1],[1],
 [0],[0],[0],[1],[1])
][The final two columns agree in every row. This is De Morgan’s second law.]

A third set would give eight possible rows, since each old row splits in two. Often words require less work. Membership in $A ∩ (B ∪ C)$ means that the object is in $A$ and also in at least one of $B,C$. Pairing the requirement on $A$ with each option gives the distributive law
$ A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C). $

#practice[
+ Prove $A ∖ B=A ∩ B^c$ by following one element.
+ Why does $A ∪ (A ∩ B)=A$ even when $B$ is huge?
+ A student proposes $(A ∪ B)^c=A^c ∪ B^c$. Give a counterexample on a one-element universe.
+ Show $A ⊆ B$ exactly when $A ∩ B=A$. Prove both directions.
][
+ A member of the difference lies in $A$ and outside $B$. This says exactly that it is in $A$ and in $B^c$. Both descriptions therefore accept the same elements.
+ Every member of the intersection is already in $A$. Taking the union adds nothing and leaves all of $A$ present.
+ Let $U=A={1}$ and $B=∅$. The left side is empty. On the right $B^c={1}$, so the union contains 1. An element in only one original set exposes the error.
+ If $A ⊆ B$, every member of $A$ passes both tests and the intersection holds only such members. Conversely, if $A=A ∩ B$, each member of $A$ is in the intersection, hence in $B$.
]

= Count overlaps without guessing

A festival has 42 volunteers. Of those, 25 cut paper, 21 assemble frames and 9 do both. We need a count even though we cannot see the lists.

#plate[
 #table(columns:3,align:left,[Region],[Calculation],[Count],
 [Paper only],[$25-9$],[16],
 [Both],[Given],[9],
 [Frames only],[$21-9$],[12],
 [Neither],[$42-16-9-12$],[5])
][Begin with the overlap. The four counts describe disjoint regions, so they add to 42.]

For any two finite sets, adding the two sizes counts every member of their union either once or twice. The ones counted twice are exactly those in the intersection. Subtract one copy of that region.
$ |A ∪ B| = |A|+|B|-|A ∩ B|. $

#worked[When the overlap is missing][
  We know 25 and 21 people volunteered for the two tasks, but suppose the count of nine is lost. At most 42 people are available. So
  $ 46-|A ∩ B| ≤ 42. $
  At least four people must work on both tasks. At most 21 can, because the smaller list contains only 21 people. Both extremes fit. With four in both groups, the union has 42 members. With all 21 frame builders also cutting paper, the union has 25, leaving 17 on other duties.
]

#pagebreak(weak:true)
== Add a third task

With three sets, begin by adding all three sizes. Subtract the sizes of the three pairwise intersections, including anyone who did all three tasks. What happened to a volunteer in all three sets?

#plate[
 #table(columns:4,[Tasks joined],[First count],[After pairs],[Final],
 [1],[1],[$1-0=1$],[1],
 [2],[2],[$2-1=1$],[1],
 [3],[3],[$3-3=0$],[$0+1=1$])
][The last row needs one copy restored. Everyone outside the union contributes zero throughout.]

This gives *inclusion–exclusion* for three finite sets. Group the pair terms to keep track of their signs.
$ |A ∪ B ∪ C| &= |A|+|B|+|C| \
 &quad - (|A ∩ B|+|B ∩ C|+|A ∩ C|) \
 &quad + |A ∩ B ∩ C|. $

#practice[
+ In the festival example, how many volunteers did exactly one of the two tasks? Check by two methods.
+ Of 30 visitors, 19 buy a ticket and 17 buy a map. At least how many buy both? Construct counts that meet the bound.
+ Three groups have sizes 15, 12 and 10. The three pairwise intersections have sizes 5, 4 and 3. Two people belong to all three. How many are in the union?
+ Suppose three reports give $|A|=8$, $|B|=11$ and $|A ∪ B|=9$. Which test exposes a mistake?
][
+ Add the single-task counts $16+12=28$. Or take the 37 in the union and remove the 9 in both, again giving 28.
+ The two counts add to 36, so there must be at least six repeated visitors. With six in both, thirteen ticket-only and eleven map-only, the total is 30. The lower bound can be attained.
+ Add the sizes to get 37. Subtract $5+4+3=12$ to get 25, then restore the two counted three times and removed three times. The answer is 27.
+ Since $B ⊆ A ∪ B$, its size cannot exceed the union’s. Equivalently, the formula would require ten in both, more than the eight available in $A$.
]

= The set of all choices

A kite can have any selection of three decorations. Call them ribbon $r$, bell $b$ and star $s$. A plain kite is allowed. How can we count the options and be sure that we missed none?

Let $D={r,b,s}$. Every design is a subset of $D$. We can put these subsets into a new set, the *power set* $cal(P)(D)={T mid(|) T ⊆ D}$.

#plate[
 #table(columns:4,[$r$],[$b$],[$s$],[Subset],
 [0],[0],[0],[$∅$],
 [0],[0],[1],[${s}$],
 [0],[1],[0],[${b}$],
 [0],[1],[1],[${b,s}$],
 [1],[0],[0],[${r}$],
 [1],[0],[1],[${r,s}$],
 [1],[1],[0],[${r,b}$],
 [1],[1],[1],[${r,b,s}$])
][The first three columns ask “include it?” Each complete row determines one subset and each subset has one row.]

For a set of $n$ elements we have $n$ yes-or-no decisions. Each additional decision doubles the number of possible answer strings. The number of subsets is therefore $2^n$. This argument also gives $2^0=1$. There is one possible choice when no decorations are offered, namely the empty selection.

#pagebreak(weak:true)
== How many choices contain a ribbon?

#worked[Fix some decisions first][
  Reserve the first position for a 1. The remaining two positions are free to vary. They give $2·2=4$ possibilities. Pair each ribbon design with the same selection minus its ribbon. These four pairs show that exactly half the designs contain the ribbon.
]

#plate[
  #image("../art/set-theory-ribbons.svg", width: 86%, alt: "The empty set matches {r}, {b} matches {r,b}, {s} matches {r,s} and {b,s} matches {r,b,s}.")
][Read down to add a ribbon. Read up to remove one. Neither direction changes the bell or the star.]

The result $D ∈ cal(P)(D)$ may feel unusual. Check the definition. Being an element of the power set requires being a subset of $D$, and $D ⊆ D$. A single decoration $r$ is a different kind of object. The subset ${r}$ does belong to $cal(P)(D)$.

#idea[Watch the layers][
  $∅$ has no elements. Its power set ${∅}$ has one. The power set of that set contains $∅$ and ${∅}$, so its size is two. The next size is four.
]

#practice[
+ List $cal(P)({p,q})$ using braces around each nonempty subset.
+ For five decorations, how many selections are possible if a ribbon is required and a bell is forbidden?
+ Count nonempty proper subsets of a set with four members. Explain which choices you removed.
+ Prove $cal(P)(A) ⊆ cal(P)(B)$ if and only if $A ⊆ B$. In one direction it helps to ask where $A$ itself belongs.
][
+ $cal(P)({p,q})={∅,{p},{q},{p,q}}$. The four possibilities include neither, each alone and both.
+ Two decisions are fixed. Three remain free, so $2^3=8$ selections work.
+ There are $2^4=16$ subsets. Remove the empty set and the entire four-member set. Fourteen remain.
+ If $A ⊆ B$, every subset of $A$ is a subset of $B$ by transitivity. This gives the inclusion of power sets. Conversely, $A ∈ cal(P)(A)$, so the proposed inclusion places $A$ in $cal(P)(B)$. That means $A ⊆ B$.
]

= Ordered pairs and grids

A fabric order specifies one color for the front and one for the back. A red front with a blue back differs from a blue front with a red back. The set ${r,b}$ forgets which face gets red. Write an *ordered pair* $(r,b)$ to preserve the roles.

Two ordered pairs are equal when their first coordinates agree and their second coordinates agree. In particular, $(x,x)$ is a perfectly good pair. Both faces can be the same color.

#plate[
 #table(columns:4,[Front ↓ Back →],[Red],[Blue],[Gold],
 [Red],[$(r,r)$],[$(r,b)$],[$(r,g)$],
 [Blue],[$(b,r)$],[$(b,b)$],[$(b,g)$])
][There are two front colors and three back colors. Each cell gives one possible order.]

For sets $A,B$, the *Cartesian product* is
$ A × B = {(a,b) mid(|) a ∈ A "and" b ∈ B}. $
Our example has $A={r,b}$ and $B={r,b,g}$. Each of the two rows contains three choices. For finite sets this gives $|A × B|=|A|·|B|$.

#worked[When a choice is missing][
  If the back supplier has no colors, there is no pair to fill an order, even if the front has many choices. Thus $A × ∅=∅$. A complete pair needs both entries.
]

#pagebreak(weak:true)
== Select some cells

Suppose the festival wants different colors on the two faces. Remove $(r,r)$ and $(b,b)$. Four orders remain. A rule that accepts some pairs and rejects others defines a *relation* from $A$ to $B$, a subset of $A × B$.

#plate[
 #table(columns:4,[Allowed?],[$r$],[$b$],[$g$],
 [$r$],[—],[Yes],[Yes],
 [$b$],[Yes],[—],[Yes])
][The first coordinate chooses a row, the second chooses a column. The marked cells describe the relation completely.]

We can reverse a relation by reversing every pair. The new relation goes from $B$ to $A$. Taking a table into its mirror across the main diagonal swaps rows with columns. Apply this twice and every original pair comes back.

#plate[
  #image("../art/set-theory-transpose.svg", width: 91%, alt: "The marked pairs in the rows for red and blue transpose into rows for red, blue and gold. The pair (blue, gold) becomes (gold, blue).")
][Follow the ring from row $b$, column $g$ to row $g$, column $b$. Each mark belongs to an allowed pair.]

#practice[
+ Let $A={1,2}$ and $B={3,4}$. List $A × B$. Does $(3,1)$ belong to it? Where does it belong?
+ In the color example, how many allowed pairs use gold? How many use blue somewhere?
+ A relation from ${1,2,3}$ to ${1,2,3}$ accepts $x<y$. List its pairs and the pairs of the reverse relation.
+ How many different relations are possible from a two-element set to a three-element set? Explain why the power set is relevant.
][
+ $A × B={(1,3),(1,4),(2,3),(2,4)}$. The pair $(3,1)$ starts with a member of $B$ and ends with one of $A$. It belongs to $B × A$ only.
+ Gold appears only on the back, with either front. There are two. Blue occurs in $(r,b),(b,r),(b,g)$, giving three after same-color pairs are excluded.
+ The pairs are $(1,2),(1,3),(2,3)$. Reversing gives $(2,1),(3,1),(3,2)$. The reverse tests $x>y$.
+ There are six cells. Every relation is one subset of those cells and every subset is allowed, including the empty one. This gives $2^6=64$ relations.
]

= When a relation is a function

A workshop assigns each child one kite. Children may share a kite. An adult keeps a table of assignments. Read a row for each child and put a mark under the chosen kite.

#plate[
 #table(columns:4,[Child],[Sun],[Moon],[Cloud],
 [Ada],[1],[0],[0],
 [Bo],[0],[1],[0],
 [Cam],[1],[0],[0])
][Every row has exactly one 1. Ada and Cam have each been assigned Sun, while Cloud is free.]

A *function* from $X$ to $Y$ is a relation that gives every $x ∈ X$ exactly one partner $y ∈ Y$. Write $f:X → Y$ and $f(x)=y$. The set $X$ is the domain, $Y$ the codomain. The *image* $f(X)$ consists of the outputs actually reached. In this example it is the set containing Sun and Moon.

#worked[Turn the table around][
  Reversing the pairs should tell us who gets each kite. Sun has two partners, so there is no unique answer for Sun. Cloud has none. The reverse is a relation but fails both parts of the function test.
]

A function is *injective* if no two different inputs share an output. It is *surjective* if every output in the codomain is reached. When both hold, each column has exactly one mark, just as each row does. This is a *bijection*. Then reversing the pairs gives a function called the inverse.

#pagebreak(weak:true)
== Pull a set back through a function

Given $V ⊆ Y$, use the name *preimage* for the set of all inputs sent into $V$.
$ f^(-1)(V)={x ∈ X mid(|) f(x) ∈ V}. $
You can do this for any function, even when it has no inverse function. For example, the preimage of the set containing only Sun is the two children Ada and Cam. The preimage of the set containing Cloud alone is empty.

#plate[
  #image("../art/set-theory-fibers.svg", width: 82%, alt: "Ada and Cam both reach Sun, Bo reaches Moon, and no child reaches Cloud.")
][Start at Sun. Trace every arriving arrow backward to recover the two children in its preimage.]

#idea[What goes into the preimage?][
  The input of $f$ is one object. The input in the expression $f^(-1)(V)$ above is a set of outputs. The entire expression describes a set of inputs. When the type of object is unclear, write out the membership test.
]

#practice[
+ Fix the assignment by changing just one row so it is a bijection. Is there more than one choice?
+ A function takes $1,2,3$ to $b,c,c$ in ${a,b,c}$. Find the image and the preimage of ${a,c}$.
+ Count functions from three named children to two named kites if sharing is allowed. How many are surjective?
+ For any function $f:X → Y$ prove $f^(-1)(S ∩ T)=f^(-1)(S) ∩ f^(-1)(T)$ for all $S,T ⊆ Y$.
][
+ Move Ada to Cloud or move Cam to Cloud. Sun and Moon are then used once each, as is Cloud. Moving Bo alone would leave two children on Sun.
+ The image is ${b,c}$. Two and three map to $c$, and nobody maps to $a$. Hence the preimage of ${a,c}$ is ${2,3}$.
+ Each child has two choices. There are $2^3=8$ functions. Only the two constant assignments leave a kite unused. Six are surjective.
+ An input $x$ belongs to the left exactly when $f(x)$ belongs to both $S$ and $T$. This says that $x$ is in each of the two preimages on the right. The two sides agree for every input.
]

= A rule for grouping

At a race, members 1 through 8 line up in teams. The team number is the remainder when the member number is divided by three. For example, $7=2·3+1$, so member 7 joins team 1.

#plate[
 #table(columns:3,[Team 0],[Team 1],[Team 2],
 [3, 6],[1, 4, 7],[2, 5, 8])
][Every person belongs to exactly one nonempty team. The order of the names within a team is irrelevant.]

A *partition* of a set is a collection of nonempty, pairwise disjoint subsets whose union is the entire set. Call its parts blocks. A partition gives a natural yes-or-no question about two people, “are they in the same block?” Write $a ∼ b$ when they are.

#worked[Three properties of being together][
  Every member shares a block with themselves, so $a ∼ a$. This is *reflexivity*.

  If $a ∼ b$ then $b ∼ a$. This is *symmetry*.

  If $a ∼ b$ and $b ∼ c$, both blocks containing $b$ must be the same block. Thus $a ∼ c$. This is *transitivity*.
]

A relation on a set with all three properties is called an *equivalence relation*. In our race, being related means having the same remainder. We can test it before writing the teams down.

#pagebreak(weak:true)
== Go from a rule back to a partition

Suppose now that only an equivalence relation is given. For each $a$, form its *equivalence class* $[a]={x mid(|) x ∼ a}$, with $x$ ranging over the set. Reflexivity puts $a$ inside its own class. Thus the classes are nonempty and together cover every element.

Could two classes overlap without agreeing? Suppose $z$ is in both $[a]$ and $[b]$. Then $z ∼ a$ and $z ∼ b$. By symmetry and transitivity, $a ∼ b$. Any $x ∼ a$ therefore satisfies $x ∼ b$. Reversing the roles proves the opposite inclusion.

#plate[
  #image("../art/set-theory-blocks.svg", width: 90%, alt: "The three blocks contain 3 and 6, then 1, 4 and 7, then 2, 5 and 8.")
][There are eight choices of representative and only three different teams.]

#idea[Take one copy of each class][
  Two classes with a point in common are equal. All different classes are disjoint, so the set of classes is a partition. It is called the *quotient set*. In the race, $[1]$ and $[4]$ name one block.
]

#practice[
+ List $[5]$ and $[6]$ for the race. How many different classes are there?
+ Does “has a smaller number than” satisfy any of the three properties on the race numbers?
+ Test “differs by at most one” on ${1,2,3}$. Which property fails?
+ A partition has blocks of sizes three, three and two. How many ordered pairs belong to the relation “in the same block”? Include pairs of the form $(x,x)$.
][
+ The remainders are two and zero. Hence $[5]={2,5,8}$ and $[6]={3,6}$. All three possible remainders occur.
+ It is transitive since $a<b$ and $b<c$ imply $a<c$. It fails reflexivity since $1<1$ is false. It fails symmetry since $1<2$ but $2<1$ is false.
+ The difference from oneself is zero and reversing a pair leaves its distance unchanged. Yet 1 and 2 qualify, and 2 and 3 qualify, while 1 and 3 fail. Transitivity fails.
+ A block of size $k$ gives $k^2$ possible ordered pairs in that block. The blocks do not overlap, so $9+9+4=22$ pairs belong.
]

= Matching without a last element

How can we compare two collections too large to count to the end? Even for a small audience, assigning each person a unique chair and using every chair shows equal sizes without writing down either count. A bijection carries this idea to infinite sets.

Let $NN={0,1,2,…}$ and $E={0,2,4,…}$. The function $f(n)=2n$ matches these sets.

#plate[
 #table(columns:7,[$n$],[0],[1],[2],[3],[4],[$…$],
 [$f(n)$],[0],[2],[4],[6],[8],[$…$])
][No two inputs double to the same output. Every even whole number is twice a whole number.]

To check injectivity, assume $2m=2n$ and divide by two. For surjectivity, take an arbitrary even whole number $e$. By definition $e=2k$ for some whole $k$, which supplies an input. Thus an infinite set can match a proper subset of itself.

#worked[Why no finite roster behaves this way][
  A finite roster of size $n$ loses at least one available target when we pass to a proper subset. A one-to-one assignment of all $n$ people would then need more places than are available. With infinitely many places, removing one need not prevent a complete reassignment.
]

#pagebreak(weak:true)
== Can every set match its power set?

Suppose someone tries to list all subsets of a set $X$ using one row $f(x)$ per $x ∈ X$. Here is a candidate for $X={1,2,3}$.

#plate[
 #table(columns:4,[$x$],[$f(x)$],[$x ∈ f(x)$?],[Put $x$ in $D$?],
 [1],[${1,2}$],[Yes],[No],
 [2],[${1,3}$],[No],[Yes],
 [3],[${3}$],[Yes],[No])
][By reversing each self-membership decision we find $D={2}$, a subset missing from this list.]

For any proposed function $f:X → cal(P)(X)$, define
$ D={x ∈ X mid(|) x ∉ f(x)}. $
If a row $a$ listed $D$, then $f(a)=D$. By the defining test, $a ∈ D$ exactly when $a ∉ f(a)$, that is, when $a ∉ D$. This is impossible. Thus no such function is surjective. There is an injection $x ↦ {x}$ from $X$ into its power set. Together these facts say the power set has strictly larger cardinality. This is *Cantor’s theorem*.

#practice[
+ Match $NN$ to the positive odd numbers. Check both requirements.
+ On ${p,q}$ take $f(p)=∅$ and $f(q)={p,q}$. Construct $D$ and compare it with both rows.
+ Why is $x ↦ {x}$ injective even if $x$ is itself a set?
+ A critic says the missing set could be added at the next available row. If all of $NN$ already labels rows, what happens after any complete rearrangement?
][
+ Use $n ↦ 2n+1$. Equal outputs force equal inputs after subtracting one and dividing by two. Every positive odd number has the displayed form with a whole-number input.
+ Since $p ∉ f(p)$ put $p$ in $D$. Since $q ∈ f(q)$ leave $q$ out. Thus $D={p}$ differs from the empty set at $p$ and the full set at $q$.
+ Each singleton has just one element. If ${x}={y}$ the one object $x$ must be $y$, whatever the internal structure of either object.
+ A rearrangement can put the old missing set on the list. Apply the construction to the new function. It produces a subset that differs from each new row, so this new arrangement also misses a subset.
]

= Rules for forming sets

We have formed sets by listing objects, collecting subsets and selecting objects from a domain. A natural question is whether any description at all can name a set. A short argument shows why we must specify which constructions are allowed.

Imagine the proposed set $R$ of all sets $x$ such that $x ∉ x$. Ask whether $R$ contains itself.

#plate[
 #table(columns:2,align:left,[Assume],[Apply the proposed definition],
 [$R ∈ R$],[Then $R$ must satisfy $R ∉ R$.],
 [$R ∉ R$],[Then $R$ qualifies, so $R ∈ R$.])
][Both choices lead to a contradiction. This is Russell’s paradox.]

Begin with a set already given. A filter can select its elements. This is the idea of the *separation* axioms of set theory.

#worked[Apply the same test inside a set][
  For a given set $X$, form $R_X={x ∈ X mid(|) x ∉ x}$. Now the condition for $R_X ∈ R_X$ has two requirements. We would need both $R_X ∈ X$ and $R_X ∉ R_X$.

  If $R_X$ belonged to $X$, the earlier contradiction would return. Therefore $R_X ∉ X$. We have learned something about the limits of $X$. In particular no set can have all sets as its elements.
]

#pagebreak(weak:true)
== A collection of collections

In Zermelo–Fraenkel set theory, usually called ZF, axioms specify the sets we can use. Pairing lets us form ${a,b}$. Union collects the elements of the members of a family. Power set collects all subsets. An axiom of infinity supplies a starting point for constructing the natural numbers. These are some of the rules, enough to see the role of an axiom system.

#idea[Making selections][
  The *axiom of choice* says that for every set of nonempty sets there exists a function selecting one member of each. ZF with this axiom is called ZFC. Selecting the smallest member of each nonempty set of whole numbers already gives a specific rule. The extra axiom addresses arbitrary families, even when no such rule is supplied.
]

For a small family, we can name the choices one by one. For any finite family we can repeat that argument a finite number of times. With infinitely many sets, showing that a selection is possible for each set separately leaves a further question about one simultaneous function.

#practice[
+ For the family ${{1,2},{2,4},{5}}$, form its union. Is 2 a member of the family, of the union, or both?
+ Give two different choice functions for that family.
+ Why must a family in the choice axiom exclude empty members? Is the empty family itself a problem?
+ Let $X$ be given. Explain why separation permits $R_X$ and why $R_X ⊆ X$ can hold even though $R_X ∉ X$.
][
+ The union is ${1,2,4,5}$. Two belongs to the union. The family contains three sets of numbers.
+ In the order shown, choose 1, 2, 5 or choose 2, 4, 5. Each output belongs to its input set, as required. The names of the inputs keep the choices distinct.
+ No output can belong to an empty input set. If the family itself is empty, there are no inputs at all, and the empty function meets every requirement.
+ Filtering $X$ keeps every selected object in $X$. The subset itself must lie outside $X$ by the contradiction above.
]

= The eight badges

The kite club adds a third workshop, testing a kite in flight. Each member now gets a badge, even if they are coming just to watch. A badge carries one symbol for each workshop its owner selected. How many different badge designs must the club print?

#plate[
 #table(columns:2,align:left,
 [Workshop],[Members],
 [Frames $F$],[1, 2, 4, 7],
 [Painting $P$],[2, 3, 4, 6],
 [Testing $T$],[2, 5, 6, 7])
][Each row is a set. For a badge we have to read the same information by member.]

A printer offers a discount if every design is printed just once. The organizer argues that the three groups have four people each, so the club must need twelve badges. A second organizer counts $2^3$ possible designs and says that settles it. Which count answers the printer’s question?

#worked[Decide what to count][
  Twelve counts workshop places. Eight members each need one badge. Eight designs are possible. We still need to know whether the actual badges use all eight designs. A duplicated design would leave at least one possible design unused.

  Make a function $g$ from the members to the power set of ${F,P,T}$. Here the letters on a badge stand for workshop names. For example $g(4)={F,P}$ because 4 appears in the first two rosters and is absent from the last.
]

Try drawing the eight rows of the function now. Beside each design, put a check in one column for each symbol. Find two ways to verify your totals before looking at the answers.

#pagebreak(weak:true)
== Fit the workshops into a day

The hall has three time slots. Every workshop requires one entire slot. Two workshops can take place together in different rooms only if they have no members in common.

#idea[Test a proposed schedule][
  For each pair of workshops assigned the same time, check the intersection. A single shared member exposes a conflict. To show that a schedule is best possible, give a working one and explain why fewer slots would fail.
]

#practice[
+ Complete the badge function. Is the printer’s discount available? Justify your decision by naming the property of the function that matters.
+ Calculate the three pairwise intersection sizes and the triple intersection size. Use inclusion–exclusion to check how many people attend at least one workshop.
+ How many people attend exactly two workshops? Count the symbols on all eight badges a second way using the numbers attending zero, one, two and three workshops.
+ Find the least number of time slots. A new note says member 2 is absent. Does that change the minimum?
+ Restore the original lists. Member 8 now chooses just Frames. Which design disappears and which is repeated? Partition the members by identical badges.
+ Return to the original lists. A fourth workshop offers a choice to every member. With eight people, can every one of the new possible designs be worn? Can all eight badges still be different?
][
+ In member order the badges are ${F}$, ${F,P,T}$, ${P}$, ${F,P}$, ${T}$, ${P,T}$, ${F,T}$ and $∅$. Each subset occurs once, so the function is bijective. In particular it is injective, the property needed for the discount.
+ The pairwise overlaps are ${2,4}$, ${2,7}$ and ${2,6}$, all of size two. The triple overlap is ${2}$. This gives $4+4+4-2-2-2+1=7$. Member 8 watches.
+ Members 4, 6 and 7 each have two symbols. There is one blank badge, three singles, three doubles and one triple. These carry $0+3+6+3=12$ symbols, matching the sum of the three roster sizes.
+ Use Frames first, Painting second and Testing third. Member 2 needs all three slots. Even after removing 2, each pair still has a shared member, respectively 4, 7 and 6. No two workshops may run together, so three slots are still needed.
+ The blank design disappears and ${F}$ occurs twice. The partition is ${{1,8},{2},{3},{4},{5},{6},{7}}$. Every block contains people with the same design and different blocks have different designs.
+ Four choices give $2^4=16$ possible designs. Eight badges can display at most eight. The original three symbols already distinguish every pair of people in the original lists. However we add the fourth symbol, the eight badges remain distinct.
]
