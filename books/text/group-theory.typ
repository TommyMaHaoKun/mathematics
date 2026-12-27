#import "../press.typ": *
#show: course.with("group-theory", 17, 22, [How can the ways a square moves help us count patterns, recognize hidden structure, and classify symmetries?])
#start[You can compose functions, use sets and integer remainders, and follow a proof by contradiction or induction.][You will work with concrete symmetries and abstract groups, prove structure and counting theorems, and classify designs on a cube.]
#let ord = math.op("ord")
#let sgn = math.op("sgn")
#let Aut = math.op("Aut")
#let Stab = math.op("Stab")
#let Fix = math.op("Fix")
#let Sym = math.op("Sym")

= Two moves on a square

Cut a square from stiff paper. Place it with a corner at the top and number the corners clockwise from one to four. Copy each number onto the back of its corner. Trace the outline. You may turn the square clockwise through a right angle or flip it over the vertical diagonal of the outline. How many arrangements can you make?

#plate[
  #image("../art/group-theory-square.svg", alt: "Clockwise from the top, the corner labels are 1, 2, 3, 4 initially, then 4, 1, 2, 3 after a turn or 1, 4, 3, 2 after a flip.", width: 80%)
][Each move starts from the left arrangement. The positions in the outline stay fixed. The labels travel with the paper.]

Call the quarter turn $r$ and the flip $s$. First check where label one goes if you turn and then flip. Now try the reverse order. Make a prediction before reading the diagram.

#plate[
  #image("../art/group-theory-orders.svg", alt: "Turning then flipping moves label 1 to the left corner. Flipping then turning moves it to the right corner.", width: 85%)
][The top route applies $r$ then $s$. The bottom route applies $s$ then $r$. The final arrangements differ even though each route used each move once.]

== Record a move as a function

Number the fixed positions in the same order as the original labels. The turn sends position one to two, two to three, three to four, and four to one. The flip fixes one and three and interchanges two with four. Each move is a *bijection*, a function hitting each position exactly once. Its inverse takes every label back to its earlier position.

We use function order for products. The expression $s r$ means $s compose r$, so $(s r)(1)=s(r(1))=s(2)=4$. In contrast $(r s)(1)=r(s(1))=r(1)=2$. Read the operation on the right first. A product $g h$ tells us where labels go from arbitrary starting positions. The pictures show where the labels actually land from the initial arrangement.

#plate[
  #table(columns: 5,
    [Move], [From 1], [From 2], [From 3], [From 4],
    [$r$], [2], [3], [4], [1],
    [$s$], [1], [4], [3], [2],
    [$s r$], [4], [3], [2], [1],
    [$r s$], [2], [1], [4], [3],
  )
][To compute a product, read a destination from the first move and use it as the starting position for the next.]

The move doing nothing is the *identity*, denoted $e$. Four quarter turns restore every position, so $r^4=e$. Two flips give $s^2=e$. In particular the inverse turn $r^(-1)$ equals $r^3$, and the flip is its own inverse.

== Eight moves, even after a thousand steps

Any move preserving the square and all distances must take neighboring corners to neighboring corners. The image of position one has four choices. The image of its neighbor two has just two choices. Once these are known, the opposite corners are determined. There can be at most eight such symmetries.

All eight occur. The four powers $e,r,r^2,r^3$ send position one to four different places. For each of these choices $r^k s$ sends one to the same place as $r^k$ does, since $s$ fixes one. But it sends two to the other neighboring place. Thus our two simple moves generate all eight symmetries. We call their set with composition the *dihedral group* $D_4$. Our subscript counts the sides, so $D_4$ has eight elements.

#block(breakable: false)[
#worked[Simplify a long instruction][
  Turning and then reflecting has the same effect as reflecting and then turning backward. In symbols,
  $ s r=r^(-1)s. $
  Check both functions on all four positions. Repeated use gives $s r^k=r^(-k)s$ for positive integers $k$. We can therefore move every $s$ to the right, cancel pairs of flips and reduce turn counts modulo four. For example,
  $ r^3 s r^2 s r=r^3 r^(-2) s^2 r=r^2. $
  The final motion is a half turn. The expressions $r^k s^j$, $0<=k<4$, $0<=j<2$, are unique because they already represent eight distinct moves.
]
]

== What makes this a group?

The product of two square symmetries is another square symmetry. Parentheses in a product of three do not affect the result, because either grouping sends each position $x$ to $f(g(h(x)))$. There is a move doing nothing, and each move has an undoing move. These observations will become axioms. The example already shows why requiring the order of factors to be irrelevant would discard genuine symmetries.

#practice[
+ Write the destinations of positions one through four under $r^2$ and under $r^3 s$.
+ Explain why the arrangement with labels $1,2,4,3$ in clockwise order from the top is impossible.
+ Simplify $s r^3 s r^2$ and $r s r s$ using the relations.
+ Find the inverse of each of $r^3$, $r s$ and $r^2 s$. Prove a rule for the square of every $r^k s$.
+ Among the eight symmetries, list those fixing the top position and those preserving the unordered pair of opposite positions $lr({1,3})$.
+ Generalize the neighboring-corner argument to a regular $n$-gon with $n>=3$. Count all its symmetries, allowing reflections as well as rotations.
][
+ The half turn sends $1,2,3,4$ to $3,4,1,2$. For $r^3 s$, first send them to $1,4,3,2$ by the flip and then move each back one position. The list is $4,3,2,1$.
+ Positions one and three were opposite. Their labels would become neighbors in the requested arrangement. A distance-preserving move keeps opposite corners opposite.
+ Since $s r^3=r^(-3)s$, the first product is $r^(-3)r^2=r^(-1)=r^3$. The second is $r r^(-1) s^2=e$.
+ The inverse of $r^3$ is $r$. In general $(r^k s)^2=r^k r^(-k)s^2=e$. Thus both $r s$ and $r^2 s$ are their own inverses, as is every reflected motion.
+ In either $r^k$ or $r^k s$ the image of one depends only on $k$. It is one exactly for $k=0$ among our four choices, giving $e,s$. Preserving the opposite pair allows $k=0,2$, giving $e,r^2,s,r^2 s$.
+ A first vertex has $n$ possible destinations and its clockwise neighbor has two. Following the boundary determines the rest. Rotations realize every first destination with one orientation, and a reflection through the initial vertex and center followed by a rotation realizes each with the opposite orientation. Thus there are $2n$ symmetries.
]

= The rules of a group

Solving $a x=b$ over nonzero real numbers feels automatic. We multiply by $a^(-1)$. What if $a$ and $b$ represent movements, and the order of the factors matters? A short list of rules makes solving possible even when factors cannot be exchanged.

== Specify the operation

A *binary operation* on a set $G$ is a function $G times G -> G$. It assigns to each ordered pair a unique output in the same set. This last requirement is *closure*. We usually write $a b$ for the result even when the operation is composition. When addition is the natural operation we write $a+b$.

#idea[Group axioms][
  A group consists of a set $G$ with a binary operation satisfying the following conditions.

  + *Associativity* means $(a b)c=a(b c)$ for every $a,b,c in G$.
  + An *identity* $e in G$ satisfies $e a=a e=a$ for every $a in G$.
  + For each $a in G$ an *inverse* $b in G$ satisfies $a b=b a=e$.

  A group is *abelian* if $a b=b a$ for all pairs. The *order* $abs(G)$ of a finite group is its number of elements.
]

A group is always nonempty since it contains an identity. The singleton $lr({e})$ with $e e=e$ is the trivial group. The integers $ZZ$ under addition form an abelian group with identity zero and inverse $-a$. In additive notation we write $a-b$ for $a+(-b)$.

Under multiplication the integers fail. An inverse of two would have to be $1/2$, which is outside the set. Even among real numbers, including zero in a multiplicative group with identity one would cause trouble since $0b=0$ for every $b$. The nonzero reals do form an abelian group under multiplication. The symmetries $D_4$ form a nonabelian group under composition.

== A finite group of remainders

Fix a positive integer $n$. We say $a equiv b$ modulo $n$ if $a-b$ is divisible by $n$. Write $[a]$ for the entire class of integers congruent to $a$. The classes $[0],dots,[n-1]$ are distinct and exhaust the possibilities by integer division. Define
$ [a]+[b]=[a+b]. $
This is *well defined*. If $a'=a+k n$ and $b'=b+l n$, the new sum differs from the old one by $(k+l)n$. The answer is independent of the integer representatives used.

Associativity and commutativity follow from ordinary integer addition. The identity is $[0]$ and the inverse of $[a]$ is $[-a]$. We denote the group by $ZZ\/n ZZ$ and often suppress brackets when the modulus is fixed.

#plate[
  #image("../art/group-theory-clock.svg", alt: "Adding one traces a six-step cycle. Adding two traces the separate cycles 0, 2, 4 and 1, 3, 5 modulo six.", width: 86%)
][Addition modulo six. Repeatedly adding one visits all six classes. Adding two preserves parity, giving two separate circuits.]

== Derive uniqueness and cancellation

If $e$ and $f$ both act as identities, then $e=e f=f$. If $b$ and $c$ both invert $a$, then
$ b=b e=b(a c)=(b a)c=e c=c. $
We can therefore write $a^(-1)$ unambiguously. Since $a$ inverts $a^(-1)$, taking the inverse twice gives back $a$.

#worked[Undo a product in reverse order][
  Associativity gives
  $ (a b)(b^(-1)a^(-1))=a(b b^(-1))a^(-1)=e. $
  The reverse product is $b^(-1)(a^(-1)a)b=e$ as well. Uniqueness now yields $(a b)^(-1)=b^(-1)a^(-1)$. This matches the instruction to undo the last move first.
]

Left cancellation follows because $a b=a c$ implies $a^(-1)(a b)=a^(-1)(a c)$ and hence $b=c$. Right cancellation works by multiplying on the right. Thus the equation $a x=b$ has the unique solution $x=a^(-1)b$, while $x a=b$ has the unique solution $x=b a^(-1)$.

#block(breakable: false)[
For an integer $m>0$, write $a^m$ for $m$ copies of $a$ multiplied together. Set $a^0=e$ and $a^(-m)=(a^(-1))^m$. Associativity and cancellation of adjacent inverse pairs give $a^m a^k=a^(m+k)$ for all integers. These laws for a single base hold even inside a nonabelian group. The formula $(a b)^2=a^2 b^2$ would additionally require $b a=a b$, as cancellation shows.
]

#practice[
+ Which of the following form groups under addition? Test the positive integers, the even integers, and the set $lr({-1,0,1})$. Justify each decision.
+ In $ZZ\/12 ZZ$ solve $[7]+x=[3]$ and find the inverse of $[8]$.
+ Solve $a x b=c$ and $a x^(-1)b=c$ in an arbitrary group. Check the order of the factors.
+ Give an explicit example in $D_4$ where $r x=s$ and $x r=s$ have different solutions.
+ Prove that if $g^2=e$ for every group element $g$, then the group is abelian.
+ A finite nonempty set has an associative binary operation and both cancellation laws. Prove it is a group. Find why the argument fails for the positive integers under addition.
][
+ The positive integers omit the only possible additive identity zero. The even integers are closed under addition and negation, include zero, and inherit associativity. They form a group. The last set fails closure since $1+1=2$ lies outside it.
+ Add $[-7]$ on both sides. The result is $[-4]=[8]$. The inverse of $[8]$ is $[-8]=[4]$ since $8+4=12$.
+ Multiply by $a^(-1)$ on the left and $b^(-1)$ on the right. The first solution is $a^(-1)c b^(-1)$. For the second this expression equals $x^(-1)$, so $x=b c^(-1)a$. Substitution cancels adjacent inverse pairs in both cases.
+ The first solution is $r^(-1)s=r^3 s$. The second is $s r^(-1)=r s$. The first sends position one to four while the second sends it to two.
+ Every element equals its own inverse, including $a b$. Consequently $a b=(a b)^(-1)=b^(-1)a^(-1)=b a$ for arbitrary $a,b$.
+ For fixed $a$, the maps $x mapsto a x$ and $x mapsto x a$ are injective by cancellation and hence surjective by finiteness. Choose $e,f$ with $a e=a$ and $f a=a$. Then $a(e x)=a x$ and $(x f)a=x a$ give $e x=x$ and $x f=x$ for all $x$. #box[Thus $e=e f=f$.] For each $x$ surjectivity supplies $u,v$ with $x u=e$ and $v x=e$. Associativity gives $v=v(x u)=(v x)u=u$. For positive integers, translation by a positive number is injective but misses the smallest integer, so the surjectivity step fails.
]

= Cycles, swaps, and parity

Six numbered places are rearranged by the following rule. Under each starting place read its destination.
$ pi=mat(1,2,3,4,5,6;4,1,5,2,3,6). $
How many repetitions restore everything? The answer becomes visible once we follow one place at a time.

A *permutation* of a set is a bijection from the set to itself. Under composition all permutations of $lr({1,dots,n})$ form the *symmetric group* $S_n$. There are $n$ choices for the first destination, then $n-1$ for the second, down to one for the last. Hence $abs(S_n)=n!$. The identity fixes all places and the inverse reverses every arrow.

== Follow a single starting point

Starting from one, the rule gives $1 mapsto 4 mapsto 2 mapsto 1$. The remaining moving points are exchanged. Six stays fixed.

#plate[
  #image("../art/group-theory-cycles.svg", alt: "One circuit runs from 1 to 4 to 2 and back to 1. Another interchanges 3 and 5. The last fixes 6.", width: 88%)
][The arrows split into separate circuits. A fixed point is a circuit of length one.]

We write $pi=(1,4,2)(3,5)$. A *cycle* $(a_1,dots,a_k)$ sends each entry to the next, the last back to the first, and fixes all omitted points. A different starting place on the same circuit gives the same cycle. Reversing the circuit gives its inverse. Fixed points are usually omitted.

Every permutation of a finite set splits into disjoint cycles. Starting anywhere and following the permutation must eventually repeat a point. The first repeated point must be the starting point. Otherwise it would have two different immediate predecessors, violating injectivity. Remove that circuit and repeat. The circuit containing any point is forced by its destinations, so the decomposition is unique up to the order of its cycles and the choice of starting point within each.

Disjoint cycles commute. Any point moved by one stays inside its circuit and is fixed by the other. To compose cycles that overlap, trace each point through the rightmost factor first.

#worked[An overlapping product][
  For $alpha=(1,2,3)$ and $beta=(2,4)$ the product $alpha beta$ sends one to two, two to four, four to three, and three to one. Thus $alpha beta=(1,2,4,3)$. Starting with $alpha$ instead yields $beta alpha=(1,4,2,3)$.
]

The *order* of a group element $g$ is the least positive integer $m$ with $g^m=e$, or infinity if none exists. A cycle of length $k$ returns all of its points exactly after multiples of $k$ steps. The order of a permutation is therefore the least common multiple of its disjoint cycle lengths. Our opening permutation has order six.

== Count swaps without choosing a swap sequence

A *transposition* exchanges two points. Every cycle is a product of transpositions. For example
$ (1,4,2)=(1,2)(1,4). $
In general $(a_1,dots,a_k)$ equals $(a_1,a_k) dots (a_1,a_3)(a_1,a_2)$ for $k>=3$. Trace $a_1$ and then any $a_i$ to check. So every permutation can be carried out by swaps. Inserting two copies of the same swap changes the count by two. Can two instructions for the same permutation have counts of opposite parity?

#plate[
  #image("../art/group-theory-inversions.svg", alt: "The six arrows end at 4, 1, 5, 2, 3, 6. Arrow 1 crosses three others and arrow 3 crosses two more.", width: 92%)
][Join each starting position to its destination. Every reversed pair contributes a crossing. Count five crossings for the opening permutation.]

An *inversion* of $pi$ is a pair $i<j$ with $pi(i)>pi(j)$. Let $N(pi)$ count the inversions. Right multiplication by the swap $(i,i+1)$ exchanges neighboring entries in the destination list. This changes only their mutual order. All other entries keep the same total number of inversions with the pair. Hence $N$ changes by one in either direction.

Exchanging entries $i<j$ takes $j-i$ neighboring swaps to move the first across and $j-i-1$ to return the second to the original first place. The total is odd. Thus every transposition reverses the parity of the inversion count. Starting from the identity with no inversions proves that *any* expression for $pi$ as a product of swaps has parity $N(pi)$ modulo two.

#idea[Sign and the alternating group][
  Define $sgn(pi)=(-1)^(N(pi))$. Concatenating swap expressions shows $sgn(alpha beta)=sgn(alpha)sgn(beta)$. The permutations of sign $+1$ are *even* and form the alternating group $A_n$. Products and inverses stay even. For $n>=2$, multiplying by a fixed transposition pairs each even permutation with an odd one, so $abs(A_n)=n! / 2$.
]

#practice[
+ Write $mat(1,2,3,4,5,6,7;2,5,4,3,1,7,6)$ in disjoint cycles. Find its order, inverse and sign.
+ Compute both products of $(1,3,5)$ and $(2,3,4)$ in opposite orders.
+ Prove a $k$-cycle has sign $(-1)^(k-1)$. Determine the sign of $pi^17$ for the opening permutation.
+ Which orders of elements occur in $S_4$? Explain why six is absent.
+ Show that the adjacent transpositions $(1,2),(2,3),dots,(n-1,n)$ generate $S_n$. Find the fewest adjacent swaps needed for the opening permutation.
+ Establish that every even permutation is a product of three-cycles. Treat two transpositions at a time, including the case of disjoint swaps.
][
+ Following each orbit gives $(1,2,5)(3,4)(6,7)$. The least common multiple of three and two is six. The inverse reverses the first cycle, yielding $(1,5,2)(3,4)(6,7)$. The three-cycle uses two swaps and the other cycles one each, so the sign is positive.
+ With $(2,3,4)$ acting first, trace $1 mapsto 3 mapsto 4 mapsto 2 mapsto 5 mapsto 1$, giving $(1,3,4,2,5)$. In the reverse order the path is $1 mapsto 4 mapsto 2 mapsto 3 mapsto 5 mapsto 1$, giving $(1,4,2,3,5)$.
+ The swap expression for a $k$-cycle uses $k-1$ transpositions, including zero when $k=1$. The opening permutation has five inversions so its sign is negative. The seventeenth power has sign $(-1)^17=-1$ by multiplicativity.
+ The possible partitions of four into cycle lengths are $1+1+1+1$, $2+1+1$, $2+2$, $3+1$ and $4$. The least common multiples are one, two, two, three and four. A three-cycle and a disjoint transposition would need five places.
+ Every transposition is an odd sequence of adjacent swaps by the move-across-and-back construction, and cycles give all permutations. At least five adjacent exchanges are needed to remove five inversions. Whenever the list is unsorted some neighboring pair is inverted. Swapping that pair removes exactly one inversion, achieving the bound in five steps. Reverse the steps to create the permutation.
+ Pair the swaps in an even-length expression. Identical swaps cancel, while two sharing exactly one letter give a three-cycle, for example $(a,b)(b,c)=(a,b,c)$. For four distinct letters check $(a,b)(c,d)=(a,c,b)(a,c,d)$ on each letter. Thus every pair can be replaced by zero, one or two three-cycles.
]

= Smaller groups inside a group

Suppose a mechanism permits a quarter turn and its inverse but cannot flip a square. Every reachable motion is a rotation. Adding one permitted motion, the flip $s$, changes the reachable set from four elements to eight. How can we decide which moves a set of controls makes available?

== A test using one expression

A subset $H$ of $G$ is a *subgroup*, written $H<=G$, if the operation of $G$ makes $H$ a group. Its identity must be that of $G$, since any candidate $f$ satisfies $f f=f=f e$ and cancellation gives $f=e$. Inverses likewise agree by uniqueness.

#idea[Subgroup test][
  A nonempty subset $H$ of $G$ is a subgroup exactly when
  $ a,b in H quad => quad a b^(-1) in H. $
  For necessity use closure under inversion and products. Conversely, choose $a in H$ and take $b=a$ to get $e in H$. Taking the first entry to be $e$ now gives $b^(-1) in H$ for all $b in H$. Apply the test to $a,b^(-1)$ to obtain $a b in H$. Associativity is inherited.
]

In an additive group use $a-b$ instead. For example the integer multiples of five form a subgroup $5 ZZ<=ZZ$ since $5m-5n=5(m-n)$. The positive multiples alone fail the test when both inputs coincide.

#worked[Find all motions fixing a marked position][
  Fix a point $x$ and let $H$ consist of all permutations in $S_n$ fixing $x$. It contains the identity. If $a,b$ fix $x$, then $b^(-1)$ also fixes it, so $a b^(-1)$ does. This gives a subgroup. For $x=1$ the remaining $n-1$ positions can be permuted freely, giving $(n-1)!$ elements.
]

== Close a list of controls

For any subset $T$ of $G$, write $⟨T⟩$ for the set of finite products of elements of $T$ and their inverses, including the empty product $e$. This is a subgroup because products concatenate instructions and inverses reverse them while inverting each letter. It is the *subgroup generated by* $T$.

Any subgroup containing $T$ must contain all such products. Thus $⟨T⟩$ is the smallest subgroup containing $T$. Equivalently it is the intersection of all subgroups containing $T$, since an intersection of subgroups contains the identity and passes the subgroup test. For short lists we write $⟨a,b⟩$ in place of $⟨lr({a,b})⟩$.

#plate[
  #image("../art/group-theory-steps.svg", alt: "Right multiplication by r cycles the top row e, r, r², r³ forward and the bottom row s, rs, r²s, r³s backward. Vertical steps by s connect the two rows.", width: 94%)
][Start at $e$. A horizontal arrow multiplies the current element on the right by $r$. Vertical edges multiply on the right by $s$ in either direction. The lower row runs backward because $s r=r^(-1)s$.]

This is a *Cayley graph*. It records the result of multiplying by chosen generators. Reversing a directed step means multiplying by the corresponding inverse. A path starting at $e$ and labeled $r,r,s,r$ ends at $r^2 s r=r s$. The path spells the product from left to right. When that finished product acts on a corner, its rightmost function acts first.

== One generator and the first return

The subgroup $⟨g⟩$ consists of all powers $g^k$ for integers $k$. A group with a single generator is called *cyclic*. If $g$ has finite order $m$, we have
$ g^k=e quad "if and only if" quad m ∣ k. $
To see necessity divide $k=q m+r$ with $0<=r<m$. Then $g^k=g^r$, so a return at $k$ gives a return at $r$. Minimality of $m$ forces $r=0$. Sufficiency follows from $g^m=e$.

Thus $g^i=g^j$ exactly when $m$ divides $i-j$. There are $m$ different powers, represented by $e,g,dots,g^(m-1)$. If there is no positive return, every power has a different value, since any repetition would yield a positive return by cancellation. This proves that the order of $g$ is the size of $⟨g⟩$. In particular every element of a finite group has finite order.

#block(breakable: false)[
A finite nonempty subset of a group that is closed under products automatically contains inverses. For any member $g$, repeated positive powers stay in the set, eventually reaching $e$ and then producing $g^(-1)$ as a power as well. This useful shortcut depends on finiteness.
]

An element of order two is called an *involution*. Every reflection of a square is an involution. A half turn is also an involution, even though it has a different geometric description. The identity has order one, so it is excluded.

#practice[
+ Apply the subgroup test to the multiples of seven in $ZZ$ and to the odd integers under addition.
+ In $D_4$ list $⟨r^2,s⟩$. Use the Cayley graph or relations to prove that your list is complete.
+ Prove $⟨(1,2),(2,3)⟩=S_3$ by exhibiting six distinct products. Which products are even?
+ Prove that the union of two subgroups $H,K$ is a subgroup if and only if one contains the other.
+ An element $g$ has order 15. Decide whether $g^37=g^(-8)$ and whether $g^21=e$. Find the order of $g^6$ by checking its returns.
+ The *center* of $G$ is $Z(G)=lr({z in G ∣ z g=g z " for all " g in G})$. Prove it is a subgroup. Find $Z(D_4)$.
][
+ The multiples contain zero and $7u-7v=7(u-v)$, giving a subgroup. An odd integer minus itself gives zero, outside the odd integers.
+ Since $s r^2=r^(-2)s=r^2 s$, the two generating involutions commute. Every product reduces to one of $e,r^2,s,r^2 s$. All four belong to the subgroup and are distinct.
+ Put $a=(1,2),b=(2,3)$. We have $e,a,b,a b=(1,2,3),b a=(1,3,2),a b a=(1,3)$. These exhaust the six permutations. The even ones are $e,a b,b a$ by their swap counts.
+ If one contains the other, the union is the larger subgroup. Otherwise take $h in H$ outside $K$ and $k in K$ outside $H$. If $h k$ lies in $H$, multiplying on the left by $h^(-1)$ puts $k$ there. If it lies in $K$, multiplying on the right by $k^(-1)$ puts $h$ there. Both contradict the choices, so the union fails closure.
+ The exponent difference $37-(-8)=45$ is divisible by 15, so the powers agree. Since 15 does not divide 21, $g^21!=e$. Among $6,12,18,24,30$ the first multiple of 15 is 30. The order of $g^6$ is five.
+ The identity commutes with all elements. If $a,b$ do too, then $b^(-1)$ commutes with every $g$ by multiplying $b g=g b$ on both sides by $b^(-1)$. Thus $a b^(-1)$ commutes with every $g$. In $D_4$ a rotation $r^k$ commutes with $s$ exactly when $r^k=r^(-k)$, giving $k=0,2$ modulo four. A reflection $r^k s$ fails to commute with $r$ because $r^(k-1)s!=r^(k+1)s$. Therefore $Z(D_4)=lr({e,r^2})$.
]

= The anatomy of a cyclic group

A dial has twelve equally spaced marks. A click moves the pointer forward by eight marks. Starting from zero, the pointer visits eight, four, then zero again. A second kind of click moves six marks. Which positions can now be reached?

Each reachable displacement is a combination $8a+6b$ modulo twelve, where negative integers allow backward clicks. All combinations are even, and two is reachable since $8-6=2$. Thus every even position can be reached and no odd position can. We will turn this observation into a classification of the subgroups of any cyclic group.

== First classify the subgroups of the integers

Let $H<=ZZ$ under addition. If $H$ contains only zero it is $0 ZZ$. Otherwise it contains a positive integer since it contains the negative of each of its elements. Let $d$ be its least positive integer. Then $d ZZ$ is contained in $H$. Conversely, given $a in H$, divide to write $a=q d+r$ with $0<=r<d$. The remainder $r=a-q d$ lies in $H$. Minimality forces $r=0$. Thus $H=d ZZ$ and $d$ is unique among nonnegative generators.

#worked[Why a greatest common divisor is a combination][
  For integers $a,b$ not both zero the set of all $u a+v b$ is a nonzero subgroup of $ZZ$. Write it as $d ZZ$ with $d>0$. Then $d$ divides both $a$ and $b$. Every common divisor divides every combination and therefore divides $d$. Hence $d=gcd(a,b)$ and there are integers $u,v$ with $u a+v b=d$. This is Bézout's identity. The same argument works for any finite list containing a nonzero entry.
]

For explicit coefficients use division repeatedly. For example $42=3 dot 12+6$ and $12=2 dot 6$, so $gcd(42,12)=6=42-3 dot 12$. Common divisors are unchanged when one entry is replaced by a remainder. This also proves the cancellation rule that if $a,b$ are coprime and $a ∣ b c$, then $a ∣ c$. Multiply a relation $u a+v b=1$ by $c$ and inspect both terms.

#block(breakable: false)[
== A walk with a fixed step

Let $G=⟨g⟩$ have order $n$. The order of $g^k$ is the smallest positive $m$ for which $n ∣ k m$. Take $d=gcd(n,k)$ and write $n=d n'$, $k=d k'$. Then $n'$ and $k'$ are coprime. The condition becomes $n' ∣ k' m$, equivalent by the cancellation rule to $n' ∣ m$. Thus
$ ord(g^k)=n/gcd(n,k). $
In particular $g^k$ generates $G$ exactly when $k$ and $n$ are coprime. The generators of $ZZ\/12 ZZ$ are the classes of $1,5,7,11$. A cyclic group is always abelian since powers of the same element commute.
]

== Every divisor appears once

Take a subgroup $K<=⟨g⟩$ and collect its exponents
$ E=lr({a in ZZ ∣ g^a in K}). $
It contains zero and is closed under differences, so $E=d ZZ$ for some $d>=0$. Consequently $K=⟨g^d⟩$. This also covers infinite cyclic groups. In the finite case $n in E$, so $d>0$ and $d ∣ n$. Its subgroup has order $n/d$. Different divisors give different orders.

#plate[
  #image("../art/group-theory-divisors.svg", alt: "In the subgroup diagram for the cyclic group of order 12, the size 12 group contains subgroups of sizes 6 and 4. Both contain the size 2 subgroup, and only the size 6 subgroup contains the size 3 subgroup.", width: 82%)
][All subgroups of $ZZ\/12 ZZ$. A rising path means containment in the subgroup above. The labels inside boxes name a generator, while the numbers alongside give subgroup sizes.]

#idea[Classification in the finite cyclic case][
  For each positive divisor $h$ of $n$, the unique subgroup of order $h$ is $⟨g^(n/h)⟩$. Every subgroup arises this way. A subgroup of order $a$ lies in one of order $b$ exactly when $a ∣ b$, since $n/a$ must be a multiple of $n/b$.
]

For several steps $k_1,dots,k_s$ on an $n$-mark dial, attainable integer representatives are the combinations of the step sizes together with $n$. Adding $n$ changes no mark. Thus the subgroup consists of the multiples of $gcd(n,k_1,dots,k_s)$ modulo $n$, explaining the two-click example.

#practice[
+ Find the order of $[18]$ in $ZZ\/42 ZZ$ and list its subgroup in increasing order of representatives.
+ Determine all generators of $ZZ\/18 ZZ$ and all its subgroups of size three, six and nine.
+ On a dial of 35 marks with steps ten and fourteen, can you reach one? Give a sequence allowing backward steps.
+ In the subgroup diagram for twelve, find $⟨[2]⟩ inter ⟨[3]⟩$ and the subgroup generated by $[2],[3]$. Justify each in terms of integers.
+ Prove that an infinite cyclic group has exactly two generators. Classify the subgroups of an infinite cyclic group that are finite.
+ Write $phi(d)$ for the number of integers from one to $d$ coprime to $d$. Prove $sum_(d ∣ n) phi(d)=n$ by sorting the elements of a cyclic group of order $n$ according to their orders.
][
+ The greatest common divisor is six, so the order is $42/6=7$. Its subgroup consists of the seven multiples of six represented by $0,6,12,18,24,30,36$.
+ The step sizes coprime to 18 are $1,5,7,11,13,17$. The unique subgroups of the requested sizes are generated respectively by $[6]$, $[3]$ and $[2]$, using the quotients $18/3,18/6,18/9$.
+ The gcd of $35,10,14$ is one. For an explicit path note $35-2 dot 14=7$, $10-7=3$ and $7-2 dot 3=1$. Substituting gives $1=3 dot 35-2 dot 10-6 dot 14$. Thus two backward tens and six backward fourteens land at one modulo 35.
+ The intersection consists of multiples of both two and three, hence $[0],[6]$. The generated subgroup contains $[3]-[2]=[1]$, so it contains every class.
+ If $g$ generates and $g^k$ also generates, some integer $m$ gives $g^(k m)=g$. Infinite order forces $k m=1$, so $k=1$ or $-1$. Both work. Every nonidentity element $g^k$ has infinitely many distinct powers, so the trivial subgroup is the only finite subgroup.
+ Every element generates a subgroup whose order is its own order, a divisor of $n$. Elements of order $d$ are precisely the generators of the unique subgroup of size $d$, and the step-size test counts $phi(d)$ such generators. This includes the identity at $d=1$. The disjoint classes exhaust $n$ elements.
]

= Cosets and the size of a subgroup

Group the eight symmetries of a square by the destination of the top corner. Each of four destinations is reached by two moves. This equal sharing is an instance of a general divisibility theorem.

== Translate a subgroup

For $H<=G$ the *left coset* represented by $g$ is the set
$ g H=lr({g h ∣ h in H}). $
The *right coset* $H g$ consists of the products $h g$. Each contains $g$ because $e in H$. Taking $H=lr({e,s})$ in $D_4$, the two elements $g,g s$ agree on the top corner because $s$ fixes it. Every move taking the top corner to $g(1)$ has this form, since following such a move by $g^(-1)$ gives a symmetry fixing one.

#plate[
  #image("../art/group-theory-cosets.svg", alt: "For left cosets each rotation pairs with itself followed on the right by s. For right cosets the partners of r and r³ switch places.", width: 96%)
][Join two elements when they belong to the same coset of $lr({e,s})$. For instance $r H=lr({r,r s})$ while $H r=lr({r,r^3 s})$.]

A coset is a set of elements of $G$. It need not be a subgroup. In fact if $e in g H$ then $g h=e$ for some $h in H$, so $g=h^(-1) in H$ and $g H=H$. All other left cosets exclude the identity.

== A partition into equal pieces

For any $a,b in G$ these three conditions are equivalent.
$ a H=b H, quad b in a H, quad a^(-1)b in H. $
Equality implies membership since $b in b H$. Membership means exactly $b=a h$ for some $h in H$, equivalent to the third condition. Given such an $h$, every $b k$ with $k in H$ equals $a(h k)$, and every $a k$ equals $b(h^(-1)k)$. This proves equality.

If two cosets share any element $b$, they both equal $b H$. Thus left cosets are disjoint or equal. They cover $G$ since every $g$ belongs to $g H$. Moreover $h mapsto g h$ is a bijection from $H$ onto $g H$. Its inverse is left multiplication by $g^(-1)$. The number of left cosets is called the *index*, denoted $[G:H]$. Inversion pairs left cosets $g H$ with right cosets $H g^(-1)$, so the counts agree.

#idea[Lagrange's theorem][
  For a subgroup $H$ of a finite group $G$,
  $ abs(G)=[G:H] abs(H). $
  Indeed the left cosets partition the group into $[G:H]$ sets of size $abs(H)$. In particular the order of a subgroup divides the order of the group.
]

#worked[An additive calculation][
  Take $H=⟨[4]⟩$ in $ZZ\/12 ZZ$. Omitting brackets inside sets, its left cosets are
  $ lr({0,4,8}), quad lr({1,5,9}), quad
    lr({2,6,10}), quad lr({3,7,11}). $
  Each set is specified by a remainder modulo four. The subgroup has order three and index four. Addition is commutative, so right cosets are the same sets.
]

== Consequences for element orders

Apply Lagrange's theorem to $⟨g⟩$. Since $abs(⟨g⟩)=ord(g)$, every element in a finite group satisfies $g^(abs(G))=e$. In a group of prime order $p$, choose any nonidentity element. Its order divides $p$ and exceeds one, so it has order $p$. Its powers exhaust the group. Thus every group of prime order is cyclic.

Lagrange's theorem gives a necessary condition on subgroup sizes. We proved in Lesson 5 that every divisor occurs in a cyclic group. In general a divisor need not occur. We will soon exhibit a group of order twelve without a subgroup of order six.

#block(breakable: false)[
#worked[Count a product of two subgroups][
  For finite subgroups $H,K<=G$ write $H K=lr({h k ∣ h in H,k in K})$. Fix one product $h k$. For any $u in H inter K$ the pair $(h u,u^(-1)k)$ gives this same product. Conversely, if $h' k'=h k$, then
  $ h^(-1)h'=k(k')^(-1) in H inter K. $
  This determines $u$ uniquely. Every product is therefore counted $abs(H inter K)$ times among the $abs(H)abs(K)$ pairs. Hence
  $ abs(H K)=(abs(H)abs(K))/abs(H inter K). $
  We counted a set of products without assuming it is a subgroup.
]
]

#practice[
+ For $H=lr({e,(1,2)})$ in $S_3$ list the left cosets. Find a representative whose left and right cosets differ.
+ A group has 45 elements. Which orders of a nonidentity element are allowed by Lagrange's theorem? If an element has order nine, how many left cosets does its cyclic subgroup have?
+ Prove that a subgroup $H$ of index two satisfies $g H=H g$ for all $g$, even when the group is infinite.
+ If $K<=H<=G$ are finite, prove $[G:K]=[G:H][H:K]$.
+ Let $H,K$ be subgroups of orders eight and six inside a group of order 24. Determine the size of their intersection and the set $H K$.
+ Find subgroups $H,K$ of $S_3$ for which $H K$ fails to be a subgroup. Use the cardinality formula for a short proof.
][
+ The sets are $H$, $lr({(1,3),(1,2,3)})$ and $lr({(2,3),(1,3,2)})$. For instance $(1,3)(1,2)=(1,2,3)$, whereas $(1,2)(1,3)=(1,3,2)$. Thus the representative $(1,3)$ gives different left and right cosets.
+ The positive divisors of 45 greater than one are $3,5,9,15,45$. These are the possibilities left by the divisibility test. Order nine gives index $45/9=5$.
+ If $g in H$, both cosets are $H$. Otherwise its left coset must be the entire complement of $H$ since there are exactly two. Inversion gives two right cosets too, so the right coset is the same complement.
+ The right side is $(abs(G)/abs(H))(abs(H)/abs(K))=abs(G)/abs(K)=[G:K]$ by Lagrange's formula applied three times.
+ The intersection is a subgroup of each, so its size divides both eight and six, hence divides two. From $abs(H K)=48/abs(H inter K)<=24$ it must have at least two elements. Its size is exactly two, and $H K$ has all 24 elements, so $H K=G$.
+ Take the two subgroups generated by $(1,2)$ and $(2,3)$. Both have order two and their only common element is $e$. The set of products has size four, which cannot divide six. Thus it is not a subgroup of $S_3$.
]

= Maps that preserve multiplication

Two dials start at zero, one with twelve positions and one with four. Each click advances both by one. The second reading is the first reduced modulo four. Given just the second, three possibilities remain for the first.

#plate[
  #image("../art/group-theory-fibers.svg", alt: "Four columns list the fibers of reduction modulo four. Column j contains j, j plus 4, and j plus 8 for j from 0 to 3.", width: 90%)
][Reduction from $ZZ\/12 ZZ$ to $ZZ\/4 ZZ$. The three classes above any output differ by multiples of four.]

Adding two displacements on the large dial and then reducing gives the same result as reducing each displacement and adding on the small dial. The map respects the operations even though it merges positions.

#idea[Homomorphisms and isomorphisms][
  A *homomorphism* $f:G -> H$ is a function with $f(a b)=f(a)f(b)$ for every $a,b in G$. The operation on the left takes place in $G$ and the product on the right in $H$. An *isomorphism* is a bijective homomorphism. We write $G ≅ H$ if one exists. An isomorphism from a group to itself is an *automorphism*.
]

A homomorphism necessarily sends the identity $e_G$ to $e_H$. Indeed $f(e_G)=f(e_G)f(e_G)$, so cancellation proves the claim. Now $f(a)f(a^(-1))=f(e_G)=e_H$, giving $f(a^(-1))=f(a)^(-1)$. Repetition and inversion then give $f(a^k)=f(a)^k$ for all integers $k$.

The inverse function of an isomorphism is again a homomorphism. For $u=f(a)$ and $v=f(b)$ we get $f^(-1)(u v)=f^(-1)(f(a b))=a b=f^(-1)(u)f^(-1)(v)$. Thus any statement involving the group operations can be transferred in both directions.

== The part that disappears

The *kernel* and *image* are
$ ker f=lr({g in G ∣ f(g)=e_H}), quad
  im f=lr({f(g) ∣ g in G}). $
Both are subgroups of their respective groups. The identity belongs to each. For kernel elements $a,b$, $f(a b^(-1))=e_H e_H^(-1)=e_H$. For image elements $f(a),f(b)$, their product with the second inverted equals $f(a b^(-1))$, still in the image.

#worked[Describe a complete fiber][
  A *fiber* over $y$ is the set of inputs with value $y$. Fix one input $a$ with $f(a)=y$. Then
  $ f(x)=f(a) quad <=> quad f(a^(-1)x)=e_H
     quad <=> quad x in a ker f. $
  Thus every nonempty fiber is a coset of the kernel. In particular $f$ is injective exactly when $ker f=lr({e_G})$. For finite $G$, counting gives $abs(G)=abs(ker f)abs(im f)$.
]

For the dial map the kernel consists of $[0],[4],[8]$ modulo twelve. The fiber above the class of two is its translate by two. To verify the map is well defined, note that changing a representative by twelve leaves its remainder modulo four unchanged. Reduction from twelve directly to five would fail this test since zero and twelve differ modulo five.

The sign map $sgn:S_n -> lr({1,-1})$ is another homomorphism, using multiplication in the target. Its kernel is $A_n$. For $n>=2$ both signs occur and each fiber has size $n! / 2$.

== A generator determines a map

Let $C_m=⟨g⟩$ denote a cyclic group of order $m$. Any homomorphism to $H$ is determined by $h=f(g)$ since $f(g^j)=h^j$. Because $g^m=e$, the choice must satisfy $h^m=e$. Conversely this condition suffices. Exponents differing by a multiple of $m$ give equal powers of $h$, so the rule is well defined. Adding exponents proves the homomorphism property.

#worked[All homomorphisms between two cyclic groups][
  For a homomorphism $C_6 -> ZZ\/9 ZZ$, the image $[a]$ of a generator must satisfy $[6a]=[0]$. This says $9 ∣ 6a$, hence $3 ∣ a$. Exactly three choices work, the classes of zero, three and six. The zero choice gives a constant map. The other two have image of order three and kernel of order two.
]

An isomorphism preserves order of elements since $g^k=e$ is equivalent to $f(g)^k=e$ by injectivity. It also preserves commutativity. The groups $C_6$ and $S_3$ both have six elements but cannot be isomorphic. The first has an element of order six, while every element of $S_3$ has order one, two or three.

#worked[Count the possible images in general][
  For a homomorphism $C_m -> ZZ\/n ZZ$ let $d=gcd(m,n)$. The image $[a]$ of a chosen generator must satisfy $n ∣ m a$. Dividing both $n$ and $m$ by $d$ leaves coprime integers, so the exact condition is $(n/d) ∣ a$. There are precisely $d$ suitable classes, represented by
  $ 0, n/d, frac(2 n,d), dots, frac((d-1)n,d). $
  Distinct choices give distinct maps because they give different values on the generator. For $m=6,n=9$ the count reduces to the three possibilities above.
]

#practice[
+ Show that $f:ZZ -> ZZ\/10 ZZ$ defined by $f(k)=[4k]$ is a homomorphism. Find its kernel, image and fiber over $[2]$.
+ Which formulas $[a] mapsto [c a]$ from $ZZ\/8 ZZ$ to $ZZ\/12 ZZ$ are well defined? Count distinct maps as $c$ varies.
+ Prove that two finite cyclic groups of the same order are isomorphic. Count the automorphisms of $C_12$.
+ Send every rotation in $D_4$ to $1$ and every reflection to $-1$. Prove this is a homomorphism and determine its kernel.
+ For finite groups $G,H$ with coprime orders show every homomorphism $G -> H$ is constant.
+ Prove that the automorphisms of a group form a group under composition. Show that conjugation $x mapsto g x g^(-1)$ by any fixed group element is an automorphism.
][
+ The identity $4(a+b)=4a+4b$ proves additivity after reduction. The kernel consists of $k$ with $10 ∣ 4k$, namely $5 ZZ$. The image is the five even classes. Since $f(3)=[12]=[2]$, its fiber is $3+5 ZZ$.
+ Changing $a$ by eight changes $c a$ by $8c$, so the exact condition is $12 ∣ 8c$ or $3 ∣ c$. Representatives $0,3,6,9$ give four distinct images of $[1]$, hence four maps.
+ Choose generators $g,h$ and send $g^k$ to $h^k$. Equality of powers on both sides is exactly congruence of exponents modulo the common order, making the rule well defined and bijective. It preserves multiplication by the exponent law. An automorphism of $C_12$ chooses any generator as the image of a fixed generator. Lesson 5 found four such choices.
+ In a product $(r^a s^i)(r^b s^j)$ moving $s^i$ past $r^b$ may reverse the exponent $b$ but leaves the flip count $i+j$ unchanged modulo two. Therefore the assigned sign is $(-1)^(i+j)$, the product of the original signs. The kernel is $⟨r⟩$.
+ By counting the fibers, the order of the image divides $abs(G)$. By Lagrange applied to the image in $H$ it divides $abs(H)$. A common positive divisor of coprime orders can only be one. Thus the image is the identity alone.
+ Composition of bijections is bijective. Applying the product rule twice proves that composition preserves the operation. The identity and inverse functions preserve it too, and composition is associative. For conjugation, insert $g^(-1)g$ between $x$ and $y$ in $g x y g^(-1)$ to obtain the product of their conjugates. Conjugation by $g^(-1)$ is the inverse map.
]

= Multiplication on a set of cosets

On a four-position dial, readings that differ by a multiple of four are interchangeable in every later sum. Can we treat a whole coset of an arbitrary subgroup as a single new element and multiply these new elements?

== A failure worth checking

Let $H=lr({e,s})$ in $D_4$. We might try the rule $(a H)(b H)=(a b)H$. The first input $H$ can be written either as $e H$ or as $s H$. Multiplying it by $r H$ gives conflicting answers,
$ (e r)H=r H, quad (s r)H=r^3 s H=r^3 H. $
The sets $r H$ and $r^3 H$ differ. A rule for multiplying cosets must give one result for each pair of *sets*, independently of the representatives chosen.

#idea[Normality][
  A subgroup $N<=G$ is *normal*, written $N ⊴ G$, if $g N g^(-1)=N$ for every $g in G$. Here the conjugate subgroup consists of the elements $g n g^(-1)$ with $n in N$. Multiplying the set equality on the right by $g$ shows that normality is equivalent to $g N=N g$ for all $g$.
]

It suffices to know $g N g^(-1) subset.eq N$ for every $g$. Applying the inclusion with $g^(-1)$ and conjugating back gives the reverse inclusion. In an abelian group all subgroups are normal. So is every subgroup of index two, by the complement argument of Lesson 6.

The kernel $K$ of any homomorphism $f:G -> H$ is normal. For $k in K$,
$ f(g k g^(-1))=f(g)e_H f(g)^(-1)=e_H. $
Every conjugate of a kernel element therefore belongs to the kernel.

== Exactly the condition we need

Suppose $N$ is normal. Replace $a$ and $b$ by arbitrary representatives $a n_1$ and $b n_2$. Then
$ (a n_1)(b n_2)=a b(b^(-1)n_1 b)n_2. $
Normality puts the parenthesized factor in $N$, so the product still belongs to $a b N$. This proves the coset product is well defined.

Conversely, suppose that product rule is well defined. Since $n N=e N$ for each $n in N$, multiplying both by $g N$ gives $n g N=g N$. Thus $g^(-1)n g in N$ for every $g,n$ as above, proving normality. The condition is both necessary and sufficient.

When $N ⊴ G$, the *quotient group* $G\/N$ is the set of left cosets with this product. Associativity follows from that in $G$. The identity is $N$, and the inverse of $g N$ is $g^(-1)N$. The natural projection $pi:G -> G\/N$, $pi(g)=g N$, is a surjective homomorphism with kernel $N$. This proves that every normal subgroup is a kernel.

#worked[Ignore a half turn][
  Let $N=lr({e,r^2})$ in $D_4$. The subgroup is central, so conjugation fixes each member. The four elements of the quotient are
  $ N, quad r N, quad s N, quad r s N. $
  The square of each nonidentity coset is $N$. Also $s r N=r^3 s N=r s N$, so the two generating cosets commute. This order-four quotient has no element of order four. It is different from $C_4$ despite having the same size.
]

== The first isomorphism theorem

Let $f:G -> H$ be a homomorphism and put $K=ker f$. Collapsing every fiber to a single point should leave exactly the image.

#plate[
  #image("../art/group-theory-quotient.svg", alt: "A triangle gives two paths from G to the image of f. One applies f directly. The other sends g to its coset gK and then sends gK to f of g.", width: 84%)
][The direct route applies $f$. The two-step route first identifies inputs with equal output and then names the output of each coset.]

#block(breakable: false)[
#worked[Define and verify the induced map][
  Define $overline(f):G\/K -> im f$ by $overline(f)(g K)=f(g)$. The fiber calculation gives
  $ g K=h K quad <=> quad f(g)=f(h). $
  The forward direction proves well-definedness, the reverse injectivity. Every point of the image occurs, so the rule is surjective. Finally
  $ overline(f)((g K)(h K))=f(g h)=f(g)f(h), $
  proving that it is a homomorphism. Consequently $G\/ker f ≅ im f$.
]
]

For the sign map with $n>=2$ this gives $S_n\/A_n ≅ lr({1,-1})$ under multiplication. The entire table for the quotient just records whether a product is even or odd.

More generally, for $N ⊴ G$ a homomorphism $f:G -> H$ factors through $G\/N$ exactly when $N$ is contained in $ker f$. Necessity follows since every element of $N$ projects to the identity. For sufficiency, $g N=h N$ implies $g^(-1)h in N subset.eq ker f$, so $f(g)=f(h)$. The same formula gives a homomorphism $G\/N -> H$, unique because the projection is onto. When $N$ is a proper subgroup of the kernel, take $k in ker f$ outside $N$. The induced map sends the distinct cosets $N$ and $k N$ to $e_H$.

#practice[
+ Prove directly that the rotations form a normal subgroup of $D_4$. Describe the quotient multiplication.
+ In $S_3$ show that $H=lr({e,(1,2)})$ is not normal by giving a single conjugate outside it.
+ Use a homomorphism from $ZZ$ to prove $ZZ\/n ZZ$ has the same group structure as any cyclic group of order $n$.
+ Identify the quotient of $ZZ\/12 ZZ$ by $⟨[4]⟩$. Then identify the quotient of the original group by $⟨[6]⟩$.
+ The map $f:ZZ -> ZZ\/6 ZZ$ sends $k$ to $[2k]$. Through which quotients $ZZ\/m ZZ$, $m>0$, does $f$ factor? For which ones is the induced map injective?
+ If $G\/Z(G)$ is cyclic, prove that $G$ is abelian. Use a generator of the quotient to write each element of $G$ in a useful form.
][
+ Conjugation by $r$ fixes each rotation, while $s r^k s^(-1)=r^(-k)$ is again a rotation. Since $r,s$ generate $D_4$, all conjugations preserve the rotations. In the quotient the rotations give the identity, and the single coset of reflections squares to it.
+ Conjugation by $(2,3)$ relabels the swap $(1,2)$ as $(1,3)$. This can be checked on the three positions and gives an element outside $H$.
+ Choose a generator $g$ of the cyclic group and send $k$ to $g^k$. This homomorphism is onto. Its kernel consists of the multiples of $n$ by the order test, so the first isomorphism theorem identifies the quotient with the cyclic group.
+ Reduction modulo four is onto with kernel $⟨[4]⟩$, giving $ZZ\/4 ZZ$. Reduction modulo six is onto with kernel $⟨[6]⟩$, giving $ZZ\/6 ZZ$. Both are well defined because four and six divide twelve.
+ The kernel is $3 ZZ$ since $6 ∣ 2k$ exactly when $3 ∣ k$. Factorization requires $m ZZ subset.eq 3 ZZ$, equivalent to $3 ∣ m$. The induced kernel is trivial precisely when $m ZZ=3 ZZ$, hence when $m=3$.
+ Let $a Z(G)$ generate. Every $g$ has form $a^i z$ for some integer $i$ and central $z$. Then $(a^i z)(a^j w)=a^(i+j)z w=(a^j w)(a^i z)$ since both $z,w$ commute with everything. Thus arbitrary elements commute.
]

= Subgroups before and after a quotient

A quotient hides distinctions among elements of a normal subgroup $N$. Which subgroups remain visible after this change? Start with $G=ZZ\/12 ZZ$ and identify elements differing by six. The resulting group is $ZZ\/6 ZZ$. A subgroup downstairs must lift to a subset upstairs containing both representatives of every one of its points.

#plate[
  #image("../art/group-theory-correspond.svg", alt: "Projection carries a diamond of subgroups with G above H and K above N to a matching diamond with G modulo N above H and K modulo N above the trivial subgroup.", width: 90%)
][Here $N=⟨[6]⟩$, $H=⟨[2]⟩$ and $K=⟨[3]⟩$ in the group of order twelve. The four subgroups containing $N$ correspond to the four subgroups of the quotient.]

== Images and preimages

For any homomorphism $f:G -> L$, the image $f(H)$ of a subgroup is a subgroup by the product and inverse laws. For a subgroup $B<=L$ its *preimage*
$ f^(-1)(B)=lr({g in G ∣ f(g) in B}) $
also passes the subgroup test. Indeed it contains the identity, and if $f(x),f(y) in B$ then $f(x y^(-1))=f(x) f(y)^(-1) in B$. This use of inverse-image notation is valid even if $f$ has no inverse function.

Now take $pi:G -> G\/N$. For every subgroup $B$ of the quotient, its preimage contains $N$, and $pi(pi^(-1)(B))=B$ by surjectivity. For a subgroup $H$ containing $N$, we have
$ pi^(-1)(pi(H))=H. $
To see the less immediate inclusion, suppose $pi(g)=pi(h)$ for some $h in H$. Then $g in h N subset.eq H$.

#block(breakable: false)[
This proves the *correspondence theorem*. Subgroups of $G$ containing $N$ correspond bijectively to subgroups of $G\/N$ by $H mapsto H\/N$, with inverse given by taking preimages. Both operations preserve inclusion.
]

Normality is preserved in both directions too. For any $g in G$,
$ pi(g H g^(-1))=pi(g)pi(H)pi(g)^(-1). $
If $H$ is normal the right side equals $pi(H)$ for every quotient element $pi(g)$. Conversely, if $pi(H)$ is normal, every conjugate of an element of $H$ maps into $pi(H)$, hence lies in $H$ by the preimage equality.

== A subgroup that does not contain the kernel

What if $H$ is arbitrary? The preimage of its image is
$ pi^(-1)(pi(H))=H N. $
Indeed membership means lying in $h N$ for some $h in H$. Since preimages of subgroups are subgroups, $H N$ is a subgroup. Here normality of $N$ ensures the product set behaves better than the example in Lesson 6.

#worked[The second isomorphism theorem][
  Restrict the projection $pi$ to $H$. Its kernel consists of exactly the elements of $H$ lying in $N$, so $H inter N$ is normal in $H$. Its image consists of all cosets in $(H N)\/N$, since $h n N=h N$. The first isomorphism theorem gives
  $ H\/(H inter N) ≅ (H N)\/N. $
  The isomorphism sends $h(H inter N)$ to $h N$.
]

In $D_4$ take $H=⟨s⟩$ and $N=⟨r⟩$. Then $H N=D_4$ and $H inter N=lr({e})$. The quotient by rotations records the same two choices as the subgroup of identity and one chosen flip. The subgroup $H$ itself is not normal in $D_4$. The proof only needs $N$ to be normal there.

== Two successive identifications

Suppose $N<=M<=G$ with both $N,M$ normal in $G$. A coset $g N$ is contained in exactly one coset $g M$. This suggests the map
$ psi:G\/N -> G\/M, quad g N mapsto g M. $
It is well defined because $g N=h N$ implies $g^(-1)h in N subset.eq M$. It is surjective by inspection and multiplicative by the coset product rule. Its kernel consists of the cosets represented by members of $M$, exactly $M\/N$. A further application of the first theorem gives the *third isomorphism theorem*,
$ (G\/N)\/(M\/N) ≅ G\/M. $

#worked[Three levels of a dial][
  Use $G=ZZ\/12 ZZ$, $N=⟨[6]⟩$, $M=⟨[2]⟩$. The first quotient remembers a remainder modulo six. Inside it $M\/N$ consists of the three even classes. Quotienting again retains just parity. The direct quotient $G\/M$ also retains just parity, and the isomorphism identifies the two descriptions for every starting position.
]

#practice[
+ In the opening diagram give the orders of all four subgroups on each side. Verify the correspondence using the divisor classification.
+ Under reduction $ZZ -> ZZ\/8 ZZ$ find the preimage of $⟨[6]⟩$. Find the image of $6 ZZ$ and the preimage of that image.
+ Let $H=⟨[4]⟩$ and $N=⟨[6]⟩$ in $ZZ\/12 ZZ$. Identify $H inter N$ and the additive sum $H+N$. Check the second isomorphism theorem by naming a generator on each side.
+ For $N ⊴ G$ and $N<=H<=G$, show that left cosets of $H$ in $G$ correspond bijectively to left cosets of $H\/N$ in $G\/N$. Does this require $H$ to be normal?
+ In $D_4$ set $N=⟨r^2⟩$ and $M=⟨r⟩$. Describe the map from $D_4\/N$ to $D_4\/M$ on all four elements. Give its kernel.
+ Give an example where $N ⊴ M$ and $M ⊴ G$, yet $N$ is not normal in $G$. Explain the obstruction to forming the double quotient in this situation.
][
+ The subgroup orders upstairs are $12,6,4,2$ for $G,H,K,N$. Dividing by two gives $6,3,2,1$ downstairs. These are exactly the positive divisors of six, each giving one subgroup of the cyclic quotient.
+ The class of six generates the four even classes, whose preimage is $2 ZZ$. Multiples of six have precisely these same residues, so $6 ZZ$ maps onto that subgroup. Its full preimage $2 ZZ$ is larger than $6 ZZ$, which missed some representatives of each class.
+ The first subgroup has order three, the second order two, so the intersection has order one. The sum is generated by $[2]=[6]-[4]$, since both original generators are even. The class of $[4]$ generates $H$ modulo its trivial intersection and maps to $[4]+N$ of order three in $(H+N)\/N$.
+ Send $g H$ to $(g N)(H\/N)$. Equality of two source cosets is equivalent to $g^(-1)h in H$, equivalent by the preimage equality to $(g N)^(-1)(h N) in H\/N$. This proves well-definedness and injectivity. Every quotient coset has such a representative, proving surjectivity. Normality of $H$ is unnecessary since we are matching sets.
+ The elements $N,r N$ map to $M$, while $s N,r s N$ map to $s M$. Thus the kernel is $lr({N,r N})=M\/N$ and the resulting quotient has order two.
+ Use $G=D_4$, $M=⟨r^2,s⟩$ and $N=⟨s⟩$. The subgroup $M$ has index two and is abelian, proving both stated normalities. But $r s r^(-1)=r^2 s$ lies outside $N$. Already the proposed first quotient $G\/N$ lacks a well-defined coset product.
]

= Combining independent choices

A rhythm repeats every three beats in one part and every four in another. Label the beats from zero. A conductor remembers only the position within each repeating part. Is that information enough to name a beat within the full twelve-beat pattern?

#plate[
  #image("../art/group-theory-grid.svg", alt: "Rows indexed by the remainder modulo three read 0, 9, 6, 3 then 4, 1, 10, 7 then 8, 5, 2, 11. Columns are indexed by the remainder modulo four.", width: 86%)
][The row is the remainder modulo three and the column the remainder modulo four. Each pair occurs once among beats zero through eleven.]

Two three-beat parts would behave differently. If both start together and advance one step at a time, only the diagonal pairs $(0,0),(1,1),(2,2)$ occur. The space of all choices is larger than what one synchronized movement can reach.

== External direct products

For groups $G,H$ the *direct product* $G times H$ consists of all ordered pairs with
$ (g,h)(g',h')=(g g',h h'). $
Associativity holds coordinate by coordinate. The identity is $(e_G,e_H)$ and the inverse is $(g^(-1),h^(-1))$. The coordinate projections are surjective homomorphisms. Their kernels are the copies of the other factor obtained by fixing one coordinate at its identity.

If $g,h$ have finite orders $a,b$, then $(g,h)^k=(g^k,h^k)$ returns to the identity exactly when both $a$ and $b$ divide $k$. Therefore
$ ord((g,h))=op("lcm")(a,b), $
the least common multiple.

#block(breakable: false)[
The product of two finite cyclic groups of orders $m,n$ is cyclic exactly when $m,n$ are coprime. A pair of generators then has order $m n$. If the orders share a factor, every element returns by $op("lcm")(m,n)<m n$ steps.
]

#worked[Two independent switches][
  The group $C_2 times C_2$ under componentwise addition modulo two contains $(0,0),(1,0),(0,1),(1,1)$. Each nonzero element has order two. This group is called the *Klein four-group*. It is isomorphic to the subgroup $⟨r^2,s⟩$ in $D_4$ by $(a,b) mapsto r^(2a)s^b$. The two involutions commute, so the assignment respects addition, and the four outputs are distinct.
]

== The Chinese remainder theorem for addition

Define the remainder map
$ F:ZZ\/(m n)ZZ -> ZZ\/m ZZ times ZZ\/n ZZ $
by $F([x]_(m n))=([x]_m,[x]_n)$ for positive $m,n$. Subscripts specify the modulus. The rule is well defined since changing $x$ by $m n$ changes neither smaller remainder. It preserves addition. If $m,n$ are coprime, both divide $x$ exactly when $m n$ divides $x$, by Bézout's cancellation rule. Thus the kernel is trivial. Source and target have the same finite size, giving an isomorphism.

There is an explicit inverse. Choose $u,v$ with $u m+v n=1$. The integer $v n$ is congruent to one modulo $m$ and zero modulo $n$. The integer $u m$ does the opposite. Given the two desired residues $a,b$, set
$ x=a(v n)+b(u m). $
This has the required remainders and is unique modulo $m n$ by injectivity.

#worked[Find a beat without looking at the grid][
  The position is two modulo three and one modulo four. From $(-1) dot 3+1 dot 4=1$ take $u=-1,v=1$. The formula gives $x=2 dot 4+1 dot (-3)=5$. Indeed five leaves remainders two and one. Adding twelve gives the next occurrence.
]

== Recognize a product inside a group

Suppose subgroups $H,K$ of $G$ satisfy three conditions. Every element is a product $h k$, so $G=H K$. Their intersection is $lr({e})$. Also $h k=k h$ for every $h in H,k in K$. Then
$ F:H times K -> G, quad (h,k) mapsto h k $
is an isomorphism. For multiplication, commuting $k$ past $h'$ gives $(h k)(h' k')=(h h')(k k')$. Surjectivity is assumed. If $h k=e$, then $h=k^(-1)$ belongs to the intersection, so both factors are identities. This proves injectivity. We call $G$ an *internal direct product* of $H,K$.

When both subgroups are normal and have trivial intersection, the commuting condition follows automatically. For each $h,k$ the element
$ h k h^(-1) k^(-1) $
lies in $K$ by normality of $K$, and in $H$ by normality of $H$. It is therefore the identity. This argument pinpoints the difference between a product of independent motions and one in which an operation on one side changes the other side's rule.

#practice[
+ Find the order of $([4]_12,[3]_10)$ in $ZZ\/12 ZZ times ZZ\/10 ZZ$. Can this whole product be cyclic?
+ Find the unique class modulo 35 that is three modulo five and four modulo seven. Construct it using a Bézout relation.
+ For $ZZ\/24 ZZ -> ZZ\/4 ZZ times ZZ\/6 ZZ$ by reduction, find the kernel and image size. Characterize the image by a condition on the two remainders.
+ In $ZZ\/30 ZZ$ show that $⟨[5]⟩$ and $⟨[6]⟩$ give an internal direct product. Express $[1]$ using one element of each.
+ Decide which of $C_4 times C_9$, $C_6 times C_6$, $C_12 times C_3$ are isomorphic. Prove your answer using element orders.
+ Show that $D_4=⟨r⟩⟨s⟩$ with trivial intersection. Why is $(r^i,s^j) mapsto r^i s^j$ a bijection but not an isomorphism from the direct product?
][
+ The component orders are $12/gcd(12,4)=3$ and $10/gcd(10,3)=10$. The pair has order 30. The whole product cannot be cyclic because twelve and ten share a factor of two. All pairs return by step 60, before the full size 120.
+ The relation $3 dot 5-2 dot 7=1$ gives $x=3(-14)+4(15)=18$. Reduction gives three modulo five and four modulo seven. The isomorphism ensures uniqueness modulo 35.
+ The kernel consists of classes divisible by both four and six, namely $[0],[12]$. The image has size $24/2=12$. Each output pair has equal parity because the moduli are even. Exactly $2 dot 3+2 dot 3=12$ pairs satisfy that condition, so all such pairs occur.
+ The orders are six and five, so the intersection has order one. The sum has size $6 dot 5=30$ by the product-count formula in additive notation. The ambient group is abelian, giving the commuting condition. Explicitly $[1]=[-5]+[6]$.
+ Although all have size 36, the respective largest element orders are 36, six and twelve. Each maximum is attained by a pair of generators, and no pair has a larger order by the least common multiple formula. No two groups in the list are isomorphic.
+ The unique expressions from Lesson 1 give the bijection and the only common element is $e$. In the direct product $(r,e)$ and $(e,s)$ commute. Their images $r,s$ do not, so multiplication is not preserved.
]

= Classifying finite abelian groups

The cyclic group $C_8$, the product $C_4 times C_2$ and the product of three copies of $C_2$ all have eight elements. Their largest element orders are eight, four and two. Do these exhaust the abelian possibilities? We will prove a general classification and a way to read off its factors by counting solutions to equations.

Use additive notation throughout. Write $k x$ for adding $x$ to itself $k$ times, with the usual extension to zero and negative integers. For a positive integer $m$ put
$ G[m]=lr({x in G ∣ m x=0}). $
This is a subgroup in an abelian group since $m(x-y)=m x-m y$. We say $m$ *annihilates* these elements.

== Separate the primes

Suppose coprime positive integers $a,b$ satisfy $a b x=0$ for every $x in G$. Choose $u,v$ with $u a+v b=1$. Then
$ x=u a x+v b x. $
The first summand is annihilated by $b$ and the second by $a$. If an element of the group lies in both subgroups it is zero by the same identity. Thus the sum is direct and $G ≅ G[a] times G[b]$ by Lesson 10.

For finite $G$, Lagrange gives $abs(G)x=0$ for all $x$. Factor the group order as a product of powers of distinct primes and apply the splitting repeatedly. We need only classify finite abelian groups annihilated by a power of a single prime $p$. In each such group every element has order a power of $p$, since its order divides every positive integer that annihilates it.

== Split off one longest cyclic factor

We prove by induction on the size of a group $P$ annihilated by a power of $p$ that it is a product of cyclic groups of prime-power order. The trivial group is the empty product. Otherwise choose $a$ of largest order, say $p^e$. All element orders are powers of the same prime, so $p^e$ annihilates the entire group.

The smaller quotient $P\/⟨a⟩$ has a decomposition by induction. Choose generators for its cyclic factors, writing them as $overline(b)_1,dots,overline(b)_t$ of respective orders $p^(f_1),dots,p^(f_t)$. Each $f_i<=e$. The difficulty is that a representative in $P$ might have larger order than its coset. We will adjust each representative without changing the coset.

#worked[Lift one factor without increasing its order][
  Take one quotient generator $overline(b)$ of order $p^f$ and any representative $b$. Since $p^f overline(b)=0$, we have $p^f b=k a$ for some integer $k$. Multiply by $p^(e-f)$ to obtain
  $ 0=p^e b=p^(e-f)k a. $
  The order of $a$ is $p^e$, so $p^e ∣ p^(e-f)k$, forcing $p^f ∣ k$. Write $k=p^f l$. Replace $b$ by $b'=b-l a$. It represents the same quotient element, and $p^f b'=0$. Its order is exactly $p^f$ since every return of $b'$ gives a return of its coset.
]

Choose adjusted representatives $b'_i$ for every factor. Each element of $P$ is a sum of multiples of these representatives and of $a$. First match its coset and then correct the difference in $⟨a⟩$. If
$ k a+sum_i k_i b'_i=0, $
passing to the quotient gives $p^(f_i) ∣ k_i$ for each $i$ because the quotient factors form a direct product. Each $k_i b'_i$ therefore vanishes already in $P$, leaving $p^e ∣ k$. This proves uniqueness of the expression modulo the respective orders. The desired direct product follows.

== Recover the factors from the group

Different decompositions might at first seem possible. For a fixed prime $p$, in a cyclic factor of size $p^f$ there are exactly $p^(min(k,f))$ solutions of $p^k x=0$, by the cyclic order calculation. Factors belonging to other primes contribute just the identity. Counts multiply in direct products, hence
$ abs(G[p^k])=p^(d_k), quad d_k=sum_i min(k,f_i), $
where the sum runs over the factors for $p$ and $d_0=0$. Increasing $k$ by one adds one for every factor whose exponent reaches the new level. Thus $d_k-d_(k-1)$ counts the factors with exponent at least $k$. Subtract neighboring counts to recover the number with exponent exactly $k$.

#plate[
  #image("../art/group-theory-abelian.svg", alt: "In the product of cyclic groups of orders 8, 4, and 2, the first factor contributes three doublings, the second two and the third one. Successive columns give gains of 8, 4, and 2.", width: 89%)
][For $C_8 times C_4 times C_2$ the solution counts for $2^k x=0$ grow from one to eight, then 32, then 64. Each column shows the increase as a factor.]

#idea[Fundamental theorem of finite abelian groups][
  Every finite abelian group is a direct product of cyclic groups of prime-power order greater than one. The multiset of these orders is unique. The cyclic subgroups used to realize the decomposition inside a particular group may be chosen in several ways.
]

The opening list is now complete. For order eight we partition the exponent three into $3$, $2+1$ or $1+1+1$. For order twelve the factor of three is forced, while the factor of four is either cyclic or two independent copies of $C_2$. Combining coprime factors gives the two possibilities $C_12$ and $C_6 times C_2$.

#practice[
+ List the finite abelian groups of order 16 up to isomorphism. Give the largest element order in each.
+ How many abelian groups of order 72 exist up to isomorphism? List them in prime-power factors.
+ An abelian group $G$ of order 64 has $abs(G[2])=8$ and $abs(G[4])=32$. Determine the group up to isomorphism.
+ Prove $C_12 times C_18 ≅ C_6 times C_36$ by splitting both sides into prime-power factors.
+ In $P=C_8 times C_2$ take $a=(1,0)$ and $b=(3,1)$. Find the order of $b$ and of its class modulo $⟨a⟩$. Carry out the adjustment in the lifting proof.
+ Find two different direct product decompositions of $C_2 times C_2$ using its own order-two subgroups. Explain why uniqueness in the theorem is preserved.
][
+ The partitions of four give $C_16$, $C_8 times C_2$, $C_4 times C_4$, $C_4 times C_2 times C_2$ and $C_2^4$. Here a superscript on a group denotes that many direct factors. The maximum orders are 16, eight, four, four and two since each component order divides the largest cyclic order in its group.
+ Factor $72=2^3 dot 3^2$. For the two-part choose $C_8,C_4 times C_2,C_2^3$. Independently choose $C_9$ or $C_3^2$ for the three-part. The three products with $C_9$ and the three with $C_3^2$ form the six distinct possibilities by uniqueness.
+ The two counts give $d_1=3,d_2=5$. Thus there are three factors and exactly two reach exponent two. Their exponents sum to six since the group order is $2^6$. One exponent is one and the other two sum to five with each at least two. They must be two and three, giving $C_2 times C_4 times C_8$.
+ The left side splits as $(C_4 times C_3) times (C_2 times C_9)$. The right side splits as $(C_2 times C_3) times (C_4 times C_9)$. Reordering the factors gives a coordinatewise isomorphism.
+ The first component of $b$ generates $C_8$ since 3 and 8 are coprime. Thus $b$ has order eight. Its class keeps only the second coordinate and has order two. Since #box[$2b=(6,0)=6a=2 dot 3a$], replace $b$ by $b-3a=(0,1)$, of order two in the same class.
+ The subgroups generated by $(1,0)$ and $(0,1)$ give one decomposition. Keep the first and replace the second by $⟨(1,1)⟩$. Their intersection is trivial and they generate all four elements, giving another. Both lists of abstract factor orders are $2,2$, as required.
]

= An action and its orbits

Mark two corners of a square with identical red dots. A symmetry moves the marked pair to another pair. Which pairs can be transformed into each other? The same eight motions that permuted four corners now permute six possible two-corner markings.

#plate[
  #image("../art/group-theory-marked.svg", alt: "The three squares have marked pairs 1 and 2, 1 and 3, then 1 and 4. Only the middle pair joins opposite corners.", width: 95%)
][The numbers name fixed positions. The first and last red pairs are neighbors. They can be interchanged by a reflection. The middle pair is opposite and stays opposite under every motion.]

== The rules for acting on a set

A *left action* of $G$ on a set $X$ assigns a point $g dot x$ to each $g in G,x in X$, with
$ e dot x=x, quad (g h) dot x=g dot (h dot x). $
The dot may be omitted when the meaning is clear. Each element acts by a bijection since the action of $g^(-1)$ undoes that of $g$. Equivalently, an action is a homomorphism $rho:G -> Sym(X)$ to the group of all permutations of $X$, with $rho(g)(x)=g dot x$. The action rule is exactly the composition rule for this homomorphism.

The kernel consists of elements fixing *every* point. An action is *faithful* if this kernel is trivial, so different group elements give different permutations. The action of $D_4$ on the four corners is faithful. Its action on the two diagonals has a larger kernel, since a half turn preserves both diagonals as sets.

#block(breakable: false)[
#worked[Every group acts faithfully somewhere][
  Act on the set $G$ itself by left multiplication, $g dot x=g x$. Associativity and the identity law give the action rules. If a left multiplication fixes every element, it fixes $e$ and hence $g=g e=e$. Thus $G$ is isomorphic to a subgroup of $Sym(G)$ by the first isomorphism theorem. In particular a group of order $n$ can be realized by permutations of $n$ points. This is *Cayley's theorem*.
]
]

== Collect destinations and count repetitions

The *orbit* of $x$ is $G x=lr({g dot x ∣ g in G})$. Orbits partition $X$. Indeed reachability is reflexive by the identity, symmetric by inverses and transitive by products, so it is an equivalence relation. An action with one orbit is called *transitive*.

The *stabilizer* of $x$ is $G_x=lr({g in G ∣ g dot x=x})$. It is a subgroup because the identity fixes $x$ and if two elements fix $x$, so does the product of the first with the inverse of the second. The action kernel is the intersection of all the stabilizers.

#idea[Orbit-stabilizer theorem][
  Left cosets of $G_x$ correspond bijectively to the points of $G x$ by $g G_x mapsto g dot x$. Indeed
  $ g dot x=h dot x quad <=> quad h^(-1)g in G_x
       quad <=> quad g G_x=h G_x. $
  This establishes well-definedness and injectivity, and the definition of orbit gives surjectivity. For a finite group,
  $ abs(G)=abs(G x)abs(G_x). $
]

If $y=g dot x$, the stabilizers satisfy $G_y=g G_x g^(-1)$. A move fixes $y$ precisely when transporting $x$ to $y$, performing the move and transporting back fixes $x$. Algebraically $h dot y=y$ means $g^(-1)h g in G_x$. Thus stabilizers in one orbit are conjugate.

#worked[Two kinds of marked pairs][
  The adjacent pair $lr({1,2})$ has four possible destinations, one for each side. Its stabilizer has order $8/4=2$. These moves are the identity and $r s$, which exchanges positions one and two. The opposite pair $lr({1,3})$ has only two destinations, giving a stabilizer of size four. Lesson 1 listed these as $e,r^2,s,r^2 s$. The two orbit sizes add to six, as they must.
]

#block(breakable: false)[
== Every transitive action looks like a coset action

For any subgroup $H<=G$ let $X$ be the *set* of left cosets. Define $a dot (g H)=(a g)H$. Changing $g$ to $g h$ for $h in H$ leaves the output coset unchanged. This action is transitive and the stabilizer of $H$ is exactly $H$. Normality is unnecessary for this action.

Conversely choose a point $x$ of any nonempty transitive action. The orbit-stabilizer bijection from the cosets of $G_x$ onto $X$ respects the action. Acting by $a$ on $g G_x$ gives $(a g)G_x$, whose image is exactly $a dot (g dot x)$. Thus deciding how a group acts transitively amounts to understanding its subgroups and their conjugates.
]

#practice[
+ Find the orbits and point stabilizer sizes for $D_4$ acting on its four corners, then on its two diagonals. Determine the kernel in each case.
+ The cyclic rotation group of a regular hexagon acts on its six vertices. Is it faithful? Is it transitive? How many rotations stabilize one chosen vertex?
+ Let $S_5$ act on the two-element subsets of $lr({1,2,3,4,5})$. Prove transitivity and find the stabilizer size in two different ways.
+ Prove that the kernel of the left coset action for $H<=G$ is $inter.big_(g in G) g H g^(-1)$.
+ A group of order 35 acts on a set of eight points. Prove some point is fixed by every group element. Find all possible lists of orbit sizes.
+ For $S_3$ acting on itself by left multiplication, write the permutation induced by $(1,2)$ in terms of three swapped pairs of group elements. Use $a=(1,2),b=(2,3)$ to abbreviate your list.
][
+ Each action has one orbit since a quarter turn reaches adjacent corners and interchanges the diagonals. A corner stabilizer has size two and a diagonal stabilizer size four. Fixing all corners forces the identity. Fixing both diagonals means preserving $lr({1,3})$, so the second kernel is $lr({e,r^2,s,r^2 s})$.
+ A rotation taking a chosen vertex to any target exists and is unique among the six rotations. Thus the action is transitive and a point stabilizer contains only the identity. Since the kernel is contained in that stabilizer, it is trivial, giving faithfulness.
+ Any bijection of one pair onto another extends by a bijection between their three-element complements. The orbit has $5 dot 4/2=10$ points, so the stabilizer size is $120/10=12$. Alternatively a stabilizing permutation chooses an arbitrary permutation of the two members and of the three outsiders, giving $2! dot 3! =12$.
+ The stabilizer of the coset $H$ is $H$. The stabilizer of $g H$ is its conjugate $g H g^(-1)$ by the transport formula. An element lies in the kernel if and only if it belongs to every such stabilizer, giving the intersection.
+ Orbit sizes divide 35 and cannot exceed eight, so only one, five and seven occur. At most one nonsingleton orbit fits. The lists are eight ones, a five with three ones, or a seven with one one. Each has a singleton, whose point is fixed by all elements. These patterns can all occur using the trivial action or a cyclic group of order 35 rotating a five- or seven-point orbit and fixing the rest.
+ Left multiplication by $a$ swaps $e$ with $a$, $b$ with $a b$, and $b a$ with $a b a$. These are the six distinct elements from Lesson 4. Each exchange reverses on the next application because $a^2=e$.
]

= Conjugation and the class equation

What does the motion $r s r^(-1)$ do to a square? A point turns backward, reflects across the original vertical axis, and turns forward again. The net effect is reflection across the axis obtained by turning the original axis forward.

#plate[
  #image("../art/group-theory-conjugate.svg", alt: "The vertical axis for s becomes the horizontal axis under conjugation by r. The axis for rs passes through opposite edge midpoints.", width: 93%)
][The first two reflections have axes through opposite vertices. The third has an axis through opposite edge midpoints. A symmetry preserves these two types of axis.]

== Act by changing the reference positions

Any group acts on its own elements by *conjugation*,
$ g dot x=g x g^(-1). $
The identity fixes $x$, and applying $h$ then $g$ gives $g h x h^(-1)g^(-1)=(g h)x(g h)^(-1)$. The orbit of $x$ is its *conjugacy class*. Its stabilizer is the *centralizer*
$ C_G (x)=lr({g in G ∣ g x=x g}). $
Indeed $g x g^(-1)=x$ is equivalent to $g x=x g$. The elements fixed by every conjugation form the center $Z(G)$. The singleton classes are precisely $lr({x})$ for central elements $x$.

A subgroup is normal precisely when it is a union of conjugacy classes. Normality carries each member to all its conjugates. Conversely a union of classes is closed under conjugation, so a subgroup of that form satisfies the definition. A union of classes still needs the subgroup test.

#block(breakable: false)[
#worked[Find the five classes of $D_4$][
  The center is $lr({e,r^2})$, giving two singleton classes. The remaining rotations $r,r^3$ are exchanged by conjugation with $s$. Conjugating $r^k s$ by $r$ gives $r^(k+2)s$ and conjugating by $s$ gives $r^(-k)s$. Since $r,s$ generate the group, these formulas account for all conjugations. The reflection classes are therefore $lr({s,r^2 s})$ and $lr({r s,r^3 s})$. The sizes are $1,1,2,2,2$.
]
]

== Relabel a permutation

For a cycle, conjugating by a permutation $g$ just renames its entries,
$ g(a_1,dots,a_k)g^(-1)=(g(a_1),dots,g(a_k)). $
Starting at $g(a_i)$, the first operation strips off the label change, the cycle advances one place, and the last operation reinstates the new label. Points outside this list stay fixed. Conjugation respects products, so the same description applies to disjoint cycles.

The list of disjoint cycle lengths, including the ones, is the *cycle type*. Two permutations in $S_n$ are conjugate exactly when they have the same cycle type. Necessity follows from relabeling. For sufficiency match up the cycles by length and define a bijection $g$ sending successive entries of one list to successive entries in the other. The displayed identity proves it conjugates the first permutation to the second.

#plate[
  #table(columns: (1.25fr,1fr,1fr),
    [Type in $S_4$], [Class size], [Centralizer size],
    [$1+1+1+1$], [1], [24],
    [$2+1+1$], [6], [4],
    [$2+2$], [3], [8],
    [$3+1$], [8], [3],
    [$4$], [6], [4],
  )
][Choose a pair in six ways for a transposition. A double swap is determined by the partner of one. A three-cycle chooses a fixed point and an orientation. A four-cycle starting at one orders the other three points.]

== Count one orbit at a time

For a finite group, orbit-stabilizer gives the class size $[G:C_G (x)]$. Let $x_1,dots,x_t$ be one representative from each nonsingleton class. Adding the sizes gives the *class equation*
$ abs(G)=abs(Z(G))+sum_(i=1)^t [G:C_G (x_i)]. $

#block(breakable: false)[
#worked[Every nontrivial finite $p$-group has a nontrivial center][
  A finite $p$-group has size $p^a$ for some prime $p$ and integer $a>=0$. Suppose $a>=1$. Each nonsingleton orbit size divides $p^a$ and exceeds one, so it is divisible by $p$. The class equation shows $p ∣ abs(Z(G))$. Since the center contains the identity, its order is at least $p$.
]
]

Take $abs(G)=p^2$. The center has size $p$ or $p^2$ by Lagrange. In the first case the quotient by the center has prime order and is cyclic. Lesson 8 showed that a cyclic quotient by the center forces the whole group to be abelian, making its center all of $G$. Thus only the second size is possible. By Lesson 11 every group of order $p^2$ is isomorphic to $C_(p^2)$ or $C_p times C_p$.

#practice[
+ Give the conjugacy classes of $S_3$ and calculate the centralizer size for a transposition and a three-cycle.
+ Find $C_(D_4) (s)$ explicitly. Use the class size to check the list.
+ Show that conjugate elements have equal order. Give an example in $D_4$ showing that equal order need not imply conjugacy.
+ Count the permutations of type $3+2$ in $S_5$ and find their centralizer size.
+ Show that if $N$ is a nontrivial normal subgroup of a finite $p$-group $G$, then $N inter Z(G)$ is nontrivial. Use an action on $N$.
+ Prove that $A_4$ has no subgroup of order six. Use the index-two condition and the fact that every element of order three maps to the identity under any homomorphism to a group of order two.
][
+ The classes are the identity alone, the three transpositions and the two three-cycles by cycle type. Their centralizers have orders six, $6/3=2$ and $6/2=3$ respectively.
+ The identity, $r^2$, $s$ and $r^2 s$ commute with $s$ since the half turn is central. The class of $s$ has two elements, so the centralizer has $8/2=4$ members. The list is complete.
+ Repeated cancellation gives $(g x g^(-1))^m=g x^m g^(-1)$, equal to $e$ exactly when $x^m=e$. Hence return times agree. In $D_4$ both $s$ and $r^2$ have order two, but the central $r^2$ is conjugate only to itself.
+ Choose three of five letters in ten ways and orient the three-cycle in two ways. The remaining two must be exchanged. Thus the class has size 20 and the centralizer has size $120/20=6$.
+ Normality allows conjugation by $G$ to act on $N$. Its singleton orbits consist of elements of $N inter Z(G)$. All other orbit sizes are divisible by $p$. The size of $N$ is a positive power of $p$ by Lagrange, so the number of fixed points is divisible by $p$. It is positive because of $e$, hence at least $p$.
+ A subgroup of order six would have index two in $A_4$ and hence be normal. Projection onto its quotient of size two would kill all three-cycles, since the image order divides both two and three. There are eight three-cycles in $A_4$ and they cannot all lie in a kernel of size six. This rules out the subgroup.
]

= Counting patterns by fixed points

Arrange six beads in a ring, each red or green. Rotating the ring or turning it over does not change the bracelet. There are $2^6=64$ colorings with six labeled positions and twelve symmetries of the hexagon. Dividing 64 by twelve gives a fraction. What went wrong?

#plate[
  #image("../art/group-theory-bracelet.svg", alt: "Six-bead bracelets read clockwise from the top as red red red green green green, red red green red green green, and alternating red and green.", width: 95%)
][With three beads of each color, these patterns have one, two or three runs of red around the circle. A run is a maximal unbroken stretch of that color.]

An all-red coloring has only one image under all twelve moves. The alternating pattern has two. Other patterns have more. Each orbit contributes one bracelet, but orbit sizes vary. Orbit-stabilizer tells us exactly how to compensate for the variation.

== Count the same pairs twice

Let a finite group $G$ act on a finite set $X$. For each $g$ let $Fix(g)=lr({x in X ∣ g dot x=x})$. Consider the pairs $(g,x)$ for which $g$ fixes $x$. Counting first by $g$ or first by $x$ gives
$ sum_(g in G) abs(Fix(g))=sum_(x in X) abs(G_x). $
On an orbit $O$, each stabilizer has size $abs(G)/abs(O)$. There are $abs(O)$ points contributing this value. Thus every orbit contributes exactly $abs(G)$ to the sum on the right.

#block(breakable: false)[
#idea[Burnside's lemma][
  The number of orbits is the average number of fixed points of a group element,
  $ ("number of orbits")=1/abs(G) sum_(g in G) abs(Fix(g)). $
  A highly symmetric configuration appears in fewer different positions but is counted by more symmetries. The double count balances these two effects.
]
]

== When is a coloring fixed?

Let $X$ now be the set of colorings of a set of positions. Moving the beads by $g$ puts the old color of position $g^(-1)(i)$ at position $i$. This defines an action because moving by $h$ and then $g$ transports each bead to the position named by $g h$. To remain unchanged, a coloring must be constant along every cycle of the permutation of positions. With $c$ cycles and $q$ available colors, there are $q^c$ fixed colorings if usage is unrestricted.

#plate[
  #image("../art/group-theory-braceletaxes.svg", alt: "A two-step turn makes two triples. A reflection through vertices makes two singletons and two pairs. A reflection through opposite edge midpoints makes three pairs.", width: 96%)
][Matching letters must have matching colors. Different letters may also share a color. These moves leave two, four and three independent color choices respectively.]

#worked[Count two-color bracelets of length six][
  The identity has six cycles. A one-step turn or its inverse has one cycle. A two-step turn or its inverse has two cycles of length three, and the half turn has three pairs. The six rotations thus contribute
  $ 2^6+2 dot 2^1+2 dot 2^2+2^3=84. $
  Among the six reflections, three fix two individual positions and interchange two pairs, while three interchange three pairs. They contribute $3 dot 2^4+3 dot 2^3=72$. The number of bracelets is $(84+72)/12=13$.

  If turning the ring over were forbidden, the acting group would have only the six rotations. In that case we would get $84/6=14$ distinct patterns.
]

== Prescribe the color counts

Return to exactly three red beads. We still count the colorings fixed by each move, now choosing cycles whose lengths add to three. Under a half turn every cycle has length two, so the required odd sum is impossible. A two-step rotation has two cycles of length three and we choose one of them. A reflection through vertices has two singletons and two pairs. We must choose one singleton and one pair, giving four ways.

#plate[
  #table(columns: (1.65fr,0.7fr,1fr),
    [Kind of motion], [Count], [Fixed per move],
    [Identity], [1], [20],
    [Turn by one or five], [2], [0],
    [Turn by two or four], [2], [2],
    [Half turn], [1], [0],
    [Vertex reflection], [3], [4],
    [Edge reflection], [3], [0],
  )
][The identity permits any three of six positions to be red. Only two other types of move can preserve this color count.]

The average is $(20+2 dot 2+3 dot 4)/12=3$. Thus the three pictured bracelets exhaust the possibilities, since their different run counts already prove they are inequivalent.

For larger examples, give a cycle of length $l$ the polynomial $1+t^l$. The constant term chooses green and $t^l$ chooses red on that cycle. Multiplying over all cycles and taking the coefficient of $t^k$ counts fixed colorings with exactly $k$ red positions. This is simply the distributive law, with exponents keeping the running total.

== A ring of any length

Label $n>=3$ positions by $ZZ\/n ZZ$. Rotation by $j$ steps takes $x$ to $x+j$. Each circuit has length $n/gcd(n,j)$ by the order formula from Lesson 5. Thus there are $gcd(n,j)$ cycles, including $n$ cycles at $j=0$. For unrestricted $q$ colors the rotation average becomes
$ 1/n sum_(j=0)^(n-1) q^(gcd(n,j)). $

If reflections count too, their position maps have form $x mapsto a-x$ for $a$ modulo $n$. Each squares to the identity. Its fixed positions solve $2x equiv a$ modulo $n$. For odd $n$ there is one solution because two is coprime to $n$. For even $n$ an odd $a$ gives none, while an even $a$ gives exactly two solutions half a turn apart. Every nonfixed position is in a pair. Thus a reflection with $b$ fixed positions has $b+(n-b)/2$ cycles in all. This arithmetic description recovers both kinds of axis for the hexagon.

#practice[
+ Find the average number of fixed corners over all eight symmetries of a square. Relate the result to the orbit count.
+ Count colorings of the four corners of a square with two colors, up to rotations alone and then up to all eight symmetries.
+ Give a formula in $q$ for the number of six-bead bracelets with $q$ available colors and no usage restrictions.
+ With exactly three red and three green beads, count the patterns up to rotations alone. Identify which of the three pictured types splits into two when reflections are removed.
+ A permutation of eight positions has cycle lengths $1,1,2,4$. Use a polynomial to count its fixed two-colorings with four red positions.
+ Prove that a finite group acting transitively on a finite set of size greater than one contains some element with no fixed points.
][
+ The identity fixes four corners, two reflections through diagonals each fix two, and all remaining moves fix none. The average is $(4+2 dot 2)/8=1$, agreeing with transitivity on the corners.
+ Rotations contribute $2^4+2 dot 2+2^2=24$, giving six rotation orbits. Two vertex reflections each have three cycles and two edge reflections each have two. Including them gives $(24+2 dot 8+2 dot 4)/8=6$ orbits.
+ The rotations give $q^6+2q+2q^2+q^3$. Vertex and edge reflections give $3q^4+3q^3$. Divide their sum by twelve to obtain $(q^6+3q^4+4q^3+2q^2+2q)/12$.
+ The first four rows of the table give $(20+4)/6=4$. A single run of three red beads stays in one rotation orbit, as does the alternating pattern. The two-run type splits. For example, starting at the first of the two adjacent red beads, the next gap before the isolated red has length one or two. Reflection interchanges those choices and rotation preserves them.
+ The polynomial is $(1+t)^2(1+t^2)(1+t^4)$. Degree four comes from choosing just the four-cycle or both singletons with the two-cycle. The coefficient is two.
+ A transitive action has one orbit, so the average fixed-point count is one. The identity fixes more than one point. If every element fixed at least one point the average would exceed one. Thus some element fixes none.
]

= Sylow subgroups

Lagrange's theorem tells us that a subgroup size must divide the group size. Lesson 13 showed the failure of a general converse in $A_4$. A more precise converse holds for powers of a single prime. Its proof uses two actions on carefully chosen sets.

== Look for a small orbit

In the additive group $ZZ\/6 ZZ$, translate unordered pairs of positions by the same amount. The distance around the circle distinguishes three orbits.

#plate[
  #image("../art/group-theory-sylow.svg", alt: "Pairs containing zero are grouped by circular distance. A second mark at 1 or 2 gives six translates, while a second mark at 3 gives three translates.", width: 94%)
][The first two pair types have six translates each. Opposite pairs have only three because a translation by three preserves each opposite pair as a set.]

There are 15 pairs, an odd number. Some orbit must therefore be odd in size. For the three-point orbit the stabilizer has order $6/3=2$, the full power of two dividing six. We will obtain a large prime-power subgroup as a stabilizer in just this way.

#idea[Sylow's theorems][
  Write $abs(G)=p^a m$ for a prime $p$ with $a>=1$ and $p$ not dividing $m$. A subgroup of order $p^a$ is called a *Sylow $p$-subgroup*. Such subgroups exist. Every $p$-subgroup is contained in one, and all Sylow $p$-subgroups are conjugate. Their number $n_p$ divides $m$ and is congruent to one modulo $p$.
]

== Existence by translating subsets

Let $X$ consist of all subsets of $G$ of size $p^a$. We claim $abs(X)=binom(p^a m,p^a)$ is congruent to $m$ modulo $p$. To check this, compare coefficients of integer polynomials modulo $p$.

#block(breakable: false)[
Every intermediate coefficient of $(1+t)^p$ is divisible by $p$ since for $1<=j<p$,
$ j binom(p,j)=p binom(p-1,j-1) $
and $j$ is coprime to $p$.
]
Therefore $(1+t)^p$ and $1+t^p$ have congruent coefficients. Taking powers and repeating this fact gives
$ (1+t)^(p^a m) equiv (1+t^(p^a))^m quad ("mod " p). $
The coefficient of $t^(p^a)$ on the right is $m$, proving the claim. The congruence is preserved under products because each new coefficient is a sum of products of earlier ones.

Let $G$ act on $X$ by left multiplication of every element in a subset. Since $abs(X)$ is not divisible by $p$, some orbit $O$ has size indivisible by $p$. Choose $S in O$ and let $H$ be its stabilizer. Orbit-stabilizer gives $abs(G)=abs(O)abs(H)$, so $p^a ∣ abs(H)$.

Choose a single $s in S$. The map $h mapsto h s$ sends $H$ injectively into $S$ because each $h$ stabilizes the whole subset and right cancellation holds. Thus $abs(H)<=abs(S)=p^a$. Both bounds force $abs(H)=p^a$.

#worked[Cauchy's theorem follows][
  If $p$ divides $abs(G)$, choose any nonidentity element $x$ of the Sylow subgroup just found. Its order is $p^b$ for $b>=1$ by Lagrange. Then $x^(p^(b-1))$ has order $p$. Thus every prime divisor of a finite group's order occurs as an element order.
]

== Containment and conjugacy by acting on cosets

A finite $p$-group acting on a finite set has orbit sizes that are powers of $p$. Therefore the number of singleton orbits is congruent to the size of the set modulo $p$. In particular, if the set size is not divisible by $p$, some point is fixed by the entire acting group.

Fix a Sylow subgroup $P$ and let any $p$-subgroup $Q$ act by left multiplication on the $m$ left cosets of $P$. Some coset $g P$ is fixed. For every $q in Q$ this gives
$ q g P=g P quad => quad g^(-1)q g in P. $
Thus $Q<=g P g^(-1)$, proving containment. If $Q$ is also Sylow, the two sides have the same order, so $Q=g P g^(-1)$. This proves conjugacy.

== Count the Sylow subgroups

Act by conjugation on the set of all Sylow $p$-subgroups. There is one orbit. The stabilizer of $P$ is its *normalizer*
$ N_G (P)=lr({g in G ∣ g P g^(-1)=P}). $
It contains $P$. Orbit-stabilizer gives $n_p=[G:N_G (P)]$, which divides $[G:P]=m$ by multiplicativity of index. In particular $P$ is normal in $G$ exactly when it is the unique Sylow $p$-subgroup.

Now restrict the conjugation action to $P$ itself. It fixes $P$. If it fixes a second Sylow subgroup $Q$, then $P<=N_G (Q)$. Inside this normalizer, $Q$ is normal, so $P Q$ is a subgroup. Its size is $frac(abs(P)abs(Q),abs(P inter Q))$, a power of $p$. It contains $P$ and cannot have larger order than $p^a$ by Lagrange. Thus $P Q=P$ and $Q=P$. We have exactly one fixed point. All remaining orbit sizes are divisible by $p$, yielding $n_p equiv 1$ modulo $p$.

#block(breakable: false)[
== Smaller prime powers
For each $0<=k<=a$ there is also a subgroup of order $p^k$. Work inside a Sylow subgroup $P$ and induct on $a$. The trivial subgroup covers $k=0$, including the base case $a=0$. For $k>=1$, the center of $P$ has order divisible by $p$ by Lesson 13. Cauchy's theorem gives a central subgroup $Z$ of order $p$. By induction $P\/Z$ has a subgroup of order $p^(k-1)$. Its preimage in $P$ consists of $p^(k-1)$ cosets of size $p$, giving the required subgroup.
]

#worked[A group of order 45][
  A Sylow three-subgroup has order nine. Its count divides five and is one modulo three. Of one and five, only one qualifies. A Sylow five-subgroup has count dividing nine and congruent to one modulo five, again only one. Both subgroups are normal and have coprime sizes. Their product has size 45, so Lesson 10 gives a direct product. Since order-nine groups are abelian, every group of order 45 is abelian.
]

#practice[
+ Find the Sylow subgroup orders and counts in $S_3$ directly. Check the divisibility and congruence rules.
+ Prove every group of order 35 is cyclic.
+ Let $G$ have order 18. Prove it has a normal subgroup of order nine and at least one involution. Must its subgroup of order two be unique?
+ In $A_4$ count the Sylow three-subgroups by counting three-cycles. Find its unique Sylow two-subgroup explicitly.
+ Prove that a group of order 30 has a normal Sylow three-subgroup or a normal Sylow five-subgroup. Count elements if both counts exceed one.
+ Show that a normal $p$-subgroup of a finite group lies in every Sylow $p$-subgroup.
][
+ The three transpositions each generate a subgroup of order two, giving $n_2=3$. The two three-cycles generate the same subgroup of order three, giving $n_3=1$. These counts divide three and two respectively, and give residues one modulo the corresponding primes.
+ The count $n_7$ divides five and is one modulo seven, giving one. The count $n_5$ divides seven and is one modulo five, also one. Both subgroups are normal and intersect trivially. Their product has size 35, so it is a direct product of cyclic groups of coprime orders, hence cyclic.
+ The count $n_3$ divides two and equals one modulo three, so it is one. Cauchy's theorem gives an element of order two. Uniqueness can fail. The symmetries of a regular nine-gon form a group of order 18 and its nine different reflections generate nine different order-two subgroups.
+ Each order-three subgroup contains two three-cycles and distinct ones have trivial intersection. The eight three-cycles give four Sylow three-subgroups. The identity and the three double transpositions form a subgroup of order four since each nonidentity member squares to the identity and any two distinct nonidentity members multiply to the third. Conjugation preserves cycle type, so this subgroup is normal and hence unique.
+ If $n_3>1$, the possibilities from dividing ten and being one modulo three force $n_3=10$. If $n_5>1$, dividing six and being one modulo five force $n_5=6$. Distinct prime-order subgroups intersect only at the identity. These subgroups would supply $10 dot 2+6 dot 4=44$ distinct nonidentity elements, impossible.
+ By containment the normal subgroup $N$ lies in one Sylow subgroup $P$. Any other is $g P g^(-1)$ and contains $g N g^(-1)=N$. This proves the claim.
]

= When one factor moves the other

Every symmetry of a regular pentagon is uniquely $r^a s^b$, with $r$ a one-step rotation and $s$ a reflection through a vertex. There are five choices of $a$ and two of $b$. A direct product of the two cyclic groups would be cyclic of order ten. The pentagon group is nonabelian. How does the extra interaction appear in multiplication?

#plate[
  #image("../art/group-theory-action.svg", alt: "On a pentagon numbered 0 to 4 clockwise, reflection through vertex 0 changes the clockwise arrows for adding 1 into counterclockwise arrows for subtracting 1.", width: 96%)
][The reflection sends vertex $i$ to $-i$ modulo five. After applying the reflection, the conjugated one-step turn goes the other way.]

As in the square, $s r s^(-1)=r^(-1)$. Thus
$ (r^a s^b)(r^c s^d)=r^(a+(-1)^b c)s^(b+d). $
The left flip count decides how to read the next rotation. We reduce the rotation exponent modulo five and the flip count modulo two. In particular $(r^2 s)(r^3)=r^(-1)s$, whereas $(r^3)(r^2 s)=s$.

== An internal semidirect product

Let $N$ be normal in $G$, let $H$ be a subgroup, and suppose $G=N H$ and $N inter H=lr({e})$. Every $g$ has a *unique* expression $n h$. Indeed $n h=n' h'$ implies $(n')^(-1)n=h' h^(-1)$ belongs to the trivial intersection. Multiplying two such expressions gives
$ (n h)(m k)=n(h m h^(-1))h k. $
The parenthesized term lies in $N$ by normality. The two factors interact through conjugation. This is an internal *semidirect product* of $N$ by $H$.

#block(breakable: false)[
For each $h in H$ the map $theta(h):N -> N$ sending $m$ to $h m h^(-1)$ is an automorphism with inverse given by conjugation by $h^(-1)$. Moreover,
$ theta(h k)(m)=theta(h)(theta(k)(m)). $
Thus $theta:H -> Aut(N)$ is a homomorphism. If every $theta(h)$ is the identity, the multiplication law reduces to that of a direct product.
]

== Build a group from an action by automorphisms

Start instead with two groups $N,H$ and a homomorphism $theta:H -> Aut(N)$. On the set of pairs define
$ (n,h)(m,k)=(n theta(h)(m),h k). $
Call this group $N ⋊_theta H$. The first coordinate of a three-factor product with last factor $(l,j)$ must agree for either association. Grouping from the left gives
$ n theta(h)(m) theta(h k)(l), $
while grouping from the right gives
$ n theta(h)(m theta(k)(l)). $
These expressions agree because $theta(h)$ preserves multiplication and $theta(h k)=theta(h) compose theta(k)$. The second coordinates agree by associativity in $H$. The identity is $(e_N,e_H)$ and
$ (n,h)^(-1)=(theta(h^(-1))(n^(-1)),h^(-1)). $
Substitution on either side cancels $h$ and its inverse and leaves the two inverse factors in $N$.

The map $(n,h) mapsto h$ is a homomorphism. Its kernel is the copy of $N$ in the first coordinate, proving normality. The second coordinate copy of $H$ intersects this kernel trivially and every pair factors as $(n,e_H)(e_N,h)$. Thus the external construction reproduces the internal one.

#worked[Translations and changes of scale][
  Consider the functions $f_(b,a)(x)=a x+b$ on $RR$ with $a>0$. The pair lists the translation first. To evaluate the function, scale by $a$ and then add $b$. Composition gives
  $ f_(b,a) compose f_(d,c)=f_(b+a d,a c). $
  This is a semidirect product of the additive reals by the positive multiplicative reals. A scale $a$ acts on a translation $d$ by multiplying it by $a$. For instance doubling after shifting by three adds six to the doubled input, whereas shifting after doubling adds only three.
]

#block(breakable: false)[
== A normal subgroup may lack a complement

In $ZZ\/4 ZZ$ the subgroup $N=lr({[0],[2]})$ and the quotient both have order two. To realize the group as a semidirect product with this $N$, we would need an order-two subgroup $H$ meeting $N$ trivially. But $[2]$ is the only element of order two. Thus no such complement exists. Knowing a normal subgroup and its quotient does not always reconstruct the original multiplication.
]

#practice[
+ In the pentagon group simplify $(r^4 s)(r^2 s)(r^3)$ and find the inverse of $r^4 s$.
+ Show that the pair product for the pentagon is a semidirect product of $C_5$ by $C_2$. Describe the automorphism assigned to each member of $C_2$.
+ In the affine example compute the inverse of $f_(3,2)$ and conjugate the translation $x mapsto x+4$ by $f_(3,2)$.
+ Let $N=ZZ\/7 ZZ$ and $H=ZZ\/3 ZZ$. Check that sending the class of one in $H$ to doubling in $N$ defines an action by automorphisms. Compute $(3,1)(5,2)$ and its reverse in the resulting semidirect product.
+ If $G=N H$ is an internal semidirect product, show the quotient projection $G -> G\/N$ restricts to an isomorphism on $H$.
+ Suppose $N$ is abelian. Show that inversion is an automorphism of $N$, and use it to form an action of $C_2$. Prove every pair outside the copy of $N$ in this semidirect product is an involution.
][
+ The first two factors give $r^(4-2)s^2=r^2$. Multiplying by $r^3$ gives $r^5=e$. Also $(r^4 s)^2=r^(4-4)=e$, so the reflection is its own inverse.
+ Use additive exponents. The zero class acts by $c mapsto c$ and the class of one by $c mapsto -c$. Negation preserves addition and squares to the identity. Substituting into the pair law gives $(a,b)(c,d)=(a+(-1)^b c,b+d)$ with the two specified moduli.
+ The inverse is $x mapsto (x-3)/2$, so the pair is $(-3/2,1/2)$. First apply this inverse, then add four, then apply $x mapsto 2x+3$. The result is $x+8$, showing the scale's effect on a translation.
+ Doubling preserves addition modulo seven, with inverse multiplication by four. Its cube is the identity since $2^3 equiv 1$ modulo seven. #box[Thus it defines the action.] The forward product is $(3+2 dot 5,1+2)=(6,0)$ after reduction. The reverse is $(5+4 dot 3,2+1)=(3,0)$.
+ Every coset represented by $n h$ equals $h N$ because $N$ is normal. Thus the restriction is onto. Its kernel is $H inter N=lr({e})$, proving injectivity. It inherits the product rule from the projection.
+ The inverse of $a b$ is $b^(-1)a^(-1)=a^(-1)b^(-1)$ by commutativity. Inversion is bijective and squares to the identity, so the nonidentity element $s$ of $C_2$ can act by inversion. Every outside pair $(n,s)$ then squares to $(n n^(-1),e)$ and is itself nonidentity.
]

= Orders with two distinct primes

Two groups of order six have appeared repeatedly. One is the rotations of a hexagon, $C_6$. The other is $S_3$, also the full symmetry group of an equilateral triangle. We can distinguish them by the orders of their elements. Can we prove that these are the only possibilities?

#plate[
  #image("../art/group-theory-small.svg", alt: "Between the whole group and the identity, the cyclic group of order six has normal subgroups of orders two and three. The symmetric group on three letters has just one, of order three.", width: 91%)
][The diagrams show only normal subgroups. In $S_3$ there are three different order-two subgroups, permuted among themselves by conjugation.]

Take distinct primes $p<q$ and suppose $abs(G)=p q$. A Sylow $q$-subgroup has count dividing $p$ and congruent to one modulo $q$. The only choice is one. Thus $G$ contains a normal cyclic subgroup $N=⟨a⟩$ of order $q$. Choose a subgroup $H=⟨b⟩$ of order $p$. The intersection is trivial since its size divides both primes. Hence $N H$ has size $p q$ and is all of $G$.

By Lesson 16 the multiplication is determined by how $b$ conjugates $a$. For some nonzero residue $c$ modulo $q$ we have
$ b a b^(-1)=a^c. $
Conjugation by $b^j$ then sends $a$ to $a^(c^j)$. In particular $b^p=e$ implies $c^p equiv 1$ modulo $q$.

== When can a nontrivial action exist?

The group $Aut(C_q)$ has $q-1$ elements because a generator can be sent to any nonidentity element. The homomorphism $H -> Aut(C_q)$ giving the action has image order dividing both $p$ and $q-1$. If $p$ does not divide $q-1$, the image is trivial. We obtain a direct product $C_q times C_p$, cyclic of order $p q$.

If $p ∣ q-1$, Cauchy's theorem gives an automorphism of order $p$. Send the generator of $C_p$ to this automorphism and form the semidirect product. Its multiplication is noncommutative since conjugation changes $a$. We now have at least two groups, the cyclic one and this one. To finish the classification we must compare all nontrivial choices of action.

== Why the choice of action gives just one more group

Write an automorphism of $C_q$ as $a mapsto a^c$ with $c$ nonzero modulo $q$. Composition multiplies the exponents. Suppose the automorphism has order $p$. Then the $p$ distinct residues
$ 1,c,c^2,dots,c^(p-1) $
all solve $t^p equiv 1$ modulo $q$. We claim these are the only solutions.

#worked[A root bound modulo a prime][
  A nonzero polynomial of degree $d$ modulo a prime $q$ has at most $d$ distinct roots modulo $q$. For a nonzero constant there are none. If $u$ is a root of a polynomial $F$ of positive degree, expand $F(t)-F(u)$ using
  $ t^k-u^k=(t-u)(t^(k-1)+t^(k-2)u+dots+u^(k-1)). $
  For $k=1$ the second factor is one. This gives $F(t)=(t-u)R(t)$ modulo $q$, where $R$ has degree $d-1$ since the leading coefficient survives. For another root $v$, the nonzero residue $v-u$ is coprime to $q$ and cancels from $(v-u)R(v) equiv 0$. Thus every remaining root belongs to $R$. Induction proves the bound.
]

Apply this result to $t^p-1$. Every other nontrivial choice $c'$ must be $c^j$ for some $1<=j<p$. But $b^j$ is also a generator of $H$, and it has exactly the action encoded by $c^j$. Changing this generator does not change the abstract group.

To verify this last step explicitly, name the second group's generators $a',b'$ with action $c^j$. Send $(a')^i (b')^k$ to $a^i b^(j k)$. These expressions are unique, and multiplication by $j$ permutes exponents modulo $p$. The map is bijective. On both sides moving the second generator past a power of the first multiplies the exponent by $c^j$, so the map preserves products.

#block(breakable: false)[
#idea[Classification for $p q$][
  For primes $p<q$, there is only the cyclic group of order $p q$ if $p$ does not divide $q-1$. If $p ∣ q-1$ there is exactly one additional isomorphism type, a nonabelian semidirect product. Together with the order-$p^2$ result this covers all products of two primes.
]
]

#worked[Return to order six][
  Here $p=2$, $q=3$. Inversion of $C_3$ has order two, so the nonabelian group consists of one rotation generator of order three and one flip inverting it. The action of an equilateral triangle's symmetries on its three corners is faithful and has six elements. Its image in $S_3$ has size six and is all of $S_3$. Thus the two known groups exhaust the list.
]

#practice[
+ Classify the groups of orders 15, 21, 25 and 26 up to isomorphism. Explain why the argument changes for 25.
+ In the nonabelian group of order 21 take $a$ of order seven and $b$ of order three with $b a b^(-1)=a^2$. Compute $(a^3 b)(a^4 b^2)$.
+ For the same group prove every element outside $⟨a⟩$ has order three. How many Sylow three-subgroups are there?
+ For distinct primes $p<q$ prove the nonabelian group of order $p q$, when it exists, has trivial center.
+ Show that for an odd prime $q$ the nonabelian group of order $2q$ is the dihedral group $D_q$.
+ Give a degree-two polynomial with more than two roots modulo eight. Identify exactly where the prime-modulus proof breaks.
][
+ For 15, three does not divide four, so only $C_15$ occurs. For 21, three divides six, giving $C_21$ and the nontrivial product $C_7 ⋊ C_3$. For 25 the primes coincide, so Lesson 13 gives $C_25$ and $C_5 times C_5$. For 26, two divides twelve, giving $C_26$ and $D_13$ since a reflection inverts the rotation generator.
+ Move $b$ past $a^4$ to obtain $a^3 a^8 b^3=a^11=a^4$ after reduction modulo seven.
+ For $j=1,2$ the cube of $a^i b^j$ is $a^(i(1+2^j+2^(2j)))b^(3j)$. The coefficient sum is seven or 21, divisible by seven in each case. These 14 nonidentity elements thus have order three. Each order-three subgroup contains two of them and they belong to unique such subgroups. There are seven.
+ The center size divides $p q$. If it equals $p$ or $q$ the quotient by the center has prime order and is cyclic, forcing $G$ abelian. If the center is all of $G$ the same contradiction is immediate. The only remaining size is one.
+ Since $q$ is odd, two divides $q-1$. The regular $q$-gon has $2q$ symmetries, with a reflection conjugating a rotation to its distinct inverse. It is nonabelian, and the classification proves uniqueness of this type.
+ The polynomial $t^2-1$ has roots $1,3,5,7$ modulo eight. For example at three the factors $3-1=2$ and $3+1=4$ have product zero modulo eight even though each residue is nonzero. A nonzero factor need not be coprime to eight, so cancellation fails.
]

= Generators and relations

Imagine receiving instructions for two reversible moves $a,b$. Each may be repeated or undone. A machine is still being designed, and we do not yet know whether a sequence like $a b a^(-1)b^(-1)$ restores its state. Can we describe the group in which only the cancellations forced by the group laws are allowed?

== Words with formal inverses

Use letters $a,b,A,B$ where capitals stand for the inverse letters. A *word* is any finite string of letters, including the empty string. Declare two words equivalent if one can be changed into the other by inserting or deleting adjacent inverse pairs, any number of times. The pairs are $a A,A a,b B,B b$.

Concatenation respects equivalence since each allowed edit inside a word is still allowed inside a longer word. Therefore concatenating representatives defines a product of equivalence classes. Concatenation is associative, the empty word gives an identity, and reversing a word while inverting each letter gives the inverse class. The result is the *free group* on $a,b$, written $F(a,b)$.

#plate[
  #image("../art/group-theory-tree.svg", alt: "The empty word has four neighbors a, b, A, B. Each of those has three children obtained by appending any letter except the inverse of its last letter.", width: 90%)
][Reduced words of lengths zero, one and two. At each word a letter either moves back toward the empty word by cancellation or gives a longer reduced word.]

== Why the reduced word is unique

A word is *reduced* if it contains no adjacent inverse pair. Scan from left to right keeping a reduced list. If the next letter is the inverse of the last retained letter, delete that last letter. Otherwise append the next letter. At all stages the retained list is equivalent to the prefix already scanned.

Inserting a letter followed by its inverse anywhere in the input leaves the final result unchanged. To see this, inspect the list just before those two letters. If the first is appended, the second cancels it. If the first cancels the last retained letter, the second restores that letter. In this second case the new last letter exposed by deletion cannot cancel the restoration, because the original list was reduced. The rest of the scan is therefore identical.

Every elementary edit preserves the output of this procedure. A reduced word is unchanged by scanning it. Consequently equivalent reduced words must be identical, and every equivalence class has exactly one reduced representative.

#worked[Evaluate a word in another group][
  Choose any $x,y$ in a group $G$. Replace $a,b$ by $x,y$ and the capitals by the corresponding inverses. The value of the product is unchanged by all elementary edits. We therefore have a homomorphism $F(a,b) -> G$, uniquely determined by the chosen images of $a,b$. In particular the reduced word $a b A B$ is nonidentity in the free group, yet it maps to the identity whenever $x,y$ commute.
]

== Impose additional relations

Suppose a device must satisfy $a^4=e$, $b^2=e$ and $b a b^(-1)=a^(-1)$. The last equation can be written $b a b^(-1)a=e$, so each requirement specifies a word that must become the identity. Let $R$ be the set of such words. Every homomorphism satisfying these requirements must have a kernel containing $R$. Since kernels are normal, it must also kill every conjugate of each member and all their products and inverses.

The *normal closure* of $R$ is the smallest normal subgroup containing it. It exists as the intersection of all normal subgroups containing $R$. Equivalently it is generated by all conjugates of the words in $R$, since conjugating this list just permutes the list. Quotient the free group by this normal closure. The resulting group is described by a *presentation*, listing its generators and defining relations,
$ ⟨a,b ∣ a^4=e, b^2=e, b a b^(-1)=a^(-1)⟩. $

Any choice of elements in another group satisfying the written relations gives a unique homomorphism out of the presented group. The evaluation from the free group kills the normal closure and therefore factors through the quotient by Lesson 8. If the chosen elements generate the target, the resulting map is surjective.

#worked[Prove that the presentation gives exactly the square group][
  Inside the presented group move $b$ past $a$ using $b a=a^(-1)b$. Replace inverse letters using $a^4=b^2=e$. Every word reduces to $a^i b^j$ with $0<=i<4$, $0<=j<2$. Thus there are at most eight elements.

  The actual square motions $r,s$ satisfy all relations and generate $D_4$. The presentation therefore maps onto an eight-element group. It must have at least eight elements as well. The surjection is bijective and proves the presentation describes $D_4$.
]

The two bounds play different roles. A normal form supplies an upper bound until we have shown that its words are distinct. A concrete group satisfying the relations supplies a lower bound when its chosen elements generate it. For example the trivial group also satisfies every equation in the square presentation. It gives a much weaker lower bound.

#practice[
+ Reduce the word $a b B a A b A B$ by the scan and find the reduced word for its inverse.
+ How many reduced words of length $n>=1$ lie in $F(a,b)$? Explain why these represent distinct group elements.
+ Identify $⟨a ∣ a^m=e⟩$ for positive $m$ by giving an upper bound and a matching concrete group.
+ Show that $⟨a,b ∣ a^2=e,b^2=e,a b=b a⟩$ describes the Klein four-group.
+ Prove $⟨a,b ∣ a^2=e,b^2=e,(a b)^3=e⟩ ≅ S_3$. Try $r=a b,s=a$.
+ Show that $⟨a,b ∣ a^2=e,b^2=e⟩$ is infinite using two reflections of the integer line.
][
+ Delete $b B$ and then the neighboring $a A$ to obtain $a b A B$. No inverse pair remains. Reversing and inverting gives $b a B A$, again reduced.
+ There are four choices for the first letter and three for every later letter, since only the inverse of the preceding letter is excluded. The number is $4 dot 3^(n-1)$. Uniqueness of reduced representatives prevents any two of these words from naming the same element.
+ Every word reduces to $a^i$ for $0<=i<m$, giving at most $m$ elements. Sending $a$ to $[1]$ in $ZZ\/m ZZ$ satisfies the relation and generates all $m$ elements. The two groups are isomorphic.
+ Commute all $a$ letters to the left and reduce exponents modulo two. At most four words remain. Assign $a=(1,0),b=(0,1)$ in $C_2 times C_2$. They satisfy the relations and generate all four elements, proving the isomorphism.
+ We have $r^3=e$, $s^2=e$, $s r s=a(a b)a=b a=r^(-1)$, and $b=s r$. Therefore every word reduces to $r^i s^j$ with three choices of $i$ and two of $j$. Conversely the transpositions $(1,2),(2,3)$ satisfy the given equations and generate $S_3$ by Lesson 4. Six is both an upper and lower bound.
+ On $ZZ$ let $a(x)=-x$ and $b(x)=1-x$. Each is an involution. Their product $a b$ sends $x$ to $x-1$, whose powers give infinitely many translations. The relations therefore give a homomorphism with infinite image, forcing the presented group to be infinite.
]

= Measuring failure to commute

Suppose a device records a sequence of square motions by adding a number for each move. Since addition commutes, this record cannot distinguish $r s$ from $s r$. Which distinctions must disappear under *every* homomorphism from $D_4$ to an abelian group?

== Commutators

For elements $x,y$ define their *commutator* in this book by
$ [x,y]=x y x^(-1)y^(-1). $
It is the identity exactly when $x y=y x$. The subgroup generated by all commutators is the *commutator subgroup* or *derived subgroup*, written $G'$. It consists of products of commutators and their inverses. A product of several commutators need not have an obvious expression as a single commutator.

Every homomorphism preserves the commutator expression,
$ f([x,y])=[f(x),f(y)]. $
In particular every conjugation takes commutators to commutators, so $G'$ is normal. In fact every automorphism preserves $G'$ as a set. Such a subgroup is called *characteristic*. Every characteristic subgroup is normal since conjugations are automorphisms.

#idea[The largest abelian quotient][
  The quotient $G\/G'$ is abelian because the images of all commutators are identities. Conversely if $f:G -> B$ has abelian target, then $f([x,y])=e_B$, so $G'<=ker f$. By the quotient property, $f$ factors uniquely through $G\/G'$. This quotient is called the *abelianization* of $G$.
]

#worked[The record kept by a square][
  The relation $s r s^(-1)=r^(-1)$ gives $[s,r]=r^(-2)=r^2$, so $⟨r^2⟩<=D'_4$. Lesson 8 showed that the quotient by $⟨r^2⟩$ is abelian. Therefore $D'_4<=⟨r^2⟩$ as well. We have equality. The largest abelian record remembers the parity of the turn count and the parity of the flip count. A half turn is invisible to every such record.
]

== The sign is the full abelian record for permutations

The sign map has abelian target, so $S'_n<=A_n$. For three different letters, take $x=(a,b),y=(b,c)$. These are involutions. Then
$ [x,y]=(x y)^2=(a,c,b). $
Every three-cycle occurs in this form by relabeling. Since Lesson 3 showed that three-cycles generate all even permutations, $A_n<=S'_n$ for $n>=3$. Equality also holds for $n=2$ since both subgroups are trivial. Thus for $n>=2$ the abelianization of $S_n$ has order two. Every homomorphism from $S_n$ to an abelian group depends only on sign.

== Repeat the construction

Write $G^((0))=G$ and define $G^((i+1))=(G^((i)))'$ for each $i>=0$. The descending list is the *derived series*. Each subgroup is normal in the preceding one, and each consecutive quotient is abelian. A group is *solvable* if the series reaches the trivial group after finitely many steps. This definition is a structural condition on the group.

#plate[
  #image("../art/group-theory-derived.svg", alt: "The successive derived subgroups of S₄ are A₄, the Klein four-group and the trivial group. Their successive indices are two, three and four.", width: 95%)
][Each arrow leads to the derived subgroup. The numbers below the boxes give group orders. Those above the arrows give orders of the successive abelian quotients.]

#worked[Find the middle step of this series][
  We know $S'_4=A_4$. Let $V_4$ be the identity and three double transpositions, the normal subgroup of order four from Lesson 15. The quotient $A_4\/V_4$ has order three, hence is abelian, so $A'_4<=V_4$.

  For $x=(1,2,3)$ and $y=(1,2)(3,4)$ we have $x y x^(-1)=(2,3)(1,4)$. Multiplying by $y^(-1)$ gives $[x,y]=(1,3)(2,4)$. Conjugating by $x$ and $x^2$ gives the other two double transpositions. Thus $A'_4=V_4$. This subgroup is abelian since all its nonidentity elements have order two. Its next derived subgroup is trivial.
]

#block(breakable: false)[
== Combine two solvable groups in an extension

If $H<=G$ then $H'<=G'$ because the generators on the left are among those on the right. Induction gives $H^((i))<=G^((i))$ for every $i$. For a surjective homomorphism $f:G -> L$, every commutator in $L$ lifts to the commutator of two preimages. Thus $f(G')=L'$ and likewise $f(G^((i)))=L^((i))$. Subgroups and quotients of solvable groups are therefore solvable.

Conversely let $N ⊴ G$ with $N$ and $G\/N$ both solvable. If the quotient's derived series reaches the identity at step $k$, the projection formula gives $G^((k))<=N$. If $N^((j))$ is trivial then $G^((k+j))<=N^((j))$ is trivial too. This extension argument builds solvable groups by repeating simpler steps.
]

#practice[
+ Compute $[(1,2),(2,3)]$ and its reverse in $S_3$. Identify the derived series of $S_3$.
+ Prove that every homomorphism from $S_4$ to the additive group $ZZ$ is trivial using the abelianization.
+ For the dihedral group $D_n$ with $n>=3$ show that its commutator subgroup is $⟨r^2⟩$. Find the abelianization for odd and for even $n$.
+ Prove $(G times H)'=G' times H'$.
+ A group has a finite chain $G=G_0>=G_1>=dots>=G_k=lr({e})$ with each $G_(i+1)$ normal in $G_i$ and each quotient abelian. Prove $G$ is solvable without assuming each $G_i$ is normal in all of $G$.
+ Use the center theorem to prove by induction that every finite $p$-group is solvable.
][
+ The commutator is $(1,3,2)$ by the formula for two swaps. Reversing them gives its inverse $(1,2,3)$. The series goes from $S_3$ to $A_3$, a cyclic group of order three, and then to the trivial group.
+ The map factors through $S_4\/A_4$ of order two. The image of its generator would have to satisfy $2x=0$ in the integers. Only zero does, so the factor map and original map are trivial.
+ The commutator $[s,r]=r^(-2)$ generates $⟨r^2⟩$. This subgroup is normal since turns commute with it and a reflection inverts its generator. In the quotient $r$ and $r^(-1)$ have equal images, so the generating rotation and flip commute. This proves equality. For odd $n$ the subgroup is all rotations, giving quotient $C_2$. For even $n$ it has order $n/2$ and the quotient has four elements generated by two commuting involutions, giving $C_2 times C_2$.
+ A commutator of two pairs has coordinates equal to the commutators of the corresponding entries, giving containment in $G' times H'$. Using pairs with identity second coordinate realizes the generators of $G' times lr({e})$. Using identity first coordinates gives the generators of $lr({e}) times H'$. Together these generate the whole product.
+ Show $G^((i))<=G_i$ by induction. It holds at zero, and the next derived group lies in $G'_i$, which is contained in $G_(i+1)$ because the consecutive quotient is abelian. At step $k$ the trivial subgroup bounds the derived group.
+ The trivial group is solvable. Every nontrivial finite $p$-group has a nontrivial center, which is abelian and hence solvable. The quotient by the center is a smaller $p$-group, solvable by induction. The extension argument now proves the original group solvable.
]

= A nonabelian simple group

In $S_4$ the sign map gives a proper nontrivial kernel. Inside that kernel another quotient reduces the problem to the Klein four-group. Can this process always continue until only abelian pieces remain? The even permutations of five letters give a decisive example.

#idea[Simple groups][
  A nontrivial group $G$ is *simple* if its only normal subgroups are $lr({e})$ and $G$. Equivalently every homomorphism from $G$ to any group is either injective or trivial. This follows by looking at its kernel, and the converse by considering quotient projections.
]

A group of prime order is simple by Lagrange. A simple abelian group must have prime order. Indeed every subgroup would be normal, so any nonidentity element would generate the whole group. An infinite cyclic group has a proper nontrivial subgroup of even powers. A finite cyclic group of composite order has one for each proper nontrivial divisor. Only the prime orders remain.

We will show that $A_5$ is simple by finding its conjugacy classes and using two requirements on a normal subgroup. Its size must divide the group order, and it must consist of whole conjugacy classes including the identity.

== List the even permutations

The order of $A_5$ is $5! / 2=60$. A cycle of length $k$ contributes sign $(-1)^(k-1)$. The possible even types besides the identity are three-cycles, products of two disjoint swaps, and five-cycles.

#plate[
  #table(columns: (1.3fr,0.9fr,1fr),
    [Kind], [Number], [Reason],
    [Identity], [1], [All fixed],
    [Three-cycle], [20], [$binom(5,3) dot 2$],
    [Two swaps], [15], [$5 dot 3$],
    [Five-cycle], [24], [$4!$],
  )
][For two swaps, choose the fixed letter and then one of three pairings of the rest. For a five-cycle, start at one and arrange the four other letters.]

The counts sum to sixty. Conjugacy inside $S_5$ uses arbitrary relabeling, while conjugacy inside $A_5$ allows only even relabeling. A single $S_5$ class might split. To find out, compute its centralizer inside $A_5$.

== Intersect a centralizer with the even permutations

For a three-cycle, a commuting permutation must preserve its three moving letters and its two fixed letters. On the moving letters the image of one determines the others because it must commute with the cycle. Thus there are three choices there and two choices on the fixed letters. Among these six permutations exactly three are even. The orbit in $A_5$ therefore has $60/3=20$ members, accounting for all three-cycles.

For a double transposition $x=(1,2)(3,4)$, its $S_5$ class has size fifteen, so its $S_5$ centralizer has order $120/15=8$. The odd permutation $(1,2)$ commutes with $x$. Multiplying by it pairs the even and odd centralizer elements. Thus the centralizer in $A_5$ has order four and the class has size $60/4=15$.

#worked[Why the five-cycles split][
  Take $g=(1,2,3,4,5)$. If $h$ commutes with $g$, knowing $h(1)$ determines $h(g^i (1))=g^i (h(1))$ for every $i$. Every letter occurs once as $g^i (1)$ for $0<=i<5$. The five possibilities are precisely the five powers of $g$. All are even.

  Therefore $abs(C_(A_5) (g))=5$ and the orbit has size $60/5=12$. The same calculation holds for any five-cycle, so the 24 five-cycles split into two classes of twelve.
]

#plate[
  #image("../art/group-theory-fivecycles.svg", alt: "For the cycle g advancing one step on five letters, g and its fourth power form one conjugate pair in A₅. Its second and third powers form the other pair.", width: 96%)
][Among the powers of $g$, the outer two cycles are conjugate in $A_5$ and the inner two are conjugate. The two colors represent different classes.]

To verify the split pictured, the relabeling $(2,5)(3,4)$ fixes one and reverses the direction of $g$, conjugating it to $g^4$. It also takes $g^2$ to $g^3$. A relabeling taking $g$ to $g^2$ and fixing one sends the list $(1,2,3,4,5)$ to $(1,3,5,2,4)$. This is the odd four-cycle $(2,3,5,4)$. Any other such conjugating permutation differs by a member of the centralizer of $g$, all of which are even. Thus no even relabeling takes $g$ to $g^2$.

== Test possible normal subgroup sizes

A normal subgroup must include the identity class of size one. It can then include some of the classes of sizes $12,12,15,20$. The possible totals, listed without repetitions, are
$ 1,13,16,21,25,28,33,36,40,45,48,60. $
To check the list, start with $1,13,25$ according to how many twelve-element classes are chosen. Add zero, fifteen, twenty or thirty-five. Of all these sizes only one and sixty divide sixty. This proves $A_5$ is simple.

It is nonabelian, since for instance $(1,2,3)$ and $(3,4,5)$ act in different orders on the letter three. Its commutator subgroup is therefore nontrivial. Being normal, it must be all of $A_5$. The derived series never decreases. Hence $A_5$ is not solvable, and neither is any group containing a copy of it.

#practice[
+ Find a proper nontrivial subgroup of $A_5$ and show directly that it fails to be normal.
+ Give the sizes of the centralizers in $A_5$ of the identity, a three-cycle, a double transposition and a five-cycle. Check the total number of elements using orbit sizes.
+ Prove every homomorphism $A_5 -> S_4$ is trivial. What does this say about actions of $A_5$ on a set of four points?
+ Show $A_5$ has no subgroups of index two, three or four. Find one of index five.
+ Determine the numbers of Sylow subgroups for each prime dividing 60 in $A_5$.
+ Show $S_n$ is not solvable for any $n>=5$. Describe an explicit copy of the obstruction.
][
+ The three-cycle $(1,2,3)$ generates an order-three subgroup. Conjugation by the even permutation $(3,4,5)$ sends it to $(1,2,4)$, outside the subgroup. This witnesses failure of normality.
+ The sizes are $60,3,4,5$ respectively. Their corresponding orbit sizes are $1,20,15,12$. There are two five-cycle classes, so the sum is $1+20+15+12+12=60$.
+ Simplicity makes a nontrivial homomorphism injective. An injection of 60 elements into 24 is impossible. Thus every such action, represented by a homomorphism to $S_4$, fixes all four points.
+ A subgroup of index $k$ gives a transitive action on $k$ cosets. For $2<=k<=4$ the map into $S_k$ would be nontrivial and hence injective, impossible by size. The stabilizer of one letter has index five since three-cycles can send that letter to any chosen destination.
+ Each subgroup of order three contributes two three-cycles, giving ten such subgroups. Each subgroup of order five contributes four five-cycles, giving six. For order four, fixing one letter allows the identity and the three double swaps on the remaining letters. These form a subgroup as in $A_4$. Conjugating gives five such subgroups, one for each fixed letter. Every Sylow two-subgroup is among these by conjugacy. Thus the counts for $2,3,5$ are $5,10,6$.
+ Use the even permutations of the first five letters fixing all others. Their group is isomorphic to $A_5$ because restriction and extension by fixed points are inverse homomorphisms. A subgroup of a solvable group must be solvable, contradicting the derived series of $A_5$.
]

= Design a collection of painted cubes

A workshop can paint each face of a cube red or green. A collector can pick up and turn a cube, so two colorings related by a spatial rotation count as the same design. A reflection is excluded. The workshop wants one of every design with three red faces. It also wants the size of the complete collection when the number of red faces is unrestricted.

Start with the unpainted cube. We need its rotation group $G$, the permutations it induces on faces, and the number of colorings fixed by each rotation. A separate count by hand will check the result.

== Find every rotation once

Choose which original face ends up on top. There are six possibilities. With the top face determined, any of its four neighbors can face the viewer. These choices are attainable by turning the cube and then spinning it about the vertical axis. A rotation fixing both the top and front positions must be the identity, since it fixes two distinct directions that are not along the same line. Thus $abs(G)=6 dot 4=24$.

#plate[
  #image("../art/group-theory-cube.svg", alt: "Three cubes show axes joining opposite face centers, opposite vertices and midpoints of opposite parallel edges. Each axis passes through the center of the cube.", width: 98%)
][The open and filled circles mark opposite features on each axis. There are three face axes, four body diagonals and six axes through opposite edge midpoints.]

About a face axis one can turn by $90°$, $180°$ or $270°$. About a body diagonal one can turn by $120°$ or $240°$, cycling the three faces incident at one end and the three at the other. About an axis through opposite edge midpoints a half turn interchanges the two faces meeting each marked edge and exchanges the remaining two faces.

Each nonidentity rotation has a unique axis, the line it fixes pointwise. The listed turns are distinct, and together with the identity they give $1+3 dot 3+4 dot 2+6=24$ elements. We have exhausted the group.

== Recognize a familiar group

The four body diagonals form a set on which $G$ acts. This gives a homomorphism $G -> S_4$. To find its kernel use the rotation list. A turn about a face axis moves a corner on that face to a different corner on the same face. They belong to different body diagonals. A turn about a body diagonal cycles the three others. A half turn about an edge axis interchanges the two ends of that edge, again on different body diagonals.

Thus every nonidentity rotation moves some diagonal. The action is faithful. Since $abs(G)=24=abs(S_4)$, the homomorphism is also onto, yielding $G ≅ S_4$. This observation lets us transfer the structural results of Lesson 19 to a solid object. The group acting on the six faces and the group acting on the four diagonals are the same abstract group with two different actions.

== Count the fixed colorings

List cycle lengths of the induced permutation of *faces*. A quarter turn fixes the two axial faces and cycles the four side faces. A half turn on the same axis instead interchanges two pairs of side faces.

#plate[
  #table(columns: (1.45fr,0.7fr,1.15fr,0.75fr),
    [Rotation], [Count], [Face cycles], [Fixed],
    [Identity], [1], [$1+1+1+1+1+1$], [64],
    [Face quarter], [6], [$1+1+4$], [8],
    [Face half], [3], [$1+1+2+2$], [16],
    [Vertex turn], [8], [$3+3$], [4],
    [Edge half], [6], [$2+2+2$], [8],
  )
][Each cycle gets one color. The final column counts all two-color choices for one rotation of the indicated kind.]

Burnside's lemma gives the full collection size
$ (64+6 dot 8+3 dot 16+8 dot 4+6 dot 8)/24=10. $

#block(breakable: false)[
#worked[Exactly three red faces][
  The identity fixes $binom(6,3)=20$ choices. A quarter turn cannot make a red total of three from two singletons and a four-cycle. A face half turn needs one singleton and one pair red, giving $2 dot 2=4$ choices. A vertex turn can choose either triple red, giving two choices. An edge half turn has only pairs. Thus the orbit count is
  $ (20+6 dot 0+3 dot 4+8 dot 2+6 dot 0)/24=2. $
]
]

== Give the workshop actual designs

#plate[
  #image("../art/group-theory-paints.svg", alt: "One design has red top, front and right faces meeting at a corner. The other has red top, front and back faces, with front and back opposite.", width: 92%)
][On the left all hidden faces are green. On the right the hidden back face is red, opposite the red front. The hidden left and bottom faces are green.]

If no two red faces are opposite, one red face comes from each of three opposite pairs. They meet at one vertex. Each of the eight vertices gives such a triple, and a rotation can send any vertex to another. Its stabilizer consists of the three turns about that diagonal including the identity, agreeing with $24/8=3$.

Otherwise the choice consists of one opposite red pair and one other face. There are three choices for the pair and four for the extra face. Rotating the axis of the pair into position and spinning about it reaches all twelve choices. The stabilizer has order $24/12=2$. These cases are distinguished by an invariant, the presence of opposite red faces. They account for $8+12=20$ labeled choices and give explicit representatives of both orbits.

#block(breakable: false)[
== Check the complete catalog

As a final check, sort the full collection by the number of red faces. Zero red and one red each give one orbit. For two red, the faces are adjacent or opposite, yielding two. Three red gives the two designs above. Interchanging color names pairs the remaining counts with the first three in reverse order. The total is $1+1+2+2+2+1+1=10$.

There is also a check on the labeled count. Each all-one-color design has one image and each design with a single exceptional face has six. An adjacent pair has twelve choices and an opposite pair has three. Together with the two orbit sizes for three red faces this yields
$ 2 dot 1+2 dot 6+2(12+3)+8+12=64. $
This counts every assignment to the six named positions once.
]

#practice[
+ Give a formula for the number of cube face colorings with $q$ available colors up to rotations, with no usage restrictions. Evaluate it for three colors.
+ Suppose red, blue and green must each occupy exactly two faces. Count the designs by fixed colorings. Which rotations can contribute?
+ Identify the cycle type of each kind of rotation on the four body diagonals. Which rotations form the kernel of the sign map for this action?
+ Paint the eight vertices instead, each red or green. Obtain the rotation cycle types on vertices and count designs.
+ Paint the twelve edges instead, again using two colors. Count the designs. Take care with the two edges through which an edge axis passes.
+ All six faces now receive different specified labels. Count arrangements up to rotations. Then allow reflections as well. Explain why the second count is exactly half the first by considering stabilizers.
][
+ The cycle counts give $(q^6+6q^3+3q^4+8q^2+6q^3)/24$. At three this is $(729+324+243+72)/24=57$.
+ The identity fixes $6! / (2! dot 2! dot 2!)=90$. A face half turn needs the two singletons to have the same color. Choose that color in three ways, then assign the other two colors to the two pairs in two ways. An edge half turn permutes three colors among three pairs in six ways. A four-cycle or three-cycle is too long. Thus $(90+3 dot 6+6 dot 6)/24=6$ designs occur.
+ On the diagonals a face quarter turn gives a four-cycle, its square two swaps, and a vertex turn one singleton and a three-cycle. The six edge half turns are the remaining six permutations, the transpositions. The even rotations are therefore the identity, three face half turns and eight vertex turns. They form the order-twelve subgroup corresponding to $A_4$.
+ Face quarter turns give two four-cycles on vertices and face half turns give four pairs. Vertex turns fix the two ends of their axis and cycle two triples. Edge half turns have four pairs. The orbit count is $(2^8+6 dot 2^2+3 dot 2^4+8 dot 2^4+6 dot 2^4)/24=23$.
+ A face quarter turn has three four-cycles of edges, two around the axial faces and one of the edges joining them. Its square gives six pairs. A vertex turn has four triples. An edge half turn fixes the two edges meeting its axis as whole edges and interchanges the ten others in pairs, so it has seven cycles. The count is $(2^12+6 dot 2^3+3 dot 2^6+8 dot 2^4+6 dot 2^7)/24=218$.
+ Every stabilizer is trivial because distinct labels force each face position to be fixed. Hence there are $6! / 24=30$ rotation orbits. With reflections, a chosen top and front face can occur in two handed arrangements, according to which common side faces right. One reflection interchanges these arrangements, giving $6 dot 4 dot 2=48$ symmetries. The stabilizers remain trivial, so $6! / 48=15$ orbits remain.
]
