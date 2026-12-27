#import "../press.typ": *
#show: course.with("graph-theory", 14, 17, [Can a ferry route visit every island once, and what changes if it must cover every crossing?])
#start[You can read a table, follow a sequence of instructions, add costs, and reason with even and odd numbers.][You will model networks, find and justify optimal routes, and test whether a schedule, pairing or drawing is possible.]

= Two maps of one network

Five islands are labeled A through E. A ferry line connects two islands in both directions. On each map below, list the islands you can reach from B on a single ferry. Then do this for A. A passenger claims the right map has a transfer point in the middle. How would you decide?

#plate[
  #image("../art/graph-theory-redraw.svg", width: 97%, alt: "Two layouts of the five vertices A through E. The same edges join A to B, C and D, and C to B and D. E stands alone. Two edges cross in the second layout.")
][A transfer requires a port, shown by a labeled circle. Crossing lines alone give no place to change ferries.]

In either map B has direct service to A and C. From A you can reach B, C and D directly. Follow the other lines and you will find the same list of connections in both drawings. E has no service in either.

== What a graph remembers

A *graph* consists of a set of *vertices* and a set of *edges* joining them. Here vertices are islands, and an edge is a pair of islands with a direct ferry. We write AB for the edge between A and B. In an undirected graph AB and BA describe the same edge. Two vertices joined by an edge are *adjacent*, or *neighbors*.

The graph in the figure has five vertices and five edges, AB, BC, CD, DA and AC. E is an *isolated vertex*. If we wrote down only the edges, E would vanish. Keep a list of vertices as well, especially when a missing service matters.

#idea[What the model assumes][
  Our default graph is finite, simple and undirected. A *simple* graph has no edge from a vertex to itself and at most one edge for each pair of distinct vertices. If two separate lines between the same ports matter, we can allow parallel edges. If travel is one way, we can give the edge a direction.
]

== Put the graph in a table

An *adjacency matrix* uses one row and one column for each vertex, in the same order. Enter 1 where the row vertex has an edge to the column vertex and 0 elsewhere. Try filling in the row for C before checking.

#plate[
  #table(columns: 6, align: center,
    [], [A], [B], [C], [D], [E],
    [A], [0], [1], [1], [1], [0],
    [B], [1], [0], [1], [0], [0],
    [C], [1], [1], [0], [1], [0],
    [D], [1], [0], [1], [0], [0],
    [E], [0], [0], [0], [0], [0])
][Read a row to find neighbors. The zeros down the main diagonal record the absence of loops.]

#worked[Same structure, new names][
  Another chart lists ports 1 through 5 and edges 12, 23, 34, 41 and 24. Can it represent the same pattern? Try mapping the two ports with three neighbors, A and C, to 2 and 4. Send B to 1, D to 3 and E to 5.

  The edges AB, BC, CD, DA and AC become 21, 14, 43, 32 and 24. That is the entire new list. A one-to-one relabeling that preserves both edges and missing edges is an *isomorphism*. It lets us transfer conclusions between networks with different names.
]

#practice[
+ Write the neighbor list for each vertex on the ferry maps. Which two vertices have exactly the same neighbors?
+ Why is the matrix symmetric across the diagonal? How many entries change if a new line BE opens?
+ Draw a graph on P, Q, R and S with edges PQ, QR, RP and RS. A friend draws a square with four sides and no diagonal. Both graphs have four vertices and four edges. Can a relabeling match them?
+ Two operators sail separately between A and B. One offers a return trip and the other sails only from B to A. Choose a model for counting direct destinations, then one for counting distinct services in each direction.
][
+ A has B, C and D. B has A and C. C has A, B and D. D has A and C. E has none. Thus B and D have the same neighbor list.
+ Every undirected edge gives a 1 in both orders. Opening BE changes two zeros to ones, in row B column E and row E column B.
+ The first graph has a triangle PQR and S hangs from R. R has three neighbors, while every vertex of a square has two. A relabeling preserves neighbors, so the drawings cannot match.
+ For destinations a single undirected edge AB suffices because both destinations are served. For services use one arrow from A to B and two parallel arrows from B to A, one for each operator on that journey.
]

= Count the ends

Five port managers each request direct service to exactly three other ports among the five. Could a planner satisfy all five? Sketching lines is tempting. First count the requests a new line would satisfy.

The *degree* $d(v)$ of a vertex $v$ is the number of edge ends at $v$. In a simple graph this is the number of neighbors. A new line adds one to each of two degrees. The five requests need a degree sum of 15. Each edge contributes two, so the plan is impossible.

#idea[The degree sum][
  Write $V$ for the vertex set, $E$ for the edge set and $|E|$ for the number of edges. Counting the ends by vertices and then by edges gives
  $ sum_(v in V) d(v)=2|E|. $
  The sum sign means to add one term for each vertex. The number of vertices of odd degree must be even, since an odd number of odd terms would make the sum odd.
]

== How far does a list of degrees take us?

#plate[
  #image("../art/graph-theory-degrees.svg", width: 93%, alt: "A six-vertex ring and two separate triangles. Each vertex has two neighbors in both drawings.")
][Both drawings have six vertices of degree two and six edges. Can a passenger get from A to F in each?]

On the ring you can reach every vertex from A. In the triangles you are trapped in A's triangle. Each graph passes the same degree test. Matching degree lists are a useful first check for isomorphism, but here the difference in reachability rules it out.

#worked[Build a graph with degrees 4, 3, 2, 2, 1][
  Give A the degree four. On five vertices it must join B, C, D and E. After drawing these edges, subtract one from each of their requests. The remaining requests for B, C, D and E are 2, 1, 1 and 0.

  Join B to C and D. Now every request is filled. The original sum was twelve, which predicts six edges. The construction uses four from A and two more from B.
]

An even sum is a necessary condition. A construction supplies the missing evidence of existence. The list $3,3,3,1$ has even sum, but each of the three vertices requesting three neighbors must join the fourth. The fourth would have degree at least three.

== Every possible link

In a *complete graph* on $n$ vertices, written $K_n$, each vertex has $n-1$ neighbors. Counting ends gives $n(n-1)$, so there are $n(n-1)/2$ edges. This is also the largest edge count possible on $n$ vertices in a simple graph.

The *complement* of a simple graph keeps the vertices and uses exactly the missing pairs as edges. Each vertex's old and new degrees add to $n-1$. The old and new edge counts add to the edge count of $K_n$. When a network is nearly complete, it may be easier to describe the complement.

#practice[
+ A graph on eight vertices has degrees $4,3,3,3,2,2,2,1$. How many edges does it have? How many vertices have odd degree?
+ Can seven vertices all have degree four? Give a construction or a proof of impossibility. Try putting the vertices on a circle.
+ A simple graph on six vertices has eleven edges. How many are in its complement? If a vertex has degree four in the original graph, what degree does it have in the complement?
+ A planner proposes degrees $5,5,2,2,1,1$ for six ports. Check the sum, then decide whether the plan can work. How does this differ from the five-port example at the start?
][
+ The sum is 20, so the edge count is ten. The three vertices of degree three and the one of degree one give four odd degrees.
+ Yes. Number seven points around a circle. Join each point to the next two in each direction. These are four different neighbors, and the rule agrees at both ends of every edge. There are $7 times 4/2=14$ edges.
+ The complete graph has $6 times 5/2=15$ edges. Four are missing. A degree-four vertex has one missing neighbor among the other five, so its complement degree is one.
+ The sum is 16, consistent with eight edges. Both degree-five vertices must join all the others. Every remaining vertex then has at least two neighbors, contradicting the two requests for one. The opening plan already failed the parity test.
]

= Reach the outer islands

Every ferry crossing takes one hour and transfers are immediate. Starting at A, find all ports reachable within two hours. Does a route to I in three hours exist? A short route on a drawing can still use many crossings.

#plate[
  #image("../art/graph-theory-layers.svg", width: 98%, alt: "Five distance layers from A. Layer one has B and C, layer two D, E and F, layer three G and H, and layer four I. The route through B, E and G is highlighted.")
][The column number counts crossings from A on a shortest route. D and E are neighbors in the same column.]

== Reading a route

A *walk* lists vertices with adjacent consecutive entries. Its length is the number of edges traversed. A *trail* repeats no edge. A *path* repeats no vertex. A *cycle* in a simple graph is a walk of at least three edges in which the only repetition is the final return to the starting vertex. Here B, D, E, B is a cycle. A, B, D, B, E is a walk but traverses BD twice.

Whenever a walk repeats a vertex, cut out the portion from one occurrence to the next. The walk still joins the same endpoints. Repeating this operation gives a path, so a shortest walk between distinct vertices is already a path. Its length is their *distance*.

== Search one layer at a time

Put A alone in layer zero. Mark its unvisited neighbors B and C as layer one. From all vertices of layer one, collect every unvisited neighbor in layer two. These are D, E and F. Both B and C find E, but we record it just once. Continue to G and H in layer three and I in layer four. This is *breadth-first search*.

Every vertex first marked in layer $j$ has a walk of length $j$ from A. Follow the chain of discoveries backward to see it. To see why a shorter route is impossible, take any walk from A. After zero steps we are in layer zero. At each step a neighbor of a marked vertex is marked no later than the next layer. After $k$ steps the endpoint has therefore been found by layer $k$. Three crossings cannot reach I.

#worked[Count shortest routes without listing them][
  Start A with count one. A shortest route must advance one layer at every step, so ignore the edge DE within a layer. At each later vertex add the counts of its neighbors in the preceding layer. The last edge distinguishes the groups being added.

  B and C each get one. D, E and F get 1, 2 and 1. G gets $1+2=3$, and H gets $2+1=3$. Thus I has six shortest routes, each of length four. One is #box[A, B, E, G, I].
]

A graph is *connected* when it has at least one vertex and each pair of vertices is joined by a path. The vertices reached from a start form its *connected component*. If search stops with unvisited vertices, begin again from one of them to discover another component. An isolated vertex makes a component of its own.

#practice[
+ Classify A, B, D, E, B, A as a walk, trail, path or cycle, giving every term that applies. Do the same for B, D, E, B, A, C.
+ Run the layer search from E. List every layer and give the distance to I. How many shortest routes to I start at E?
+ The line EG closes. Which layer numbers from A change? Recount the shortest routes to I.
+ Add an isolated port J. A friend says the graph now has two components because J has distance two from A. Which part of this statement is correct, and what would the search actually do?
][
+ The first sequence is a walk. It traverses AB twice, so it fails the trail test and repeats vertices as well. The second walk is a trail because the five edges differ. It repeats B and ends at C, so it is neither a path nor a cycle.
+ Layer zero is E. Layer one contains B, C, D, G and H. Layer two contains A, F and I. The two shortest routes to I go through G or H, each using two edges.
+ G is still reachable from D in three crossings, so no layer changes. G now has only one shortest route, via B and D. H still has three. I gets $1+3=4$.
+ The component count is two. From A the search exhausts the original nine vertices and stops without reaching J. There is no finite distance from A to J. Starting again at J finds just J.
]

= What breaks a route?

A storm may close one ferry line. Which closures would separate some ports from others? Compare this with closing a port and all its lines at once.

#plate[
  #image("../art/graph-theory-bridges.svg", width: 95%, alt: "Triangles ABC and CDE touch at C. Edges EF and FG form a tail attached to E. C, E and F are highlighted, as are EF and FG.")
][A trip can detour around a missing side of either triangle. There is no detour around EF or FG.]

An edge whose deletion increases the number of connected components is a *bridge*. A vertex whose deletion, together with its incident edges, does the same is a *cut vertex*. The bridges here are EF and FG. The cut vertices are C, E and F. Notice that every edge at C belongs to a triangle. C can still be a single point of failure.

#worked[Exactly the edges outside all cycles][
  If an edge belongs to a cycle, the rest of that cycle gives a detour between its ends. Replace any use of the edge by the detour. All previously connected pairs still have walks, hence paths.

  Conversely, if deleting an edge leaves its ends connected, take a path between them that avoids the edge. That path together with the edge forms a cycle. Thus an edge is a bridge exactly when it lies on no cycle.
]

== A connected graph with no spare edge

A *tree* is a connected graph with no cycles. Every edge in a tree is a bridge. There is exactly one path between any two vertices. For if two paths differ, follow them from their first divergence to the next place they meet, making a cycle.

To keep every port reachable using only some existing lines, repeatedly delete an edge on a cycle. Every deletion preserves connectivity and lowers the edge count. Eventually no cycle remains. The resulting tree, which contains all the original vertices, is a *spanning tree*.

In the diagram we could delete AB and CD. Each triangle had three edges and the tail had two, so the graph began with eight. The six remaining lines connect all seven ports. Would different choices of deletions give a different final edge count?

== Why a tree has one fewer edge than vertices

Start with $n$ separate vertices of a tree and put back its edges in any order. Each inserted edge joins two different components. If its endpoints were already connected, the old path together with the new edge would be a cycle in the tree. Each insertion therefore lowers the component count by exactly one. To go from $n$ components to one takes $n-1$ edges.

#idea[Three ways to recognize a tree][
  A connected graph with $n$ vertices has at least $n-1$ edges because it contains a spanning tree. With exactly $n-1$ edges it is already that tree. An acyclic graph with $c$ components has $n-c$ edges by the same insertion count, so $n-1$ edges also force connectivity in an acyclic graph.
]

#practice[
+ Delete vertex C from the diagram. List the resulting components. Then start over and delete just edge CE. How many components remain?
+ Produce two different spanning trees of the diagram. How many are possible? Explain why the two triangle choices are independent.
+ A network on nine ports has eight lines. Must it be a tree? Give a counterexample or a proof. What extra fact would settle the question?
+ A *leaf* is a vertex of degree one. Show that every tree with at least two vertices has at least two leaves. Consider the ends of a longest path.
][
+ Removing C separates A and B from D, E, F and G. There are two components. Removing only CE leaves a detour via D, so the whole graph stays in one component.
+ Delete AB and CD, or delete AC and DE. Both bridges must stay, and each triangle must lose exactly one side. Its other two sides still connect all three corners, regardless of the choice in the other triangle. Hence there are $3 times 3=9$ spanning trees.
+ A triangle separate from a path through six other vertices has $3+5=8$ edges and nine vertices. It is disconnected and has a cycle. Knowing either that the network is connected or that it has no cycles would force it to be a tree.
+ A longest path exists because the tree is finite. At either end there is at least one neighbor along the path. A second neighbor on the path would create a cycle. A neighbor off the path would extend it, contradicting maximal length. Each end is therefore a leaf, and the two ends are distinct.
]

= A least-cost cable

Six ports need a cable network. The number on an edge is the cost of laying that cable once. Any two ports must be able to communicate, possibly through others. Which cables should the islands buy?

#plate[
  #image("../art/graph-theory-cable.svg", width: 84%, alt: "Edges AB, BC, DE and EF cost 4, 2, 1 and 6 respectively. Vertical edges AD, BE and CF cost 3, 5 and 4. Diagonals DB and EC cost 2 and 3.")
][A missing edge means no cable can be laid on that pair. The figure gives nine possible cables.]

All costs are positive. In any connected choice with a cycle we can delete one edge of that cycle, keep connectivity and pay less. Thus the cheapest choice must be a tree. A spanning tree with minimum sum of edge costs is a *minimum spanning tree*.

== Pay for a connection between components

Kruskal's algorithm starts with each port in its own component. List all edges from lowest to highest cost, breaking ties in any order. Take an edge exactly when it connects two different current components. After each acceptance, merge those components. Stop when only one remains.

#worked[Trace the decisions][
  Take DE for 1 and BC for 2. Take DB for 2 to connect those pairs. The component containing D now contains B, C and E as well. Take AD for 3. Skip EC at 3, since E and C are already connected through D and B.

  At cost 4, skip AB because A and B are connected. Take CF to bring in F. The five accepted edges cost $1+2+2+3+4=12$. The five cheapest edges taken blindly would have left F out.
]

#plate[
  #image("../art/graph-theory-least.svg", width: 83%, alt: "The spanning tree uses DE, BC, DB, AD and CF. Their costs sum to 12.")
][The darker cables form one tree. Accepted edges never close a cycle.]

== Why a cheap early choice is safe

Keep this promise. Some minimum tree contains every accepted edge. Initially our list is empty, and a minimum exists because there are finitely many spanning trees.

Suppose the next accepted edge is $e$, joining different current components. Take a minimum tree $T$ that contains all earlier choices. If $T$ already uses $e$, the promise survives. Otherwise add $e$ to $T$. One cycle appears, consisting of $e$ and the old path between its ends.

That old path must leave the current component of the first end. Call one edge where it leaves $f$. None of our earlier choices can be $f$, since those edges stay within current components. Also $f$ costs at least as much as $e$. A cheaper edge joining different current components would already have been taken, because components only merge.

Remove $f$ from the cycle. We still have a spanning tree, its cost did not increase, and every promised edge remains, now along with $e$. The promise survives. At the last step our edges themselves form a spanning tree, so they attain the minimum. This is an *exchange argument*.

#practice[
+ Why can the algorithm finish on a connected graph? What does it produce on a disconnected graph?
+ If CF closes, find the new minimum cost. What role does EF play?
+ If EC drops to 2, find two minimum trees. How many are there?
+ Prove that an edge that is strictly costlier than every other edge of some cycle cannot belong to a minimum spanning tree. Use the claim to rule out BE in the original diagram.
][
+ With several components, connectivity supplies an edge between two of them. Otherwise no path could leave a component. Such an edge cannot have been skipped earlier, since its ends are still separate. In a disconnected graph the procedure exhausts all edges and gives a minimum tree in each component, together called a minimum spanning forest.
+ EF becomes the only edge to F. The earlier choices DE, BC, DB and AD still connect the other five vertices for 8. Adding EF costs 6, giving 14.
+ Keep DE, AD and CF. Choose any two of BC, DB and EC. For example, BC with DB or BC with EC both give cost 12. Each choice can occur under a tie order. DE is the unique cheapest edge leaving E, AD the unique cheapest leaving A and CF the unique cheapest leaving F. Omitting any one would allow a cheaper exchange on the path from that vertex. The two remaining edges must cost 2 each, so these three pairs give all three trees.
+ If a tree uses the costly edge, remove it. Its ends are now in two components. The rest of the cycle joins those ends, so some edge of it crosses between the components. Insert that cheaper edge to lower the cost. In triangle BDE the costs are 5, 2 and 1, ruling out BE.
]

= The fastest trip

Now the same numbers are travel times in minutes, and all the lines operate. A dispatcher at A needs the earliest possible arrival at every port. Follow the least-cost cable tree to F. It would send a traveler through D, B and C, taking $3+2+2+4=11$ minutes. The trip via D and E takes only ten.

#plate[
  #image("../art/graph-theory-cable.svg", width: 81%, alt: "The six-port network with times AB four, BC two, DE one, EF six, AD three, BE five, CF four, DB two and EC three.")
][The cost of a trip adds the edge times along one path. The other operating lines cost the traveler no time.]

== Keep the best arrival seen so far

Set A's label to zero and the others to $infinity$, meaning that no route has been recorded yet. A finite label is the time of a known route. To improve a neighbor's time, add the edge time to the label of the port we are leaving. Keep the smaller value. Whenever a label improves, write down which port supplied it.

#idea[Dijkstra's algorithm][
  Settle the unsettled vertex with the smallest finite label. Its time is now final. Try to improve the labels of every unsettled neighbor through it. Repeat until no finite unsettled label remains. This rule requires nonnegative travel times. For a single destination we can stop when it is settled.
]

#worked[From A, one settled port at a time][
  Settle A and record 4 at B and 3 at D. Settle D next. Reaching B via D takes 5, so keep 4. Reaching E takes 4. Now B and E tie. Choose B first. It gives C a time of 6. Then E gives F a time of 10 and offers C a slower time of 7.
]

#plate[
  #table(columns: 7, align: center,
    [Settled now], [A], [B], [C], [D], [E], [F],
    [A], [0], [4], [$infinity$], [3], [$infinity$], [$infinity$],
    [D], [0], [4], [$infinity$], [3], [4], [$infinity$],
    [B], [0], [4], [6], [3], [4], [$infinity$],
    [E], [0], [4], [6], [3], [4], [10],
    [C, then F], [0], [4], [6], [3], [4], [10])
][Each row shows all labels after processing the named port or ports. Traveling through C gives another route to F in ten minutes.]

== Why the smallest label is final

Assume every time settled so far is correct. This holds for A at zero. Consider the next port $v$ with smallest finite unsettled label. Imagine a faster path to it. Let $u$ be the first unsettled port on that path. Its predecessor was settled and offered $u$ a label at most the time taken along that part of the path.

The remaining edges take nonnegative time. Thus the label of $u$ would already be smaller than the label of $v$. This contradicts our choice of $v$. The argument applies each time we settle a vertex.

#plate[
  #image("../art/graph-theory-routes.svg", width: 86%, alt: "A shortest path tree uses AB, BC, AD, DE and EF. The recorded times from A to A through F are 0, 4, 6, 3, 4 and 10.")
][Following recorded predecessors backward from F gives F, E, D, A. Reverse the list to travel from A.]

#pagebreak()
== Three different requests

The fewest crossings, least total building cost and least travel time are different objectives. Breadth-first search minimizes the edge count. Kruskal's algorithm pays for all selected connections together. Dijkstra's algorithm adds times along each individual journey.

Choosing the quickest *next edge* can fail even for one journey. From A take the quickest edge to D, then the quickest unused option to E. From E, among unvisited ports, C is closer than F. The resulting trip A, D, E, C, F takes eleven minutes. The algorithm compares total time from A to every candidate, keeping several possible beginnings in play.

#worked[Find the assumption that matters][
  Try the same settling rule for *points spent* instead of time. Three one-way journeys are available. Going from S straight to T costs four points. Going from S to X costs six, and going from X to T earns five points, a cost of $-5$.

  After settling S, the labels are 4 at T and 6 at X. The rule settles T at 4 even though the route through X costs $6-5=1$. The proof needed the rest of a path to cost at least zero. Here the last edge gives a refund, which breaks that exact step.
]

#practice[
+ Find both fastest paths from A to F. Explain why recording only the first predecessor for a tie can hide a second optimum.
+ Restart at B. Give the settled times at all six ports and a fastest path to F. Record how E's label changes.
+ A traveler minimizes the number of edges from A to E. Show that two shortest paths by edge count have different travel times. Which would you choose for time?
+ Add the five edge weights of the highlighted shortest path tree. Explain why its total can exceed the minimum cable cost without contradicting either proof.
][
+ A, D, E, F takes $3+1+6=10$. A, B, C, F takes $4+2+4=10$. The only final edges are EF and CF. Each preceding port has just one fastest route from A. E offers F a time of ten first, so a rule that updates only on strict improvement keeps E and forgets C's tie.
+ From B the first labels are A at 4, C and D at 2, and E at 5. C offers E another 5 and F a 6. D improves E to $2+1=3$. No later improvement is possible. In order A through F the times are 4, 0, 2, 2, 3 and 6. A fastest trip to F is B, C, F.
+ There is no direct AE line. Both A, B, E and A, D, E take two crossings. Their times are $4+5=9$ and $3+1=4$. Choose the second for time.
+ AB, BC, AD, DE and EF cost $4+2+3+1+6=16$. The cable optimum is 12. The highlighted tree minimizes each journey from A, while the cable total also counts links irrelevant to any one journey. These are different quantities.
]

= Sail every line once

An inspector must check each ferry line exactly once. She may revisit ports. Can she return to her start? Trace the figure with a pencil, keeping a list of used edges. Try starting at A and taking the central loop first.

#plate[
  #image("../art/graph-theory-inspect.svg", width: 94%, alt: "A central four-cycle A B C D A with a triangle B E F B at the right and D G H D at the left.")
][The central loop closes at A while six lines remain. Look for visited ports that still have unused edges.]

An *Euler trail* uses every edge exactly once. A closed Euler trail is an *Euler circuit*. At any intermediate visit, entering and leaving use two different edge ends. For a circuit the last arrival pairs with the first departure as well. Every degree must therefore be even. In an open *Euler* trail, only the start and finish have unpaired ends. They are exactly the two odd-degree vertices. A trail that skips edges tells us less about degrees in the whole graph.

== How to join closed trips

#worked[Insert a loop where the trips meet][
  Write A, B, C, D, A. At B insert B, E, F, B before going on to C. At D insert D, G, H, D before returning to A. The circuit becomes
  $ A, B, E, F, B, C, D, G, H, D, A. $
  It has eleven vertex entries, hence ten crossings. Check the four edges of the central loop and the three sides of each triangle. Every edge appears once.
]

Why should this work on a larger network? Suppose all vertices with edges lie in one component, and every degree is even. Starting at a vertex with edges, keep following unused edges until you cannot continue. Away from the start, every previous arrival was paired with a departure. The latest arrival uses an odd number of ends there, so at least one end must remain unused. Thus the trip can only stop back at the start.

Set its edges aside. We have removed an even number of edge ends at every vertex. If any unused edges remain, some vertex on our trip touches one. Otherwise the old trip would be separated from all remaining edges, contrary to connectivity. Start a new trip there using only unused edges. The same parity argument makes it close. Insert it into the old trip. Repeating uses all edges because the supply is finite.

#idea[An exact test][
  For a graph with at least one edge, check that the vertices of positive degree are connected to one another. If so, zero odd degrees give a circuit, two give an open Euler trail, and any other number rules out both. Isolated vertices require no crossing.
]

== Give an open route a temporary last edge

Keep the connectivity requirement. When exactly two vertices have odd degree, join them by a temporary edge. Allow a second copy if that pair already has an edge. Now every degree is even, so construct a circuit. Cut it at the temporary edge and discard that edge. Reading the rest from one cut end to the other gives the required open trail.

This proof also explains when parity alone fails. Two disjoint triangles have only even degrees. A circuit cannot jump from one triangle to the other. The test needs connectivity among all edges.

#practice[
+ In the picture remove BC. Which two ports must be the ends of an Euler trail? Write one such trail.
+ The original graph gains a line EH. Identify the odd vertices. Add one further line between previously unconnected ports so that an open Euler trail remains possible. Justify your choice.
+ A tree has at least one edge. Prove that an Euler circuit is impossible. Give an example of a tree with an open Euler trail and one without either kind.
+ Suppose a connected network has exactly two odd ports P and Q and all costs are positive. A closed inspection may repeat lines and must cover every line. Explain why repeating a cheapest path from P to Q is enough and why its extra cost is minimal.
][
+ B and C become odd. Starting just after BC in the earlier circuit gives C, D, G, H, D, A, B, E, F, B. It uses the nine remaining edges once.
+ E and H become odd. Add EA, which is absent. E becomes even and A becomes odd, leaving A and H as the only odd vertices. The graph remains connected, so a trail between them exists.
+ A tree with an edge has a leaf, whose degree one is odd. A path has just two odd ends and is itself an Euler trail. A center joined to three leaves has degree three at the center and one at each leaf. Its four odd degrees rule out either kind.
+ Duplicate each edge of a cheapest P to Q path. The two odd ends gain one each and the intermediate vertices gain two, so a circuit exists. Conversely the extra copies in any closed inspection form a graph with precisely P and Q odd. Each component has an even number of odd degrees by the degree sum, so P and Q lie in the same component. The copies contain a path between them and cost at least the cheapest one.
]

= Visit every island once

The inspector hands the map to a tour guide. The guide wants each island to appear once, then to return to the start. Unused lines are fine. A *Hamilton cycle* is a cycle containing every vertex. A *Hamilton path* visits all vertices once without requiring the return edge.

Try the inspector's network from the last lesson. A Hamilton cycle would have to enter the triangle BEF through B and get back through B as well. Removing B from that cycle should leave a single path through all the other vertices, but E and F are now separated from the rest.

#idea[Two quick obstructions][
  In a graph with a Hamilton cycle, every vertex has at least two neighbors, the vertices just before and after it on the cycle. Deleting any one vertex leaves a connected graph because the rest of the cycle forms a path through all remaining vertices. A leaf or a cut vertex therefore rules out the cycle.
]

== Construct a tour on a grid

Use a grid with at least two rows and two columns. Each crossing joins horizontal or vertical neighbors one unit apart. Follow the numbers in the larger grid. The key choice is to hold the first column in reserve as a return lane.

#plate[
  #image("../art/graph-theory-tours.svg", width: 98%, alt: "A four by four grid with a numbered cycle that uses the left column to return. A three by three grid has alternating X and Y entries, with five X and four Y.")
][On the left, 16 is adjacent to 1. On the right, every edge changes the letter.]

#block(breakable: false)[
For an even number of rows and at least two columns, start in the upper left. Cross the top row, step down, and return only as far as column two. Keep weaving through columns two to the end. The bottom row goes left, so it finishes at column two. Move into the bottom left corner and go straight up the reserved column. Every vertex is used once before the return.
]

If the number of columns is even, turn the picture a quarter turn to use the same construction. What happens when both dimensions are odd?

#worked[An alternating count][
  Color alternate vertices X and Y as on a checkerboard. Every crossing changes the letter. A cycle must use equally many X's and Y's, since it alternates and returns to the starting letter. On the three-by-three grid there are five X's and four Y's, so a Hamilton cycle is impossible.

  More generally a rectangle with both dimensions odd has an odd number of vertices. They cannot split into equal color classes. This settles every rectangular grid with both dimensions at least two.
]

== Tests and constructions

A test that a graph passes may still leave the question open. The smaller grid has no leaf. It also has no cut vertex. Its eight boundary vertices form a cycle, and the center has four neighbors on that cycle. After deleting any single boundary vertex the remaining boundary is a connected path and still touches the center. Yet the count rules out the tour.

For a positive answer give a cycle and check consecutive pairs, including the final return. For a negative answer find a condition that every such cycle would have to satisfy and show why it fails.

#practice[
+ A square ABCD gains diagonal AC. Does the graph have a Hamilton cycle? An Euler circuit? An open Euler trail? Give evidence for each answer.
+ Number the smaller grid from 1 to 9 by rows, starting at the top left. Give a Hamilton path. Which letter must both ends carry?
+ A grid has five rows and six columns. Describe the return lane and the direction of the first three long runs in a Hamilton cycle.
+ Suppose deleting two vertices leaves a graph with three nonempty components. Can the original graph have a Hamilton cycle? Extend the argument to deletion of $k>=1$ vertices, with at least one vertex left.
][
+ The perimeter A, B, C, D, A visits every vertex once before returning. A and C have degree three, so an Euler circuit fails. The route A, B, C, D, A, C uses all five edges once and is an open Euler trail.
+ Follow 1, 2, 3, 6, 5, 4, 7, 8, 9. Each step joins neighbors. An alternating path using five X's and four Y's must start and finish with X, the more frequent letter.
+ Reserve the first row for the return. Start at the top left and travel down column one. Move right and go up column two only to row two, then right and down column three. Continue alternating. Column six ends at row two, so move to the top row and return along it.
+ No. Removing two vertices from a cycle leaves at most two path segments, counting a lone vertex as a segment. Extra edges can join segments but cannot split them further. In general each remaining segment starts just after a removed vertex in cyclic order, so there are at most $k$ segments and at most $k$ components.
]

= Colors for a timetable

Six island clubs want to hold meetings. An edge now means that the two clubs share a member, so they cannot meet at the same time. Can all six clubs meet in three time slots?

#plate[
  #image("../art/graph-theory-slots.svg", width: 93%, alt: "Five clubs form an outer cycle and all connect to a central club H. The outer cycle uses slots one, two, one, two and three. H takes slot four.")
][Compare the labels on the left with the assigned times on the right. Every edge must have different numbers at its ends.]

A *proper vertex coloring* assigns a color to each vertex so adjacent vertices receive different colors. Colors may stand for time slots, rooms or any other choice with the same conflict rule. The smallest number of colors that works is the *chromatic number*.

#worked[Four slots are necessary][
  Try alternating two slots around the outer five-cycle. Assigning 1, 2, 1, 2 to A through D leaves E next to both 1 and 2. The rim needs at least three slots. Since H touches every rim vertex, it needs a slot unused on the rim. This proves a lower bound of four. The displayed assignment achieves four, proving optimality.
]

== Exactly when do two colors work?

A graph is *bipartite* when its vertices split into two sets with every edge going from one set to the other. This is precisely a coloring with at most two colors. On a cycle the colors must alternate, so an odd cycle rules out such a split.

#block(breakable: false)[
For the reverse direction, assume there are no odd cycles. In each component, run breadth-first search. Color even layers one color and odd layers another. Adjacent vertices have layer numbers differing by at most one. If one were two layers farther away, the edge would give a shorter route.
]

Could two neighbors lie in the same layer? For every vertex except the start choose one parent in the preceding layer. Following parents back from the two neighbors, the chains eventually meet. Up to their first common vertex the two chains are disjoint and have equal length because they started at the same depth. These two chains together with the edge form an odd cycle, contradicting our assumption. So the layer coloring works.

#idea[An exact two-color test][
  A graph is bipartite exactly when it contains no odd cycle. The layer search constructs the two classes or supplies an odd cycle explaining why they cannot exist.
]

== A fast coloring can spend an extra slot

One simple rule handles vertices in some order, assigning the smallest positive integer unused by earlier neighbors. For a path A, B, C, D, the order A, D, B, C gives colors 1, 1, 2, 3 in that order. C sees B in slot 2 and D in slot 1. Processing the path in its natural order uses just 1, 2, 1, 2.

The rule always makes a proper coloring, since the later end of each edge checks the earlier one. If the largest degree is $Delta$, at most $Delta$ colors are blocked at any step, so $Delta+1$ colors suffice. The path shows why this upper bound may exceed the minimum.

#practice[
+ On the six-club diagram, remove the conflict EA. What is the new minimum? Give a lower bound and an assignment.
+ In a six-cycle A, B, C, D, E, F, A, add chord AD. Does a two-coloring still work? What if we add AC instead?
+ A manager assigns one slot per club and each club conflicts with at most three others. Explain why four slots always suffice. Give a network that actually needs four.
+ A graph contains no triangle. Must it be bipartite? If your answer is no, give a smallest counterexample and justify its size.
][
+ The outer vertices now form a path. Give A, C and E slot 1, B and D slot 2, and H slot 3. The triangle ABH requires three different slots, so three is minimal.
+ Alternating colors gives A, C and E one color and B, D and F the other. AD joins opposite colors, so it works. AC makes triangle ABC, an odd cycle, so two colors fail in that version.
+ Color clubs in any order. At most three previously used neighbor colors are forbidden, leaving at least one of four. Four clubs that all conflict with one another form $K_4$ and require four different slots.
+ A five-cycle has no triangle but cannot alternate two colors all the way around. A smaller simple graph with an odd cycle would have to contain a cycle of length three. Five vertices are therefore necessary.
]

= Pair crews with boats

Crews A through D each need one of four boats, X, Y, Z and W. A line means that a crew can operate that boat. Each boat takes at most one crew. On the left, three assignments are penciled in. Crew B has no available boat. Should we give up on B?

#plate[
  #image("../art/graph-theory-pair.svg", width: 96%, alt: "Initially A is assigned X, C is assigned Y and D is assigned Z. After rearrangement B has X, A has Y, C has Z and D has W.")
][Solid lines are assignments. Dashed lines are other permitted pairs. Trace the zigzag from B to W in the first diagram.]

A *matching* is a set of edges with no endpoint shared. The left matching is *maximal*. No further edge can simply be added. A *maximum* matching has the greatest possible number of edges, even if we must rearrange earlier choices.

#worked[Follow a chain of replacements][
  B needs X, which belongs to A. A could take Y from C. C could take Z from D. D could take W, which is free. The chain is
  $ B, X, A, Y, C, Z, D, W. $
  Replace the three currently assigned edges along it by the four unassigned ones. B gains a boat and no other crew loses its assignment. All four crews now have boats, the largest possible matching.
]

Such a path starts and ends at unmatched vertices and alternates unused and matched edges. It is called an *augmenting path*. Switching the edges works because each internal vertex gives up exactly one match and gains one. The two endpoints each gain one, increasing the matching size by one.

== A group can run out of options

Three crews limited to two boats cannot all sail, however many others are moored nearby. Write $N(S)$ for all boats any crew in a set $S$ can operate. Count shared boats just once.

#idea[Hall's marriage theorem][
  In a finite bipartite graph, there exists a matching covering every crew exactly when $|N(S)|>=|S|$ for every set $S$ of crews. The condition is necessary because matched crews in $S$ must use different boats from $N(S)$.
]

== Why checking groups is enough

Start at an unmatched crew. From each crew follow unused edges to boats. From each boat follow its matched edge back to a crew if possible. Mark a vertex on first reaching it and record its predecessor to reconstruct a path.

If the search finds a free boat, trace the path back and switch assignments. The matching grows. If it gets stuck, let $S$ be the reached crews and $R$ the reached boats. Every boat in $R$ has a matched crew in $S$, since no free boat was found. Every reached crew except the starting one arrived by a matched edge from a different reached boat. Hence $|R|=|S|-1$.

Every neighbor of $S$ is in $R$. We followed every unused edge, and each assigned boat was already reached. Conversely every boat in $R$ is a neighbor of a reached crew. Thus $N(S)=R$, a shortage forbidden by Hall's condition.

Under Hall's condition we can improve until every crew has a boat. Otherwise we eventually get stuck and the reached crews show which group needs another option.

#practice[
+ In the first diagram, why is the three-edge matching maximal? Why is it smaller than a maximum matching?
+ Remove the option DW. Give a set of crews violating Hall's condition and show that three assignments remain possible.
+ Three crews have options A with X or Y, B with Y or Z, C with X only. Begin with AX and BY. Write an augmenting path and the resulting matching.
+ Four crews each have at least three of four boats available. All four boats appear in at least one list. Prove that every crew can receive a boat. Give an example showing why the last assumption matters.
][
+ The only unmatched crew and boat are B and W, and BW is absent. Thus no edge can be added. The right diagram has four assignments, one more than the maximal matching on the left.
+ All four crews together have just X, Y and Z as neighbors. Four distinct assignments are impossible. AX, CY and DZ still cover three crews, so the maximum size is three.
+ Follow C, X, A, Y, B, Z. Replace AX and BY with CX, AY and BZ. Each internal vertex keeps one assignment and the endpoints become matched.
+ A set of one, two or three crews has at least three neighboring boats because even a single crew has three. The full set reaches all four by assumption. The empty set meets the condition as well. Hall's theorem gives a matching. If all crews have just X, Y and Z, the full set has only three neighbors and one crew must be left out.
]

= How much cargo gets through?

Harbor S sends cargo to T using one-way channels. Each boatload can transfer at intermediate harbors. A label such as #box[2/3] beside an arrow records two boatloads currently sent out of a capacity of three per hour. Read the current amount first and the limit second.

#plate[
  #image("../art/graph-theory-flow.svg", width: 98%, alt: "From S the flow sends four of four to A and one of three to B. A sends two to D and two to C. B sends one to C. C sends three to T and D sends two to T.")
][Check conservation at A and C. Five boatloads leave S per hour and five reach T.]

A *flow* assigns each directed edge a nonnegative amount at most its capacity. Every intermediate vertex must send out exactly what it receives. The *value* is the net amount leaving the source, equal to the net amount reaching the sink because all intermediate amounts cancel.

Can we send a sixth boatload? S can still reach B, and B can send more to C. But the arrow from C to T is full. A search that considers only unused forward capacity would stop here.

== Change a previous decision

At C, one of the boatloads arriving from A could instead go from A to D. That change frees a place for a boatload from B to use the full C to T channel. Think of the change as passing *backward* along the assignment from A to C. No boat needs to sail backward. We are revising the plan.

#block(breakable: false)[
#worked[Use a residual path][
  A forward step has room equal to capacity minus current flow. A backward step can cancel up to the current flow on that edge. Along the proposed changes we have

  #table(columns: 3, align: center,
    [Step], [Adjustment], [Available],
    [S to B], [Add to SB], [2],
    [B to C], [Add to BC], [1],
    [C to A], [Subtract from AC], [2],
    [A to D], [Add to AD], [1],
    [D to T], [Add to DT], [2])

  The smallest available amount is one. Make all five adjustments by that amount. At C, the increase from B cancels the decrease from A. At A, the decrease toward C is balanced by the increase toward D. Every intermediate vertex still conserves flow.
]
]

#plate[
  #image("../art/graph-theory-cut.svg", width: 93%, alt: "Updated flow sends six from S. A sends three to D and one to C. B sends two to C. A dashed boundary encloses S, A, B and C. The outgoing edges AD and CT are full.")
][The dashed border encloses S, A, B and C. Every delivery must cross it. The edges leaving it can carry at most six.]

== Prove that six is best

A *cut* splits the vertices into a set containing S and its complement containing T. Sum the capacities of the arrows leaving the source side to obtain the cut capacity. In the diagram only AD and CT leave the shaded set. Their capacities total $3+3=6$.

Sum net outflow over the shaded vertices. Internal arrows cancel, and intermediate ports contribute zero. The value is the flow leaving the set minus the flow entering it. It cannot exceed the outgoing capacity. A flow of six achieves this upper bound, so it is optimal.

== Find the cut when improvements stop

Start at zero flow on a finite network with nonnegative integer capacities. Search for an S to T path using the forward and backward allowances just described. These allowable moves form the *residual graph*. Use only moves with positive allowance. On a path from S to T, apply the smallest allowance to every move, adding on forward steps and subtracting on backward ones. This preserves all capacities and conservation. It raises the value by at least one, so the capacity out of S bounds the number of improvements.

When no path remains, let $R$ be the set reachable from S by residual moves. T lies outside. Each original arrow leaving $R$ must be full, or its forward move would reach another vertex. Each arrow entering $R$ carries zero, or its backward move would also leave $R$. Hence the value equals this cut's capacity. This proves the *max-flow min-cut theorem* for integer capacities and constructs a maximum flow.

#practice[
+ Rebuild the final flow from the first diagram. List the amounts on SB, BC, AC, AD and DT. Verify conservation at each intermediate port.
+ In the final diagram, find all ports reachable by residual moves from S. Can the search still reach A by canceling part of AC?
+ Increase only the capacity of DT from four to ten. What is the new maximum? Which cut settles the question?
+ Instead increase only the capacity of CT from three to four in the original network. Can seven get through? Give the strongest upper bound you can, then exhibit a matching flow. Try the source side containing just S and B.
+ Starting with the original capacities, increase both BC and CT by one. Determine the new maximum and explain why changing only one of those two edges would fail to give that improvement.
][
+ The amounts become 2, 2, 1, 3 and 3 respectively. A receives four and sends one plus three. B receives and sends two. C receives one plus two and sends three. D receives and sends three.
+ SB has one unit free, so reach B. BC is full, and B's only other residual move returns to S. Thus just S and B are reachable. A is unreachable in this final residual graph. Reaching A by canceling AC required reaching C first, and the earlier improvement filled BC.
+ The same cut with S, A, B and C has only AD and CT leaving it. Its capacity remains six because DT lies entirely outside. The existing six-unit flow still works, so the maximum stays six.
+ The cut with S and B on the source side has outgoing edges SA and BC with total capacity $4+2=6$. Seven is impossible. The six-unit flow already constructed is feasible even with the original CT capacity, so the maximum remains six.
+ The six-unit plan has spare room on SB. Use it to send one more unit along S, B, C, T, using the new capacity on BC and CT. This gives seven, equal to the entire capacity out of S. Raising CT alone leaves the six-unit cut with S and B. Raising BC alone leaves the six-unit cut with S, A, B and C.
]

= Can the lines avoid crossing?

Suppose cable crossings are expensive. Can four ports all connect to one another without a crossing? Draw the complete graph on four vertices as a square with both diagonals. Then try moving one port into the triangle formed by the other three.

#plate[
  #image("../art/graph-theory-plane.svg", width: 97%, alt: "The complete graph on four vertices first as a square with crossing diagonals, then drawn as triangle ABC with D inside. The second drawing labels the three inner regions and the outside.")
][In the right drawing B and C are joined along the bottom. All six pairs remain connected. Region 4 extends without bound.]

A *planar graph* admits some drawing in the plane in which edges meet only at shared endpoints. We can move vertices and bend edges. A particular crossing-free drawing is called a *plane graph*. Its *faces* are the regions left in the plane between the drawn vertices and edges. Count the outside region too.

In the crossing-free drawing, there are four vertices, six edges and four faces. Taking vertices minus edges plus faces gives $4-6+4=2$. Remove AD. Its neighboring faces merge, so edges and faces both decrease by one. The expression stays at two.

== Euler's formula

Write $v,e,f$ for the numbers of vertices, edges and faces. For any finite connected plane graph,

$ v-e+f=2. $

Here is a way to prove the formula. As long as a cycle exists, remove one edge of it. This preserves connectivity. A simple closed curve separates its inside from its outside, so the edge has different faces on its two sides. Removing it merges those faces and keeps $v-e+f$ unchanged.

The process ends in a tree with $v-1$ edges. A plane tree has only the outside face. To see this, peel off one leaf and its edge at a time. A dangling edge has a free end you can go around, so removing it opens no new connection between regions. A single remaining vertex has one face. Thus the expression at the end is $v-(v-1)+1=2$, and it had the same value all along.

== Count both sides of every edge

Trace the boundary of each face and count edge sides. A bridge has the same face on both sides and must be counted twice there. Every edge supplies two sides altogether, so all boundary lengths sum to $2e$.

For a connected simple plane graph with $v>=3$, each face has length at least three. A length-one face would need a loop. Length two would require parallel edges or a trip out and back on an edge with nothing else at either end. That last possibility would make the connected graph a single edge.

So $3f<=2e$. Substitute $f=2-v+e$ and rearrange.

$ 3(2-v+e)<=2e quad => quad e<=3v-6. $

#worked[Two networks that force crossings][
  In $K_5$ every pair of five ports is connected. There are ten edges, but $3 times 5-6=9$. A crossing-free drawing cannot exist.

  Now suppose each of three warehouses needs its own edge to each of three docks. This is the complete bipartite graph $K_(3,3)$. Its six vertices and nine edges pass the first bound. But every cycle alternates warehouse and dock, so a triangular face is impossible.

  Each face would have length at least four. From $4f<=2e$ and Euler's formula we get $e<=2v-4$. Six vertices would allow at most eight edges. Nine is too many.
]

These tests count necessary space in a drawing. A graph that passes an edge bound may still force crossings. Take $K_5$ and hang one leaf from it. The new counts satisfy $11<=3 times 6-6$, yet any crossing-free drawing would also draw the five original vertices and their ten edges.

#block(breakable: false)[
== Walk the same face on both sides of a bridge

#plate[
  #image("../art/graph-theory-faces.svg", width: 76%, alt: "A pentagon ABCDE is divided by AC and AD. A bridge from B to F ends inside triangle ABC. The shaded face uses the bridge twice.")
][Keep the shaded region on the same side as you follow its boundary. What happens at F?]

#worked[An edge appears twice][
  Start at A and follow A, B, F, B, C, A. At F the only way to continue is to turn around along the other side of BF. The shaded face has boundary length five. Two inner triangles contribute three each and the outside contributes five. This gives $5+3+3+5=16$ edge sides, twice the eight edges. The count $6-8+4=2$ supplies a separate check.
]
]

#practice[
+ In the drawing of $K_4$ remove AD, then BD. Give the new values of $v,e,f$. Does CD become a bridge? What changes if CD is also removed but D stays?
+ A connected plane graph has eight vertices and twelve edges. Find the number of faces and the average boundary length. Count the outer face.
+ Prove that a connected simple planar graph with at least three vertices has some vertex of degree at most five.
+ A plane graph has $c$ connected components and at least one vertex. Show that $v-e+f=1+c$. Think about adding a link between components through a common face.
][
+ After the two deletions the triangle ABC has D attached to C, giving $v=4$, $e=4$, $f=2$. CD is now a bridge. Removing it leaves D isolated, so $v=4$, $e=3$, $f=2$. The face count stays because the same face lay on both sides of CD. The graph now has two components.
+ Euler's formula gives $f=2-8+12=6$. The boundary lengths sum to $2 times 12=24$, so their average is four. Individual lengths need not all equal the average.
+ If every vertex had degree at least six, then $2e>=6v$ by counting ends. This gives $e>=3v$, contradicting the bound $e<=3v-6$. At least one degree must be below six.
+ Connect two components bordering the same face by an arc inside it. Such a pair exists while components remain separate. Travel from one component toward another and consider the open stretch between successive different components. A new connecting edge is a bridge, so it creates no face. After $c-1$ additions apply the connected formula $v-(e+c-1)+f=2$. Rearranging gives $v-e+f=1+c$.
]

= The last ferry proposal

Six island councils plan a joint service. Solid edges show the lines now in operation. The proposed express line AF is dashed. Edge labels give the cost of one crossing in either direction. Transfers cost nothing. The councils need three plans, one for daily connectivity, one for tourists and one for inspectors.

#plate[
  #image("../art/graph-theory-harbors.svg", width: 99%, alt: "The triangle ABC has costs AB two, BC one and AC four. Triangle DEF has DE two, EF one and DF four. CD costs two. A dashed new line AF costs five.")
][Copy this chart twice. Leave AF off one copy and include it on the other. Check each proposed trip against the correct chart.]

== The network as it stands

For a quiet day, each operating line charges a fee equal to the cost of one crossing. Keep every port connected at minimum total fee. The link CD is a bridge. It must stay. In each triangle the two cheapest sides suffice and are necessary for minimum cost. The selected lines form the path A, B, C, D, E, F, with fee $2+1+2+2+1=8$.

For the other two requests, restore all seven solid lines. A tourist wants a round trip visiting each port once. An inspector wants a closed walk covering every line at least once. Why does a bridge matter differently to these travelers?

#worked[Before the express service][
  A tour must cross from ABC to DEF and come back. The only line between them is CD, which a cycle cannot take twice. The tourist's request fails.

  For inspection, the seven edges cost 16 in all. The only odd vertices are C and D. Duplicate CD at cost 2 to make every degree even. A closed trip is C, A, B, C, D, E, F, D, C. Any closed trip reaching both sides must cross the bridge at least twice. The minimum inspection cost is therefore 18.
]

== Open AF and reconsider each objective

The fee-minimizing tree stays the same. Kruskal's algorithm has already connected every port before reaching any cost above two. A tourist can now follow A, B, C, D, E, F, A for cost 13. Is there a cheaper Hamilton cycle?

Both edges touching B must be used, since B has only two neighbors. The same holds for E. Now A and C each need one more edge in the tour. Using AC would close the triangle ABC and leave out half the ports. Thus AF and CD are forced. The displayed cycle is the only one up to direction and starting point.

Inspection becomes more expensive. There are eight lines costing 21 in total and four odd vertices A, C, D and F. We must pay for some repetitions. Pair A with C and D with F, adding a cheapest trip for each pair. The routes via B and E cost three each. This gives a closed inspection with cost $21+6=27$. Why should that pairing be best?

== A lower bound for every closed inspection

Look at the extra copies of lines traversed beyond the required first trip on each. These copies must contribute an odd degree at A, C, D and F and an even degree everywhere else. In their graph the component containing A must contain another odd vertex. Call it P. Select a path of extra copies between A and P, and remove the copies used by that path.

The two ends change parity and every internal degree changes by two. Exactly two odd vertices now remain. They must lie together in a component, so we can find a second path between them. Thus the extra copies contain two edge-disjoint paths in the graph of copies, pairing the four odd vertices. A line repeated several times has several separate copies available. Any other extra edges only increase the cost.

#plate[
  #table(columns: 3, align: center,
    [Pairing], [Shortest costs], [Sum],
    [AC and DF], [3 and 3], [6],
    [AD and CF], [5 and 5], [10],
    [AF and CD], [5 and 2], [7])
][A can be paired with any one of C, D and F. That choice determines the other pair.]

Check the table by measuring from A. The earliest costs at B, C, D and F are 2, 3, 5 and 5. From F the costs at E, D and C are 1, 3 and 5. The direct CD trip costs 2. Every possible pairing costs at least six. The extra paths through B and E attain it.

#worked[Hand the inspector a route][
  Duplicate AB, BC, DE and EF. One way to read the resulting circuit is
  $ A,B,C,A,F,E,D,F,E,D,C,B,A. $
  Check the consecutive pairs. Each of the eight lines occurs, and just those four duplicated lines occur twice. Adding their costs to 21 verifies the total of 27.
]

== What did the express line buy?

Adding a link keeps the old passenger routes available alongside new ones, so the cheapest fare between any two ports can only stay the same or fall. A requirement to inspect *all* lines changes with the network. Even though the bridge disappears as a point of failure, the cheapest closed inspection rises from 18 to 27. Always state which trips are compulsory before comparing plans.

#practice[
+ With AF operating, prove that closing any one line still leaves all six ports connected. Find two lines whose joint closure separates the two groups.
+ The councils may instead open BE at cost four, leaving AF absent. Find a Hamilton cycle and its cost. Show that the new cycle is forced up to reversal and start. Which proposal gives the cheaper tourist trip?
+ With AF present, schedule port maintenance so neighboring ports never close in the same slot. Prove a minimum number of slots and give the schedule.
+ The express operator offers a lower crossing cost of three for AF. Keep all other costs. Recompute the minimum closed inspection cost and identify the repeated lines. Justify optimality.
+ A planner claims that making an extra line compulsory must always increase the cheapest closed inspection. Design a small counterexample with positive costs. Explain how the new line changes which old edges must be repeated.
][
+ The Hamilton cycle includes every vertex. If its edge is removed the rest is still a spanning path. Removing a different edge leaves the cycle whole. Closing CD and AF together separates ABC from DEF because these were the only two crossing lines.
+ The only edges between the triangles are now CD and BE, so both are needed. A and F each have just two neighbors, forcing AB, AC, DF and EF. The resulting cycle A, B, E, F, D, C, A costs $2+4+1+4+2+4=17$. The AF proposal gives the cheaper tour at 13 despite its higher single crossing cost.
+ Triangle ABC needs three distinct slots. In slot one close A and D, in slot two B and F, and in slot three C and E. No listed pair is adjacent. In particular AF and CD each have their ends in different slots. Thus three suffice.
+ The eight lines now cost 19. Pairing AF and CD costs $3+2=5$, so duplicate those edges. AC and DF still cost three each. AD and CF each still cost five, since the route across AF followed by the two cheap sides of a triangle costs six. The three pairing totals are 5, 6 and 10. The minimum inspection cost is $19+5=24$.
+ Take the path P, Q, R with both edges costing three. A closed inspection must cross each bridge twice, costing twelve. Add PR at cost one. The triangle itself is a closed inspection of cost seven, which meets the sum of all costs. The new line allows the return without repeating either old edge.
]
