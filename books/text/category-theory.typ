#import "../press.typ": *
#show: course.with("category-theory", 18, 23, [Can two tiny test graphs reveal every possible schedule on a network?])
#start[You can compose functions, read a proof and work with sets, bases and linear maps.][Use diagrams to discover constructions, prove what makes them unique and build a network whose paths solve a scheduling problem.]

= When do two routes agree?

A musician measures each pitch in semitones from a reference note and records the result as an integer. Negative values mark pitches below the reference. An instrument has a row of twelve lights. Light 0 shows the reference and every octave of it. Light 1 shows pitches one semitone higher, and so on.

A tune moves up seven semitones. Can we update the lights from the old lights alone, after losing the octave information?

#plate[
  #image("../art/category-theory-pitch.svg", width: 94%, alt: "A square from integers to integers by f and from lights to lights by g, with vertical reduction maps r. On the right the two routes take 10 through 17 or 10 to light 5.")
][The top row keeps all pitch information. The bottom row has only twelve possible values. Follow each route from the upper left.]

Write $Z$ for the integers, $P = {0,1,…,11}$ for the lights and $r: Z -> P$ for the remainder on division by 12. Set $f(n) = n+7$ and $g(i) = r(i+7)$. The question becomes an equation of functions.

#worked[Check every pitch at once][
  Write $n = 12 q + i$ with $0 <= i < 12$. Then $n+7$ and $i+7$ differ by $12 q$, so their remainders agree. This gives
  $ r ∘ f = g ∘ r . $
  We read $g ∘ r$ from right to left. First find the light, then shift it. The same proof covers pitches below zero.
]

Here is the habit to carry through the book. Before tackling an equation, name the input and output of each step. A pitch goes into $r$, a light comes out. Thus $g$ must act on lights. Recovering a pitch from a light would raise a new question about the octave we meant.

The same bookkeeping will eventually tell us which states to include when we make a graph of possible schedules.

#pagebreak(weak: true)

== Keep the rules for joining arrows

A *category* $C$ has objects and arrows, also called morphisms. An arrow #box[$f: A -> B$] has source $A$ and target $B$. Write $C(A,B)$ or $"Hom"_C (A,B)$ for the collection of arrows from $A$ to $B$. Two arrows with the same source and target are *parallel*.

Each object $A$ has an identity $1_A: A -> A$. For every compatible pair $f: A -> B$ and $g: B -> D$ there is a specified composite $g ∘ f: A -> D$. The following two laws hold whenever the arrows fit.

#idea[The laws of a category][
  *Identity.* For $f: A -> B$ we have $1_B ∘ f = f = f ∘ 1_A$.

  *Associativity.* For three consecutive arrows,
  $ h ∘ (g ∘ f) = (h ∘ g) ∘ f . $
]

#plate[
  #image("../art/category-theory-composite.svg", width: 90%, alt: "A row A to B to C to D labeled f, g, h. A shortcut above joins A to C by g composed with f. A lower shortcut joins B to D by h composed with g.")
][Either shortcut gives the same arrow from $A$ to $D$ when combined with the remaining step. We can write $h ∘ g ∘ f$ unambiguously.]

In $"Set"$ the objects are sets and the arrows are functions. Composing with the function $x ↦ x$ on either side leaves all values unchanged. Both ways of composing three functions give $h(g(f(x)))$ on $x$, proving associativity. In $"Vect"$ we use real vector spaces and linear maps. Identities are linear, and composites of linear maps are linear. The very same calculation proves the laws.

#worked[Which arrows are allowed?][
  Every linear map $T: bb(R) -> bb(R)$ is determined by $a = T(1)$, since #box[$T(x) = x T(1) = a x$]. Each $a$ works. The function $x ↦ x+1$ is an arrow between the same underlying sets in $"Set"$. It sends zero to one, so it fails the test for an arrow in $"Vect"$.
]

#pagebreak(weak: true)

== A diagram makes a claim we can test

A square *commutes* when the two routes around it give equal composites. Its shape alone tells us the composites are parallel. Some diagrams will ask us to find the missing arrow that makes this equality hold.

Try to update the lights after replacing $f$ by $n ↦ floor(n/2)$. Pitches 0 and 12 start together at light 0 and end at lights 0 and 6. No function on lights can perform that update. We found the obstruction by looking for a distinction lost along one route.

#idea[A type check before a calculation][
  If $u: A -> B$ and $v: B -> D$, then $v ∘ u$ lies in $C(A,D)$. To compare it with a second expression, trace that expression back to its first input and forward to its last output. When writing several composites we often shorten $v ∘ u$ to $v u$, keeping the same order.
]

A word on size will save trouble later. In this book each $C(A,B)$ is a set. Such a category is *locally small*. A *small* category also has just a set of objects and a set of arrows altogether. We allow large categories such as $"Set"$, keeping track of the size of any family we collect into a set.

#practice[
+ Compute the four corners of the pitch square starting at $-15$. What happens if the transposition is any fixed integer $k$?
+ Let $u: A -> B$, $v: B -> D$, $w: A -> D$. Which of $v ∘ u$, $u ∘ v$, $w ∘ u$ is guaranteed to exist? Give an equation for the triangle to commute.
+ How many functions go from a two-element set to a three-element set? How many go from the empty set to each? Explain the counts.
+ Suppose $e: A -> A$ satisfies both identity laws for arrows incident with $A$. Use $1_A$ to prove $e=1_A$.
+ For a surjection $r: X -> P$ and a function $f: X -> X$, find a necessary and sufficient condition for some $g: P -> P$ to satisfy $g ∘ r = r ∘ f$. Is $g$ then unique?
][
+ The top row is $-15,-8$ and the bottom row is $9,4$. Adding $k$ to $12 q+i$ gives $12 q+(i+k)$, so the light becomes $r(i+k)$ for every integer $k$.
+ Only $v ∘ u$ always has matching middle objects. The others require $D=A$ or $B=A$ respectively. Commutativity says $v ∘ u = w$, an equality in $C(A,D)$.
+ Each of two inputs has three independent choices, giving $3^2=9$. From the empty set there is one function to each target. Its graph has no pairs and it meets every requirement on inputs.
+ By the identity law for $e$ we have $e ∘ 1_A = 1_A$. By the law for $1_A$, the left side is $e$. This also shows why identity arrows need no extra uniqueness axiom.
+ Require $r(x) = r(y) ⇒ r(f(x)) = r(f(y))$. If $g$ exists, apply $g$ to the first equality. Conversely, for $p in P$, define $g(p)$ as the common value $r(f(x))$ for $x$ with $r(x)=p$. Surjectivity supplies an input and the condition gives a single value. The required equation holds by construction and forces every one of those values.
]

= Order, paths and parallel arrows

A package can go from $a$ to $d$ by way of $b$ or $c$. A driver needs to know which route to take. A customer checking the delivery area cares whether a route exists. These questions suggest two categories built from exactly the same drawing.

#plate[
  #image("../art/category-theory-routes.svg", width: 96%, alt: "A diamond with edges f from a to b, g from b to d, h from a to c and k from c to d. The second diamond adds a single dashed comparison arrow from a to d.")
][On the left $g f$ and $k h$ record different paths. On the right both express the single comparison $a <= d$. Identity arrows are understood.]

== A category that remembers the route

A *directed graph* has a set of vertices, a set of edges and two functions giving each edge its source and target. Several edges may run from one vertex to another. An edge may even end where it starts.

The *path category* takes vertices as objects. An arrow is a finite list of consecutive edges from one vertex to another. At each vertex we include an empty path. Joining lists in travel order is associative because both groupings give the same ordered list of edges. Empty paths are identities.

#worked[Count all the arrows][
  The left diamond has four empty paths, four paths of length one and two paths of length two. There is no way to continue from $d$. These ten arrows exhaust the category. Adding a loop at $b$ would create infinitely many arrows, including a distinct path from $b$ back to itself for each number of circuits.
]

#pagebreak(weak: true)

== A category that remembers reachability

A *preorder* is a reflexive and transitive relation $<=$ on a set. Regard elements as objects and give $x$ exactly one arrow to $y$ if $x <= y$, none otherwise. Reflexivity supplies identities and transitivity supplies composites. Since two parallel arrows must agree, both category laws follow. Such a category is called *thin*.

Conversely, a small thin category defines a preorder by the existence of arrows. A *partial order* also requires $x <= y$ and $y <= x$ to imply $x=y$. A partially ordered set is called a *poset*.

#worked[From paths to comparisons][
  Say $x <= y$ if a path leads from $x$ to $y$. An empty path and concatenation prove reflexivity and transitivity. The diamond yields a partial order with nine arrows, including one from $a$ to $d$. If we add a return edge $d -> a$, all four vertices can reach one another. The preorder then fails antisymmetry.
]

== One object can have a great many arrows

A *monoid* is a set $M$ with an associative multiplication and a two-sided unit $e$. Form a category with one object $⋆$ and one arrow $⋆ -> ⋆$ for each element of $M$. Put $g ∘ f = g f$ using the multiplication of $M$. The identity arrow is $e$. Conversely, the arrows in a one-object category form a monoid under composition.

For example the arrows $X -> X$ in $"Set"$ form the monoid of *endomorphisms* of $X$. On the integers, doubling after adding one sends 0 to 2. Adding one after doubling sends 0 to 1. The order of composition matters even when every pair of arrows fits.

#idea[One test for a proposed category][
  The set of all arrows $A -> A$ must contain an identity and be closed under composition. Try using just the *nonzero* linear maps between vector spaces. The inclusion $x ↦ (x,0)$ and the projection $(x,y) ↦ y$ are both nonzero. Their composite is zero, so this proposal fails even before we test associativity.
]

#pagebreak(weak: true)

== Reverse the arrows

The *opposite category* $C^"op"$ has the objects of $C$. Each arrow $f: A -> B$ becomes $f^"op": B -> A$. The only way to read a reversed path is to reverse the order of its steps.
$ f^"op" ∘ g^"op" = (g ∘ f)^"op" . $
Reversing the two identity laws interchanges them. Reversing associativity gives associativity again. Hence the prescription gives a category. Reversing twice brings us back to $C$.

#plate[
  #image("../art/category-theory-opposite.svg", width: 82%, alt: "Two distinct arrows f and g point from A to B. On the right their formal opposites point from B to A.")
][An opposite arrow is a formal reversal. Even the function $∅ -> {0}$ has an opposite arrow in $"Set"^"op"$, although no function from a singleton to $∅$ exists.]

#practice[
+ List the arrows from $a$ to $d$ in the path category after adding a loop $j$ at $b$ to the original diamond. Include routes that skip the loop.
+ Give a category with exactly two objects and four arrows in which every pair of objects is comparable in both directions. Write its composition rule.
+ Make a category from positive integers, with an arrow $a -> b$ when $a$ divides $b$. Check the laws. What is its opposite?
+ What monoid occurs as the path category of a single vertex with a single loop? Describe the multiplication numerically.
+ A student declares $g f = k h$ in the diamond and adds a new edge $t: d -> z$. Which further equality is forced? Explain the general rule for imposing equations on paths.
][
+ The lower route gives $k h$. The upper routes give $g j^n f$ for $n=0,1,2,…$ with $j^0 = 1_b$. At $a$ choose $h$ or $f$. Only $f$ leads to $b$, where each extra traversal of $j$ adds one edge.
+ Use the preorder on the set ${x,y}$ with every pair related. Denote the unique arrow $i -> j$ by $a_(i j)$. Set $a_(j k) a_(i j) = a_(i k)$. The two diagonal arrows are identities, and both groupings of any triple have the same endpoints and hence agree.
+ Each integer divides itself. If $b = a m$ and $c = b n$ then $c = a (m n)$, so the required composite exists. Thinness proves the laws. The opposite has $a -> b$ when $b$ divides $a$.
+ Send each list of loops to its length. This is a bijection with the nonnegative integers. Concatenation adds lengths and the empty list contributes zero.
+ Composing on the left gives $t g f = t k h$. In general, replace either route by the other inside any longer path with compatible ends. Allow any finite sequence of such replacements, including none. This gives an equivalence relation preserved by adjoining paths on both sides. Thus composition on equivalence classes is well defined.
]

= Can an arrow be undone?

Set $i: bb(R) -> bb(R)^2$ by $i(x)=(x,0)$ and $p: bb(R)^2 -> bb(R)$ by $p(x,y)=x$. Sending a number into the plane and reading out its first coordinate gives the number back. Sending a point through these operations in the other order moves the point onto the horizontal axis.
$ p i = 1_(bb(R)), quad i p (x,y) = (x,0). $
We can recover the input of $i$ when we know its output. Recovering the input of $p$ is a different problem.

== Two directions of recovery

A *left inverse* of $f: A -> B$ is an arrow $l: B -> A$ with $l f=1_A$. A *right inverse* is an arrow $r: B -> A$ with $f r=1_B$. If the same arrow works in both directions then $f$ is an *isomorphism*, and we write $A ≅ B$.

#worked[Separate inverses must agree][
  Suppose $f$ has both a left inverse $l$ and a right inverse $r$. Place $f$ between the two candidates. By associativity,
  $ l = l 1_B = l (f r) = (l f) r = 1_A r = r . $
  Hence $f$ is an isomorphism. This calculation also proves that its inverse $f^(-1)$ is unique.
]

In $"Set"$ the isomorphisms are exactly the bijections. An inverse forces injectivity by applying it to equal outputs, and surjectivity because $b = f(f^(-1) (b))$. Conversely, assigning each output its unique input defines the inverse function of a bijection.

One-sided inverses can vary. Each projection $p_c (x,y) = x+c y$ is a left inverse of $i$. For different $c$ these disagree at $(0,1)$.

#idea[Which inverse is needed?][
  Look at the object on which recovery is promised. The equation $p i = 1_(bb(R))$ guarantees recovery for a number. A claim of recovery for a point would have to end with $1_(bb(R)^2)$. Even before trying a point such as $(0,1)$, the subscript tells you which claim is being made.
]

#pagebreak(weak: true)

== Test by cancellation

An arrow $m: A -> B$ is a *monomorphism* (mono) if $m u=m v$ implies $u=v$ for every pair $u,v: T -> A$. Dually an *epimorphism* (epi) $e: A -> B$ satisfies $u e=v e ⇒ u=v$ for every pair $u,v: B -> T$. The test object $T$ varies over the whole category.

#plate[
  #image("../art/category-theory-cancel.svg", width: 97%, alt: "At left a pair of arrows from T to A precedes m from A to B. At right e from A to B precedes a pair from B to T.")
][A mono can be cancelled after the parallel pair. An epi can be cancelled before it. Reversing every arrow interchanges the tests.]

An arrow with a left inverse is a *split mono*. Indeed $m u=m v$ implies #box[$l m u=l m v$], hence $u=v$. An arrow with a right inverse is a *split epi*, by the reversed argument.

#worked[Find all the monos and epis in Set][
  An injection $m$ lets us deduce $u(t)=v(t)$ from $m(u(t))=m(v(t))$ for every $t$. Conversely, any two inputs with the same image define arrows from a singleton. If $m$ is mono these arrows agree, proving injectivity.

  For a surjection $e$, suppose $u e=v e$. Fix $b in B$ and take $a$ with #box[$e(a)=b$]. Then $u(b)=u(e(a))=v(e(a))=v(b)$.

  If $e$ misses $b_0$, use functions from $B$ to ${0,1}$. Take $u$ constantly zero and $v$ equal to one only at $b_0$, zero elsewhere. They agree after $e$ but differ at $b_0$. Thus the epis are exactly the surjections.
]

The two tests use different witnesses. A single input picks out a point of $A$. A yes-or-no question on $B$ detects a missing output. Later we will need richer witnesses, including an entire directed edge, to detect what happens in a graph.

#pagebreak(weak: true)

== Can both cancellation tests pass?

The category $"Pos"$ has posets as objects and *monotone* maps as arrows. Such a map satisfies $x <= y ⇒ f(x) <= f(y)$. The condition survives composition and holds for identity maps. Here one whole poset is an object. Within a single poset viewed as a category, each element is an object.

#plate[
  #image("../art/category-theory-bijection.svg", width: 87%, alt: "The map preserves labels 0 and 1 between a discrete two-element order and a chain where 0 is below 1. Only the chain has a strict comparison.")
][An order with only equality comparisons is discrete. The map into the chain respects all comparisons in its source.]

This monotone bijection is both mono and epi. The same cancellation arguments as in $"Set"$ apply to any monotone test maps. Yet its inverse function would have to preserve $0 <= 1$ in a discrete order, where that comparison is false. The map has no inverse in $"Pos"$.

#practice[
+ In our plane example determine which of $i,p$ are mono, epi or isomorphisms in $"Vect"$. Give witnesses for failures.
+ Show that an isomorphism in a poset viewed as a category must be an identity. Which arrows in that category are mono and epi?
+ If $g f$ is mono, prove that $f$ is mono. Use the opposite category to deduce an assertion about epis.
+ Find an injection of sets without a left inverse. Show why the obstruction disappears for every injection with nonempty domain.
+ Let $m: A -> B$ be mono with a right inverse $r$. Use cancellation to show that $m$ is invertible. Explain why the poset example above is consistent with your result.
][
+ Since $p i=1$, $i$ is split mono and $p$ split epi. The second projection and the zero map coincide after $i$ but differ at $(0,1)$, so $i$ is not epi. The maps #box[$x ↦ (0,x)$] and $x ↦ (0,0)$ become equal after applying $p$, so $p$ is not mono. Neither arrow is invertible, as an inverse would give both cancellation properties.
+ Arrows in both directions imply mutual comparison, hence equality by antisymmetry. The unique endomorphism is the identity. Every arrow is mono and epi because any parallel pair already agrees.
+ From $f u=f v$ obtain $(g f) u=(g f) v$ and cancel to get $u=v$. Reversal makes $f^"op" g^"op"$ mono when $g f$ is epi, hence $g^"op"$ is mono, so $g$ is epi.
+ The injection $∅ -> {0}$ admits no return function. For an injection $i: A -> B$ with $a_0 in A$, send every point in the image to its unique preimage and all remaining points to $a_0$. The resulting function $l$ has $l i=1_A$.
+ We have $m (r m) = (m r) m = m = m 1_A$. Cancel $m$ to get $r m=1_A$. The monotone bijection has no monotone right inverse, since the only right inverse of a bijection is its inverse function.
]

= Functors carry the calculations

Take the diamond of routes in Lesson 2. Label its four vertices by the positive integers $1,2,3,6$ as shown. A driver following any path can now read off a true divisibility statement, even if the path has many steps.

#plate[
  #image("../art/category-theory-functor.svg", width: 96%, alt: "The path diamond maps a,b,c,d to 1,2,3,6 respectively. Each of the two paths from a to d yields the arrow that 1 divides 6.")
][The assignment sends two paths to a single comparison. Would the same assignment work with 5 in place of 6?]

#idea[Functor][
  A *functor* $F: C -> D$ assigns an object $F A$ to each object $A$ and an arrow $F f: F A -> F B$ to each $f: A -> B$. It obeys
  $ F(1_A) = 1_(F A), quad F(g ∘ f) = F g ∘ F f . $
  We can calculate along a path first or transport its individual steps and then calculate.
]

For a path category we can freely pick images of vertices and compatible images of generating edges. Each path must then go to the composite of its edges in order, with empty paths sent to identities. The laws follow from associativity and identities in the target. This is the unique extension of the choices to a functor.

For a category made by imposing equations on paths, the chosen images must satisfy those equations too. Thus a functor out of the commuting diamond must send the two routes to equal arrows.

#pagebreak(weak: true)

== A construction with two directions

Write $P(X)$ for the set of all subsets of $X$. A function $f: X -> Y$ induces two very useful functions. For $S ⊆ X$ and $T ⊆ Y$ put
$ f_! (S) = {f(x) | x in S}, quad f^* (T) = {x in X | f(x) in T}. $
These are the *direct image* and *inverse image*. The second construction uses the forward rule for $f$ even when $f$ has no inverse.

#plate[
  #image("../art/category-theory-subsets.svg", width: 94%, alt: "Both a and b map to x, and c maps to y. The shaded pair a,b is exactly the preimage of x. Direct image acts from P(X) to P(Y) and preimage in reverse.")
][Taking the image of ${a}$ and pulling back again gives ${a,b}$. The original singleton has grown.]

The identities on $X$ induce identity functions on $P(X)$. For $X ->^f Y ->^g Z$ the image of $S$ under the composite consists of all $g(f(x))$ with $x in S$. So #box[$(g f)_! = g_! f_!$]. The direct image construction gives a functor $"Set" -> "Set"$.

#worked[Where the reversal comes from][
  For a subset $W ⊆ Z$, membership of $x$ in $(g f)^* (W)$ means $g(f(x)) in W$. Equivalently $f(x) in g^* (W)$, or $x in f^* (g^* (W))$. Thus
  $ (g f)^* = f^* g^* . $
  Inverse image gives a functor $"Set"^"op" -> "Set"$. Such a functor is called *contravariant* in the original set. A direction-preserving functor is called *covariant*.
]

The two directions already suggest different questions. A direct image asks which outputs occur. An inverse image asks which inputs pass a given test on the output. We will compare these questions again in Lesson 15.

#pagebreak(weak: true)

== Which arrows survive?

For each pair of objects a functor defines a function
$ C(A,B) -> D(F A, F B), quad f ↦ F f . $
If all these functions are injective, $F$ is *faithful*. If all are surjective it is *full*. If all are bijections it is *fully faithful*.

#worked[Forget the vector space structure][
  The functor $U: "Vect" -> "Set"$ takes each space to its underlying set and each linear map to its function. Identity and composition use precisely the same functions. Two linear maps agreeing on all vectors are equal, so $U$ is faithful. Translation by one on $bb(R)$ lies outside the image of the corresponding arrow set, so $U$ fails fullness.
]

A functor can also forget names without losing a single arrow between any fixed pair. Send the two mutually comparable objects of Lesson 2, Exercise 2, to the sole object of the one-arrow category. Every arrow set has one member on both sides, so this functor is fully faithful. It identifies two objects.

For posets viewed as categories, functors are precisely monotone maps. Each required comparison must exist in the target, which is exactly monotonicity. Thinness then proves the functor laws. In particular, every such functor is faithful. Fullness says $F x <= F y ⇒ x <= y$.

#practice[
+ Answer the question below the first diagram. Find a different positive label for $d$ that works. Is the pictured functor faithful?
+ Prove that every functor preserves isomorphisms. Does a faithful functor always detect them? Try $"Pos" -> "Set"$.
+ Show that a functor between one-object categories amounts to a multiplication-preserving, unit-preserving function on monoids.
+ Determine when $f^* (f_! (S)) = S$ for all $S ⊆ X$. Determine when #box[$f_! (f^* (T)) = T$] for all $T ⊆ Y$.
+ If $F$ is fully faithful and $F f$ is invertible, find an inverse for $f$. Identify exactly where you use each hypothesis.
][
+ The final label has to be divisible by both 2 and 3. This rules out 5. Any positive multiple of 6 works, for example 12. The two paths from $a$ to $d$ have the same image, so the functor fails faithfulness.
+ Apply $F$ to the two inverse equations. The resulting equations say that $F(f^(-1))$ is an inverse for $F f$. The forgetful functor on posets is faithful because functions determine the arrows. The monotone bijection of Lesson 3 becomes an isomorphism of sets although it has no monotone inverse.
+ There is just one object choice. The arrow function must satisfy #box[$F(g f)=F(g)F(f)$] and send the unit to the unit. Conversely these are exactly the two functor laws for the unique object.
+ The first expression collects all inputs sharing an output with some member of $S$. It equals $S$ for every $S$ exactly when $f$ is injective, as singleton sets detect every collision. The second is $T ∩ f_! (X)$, which equals $T$ for every $T$ exactly when $f$ is surjective. Take $T=Y$ for necessity.
+ Fullness gives $g: B -> A$ with $F g = (F f)^(-1)$ for $f: A -> B$. Thus #box[$F(g f)=1_(F A)=F(1_A)$] and $F(f g)=F(1_B)$. Faithfulness turns these image equalities into $g f=1_A$ and $f g=1_B$.
]

= A square for every arrow

There is a way to turn an element of *any* set into an ordered pair of its elements. Duplicate it. If a function changes the element first, duplicating the result gives the same pair as applying the function to both copies. The recipe survives every change of set.

Let $I$ be the identity functor, leaving every object and arrow unchanged. Define $Q: "Set" -> "Set"$ by $Q X = X × X$ and $Q f = f × f$, where #box[$(f × f)(x_1,x_2) = (f(x_1),f(x_2))$]. Identity and composition act separately on each coordinate, so this is a functor.

#plate[
  #image("../art/category-theory-natural.svg", width: 98%, alt: "Left square with vertical components alpha at X and Y, horizontal arrows F f and G f. Right square has ordinary function f, its pair map and the two diagonal maps.")
][On the right each route sends $x$ to $(f(x), f(x))$. The left square records the general pattern.]

#idea[Natural transformation][
  For functors $F,G: C -> D$, a *natural transformation* $α: F ⇒ G$ specifies one arrow $α_X: F X -> G X$ for each object $X$. For every #box[$f: X -> Y$] the *naturality equation* is
  $ G f ∘ α_X = α_Y ∘ F f . $
  We call the arrows $α_X$ its components.
]

The diagonal maps $Δ_X (x)=(x,x)$ give a natural transformation $Δ: I ⇒ Q$. The arrows $f$ being tested include every function between sets, including functions that identify several inputs.

#pagebreak(weak: true)

== A vector as a rule for reading functionals

Write $V^*$ for the *dual space* of real linear functions $φ: V -> bb(R)$. A linear map #box[$T: V -> W$] transports a functional on $W$ back to $V$ by composition.
$ T^*: W^* -> V^*, quad φ ↦ φ ∘ T . $
The result is linear in $φ$. Pulling back along two maps reverses their order by associativity, and pulling back along the identity changes nothing. Thus duality is contravariant. Applying it twice gives a covariant functor with $V ↦ V^(**)$ and $T ↦ T^(**)$.

Fix a vector $v in V$. You can read every functional on $V$ by evaluating it at $v$. This defines an element of $V^(**)$ because evaluation respects sums and scalar multiples of functionals. Define
$ j_V: V -> V^(**), quad j_V (v)(φ)=φ(v) . $
This map is linear in $v$ by linearity of $φ$.

#worked[Test naturality on a functional][
  Both $T^(**) j_V$ and $j_W T$ take values in $W^(**)$. To compare their values at $v$, feed those values any $ψ in W^*$.
  $ (T^(**) j_V (v))(ψ)
    = j_V (v)(T^* ψ)
    = ψ(T v)
    = j_W (T v)(ψ). $
  Agreement on every $ψ$ gives equality of the two functionals. Varying $v$ proves $T^(**) j_V = j_W T$ for every linear map $T$.
]

For a finite basis $e_1,…,e_n$, let $e^i$ read the $i$th coordinate. Every functional is the sum of its values on $e_i$ times $e^i$, and these coordinate functions are independent by evaluation on the $e_i$. They form a basis of $V^*$. Now $j_V (e_i)$ reads the $i$th coordinate in that basis. Thus $j_V$ sends a basis to a basis, making it invertible in finite dimensions.

#idea[Where did we choose coordinates?][
  A basis helped prove invertibility, yet $j_V$ was already specified by $v$ and evaluation. In the plane the vector $(2,3)$ gives the reader $φ ↦ φ(2,3)$. Applied to $φ(x,y)=5x-y$ it returns 7. A different basis can change every coordinate in that calculation while leaving the answer unchanged.
]

#pagebreak(weak: true)

== Put two squares together

Given $α: F ⇒ G$ and $β: G ⇒ H$, compose at each object. The proposed transformation $β α: F ⇒ H$ has component $β_X α_X$. Draw the two naturality squares sharing their row for $G$.

#plate[
  #image("../art/category-theory-paste.svg", width: 77%, alt: "Three rows carry F f, G f and H f. Vertical arrows are alpha from F to G and beta from G to H. Dashed curves join top to bottom.")
][The dashed composites give the sides of the outside square. Moving the horizontal step down one row uses one naturality equation.]

For $f: X -> Y$ calculate
$ H f ∘ β_X ∘ α_X
  = β_Y ∘ G f ∘ α_X
  = β_Y ∘ α_Y ∘ F f . $
Thus the composite is natural. Identity components give identity transformations. The two category laws hold component by component. When $C$ is small, we obtain the *functor category* $[C,D]$, with functors as objects and natural transformations as arrows. The family of components ranges over a set of indices. Write $"Nat"(F,G)$ for its arrow set.

#worked[When can a transformation be reversed?][
  If each $α_X$ has an inverse, multiply the naturality equation on the left by $α_Y^(-1)$ and on the right by $α_X^(-1)$. This gives
  $ α_Y^(-1) ∘ G f = F f ∘ α_X^(-1) . $
  The component inverses are therefore natural. Conversely an inverse transformation supplies inverses at each object. Such an $α$ is a *natural isomorphism*, written $F ≅ G$.
]

#pagebreak(weak: true)

== A recipe that cannot be natural

Try to choose one element of every nonempty set, compatibly with every function between them. A *constant functor* at a singleton $1$ sends all sets to $1$ and all functions to its identity. The desired choices would give a transformation from this constant functor to the identity on nonempty sets.

#worked[One symmetry rules out all choices][
  Let $s$ interchange the two members of $X = {0,1}$. Naturality for $s$ demands that the chosen element $c_X$ satisfy $s(c_X)=c_X$. Neither element does. The obstruction already occurs within this one set, even though either element can be selected in isolation.
]

Now change the objects to *pointed sets*, sets $X$ with a specified $x_0 in X$, and allow only functions preserving that point. The rule $X ↦ x_0$ is natural as a choice in the underlying sets, precisely because each permitted function sends the chosen point to the chosen point of the target. An extra piece of structure has changed the arrows we must test.

A useful way to search for natural constructions is to start with symmetries and then test arrows that collapse or include objects. The second exercise shows how the smallest nonempty set can control all the others.

#practice[
+ Give two natural transformations $Q ⇒ I$ and prove that they are different.
+ Prove that every natural transformation $α: I ⇒ I$ on $"Set"$ is the identity. Use maps from a singleton, and account for the empty set.
+ In the diagonal example classify all natural transformations $I ⇒ Q$. Which are natural isomorphisms?
+ For $T: bb(R)^2 -> bb(R)$ given by $T(x,y)=2x-y$ and $ψ(t)=3t$, compute $T^* ψ$ and evaluate $T^(**) j_(bb(R)^2) (1,4)$ on $ψ$.
+ Regard the chain $0 < 1$ as a category $J$. Describe the objects and arrows of $[J,"Set"]$. Identify the condition on an arrow for it to be invertible.
][
+ Consider the two projections #box[$(x,y) ↦ x$] and #box[$(x,y) ↦ y$]. Projecting after #box[$f × f$] applies $f$ to the selected coordinate, just as projecting first and then applying $f$ does. The projections differ on $(0,1)$.
+ For each $x in X$ take $u: 1 -> X$ with value $x$. The only map $1 -> 1$ is its identity. Hence $α_X u = u α_1 = u$ and $α_X (x)=x$. For $∅$ its only endomorphism is the identity too.
+ Compose with either projection. By Exercise 2 the result is the identity, so both output coordinates must equal $x$. Only the diagonal works, and it misses $(0,1)$ on a two-element set. Hence none is invertible.
+ We get $(T^* ψ)(x,y)=ψ(2x-y)=6x-3y$. Evaluating the double-dual expression gives $j_(bb(R)^2) (1,4)(T^* ψ)=6-12=-6$. The other route gives $ψ(T(1,4))=ψ(-2)=-6$.
+ An object selects a function $f: X -> Y$. An arrow to $g: S -> T$ consists of $u: X -> S$ and $v: Y -> T$ satisfying $g u=v f$. This square is invertible exactly when both components are bijections.
]

= Different names, same structure

#plate[
  #image("../art/category-theory-basis.svg", width: 94%, alt: "The same vector ends at grid point 3,2. In the first picture the standard basis gives coefficients 3,2. In the second, basis vectors 1,0 and 1,1 give coefficients 1,2.")
][Replacing the second basis vector by $(1,1)$ changes the coordinates of $v$ from $(3,2)$ to $(1,2)$. The vector stays where it was.]

Matrix calculations work even when the vectors are polynomials or signals. Choosing a basis lets us move to coordinates. To see how much this move preserves, compare two categories.

In $"Mat"$ the objects are nonnegative integers. An arrow $n -> m$ is a real $m × n$ matrix, acting on column vectors. Composition is matrix multiplication and identities are identity matrices. With zero rows or columns there is a unique matrix of the specified shape. An empty sum in multiplication is zero.

In $"FinVect"$ the objects are finite-dimensional real vector spaces and arrows are linear maps. The coordinate functor
$ F: "Mat" -> "FinVect", quad n ↦ bb(R)^n, quad A ↦ (x ↦ A x) $
respects identities and composition by the rule for multiplying matrices.

#worked[Two checks on the coordinate functor][
  A linear map from $bb(R)^n$ to $bb(R)^m$ determines a unique matrix. Its columns are the images of the standard basis vectors. Thus $F$ is fully faithful. Also each finite-dimensional $V$ has some basis and hence an isomorphism $bb(R)^n -> V$. We say $F$ is *essentially surjective*. Every target object is isomorphic to an object in its image.
]

#pagebreak(weak: true)

== Assemble a return functor

A functor $F: C -> D$ is an *equivalence* when a functor $G: D -> C$ exists together with natural isomorphisms $F G ≅ I_D$ and $G F ≅ I_C$. The functor $G$ is a *quasi-inverse*. Here functors compose by applying them successively to both objects and arrows.

Suppose $F$ is fully faithful and essentially surjective. For each $Y$ in $D$, fix an object $G Y$ of $C$ and an isomorphism $u_Y: F G Y -> Y$. These choices are part of the construction. For a large category we assume such a family is supplied whenever we use this argument.

#plate[
  #image("../art/category-theory-transport.svg", width: 88%, alt: "An arrow h from Y to Z sits below F k from F A to F B, with downward isomorphisms u and v and dashed inverses pointing up.")
][Put $A=G Y$, $B=G Z$, $u=u_Y$, $v=u_Z$. To determine the top arrow, travel down the left, across the bottom and up the right.]

#worked[Transport an arrow and lift it uniquely][
  Given $h: Y -> Z$, full faithfulness supplies exactly one $k: G Y -> G Z$ with $F k = u_Z^(-1) h u_Y$. Define $G h=k$.

  When $h=1_Y$ this formula gives $F k=1_(F G Y)$ and faithfulness gives $k=1_(G Y)$. For $l: Z -> W$, calculate
  $ F(G l ∘ G h)
    = u_W^(-1) l u_Z u_Z^(-1) h u_Y
    = F(G(l h)). $
  Faithfulness proves the second functor law. The commuting square says $h u_Y=u_Z F G h$, exactly naturality of $u: F G ⇒ I_D$.
]

#pagebreak(weak: true)

== The other round trip

For $X$ in $C$ the isomorphism $u_(F X): F G F X -> F X$ lifts uniquely to #box[$a_X: G F X -> X$]. Its inverse lifts too. Composing the lifts and using faithfulness shows they are inverses, as in Lesson 4. For $f: X -> X'$ we want #box[$f a_X=a_(X') G F f$]. Apply $F$ to that proposed equation. It becomes
$ F f ∘ u_(F X) = u_(F X') ∘ F G (F f) , $
which holds by naturality of $u$. Faithfulness gives the original equality. This proves $G F ≅ I_C$ and completes the construction.

#idea[The criterion, with the choices above][
  A fully faithful and essentially surjective functor gives an equivalence. Every equivalence is fully faithful and essentially surjective.
]

#worked[Prove the converse][
  Suppose $a: G F ≅ I_C$ and $u: F G ≅ I_D$ are given. The second isomorphism supplies essential surjectivity. If $F f=F g$ for $f,g: X -> X'$, apply $G$ and use
  $ f = a_(X') G F f a_X^(-1) . $
  The formula follows by naturality of $a$. It gives $f=g$. Interchanging the roles of the two functors proves $G$ faithful too.

  For $h: F X -> F X'$ put $k=a_(X') G h a_X^(-1)$. Naturality of $a$ gives #box[$G F k = a_(X')^(-1) k a_X=G h$]. Faithfulness of $G$ gives $F k=h$, proving fullness.
]

For the matrix example choose bases for the spaces under consideration. The return functor takes a space to its dimension and a linear map to its matrix in those bases. The chosen basis maps supply the isomorphisms $u_Y$.

#worked[From polynomials to a rectangular matrix][
  Differentiate polynomials of degree at most two into polynomials of degree at most one, including zero in both spaces. Use the bases $(1,t,t^2)$ and $(1,t)$. The images $0,1,2t$ give the matrix
  $ mat(0,1,0;0,0,2) . $
  It sends coefficients $(3,4,5)$ to $(4,10)$. The return basis map gives $4+10t$, as direct differentiation does.
]

#pagebreak(weak: true)

== One representative of each kind

A *full subcategory* selects some objects and keeps all arrows between them. A *skeleton* is a full subcategory containing exactly one object from each isomorphism class. Its inclusion passes both tests of the criterion. For finite sets use one representative $[n] = {1,…,n}$ of each size, with $[0]=∅$.

#worked[What survives renaming?][
  All functions between two-element sets can be studied using $[2] -> [2]$. Four functions remain, including the swap. Choosing one representative for each size removes repeated objects while retaining their symmetries. Ordering sizes by $<=$ would lose the swap. It would also leave no image for the constant map $[2] -> [1]$, since $2 <= 1$ is false.
]

The difference between choosing representatives and choosing a natural element matters. We were free to make independent basis choices. We then defined the arrow part of the return functor using those choices. In Lesson 5 all arrows on both sides were prescribed in advance. The final exercise asks what changes when two people make different choices.

#practice[
+ With $u=(1,0)$ and $w=(1,1)$, compute the matrix of $S(x,y)=(y,x)$ using $(u,w)$ as the basis for both input and output. Check its square.
+ A category has two objects and just one arrow between each ordered pair, including the two identities. Construct an equivalence with the category consisting of one object and only its identity. Why is there no strict inverse functor?
+ Show that any equivalence between posets viewed as categories is an order isomorphism.
+ In a preorder declare $x ∼ y$ if $x <= y$ and $y <= x$. Construct an order on the equivalence classes and prove the projection functor is fully faithful and essentially surjective.
+ Two choices of basis on each space give matrix functors #box[$G,H: "FinVect" -> "Mat"$]. Specify a natural isomorphism $G ⇒ H$ and check its equation for a linear map.
][
+ Since $S u=-u+w$ and $S w=w$, the matrix is $mat(-1,0;1,1)$. Its action #box[$(a,b) ↦ (-a,a+b) ↦ (a,b)$] shows its square is the identity.
+ Collapse everything to the sole object and its identity. Return by choosing either original object. Each is uniquely isomorphic to that choice, since there is only one arrow each way and only identity endomorphisms. Naturality follows by thinness. A strict inverse could never recover two objects from one.
+ By antisymmetry every isomorphism in a poset is an identity. The round trips thus fix all objects, making the two monotone maps inverse order isomorphisms.
+ The preorder laws give reflexivity, symmetry and transitivity of $∼$. Set #box[$[x] <= [y]$] if $x <= y$. Transitivity permits equivalent replacements, and mutual comparison means equality of classes. Projection preserves and reflects comparison, giving bijections on arrow sets, and hits every class.
+ Let $B_V,D_V$ send columns to vectors in the first and second bases. The invertible matrix of $D_V^(-1) B_V$ converts first coordinates to second. For #box[$T: V -> W$], both $H T ∘ D_V^(-1) B_V$ and $D_W^(-1) B_W ∘ G T$ equal $D_W^(-1) T B_V$, proving naturality.
]

= When one arrow is enough

How can we recognize a singleton without counting its elements? Try mapping every other set into it. A function into a singleton has exactly one possible output at each input. Even the empty domain gives exactly one function. Conversely, if a set accepts exactly one function from a singleton, it has exactly one element.

#plate[
  #image("../art/category-theory-extremes.svg", width: 89%, alt: "The object I sends a unique arrow to each of A, B and C. Each of these objects in turn sends a unique arrow to T.")
][Read the picture with an arbitrary object in the middle. There must also be exactly one arrow from $I$ to $T$.]

An object $T$ is *terminal* if $C(X,T)$ has exactly one element for every $X$. An object $I$ is *initial* if $C(I,X)$ has exactly one element for every $X$. In $"Set"$ the empty set is initial, and any singleton is terminal. In a poset these roles belong to a least and a greatest element, if they exist.

#worked[Prove uniqueness without choosing a model][
  Suppose $T,T'$ are terminal. There is a unique $u: T -> T'$ and a unique #box[$v: T' -> T$]. Both $v u$ and $1_T$ end at $T$ and begin at $T$. Terminality forces them to be equal. Similarly $u v=1_(T')$. Thus the unique comparison is an isomorphism. Reverse all arrows for initial objects.
]

This proof turns a description by arrows into *uniqueness up to unique isomorphism*. We will reuse its key move. To show a composite is the identity, look for a property that singles out the identity among all arrows with the same endpoints.

#pagebreak(weak: true)

== Keep track of a base

Fix $B$ in $C$. In the *slice category* $C slash B$ an object is an arrow $p: X -> B$. An arrow from $p$ to $q: Y -> B$ is an arrow $h: X -> Y$ satisfying $q h=p$. This triangle says that changing the record keeps its label in $B$.

#plate[
  #image("../art/category-theory-slice.svg", width: 88%, alt: "A triangle with X to Y by h and arrows p and q to B. A second triangle replaces Y by B and q by the identity, forcing h to be p.")
][The slice remembers the map to $B$ as part of each object. On the right a single equation forces the dashed arrow.]

Identities preserve labels. For $q h=p$ and $r k=q$ we have #box[$r(k h)=(r k)h=q h=p$], so composites preserve them too. Associativity follows in $C$. The object $1_B$ is terminal in the slice. A map $h$ from $p$ to $1_B$ must satisfy $1_B h=p$, so $h=p$ is the unique possibility.

For example, let $B$ be the set of branches of a library. A copy of a book has a home branch, as does each shelf. Sending each copy to a shelf defines an arrow between these two labeled sets exactly when the shelf belongs to the copy's home branch.

#worked[When initial and terminal coincide][
  A *zero object* is both initial and terminal. In $"Vect"$ use the space $0$ containing only the zero vector. Linearity forces any map out of it to take zero to zero, while every map into it is forced by the target.

  Factoring through a zero object gives a distinguished *zero arrow* #box[$0_(X Y): X -> 0 -> Y$]. Composing it on either side still gives a zero arrow, because the new factorization through $0$ uses the same unique arrows. In vector spaces this is the map sending every vector to zero.
]

#pagebreak(weak: true)

== The natural numbers as a universal counter

An initial object can encode a whole method of calculation. Consider systems $(X,x,s)$ consisting of a set $X$, a starting value $x in X$ and a step function #box[$s: X -> X$]. A map of systems to $(Y,y,t)$ is a function $h: X -> Y$ with
$ h(x)=y, quad h s=t h . $
Identities satisfy both requirements. So does a composite, since it preserves the start twice and the two corresponding squares fit together.

#plate[
  #image("../art/category-theory-iteration.svg", width: 94%, alt: "A top row counts zero, one, two, three by adding one. A bottom row counts two, four, eight, sixteen by doubling. Dashed arrows match each count to the corresponding value.")
][A map out of the counter must send 0 to 2 here. Moving right forces each successive value. The four visible values follow the rule $h(n)=2^(n+1)$.]

#worked[Initiality is a recursion principle][
  Use $bb(N) = {0,1,2,…}$ with start 0 and successor $S(n)=n+1$. For any system $(Y,y,t)$, define $h(n)=t^n (y)$, using $t^0=1_Y$. Then $h(0)=y$ and #box[$h(n+1)=t(h(n))$], so $h$ is a map of systems.

  Another such map $k$ agrees at 0. If $k(n)=h(n)$, then #box[$k(n+1)=t(k(n))=t(h(n))=h(n+1)$]. Induction proves equality everywhere. The counter is initial.
]

In this example the familiar natural numbers and finite iteration let us prove the universal property. Once we know the property, we can use it directly to obtain functions and prove them equal.

What if we leave out the starting value? With $Y=bb(N)$ and $t=S$, each rule $h(n)=n+c$ for $c in bb(N)$ respects the step. The initial condition is what fixes $c$ and makes the answer unique.

#pagebreak(weak: true)

== Make the state remember more

The next value of a Fibonacci sequence depends on two previous terms. The step function of a system takes only one input. Can we still use the counter?

#worked[Count with pairs][
  Let $Y=bb(N) × bb(N)$, $y=(0,1)$ and $t(a,b)=(b,a+b)$. The unique map $h$ starts
  $ (0,1), quad (1,1), quad (1,2), quad (2,3), quad (3,5) . $
  Write $F_n$ for the first coordinate of $h(n)$. The second coordinate becomes the next first coordinate, so $h(n)=(F_n,F_(n+1))$. Applying the step gives #box[$F_(n+2)=F_n+F_(n+1)$] with the desired start.
]

A *universal property* specifies a construction by requiring that each competing configuration have exactly one compatible arrow to it or from it. Identifying the competing configurations often reveals a category in which the construction is terminal or initial.

#practice[
+ Identify initial and terminal objects, when present, in the positive integers ordered by divisibility and in the integers ordered by size.
+ In $"Set" slash B$ let $B = {r,b}$. A source has two elements labeled $r$ and one labeled $b$. A target has three labeled $r$ and two labeled $b$. Count the slice arrows from the source to the target.
+ Suppose $C$ has an initial object $I$. Identify an initial object in $C slash B$ and prove your answer.
+ Show that the category of pointed sets and point-preserving functions has a zero object. Describe the zero arrows.
+ Use the counter to define the triangular numbers $0,1,3,6,10,…$ by a state and a step. Prove the formula $(n(n+1))/2$ for the value after $n$ steps.
][
+ In divisibility, 1 divides every positive integer, making it initial. There is no terminal $m$ because $m+1$ does not divide $m$. Each integer has a smaller predecessor and a larger successor, so the usual order has neither endpoint.
+ Each of the two red inputs has three choices and the blue input has two. Thus there are $3^2 ⋅ 2=18$ functions preserving labels. The triangle equation is precisely this restriction on choices.
+ Take the unique arrow $i: I -> B$. For each $p: X -> B$ there is just one arrow $h: I -> X$. Since $p h$ and $i$ both start at $I$ and end at $B$, they agree. This supplies the unique slice arrow.
+ A singleton with its sole point marked receives a unique map from any pointed set. Its only allowed map out sends its marked point to the target mark. Hence it is zero. The resulting zero arrow sends every input to the target mark.
+ Use pairs $(k,s)$, starting at $(0,0)$, and step $(k,s) ↦ (k+1,s+k+1)$. The candidate $h(n)=(n,(n(n+1))/2)$ has the right start. The next second coordinate is $(n(n+1))/2+n+1=((n+1)(n+2))/2$. This proves the step equation, so uniqueness identifies the candidate with the computation.
]

= Pairs, alternatives and sums

A rehearsal log records both a player and a part for each entry. A different list records requests, each of which names either a player or a part. If $A$ is the set of players and $B$ the set of parts, the first list uses pairs. The second needs to remember which kind of name was supplied.

#plate[
  #image("../art/category-theory-tags.svg", width: 93%, alt: "Six ordered pairs use one of a,b with one of 1,2,3. Five tagged alternatives consist of the two left-tagged letters and the three right-tagged numbers.")
][Choosing one item in each set multiplies the counts. Choosing a side and then one of its items adds the counts.]

Suppose the entries in the first log form a set $T$. Columns $f: T -> A$ and #box[$g: T -> B$] specify one function $h: T -> A × B$ by $h(t)=(f(t),g(t))$. This function is forced because the two columns determine a pair completely.

#idea[Product][
  A *product* of $A$ and $B$ is an object $P$ with projections $p: P -> A$ and #box[$q: P -> B$] such that for every $T$ and arrows $f: T -> A$, #box[$g: T -> B$], there is exactly one $h: T -> P$ with
  $ p h=f, quad q h=g. $
  Write $P=A × B$ and $h=⟨f,g⟩$ for the induced pairing.
]

In $"Set"$ the coordinate projections and the construction above prove the property. The definition also makes sense in categories where an element-by-element description is unavailable.

#pagebreak(weak: true)

== Reverse the question

#plate[
  #image("../art/category-theory-product.svg", width: 96%, alt: "Product diagram on left has arrows from T to A and B factoring uniquely through P, with projections p and q. Coproduct on right reverses all arrows through S, with inclusions i and j.")
][For a product prescribe arrows into the factors. For a coproduct prescribe arrows out of the summands. In each case the dashed arrow is unique.]

A *coproduct* of $A$ and $B$ is an object $S$ with arrows $i: A -> S$ and $j: B -> S$. For every $T$ and arrows $f: A -> T$, $g: B -> T$ there must be a unique #box[$k: S -> T$] with #box[$k i=f$] and $k j=g$. We write $S=A+B$ and $k=[f,g]$.

#worked[The tagged union][
  Use $A+B$ consisting of the symbols $L(a)$ for $a in A$ and $R(b)$ for $b in B$. Choose two distinct tags so $L(a)$ always differs from $R(b)$. Set $i(a)=L(a)$ and $j(b)=R(b)$.

  For any $f,g$ as above, define $k(L(a))=f(a)$ and $k(R(b))=g(b)$. Each input has exactly one form. Hence the equations give a well-defined function and leave no other choice.
]

To see why ordinary union fails, let $A=B={a}$. Suppose a request naming $a$ on the left costs one token and a request naming $a$ on the right costs two. A single value on $A ∪ B$ could never reproduce both prices along the inclusions.

The property predicts a useful count. If $A$ has two elements, $B$ has three and $T$ has four, there are $4^2 ⋅ 4^3=4^5$ pairs of price rules. The construction of $k$ matches them one for one with functions on the five tagged entries.

Could we verify the property by counting alone? Map two singletons into a two-element set, both to the same point. The size is right. Two different prices cannot extend to a single rule, and equal prices leave the price of the unused point free. Existence and uniqueness depend on the arrows.

#pagebreak(weak: true)

== Prove equalities by projecting

Two arrows $r,s: T -> P$ are equal if $p r=p s$ and $q r=q s$. They both solve the same pairing problem. This gives a way to calculate without choosing any model of the product.

#worked[Compare two products][
  Suppose $(P,p,q)$ and $(P',p',q')$ both satisfy the definition. Use $P'$ as the product to find the unique $u: P -> P'$ with $p' u=p$ and $q' u=q$. Reverse the roles to get $v: P' -> P$.

  Compute $p v u=p' u=p$ and $q v u=q' u=q$. The identity on $P$ has these same projections, so $v u=1_P$. The other two projections prove $u v=1_(P')$. The unique arrow respecting both projections is an isomorphism.
]

== Bounds in a poset

Suppose $P$ is a product of $A,B$ in a poset. Its projections mean $P <= A$ and #box[$P <= B$]. Every other lower bound $T$ has an arrow $T -> P$. The required equalities are automatic by thinness. Thus $P$ is the *greatest lower bound*, or *meet*, written $A ∧ B$. Reversing the inequalities turns a coproduct into the *least upper bound*, or *join*, $A ∨ B$.

For subsets ordered by inclusion these are intersection and union. In this category arrows record inclusion alone. The conflict between the two prices on the previous page cannot arise because any two arrows with the same endpoints agree.

Under divisibility, the product of 12 and 18 is 6 and their coproduct is 36. Every common divisor divides 6. Every common multiple is divisible by 36. Numeric multiplication and addition answer different questions in this order.

#idea[The empty list of factors][
  For three factors a product represents triples of arrows from $T$. Extend the request to zero factors. There is exactly one empty list of arrows, so every $T$ must have exactly one arrow into an empty product. This is a terminal object. Reversing the definition gives an initial object for the empty coproduct.
]

#pagebreak(weak: true)

== Two universal properties in one space

In $"Vect"$ let $V ⊕ W$ consist of pairs with coordinatewise operations. Its two projections make it a product. For linear $f: T -> V$ and $g: T -> W$, the unique pairing $t ↦ (f(t),g(t))$ is linear because addition and scaling are coordinatewise.

#worked[Why the same space is also a coproduct][
  Use $i(v)=(v,0)$ and $j(w)=(0,w)$. For $f: V -> T$, $g: W -> T$ we need a linear map $k$ extending both. Since
  $ (v,w) = i(v)+j(w), $
  linearity forces $k(v,w)=f(v)+g(w)$. This formula is linear and gives #box[$k i=f$], $k j=g$ because both maps take zero to zero. Existence and uniqueness follow.
]

The construction with both pairs of maps is a *biproduct*. With $p,q$ the projections, $p i$ and $q j$ are identities, $p j$ and $q i$ are zero maps, and #box[$i p+j q=1_(V ⊕ W)$]. These identities express the decomposition into the two coordinates.

#practice[
+ In $"Set"$ compute $A × ∅$, $A+∅$, $A × 1$ and $A+1$ up to bijection for a singleton $1$. Include the case $A=∅$.
+ For arrows $r: A -> A'$ and $s: B -> B'$ define $r × s: A × B -> A' × B'$ from projections. Prove the identity and composition laws for this operation.
+ In divisibility compute the product and coproduct of 20 and 30. Explain why 600 fails to be a coproduct.
+ Extend $f(x)=2x$ and $g(y)=-3y$ to a single linear map from $bb(R) ⊕ bb(R)$ using the coproduct. Find its kernel.
+ Does a poset with two incomparable elements and no other elements have their product or coproduct? Which part of each definition fails?
][
+ A pair with a member of $∅$ is impossible, so $A × ∅=∅$. In $A+∅$ only left tags occur and removing them gives $A$. In $A × 1$ the second coordinate is forced, so projecting to $A$ is bijective. $A+1$ adds one new tagged element. For empty $A$ the first three are empty and the last is a singleton.
+ With projections $p,q$ and $p',q'$, take $r × s=⟨r p,s q⟩$. For identity factors the projections are $p,q$, so the resulting arrow is the identity. For $r': A' -> A''$ and $s': B' -> B''$, projecting $(r' × s')(r × s)$ gives $r' r p$ and $s' s q$. By uniqueness it equals $(r' r) × (s' s)$.
+ Factor $20=2^2 ⋅ 5$ and $30=2 ⋅ 3 ⋅ 5$. Minimum exponents give 10, maximum exponents give 60. Although both 20 and 30 divide 600, the common multiple 60 receives no arrow from 600. Thus 600 fails the required property.
+ The extension is $(x,y) ↦ 2x-3y$. Its kernel, the vectors sent to zero, satisfies $2x=3y$ and is exactly the line of vectors $t(3,2)$ with $t in bb(R)$.
+ There is no object admitting arrows to both elements and none receiving arrows from both. The projections for a product and the structure arrows for a coproduct already fail to exist.
]

= Which records agree?

Each part in a rehearsal has a section code. Each music stand has a section code too. A stand can take any part in its own section. We want to list every possible match, including each distinct choice of stand, before deciding who sits where.

#plate[
  #image("../art/category-theory-join.svg", width: 94%, alt: "Parts P1 and P2 and stands S1 and S2 are labeled reed. Part P3 and stands S3 and S4 are labeled brass. P4 is labeled drum and has no matching stand.")
][Follow a part to the middle column and then trace every line back to a stand. Each match is an ordered pair of records.]

Write $f: X -> B$ for the section code of each part and $g: Y -> B$ for that of each stand. Begin with $X × Y$ and keep exactly the pairs whose codes agree.
$ P = { (x,y) in X × Y | f(x) = g(y) } . $
This set is called a *pullback*, or *fiber product*, and is denoted $X ×_B Y$ when $f$ and $g$ are understood.

#worked[Count by the shared value][
  The reed section contributes $2 ⋅ 2=4$ pairs, brass contributes $1 ⋅ 2=2$ and drums contribute $1 ⋅ 0=0$. We keep six of the sixteen possible pairs. This count concerns individual matches. A simultaneous assignment with no reused stand would ask for additional constraints.
]

#pagebreak(weak: true)

== Formulate the property by arrows

For $f: X -> B$ and $g: Y -> B$ a pullback consists of $P$ with $p: P -> X$, #box[$q: P -> Y$] satisfying $f p=g q$. Whenever $u: T -> X$ and $v: T -> Y$ satisfy #box[$f u=g v$], there must be a unique $h: T -> P$ with $p h=u$, $q h=v$.

#plate[
  #image("../art/category-theory-pullback.svg", width: 84%, alt: "A commuting square has pullback P at the upper left with maps p and q to X and Y over B. Compatible arrows u and v from T factor through a unique dashed h into P.")
][The corner mark claims the universal property. Commutativity alone checks only the equation $f p=g q$.]

#worked[Check the set of matches][
  Take $p,q$ to be coordinate projections on the retained pairs. Their codes agree by construction. Given $u,v$, the only possible rule is $h(t)=(u(t),v(t))$. This pair really belongs to $P$ because $f(u(t))=g(v(t))$ for every $t$. It has the required projections, proving existence and uniqueness.
]

Set $Y=1$, a singleton, with $g$ picking a code $b$. The pairs reduce to the *fiber* $f^(-1) ({b})$ of records with code $b$. A fiber may be empty. For example the fiber of the stand list over the drum code is empty.

A commuting square can fail to be a pullback even if it contains all six matches. Give one match two distinct copies in its upper left corner and use the same projections for both. A singleton selecting that match now has two different lifts. Omitting the match instead would destroy existence.

#pagebreak(weak: true)

== An equalizer keeps one input

Given parallel arrows $f,g: X -> Y$, an *equalizer* is an arrow $e: E -> X$ with $f e=g e$, universal as follows. Every $h: T -> X$ with $f h=g h$ has a unique factorization $h=e k$.

#plate[
  #image("../art/category-theory-equalizer.svg", width: 89%, alt: "Parallel arrows f and g leave X for Y. Any map h from T to X that makes them agree must pass through e from E to X by a unique k.")
][The two tests act on the same input. The dashed arrow records the agreement by factoring through $E$.]

In $"Set"$ take the subset $E={x in X | f(x)=g(x)}$ with its inclusion. The equality on $h$ forces every value into $E$, so the same rule with codomain restricted to $E$ is the unique $k$.

#worked[One recipe gives pullbacks][
  In a category with binary products and equalizers, start with $X × Y$ and projections $r,s$. For $f: X -> B$ and $g: Y -> B$, take the equalizer #box[$e: P -> X × Y$] of $f r$ and $g s$.

  The arrows $r e,s e$ have matching composites to $B$. Given compatible $u,v$ from $T$, their pairing $⟨u,v⟩$ equalizes $f r,g s$, so factors uniquely through $e$. Any other proposed lift to $P$ must give the same pairing after $e$, by the product property. Equalizer uniqueness then forces the same lift.
]

Notice how the two universal properties divide the work. A product supplies the choices and an equalizer imposes their equation.

#pagebreak(weak: true)

== Kernels as equalizers

A *kernel* of a linear map $L: V -> W$ is the equalizer of $L$ and the zero arrow. Its familiar model is the inclusion of $ker L = {v in V | L v=0}$ into $V$. A linear map killed by $L$ has image in this subspace. Regarding that map as landing in $ker L$ preserves linearity and supplies the unique factorization.

#worked[Recover a coordinate without choosing a complement][
  For $L(x,y,z)=x+2y-z$ the solutions to $L=0$ are $(x,y,x+2y)$. Thus #box[$e: bb(R)^2 -> bb(R)^3$] given by that formula is also a kernel. Indeed, if #box[$h(t)=(a(t),b(t),c(t))$] satisfies $L h=0$, then $c=a+2b$ and the unique factor through $e$ is $t ↦ (a(t),b(t))$.
]

#idea[The fiber over zero][
  This kernel is also the pullback of $L$ along the unique map $0 -> W$ out of the zero space. For any test space $T$ there is just one map $T -> 0$. The compatibility equation for the other map $h: T -> V$ is therefore $L h=0$. The two universal problems ask for exactly the same lift.
]

#practice[
+ Add one reed stand and two drum stands to the opening lists. How many matches are there now? What is the size of the fiber over part P4 for the projection from matches to parts?
+ Find the equalizer of $x ↦ x^2$ and $x ↦ x+2$ in $"Set"$ on $bb(R)$. Explain what happens to a constant function with value 2.
+ Prove that every equalizer arrow is mono. Locate the use of uniqueness.
+ In the slice $C slash B$ show that the product of $f: X -> B$ and $g: Y -> B$ can be obtained from their pullback in $C$.
+ An arrow $f: X -> B$ is pulled back along itself. Prove that the square with $P=X$ and both projections $1_X$ is a pullback exactly when $f$ is mono.
][
+ The three sections now contribute $2 ⋅ 3$, $1 ⋅ 2$ and $1 ⋅ 2$ matches. The sum is 10. P4 can use either drum stand, so its fiber has two elements.
+ Rearranging gives $(x-2)(x+1)=0$. The inclusion of ${-1,2}$ into $bb(R)$ is the equalizer. A constant function with value 2 makes both tests equal to 4 and factors uniquely as the same constant function into this two-element set followed by inclusion.
+ Let $e$ equalize $f,g$ universally. If $e u=e v$, call this common arrow $h$. Then $f h=f e u=g e u=g h$. Both $u$ and $v$ factor $h$ through $e$, hence $u=v$ by uniqueness.
+ Give the pullback $P$ the structure map $b=f p=g q$. Then $p,q$ are slice arrows. Slice arrows $u,v$ from $a: T -> B$ satisfy $f u=a=g v$. The unique pullback lift $h$ has $b h=f p h=f u=a$, so is a slice arrow. Its uniqueness in $C$ also gives uniqueness in the slice.
+ If $f$ is mono, the hypothesis $f u=f v$ forces $u=v$. The single common arrow is the unique lift through both identity projections. Conversely any $u,v$ with $f u=f v$ admit a lift $h$ with $u=1_X h=v$, proving cancellation.
]

= Gluing by identification

A catalogue has six names $a,b,c,d,e,f$. Three reports say that $a$ and $b$ name the same object, that $b$ and $c$ do too, and that $d$ and $e$ do too. How many entries should a corrected catalogue contain?

#plate[
  #image("../art/category-theory-classes.svg", width: 94%, alt: "Links join a to b, b to c, and d to e. Under the linked groups are the three resulting classes containing a,b,c and d,e and the singleton f.")
][The first two reports together identify $a$ with $c$. The name $f$ remains in its own class.]

Let $R$ be the set of reports and $X$ the set of names. Each report specifies two names, giving parallel functions $s,t: R -> X$. Any relabeling $h: X -> T$ that accepts the reports satisfies $h s=h t$. The corrected catalogue should impose exactly the identifications that all such relabelings respect.

#idea[Coequalizer][
  For parallel arrows $s,t: R -> X$, a *coequalizer* is an arrow $q: X -> Q$ satisfying $q s=q t$. For every $h: X -> T$ with $h s=h t$ there is exactly one $k: Q -> T$ such that $k q=h$.
]

This definition reverses the equalizer arrows. In the equalizer we searched the source for inputs that pass an equality test. Here we change the target by treating certain outputs as equal.

#pagebreak(weak: true)

== Build the quotient

For sets, put $x ∼ y$ when a finite chain of reports connects $x$ to $y$, allowing each report in either direction. A chain of length zero proves reflexivity, reversing a chain proves symmetry, and joining chains proves transitivity. Thus $∼$ is an *equivalence relation*.

Write $[x]$ for the class of all names related to $x$. The *quotient set* $Q=X slash ∼$ consists of the classes. Define $q(x)=[x]$.

#worked[Why the generated relation is exactly right][
  Each reported pair lies in one class, so $q s=q t$. If $h s=h t$, then $h$ has equal values across each report, hence along every chain. The rule $k([x])=h(x)$ is therefore independent of the chosen representative.

  Now $k q=h$. Every class contains some $x$, so this equation forces every value of $k$. Thus $q$ is the coequalizer. It also separates any two names for which no chain exists.
]

== The pitch lights as a quotient

For integers use one report for each $n$, identifying $n$ with $n+12$. A chain changes the number by a multiple of 12. Conversely, if $m-n=12 q$, then $|q|$ forward or backward reports connect them. There are exactly twelve classes, each with one representative from 0 through 11.

The remainder map of Lesson 1 is consequently a coequalizer of the identity and the shift by twelve. A function from pitches into any set descends to lights precisely when it agrees on these reports. Sending a pitch to the light seven semitones higher passes this test.

#idea[How much does a quotient forget?][
  Keep the original reports and assign a color to each corrected entry. Composing with $q$ colors all six names so that each reported pair agrees. Conversely every such coloring descends uniquely. With two colors there are therefore $2^3=8$ allowed colorings of the original six names.
]

#pagebreak(weak: true)

== Join two pieces along a common part

Given $f: A -> X$ and $g: A -> Y$, a *pushout* is an object $P$ with $i: X -> P$, #box[$j: Y -> P$] and $i f=j g$. For every $u: X -> T$, $v: Y -> T$ with $u f=v g$ there is exactly one $h: P -> T$ satisfying $h i=u$, $h j=v$.

#plate[
  #image("../art/category-theory-pushout.svg", width: 83%, alt: "A square from A to X and Y then to P. Arrows u and v from X and Y to T agreeing on A factor uniquely by a dashed arrow from P to T.")
][Compare the direction of every arrow with the pullback diagram in Lesson 9. The common object now sits at the start.]

Start with the coproduct $X+Y$ and its structure arrows $l,r$. Take a coequalizer $q: X+Y -> P$ of $l f,r g$. Then $i=q l$, $j=q r$ agree on $A$. The map $[u,v]$ coequalizes $l f,r g$ whenever $u f=v g$. Hence it factors through $q$ as $h q=[u,v]$, yielding the desired equations. Any solution must give that same composite with $q$, by the coproduct property. Coequalizer uniqueness then proves uniqueness of $h$.

In sets this means tagging the pieces separately and identifying $L(f(a))$ with $R(g(a))$ for every $a$. If two different elements of $A$ map to the same $y$, this can even identify two points of $X$.

For instance, take two intervals $X=Y=[0,1]$ as sets, and let $A$ be a singleton sent to $1$ on the left and $0$ on the right. The pushout is represented by $[0,2]$ with $i(x)=x$, $j(y)=1+y$. Any compatible pair of functions gives a rule on each half. They agree at the one shared point, so the two rules determine exactly one function on the longer interval.

#pagebreak(weak: true)

== What must become zero?

For a linear map $L: V -> W$ its *cokernel* is a coequalizer of $L$ and the zero map. A linear map $h: W -> T$ coequalizes these precisely when it kills the image subspace $U=L(V)$.

#plate[
  #image("../art/category-theory-cosets.svg", width: 89%, alt: "Horizontal lines of equal second coordinate in the plane map to individual scalars labeled from minus two to two. The horizontal axis maps to zero.")
][For $L(x)=(x,0)$, killing its image forces constancy on each horizontal line. The quotient retains just the height.]

Call $w,w'$ equivalent if $w-w' in U$. This is an equivalence relation by the subspace laws. The classes $[w]=w+U$ are called *cosets*. They form a vector space $W slash U$ with operations
$ [w]+[z]=[w+z], quad c[w]=[c w] . $
Changing representatives adds vectors in $U$ to the sums or scaled vectors. The new classes are therefore independent of representatives. The vector space identities follow from the identities in $W$.

#worked[The projection has the cokernel property][
  The map $q(w)=[w]$ is linear and kills $U$. For any linear $h$ killing $U$, the rule $k([w])=h(w)$ is well defined because $w-w' in U$ implies $h(w)-h(w')=0$. The class operations make $k$ linear. It is the unique map with $k q=h$ because $q$ hits every class.
]

For the pictured inclusion we can take $(x,y) ↦ y$ as the cokernel. Each possible height occurs, and two points have the same height precisely when their difference lies in the image.

#pagebreak(weak: true)

== A counting trap when gluing

Take $A={1,2,3}$ and $X={p,q}$ and $Y={r,s}$. Specify $f$ and $g$ by the table.

#plate[
  #table(columns: (1fr,1fr,1fr,1fr),
    [$a$],[1],[2],[3],
    [$f(a)$],[$p$],[$q$],[$q$],
    [$g(a)$],[$r$],[$r$],[$r$],
  )
][Several reports can impose the same identification. They still appear separately in the common domain.]

#worked[Count equivalence classes][
  The first two columns of data force $L(p) ∼ R(r) ∼ L(q)$. The final column repeats an identification. There are two classes, the three linked names and $R(s)$ alone. Subtracting the three reports from the four tagged entries would give one. A report reduces the count only if its endpoints previously lay in different classes.
]

#practice[
+ Replace the last entry of the $g$ row by $s$. Find the pushout as a set of classes and check its universal property directly.
+ In $"Set"$ prove that a pushout over the empty set is a coproduct. Describe the analogous statement for a pullback over a singleton.
+ Prove that every coequalizer arrow is epi. How does the proof relate to the equalizer exercise in Lesson 9?
+ Let $L(x,y)=(x-y,2x-2y)$ on $bb(R)^2$. Find a linear functional giving a cokernel and prove its property without quotient notation.
+ Suppose $f: A -> X$ and $g: A -> Y$ are both injections of finite sets. Derive a formula for the number of elements in their pushout. Explain why the opening table on this page evades the formula.
][
+ All four names belong to one class since #box[$L(p) ∼ R(r) ∼ L(q) ∼ R(s)$]. Any pair $u,v$ agreeing on $A$ must take one common value on these four inputs, so specifies exactly one map from the singleton pushout.
+ Two maps out of $X,Y$ automatically agree on the empty domain because there is just one map from it to any target. The pushout property is then the coproduct property. Two maps into $X,Y$ automatically agree after mapping to a singleton, so the pullback over it is a product.
+ Let $q$ coequalize $s,t$ universally and suppose $u q=v q$. The common arrow coequalizes $s,t$ because $q s=q t$. It has two proposed factorizations through $q$, hence $u=v$. This reverses the equalizer proof arrow by arrow.
+ The image consists of multiples of $(1,2)$. Take $q(a,b)=b-2a$. It kills the image. If $h L=0$, then $h(a,b)=h(0,b-2a)$ since the difference is $a(1,2)$. Hence $k(c)=h(0,c)$ gives a linear factor with $k q=h$. The equation forces these values by evaluating at $(0,c)$, so the factor is unique.
+ The tagged union has $|X|+|Y|$ elements. Distinct members of $A$ produce disjoint pairs of tagged points by injectivity of both maps. Each pair lowers the count by one, giving $|X|+|Y|-|A|$. The table has repeated outputs in both rows, even a repeated pair, so the disjoint-pair argument fails.
]

= Limits in any shape

A product remembers several choices. A pullback remembers choices subject to an agreement. What would it mean to satisfy an entire network of such agreements at once?

Use a small category $J$ as a shape. A *diagram* of shape $J$ in $C$ is a functor #box[$D: J -> C$]. Objects $i$ of $J$ mark positions in the picture. Arrows $a: i -> j$ tell us where the map $D a: D i -> D j$ belongs. If $J$ contains a relation between two paths then the corresponding composites must agree in $C$.

#plate[
  #image("../art/category-theory-cones.svg", width: 88%, alt: "For each arrow D a from D i to D j, the left triangle has arrows s from T to both ends, the right has arrows t from both ends to T.")
][One triangle for each arrow of $J$. A cone on the left satisfies $D a ∘ s_i = s_j$. A cocone on the right satisfies $t_j ∘ D a = t_i$.]

A *cone* with vertex $T$ is a family $s_i: T -> D i$ obeying the left equation for every arrow $a: i -> j$. A *cocone* with vertex $T$ consists of $t_i: D i -> T$ obeying the right equation. Equivalently they are natural transformations $Δ T ⇒ D$ and $D ⇒ Δ T$ respectively, where $Δ T$ is the constant diagram at $T$.

To specify a cone on a path diagram, it suffices to check the generating arrows. For #box[$a: i -> j$] followed by #box[$b: j -> k$], the two triangles give
$ D(b a) s_i = D b (D a s_i) = D b s_j = s_k . $ Longer paths follow by induction.

#pagebreak(weak: true)

== Universal cones and cocones

A *limit* of $D$ is a cone $(L,p_i)$ such that each cone $(T,s_i)$ comes from a unique $h: T -> L$ by $p_i h=s_i$ for all $i$. A *colimit* is a cocone $(K,q_i)$ such that each cocone $(T,t_i)$ comes from a unique $k: K -> T$ by $k q_i=t_i$ for all $i$.

A map of cones is an arrow between their vertices that respects every leg in this way. These maps compose because the equations compose. A limit is a terminal object among cones. The same reasoning identifies a colimit as an initial object among cocones. Lesson 7 proves their uniqueness up to unique isomorphism respecting the legs.

#plate[
  #table(columns: (1.2fr,1fr,1fr),
    [Shape],[Limit],[Colimit],
    [Empty],[Terminal],[Initial],
    [Two objects, only identities],[Product],[Coproduct],
    [$i -> j$],[Source $D i$],[Target $D j$],
    [$i ⇉ j$],[Equalizer],[Coequalizer],
    [$i -> k <- j$],[Pullback],[Object $D k$],
    [$i <- k -> j$],[Object $D k$],[Pushout],
  )
][Identities are implicit. Each displayed shape has only the indicated nonidentity generators. The double arrow stands for two parallel arrows.]

#worked[Why one arrow has its source as a limit][
  Write $d: X -> Y$ for the arrow in $C$. A cone is a pair $s: T -> X$, $t: T -> Y$ with $t=d s$. Its second leg is forced by its first. The cone $(X,1_X,d)$ works because $s$ is exactly the unique arrow giving both legs.
]

For two parallel arrows $f,g: X -> Y$ a cone includes a leg $u$ into $X$ and a leg into $Y$ that must be both $f u$ and $g u$. This is precisely the equalizer condition on $u$. The extra leg is already determined. In the same way the central leg of a pullback cone follows from either outside leg.

#pagebreak(weak: true)

== Existence from two simpler constructions

For a set-indexed family of objects, a product has one projection to each member and accepts a unique map from every object with a specified family of maps to those members. Suppose $C$ has all such products and equalizers. We will construct a limit for every small diagram $D$.

Begin with all the possible legs, ignoring the arrows. Then make a second product where every arrow has a place for its equation.
$ P = product_(i in "Ob"(J)) D i, quad
  Q = product_(a: i -> j " in " J) D j . $
Write $p_i$ for the projections of $P$ and $q_a$ for those of $Q$. The same target object $D j$ can occur many times in $Q$.

#worked[Two ways to fill each slot][
  By the product property there are unique $r,s: P -> Q$ satisfying, for each #box[$a: i -> j$],
  $ q_a r = D a ∘ p_i, quad q_a s = p_j . $
  Form the equalizer $e: L -> P$ of $r,s$. Then $D a ∘ p_i e=p_j e$, so $(L,p_i e)$ is a cone.

  Given any cone $(T,t_i)$, obtain a unique $u: T -> P$ with $p_i u=t_i$. Projecting $r u$ and $s u$ to position $a$ gives $D a ∘ t_i$ and $t_j$. These agree by the cone equation. Equality at every projection gives $r u=s u$.

  There is a unique $h: T -> L$ with $e h=u$. Therefore $p_i e h=t_i$. Any arrow giving these legs must reproduce $u$ after $e$, by uniqueness for $P$. Uniqueness for $e$ then forces $h$.
]

Apply this proof in the opposite category to get the dual result. All set-indexed coproducts and coequalizers suffice for all small colimits. Restricting both arguments to finite shapes requires only finite products or coproducts, including the empty ones, and the respective equalizers or coequalizers.

#pagebreak(weak: true)

== A limit of shorter and shorter messages

In $"Set"$ the product is the set of tuples. The preceding construction takes the subset
$ { (x_i)_i | x_i in D i, quad D a (x_i)=x_j " for all " a: i -> j } . $
A colimit in $"Set"$ uses the tagged union of all $D i$ and the equivalence relation generated by $(i,x) ∼ (j,D a (x))$. Indeed, a map out of this quotient is exactly a family of functions from the $D i$ agreeing along every arrow.

#plate[
  #image("../art/category-theory-compatible.svg", width: 94%, alt: "In the top row the binary words 1, 10, 101 and 1011 match when the last bit is dropped. The lower row has 1, 10, 111 and 1110. The link from 111 to 10 fails.")
][Each arrow deletes the final bit. The top row could be the beginning of a compatible tuple. In the lower row, truncating either $111$ or $1110$ to two bits gives $11$ instead of $10$.]

#worked[Recover an infinite stream][
  For $n >= 1$ let $D n$ be the set of binary words of length $n$. There is an arrow $n -> m$ when $n >= m$, acting by keeping the first $m$ bits. Truncations compose, so we have a diagram.

  Every infinite sequence gives a compatible tuple by taking all prefixes. Conversely, from a compatible tuple read bit $n$ as the final bit of its $n$th word. Every longer word agrees on that bit by compatibility. Thus the reconstructed sequence has exactly the given prefixes. These procedures are inverse.
]

The limit here gathers consistent finite observations into a single object. No numerical notion of distance is needed.

#pagebreak(weak: true)

== One loop, two constructions

A diagram in $"Set"$ on the path category of a single loop specifies a set $X$ and a function $d: X -> X$. Each further circuit acts by a power of $d$. A cone corresponds to a function $s$ with $d s=s$. A cocone corresponds to a function $t$ with $t d=t$.

#plate[
  #image("../art/category-theory-cycle.svg", width: 82%, alt: "A directed cycle a to b to c to a lies beside the separate vertex d subscript zero with its own loop.")
][To find the fixed points look for one-step returns. For the quotient, follow links in either direction.]

#worked[Compute both answers][
  Take $X={a,b,c,d_0}$ and let the function cycle $a,b,c$ in order while fixing $d_0$. Only $d_0$ can be chosen compatibly, so the limit is the singleton of fixed points. A cocone must take one common value on $a,b,c$ and can choose freely on $d_0$. Thus the colimit has two classes.
]

#practice[
+ For the diagram $i -> k <- j$ prove directly that $D k$ is a colimit. Name all three cocone legs.
+ In the loop example replace $d$ by the function $a ↦ b$, $b ↦ c$, $c ↦ c$, $d_0 ↦ b$. Find the limit and colimit in $"Set"$.
+ Prove that if $J$ has an initial object $j_0$, every #box[$D: J -> C$] has a limit with vertex $D j_0$. Which result is dual?
+ Replace the prefix diagram by the forward chain of sets $A_n={1,…,n}$ and their inclusions $A_n -> A_(n+1)$ for $n >= 1$. Prove that the colimit in $"Set"$ is the positive integers.
+ Could the prefix diagram have a limit in the category of finite sets? Use cones with vertex a singleton to settle the question.
][
+ Use the two arrows into $D k$ and $1_(D k)$. In any cocone its leg from $D k$ forces both other legs by composition, so it gives the unique factor.
+ Only $c$ is fixed. The links $a ∼ b ∼ c$ and $d_0 ∼ b$ give just one class. Thus both the limit and colimit are singletons.
+ For each $i$ use the image of the unique arrow $u_i: j_0 -> i$. For $a: i -> j$ uniqueness gives $a u_i=u_j$, proving the cone equations. Any cone $(T,s_i)$ has $s_i=D u_i ∘ s_(j_0)$. This forces and supplies the factor $s_(j_0)$, since $u_(j_0)$ is the identity. Dually a terminal index gives a colimit.
+ The inclusions into the positive integers give a cocone. Given compatible #box[$t_n: A_n -> T$], define $k(m)=t_m (m)$. Compatibility gives $t_n (m)=t_m (m)$ whenever $n >= m$, so the restrictions of $k$ are the given maps. Each value is forced by its first appearance.
+ Each sequence with exactly one 1 gives a different cone from a singleton, detected by the prefix ending at that 1. Infinitely many cones cannot correspond bijectively to the finitely many maps from a singleton to a finite set.
]

= What remains of a cycle?

A path around three streets can return to its starting point. If those streets bound a triangular plaza, we may wish to treat the trip as a boundary of a known region. If the interior is missing, we may want to remember the trip itself. How could linear maps record this difference?

#plate[
  #image("../art/category-theory-boundary.svg", width: 94%, alt: "Two triangles have arrows u from a to b, v from b to c and w from c to a. The second triangle contains a shaded face F.")
][The same oriented edges enclose either no declared face or one declared face. We will calculate with real coefficients.]

Form the vector space $C_0$ with basis $a,b,c$ and the vector space $C_1$ with basis $u,v,w$. Think of a basis vector as one unit on the named vertex or edge. Negative coefficients let us subtract contributions. Define the linear *boundary map* #box[$d_1: C_1 -> C_0$] on each edge as target minus source.
$ d_1 u=b-a, quad d_1 v=c-b, quad d_1 w=a-c. $

#worked[Find every balanced flow][
  For $z=x u+y v+t w$, collecting coefficients gives
  $ d_1 z=(t-x)a+(x-y)b+(y-t)c . $
  Thus $d_1 z=0$ if and only if $x=y=t$. The entire kernel consists of multiples of $u+v+w$. At each vertex the incoming coefficient equals the outgoing one.
]

The kernel detects the return trip in both pictures. A second arrow is needed to tell us which trips count as boundaries.

#pagebreak(weak: true)

== A kernel followed by a quotient

For the filled triangle use $C_2$ with basis $F$ and define $d_2 F=u+v+w$. For the unfilled triangle use $C_2=0$. In both cases $d_1 d_2=0$. Every face boundary is a balanced flow.

#idea[Chain complex and homology][
  A *chain complex* of vector spaces consists of spaces $C_n$ for integers $n$ and linear maps $d_n: C_n -> C_(n-1)$ with $d_n d_(n+1)=0$ for every $n$. Use zero spaces and maps outside the degrees of interest.

  The *cycles* are $Z_n=ker d_n$. The *boundaries* are $B_n="im" d_(n+1)$. Since $B_n ⊆ Z_n$, we can form the *homology* space
  $ H_n (C) = Z_n slash B_n . $
]

The quotient identifies cycles that differ by a boundary. For the unfilled triangle $B_1=0$, so $H_1$ is one-dimensional. With the face present $B_1=Z_1$, so $H_1=0$. A complex is *exact at* $C_n$ when $B_n=Z_n$, equivalently when $H_n (C)=0$.

#worked[What happens in degree zero?][
  Here $d_0$ has target zero, so $Z_0=C_0$. The quotient by $B_0$ identifies #box[$[a]=[b]=[c]$] since each difference is a boundary. One generator remains. It is nonzero because the functional adding the three vertex coefficients kills every edge boundary but takes value one on $a$. Hence $H_0$ has dimension one in both pictures.
]

A kernel gave us the cycles. The cokernel of the inclusion $B_n -> Z_n$ now gives exactly the quotient above. Both constructions arise from universal properties.

At degree two the filled triangle has no nonzero cycle. A multiple of $F$ can have zero boundary only if its coefficient is zero. This check matters when a face is added. Declaring *two* distinct faces with the very same boundary would make their difference a new degree-two cycle, even though the degree-one answer would stay the same.

#pagebreak(weak: true)

== Maps of complexes induce maps of homology

Let $(C,d)$ and $(D,∂)$ be chain complexes. A *chain map* $F: C -> D$ consists of linear maps $F_n: C_n -> D_n$ satisfying $∂_n F_n=F_(n-1) d_n$ in every degree.

#plate[
  #image("../art/category-theory-chain-map.svg", width: 94%, alt: "Two rows of complexes in degrees n plus one, n and n minus one. Vertical maps F commute with the two horizontal boundary maps.")
][The right square shows that cycles map to cycles. The left shows that boundaries map to boundaries. These two facts let us act on the quotient.]

Identities and composites satisfy the square equations by pasting diagrams, giving a category of chain complexes.

#worked[Check the rule on classes][
  For $z in Z_n (C)$ the right square gives $∂_n F_n (z)=F_(n-1) d_n (z)=0$, so $F_n (z)$ is a cycle. If $z-z'=d_(n+1) y$, the left square gives
  $ F_n (z)-F_n (z') = ∂_(n+1) F_(n+1) (y). $
  Thus the images define the same class. The rule
  $ H_n (F)([z]) = [F_n (z)] $
  is well defined and linear by the operations on classes.
]

It preserves identity maps and sends a composite $G F$ to the composite of the induced maps, since each route sends $[z]$ to $[G_n (F_n (z))]$. Thus $H_n$ is a functor to $"Vect"$.

Include the unfilled triangle into the filled one using identities on vertices and edges and the unique map from zero on faces. Every square commutes. The induced map on $H_1$ sends the old generator to zero, because its image now bounds $F$.

#pagebreak(weak: true)

== Count the independent cycles

Take a finite graph with $v$ vertices, $e$ oriented edges and no declared faces. Allow parallel edges and loops. Its $c$ *components* are the groups of vertices connected by paths when either direction of travel is allowed. We claim
$ dim H_0 = c, quad dim H_1 = e-v+c . $

#plate[
  #image("../art/category-theory-tree.svg", width: 94%, alt: "On four vertices a,b,c,d the edges a to b, b to c and d to a connect all vertices. Dashed edges c to d and b to d are added in the second graph.")
][The first graph is connected and has $3-4+1=0$ independent cycles. The second has $5-4+1=2$.]

#worked[Use the quotient at the vertices][
  Adjacent vertices have equal classes in $H_0$ because their difference, up to sign, is a boundary. Along paths, all vertices in one component therefore give the same class. Choose one vertex per component. Their classes span $H_0$.

  For each component, sum just the coefficients on its vertices. This functional vanishes on every edge boundary, so descends to $H_0$. It returns 1 on the chosen vertex of that component and 0 on every other chosen vertex. The classes are independent, proving the first formula.

  Since $H_0=C_0 slash "im" d_1$, the image of $d_1$ has dimension $v-c$. Rank plus nullity gives $dim ker d_1=e-(v-c)$. With no faces $H_1=ker d_1$, proving the second formula.
]

To see both subtractions, extend a basis of the image in $C_0$ to a basis of $C_0$. The extra vectors project to a basis of the quotient. Next extend a basis of the kernel in $C_1$ to a basis of $C_1$. The images of the extra vectors span the image. A dependence among them would put a nonzero combination of the extra vectors in the kernel, contradicting independence.

#pagebreak(weak: true)

== When a map of edges is enough

A graph map sends vertices to vertices and edges to edges while respecting sources and targets. Extend each assignment linearly on the corresponding basis. Does that produce a chain map?

#worked[Check just one edge][
  If an edge $u$ runs from $a$ to $b$, its image edge runs from $F(a)$ to $F(b)$. Its boundary is $F(b)-F(a)$, the image of $b-a$. Hence the required square commutes on every basis edge, and therefore on all edge combinations. With no faces, all remaining squares involve zero maps.
]

If faces are present we must check one more square. For example a chain map from the filled triangle to the unfilled one cannot fix every edge. The boundary $u+v+w$ would have to map to a boundary in the unfilled triangle, where the only boundary of degree one is zero.

#practice[
+ In the second graph on the previous page exhibit two independent cycles and prove they form a basis of $H_1$.
+ A graph has two vertices, two parallel edges $u,v$ from the first to the second, and one loop $l$ at the second. Compute $H_0$ and give a basis for $H_1$ with no faces.
+ Reverse the orientation of one edge of a graph without faces. Construct an isomorphism between the two complexes. What scalar should multiply the reversed basis edge?
+ A complex has $C_2=bb(R)$, $C_1=bb(R)^3$, $C_0=bb(R)$, $d_2(t)=(t,t,0)$ and #box[$d_1(x,y,z)=x-y$]. All other spaces are zero. Verify the complex equation and find a basis for $H_1$.
+ Let $F,G: C -> D$ be chain maps with $F_n-G_n=∂_(n+1) s_n+s_(n-1) d_n$ for linear $s_n: C_n -> D_(n+1)$. Prove $H_n (F)=H_n (G)$. Such a family $s$ is called a chain homotopy.
][
+ Take the sums around $a -> b -> c -> d -> a$ and $a -> b -> d -> a$. Their boundaries cancel. Only the first uses $b -> c$, only the second uses $b -> d$, proving independence. There are no faces and the dimension is two, so they form a basis.
+ The graph is connected, so $H_0$ is one-dimensional, spanned by either vertex class. The loop has zero boundary and $u,v$ have equal boundaries. Thus $l$ and $u-v$ are cycles. They are independent, and $3-2+1=2$ gives the full dimension.
+ Fix vertices and unchanged edges. Send the old edge to minus its new version to restore its boundary. The same rule defines an inverse chain map. For a loop, the boundary is zero and any nonzero factor works with its reciprocal in the inverse.
+ We have $d_1 d_2(t)=t-t=0$. Cycles are $(x,x,z)$ and boundaries are $(t,t,0)$. Every cycle differs from $(0,0,z)$ by a boundary, and such a representative is zero in the quotient only if $z=0$. The single class $[(0,0,1)]$ forms a basis.
+ For a cycle $z$, the second summand vanishes because $d_n z=0$. Therefore $F_n (z)-G_n (z)=∂_(n+1) s_n (z)$ is a boundary. The two induced maps have identical values on every class.
]

= What a test object can see

A point of a set $X$ is the same data as a function $1 -> X$. In vector spaces a map from the zero space always gives zero, so it tells us very little. Try the real line instead. A linear map $bb(R) -> V$ is completely determined by the vector it assigns to 1, and every vector $v$ occurs by $t ↦ t v$.

These examples turn the choice of a *test object* into a mathematical question. What information do we get from the arrows starting or ending there?

#plate[
  #image("../art/category-theory-probe.svg", width: 94%, alt: "Left triangle composes u from S to X with f from X to Y to get f u. Right triangle composes f first with v from Y to S to get v f.")
][Keep $S$ fixed. Postcomposition changes the target of an arrow from $S$. Precomposition changes the source of an arrow into $S$.]

For any locally small $C$ and any $S$, the *covariant Hom functor* is
$ C(S,⋅): C -> "Set", quad X ↦ C(S,X). $
It sends $f: X -> Y$ to $u ↦ f u$. The *contravariant Hom functor* is
$ h_S=C(⋅,S): C^"op" -> "Set", quad X ↦ C(X,S). $
Given $f: X -> Y$ in $C$, the arrow #box[$f^"op": Y -> X$] acts by $v ↦ v f$. For contravariant functors we often name the original arrow as shorthand. Thus $h_S (f)$ denotes #box[$h_S (f^"op"): C(Y,S) -> C(X,S)$].

The identity laws give the functor identity equations. Associativity proves both composition equations. For instance $v(g f)=(v g) f$ says $h_S (g f)=h_S (f) h_S (g)$.

A *product category* has pairs of objects, pairs of arrows and componentwise composition. We can combine both rules into a single functor $C^"op" × C -> "Set"$. A map $X' -> X$ and a map $Y -> Y'$ act on $C(X,Y)$ by placing one arrow before and the other after. Associativity lets us perform these two steps in either order.

#pagebreak(weak: true)

== A whole problem represented by one object

A *presheaf* of sets on $C$ is a functor $P: C^"op" -> "Set"$. Call it *representable* when there are an object $R$ of $C$ and a natural isomorphism
$ C(⋅,R) ≅ P . $
For every $X$, an element of $P(X)$ can then be specified by one arrow $X -> R$. Naturality requires this correspondence to respect every change of $X$ by precomposition.

#plate[
  #image("../art/category-theory-truth.svg", width: 86%, alt: "A set X with four points a,b,c,d contains the shaded subset a,b. Arrows send a and b to 1 and c and d to 0.")
][Record membership in a subset by its characteristic function. The target $2={0,1}$ works for every set $X$.]

#worked[Represent the inverse image functor][
  Use $P(X)$ equal to the power set of $X$, acting by inverse image. For $S ⊆ X$, the function $χ_S: X -> 2$ takes value one exactly on $S$. Conversely, a function $u: X -> 2$ defines the subset $u^* ({1})$. Each rule undoes the other.

  To test naturality, take $f: Y -> X$. The function $χ_S ∘ f$ takes value one at $y$ exactly when $f(y) in S$. Thus $χ_(f^* (S)) = χ_S ∘ f$. This proves the required natural bijection.
]

For a covariant functor $F: C -> "Set"$ the corresponding meaning of representable is $C(R,⋅) ≅ F$. Our opening example represents the underlying-set functor on $"Vect"$ by $bb(R)$, since postcomposition carries the image of 1 to its image under the next linear map.

#pagebreak(weak: true)

== A product represents pairs of observations

Fix $A,B$ in $C$. Let $P(T)=C(T,A) × C(T,B)$. For an arrow $u: S -> T$ precompose both members of each pair by $u$. This is a presheaf. A product represents it.

#plate[
  #image("../art/category-theory-pair-probe.svg", width: 95%, alt: "A pair of arrows from T into A and B corresponds to one arrow h to a product. Projection and pairing are inverse operations between the indicated Hom sets.")
][The universal property supplies a bijection for each $T$. To check naturality, use an arbitrary arrow into $T$.]

#worked[Recover the projections from a representation][
  In one direction $h ↦ (p h,q h)$ is a bijection by the product property. Precomposition by $u$ gives $((p h)u,(q h)u)=(p(h u),q(h u))$, as required.

  Conversely suppose natural bijections $θ_T: C(T,R) -> P(T)$ are given. What could serve as projections? Take $T=R$ and evaluate at the identity. Write
  $ (p,q)=θ_R (1_R). $
  Naturality for $h: T -> R$ now forces $θ_T (h)=(p h,q h)$. Surjectivity gives a pairing for every pair and injectivity makes it unique. Thus $R,p,q$ form a product.
]

This is our first glimpse of a general principle. One element, the image of the identity, can describe a whole family of functions. The next lesson proves exactly when that works.

#pagebreak(weak: true)

== A quick obstruction to representability

For a small diagram with limit cone $(L,p_i)$, the functor $C(S,⋅)$ sends this cone to a limit cone of sets. An element of $C(S,L)$ is a map $u: S -> L$. Its projections give a compatible tuple $(p_i u)_i$. The definition of a limit supplies a unique $u$ for every compatible tuple. This proves the claim using the description of limits in $"Set"$ from Lesson 11.

The same statement holds for every naturally isomorphic functor, since component bijections transport the compatible tuples and the lift together. For a presheaf $C(⋅,S)$, change $C$ to $C^"op"$. It takes colimits of $C$ to limits of sets.

#worked[An impossible representation][
  Suppose direct image on power sets were represented by $"Set"(S,⋅)$. At a singleton $1$, the set of all functions $S -> 1$ has one member for every $S$. But $P(1)$ has two members, the empty subset and the whole set. The proposed bijection already fails at this one object.
]

#practice[
+ Which object represents $V ↦ V × V$ as a set of ordered vector pairs, with linear maps acting on both components? Check naturality.
+ For a presheaf $P$ represented by $R$, prove that $P(I)$ is a singleton whenever $I$ is initial.
+ Let $C$ be a poset. At which $X$ is $h_S (X)$ nonempty? Characterize the representable presheaves among those whose values are all empty sets or singletons.
+ Show directly that $C(⋅,S)$ turns a pushout $P$ of $X <- A -> Y$ into a pullback of sets. Specify all four sets and the maps.
+ Can the underlying-set functor on $"Vect"$ also be represented by $bb(R)^n$ when #box[$n>1$]? Test a proposed natural bijection first at the identity map of $bb(R)^n$, then on a linear functional.
][
+ Take $bb(R)^2$. A linear map $h: bb(R)^2 -> V$ gives $(h(1,0),h(0,1))$. The inverse sends $(v,w)$ to $(x,y) ↦ x v+y w$. Postcomposing with $T$ sends both vectors through $T$, proving naturality.
+ The representing bijection identifies $P(I)$ with $C(I,R)$. Initiality makes this set a singleton.
+ The set $C(X,S)$ is a singleton for $X <= S$ and empty otherwise. Thus $P(X)$ must be nonempty exactly on a *principal lower set* ${X | X <= S}$. Conversely, in that case the unique component bijections commute with every restriction, since each target has at most one element.
+ Precompose $C(P,S)$ along the pushout maps into $C(X,S)$ and $C(Y,S)$, then along the two legs from $A$ into $C(A,S)$. Pairs agreeing there glue uniquely to $P -> S$ by the pushout property. This is the pullback property.
+ Suppose $θ_V: "Vect"(bb(R)^n,V) -> V$ is a natural bijection and put $v=θ_(bb(R)^n) (1_(bb(R)^n))$. Naturality forces $θ_V (T)=T v$. For #box[$n>1$] find a nonzero functional killing $v$. For $v=0$ read any coordinate. Otherwise extend $v$ to a basis and read the second coordinate. This functional and zero agree on $v$, contradicting injectivity.
]

= The identity determines every answer

Imagine that for every object $X$ we must send each arrow $f: X -> A$ to an element of some set $P(X)$. The rules must commute with changes of $X$. It looks as though we face one decision per arrow. In fact, the whole problem has one place where we can make a choice.

#idea[Yoneda lemma][
  Let $C$ be small, $A$ an object and $P: C^"op" -> "Set"$ a presheaf. For #box[$h_A=C(⋅,A)$], evaluation at the identity gives a bijection
  $ "Nat"(h_A,P) -> P(A), quad α ↦ α_A (1_A) . $
  This bijection is natural in $A$ and $P$.
]

#plate[
  #image("../art/category-theory-yoneda.svg", width: 98%, alt: "Naturality of alpha at f from X to A sends the identity on A to p and by restriction to f. The last corner must be P of f applied to p.")
][Start with $1_A$ in the upper left. Precomposing it with $f: X -> A$ gives $f$ itself. Follow the other route to find $α_X (f)$.]

#worked[Why evaluation is injective][
  Set $p=α_A (1_A)$. For every $f: X -> A$ the naturality square says
  $ α_X (f) = α_X (1_A f) = P(f)(α_A (1_A)) = P(f)(p) . $
  Therefore two natural transformations with the same $p$ agree at every input of every component. This forces them to be equal.
]

The crucial move was to regard $f$ in two ways. It is an element of $h_A (X)$ and also the arrow that carries the identity to this element.

#pagebreak(weak: true)

== Every choice works

For $p in P(A)$ define $α_X (f)=P(f)(p)$ for each $f: X -> A$. To prove naturality take $u: Y -> X$. We must show that replacing $f$ by $f u$ has the same effect as applying $P(u)$ to the answer.
$ α_Y (f u)=P(f u)(p)=P(u)(P(f)(p))=P(u)(α_X (f)). $
The middle equality is the contravariant functor law. Also #box[$α_A (1_A)=P(1_A)(p)=p$]. This proves surjectivity and finishes the proof of the bijection.

== How the bijection changes

For another presheaf $Q$ and $β: P ⇒ Q$, the composite $β α$ has value $β_A (p)$ at $1_A$. This is exactly the result of carrying $p$ across $β_A$. Thus the bijection respects changes of the presheaf.

For $a: B -> A$, postcomposition gives a natural transformation $h_a: h_B ⇒ h_A$, sending $u: X -> B$ to $a u$. Associativity makes this natural in $X$. Precompose $α$ with $h_a$ and evaluate at $1_B$.
$ (α h_a)_B (1_B)=α_B (a)=P(a)(p) . $
This proves naturality in the representing object $A$, with both sides contravariant in $A$.

#idea[Covariant version][
  Apply the result to $C^"op"$. For $F: C -> "Set"$ we obtain
  $ "Nat"(C(A,⋅),F) ≅ F(A) . $
  An element $x in F(A)$ gives the rule $f ↦ F(f)(x)$ for every $f: A -> X$. In this version we vary the target of $f$.
]

The formulas also describe natural families for a locally small category, since each evaluation uses only a single arrow set and $P(A)$ or $F(A)$. We will use them for sets and vector spaces without forming a category of all large functors.

#pagebreak(weak: true)

== An object seen through all its tests

Set $P=h_B$. The lemma now gives a bijection
$ "Nat"(h_A,h_B) ≅ C(A,B). $
The transformation associated with $a: A -> B$ acts by postcomposition $u ↦ a u$. Postcomposition with an identity changes nothing, and consecutive postcompositions compose in the same order. Hence
$ y: C -> [C^"op","Set"], quad A ↦ h_A, quad a ↦ h_a $
is a fully faithful functor when $C$ is small. It is called the *Yoneda embedding*.

#worked[Recover an object from a representing family][
  Suppose $θ: h_A ≅ P$ and $ψ: h_B ≅ P$ represent the same presheaf. Their composite $ψ^(-1) θ$ corresponds to a unique arrow $a: A -> B$. Its inverse transformation corresponds to an arrow $b: B -> A$. The composites give identity transformations. Faithfulness yields $b a=1_A$, $a b=1_B$.

  The equation $ψ h_a=θ$ singles out $a$ uniquely. Other isomorphisms between $A$ and $B$ might ignore the chosen representations.
]

== Universal elements

For a presheaf $P$ call $p in P(A)$ *universal* if every $x in P(X)$ arises as $P(f)(p)$ for exactly one $f: X -> A$. By Yoneda, $p$ is universal exactly when the corresponding transformation $h_A ⇒ P$ is a natural isomorphism. We recover $p$ as the image of the identity.

For inverse image on subsets, the characteristic functions of Lesson 13 give the universal element ${1}$ in $P(2)$. Indeed every subset $S ⊆ X$ has a unique function $X -> 2$ with inverse image $S$ at ${1}$.

We could also use ${0}$. For each subset swap zero and one in the characteristic function. This gives a different representing bijection on the same object. The swap is exactly the unique isomorphism relating these representations. For the presheaf of pairs of arrows in Lesson 13, the chosen product gives the pair of projections as its universal element.

#pagebreak(weak: true)

== Classify all natural rules on triples

Write $X^n$ for the set of ordered $n$-tuples from $X$. A rule $X^3 -> X^2$ accepts a triple and returns a pair. Require the rule to commute with applying *any* function $f: X -> Y$ to entries. Which rules work?

A triple is a function $[3] -> X$, where $[3]={1,2,3}$. A pair is a function #box[$[2] -> X$]. Use the covariant lemma with $A=[3]$ and $F(X)=X^2$. The natural rules are in bijection with $[3]^2$. There are exactly nine.

#plate[
  #image("../art/category-theory-operations.svg", width: 96%, alt: "The first and third positions of the generic triple 1,2,3 are selected in reverse order as 3,1. The identical selection on a,b,c gives c,a.")
][Choose the output on the triple of distinct positions. Every possible input is obtained from it by one function, even when entries repeat.]

#worked[Why a branch based on equality can fail][
  Try returning $(a,b)$ if $a=b$ and $(b,c)$ otherwise. On $(1,2,3)$ the answer is $(2,3)$. Now apply a function sending 1 and 2 to 0 and 3 to 1. Transporting the old answer gives $(0,1)$. Recomputing on $(0,0,1)$ gives $(0,0)$. Naturality fails.
]

A rule in the list of nine chooses two fixed positions, with repetition allowed. Each commutes with any function on entries. Testing the identity tuple first discovers every possibility and turns verification into a short calculation.

#idea[The rule for any two arities][
  A natural operation $X^m -> X^n$ on sets is a function $[n] -> [m]$. Each output position specifies its input position. This includes $n=0$, when there is a unique empty output, and $m=0<n$, when no such rule exists. Test the empty set to see the obstruction in the last case.
]

#pagebreak(weak: true)

== Another use of the identity test

Let $U: "Vect" -> "Set"$ be the underlying-set functor. Which natural transformations $U ⇒ U$ are possible? The components are functions, so we have made no linearity assumption about them.

#worked[All natural operations on a single vector][
  We have $U(V) ≅ "Vect"(bb(R),V)$ naturally, by evaluation at 1. The covariant lemma says a rule is specified by $c in U(bb(R))$. For a vector $v$ take the linear map $t ↦ t v$. The resulting operation must send $v$ to $c v$.

  Conversely every real scalar $c$ works because $T(c v)=c T(v)$ for all linear $T$. All the component functions turn out to be linear.
]

Compare this with choosing one vector in every vector space. A natural choice must be preserved even by the zero endomorphism of each space. It therefore has to be zero. Specifying a vector as *input* to a rule makes an entire family of scalar multiples possible.

#practice[
+ Count natural rules $X^4 -> X^3$ on sets. How many always use three distinct positions? Specify what happens on the empty set.
+ Classify natural rules $V × V -> V$ for real vector spaces and all linear maps, with the components considered as functions of sets.
+ For the inverse image presheaf $P$, classify the natural transformations #box[$P ⇒ P$]. Compute the one whose component at $2$ sends ${1}$ to ${0}$.
+ Suppose $C(A,⋅)$ and $C(B,⋅)$ are naturally isomorphic. Show how to get the two inverse arrows between $A$ and $B$. Which direction comes from evaluation at $1_A$?
+ Let $m: A -> B$ in a small category. Prove that $m$ is mono exactly when every component of $h_m: h_A ⇒ h_B$ is injective. If all components are surjective, prove $m$ has a right inverse.
][
+ The three outputs on the identity tuple give $4^3=64$ choices, or $4 ⋅ 3 ⋅ 2=24$ with distinct positions. For $∅$ the only possible component is the empty function.
+ Pairs are represented by $bb(R)^2$, so Yoneda specifies an element $(a,b)$ there. The linear map with columns $v,w$ sends it to $a v+b w$. All such rules commute with linear maps and are distinguished by the standard pair.
+ Let $K=α_2 ({1})$. Since $S=χ_S^* ({1})$, naturality forces #box[$α_X (S)=χ_S^* (K)$]. Taking $K=∅$, ${0}$, ${1}$ or $2$ gives the empty set, complement, identity or whole set respectively. All commute with inverse images. The specified rule is complement.
+ A transformation $α: C(A,⋅) ⇒ C(B,⋅)$ evaluated at $1_A$ gives $u: B -> A$, and its inverse at $1_B$ gives $v: A -> B$. Their actions are precomposition by $u,v$. Composing in both orders and evaluating on identities gives $u v=1_A$ and $v u=1_B$.
+ The component at $X$ sends $f: X -> A$ to $m f$. Injectivity for every $X$ is precisely cancellation of $m$. If every component is surjective, choose the component at $B$ and lift $1_B$ to $r: B -> A$. Then $m r=1_B$.
]

= Moving a problem across a functor

A sound designer has a set $X$ of keys and wants each key to produce a vector in a signal space $V$. She can assign a vector to each key independently. If keys can be mixed with real coefficients, she also needs the response to a mixture. Linearity determines it from the individual responses.

Form the *free vector space* $F X$ on $X$. An element specifies a real coefficient $a_x$ for each $x in X$, with only finitely many nonzero coefficients. Add and scale coordinatewise. Let $e_x$ have coefficient one at $x$ and zero elsewhere. Each element has a unique expression $sum_x a_x e_x$ with finite support.

#plate[
  #image("../art/category-theory-extension.svg", width: 86%, alt: "A function u from X to the underlying set of V factors through x to e subscript x in the underlying set of F X. The upper row shows the unique linear map T from F X to V.")
][Write $U: "Vect" -> "Set"$ for the forgetful functor. A function $u: X -> U V$ specifies the response on each basis vector.]

#worked[Extend one key at a time][
  Define $T(sum_x a_x e_x)=sum_x a_x u(x)$. Each sum is finite, and the unique coordinates make the formula unambiguous. Combining coefficients shows that $T$ is linear. It has $T(e_x)=u(x)$ for every key. Conversely, linearity forces the displayed formula from those values, proving uniqueness.
]

The response to a mixture and the table of single-key responses are two descriptions of the same data.

#pagebreak(weak: true)

== Require the correspondence to respect change

For a function $a: X' -> X$ let $F a$ be the linear map carrying $e_(x')$ to $e_(a(x'))$. It exists by the extension property. The identity and composition laws follow on basis vectors and hence everywhere. Thus $F: "Set" -> "Vect"$ is a functor.

We have a bijection
$ "Vect"(F X,V) ≅ "Set"(X,U V), quad T ↦ (x ↦ T(e_x)). $
Relabeling keys by $a$ changes the value at $x'$ to $T(e_(a(x')))$. This is also the value given by the composite $T F a$. Applying a linear effect $b: V -> V'$ after $T$ gives values $b(T(e_x))$. The correspondence respects changes of both inputs.

#idea[Adjunction][
  Functors $L: C -> D$ and $R: D -> C$ form an *adjunction* $L ⊣ R$ when we have bijections
  $ Φ_(X,Y): D(L X,Y) -> C(X,R Y) $
  natural in $X$ and $Y$. We call $L$ the *left adjoint*, $R$ the *right adjoint* and $Φ(f)$ the *transpose* of $f$.
]

For $a: X' -> X$, $f: L X -> Y$ and #box[$b: Y -> Y'$] the naturality condition spells out as
$ Φ_(X',Y') (b ∘ f ∘ L a) = R b ∘ Φ_(X,Y) (f) ∘ a . $
Checking each variable separately suffices, by composing these two changes. Our extension calculation has proved $F ⊣ U$.

An adjunction can relate categories with very different arrows. For instance $U F X$ contains a zero vector and all formal linear combinations, so even $U F ∅$ has an element. This round trip cannot be naturally isomorphic to the identity on sets.

#worked[A relabeling that merges two keys][
  Let $a$ send $p,q$ to the same key $k$. Then $F a$ sends $2e_p-e_q$ to $2e_k-e_k=e_k$. A response $T$ after this merge gives $T(e_k)$. Assigning the same response to both keys first gives $2T(e_k)-T(e_k)$, the same vector.
]

#pagebreak(weak: true)

== Reading the two rows of an adjunction

#plate[
  #image("../art/category-theory-transpose.svg", width: 94%, alt: "Top row in D has L X prime to L X by L a, then to Y by f. Bottom row in C has X prime to X by a, then to R Y by the transpose of f.")
][The top row lies in $D$, the bottom row in $C$. Transposing the composite in the top row gives exactly the composite in the bottom row.]

Suppose we know $R$ and want to find a left adjoint. Fix $X$ and look at the covariant functor $Y ↦ C(X,R Y)$ on $D$. We seek an object $L X$ representing this functor. Dually, for a fixed $Y$ the presheaf $X ↦ D(L X,Y)$ should be represented by $R Y$.

#worked[A second left adjoint][
  Let $U$ now forget the marked point of a pointed set. Given $X$, form #box[$L X=X+1$] and mark the new element. On arrows use $a$ on the original summand and send the mark to the mark. This preserves identities and composition.

  A point-preserving map $L X -> (Y,y_0)$ is forced at the new point and arbitrary on $X$. Restriction to $X$ gives a bijection to functions $X -> Y$. Its inverse extends by sending the new point to $y_0$. Precomposition acts on the old elements and postcomposition preserves the forced value. Hence the bijection is natural and $L ⊣ U$.
]

If we used an existing member of $X$ as its marked point, we would impose a condition on that member's image. The fresh point leaves every original input free, even when $X$ is empty.

#pagebreak(weak: true)

== Adjunctions between posets

In thin categories arrow sets are empty or singletons. A natural bijection between two families of such sets exists precisely when they are nonempty in the same cases. Thus monotone maps $L: P -> Q$ and $R: Q -> P$ satisfy $L ⊣ R$ just when
$ L x <= y quad ⟺ quad x <= R y . $
This is a *Galois connection* in the monotone convention.

#plate[
  #image("../art/category-theory-adjoint-order.svg", width: 88%, alt: "Inverse image sends T back to f star T, and direct image sends S forward to its image. The left inclusion S into the inverse image holds exactly when the right inclusion of the image into T holds.")
][The upward arrows record inclusions. The two inclusions have exactly the same truth value.]

#worked[Images and inverse images][
  Order power sets by inclusion. For $f: X -> Y$, both operations of Lesson 4 preserve inclusion. For $S ⊆ X$ and $T ⊆ Y$,
  $ f_! (S) ⊆ T quad ⟺ quad S ⊆ f^* (T). $
  Each statement says that for every $x in S$ we have $f(x) in T$. Hence $f_! ⊣ f^*$.
]

Take the map of Lesson 4 with $X={a,b,c}$, $Y={x,y}$ and $f(a)=f(b)=x$, $f(c)=y$. The smallest $T$ with ${a} ⊆ f^* (T)$ is ${x}$. The largest $S$ with #box[$f_! (S) ⊆ {x}$] is ${a,b}$. In general $L x$ is the least $y$ satisfying #box[$x <= R y$]. Likewise $R y$ is the greatest $x$ satisfying $L x <= y$.

#pagebreak(weak: true)

== How many right adjoints can there be?

Suppose $L$ has right adjoints $R$ and $R'$. For fixed $Y$, the two adjunctions give bijections
$ C(X,R Y) ≅ D(L X,Y) ≅ C(X,R' Y) $
natural in $X$ and $Y$. Call the composite $θ_(X,Y)$.

#worked[Use Yoneda twice][
  Naturality in $X$ gives an isomorphism $u_Y: R Y -> R' Y$ inducing $θ_(X,Y)$ by postcomposition. This follows from Lesson 14 applied to the two representable presheaves.

  For $b: Y -> Z$, naturality in $Y$ gives $R' b ∘ u_Y ∘ t=u_Z ∘ R b ∘ t$ for all #box[$t: X -> R Y$]. Choose $X=R Y$ and $t=1_(R Y)$ to obtain $R' b ∘ u_Y=u_Z ∘ R b$. Thus #box[$R ≅ R'$] naturally, with a unique isomorphism inducing the prescribed bijections.
]

Reversing arrows gives the same uniqueness result for left adjoints. In a poset the isomorphism is equality.

#practice[
+ Let $X={p,q}$ and $u(p)=(2,1)$, $u(q)=(1,-1)$. Compute the linear extension on $3e_p-2e_q$. What does it give on $e_p+e_q$?
+ Prove that $n ↦ 3 n$ on nonnegative integers ordered by size has a right adjoint. Find it.
+ For $f: X -> Y$ show that $f^*$ itself has a right adjoint. Describe it by a condition on the whole fiber over each $y$, including empty fibers.
+ Let $Δ: C -> C × C$ send an object to two copies and an arrow to two copies. If binary products are chosen, show $Δ$ has a right adjoint. What gives its left adjoint when available?
+ Prove the rule for composing adjunctions. If $L ⊣ R$ and $M ⊣ S$ with $M$ following $L$, which functor is right adjoint to $M L$?
][
+ Linearity gives $3(2,1)-2(1,-1)=(4,5)$ and $(2,1)+(1,-1)=(3,0)$.
+ For nonnegative integers, $3 n <= m$ is equivalent to $n <= floor(m/3)$. The floor function here is monotone, so $m ↦ floor(m/3)$ is the right adjoint.
+ Set $R(S)={y in Y | f^(-1) ({y}) ⊆ S}$. Enlarging $S$ preserves membership, so $R$ is monotone. We have $f^* (T) ⊆ S$ exactly when every fiber over $T$ is contained in $S$, hence exactly when $T ⊆ R(S)$. Every $y$ with empty fiber belongs to $R(S)$ for all $S$.
+ The product functor acts on arrows as in Lesson 8. An arrow $Δ X -> (A,B)$ is a pair $X -> A$, $X -> B$, uniquely a map $X -> A × B$. Precomposition and postcomposition correspond by checking both projections. This is $Δ ⊣ (×)$. Reversing arrows gives the coproduct functor as left adjoint to $Δ$.
+ With $L: C -> D$ and $M: D -> E$ we have #box[$E(M L X,Z) ≅ D(L X,S Z) ≅ C(X,R S Z)$]. The bijections are natural in $X,Z$, so their composite is too. Thus $M L ⊣ R S$.
]

= Unit, counit and preserved limits

The adjunction $L ⊣ R$ gives a bijection $Φ: D(L X,Y) -> C(X,R Y)$ for each $X,Y$. From Yoneda we might suspect that the images of identities carry the essential information. This time there are two kinds of identity to try.

#idea[The two distinguished arrows][
  Put $Y=L X$ and transpose the identity on $L X$. The *unit* is
  $ η_X=Φ(1_(L X)): X -> R L X . $
  Put $X=R Y$ and transpose the identity on $R Y$ in reverse. The *counit* is
  $ ε_Y=Φ^(-1) (1_(R Y)): L R Y -> Y . $
]

By naturality, postcomposing the first identity with any $f: L X -> Y$ gives $Φ(f)=R f ∘ η_X$. Precomposing through $L$ in the second formula gives $Φ^(-1) (u)=ε_Y ∘ L u$ for $u: X -> R Y$. These two equations recover both directions of the bijection.

#worked[Check that the arrows form natural families][
  For $a: X -> X'$ compute $Φ(L a)$ two ways, first by changing the target of $1_(L X)$, then by changing the source of $1_(L X')$.
  $ R L a ∘ η_X = Φ(L a) = η_(X') ∘ a . $
  For #box[$b: Y -> Y'$] similarly compute
  $ b ∘ ε_Y = Φ^(-1) (R b) = ε_(Y') ∘ L R b . $
  These equations say $η: I_C ⇒ R L$ and #box[$ε: L R ⇒ I_D$] are natural.
]

In the free vector space example, $η_X$ sends $x$ to the formal basis vector $e_x$. The counit $ε_V$ sends a formal linear combination of vectors to its actual sum in $V$.

#pagebreak(weak: true)

== Two triangles remember the inverse laws

Transpose an identity and then undo the transpose. Both starting identities come back. Substitution into the formulas gives the *triangle identities*.

#plate[
  #image("../art/category-theory-triangles.svg", width: 98%, alt: "Left triangle takes L X to L R L X by L eta and back by the counit. Right takes R Y to R L R Y by the unit and back by R epsilon. Both composites are identities.")
][A unit inserts a round trip and a counit removes one. The object at each end of the bottom row stays the same.]

$ ε_(L X) ∘ L η_X = 1_(L X), quad R ε_Y ∘ η_(R Y)=1_(R Y). $

For a free vector space, the left composite sends $e_x$ to the formal symbol for $e_x$ and then evaluates that symbol back to $e_x$. It fixes a basis and hence every vector. The right composite takes an actual vector $v$ to its formal symbol and back to $v$.

#worked[What the triangles give in a poset][
  The unit and counit are the inequalities $x <= R L x$ and $L R y <= y$. All parallel arrows agree, so the triangles commute automatically. Conversely, these inequalities and monotonicity suffice. If $L x <= y$, then $x <= R L x <= R y$. If #box[$x <= R y$], then $L x <= L R y <= y$.
]

For images and inverse images the inequalities say that taking the image and pulling it back may enlarge a subset, while pulling back and then taking the image may shrink it.

#pagebreak(weak: true)

== Construct the adjunction from the triangles

Suppose we start with $L,R$ and natural transformations $η: I_C ⇒ R L$, #box[$ε: L R ⇒ I_D$] satisfying both triangle identities. Define functions between the two arrow sets by
$ Φ(f)=R f ∘ η_X, quad Ψ(u)=ε_Y ∘ L u . $
The arrows have the required endpoints. To test whether they undo each other, expand the definitions until a triangle can be used.

#worked[Undo both conversions][
  For $f: L X -> Y$, functoriality and naturality of $ε$ give
  $ Ψ(Φ(f)) = ε_Y ∘ L R f ∘ L η_X
    = f ∘ ε_(L X) ∘ L η_X
    = f . $
  The last equality uses the left triangle. For $u: X -> R Y$, naturality of $η$ and the right triangle give
  $ Φ(Ψ(u)) = R ε_Y ∘ R L u ∘ η_X
    = R ε_Y ∘ η_(R Y) ∘ u
    = u . $
]

Naturality of the resulting bijection still matters. For $a: X' -> X$ and #box[$b: Y -> Y'$] we compute
$ Φ(b f L a) = R b ∘ R f ∘ R L a ∘ η_(X')
  = R b ∘ R f ∘ η_X ∘ a . $
This is $R b ∘ Φ(f) ∘ a$ as required. The inverse of a natural family of bijections is natural by Lesson 5. We have reconstructed an adjunction.

== Where to look for a mistake

If a purported unit and counit fail one triangle, the proposed conversions already fail on an identity. If both triangles work but a family lacks naturality, the step that moves $f$ or $u$ past that family is unjustified. For example, take $L=R=I$ on sets. Let both families swap 0 and 1 on the particular set ${0,1}$ and be identities on all other sets. Each triangle holds because the swap squares to the identity. Yet for $f$ from a singleton into ${0,1}$ with value 0, the composite $Ψ(Φ(f))$ has value 1. Naturality fails for this very function.

#pagebreak(weak: true)

== Right adjoints preserve limits

Let $D: J -> cal(D)$ have limit $(P,p_i)$ and let $R: cal(D) -> cal(C)$ have left adjoint $L$. We claim $(R P,R p_i)$ is a limit of $R D$. A functor carries commuting triangles to commuting triangles, so we already have a cone. We must prove that every other cone factors uniquely.

#plate[
  #image("../art/category-theory-preserve.svg", width: 96%, alt: "A cone on R D from T on the left corresponds to a cone on D from L T at the right. The universal factor v into P transposes to h into R P.")
][Each outside leg on the left is the transpose of a leg on the right. Use the known limit on the right to construct the dashed arrow on the left.]

#worked[Transport all the legs together][
  Given a cone $s_i: T -> R D i$, transpose each leg back to $u_i: L T -> D i$. For #box[$a: i -> j$], naturality gives
  $ Φ(D a ∘ u_i)=R D a ∘ s_i=s_j=Φ(u_j). $
  Injectivity gives the cone equations on the right. Thus there is a unique #box[$v: L T -> P$] with $p_i v=u_i$.

  Set $h=Φ(v)$. Then $R p_i ∘ h=Φ(p_i v)=s_i$. Any other $h$ with these equations would transpose back to a map with all the same projections, hence to $v$. This proves the claim.
]

Reversing every arrow gives the dual theorem. *Left adjoints preserve colimits.* Both statements concern limits or colimits that exist in the source category.

#pagebreak(weak: true)

== Use preservation to test a proposal

The functor $U: "Vect" -> "Set"$ is right adjoint to free vector space. It takes a product of spaces to a product of sets with the same projections. For a linear equalizer modeled by a subspace, the underlying set consists of the vectors where the two maps agree. Could it be a left adjoint as well?

#worked[The empty diagram settles it][
  A left adjoint would preserve an initial object, since that is a colimit of the empty diagram. An initial vector space has one vector, but an initial set has none. Thus $U$ cannot be a left adjoint. Dually $F$ cannot be a right adjoint. It sends a singleton to a one-dimensional space, while a terminal vector space has dimension zero.
]

These arguments are useful because they can exclude a possible adjoint without ever having to guess a formula for it.

#practice[
+ For adjoining a marked point $L ⊣ U$, describe the unit and counit. Check both triangles on elements.
+ In a poset adjunction prove that $R L$ is monotone, extensive ($x <= R L x$) and idempotent. What are its fixed points?
+ For a function $f: X -> Y$ describe the subsets fixed by $f^* f_!$. Use the example $a,b ↦ x$, $c ↦ y$ to list all of them.
+ Assume $L ⊣ R$. Deduce from preservation that if $Y × Z$ exists then #box[$R(Y × Z) ≅ R Y × R Z$]. Give the comparison map. Which projections must it respect?
+ The free vector space on a disjoint union should be a coproduct of free vector spaces. Construct the isomorphism $F(X+Y) ≅ F X ⊕ F Y$ on basis vectors and specify its inverse.
][
+ The unit includes $X$ into $X+1$. The counit on $(Y,y_0)$ leaves old elements of $Y$ alone and sends the fresh mark to $y_0$. For the left triangle, old elements are included and then unchanged. The original added mark goes to a fresh mark and is sent back to the original one. For the right triangle each old element of $Y$ is included and then unchanged.
+ Monotonicity is inherited from $L,R$ and extensivity is the unit. The counit at $L x$ gives $L R L x <= L x$, hence $R L R L x <= R L x$. Extensivity at $R L x$ gives the reverse inequality. Each $R y$ is fixed by the same reasoning using $L R y <= y$. Every fixed $x$ equals $R(L x)$, so the fixed points are exactly the image of $R$.
+ The operation adds every point sharing a fiber with a selected point. A fixed set must contain the entire fiber of each member, so the fixed sets are precisely unions of fibers. Here they are $∅$, ${a,b}$, ${c}$ and ${a,b,c}$.
+ If $p,q$ are the original projections then $R p,R q$ make $R(Y × Z)$ a product by preservation. Into any chosen product of $R Y,R Z$ use $⟨R p,R q⟩$. Composing with the two chosen projections must recover $R p,R q$. The reverse comparison exists by the same property, and checking projections makes both composites identities.
+ Send $e_(L(x))$ to $(e_x,0)$ and $e_(R(y))$ to $(0,e_y)$, where $L,R$ here denote the tags. Extend linearly. The inverse takes a pair of finite sums to their combined sum with the first basis labels tagged left and the second tagged right. Each round trip restores every coefficient.
]

= Functions as elements

A lighting desk has three cues $T={0,1,2}$ and three lamps $A={a,b,c}$. A function $f: T × A -> B$, with $B={0,1}$, records whether a lamp should be on during a cue. We could store the table cell by cell. We could also store one entire lamp setting for each cue.

#plate[
  #image("../art/category-theory-curry.svg", width: 98%, alt: "The table has rows 100, 011 and 101 at cues 0, 1 and 2. On the right each cue points to a single word containing its row.")
][An entry is a bit. A row is a function $A -> B$. Read the second cue, labeled 1, as a function taking $a$ to 0 and $b,c$ to 1.]

Write $B^A$ for the set of all functions $A -> B$. Turning each row into a single value produces $k: T -> B^A$ by $k(t)(a)=f(t,a)$. This conversion is called *currying*. Its inverse takes $k$ and evaluates the chosen row at the given input.

#worked[Count the settings both ways][
  There are nine cells, so a table has $2^9=512$ possible settings. Each of the three cues can select one of $2^3=8$ rows. This gives $8^3=512$ choices. The conversion above explains why they correspond, including tables that repeat rows.
]

The same formulas work for arbitrary sets. They give natural bijections
$ "Set"(T × A,B) ≅ "Set"(T,B^A). $
Precomposing on the cue set substitutes a new cue into either description. Postcomposing on the output set applies the new function to every entry.

#pagebreak(weak: true)

== An exponential object

In a category with finite products fix $A,B$. An *exponential* $B^A$ comes with an evaluation arrow $"ev": B^A × A -> B$. For each $f: T × A -> B$ there must be exactly one $k: T -> B^A$ satisfying
$ "ev" ∘ (k × 1_A) = f . $

#plate[
  #image("../art/category-theory-exponential.svg", width: 89%, alt: "From T times A to B there is a direct arrow f. It factors through B to the power A times A by k times the identity followed by evaluation.")
][The product keeps the second input ready for evaluation. It is $k$ that is required to be unique.]

If a category has finite products and all exponentials it is *cartesian closed*. For each fixed $A$, the functor $T ↦ T × A$ then has right adjoint $B ↦ B^A$, using chosen products and exponentials.

#worked[Why this really is a functor][
  For $b: B -> C$ define $b^A: B^A -> C^A$ by transposing $b ∘ "ev"_B$. Thus
  $ "ev"_C ∘ (b^A × 1_A) = b ∘ "ev"_B. $
  For $b=1_B$, uniqueness gives $b^A=1_(B^A)$. For $c: C -> D$ evaluate $c^A b^A$ using the equation twice. The result is $c b ∘ "ev"_B$, so uniqueness gives $c^A b^A=(c b)^A$.
]

If $f$ has transpose $k$, precomposing $f$ by $a × 1_A$ gives transpose $k a$, and postcomposing by $b$ gives transpose $b^A k$ by the same evaluation equation. This proves naturality. The transpose of evaluation is the identity on $B^A$ since #box[$1_(B^A) × 1_A$] is an identity. By Lesson 16, evaluation is the counit.

#idea[Recover the arrows as points][
  Take $T=1$, a terminal object. The second projection $1 × A -> A$ is invertible with inverse pairing the unique arrow to $1$ with $1_A$. Hence arrows $1 -> B^A$ correspond exactly to arrows $A -> B$. This observation will help us recognize all graph maps in Lesson 21.
]

#pagebreak(weak: true)

== Implication from an order

View a poset with greatest element and binary meets as a category. A product is a meet. The exponential requirement for $a,b$ becomes
$ t ∧ a <= b quad ⟺ quad t <= b^a . $
So $b^a$ must be the greatest $t$ satisfying the left side. Conversely, if such a greatest element exists, every smaller $t$ works too, since decreasing $t$ can only decrease the meet or leave it unchanged. This gives the equivalence. The operation is often written $a ⇒ b$ and called *implication*.

#worked[Subsets of a fixed set][
  In the poset of subsets of $S$ the meet is intersection. For $A,B ⊆ S$ put #box[$E=(S ∖ A) ∪ B$]. If $T ∩ A ⊆ B$, every member of $T$ either lies outside $A$ or belongs to $B$. Thus $T ⊆ E$. Conversely $T ⊆ E$ forces every member of $T ∩ A$ into $B$. So $B^A=E$.

  For $S={1,2,3,4}$, $A={1,2}$ and $B={2,3}$, the largest allowed $T$ is ${2,3,4}$. Only 1 would violate the condition.
]

This need for a greatest admissible element can rule out exponentials. Take a poset with bottom 0, top 1 and three mutually incomparable middle elements $a,c,d$. To satisfy $t ∧ a <= 0$ we may use $0,c,d$. Neither $c$ nor $d$ dominates the other. Thus $0^a$ fails to exist even though all binary meets exist.

== A category where exponentials fail

If $"Vect"$ were cartesian closed, then for each $A$ the functor $V ↦ V × A$ would be a left adjoint. It would preserve the initial object. But $0 × A ≅ A$, which is initial only for the zero space. Thus for nonzero $A$ this product functor cannot have a right adjoint.

What prevents ordinary evaluation of linear maps from working? Pointwise addition and scaling do make the linear maps $A -> B$ into a vector space. Yet $(T,a) ↦ T(a)$ need not be a linear function on the product. Scaling both entries by 2 multiplies the output by 4. This is incompatible with linearity whenever $T(a)$ is nonzero.

#pagebreak(weak: true)

== A table that cannot list every row

Suppose we try to list all binary functions on $A$, using an index in $A$ for each row. For a proposed list $e: A -> 2^A$, the table entry at $(x,a)$ is #box[$g(x,a)=e(x)(a)$]. Can the list be onto?

#plate[
  #image("../art/category-theory-diagonal.svg", width: 88%, alt: "A four by four binary table has diagonal entries 0,1,0,1. They are extracted and flipped to produce the new row 1,0,1,0.")
][Read the flipped column as a new row. It differs from row 0 at position 0, from row 1 at position 1, and so on.]

#worked[Cantor's diagonal argument][
  Define $d: A -> 2$ by $d(a)=1-g(a,a)$. If $d=e(x)$ for any $x$, we would have $d(x)=g(x,x)=1-g(x,x)$, impossible for a bit. Thus $e$ misses $d$.

  This works for any set $A$. By the characteristic-function correspondence it also proves that there is no surjection $A -> P(A)$. For $A=∅$ the missed row is the empty function.
]

The proof used a function on outputs that changes every value. Replacing the flip by an arbitrary operation suggests a more general conclusion about fixed points.

#pagebreak(weak: true)

== Lawvere's fixed point argument

In a category with finite products let a *point* of $A$ mean an arrow $1 -> A$ from a terminal object. Suppose $g: A × A -> Y$ has the following property. For each arrow $d: A -> Y$ there is a point $x$ of $A$ with
$ g ∘ ⟨x,a⟩ = d ∘ a quad "for every point " a: 1 -> A . $
We only ask the row to agree with $d$ at points. When $Y^A$ exists, a list #box[$e: A -> Y^A$] gives #box[$g="ev" ∘ (e × 1_A)$]. Writing the hypothesis directly in terms of $g$ lets the proof work even without exponentials.

#worked[Every endomorphism of Y has a fixed point][
  Choose $t: Y -> Y$ and form the arrow $d=t ∘ g ∘ ⟨1_A,1_A⟩$. Use the hypothesis to find $x$ for this $d$. Put $y=g ∘ ⟨x,x⟩: 1 -> Y$. Choosing $a=x$ gives
  $ y = d x = t ∘ g ∘ ⟨x,x⟩ = t y . $
  Thus $y$ is a fixed point of $t$. The binary flip in $"Set"$ has no fixed point, which explains the impossibility on the preceding page.
]

#text(size: .89em, fill: muted)[F. W. Lawvere, _Diagonal Arguments and Cartesian Closed Categories_, #link("https://www.tac.mta.ca/tac/reprints/articles/15/tr15.pdf#page=7", text(fill:accent)[Theorem 2.2]), _Reprints in Theory and Applications of Categories_ 15 (2006), p. 7. Theorem 1.1 gives the cartesian closed version.]

#practice[
+ For the lighting table write the curried function on each cue. After replacing each output by its opposite bit, what row does cue 2 return?
+ In $"Set"$ describe $B^∅$, $∅^A$ for nonempty $A$, and $B^1$ for a singleton $1$. Verify the empty-input case by the universal property.
+ In a chain with greatest element $⊤$ find $b^a$ by separating the cases $a <= b$ and $a>b$.
+ Give a natural bijection $(B × C)^A ≅ B^A × C^A$ in sets and its inverse. Which general theorem predicts it?
+ Suppose a set $Y$ contains distinct elements $p,q$. Construct a map $Y -> Y$ without fixed points. Deduce that no set $A$ admits a surjection $A -> Y^A$.
][
+ The rows are $0 ↦ 100$, $1 ↦ 011$, $2 ↦ 101$, read in lamp order $a,b,c$. Applying the flip to each entry of the final row gives 010.
+ The only function from $∅$ to $B$ is empty, so $B^∅$ is a singleton. For each $T$, $T × ∅$ is empty and admits one function to $B$, agreeing with the one map from $T$ to a singleton. No function from nonempty $A$ to $∅$ exists. Evaluation at the sole element of $1$ identifies $B^1$ with $B$.
+ If $a <= b$ then $min(t,a) <= b$ for all $t$, giving $b^a=⊤$. If $a>b$ the inequality holds exactly for $t <= b$, giving $b^a=b$.
+ Send $f$ to its coordinate functions, and $(g,h)$ to #box[$a ↦ (g(a),h(a))$]. These rules undo each other and commute with substitution and maps on outputs, pointwise. The right adjoint $B ↦ B^A$ preserves products by Lesson 16.
+ Send $p$ to $q$ and every other element to $p$. Each element moves. A surjection $e: A -> Y^A$ would give #box[$g(x,a)=e(x)(a)$] realizing every function as a row. The fixed point argument applied to this $g$ contradicts the map just constructed.
]

= The algebra of a list

A row of buttons records a sequence of actions. Order matters and a button may appear several times. Recording nothing is also allowed. If $X$ is the set of buttons, these records form the set $T X$ of finite lists of elements of $X$, including the empty list $[ ]$.

Joining two lists in order by *concatenation* gives a monoid with unit $[ ]$. Call this monoid $F X$. A function $f: X -> Y$ acts entry by entry. It preserves concatenation and the empty list. Thus $F$ is a functor from $"Set"$ to $"Mon"$, the category of monoids and functions preserving multiplication and the unit. With the forgetful functor $U$ we have $T=U F$.

#worked[One value per letter determines a homomorphism][
  Let $M$ be a monoid and $u: X -> U M$ a function. Extend it by
  $ [x_1,…,x_n] ↦ u(x_1) ⋯ u(x_n). $
  The empty product is the unit. Associativity lets us divide a product at any cut, so concatenation becomes multiplication. Conversely, every list is a concatenation of one-letter lists. A monoid homomorphism is forced by its values there.
]

Restriction to one-letter lists and this extension are inverse. Relabeling the letters before multiplying gives the same product as changing $u$ by precomposition. A monoid homomorphism after multiplying preserves both products and the unit. Hence the correspondence is natural on both sides. We have proved $F ⊣ U$.

For example, sending $a$ to 2 and $b$ to 3 in the additive monoid of integers sends $[a,b,a]$ to 7. In the multiplicative monoid of integers it sends the same list to 12. The operation of the receiving monoid determines how to combine entries.

#pagebreak(weak: true)

== One layer of lists at a time

The unit $η_X: X -> T X$ sends each element to its singleton list. The counit #box[$ε_M: F U M -> M$] multiplies the entries of a list in $M$. Taking $M=F X$ makes this multiplication concatenation. The underlying function
$ μ_X = U ε_(F X): T T X -> T X $
therefore flattens one level of nested lists.

#plate[
  #image("../art/category-theory-lists.svg", width: 88%, alt: "A list whose entries are the two letters a,b, an empty list, and the three letters c,a,a flattens to a,b,c,a,a.")
][The empty list contributes no letters. The order of the other letters is retained.]

#idea[Monad][
  A *monad* on $C$ consists of a functor $T: C -> C$ and natural transformations $η: I_C ⇒ T$, $μ: T T ⇒ T$ satisfying
  $ μ_X ∘ η_(T X)=1_(T X)=μ_X ∘ T η_X, $
  $ μ_X ∘ T μ_X=μ_X ∘ μ_(T X). $
  These are the two unit laws and the associative law.
]

For lists, relabeling commutes with making a singleton and with concatenation. This verifies naturality. Wrapping a whole list as the only entry of a new list and then flattening changes nothing. Replacing each individual letter by its singleton list and flattening also restores the list. These are exactly the two unit laws.

#pagebreak(weak: true)

== Why every adjunction gives a monad

#plate[
  #image("../art/category-theory-associative.svg", width: 95%, alt: "A three-level list flattens first inside to lists a,b,c and d, or first outside to lists a and b,c and d. The second flattening in either case yields a,b,c,d.")
][The two paths from $T T T X$ to $T X$ erase the two layers in different orders. Both retain the letters in their original order.]

For lists this proves associativity in general. Label a letter by its three successive positions in a nested list. Both ways of flattening read the letters in the same order, first by outer position, then middle position, then inner position. Empty lists supply no positions.

#worked[Translate the triangle identities][
  For any adjunction $L ⊣ R$ put $T=R L$, keep the unit $η$ and set $μ_X=R ε_(L X)$. This is natural since for $a: X -> Y$ the naturality of $ε$ gives #box[$L a ∘ ε_(L X)= ε_(L Y) ∘ L R L a$]. Apply $R$.

  The right triangle at $L X$ reads $μ_X η_(T X)=1_(T X)$. Applying $R$ to the left triangle at $X$ gives $μ_X T η_X=1_(T X)$.

  For associativity, use naturality of $ε$ on the arrow $ε_(L X): L R L X -> L X$ itself. It says
  $ ε_(L X) ∘ L R ε_(L X) = ε_(L X) ∘ ε_(L R L X) . $
  Applying $R$ gives $μ_X T μ_X = μ_X μ_(T X)$.
]

We can now study lists with their two operations entirely inside the category of sets. The next question is what it means to evaluate a list as a single element.

#pagebreak(weak: true)

== Evaluating in stages

An *algebra* for a monad $T$ is an object $X$ with an arrow $a: T X -> X$ satisfying
$ a η_X=1_X, quad a ∘ T a = a ∘ μ_X . $
For lists, the first law says a singleton evaluates to its entry. The second says evaluating a list of lists in stages gives the same answer as flattening it and evaluating once.

#plate[
  #image("../art/category-theory-algebra.svg", width: 96%, alt: "An algebra square evaluates nested lists by applying a to each inner list or by flattening first. In the example summing the lists 2,3 and 4 gives 5 and 4 then 9, also the direct sum.")
][The square on the right uses addition on integers. The empty list would evaluate to zero.]

#worked[Recover a monoid from an algebra][
  Put $e=a([ ])$ and $x ⋆ y=a([x,y])$. Apply the second law to $[[ ],[x]]$. Evaluating in stages gives $e ⋆ x$ and flattening gives $a([x])=x$. Similarly $[[x],[ ]]$ gives $x ⋆ e=x$.

  Now use $[[x,y],[z]]$ and $[[x],[y,z]]$. Their flattened lists coincide, giving
  $ (x ⋆ y) ⋆ z = a([x,y,z]) = x ⋆ (y ⋆ z) . $
  This is the monoid law.
]

For any list $w$ and entry $x$, evaluating $[w,[x]]$ in the two ways gives $a(w " followed by " x)=a(w) ⋆ x$. Induction from the empty list shows that $a$ is exactly multiplication in the recovered monoid. Conversely, multiplication in any monoid evaluates lists by a rule satisfying both laws, by the unit and associativity.

#pagebreak(weak: true)

== Which maps preserve evaluation?

An arrow $f: X -> Y$ between algebras $(X,a)$ and $(Y,b)$ is an *algebra morphism* when
$ f ∘ a = b ∘ T f . $
This says that evaluating first and then changing the answer by $f$ gives the same result as changing every input before evaluation.

Identities satisfy the equation since $T$ preserves them. If $g$ is another algebra morphism from $(Y,b)$ to $(Z,c)$, then
$ (g f) ∘ a = g ∘ b ∘ T f = c ∘ T g ∘ T f = c ∘ T(g f). $
So the algebras and their morphisms form a category.

#worked[Find all morphisms for the list monad][
  Apply the equation to the empty list. We get $f(e_X)=e_Y$. Apply it to $[x,x']$ to obtain $f(x ⋆ x')=f(x) ⋆ f(x')$. Thus an algebra morphism preserves the monoid operations.

  Conversely a monoid homomorphism preserves each finite product, by induction on list length starting with the unit. This is the algebra equation for every list.
]

The correspondence preserves the underlying functions, their composites and identities. The category of algebras for the list monad therefore recovers the category of monoids.

#practice[
+ Write $η_(T X) (w)$ and $T η_X (w)$ for $w=[a,b]$. Repeat for $w=[ ]$. What happens after $μ_X$?
+ Does evaluating a nonempty list of real numbers by its arithmetic mean, with the empty list evaluated as zero, define a list algebra? Test $[[0],[3,6]]$.
+ Show that a list of strings can be evaluated by concatenation. Prove string length is a morphism to the list algebra given by addition on nonnegative integers.
+ For any monad prove $(T X,μ_X)$ is an algebra. Show that $T f$ is an algebra morphism from it to $(T Y,μ_Y)$ whenever $f: X -> Y$.
+ Define $T X=X+1$ by adjoining a fresh symbol. Map old elements by the given function and fresh symbols to fresh symbols. Take $η_X$ to include old elements and $μ_X$ to merge both fresh symbols. Verify the monad laws and identify all its algebras.
][
+ The two results for $[a,b]$ are $[[a,b]]$ and $[[a],[b]]$. For $[ ]$ they are $[[ ]]$ and $[ ]$. The first wraps the list itself and the second wraps each entry. Flattening either gives exactly the original list.
+ The two inner means are 0 and $9/2$, whose mean is $9/4$. The flattened list has mean $9/3=3$. The two-stage law fails, independently of the value assigned to the empty list.
+ Concatenation keeps characters in order under either grouping and has the empty string as unit. This gives a monoid and hence a list algebra. Length preserves the unit and adds under concatenation, as required.
+ The first law is $μ_X η_(T X)=1_(T X)$, one monad unit law. The second is $μ_X T μ_X = μ_X μ_(T X)$, monad associativity. The morphism equation #box[$T f ∘ μ_X=μ_Y ∘ T T f$] is naturality of $μ$.
+ Inclusion and merging commute with relabeling. Both unit maps fix old entries. On the new symbol, $η_(T X)$ picks the inner copy and $T η_X$ the outer copy. Merging restores the original symbol. From three layers both composites fix old entries and send any of the three fresh symbols to the single fresh symbol. An algebra must return each old element unchanged, leaving just the choice of an element $x_0$ for the fresh symbol. Both two-stage routes send either fresh symbol to $x_0$. Thus the algebras are pointed sets.
]

= A network seen by two tests

A stage manager can approve a change by either of two procedures. Both start in state $a$ and end in state $b$. A third procedure stays in state $b$. The procedures matter individually, so we need a graph with distinct parallel edges.

#plate[
  #image("../art/category-theory-graph.svg", width: 96%, alt: "A graph has parallel arrows u and v from a to b and a loop w at b. The accompanying table gives each edge its starting and ending vertex.")
][A table with one row per edge reconstructs this graph if we also keep the vertex list. An isolated vertex would never appear in the table.]

Our category $"Graph"$ uses directed graphs $G$ with sets $V_G,E_G$ of vertices and edges, and functions $s_G,t_G: E_G -> V_G$. Loops are allowed and optional. A graph map $φ: G -> H$ is a pair of functions $φ_V: V_G -> V_H$ and $φ_E: E_G -> E_H$ satisfying
$ s_H φ_E = φ_V s_G, quad t_H φ_E = φ_V t_G . $
Identities and composition act on the two functions separately. Pasting the endpoint equations proves that a composite is again a graph map.

#worked[How many endomorphisms does this graph have?][
  The loop must map to a loop. Only $w$ works, forcing $b ↦ b$. If $a ↦ a$, each of $u,v$ can map to either of the parallel edges, giving four maps. If $a ↦ b$, both edges must go to $w$, giving one more. There are five maps in total.
]

An *automorphism* is an isomorphism from an object to itself. Which of the five maps are automorphisms?

A graph comes with no prescribed identities or composites. We could form its path category, as in Lesson 2. For now an edge must map to a single edge.

#pagebreak(weak: true)

== A graph is a presheaf

Let $J$ have two objects $v,e$ and exactly two nonidentity arrows $σ,τ: v -> e$. The only possible compositions with these arrows use identities. A presheaf #box[$G: J^"op" -> "Set"$] therefore chooses two sets and two functions in the reverse direction.

#plate[
  #image("../art/category-theory-shapes.svg", width: 94%, alt: "On the left, sigma and tau point from v to e. On the right, source and target functions point from the edge set of G to the vertex set of G.")
][The letters $v,e$ in $J$ name the two kinds of data. The arrows in $J$ specify the two ways to inspect the end of an edge.]

Read $G(v)=V_G$, $G(e)=E_G$, $G(σ)=s_G$ and $G(τ)=t_G$. A natural transformation has two component functions. Naturality for $σ$ is the source equation of a graph map and naturality for $τ$ is the target equation. This identifies $"Graph"$ with $[J^"op","Set"]$.

#worked[Compute the two representable graphs][
  The presheaf $D=h_v$ has $J(v,v)={1_v}$ as its vertex set. Its edge set $J(e,v)$ is empty. It is a dot.

  The presheaf $I=h_e$ has vertices $J(v,e)={σ,τ}$ and one edge $1_e$. Its source is $1_e σ=σ$ and its target is $1_e τ=τ$ by precomposition. It is a single directed edge between distinct vertices.
]

These are the two test graphs from the cover. An ordinary vertex or an ordinary edge in a large graph will be detected by a whole map out of one of these little graphs.

#pagebreak(weak: true)

== Read off vertices, edges and incidence

#plate[
  #image("../art/category-theory-evaluate.svg", width: 94%, alt: "The dot D has one vertex and no edges. The interval I has two vertices sigma and tau joined by the unique edge. Maps out of D and I pick vertices and edges.")
][When $I$ maps to a loop, both vertices go to the same place. They are still distinct in the test graph.]

Yoneda applied to $J$ gives natural bijections
$ "Graph"(D,G) ≅ V_G, quad "Graph"(I,G) ≅ E_G . $
For $D$ this means choosing an image for its sole vertex. For $I$ choose the image edge. The endpoint rules force the vertex images, so there is exactly one map for every edge choice.

Let $d_s,d_t: D -> I$ pick the two ends. For $h: I -> G$, its source and target as an edge of $G$ are encoded by the composites $h d_s$ and $h d_t$. The tests recover the incidence functions as well as the two sets.

#worked[Rebuild a graph by a colimit][
  Take one copy of $D$ per vertex and one copy of $I$ per edge. For each edge put a map from the source copy of $D$ into the source end of its $I$, and another from the target copy into the target end. A loop uses the same dot twice.

  A cocone to a graph $H$ chooses an image vertex for each vertex and an image edge for each edge. The cocone equations say exactly that the endpoints agree. Label each dot by its vertex in $G$ and each copy of $I$ by its edge in $G$. These maps form a cocone. The choices in the cocone to $H$ specify exactly one graph map $G -> H$ carrying the labels to their chosen images. Thus $G$ is a colimit.
]

#pagebreak(weak: true)

== What is glued and what stays separate?

#plate[
  #image("../art/category-theory-glue.svg", width: 96%, alt: "Three separate copies of an edge have endpoints linked to vertex copies a and b. Identifying linked endpoints yields two parallel edges a to b and a loop at b.")
][The gluing diagram identifies the linked endpoints. The edges $u,v,w$ remain distinct. The bottom edge uses the same dot at both ends.]

The proof by cocones has a useful concrete explanation. A graph limit or colimit can be computed *pointwise*, once on the sets of vertices and once on the sets of edges.

#worked[Proof for limits][
  Given a small diagram of graphs, take the two set limits. A compatible tuple of edges gives a tuple of source vertices and a tuple of target vertices. Both are compatible because every diagram map respects the endpoints. Thus we have a graph with projections that are graph maps.

  Given a cone of graph maps, the two set limits give unique vertex and edge functions to these tuples. The endpoint equations hold in every coordinate by the original cone maps. Hence the functions define the unique graph map into our cone.
]

For colimits take the two tagged unions with the identifications of Lesson 11. Equivalent edge representatives have equivalent sources and targets. This holds for each generating identification because it comes from a graph map, hence along every chain. The two functions induced by a cocone respect endpoints on each representative. They give the unique graph map out of the quotient. Thus $"Graph"$ has all small limits and colimits.

#pagebreak(weak: true)

== Product means simultaneous steps

In $G × H$ a vertex is a pair $(x,y)$ of vertices and an edge is a pair $(u,v)$ of edges. Its source and target are
$ (s_G (u),s_H (v)), quad (t_G (u),t_H (v)). $
These are exactly the two pointwise products. An edge requires an edge in each factor. Staying at a vertex therefore requires a loop in the corresponding factor.

#worked[The product of two single edges][
  Label the ends of $I$ by 0 and 1. Then $I × I$ has vertices $00,01,10,11$ and exactly one edge, $00 -> 11$. The two other vertices are isolated. A square with horizontal and vertical moves would allow one coordinate to remain still without a loop.
]

The terminal graph $1$ has one vertex and one loop. The initial graph has no vertices and no edges. In particular $D$ and $1$ differ. A point $1 -> G$ picks a loop, while $D -> G$ picks a vertex.

#practice[
+ For the opening graph $G$, count maps $D -> G$, $I -> G$, $1 -> G$ and #box[$G -> D$]. Explain each number.
+ List the automorphisms of $G$. Why can no automorphism swap the vertices?
+ Glue the target end of one $I$ to the source end of a second $I$ using a pushout over $D$. Describe its maps to an arbitrary graph $H$. How many maps does it have to $G$?
+ Form the coequalizer of $d_s,d_t: D -> I$ in $"Graph"$. What makes it terminal?
+ For a general graph $H$ describe the vertices and edges of $D × H$ and $I × H$. How many of each occur when $H=G$? You will use both in Lesson~21.
][
+ The dot picks either vertex, giving two maps. The interval picks one of three edges, giving three. A point must pick a loop, so only $w$ works. A map #box[$G -> D$] would have to send three edges into the empty set, so none exists.
+ The only loop forces $b$ to be fixed. Invertibility then fixes $a$. The loop is fixed and the two parallel edges can either be fixed or interchanged. Both assignments have inverses, giving two automorphisms.
+ The pushout gives a directed path of length two. Its maps choose two consecutive edges in $H$ by matching the shared vertex. In $G$ any first edge ends at $b$, forcing $w$ next. There are three maps.
+ Identify the two ends. On edges there are no identifications because $D$ has none. The result has one vertex and one loop. Every graph has unique vertex and edge functions to these singletons, automatically preserving endpoints.
+ The product $D × H$ has vertices $V_H$ and no edges. In $I × H$ each edge of $H$ goes from its source in the first copy of $V_H$ to its target in the second. With $G$ the counts (vertices, edges) are $(2,0)$ and $(4,3)$ respectively.
]

= Testing membership along an edge

For a set $X$, a subset is recorded by a function $χ: X -> 2$. The subset can be recovered by pulling back the inclusion of the element 1. How many truth values would we need to describe a subgraph of a graph?

First specify what we mean by a subobject. A *subobject* of $G$ is a monomorphism $m: S -> G$ considered up to isomorphism over $G$. Two such arrows $m,m'$ give the same subobject when there is an isomorphism $u: S -> S'$ with $m' u=m$.

#plate[
  #image("../art/category-theory-classifier.svg", width: 79%, alt: "A pullback square with subobject m from S to G on the left and true from the terminal object to Omega on the right. The bottom arrow is the characteristic map from G to Omega.")
][The top arrow is forced by terminality. We seek the bottom arrow for which this is a pullback.]

#idea[Subobject classifier][
  In a category with finite limits a *subobject classifier* is an object $Ω$ with an arrow $"true": 1 -> Ω$ from the terminal object. For every mono $m: S -> G$ exactly one $χ_S: G -> Ω$ must make this square a pullback.
]

Why does every map $χ: G -> Ω$ then classify a subobject? Form its pullback square. Two arrows into the top left corner that agree after $m$ also agree along the top leg because $1$ is terminal. Uniqueness of the pullback lift makes them equal, so $m$ is mono. Any other choice of pullback gives the same subobject by unique isomorphism over $G$.

In $"Set"$ take $Ω=2$ with $"true"$ selecting 1. A mono is injective and gives the same subobject as the inclusion of its image. Pulling back $"true"$ along $χ$ selects precisely the inputs sent to 1. The given image determines these inputs, and all remaining inputs must go to 0, proving uniqueness.

#pagebreak(weak: true)

== Identify the subobjects of a graph

A graph map $m: S -> G$ is mono exactly when its vertex and edge functions are both injective. If both are injective we can cancel each function separately, proving the assertion in one direction.

Conversely, if two vertices of $S$ have the same image, the corresponding maps $D -> S$ agree after $m$. Monicity forces equality. Two edges with the same image likewise give maps $I -> S$ that agree after $m$, so are equal. This is why both tests of Lesson 19 are useful.

The vertex and edge images of a mono form a *subgraph*. Each image edge has both endpoints among the image vertices. The maps onto the images are componentwise bijections, hence yield an isomorphism by Lesson 5. We may therefore replace $S$ by its image and write $V_S ⊆ V_G$ and $E_S ⊆ E_G$. Two subgraphs isomorphic over $G$ have exactly the same vertices and edges.

#plate[
  #image("../art/category-theory-membership.svg", width: 99%, alt: "Five subgraphs of the single edge are represented by neither vertex, only the target, only the source, both vertices with no edge, and both vertices with the edge.")
][Solid dots and a solid arrow are selected. Hollow dots and dashed arrows show the unselected parts of the test graph $I$.]

#worked[Predict the size of the classifier][
  If $Ω$ works, maps $D -> Ω$ must correspond to subgraphs of $D$. There are two. Thus $Ω$ needs two vertices. Maps $I -> Ω$ must correspond to subgraphs of $I$. Four omit the edge and one includes it. Hence $Ω$ needs five edges.
]

The five pictures also predict the endpoints. A map $I -> Ω$ picks an edge. By the pointwise pullback rule, a vertex of $I$ belongs to the subgraph precisely when it maps to the vertex selected by $"true"$. Precomposing with $d_s$ and $d_t$ therefore reads the membership bits for the source and target.

#pagebreak(weak: true)

== Construct the five edges

Give $Ω$ the two vertices $0,1$. For each pair $i,j in {0,1}$ put in an edge #box[$N_(i j): i -> j$], meaning the edge is absent and its endpoint flags are $i,j$. Add a second loop $T$ at 1, meaning the edge is present. The graph map $"true": 1 -> Ω$ selects vertex 1 and loop $T$.

#plate[
  #image("../art/category-theory-omega.svg", width: 88%, alt: "Omega has vertices zero and one. One N edge exists for each ordered pair, including a loop at each vertex. A fifth edge T is a second loop at one.")
][The two loops at 1 distinguish a selected edge from an absent edge between two selected vertices.]

#worked[Prove the classifier property][
  For a subgraph $S$ let $χ_S$ send each vertex to its membership bit. For an edge with endpoint bits $i,j$, send it to $T$ if selected and $N_(i j)$ otherwise. A selected edge has both endpoints selected, so its bits are $1,1$. These assignments preserve both endpoints.

  The pullback of $"true"$ keeps vertices sent to 1 and edges sent to $T$. It recovers exactly $S$. For uniqueness, the pullback requirement forces all vertex bits and which edges go to $T$. For any remaining edge its endpoint bits force the unique remaining edge $N_(i j)$. Thus every component is determined.
]

A mono with an arbitrary domain factors as an isomorphism to its image followed by inclusion. Replacing the image by that isomorphic domain preserves the pullback property, since the unique lifts simply compose with the inverse isomorphism.

#pagebreak(weak: true)

== Can absence always mean complement?

Order the subgraphs of a fixed $G$ by inclusion. Intersections and unions work separately on their two sets, since each selected edge still has both endpoints. These operations are meet and join. What should represent the negation of a subgraph $S$?

A setwise complement could select an absent edge but omit a selected endpoint that the edge needs. Instead define $¬ S$ to be the *largest subgraph disjoint from* $S$. Its vertices are precisely the vertices outside $S$. Its edges are all edges of $G$ with both endpoints outside $S$.

#plate[
  #image("../art/category-theory-negation.svg", width: 96%, alt: "In a graph with two parallel arrows, S selects both vertices and one arrow. Its negation selects nothing. Its double negation selects both vertices and both arrows.")
][Solid teal entries are present. The dashed edge omitted by $S$ has no allowable endpoints in $¬ S$.]

#worked[Prove maximality and calculate twice][
  This prescription gives a subgraph disjoint from $S$, since no selected edge of $S$ has both endpoints outside $S$. Any subgraph disjoint from $S$ must use only outside vertices. All its edges must then be among the ones we kept.

  Repeating the prescription, $¬ ¬ S$ has exactly the original vertices of $S$ and every edge of $G$ between them. This is the *induced subgraph* on those vertices. The example shows that double negation can add an edge.
]

Thus the natural logic of subgraphs differs from the familiar logic of subsets even though both are described by characteristic maps.

#pagebreak(weak: true)

== Membership under a change of graph

Let $f: H -> G$ and take a subgraph $S$ of $G$. Its inverse image contains precisely the vertices and edges whose images lie in $S$. The endpoint equations for $f$ ensure that these form a subgraph. Pullback along $f$ gives this inverse image.

#worked[Check the characteristic map][
  The composite $χ_S f$ returns 1 on a vertex exactly when its image belongs to $S$. It returns $T$ on an edge exactly when its image belongs to $S$. All remaining edge labels are determined by their endpoint flags. Hence
  $ χ_(f^* (S)) = χ_S ∘ f . $
  This proves naturality of the correspondence between subgraphs of $G$ and graph maps $G -> Ω$. It extends the subset calculation in Lesson 13.
]

#practice[
+ Return to the graph of Lesson 19, with $u,v: a -> b$ and a loop $w$ at $b$. Count its subgraphs by first choosing the vertex subset. Deduce the number of maps to $Ω$.
+ Choose the subgraph with vertex $b$ alone and loop $w$. Find the images under its characteristic map of both vertices and all three edges.
+ In that same graph let $S$ contain both vertices and just $u$. Let $H=I$ and let $f: H -> G$ select the edge $v$. Compute $f^* (S)$ and the image of the single edge under $χ_S f$.
+ How many points $1 -> Ω$ are there? Match them with the subobjects of the terminal graph. Why does counting vertices give a different answer?
+ Find the implication $A ⇒ B$ of Lesson 17 for subgraphs of $G$, the largest $K$ with $K ∩ A ⊆ B$. Give rules for vertices and edges. Verify that $B=∅$ recovers $¬ A$.
][
+ Keeping no vertices or just $a$ gives one subgraph each. Keeping just $b$ leaves $w$ optional. With both vertices any subset of the three edges works. Thus #box[$1+1+2+8=12$] subgraphs give twelve maps to $Ω$.
+ The vertex images are $a ↦ 0$, $b ↦ 1$. Both $u$ and $v$ are absent with endpoints 0 and 1, so map to $N_(0 1)$. The selected loop maps to $T$.
+ Both vertices of $I$ belong to the inverse image since $a,b$ are selected. Its edge misses $S$ because $v$ is absent. The composite therefore sends the edge to $N_(1 1)$.
+ A point selects a loop, giving three choices. The loop $N_(0 0)$ corresponds to the empty graph, $N_(1 1)$ to the single vertex with no loop and $T$ to the whole terminal graph. Counting vertices counts maps from $D$, which has no edge to test.
+ Include every vertex outside $A$ or inside $B$. Include every edge whose endpoints both passed that test and which is either outside $A$ or inside $B$. These rules produce a subgraph, and its intersection with $A$ lies in $B$. Any competing subgraph must pass the same tests, proving maximality. For empty $B$, both endpoints must lie outside $A$. Such an edge automatically lies outside $A$, giving exactly $¬ A$.
]

= Build a graph of possible changes

A lamp setting was a single row of a table. A schedule has more structure. At each time it specifies a setting. At each step it also specifies how to get to the next one. What object could store *both* the possible settings and the allowed ways to move between them?

Suppose $G$ records dependencies between devices and $H$ records permissible signals between values. A timeline $X$ is another graph. We want to replace maps $X × G -> H$ by maps $X -> B$ into one graph $B$ that works for every timeline. By Lesson 17 this asks for an exponential $B=H^G$.

#plate[
  #image("../art/category-theory-layers.svg", width: 94%, alt: "G has loops at a and b and an arrow from a to b. The graph I times G has two copies of a,b. Each old loop connects the copies of one vertex, and the other arrow connects a in the first copy to b in the second.")
][Multiplying by $I$ turns each edge into a link from an earlier copy to a later copy. The same graph $G$ will be our example in the last lesson.]

#worked[Let the two probes tell us what to build][
  To find vertices of $B$, take $X=D$. By Lesson 19 a graph map $D -> B$ picks one vertex. A map $D × G -> H$ assigns a vertex of $H$ to each vertex of $G$. There are no edges in $D × G$, so *every* function $V_G -> V_H$ belongs in the vertex set of $B$.

  To find edges of $B$, take $X=I$. A map $I × G -> H$ labels the first copy of $V_G$ by a function $f$, the second by a function $g$, and every link by an edge of $H$ with the required ends.
]

#pagebreak(weak: true)

== Construct the graph and evaluate

Let $V_B$ be the set of all functions $V_G -> V_H$. An edge of $B$ from $f$ to $g$ is a triple $(f,g,u)$ with $u: E_G -> E_H$ such that, for every edge $e: a -> b$ of $G$,
$ s_H (u(e))=f(a), quad t_H (u(e))=g(b) . $
The source and target of the triple are $f,g$ respectively. The endpoints belong to the data. For isolated vertices of $G$ the edge assignment alone could never recover them.

#plate[
  #image("../art/category-theory-evaluate-graph.svg", width: 96%, alt: "An edge labeled u from f to g in B pairs with edge e from a to b in G. Their value is the edge u of e from f of a to g of b in H.")
][Abbreviate the triple by its label $u$ when $f$ and $g$ are shown. The two endpoint equations are exactly what evaluation needs.]

Define the evaluation map $"ev": B × G -> H$ by
$ (f,a) ↦ f(a), quad ((f,g,u),e) ↦ u(e) . $
The source of this output edge is $f(a)$ when $a$ is the source of $e$. This is the value of the source vertex $(f,a)$. The target calculation uses $g$ at the target of $e$. Thus evaluation is a graph map.

#idea[Which elements are graph maps?][
  A loop at $f$ is a triple $(f,f,u)$. Its equations are precisely those for $(f,u)$ to be a graph map $G -> H$. Hence maps $G -> H$ correspond to *loops* of $B$, agreeing with the description of points $1 -> B$. A vertex of $B$ can have several such loops, or none at all.
]

#pagebreak(weak: true)

== Prove the universal property

Take any graph map $p: X × G -> H$. We seek a unique $k: X -> B$ with #box[$"ev" ∘ (k × 1_G)=p$]. Each vertex $x$ of $X$ has to map to a function $f_x$ with
$ f_x (a) = p_V (x,a) $
for each vertex $a$ of $G$. This specifies the entire vertex function of $k$.

#worked[Read the edges one by one][
  For $r: x -> y$ in $X$ define $u_r (e)=p_E (r,e)$. If $e: a -> b$ in $G$, the product edge $(r,e)$ runs from $(x,a)$ to $(y,b)$. As $p$ is a graph map, its image edge runs from $p_V (x,a)=f_x (a)$ to $p_V (y,b)=f_y (b)$.

  Consequently $(f_x,f_y,u_r)$ is an edge of $B$. Set $k_E (r)$ equal to this triple. Its endpoints are the chosen values of $k_V$, so $k$ is a graph map.
]

Evaluating the constructed map recovers $p$ on every vertex and every edge by the two defining formulas. Conversely, any map giving $p$ after evaluation must have those same vertex functions. Its edge triples must have these endpoints and the values $u_r (e)=p_E (r,e)$ for every $e$. This forces all three components and proves uniqueness.

We have proved, for arbitrary graphs,
$ "Graph"(X × G,H) ≅ "Graph"(X,H^G) $
with the naturality established for exponentials in Lesson 17. The two small probes told us what to build. The two inverse constructions establish the correspondence for any graph $X$.

== Putting the constructions together

A category with finite limits, exponentials and a subobject classifier is called an *elementary topos*. Our directed graphs form one. Lessons 19 and 20 gave finite limits and the classifier, and the calculation above supplies every exponential.

#pagebreak(weak: true)

== A complete small exponential

Let both $G$ and $H$ equal $I$, the graph with just one edge $0 -> 1$. Write a vertex function as two digits $f(0)f(1)$. The four vertices of $I^I$ are $00,01,10,11$.

#plate[
  #image("../art/category-theory-self-power.svg", width: 90%, alt: "The graph I to the power I has edges 00 to 01, 00 to 11, 01 to 11 and a loop at 01. Vertex 10 is isolated.")
][Only $01$ comes from a graph endomorphism of $I$. The other three vertices also belong to the exponential.]

#worked[Verify every edge][
  A triple $(f,g,u)$ must carry the only edge of $I$ to itself. Thus $f(0)=0$ and $g(1)=1$. The source can be $00$ or $01$, and the target can be $01$ or $11$. All four combinations work, with one choice of $u$ each.

  A loop meets both restrictions, so it must be at $01$. It corresponds to the identity map of $I$. The vertex $10$ can be neither a source nor a target.
]

As a direct check take $X=I$. The graph $I × I$ has four vertices and a single edge $00 -> 11$. A graph map into $I$ must send those two endpoint vertices to 0 and 1, respectively. The isolated vertices have two choices each, giving four maps. This agrees with the four edges of $I^I$.

#pagebreak(weak: true)

== Number of edges between two settings

For finite $G,H$, let $M_(i j)$ be the number of edges of $H$ from $i$ to $j$. For fixed vertex functions $f,g$ each edge $e: a -> b$ of $G$ needs an image edge from $f(a)$ to $g(b)$. Different edges have independent choices, even if their endpoints coincide. Hence the count is
$ N(f,g) = product_(e: a -> b " in " G) M_(f(a),g(b)) . $

#worked[What if the exponent has no edges?][
  For $G=D$ the product is empty, hence one. Every ordered pair $f,g$ has a unique edge in $H^D$, because there is exactly one function from the empty edge set. Its vertex set is naturally $V_H$. Even when $H$ has no edges at all, $H^D$ has a loop at every vertex.
]

#practice[
+ Describe $H^1$ for the terminal graph $1$ with its single loop. Identify a natural isomorphism with $H$ on vertices and edges.
+ Describe $H^0$ for the empty graph $0$. Verify your answer independently using maps from $X × 0$.
+ Let $G$ have one vertex and two different loops. Let $H$ have one vertex and three loops. Find the number of vertices, edges and points of $H^G$. Explain the number of maps $G -> H$.
+ How many length-two directed paths, allowing repeated vertices and edges, are in $I^I$? Check by counting maps $X × I -> I$ for the corresponding timeline $X$.
+ Let $G$ have two vertices and just a loop at the first. For $H$ with two vertices and a unique edge between each ordered pair, how many edges does $H^G$ have? How many possible functions $u: E_G -> E_H$ are there? Explain the difference.
][
+ A vertex here amounts to choosing one member of $V_H$, the image of the sole vertex of $1$. An edge triple picks an edge of $H$ for the unique loop of $1$, and this choice determines the two endpoint functions. Evaluation at that vertex and loop gives a graph isomorphism. Postcomposition with any graph map respects these evaluations, proving naturality.
+ Both the vertex and edge functions out of empty sets are unique. We obtain one vertex with one loop, the terminal graph. Indeed $X × 0$ is empty, so admits a unique map to $H$ for every $X$.
+ There is one vertex function. Both loop images can be chosen independently from three loops, giving $3^2=9$ edges at that vertex. All are loops, so there are nine points. A map $G -> H$ is exactly a choice of these two edge images, also giving nine.
+ The middle vertex must have both incoming and outgoing edges. Only $01$ qualifies, with two of each, giving four paths. Write $X$ as $0 -> 1 -> 2$. The product has six vertices and edges $(0,0) -> (1,1)$ and $(1,0) -> (2,1)$. Their images in $I$ force four vertex values. The remaining two values are free, giving $2^2=4$ maps.

  #plate[
    #image("../art/category-theory-isolated.svg", width: 87%, alt: "Two edges go from 0,0 to 1,1 and from 1,0 to 2,1. The two vertices 0,1 and 2,0 are isolated. Their images are free.")
  ][A graph map to $I$ sends the start of each arrow to 0 and its end to 1. The two unconnected vertices explain the four choices.]
+ Each of the four vertex functions can be a source and any of the four can be a target. For every ordered pair the one loop has just one possible image with the required endpoints, giving sixteen edges. A function $u$ alone merely chooses one of four target edges. It leaves the two values of the endpoint functions on the isolated vertex undecided, giving four triples per $u$.

#pagebreak(weak: true)
]

= A rehearsal with a deadline

A stage crew has two channels, audio $a$ and lights $b$. Both must go from off to on during a run of cues. The crew wants a count of all valid schedules, including the possible ways of sending each required signal. We will use a small invented protocol whose rules fit on one page.

#plate[
  #image("../art/category-theory-signals.svg", width: 98%, alt: "Dependency graph G has one loop at audio a, one loop at lights b and an edge from a to b. Signal graph H has a loop at each of zero and one and two edges, desk and remote, from zero to one.")
][On the left each arrow requires a signal from the current cue to the next. On the right each arrow specifies one permitted realization of a signal.]

A channel in state 0 is off and one in state 1 is on. At each step send three signals. Each channel signals its own next state. The *cross signal* goes from the current audio state to the next state of the lights. For *each* signal, equal endpoint states have one realization. A signal $0 -> 1$ can use either the desk or the remote. There is no $1 -> 0$ signal. Choices are independent, even when two signals reach the same channel.

#idea[The investigation][
  Start at $00$ and finish at $11$. How many complete schedules use exactly two steps? How does the answer depend on the number $n$ of steps? Throughout, two schedules differ if a channel state or any choice of signal differs.
]

Let $X_n$ be the directed path on cues $0,1,…,n$ with one edge from each cue to the next and no loops. A schedule is a graph map $X_n × G -> H$ with the specified end values. Check the model by matching each product edge to one of the three required signals.

#pagebreak(weak: true)

== Build the transition table

Lesson 21 turns the problem into counting paths in $B=H^G$. A vertex is an arbitrary function from the two channels to the two states. Write $f=f(a)f(b)$, audio first. Use the order $00,01,10,11$.

The signal counts in $H$ form the matrix $M=mat(1,2;0,1)$ with rows giving current states and columns next states. Thus the number of edges of $B$ from $f$ to $g$ is
$ A_(f g)=M_(f(a),g(a)) M_(f(b),g(b)) M_(f(a),g(b)) . $

#plate[
  #image("../art/category-theory-changes.svg", width: 85%, alt: "The states 00,01,10,11 have loop counts 1,2,0,1 respectively. There are 4 edges from 00 to 01, 2 from 00 to 10, 8 from 00 to 11, 4 from 01 to 11 and 2 from 10 to 11.")
][Each arrow label gives a multiplicity. An absent arrow has multiplicity zero. In particular $10$ has no loop.]

#worked[Compute a row, then check the whole matrix][
  Starting at $00$, staying at $00$ gives one choice. Going to $01$ gives $1 ⋅ 2 ⋅ 2=4$ choices, going to $10$ gives $2 ⋅ 1 ⋅ 1=2$, and going to $11$ gives $2^3=8$. Repeating the test gives
  $ A = mat(1,4,2,8;0,2,0,4;0,0,0,2;0,0,0,1) . $
  For instance, from $10$ the audio must stay on and the cross signal forces the lights on too. There are two ways to switch on the lights.
]

#pagebreak(weak: true)

== Count by the middle cue

There are four possible middle states $h$. For each one, send a first step from $00$ to $h$, then a second from $h$ to $11$. With $h$ fixed the two steps can be chosen independently.

#plate[
  #table(columns: (1.4fr,1fr,1fr,1fr,1fr),
    [Middle $h$],[00],[01],[10],[11],
    [First step],[1],[4],[2],[8],
    [Second step],[8],[4],[2],[1],
    [Schedules],[8],[16],[4],[8],
  )
][Multiply within a column. Add across the bottom row to obtain $8+16+4+8=36$ complete schedules.]

#plate[
  #image("../art/category-theory-timetable.svg", width: 91%, alt: "Three cues have states 00, 10 and 11. The audio change at step one and lights change at step two each have two choices. The two diagonal signals and other horizontal signals each have one choice.")
][The four schedules passing through $10$ are legitimate. The two diagonal signals compare values at different cues.]

Why was $10$ allowed? A loop there would require the forbidden cross signal #box[$1 -> 0$] from audio to lights. The schedule never stays there. Entering from $00$ and leaving for $11$ uses no forbidden signal. Keeping only vertices that support graph maps $G -> H$ would lose all four schedules.

The sum above is matrix multiplication. In general the $(f,g)$ entry of $A^n$ counts paths of length $n$. For $n=0$ the identity matrix counts empty paths. Appending an edge to a path of length $n$ and summing over its last vertex gives precisely the recurrence for $A^(n+1)$.

#pagebreak(weak: true)

== Check every deadline a second way

With zero steps no schedule can start at $00$ and end at $11$, so $N_0=0$. Take #box[$n >= 1$]. Each channel changes from 0 to 1 exactly once. Write $i$ for the cue when audio first turns on and $j$ for the cue when the lights first turn on. Both belong to ${1,…,n}$.

A forbidden cross signal would have audio on at cue $t$ and lights off at cue $t+1$. This requires $i <= t$ and $t+1 < j$. Such a cue exists exactly when $j>i+1$, since we can then take $t=i$. Thus admissible pairs satisfy $j <= i+1$.

#worked[Count the signals with two choices][
  The two changes on the channels themselves contribute a factor of $2^2=4$. The cross signal has two choices for audio off at $t$ and lights on at #box[$t+1$]. These are the integer times
  $ j-1 <= t <= i-1 . $
  For an admissible pair the count is $i-j+1$, possibly zero. Thus the pair contributes $4 ⋅ 2^(i-j+1)$ schedules.
]

For fixed $i<n$, sum over $j=1,…,i+1$. The powers range from $2^i$ down to $2^0$, so the subtotal is $4(2^(i+1)-1)$. For $i=n$ the last choice $j=n+1$ is unavailable, so subtract 4 once. The total is
$ N_n = 4 sum_(i=1)^n (2^(i+1)-1) - 4
  = 16 ⋅ 2^n - 4 n - 20 . $
Here the geometric sum $2^2+⋯+2^(n+1)$ is $2^(n+2)-4$, seen by doubling the sum and subtracting it from the doubled sum.

For one step this gives 8 and for two steps 36. The exponential graph and the activation times count the same objects in quite different ways. The times give a short formula. The graph will keep working when the rules or the shape of time change.

#pagebreak(weak: true)

== Change the rules of the rehearsal

Before calculating, decide what has changed. Keeping the timeline and editing the permitted signals changes $H$. Changing which devices must communicate edits $G$. Adding a branch to the rehearsal edits $X$. Each gives a different way to test the model.

#worked[Consistency check with three steps][
  From the original transition table, the counts after two steps from $00$ are $(1,12,2,36)$. For instance, reaching $01$ uses $1 ⋅ 4+4 ⋅ 2=12$ paths. One more step gives
  $ 1 ⋅ 8+12 ⋅ 4+2 ⋅ 2+36 ⋅ 1 = 96 $
  schedules ending at $11$, agreeing with $16 ⋅ 8-12-20$.
]

#practice[
+ Drop both endpoint requirements. Count all one-step schedules and all two-step schedules. Check the second count by multiplying the incoming and outgoing counts at each possible middle vertex.
+ Restore the endpoints $00,11$. Add a loop to the middle cue of the two-step timeline, requiring one additional set of signals from that cue to itself. Which middle states survive? Count all schedules including the extra signals.
+ Keep the original two-step timeline. Give each signal $0 -> 1$ exactly $m$ possible realizations for a positive integer $m$. Prove that the answer is $m^2 (m+1)^2$. What does $m=1$ count?
+ In a three-step rehearsal remove the cross signal, keeping two realizations of each $0 -> 1$ signal on each channel. Count the new schedules. Explain how removing a constraint could lower the count even though more state histories are allowed.
+ The crew rehearses two labeled endings after one shared first step. Each ending takes one further step to $11$. The common start is $00$. Draw a timeline as a pushout of two paths along their common first edge. Choose a method and count the rehearsals, requiring the two endings to share the first step's actual signals as well as its channel states.
][
+ The row sums are $15,6,2,1$, giving $24$ edges in total. The column sums are $1,6,2,15$. For a length-two path, each incoming edge at its middle vertex can be followed by any outgoing edge there. The count is #box[$1 ⋅ 15+6 ⋅ 6+2 ⋅ 2+15 ⋅ 1=70$].
+ A loop of time must map to a loop of $B$, so $10$ is excluded. The loop multiplicities in order are $1,2,0,1$. Multiply the original four contributions by these counts, giving #box[$8 ⋅ 1 + 16 ⋅ 2 + 4 ⋅ 0 + 8 ⋅ 1=48$]. Two distinct loop choices at $01$ more than compensate for the missing schedules at $10$.
+ For middle $00$ all three changes occur in the second step, giving $m^3$. For $01$ each step has two signals that change, giving $m^4$. For $10$ each step has one, giving $m^2$. For $11$ all three changes occur in the first step, giving $m^3$. The sum factors as $m^2 (m+1)^2$. With one realization each, the four possible state histories are all that distinguish schedules.
+ Each channel has three activation cues and two ways to make the change. The choices are independent, giving $(3 ⋅ 2)^2=36$. There are now nine state histories. Previously the pair $(i,j)=(1,3)$ was forbidden, leaving eight. However, many of the original 96 schedules differed only in how cross signals were sent. Removing these signals erases those distinctions.
+ Use a common edge $x_0 -> x_1$ and two distinct edges $x_1 -> y$, $x_1 -> z$ to separately labeled endpoints. This is the pushout of the two paths identifying their first edges and corresponding endpoints. Maps to $B$ agree on the common edge, including its signal choices. For middle state $h$, the count is $A_(00,h) (A_(h,11))^2$. Summing gives $1 ⋅ 8^2+4 ⋅ 4^2+2 ⋅ 2^2+8 ⋅ 1^2=144$. The first factor occurs just once because the first step itself is shared.

  #plate[
    #image("../art/category-theory-branch.svg", width: 91%, alt: "A timeline starts at x subscript zero, proceeds to x subscript one, then branches to two different cues y and z. The states are 00, h, then 11 on both branches.")
  ][A single edge takes the crew to $h$. Each of two distinct outgoing edges can then carry its own choices of signals.]
]
