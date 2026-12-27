#import "../press.typ": *
#show: course.with("order-theory", 16, 19, [Which tasks can a gallery crew do in either order, and how short can their schedule be?])
#start[You can work with sets, functions and divisibility, and follow a short proof by contradiction.][You will represent dependencies, prove sharp bounds on schedules, and use lattices to study completed work and repeated updates.]

= What has to come first?

A gallery crew is preparing a new exhibition. Two people disagree about whether the frames or the captions should be ready first. Study the work orders. Can either person prove a choice is forced? Which jobs must be finished before the art can hang?

#plate[
  #table(columns: (auto, 1fr, auto), align: (center, left, center),
    [Job], [Task], [Requires],
    [A], [Measure the room], [None],
    [B], [Select the pieces], [None],
    [C], [Build the frames], [A],
    [D], [Write the captions], [B],
    [E], [Assign wall spaces], [A, B],
    [F], [Hang the art], [C, E],
    [G], [Mount the labels], [D, E],
    [H], [Open the room], [F, G])
][The last column lists only direct requirements. Trace back through those jobs to find earlier requirements.]

Job F needs C and E. Looking back, C needs A, while E needs A and B. So A, B, C and E must all be done before F. D can wait. Neither C nor D depends on the other, directly or indirectly. The crew can choose their relative order.

== Separate the rule from the schedule

Write $x ≼ y$ if $x$ is $y$ itself or a direct or indirect prerequisite of $y$. The relation records every forced dependency. It does not record the actual clock time. If the crew writes captions first this week, the rule still permits building frames first next week.

#idea[Partial order][
  A relation $≼$ on a set $P$ is a *partial order* if it has three properties for all $x,y,z$ in $P$.

  - *Reflexive.* We have $x ≼ x$.
  - *Antisymmetric.* If $x ≼ y$ and $y ≼ x$, then $x=y$.
  - *Transitive.* If $x ≼ y$ and $y ≼ z$, then $x ≼ z$.

  The set with its order is a *partially ordered set*, or *poset*.
]

Reflexivity comes from including the job itself. Transitivity comes from joining chains of prerequisites. Antisymmetry says different jobs cannot each be required before the other. In our table, every listed requirement occurs in an earlier row, so a circular requirement is impossible.

Write $x ≺ y$ for $x ≼ y$ with $x!=y$. This is the *strict* order. It never relates a job to itself. Two elements are *comparable* when $x ≼ y$ or $y ≼ x$. Otherwise they are *incomparable*. An order is *total* if every pair is comparable.

#worked[A second order on pairs][
  Record a room's shelf space and floor space as a pair $(a,b)$. Define $(a,b) ≼ (c,d)$ when $a<=c$ and $b<=d$. This is the *product order*. Each inequality is reflexive and transitive. Comparisons in both directions force equal coordinates, proving antisymmetry.

  The pairs $(3,7)$ and $(5,4)$ are incomparable. Each has more of one resource. Comparing their sums would answer a different question and would hide which resource is scarce.
]

#practice[
+ List all strict predecessors of G. Are E and C comparable? Are A and G comparable?
+ On a set of people, define $x ≼ y$ when $x$ is no taller than $y$. Suppose two different people have the same height. Which order property fails? Give a related set on which the rule is a partial order.
+ Prove that inclusion $⊆$ is a partial order on the subsets of a set. Give a pair of incomparable subsets of ${1,2,3}$.
+ Which of $(1,5)$, $(3,3)$ and $(4,2)$ lie below $(3,5)$ in product order? Give one reason this order is useful for deciding whether a job fits a room.
][
+ G requires D and E, which require B and the pair A, B. Its strict predecessors are A, B, D and E. Neither E nor C requires the other. A precedes G through E.
+ Equal heights give both comparisons between distinct people, so antisymmetry fails. Reflexivity and transitivity still hold. Use the set of numerical heights, or group people by equal height and order the resulting groups.
+ Every set contains its own elements. If $A ⊆ B$ and $B ⊆ A$, membership agrees in both directions, so $A=B$. If $A ⊆ B ⊆ C$, every element of A belongs to C. The sets ${1,2}$ and ${2,3}$ each have an element outside the other.
+ The first two pairs fit both limits. The third exceeds the first limit because $4>3$. A job fits precisely when each demand is covered, even if the room has a surplus of the other resource.
]

= Draw just the essential links

The gallery work orders list ten direct links. The order contains many more comparisons, including $A ≺ H$. How few links would let a new crew reconstruct them all?

An element $y$ *covers* $x$ if $x ≺ y$ and there is no element $z$ with $x ≺ z ≺ y$. In a *Hasse diagram* put each element above those it covers and draw a segment for each cover. We read higher by following links upward. Horizontal positions carry no order information.

#plate[
  #image("../art/order-theory-gallery.svg", width: 83%, alt: "A and B are lowest. C covers A, E covers A and B, D covers B. F covers C and E. G covers D and E. H covers F and G.")
][Follow A, E, G, H upward. There is no need to draw a separate line from A to H.]

From C the only upward route goes to F and then H. Even though G is drawn higher than C, the diagram gives no comparison between them. A route that goes down to A and then up through E is no evidence that C precedes G.

== Why covers suffice in a finite order

Suppose $x ≺ y$. If $y$ covers $x$, the link is drawn. Otherwise insert an intermediate element. Keep inserting elements between consecutive entries whenever the upper one does not cover the lower one. Each insertion uses a new element, so in a finite poset the process stops. We have an upward chain of covers from $x$ to $y$.

Conversely every upward chain gives a comparison by transitivity. These two directions show that the diagram loses no information. In particular, to draw a finite order from a list of all comparisons, omit equal pairs and every strict pair that has an intermediate element.

#worked[Divisors of twelve][
  On the positive divisors of 12, order by divisibility. Write $a ∣ b$ if $b$ is a whole-number multiple of $a$. Here 2 lies below 4 and 6. Both cover 2. Although $2 ∣ 12$, inserting 4 shows that 12 does not cover 2. Neither 4 nor 6 divides the other.
]

#plate[
  #image("../art/order-theory-divisors.svg", width: 87%, alt: "Divisors of twelve under divisibility, and the same diagram upside down. One is below two and three. Four and six are below twelve.")
][Trace the highlighted route from 1 through 2 and 6 to 12. On the right every link has its upper and lower ends exchanged.]

Turning the order upside down gives the *dual order*. In the dual, $x$ is below or equal to $y$ when $y ≼ x$ in the original. A proof using only the order rules can be read with all comparisons reversed, exchanging words like above and below.

== What goes wrong on a dense line?

For rational numbers $x<y$ the midpoint $(x+y)/2$ is rational and lies strictly between them. No pair forms a cover. A picture using just cover links would leave every point isolated, even though the order is total. The insertion argument relied on finiteness.

#practice[
+ List every cover of B in the gallery and every element covered by H. How many strict successors does B have?
+ Draw the Hasse diagram of the divisors of 18. Give the links explicitly and find two incomparable elements.
+ Among the subsets of ${a,b,c}$, which cover ${a}$ by inclusion? Prove a general rule for covers among subsets of a finite set.
+ A dependency list contains $p ≺ q$, $q ≺ r$, $p ≺ r$ and $r ≺ s$. Which link can be omitted in a Hasse diagram? What happens if a new requirement $s ≺ p$ is added?
][
+ D and E cover B. H covers F and G. Following upward from B reaches D, E, F, G and H, giving five strict successors.
+ The divisors are 1, 2, 3, 6, 9 and 18. The links go from 1 to 2 and 3, from 2 to 6, from 3 to 6 and 9, and from 6 and 9 to 18. For example, neither 6 nor 9 divides the other.
+ The covers are ${a,b}$ and ${a,c}$. Adding exactly one element leaves no possible intermediate subset. If at least two are added, adding just one gives an intermediate subset. Thus a cover adds exactly one element.
+ Omit $p ≺ r$ because $q$ is between them. The added link would force $p ≺ q ≺ r ≺ s ≺ p$. Transitivity would give $p ≺ p$, impossible in a strict order.
]

= Extremes and best bounds

Two jobs can both be ready first, while no single job has to come before every other job. English words like “first” can hide this distinction. Order theory gives it precise names.

In a subset $S$ of a poset, an element $m$ of $S$ is *minimal* if no element of $S$ lies strictly below it. It is *least* if it lies below or equals every element of $S$. Dually, a *maximal* element has nothing strictly above it in $S$, while a *greatest* element is above or equal to every element of $S$.

#worked[Ready jobs and final jobs][
  In the whole gallery order, A and B are minimal. Neither is least, since they are incomparable. H is greatest, since every job lies below it. In the subset consisting of C, D, E and F, both D and F are maximal. G and H lie outside that subset and play no role in this test.
]

Any least element is minimal. Two least elements would each lie below the other, so antisymmetry makes them equal. In a finite nonempty poset, having a unique minimal element also forces it to be least. Start anywhere and move strictly down while possible. You must stop, and the only place to stop is that unique minimal element.

== Bounds can come from outside

An *upper bound* of $S$ in a poset $P$ is any $u$ in $P$ with $s ≼ u$ for every $s$ in $S$. A *least upper bound* is an upper bound lying below every upper bound. It is called the *supremum*, written $sup S$. The dual terms are lower bound and greatest lower bound, or *infimum*, written $inf S$.

In the real numbers, the open interval $(0,1)$ has no greatest element. For each $x$ inside it, $(x+1)/2$ is larger and still inside. Its supremum is 1. Any smaller candidate in the interval fails by the same midpoint argument, and a candidate at or below zero misses every point.

#plate[
  #image("../art/order-theory-bounds.svg", width: 93%, alt: "The bottom element zero lies below a and b. Each of a and b lies below both u and v, which lie below one. The upper bounds of a and b are u, v and one.")
][The crossing in the middle has no vertex. Follow each segment straight through it.]

In the figure, $a$ and $b$ have upper bounds $u$, $v$ and 1. Both $u$ and $v$ are minimal upper bounds. They are incomparable, so neither is least. No supremum exists for this pair. Even a poset with a greatest element can have this problem.

#worked[Change the surrounding order][
  Under divisibility, consider 2 and 3 in the set of divisors of 12. Their upper bounds are 6 and 12. Since $6 ∣ 12$, their supremum is 6. It does not belong to the pair.

  Remove 6 from the surrounding poset. Now 12 is the only upper bound, making it the new supremum. Always say where the bounds are to be found.
]

#practice[
+ In the displayed poset find all lower bounds of $u$ and $v$. Does their infimum exist?
+ Order ${2,3,4,6,12}$ by divisibility. Find the minimal and maximal elements, and decide whether a least and a greatest element exist.
+ Give the supremum and infimum of $(2,5)$ in the real numbers. What changes if the surrounding poset is $(2,5)$ itself?
+ Make an infinite poset with a unique minimal element but no least element. Try placing a single point beside the usual ordered set of integers with no comparisons between the two parts.
][
+ The common lower bounds are 0, $a$ and $b$. Both $a$ and $b$ are maximal among these, but neither dominates the other. There is no greatest lower bound.
+ The elements 2 and 3 have no proper divisors in the set. All the others have at least one predecessor there. The only maximal element is 12 and it is greatest, since all the elements divide it. The two incomparable minimal elements rule out a least one.
+ The supremum is 5 and the infimum is 2. Any interior point has another interval point on either side, for instance halfway toward each endpoint. In the interval as its own ambient poset there is no upper or lower bound for the entire interval, so both bounds cease to exist.
+ Keep integer order and add a point $p$ comparable only to itself. Every integer $k$ has $k-1$ below it, so only $p$ is minimal. It is incomparable with each integer and therefore is not least. The descent used in the finite proof never has to stop on the integer part.
]

= Make a legal list

A single installer needs a total order on the jobs. The rules give only a partial order. How much choice does the installer have?

A *linear extension* lists all elements of a finite poset once, placing $x$ before $y$ whenever $x ≺ y$. More generally, a total order extending an order keeps all its comparisons and resolves the incomparable pairs.

#plate[
  #image("../art/order-theory-extension.svg", width: 98%, alt: "Five jobs u, v, r, s and t. Job r requires u, s requires u and v, and t requires r and s. All five legal one-job-at-a-time orders are shown.")
][Hide the lists and try to reproduce them. Every list must end with $t$, but the first two entries can differ.]

== Choose a minimal element, then repeat

Take any minimal element, record it and remove it from the poset. Repeat with what remains. This procedure is called *topological sorting*. A finite nonempty poset always contains a minimal element because strict descent cannot continue forever. The process removes one element at each step, so it terminates.

Whenever $x ≺ y$, job $y$ cannot be minimal while $x$ remains. Thus every list produced this way respects all comparisons. Conversely, the first entry of a legal list must be minimal, and the rest must be a legal list of the remaining jobs. This proves we can generate *every* extension by exploring all choices of minimal element.

#worked[Count the branches][
  Start with $u$. The prefix $u,v$ leaves $r$ and $s$ in either order before $t$, giving two endings. The prefix $u,r$ forces $v,s,t$, giving one. Thus three lists start with $u$.

  If $v$ goes first, $u$ must be next. That leaves two choices for $r,s$ and again $t$ last. The total is $3+2=5$.
]

== A recurrence for the number of lists

Let $L(P)$ count extensions of $P$, and let $M(P)$ be its set of minimal elements. Each first choice determines a different branch, so for a nonempty finite poset,

$ L(P)=sum_(x in M(P)) L(P ∖ {x}). $

Use $L(∅)=1$ because there is exactly one empty list. The order on any remaining set includes all comparisons between its elements, even those established through deleted elements. When the same set of remaining jobs appears by two routes, its number of endings needs to be calculated only once.

== Can an incomparable pair go either way?

Choose incomparable $a$ and $b$. Draw an arrow from $a$ to $b$ alongside the old upward arrows. Any cycle would need the new arrow. A shortest cycle uses it only once, so the rest would give an old route from $b$ to $a$, contrary to incomparability. We may now include all comparisons given by directed paths. With no cycle, this produces a strict order and hence a legal list.

The same reasoning gives a list with $b$ first among this pair. A comparison that holds in every linear extension of a finite poset is therefore already part of the order. One particular list may contain many choices made for convenience.

#practice[
+ In the five-job diagram, which elements are minimal after removing just $u$? After removing $v$ alone?
+ How many linear extensions does a total order on five elements have? How many does a five-element set with no strict comparisons have?
+ Use the recurrence to count lists on $a,b,c,d$ with requirements $a ≺ c$ and $b ≺ d$ only. Check by choosing the two positions for $a,c$.
+ In the example, add $r ≺ v$. Which list remains? Does the fact that $u$ precedes $v$ in that list mean this was forced in the original order?
][
+ After removing $u$, both $v$ and $r$ are minimal. Job $s$ still needs $v$. After removing only $v$, both $r$ and $s$ still need $u$, so only $u$ is minimal.
+ In a total order every pair has a forced order, giving one list. With no strict comparisons every permutation works, giving $5 times 4 times 3 times 2 times 1=120$ lists.
+ Start with $a$. The next choice is $c$ or $b$. Choosing $c$ forces $b,d$ and choosing $b$ leaves $c,d$ in either order. Thus three lists start with $a$ and by symmetry three start with $b$. The total six agrees with choosing two of four positions for $a,c$ in increasing order, then filling the rest with $b,d$.
+ The only list is $u,r,v,s,t$. The new rule forces $u$ before $v$ through $r$. The old order also allowed $v,u,r,s,t$, so the new precedence was a consequence of the extra rule.
]

= How many jobs can run together?

Suppose each gallery job takes one day. Jobs can start only in the morning, after all strict predecessors have finished. With as many installers as needed, how soon can the crew finish? Which requirement forces them to wait that long?

A *chain* is a subset in which every pair is comparable. An *antichain* is a subset in which every two distinct elements are incomparable. In a finite poset the largest chain size is the *height* and the largest antichain size is the *width*. We count elements, including the ends.

#plate[
  #image("../art/order-theory-levels.svg", width: 97%, alt: "Four levels of gallery tasks. The highlighted chain is A, C, F, H. The middle antichain consists of C, E and D.")
][Read the numbers on the right as days. Day two uses three installers at once. The chain from A through C and F to H needs four separate days.]

The four-element chain A, C, F, H forces at least four days. The schedule in the diagram achieves four, so the height and shortest possible duration both equal four. To find the width, notice that C, D and E are an antichain. Could a different selection produce four incomparable jobs?

#worked[Pin down the width with chains][
  Split the jobs into the chains A, C, F, H and B, D, G and the one-element chain E. An antichain can take at most one element from each chain. Thus no antichain has more than three elements. Together with C, D, E, this proves the width is three.
]

== The earliest day of every job

Write $h(x)$ for the largest size of a chain ending at $x$. A minimal job has $h(x)=1$. For every other job,

$ h(x)=1+max {h(y) : y ≺ x}. $

A longest chain ending at such an $x$ comes from a shorter chain followed by $x$. Conversely a longest chain ending at any $y ≺ x$ can take $x$ at its end. These directions prove the formula. It is enough to take the maximum over the elements covered by $x$, since a chain with a gap before its last step can be extended by inserting an intermediate element.

If $y ≺ x$, then $h(y)<h(x)$. Jobs with equal values are therefore incomparable and can share a day. Assigning each job its value as its day uses exactly as many days as the height. A longest chain proves that fewer days are impossible.

#idea[Mirsky's theorem for finite orders][
  The least number of antichains that partition a finite poset equals its height. A longest chain needs a different part for each member. The levels of $h$ attain that bound.
]

The largest level may still be smaller than the width. Suppose $p$ precedes both $q$ and $r$ with no other strict comparisons among the five jobs $p,q,r,s,t$. The first level is $p,s,t$ and the second is $q,r$. But $q,r,s,t$ form a four-element antichain. Delaying $s,t$ makes all four eligible together.

#plate[
  #table(columns: 6, align: center,
    [Job], [$p$], [$q$], [$r$], [$s$], [$t$],
    [Earliest day], [1], [2], [2], [1], [1],
    [With delays], [1], [2], [2], [2], [2])
][Both schedules finish in two days. The second puts every job of a largest antichain on the same day.]

#pagebreak()
== A consequence for sequences

Take ten distinct real numbers in a list. For positions $i$ and $j$, put $i ≺ j$ exactly when $i<j$ and the number in position $i$ is smaller than the one in position $j$. Include $i=j$ to obtain the corresponding partial order $≼$.

A chain reads as an increasing subsequence. An antichain, read in position order, must decrease, since any earlier smaller number would give a comparison. If there is no increasing subsequence of length four, the height is at most three. Split the ten positions into at most three antichains by their levels. One must contain at least four positions, since three groups of size three hold only nine. Thus there is a decreasing subsequence of length at least four.

The word *subsequence* allows you to skip positions while keeping their order. The argument would fail if the selected entries had to be consecutive.

#practice[
+ For the positive divisors of 12 ordered by divisibility, find the height and width. Give witnesses for both bounds.
+ In the gallery, suppose just two installers are available each day, each doing one job. Prove that four days are impossible and give a five-day schedule.
+ For the sequence $5,1,4,2,6,3$, compute the six values of $h$ in the position order above. Give one increasing chain and one decreasing antichain of maximum size.
+ Show that the number ten in the subsequence argument is sharp by checking $3,2,1,6,5,4,9,8,7$. Then state and prove a version forcing an increasing subsequence of length $r+1$ or a decreasing one of length $s+1$.
][
+ The levels are 1, then 2 and 3, then 4 and 6, then 12. The chain $1,2,4,12$ reaches all four levels. The antichain $4,6$ has two elements. The chains $1,2,4,12$ and $3,6$ cover the poset, so the width is two.
+ H must be last and every other job must finish earlier. Two installers can finish at most six jobs in the first three days, short of the seven needed. A schedule in five days is A and B, then C and E, then D and F, then G, then H. All requirements are met on earlier days.
+ The values of $h$ are $1,1,2,2,3,3$. For instance the 3 in the last position can extend $1,2$. A longest increasing subsequence is $1,4,6$ and a decreasing one is $5,4,2$. To bound the latter, partition the sequence into increasing subsequences $5,6$ and $1,2,3$ and the singleton $4$. Any decreasing subsequence uses at most one term from each.
+ #block(breakable: false)[In the nine-term list, an increasing subsequence takes at most one entry from each descending block. A decreasing one cannot cross to a later block because every entry there is larger. Both sizes are at most three. In general $r s+1$ distinct entries suffice for positive integers $r,s$. If the height is at most $r$, distribute the positions among at most $r$ antichains. Some antichain must have more than $s$ members, yielding the desired decrease.]
]

= The fewest chains

The gallery width was three, and we found a partition into three chains. Is this agreement a lucky feature of that diagram? For a finite poset, *Dilworth's theorem* says the minimum number of chains in a partition equals the width. We will construct both a partition and an antichain of the same size.

An antichain uses at most one element of each chain, so its size is a lower bound on any chain count. The difficult direction is to find a partition that meets the best possible bound.

== Two copies of every element

Make a left and a right copy of every element. Draw an edge from the left copy of $x$ to the right copy of $y$ whenever $x ≺ y$. Include *all* strict comparisons, even those omitted from the Hasse diagram. Think of such an edge as permission to put $y$ immediately after $x$ in one chosen chain.

#plate[
  #image("../art/order-theory-matching.svg", width: 97%, alt: "On the left a and b are below c, which is below d and e. On the right every strict comparison is drawn between two copies. Three solid edges choose a to c, c to d and b to e.")
][A name may occur once as a left endpoint and once as a right endpoint. This lets $c$ both follow $a$ and precede $d$.]

A *matching* is a selection of edges sharing no endpoint in this two-column picture. Its edges give each original element at most one chosen successor and one chosen predecessor. They cannot form a directed cycle because each link strictly increases in the order. Thus they form disjoint chains, including singletons for unused names.

#worked[A link that skips a level][
  The solid edges give the chains $a,c,d$ and $b,e$. The latter chain jumps over $c$. This is legal because $b ≺ e$. If we used only covers, every available link would involve $c$, so at most one could enter it and one could leave it. We would miss the two-chain partition.
]

== A matching counts the savings

Start with $n$ separate one-element chains. A matching of size $m$ joins them into $n-m$ chains, since a chain of $k$ elements uses $k-1$ links. Conversely each chain partition gives a matching by linking consecutive elements in each chain. A maximum matching therefore gives a minimum chain count.

How can we find a maximum matching? Start with any matching, possibly empty. Begin a search from *all* unmatched left vertices. Move left to right along unchosen edges and right to left along chosen edges. Record how each vertex is first reached.

If an unmatched right vertex is reached, follow the recorded path back to its start. Its edges alternate unchosen and chosen, beginning and ending unchosen. Switch their status. Every internal vertex keeps one chosen edge, and both previously unmatched ends gain one. This *augmenting path* increases the matching size by one. Repeat until no such path can be found.

#worked[Repair a small matching][
  Start in the diagram with just $a$ linked to $d$ and $b$ to $e$. The left copy of $c$ is free. Follow $c$ left to $d$ right, back to $a$ left, then to the free $c$ right. Remove the link from $a$ to $d$ and add $c$ to $d$ and $a$ to $c$. The result is the three-edge matching in the picture.
]

== Turn a failed search into a proof

The search can improve only finitely often. At the end, mark every vertex it reached, including its unmatched left starts. Select the *unmarked left* vertices and the *marked right* vertices. Call this set of copies $K$.

Every edge touches $K$. If its left end is unmarked, that end belongs to $K$. If the left end is marked and the edge is unchosen, the search followed it and marked the right end. If it is chosen, the marked left end could only have been reached from its own partner, so the right end is again marked.

#block(breakable: false)[
Each chosen edge contributes exactly one endpoint to $K$. Indeed, its ends are either both marked or both unmarked, since a marked right vertex leads back to its left partner. Every unmatched left vertex was marked at the start, and no unmatched right vertex was reached. So no unmatched vertex belongs to $K$. Hence $|K|=m$, the size of our final matching.
]

#idea[Extract the antichain][
  Keep each original name with neither copy in $K$. At most $m$ names were discarded, so at least $n-m$ remain. Two remaining names cannot be comparable, since their comparison edge would have neither endpoint in $K$. The remaining names form an antichain.
]

The matching gave $n-m$ chains, so an antichain cannot have more than $n-m$ elements. We have one that large. This proves Dilworth's theorem and certifies that the search really found a maximum matching.

#practice[
+ For the solid matching in the figure, identify the unmatched left copies. Run the final search and find $K$ and the resulting antichain.
+ A seven-element poset has a matching of size four in the two-column construction and an antichain of size three. What must its width and maximum matching size be?
+ In a total order of five elements, describe a matching that certifies the fewest chains. Why can no matching have size five?
+ A collection has eleven distinct objects, with a partial order on them. Prove that it has either an antichain of size four or a chain of size four. Would nine objects suffice?
][
+ The free left copies are $d$ and $e$. Both are maximal in the poset and have no outgoing comparison edges. Only those two left copies are marked. Thus $K$ consists of $a,b,c$ on the left. The remaining names $d,e$ form the antichain.
+ The four matches give $7-4=3$ chains, so the width is at most three. The given antichain attains three. A fifth match would give only two chains, contradicting that antichain. Hence four is maximum.
+ Link each element's left copy to the next element's right copy. The four links give one chain. The greatest element has no larger neighbor, so its left copy can never be matched.
+ If there is no four-element antichain, the width is at most three. Partition into at most three chains. Eleven elements cannot fit in three chains of at most three each, so one has at least four. Nine can consist of three unrelated chains of three. Any antichain then uses at most one per chain, so neither required subset exists.
]

= Maps that respect order

Sending a gallery job to its earliest day replaces a complicated diagram by a number. Which information survives? If one job precedes another, its number is smaller. Does a smaller number always signal a prerequisite?

Let $P$ and $Q$ be posets. A function $f:P -> Q$ is *order-preserving*, or *monotone*, if

$ x ≼ y quad => quad f(x) ≼ f(y). $

The first comparison uses the order on $P$, the second the order on $Q$. A constant function is monotone because every value is below or equal to itself. If we require $x ≺ y$ to imply $f(x) ≺ f(y)$, the map is *strictly increasing*.

#worked[An earlier day need not cause a later day][
  The earliest-day function $h$ is strictly increasing along strict dependencies. But in the gallery, B gets day one and C gets day two, even though C needs only A. The inequality $h(B)<h(C)$ fails to tell us whether B is a prerequisite of C.

  A linear extension gives distinct position numbers and still has this problem. Every pair receives a comparison of numbers, including pairs incomparable in the original order.
]

== Preserve and reflect

A map *reflects order* if $f(x) ≼ f(y)$ implies $x ≼ y$. A map that both preserves and reflects order is an *order embedding*. It keeps comparisons and incomparability intact.

An embedding is automatically one-to-one. If $f(x)=f(y)$, then both image comparisons hold. Reflection gives $x ≼ y$ and $y ≼ x$, hence $x=y$ by antisymmetry. An embedding onto all of $Q$ is an *order isomorphism*. It amounts to renaming the elements while keeping the same order.

== Record everything below an element

Write $↓x={z in P : z ≼ x}$ for the *principal down-set* of $x$. It contains $x$ itself. In a job order it records every job needed to finish $x$, including $x$.

#plate[
  #image("../art/order-theory-embed.svg", width: 97%, alt: "A four-element poset with a below c and d, and b below c. Each element maps to the set of all elements below it, including itself. The sets have the same order under inclusion.")
][The sets on the right are ordered by inclusion. Compare the sets of $c$ and $d$. Neither contains the other.]

If $x ≼ y$, then every predecessor of $x$ also precedes or equals $y$ by transitivity. Thus $↓x ⊆ ↓y$. Conversely if $↓x ⊆ ↓y$, the element $x$ belongs to $↓x$ and hence to $↓y$. This says exactly $x ≼ y$.

#idea[Every poset fits inside a family of sets][
  The map $x -> ↓x$ embeds $P$ into its power set ordered by inclusion. Its image is the collection of principal down-sets. An isomorphism onto that image need not reach every subset.
]

A map can also reverse comparisons. On divisors of twelve, the function $d -> 12/d$ interchanges 1 and 12, 2 and 6, 3 and 4. If $a ∣ b$, then $12/b ∣ 12/a$. This is an isomorphism from the divisor order to its dual. Applying the map twice gives back the starting divisor.

#practice[
+ In the four-element figure, find $↓c$ and $↓d$. Give a subset of the original poset that contains everything below its members but is not a principal down-set.
+ On pairs of real numbers with product order, consider $f(x,y)=x+y$. Is it monotone? Strictly increasing? An order embedding? Explain each.
+ Prove that a bijective monotone map is an order isomorphism exactly when its inverse is monotone.
+ Construct a bijective monotone map between two finite posets that is not an isomorphism. Try a two-element antichain and a two-element chain.
][
+ The sets are ${a,b,c}$ and ${a,d}$. The subset ${a,b}$ contains everything below either of its members, but has no greatest element. A principal down-set always has its generating element as greatest.
+ If both coordinates weakly increase, the sum weakly increases. If at least one increases strictly while neither decreases, the sum increases strictly. The map still fails to reflect order. For example, $(2,0)$ and $(0,3)$ are incomparable though $2<3$ for their sums.
+ If $f$ is an isomorphism, an inequality $u ≼ v$ in the target reflects to $f^(-1)(u) ≼ f^(-1)(v)$ by writing $u=f(x)$ and $v=f(y)$. Conversely, apply a monotone inverse to $f(x) ≼ f(y)$ to obtain $x ≼ y$. Together with preservation and bijectivity, this gives an isomorphism.
+ Send the two elements $a,b$ of the antichain to 1 and 2 respectively in the chain $1<2$. The only source comparisons are reflexive, so the map preserves them. But $1<2$ has no corresponding comparison between $a$ and $b$. The inverse fails to be monotone.
]

= Meets and joins

Two work orders request different supplies. A shared stock list must cover both requests. If stock lists are sets, their union is the smallest sufficient list. In a different order the operation might look like a maximum, a least common multiple or a coordinate-by-coordinate choice.

#idea[Lattice][
  The *join* $x ∨ y$ is the least upper bound of ${x,y}$. The *meet* $x ∧ y$ is its greatest lower bound. A poset in which every pair has both a meet and a join is a *lattice*.
]

In the power set of a fixed set, ordered by inclusion, joins are unions and meets are intersections. In a total order, joins are maxima and meets are minima. In the product order on pairs of real numbers, the join takes the larger value separately in each coordinate, and the meet takes the smaller.

#worked[An order where the join can exceed both inputs][
  Among the divisors of 12, take 4 and 6. Their common lower bounds are 1 and 2, with 2 greatest. Their only common upper bound is 12. Thus $4 ∧ 6=2$ and $4 ∨ 6=12$.

  For divisors of any positive integer $N$, the greatest common divisor is the meet. The least common multiple is the join because it divides every common multiple, including $N$. Both answers belong to the chosen divisor set.
]

Check the order itself each time. In a family of sets missing their ordinary union, the least available superset may be larger than that union.

== Recover the order from the operations

If $x ≼ y$, then $y$ is already the least common upper bound of $x,y$. Conversely if $x ∨ y=y$, then $x ≼ y$ because a join is an upper bound. The dual argument gives

$ x ≼ y quad <=> quad x ∨ y=y quad <=> quad x ∧ y=x. $

Both operations are commutative because interchanging the pair changes no bounds. They are idempotent, meaning $x ∨ x=x$ and $x ∧ x=x$. Both $(x ∨ y) ∨ z$ and $x ∨ (y ∨ z)$ are the least upper bound of all three elements, so the two expressions agree. This is associativity. The meet version follows by duality.

#worked[Absorption from a single inequality][
  Since $x ≼ x ∨ y$, the smaller of $x$ and $x ∨ y$ is $x$. Thus $x ∧ (x ∨ y)=x$. Reversing the inequalities gives $x ∨ (x ∧ y)=x$. These two laws are called absorption.
]

== Where familiar algebra fails

#plate[
  #image("../art/order-theory-lattices.svg", width: 98%, alt: "A five-element diamond has three incomparable middle points a, b, c between bottom zero and top one. A four-element square displays the subsets of a two-element set under inclusion.")
][Each diagram is a lattice. On the left any two distinct middle elements meet at 0 and join at 1.]

Power sets obey the distributive laws, including

$ x ∧ (y ∨ z)=(x ∧ y) ∨ (x ∧ z). $

An element belongs to the left side when it belongs to $x$ and to at least one of $y,z$. This puts it in one of the intersections on the right, and the reverse implication follows as well. Interchanging union and intersection gives the other distributive law.

Try the same identity in the five-element diamond. With $x=a$, $y=b$ and $z=c$, the left side is $a ∧ 1=a$, while the right is $0 ∨ 0=0$. This lattice fails distributivity. A *distributive lattice* satisfies both distributive laws.

#pagebreak()
== Complements need an ambient lattice

Suppose a lattice has least element 0 and greatest element 1. A *complement* of $x$ is any $y$ with $x ∧ y=0$ and $x ∨ y=1$. In a power set these requirements say that the two sets are disjoint and together fill the entire underlying set. Once $x$ is known, $y$ must consist of all remaining elements.

#worked[One, several or none][
  In the lattice of divisors of 12 the bottom is the integer 1 and the top is 12. The divisors 3 and 4 are complements. Their greatest common divisor is 1 and their least common multiple is 12.

  Could 2 have a complement? To have meet 1 its partner would have to be odd, leaving only 1 or 3. Their joins with 2 are 2 and 6, both below 12. So no complement of 2 exists. In the diamond on the previous page, a middle point has a choice of complements.
]

#practice[
+ In the product order on pairs, find the meet and join of $(2,7)$ and $(5,3)$. Why is the answer to each different from both inputs?
+ Order the family $∅$, ${1}$, ${2}$ and ${1,2,3}$ by inclusion. Find the join of ${1}$ and ${2}$. Is this family a lattice?
+ Prove monotonicity of join in one input. If $a ≼ b$, prove $a ∨ c ≼ b ∨ c$ without assuming distributivity.
+ Find two complements of $a$ in the diamond. Prove that in a distributive lattice two complements of one element must be equal.
][
+ The meet is $(2,3)$ and the join is $(5,7)$. Each uses one coordinate from each input, since the larger first coordinate and larger second coordinate occur in different pairs.
+ The only common upper bound of the singletons is ${1,2,3}$, so that is their join. Their meet is $∅$. Every other pair is comparable and therefore has a meet and join equal to the smaller and larger member. The family is a lattice.
+ The element $b ∨ c$ is above $b$ and therefore above $a$. It is also above $c$, so it is an upper bound for $a,c$. The least such bound $a ∨ c$ lies below or equals it.
+ Both $b$ and $c$ complement $a$. If $y,z$ both complement $x$ in a distributive lattice, then $y=y ∧ 1=y ∧ (x ∨ z)=(y ∧ x) ∨ (y ∧ z)=y ∧ z$. Interchanging $y,z$ gives $z=z ∧ y$. Commutativity now gives $y=z$.
]

= The order of finished work

A foreman writes “C and E finished” on the board. If these are the only finished jobs, something has gone wrong. C needs A and E needs both A and B. A complete record of finished work must reach downward through the order.

A subset $I$ of a poset $P$ is a *down-set*, also called an *order ideal*, if $y in I$ and $x ≼ y$ together imply $x in I$. We allow the empty down-set. Write $J(P)$ for the family of all down-sets, ordered by inclusion.

#worked[Two ways to describe a completed stage][
  Suppose jobs A, B, C and E are finished. In this down-set, C and E are maximal. They determine the whole set because $↓C union ↓E$ consists of A, B, C and E.

  More generally, every element of a finite down-set lies below one of its maximal members. Climb inside the set until no higher member remains. The maximal members form an antichain. Conversely, from an antichain take the union of the principal down-sets of its members. Its maximal elements are exactly the starting antichain.
]

Thus in a finite poset, antichains and down-sets correspond one to one. The empty antichain gives the empty down-set. A one-element antichain gives a principal down-set.

== Build a distributive lattice

If two progress reports are down-sets, their union and intersection are down-sets. A job in the union occurs in at least one report, along with all its prerequisites. A job in the intersection occurs in both, so its prerequisites occur in both. The meet and join in $J(P)$ are therefore ordinary intersection and union. In particular, $J(P)$ is distributive.

Can we go backward from a distributive lattice to an order of jobs that would produce it? Start with the divisors of 12.

#plate[
  #image("../art/order-theory-ideals.svg", width: 98%, alt: "Each divisor of twelve maps to the set of its divisors among two, three and four. The images are exactly the down-sets of the order with two below four and three independent.")
][Keep only the highlighted elements 2, 3 and 4 as jobs. In that smaller order, 4 requires 2 and 3 is independent.]

The divisor 6 is the join of 2 and 3. The top 12 is the join of 4 and 3. But 2, 3 and 4 cannot be made by joining two strictly smaller divisors. Those three elements carry enough information to reconstruct every divisor.

== Find the elements that cannot be split

Every finite nonempty lattice has a bottom 0, the meet of all its elements. Call $j$ *join-irreducible* if $j!=0$ and $j=x ∨ y$ always implies $j=x$ or $j=y$. Write $Q$ for these elements, retaining their old order. Every element $a$ is the join of the members of $Q$ below it.

To see this, regard 0 as the join of the empty set, since 0 is below every upper bound of the empty set. If $a$ is join-irreducible, use $a$ itself. Otherwise, for nonzero $a$, split it into a join of two strictly smaller elements. Keep splitting. The lattice is finite, so every branch ends. Joining all the resulting pieces gives $a$. Including any other irreducible elements below $a$ cannot raise that join.

#worked[The step that uses distributivity][
  Now assume the lattice is distributive. If $j$ is join-irreducible and $j ≼ x ∨ y$, then
  $ j=j ∧ (x ∨ y)=(j ∧ x) ∨ (j ∧ y). $
  Irreducibility forces $j=j ∧ x$ or $j=j ∧ y$. Thus $j ≼ x$ or $j ≼ y$. Repeating this reasoning shows that if $j$ lies below a nonempty finite join, it lies below at least one of the terms.
]

#pagebreak()
== Recover the whole lattice

Assign each element $a$ its set $I(a)={j in Q : j ≼ a}$. This is a down-set of $Q$. If $a ≼ b$, then $I(a) ⊆ I(b)$. Conversely if $I(a) ⊆ I(b)$, joining its members gives $a ≼ b$ by the reconstruction above. So the map is an order embedding.

For any nonempty down-set $D$ of $Q$, take $a$ to be the join of its members. Certainly $D ⊆ I(a)$. If $j in I(a)$, the distributive argument puts $j$ below a member of $D$, so $j in D$. When $D$ is empty its join is 0, with no irreducible elements below it. Hence every down-set is reached.

#idea[Finite representation theorem][
  Every finite nonempty distributive lattice is isomorphic to the lattice of down-sets of its join-irreducible elements. This is Birkhoff's representation theorem in the finite case.
]

#practice[
+ For a chain $p ≺ q ≺ r$, list all down-sets and their maximal elements. Compare their number to the number of antichains.
+ How many down-sets does a four-element antichain have? Which are principal?
+ In the divisor picture, verify that taking the join of 4 and 6 corresponds to union on the right. Check their meet too.
+ Apply the proposed reconstruction to the five-element diamond with three incomparable middle elements. Identify exactly where the distributive proof fails.
][
+ The down-sets are $∅$, ${p}$, ${p,q}$ and ${p,q,r}$. Their sets of maximal members are respectively $∅$, ${p}$, ${q}$ and ${r}$. A chain has no antichain with two members, so these are exactly its four antichains.
+ There are $2^4=16$ subsets. All are down-sets because no element has a strict predecessor. Each element generates just its own singleton, so four down-sets are principal.
+ The sets for 4 and 6 are ${2,4}$ and ${2,3}$. Their union ${2,3,4}$ represents 12, the join. Their intersection ${2}$ represents 2, the meet.
+ The three middle elements $a,b,c$ are join-irreducible and form an antichain. They have eight down-sets, more than the five starting elements. The problem occurs at $a ≼ b ∨ c=1$. We have neither $a ≼ b$ nor $a ≼ c$. The down-set ${b,c}$ has join 1, whose image also contains $a$.
]

= Add only what is forced

The crew wants to hang the art and asks which tasks to include in a work order. The request is just F. The smallest feasible work order includes A, B, C, E and F. We can expand any request in the same way.

#plate[
  #image("../art/order-theory-closure.svg", width: 84%, alt: "Job F is marked. Following links downward reaches C and E, then A and B. Jobs D, G and H are not needed.")
][Trace every downward route from F. The requested job and the jobs reached make the smallest down-set containing F.]

For a set $S$ of requested jobs, let $c(S)$ be the union of $↓x$ over all $x in S$. This is a down-set containing $S$. Any down-set containing $S$ must contain every $↓x$ for $x in S$, so it must contain $c(S)$.

#idea[Closure operator][
  A map $c$ from a poset to itself is a closure operator when it is *extensive* ($x ≼ c(x)$), *monotone* ($x ≼ y$ implies $c(x) ≼ c(y)$) and *idempotent* ($c(c(x))=c(x)$). An element is *closed* when $c(x)=x$.
]

The request map satisfies all three rules. It keeps the requested jobs. A larger request includes every prerequisite of the smaller one. And a second pass adds nothing, since the first pass already gave a down-set.

#pagebreak()
== Closed elements determine the operator

Let $c$ be any closure operator. For any $x$, the element $c(x)$ is closed by idempotence and is above $x$ by extensivity. If $z$ is another closed element above $x$, monotonicity gives $c(x) ≼ c(z)=z$. Thus $c(x)$ is the least closed element above $x$.

For sets ordered by inclusion this says we can intersect all closed supersets of $S$ to obtain $c(S)$. Every one of them contains $c(S)$, and $c(S)$ is itself among them.

#worked[When two requests together force a third][
  Take three tasks $p,q,r$. The only extra rule is that a request containing both $p$ and $q$ must also include $r$. Define $c$ by adding $r$ just in that case. This keeps all requests, respects inclusion and needs no second addition.

  The sets ${p}$ and ${q}$ are closed, yet their union is not. In the poset of closed sets, their join is the closure of the union, ${p,q,r}$. The meet is the ordinary intersection. For a closure operator on a power set, any intersection of closed sets is closed. Monotonicity keeps its closure inside every set in the family, and extensivity gives the reverse inclusion.
]

== A pair of maps behind a closure

Consider two posets $P,Q$ and monotone maps $L:P -> Q$ and $R:Q -> P$. They are called an *adjoint pair*, with $L$ on the left, if for every $x in P$ and $y in Q$,

$ L(x) ≼ y quad <=> quad x ≼ R(y). $

For requests, take $P$ to be all sets of jobs and $Q$ the down-sets. Let $L$ expand a request to the smallest down-set containing it. Let $R$ regard a down-set as just a set of jobs. Then $L(S) ⊆ I$ holds precisely when $S ⊆ R(I)$, since $I$ already includes all prerequisites of its members.

#pagebreak()
#worked[Rounding up][
  From real numbers to integers take $L(x)=ceil(x)$, the smallest integer at least $x$. For $R$, view an integer as a real number. Then $ceil(x)<=n$ exactly when $x<=n$ for integer $n$. Rounding up and returning to the real line gives a closure. For example, $2.3$ goes to 3, and repeating gives 3 again.
]

For any such pair, $R(L(x))$ is a closure on $P$. Taking $y=L(x)$ in the defining equivalence gives $x ≼ R(L(x))$. Taking $x=R(y)$ gives $L(R(y)) ≼ y$. Both maps are monotone, so their composition is monotone. To see idempotence, put $y=L(x)$ in the second inequality and apply $R$ to get

$ R(L(R(L(x)))) ≼ R(L(x)). $

The reverse inequality follows from extensivity applied to $R(L(x))$. By antisymmetry the two expressions agree.

#practice[
+ In the gallery expand the request ${C,G}$. Which jobs stay outside the closure?
+ On integers with their usual order let $c(n)=n+1$. Which closure rules hold and which fail? Give a counterexample to the failed rule.
+ On a power set, prove directly that if $I$ and $J$ are closed, their join among closed sets is $c(I union J)$.
+ For nonnegative integers let $L(n)=ceil(n/3)$ and $R(k)=3k$. Prove the adjunction and describe the associated closure. Compute it on 7, 8 and 9.
][
+ C needs A. G needs D and E, which in turn need A and B. Thus the closure is A, B, C, D, E and G. F and H remain outside.
+ Adding one is extensive and monotone. It fails idempotence, since $c(c(0))=2$ while $c(0)=1$.
+ The closure contains the union, so it is an upper bound for $I,J$, and idempotence makes it closed. Every closed upper bound contains their union and must therefore contain the least closed set above the union, namely $c(I union J)$.
+ The inequality $ceil(n/3)<=k$ is equivalent to $n/3<=k$, hence to $n<=3k$. The closure $R(L(n))=3 ceil(n/3)$ rounds up to the least multiple of three at least $n$. The three inputs 7, 8 and 9 all give 9.
]

= When does an update stop?

At the end of each day the foreman records the set of jobs completed so far. Tomorrow the crew adds every job whose prerequisites are now complete. On the first morning the set is empty. When will the record stop changing?

Write $T(S)$ for $S$ together with all jobs whose direct requirements belong to $S$. A job with no requirements is eligible even when $S$ is empty. If $S ⊆ U$, every job eligible from $S$ is also eligible from $U$, so $T$ is monotone. It is extensive because the old jobs stay on the record.

#plate[
  #table(columns: 3, align: center,
    [Day], [New jobs], [Record after update],
    [1], [A, B], [AB],
    [2], [C, D, E], [ABCDE],
    [3], [F, G], [ABCDEFG],
    [4], [H], [ABCDEFGH],
    [5], [None], [ABCDEFGH])
][Each row uses the record in the preceding row. A job becoming eligible during a day must wait until the next update.]

An element $x$ with $T(x)=x$ is a *fixed point*. The complete record is a fixed point of this update. The first pass was not a closure operation, since doing it twice added more jobs. Instead repeated updates reached a stable record.

== Start at the bottom

For a monotone map $T$ on any finite poset with least element $⊥$, set $x_0=⊥$ and $x_(n+1)=T(x_n)$. The first step satisfies $x_0 ≼ x_1$ because $x_0$ is least. Applying monotonicity repeatedly gives

$ x_0 ≼ x_1 ≼ x_2 ≼ dots.c. $

No strict increase can revisit a previous value. Finiteness forces equality at some step, and then all later values stay the same. This reasoning only needed monotonicity and the starting point. Extensivity on every input was unnecessary.

#pagebreak()
#worked[Why the answer is the least fixed point][
  If $z$ is any fixed point, then $x_0 ≼ z$. Whenever $x_n ≼ z$, monotonicity gives $x_(n+1)=T(x_n) ≼ T(z)=z$. Hence every entry lies below every fixed point. The entry where the sequence stabilizes is itself fixed, making it the least fixed point.
]

Starting at an arbitrary element can produce a different result. Consider the subsets of ${a,b}$ and let $T$ exchange the names $a$ and $b$. This is monotone, since relabeling preserves inclusion. Starting at ${a}$ produces ${b}$, then ${a}$ again. Neither singleton lies below the other, so monotonicity places no obstacle in the way of this cycle.

== Beyond finite orders

A *complete lattice* is a poset in which every subset has both a supremum and an infimum. This includes the empty subset. Every element is an upper bound of the empty set, so its supremum is the bottom $⊥$. Dually its infimum is the top $⊤$.

Every finite nonempty lattice is complete. Use repeated joins or meets for a nonempty subset, and take the bottom and top as just described for the empty case. The power set of even an infinite set is complete, since arbitrary unions and intersections serve as bounds.

On the chain $0,1,2,dots.c,∞$ with $∞$ larger than every integer in the chain, let $T(n)=n+1$ for finite $n$ and $T(∞)=∞$. Every nonempty subset has a least member. If bounded by a finite number it also has a greatest member. Otherwise its supremum is $∞$. Together with the bottom and top for the empty subset, this proves completeness. Every finite update from zero stays finite. The least fixed point still exists, though no finite number of updates reaches it.

#pagebreak()
== A fixed point by taking a bound

For a monotone map $T$ of a complete lattice to itself, collect all elements that move down or stay put. Write

$ A={x : T(x) ≼ x}, quad p=inf A. $

The top element belongs to $A$. For every $a in A$, we have $p ≼ a$, so $T(p) ≼ T(a) ≼ a$. Thus $T(p)$ is a lower bound of $A$ and $T(p) ≼ p$.

Apply monotonicity once more. Since $T(p) ≼ p$, we get $T(T(p)) ≼ T(p)$. This puts $T(p)$ in $A$. By definition of the infimum, $p ≼ T(p)$. The two inequalities give $T(p)=p$.

#idea[The fixed point argument][
  Every fixed point belongs to $A$, so the fixed point $p$ lies below all others. A monotone self-map of a complete lattice therefore has a least fixed point. Reading the proof in the dual order gives a greatest fixed point as well. These are consequences of the Knaster–Tarski theorem.
]

#practice[
+ On the chain $0<1<2<3<4$, take $T(x)=min(x+1,3)$. Trace the iteration from both ends. Which closure properties fail?
+ For the two-name exchange on subsets, find all fixed points. Explain why starting at the bottom and top finds different answers.
+ Give a monotone map on a finite poset with no fixed point. Which assumption of the bottom-start argument must be missing?
+ A finite dependency list has a circular mistake. Job A needs B, B needs A, and C needs nothing. Use the completed-work update $T$ from the lesson. Find the least and greatest fixed records and explain what the difference means for a crew starting with no work done.
][
+ From zero we get $0,1,2,3,3$. From four we get $4,3,3$. The only fixed point is 3. The map is monotone but fails extensivity at 4 and idempotence at 0, since one step gives 1 and two give 2.
+ Both $∅$ and ${a,b}$ stay unchanged. The two singletons exchange, so there are no others. Starting at the bottom or top immediately stays there, giving respectively the least or greatest fixed point.
+ Exchange two elements of a two-element antichain. It preserves all comparisons, since those consist only of equal pairs, and fixes neither point. This finite poset has no least element.
+ Starting from $∅$ adds C, after which neither A nor B can begin. The least fixed record is ${C}$. The full record ${A,B,C}$ is fixed too and is greatest. A stable record can describe work that the crew cannot reach from an empty start when the requirements are circular.
]

= Opening the gallery

The eight jobs return for the opening week. The supervisor wants three answers. How many progress records could arise? How many full one-person work lists are possible? If the captions must wait for the frames, how does the earliest opening day change with two installers or with unlimited help?

#plate[
  #image("../art/order-theory-gallery.svg", width: 83%, alt: "The original gallery. A and B are minimal, C requires A, E requires A and B, D requires B. F requires C and E. G requires E and D. H needs F and G.")
][Each job takes one day. Only completed jobs satisfy prerequisites. For a single installer, every day adds one job to the record.]

== A record forgets the order of arrival

Write ABC for the set of finished jobs A, B and C, always recording the letters alphabetically. It could have arisen by doing A then B then C, A then C then B, or B then A then C. These are three histories but just one record.

Every possible record is a down-set. Conversely every down-set can arise. First list its members in a linear extension of their induced order, then list all remaining jobs in a linear extension of theirs. No job in the first part needs a job in the second by downward closure. Thus the combined list is legal.

We can now count on the order of records, $J(P)$. Start at the empty record. Add any one job whose prerequisites have been met, drawing a link up to the resulting record. Whenever several histories produce the same record, give them the same vertex.

#plate[
  #image("../art/order-theory-states.svg", width: 92%, alt: "Nineteen down-sets of the gallery order arranged by size. Each has the number of histories leading to it. The empty set has count one and the complete set has count forty-two.")
][Each link adds one available job. The small number at the right of a record counts the routes up from the empty record.]

There are 19 records. From size zero to eight the counts are $1,2,3,3,3,3,2,1,1$. Why does a cover add just one job? Given down-sets $I ⊂ J$, each minimal job of $J ∖ I$ has all its strict predecessors in $I$. We can add that job alone.

#worked[Build the count from the bottom][
  Give the empty record count one. Every other count is the sum of the counts one link below. This works because each history has a unique last step.

  ABC gets $1+2=3$ from AC and AB. ABCE gets $3+2=5$ from ABC and ABE. ABCD gets $3+3=6$. By the symmetry exchanging the two sides of the gallery, ABDE gets 5. Thus ABCDE gets $5+6+5=16$.

  ABCDEF gets those 16 histories and five from ABCEF. ABCDEG also gets 21. All lists now add the missing job and then H, for a total of $21+21=42$.
]

== A new requirement

Suppose C must be complete before D can start. In the original order they were incomparable. One might guess half the old lists survive. That guess needs a reason. An incomparable pair by itself gives no guarantee that the two relative orders are equally frequent.

Here the relabeling that exchanges A with B, C with D and F with G, leaving E and H fixed, preserves every original comparison. Apply it to each old list. It turns a C-before-D list into a D-before-C list and reverses itself on a second application. Thus the two groups have equal size, and exactly 21 lists survive.

The earliest opening changes as well. The new chain A, C, D, G, H needs five days. Use A and B on day one, C and E on day two, D and F on day three, G on day four and H on day five. This attains five and uses at most two workers per day. With unlimited workers the former four-day schedule is gone. With two workers the best duration was already five.

#practice[
+ In the original order, how many full lists pass through record ABCDE? Explain why its printed number alone gives only part of this answer.
+ In the original order, how many lists finish F before D? Use the records in the diagram to locate the possible stage just after F, with D still unfinished. Are the two orders of F and D equally frequent?
+ Under the new rule C before D, how many of the original 19 records remain feasible? Identify each deleted record and explain your test.
+ Show that the revised order has width two. Give a partition into chains and a matching antichain.
+ Replace the new rule by a different requirement, F before D. How many one-person histories and how many days with unlimited workers are now required? Exhibit a shortest schedule and a lower bound.
][
+ Sixteen histories reach ABCDE. Both F and G are then eligible and must both precede H. Each prefix therefore has two endings, giving $16 times 2=32$ full lists through this record.
+ F requires A, B, C and E. Before D, neither G nor H can occur. Thus the record immediately after F must be ABCEF, reached by five histories. Only D, G, H can follow in that order. Just five lists have F before D, while the other 37 have D before F. Incomparability permits both but does not give equal counts.
+ Delete exactly the records containing D without C. They are BD, ABD, ABDE and ABDEG. If a record already contains C whenever D appears, all consequences of the new requirement are included because the old record was downward closed. This leaves $19-4=15$ records.
+ A, C, D, G, H form one chain and B, E, F form another. No antichain can take more than one from each. A and B are still incomparable, showing width two.
+ The second question counted exactly these five histories. The chain A, C, F, D, G, H forces six days. Take A and B together, then C and E together, then F, D, G and H on separate days. This reaches the six-day bound.
]
