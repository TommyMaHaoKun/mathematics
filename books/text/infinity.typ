#import "../press.typ": *
#import "../harbor.typ": graphic
#show: course.with("infinity", 16, 19, [Can a hotel with every room occupied find places for infinitely many new guests?])
#start[Work with fractions, powers and the real number line. You can follow an argument about an arbitrary integer. We build the ideas of sets, functions and limits as we need them.][Compare infinite collections, construct a missing entry in a proposed list, and distinguish size from order, density, length and limiting behavior.]

= A hotel with no last room

Every positive integer labels a room. Each room has one guest. A traveler arrives. The manager can make a room available without evicting anyone and without putting two people in the same place. Before looking at the plan, try to give one instruction that every current guest can follow.

#plate[
 #table(columns:7,[Old room],[1],[2],[3],[4],[5],[$…$],
  [New room],[2],[3],[4],[5],[6],[$…$])
][Assign the occupant of room $n$ to room $n+1$. Room one is now free.]

This is a problem about assignments. Imagine writing the new room number on every reservation at once. Physical walking times play no role. To check a plan, ask three questions.

+ Does each old guest receive a valid room?
+ Can two guests be assigned the same room?
+ Which rooms, if any, are still free?

#worked[Check every guest][
  If $n≥1$ then $n+1$ is a valid positive room number. If $m+1=n+1$ then $m=n$, so two different guests cannot collide. Finally, every room $r≥2$ receives the guest from room $r-1$. Exactly room one remains, as claimed.
]

Now try this rule at a hotel with a million rooms. The guest from room one million would need a room labeled one million and one. The difference is a structural fact about the list of available labels. A last label makes this particular rule fail.

#pagebreak(weak:true)
== A bus with infinitely many seats

Suppose each seat on an arriving bus is occupied and its seats have the same positive labels as the hotel rooms. Shift every original guest from room $n$ to room $2n$. Give the traveler from seat $n$ room $2n-1$.

#plate[
 #table(columns:7,[Room],[1],[2],[3],[4],[5],[6],
 [From],[Bus 1],[Old 1],[Bus 2],[Old 2],[Bus 3],[Old 3])
][Any room number determines the guest assigned to it. Even and odd labels separate the two groups.]

#plate[
  #image("../art/infinity-hotel.svg", width: 89%, alt: "Visitors from seats one through four reach rooms one, three, five and seven. The old guests reach two, four, six and eight.")
][Pick a room in the bottom row and follow its arrow backward to find the correct guest.]

#idea[The matching test][
  A *bijection* from one set to another assigns every input exactly one output, with each output used exactly once. Two sets have the same *cardinality* when a bijection exists. This definition makes sense even if a counting procedure has no last step.
]

#practice[
+ A group of 37 arrives at the original full hotel. Give assignments for everyone and prove every room is used once.
+ Which guest goes to room 301 in the bus plan? Which guest goes to room 302?
+ Someone proposes shifting each guest from $n$ to $n^2$. Answer the three questions on the previous page for this plan.
+ Show why a full hotel with exactly $N$ rooms, $N$ finite, cannot accommodate one more guest under the same rules, no matter what rearrangement is tried.
][
+ Shift the old guest from $n$ to $n+37$ and give the visitors rooms 1 through 37. Every room above 37 has the unique old guest from $r-37$, and the two ranges do not overlap.
+ The odd room 301 equals $2·151-1$, so it takes bus seat 151. The even room 302 equals $2·151$, so it receives the guest originally in room 151.
+ Every square of a positive integer is a valid room. Distinct positive integers have distinct squares. Precisely the nonsquares are free, including 2, 3, 5, 6 and 7. The rule is an assignment into the rooms but leaves more than one vacancy.
+ A plan with no collisions assigns at most one person per room, hence at most $N$ people to $N$ rooms. There are $N+1$ guests, so every plan fails.
]

= What counts as a list?

We use $NN={0,1,2,…}$ and number the first position in a sequence zero. Changing from room numbers $1,2,…$ to these indices just requires subtracting one. A set is *countably infinite* if it can be put in bijection with $NN$. In this book *countable* means finite or countably infinite.

A function from $X$ into $Y$ is *injective* if different inputs always give different outputs. It is *surjective* if every element of $Y$ occurs as an output. A bijection has both properties.

#worked[A list for the integers][
  A walk to the right starting from zero misses every negative integer. Instead alternate sides of zero.
  $ 0,1,-1,2,-2,3,-3,… $
  At index $2k-1$ put $k$ and at index $2k$ put $-k$ for $k≥1$. Reserve index zero for zero. Each integer occurs at precisely the stated position. Thus the integers $ZZ$ are countably infinite.
]

#plate[
 #table(columns:8,[Index],[0],[1],[2],[3],[4],[5],[6],
 [Integer],[0],[1],[$-1$],[2],[$-2$],[3],[$-3$])
][To check a list, start with the object you want to find and give a finite index for it.]

An infinite string of dots at the end of a few numbers invites a guess. The rule for continuing it and the proof that every target appears are the essential parts.

#pagebreak(weak:true)
== Repetitions and omissions

A sequence that reaches every member of a nonempty set may repeat entries. If the set is infinite, keep the first occurrence of each object. The retained indices form an infinite subset of $NN$. Take them in increasing order to obtain a list with no repeats. Every retained index is reached after finitely many smaller indices.

#worked[Subsets of a countable set][
  Suppose $A$ has an infinite list without repeats and $B$ is an infinite subset of $A$. Strike out every entry outside $B$. Each $b ∈ B$ already had a finite position, so only finitely many earlier entries can survive ahead of it. The remaining sequence lists $B$ exactly once.
]

This proves that a subset of a countable set is countable, including the case of a finite subset. Equivalently, an injection into $NN$ is enough. It identifies a set with the subset of labels actually used.

#practice[
+ Where is $-100$ in the integer list? Which integer occupies position 101?
+ Give a bijection from $NN$ to the multiples of five in $ZZ$, including negative multiples.
+ List all positive integers that are absent from the sequence $2n+1$ for $n ∈ NN$. Does the formula define an injection into the positive integers? A surjection?
+ A sequence reads $0,0,1,0,1,2,0,1,2,3,…$, appending each longer initial block. Show that it reaches every whole number and describe its first-occurrence list.
][
+ Negative $-100$ has index 200. Since $101=2·51-1$, index 101 carries positive 51.
+ Multiply each output of our integer list by five. Every target has an integer quotient by five and that quotient occurs exactly once, so the scaled list is bijective.
+ All positive evens are absent. Equality $2m+1=2n+1$ forces $m=n$, giving injectivity. Missing two, for example, prevents surjectivity.
+ The block ending at $m$ contains $m$ for the first time, after finitely many finite blocks. Keeping first occurrences leaves $0,1,2,3,…$.
]

= Countably many buses

Now bus $i$ has seats numbered by $j$, with both labels beginning at zero. We need a place for every ordered pair $(i,j)$ of whole numbers. Trying all of bus zero before moving to bus one would leave no finite position for the next bus.

Walk by increasing sums $i+j$. For each sum $s$, visit $(i,s-i)$ as $i$ runs from zero to $s$. The first diagonal consists only of $(0,0)$. Write the index of a visit in the corresponding cell.

#plate[
 #table(columns:6,[Bus ↓ Seat →],[0],[1],[2],[3],[4],
 [0],[0],[1],[3],[6],[10],
 [1],[2],[4],[7],[11],[16],
 [2],[5],[8],[12],[17],[23],
 [3],[9],[13],[18],[24],[31],
 [4],[14],[19],[25],[32],[40])
][A diagonal with sum $s$ has $s+1$ entries. Before it come $s$ diagonals, of lengths 1 through $s$ when $s>0$.]

#worked[Find a passenger’s position][
  Write $s=i+j$. The earlier diagonals have total length $s(s+1)/2$ by the sum of consecutive integers. Within the new diagonal, $i$ passengers come first. The index is
  $ p(i,j)=(s(s+1))/2+i. $
  For bus 3, seat 2, we get $s=5$ and index $15+3=18$. The first room label is one, so index 18 corresponds to room 19 in an empty hotel.
]

#pagebreak(weak:true)
== Prove that the diagonals fit

Diagonal $s$ starts at $T_s=s(s+1)/2$ and ends at $T_s+s=T_(s+1)-1$. The intervals meet end to start without gaps or overlap. They start at zero and extend without bound. Thus any index $n$ has a unique $s$ with $T_s≤n<T_(s+1)$.

Subtract $T_s$ to obtain $i=n-T_s$. Since $0≤i≤s$, the number $j=s-i$ is an allowed seat. This procedure reverses the original one. We have proved a bijection $NN × NN → NN$.

#plate[
  #image("../art/infinity-diagonals.svg", width: 92%, alt: "The four pairs with coordinate sum three are read from bus zero, seat three to bus three, seat zero.")
][Start at the right of the top row. Moving one row down and one column left keeps the sum at three.]

#idea[Reuse a complete list][
  To handle triples, first turn $(i,j)$ into one label $p(i,j)$ and then pair that label with $k$. Each stage has an inverse. Repeat to handle any fixed finite number of coordinates.
]

#practice[
+ Find the position of $(2,7)$. Which pair corresponds to index 24?
+ If the original hotel is full, give a plan for the current guests and every person on every bus. Room numbers start at one.
+ Explain why traveling from left to right in the first row until it is finished fails the definition of a list of all pairs.
+ Prove that the collection of all finite two-element subsets of $NN$ is countably infinite.
][
+ For $(2,7)$ the sum is nine, so the index is $45+2=47$. Since $T_6=21$ and $T_7=28$, index 24 gives $i=3$ and $j=3$.
+ Shift each old guest from $r$ to $2r$. Give $(i,j)$ room $2p(i,j)+1$. Every old guest has a distinct even room. The bijection supplies exactly one passenger for every odd room.
+ There is no last position in the first row. In a sequence indexed by whole numbers, every position has only finitely many predecessors. An entry requiring all of row zero to come first cannot have a position.
+ Write each pair of distinct elements in increasing order. This injects the collection into the grid of ordered pairs. It is infinite since the sets ${0,n}$ for positive $n$ are distinct. Hence the collection is countably infinite.
]

= Fractions packed into an interval

Between any two rational numbers $a<b$, the midpoint $(a+b)/2$ is a rational strictly between them. Repeat to get more and more fractions in the same interval. How can a list reach every fraction when even a small gap contains infinitely many?

Start with positive rational numbers. Use a grid with a positive numerator across the top and a positive denominator down the side. Traverse by increasing sums of row and column labels as in the bus problem.

#plate[
 #table(columns:6,[Denominator ↓ Numerator →],[1],[2],[3],[4],[5],
 [1],[$1/1$],[$2/1$],[$3/1$],[$4/1$],[$5/1$],
 [2],[$1/2$],[$2/2$],[$3/2$],[$4/2$],[$5/2$],
 [3],[$1/3$],[$2/3$],[$3/3$],[$4/3$],[$5/3$],
 [4],[$1/4$],[$2/4$],[$3/4$],[$4/4$],[$5/4$])
][Repeated values are allowed at first. The cells for $1/2$ and $2/4$ represent the same number.]

#worked[Remove repeats][
  Keep a fraction only when it has not appeared earlier. Every positive rational has at least one representation $p/q$ by positive integers. That cell is reached at a finite time. The rational is either retained then or was already retained earlier. There are infinitely many retained values because the positive integers occur. We have a list without repetition.
]

#pagebreak(weak:true)
== Size and density answer different questions

Insert zero at the beginning and follow every positive rational with its negative. This lists all of $QQ$, the rationals. The listing order jumps around the line. It can move past a gap and return later to insert a value from that gap into the list.

A subset is *dense* in the real line when every open interval $(a,b)$ with $a<b$ contains a member. To see that $QQ$ is dense even when the endpoints are irrational, use the Archimedean property of the real numbers. A positive integer can exceed any specified real bound.

#plate[
  #image("../art/infinity-rational.svg", width: 91%, alt: "Multiplying the interval from 0.31 to 0.46 by ten puts 4 in its interior. Dividing by ten gives 0.4.")
][First find the integer between $3.1$ and $4.6$. Then divide by ten to find a fraction between $0.31$ and $0.46$.]

#worked[Place a fraction strictly between $a$ and $b$][
  Choose an integer $n>1/(b-a)$ with $n>0$. The scaled interval from $n a$ to $n b$ has length greater than one. Let $m=floor(n a)+1$, the first integer strictly above $n a$. Then
  $ n a < m ≤ n a+1 < n b. $
  Dividing by positive $n$ gives $a<m/n<b$. Thus $QQ$ is dense and countably infinite at the same time.
]

#practice[
+ Give three different grid cells for the fraction $3/5$. Which one arrives first?
+ Find a rational strictly between $1.41$ and $1.42$ by the scaling method. Show the inequalities.
+ Could the positive rationals be listed in strictly increasing order starting at index zero? Explain.
+ Explain why the rationals in $(0,1)$ are countably infinite even though our grid lists fractions of all sizes.
][
+ The cells for $3/5$, $6/10$ and $9/15$ all work. The first has the smallest sum of numerator and denominator, so it arrives before the other two.
+ Choose $n=200>100$. Scaling gives 282 and 284, so use 283. The result $283/200=1.415$ lies strictly inside.
+ A first entry $q>0$ would have to be smallest. But $q/2$ is positive rational and smaller. Thus no increasing list with a first entry works.
+ Keep only those entries in the required interval. Every retained fraction still occurs at a finite index. The distinct terms $1/2,1/3,1/4,…$ show that the resulting list is infinite.
]

= All the finite messages

Imagine a language that uses only 0 and 1. A finite message may have any whole-number length. There are two messages of length one, four of length two and $2^n$ of length $n$, because each of the $n$ slots has two independent choices.

#plate[
 #table(columns:3,align:left,[Length],[Messages in order],[First index],
 [0],[Empty message],[0],
 [1],[0, 1],[1],
 [2],[00, 01, 10, 11],[3],
 [3],[000, 001, 010, …, 111],[7])
][Sort first by length, then alphabetically within each length. Leading zeros are part of a message.]

A message of length $n$ has only finitely many shorter messages ahead of it. Indeed their number is
$ 1+2+…+2^(n-1)=2^n-1 $
for $n≥1$, obtained by subtracting the sum from twice itself. Even a billion-digit string therefore has a finite index. The set of all finite binary messages is countably infinite.

#worked[Finite descriptions][
  Replace the two symbols by any fixed finite alphabet. There are still just finitely many strings of each length. Filtering the length-ordered list gives a countable collection of all grammatical finite descriptions under any fixed rules. If each such description names at most one object, the collection of objects it names is also countable.
]

#pagebreak(weak:true)
== A list of lists

Suppose we are given a sequence of nonempty sets $S_0,S_1,…$ and a list $s_(i,0),s_(i,1),…$ covering each $S_i$. A finite nonempty set may repeat its final element forever. We can read the lists as rows and traverse by the diagonal method. Every element in any row appears at a finite position.

#idea[Countable unions with lists provided][
  The union of the sets in such a sequence is countable. Overlaps can cause repeats, which we discard. Empty rows can simply be skipped when visiting their positions. In a more general statement, choosing all the row lists simultaneously can require a choice principle. Here the lists are part of our data.
]

For instance, all finite sequences of integers form a countable set. For each fixed positive length, replace integers by their whole-number labels and pair the labels repeatedly. This supplies a list for that length. List the lists diagonally and include the unique empty sequence too.

#practice[
+ Find the first and last indices of the block of five-bit messages. How many places are there?
+ Is the set of all finite subsets of $NN$ countable? Give a way to record a set unambiguously.
+ Two people claim there are infinitely many strings of length 12 over a two-letter alphabet because repetitions are allowed. Count them.
+ Explain why every finite text using a fixed alphabet could in principle be on one list even if there is no uniform upper bound on its length.
][
+ The first is $2^5-1=31$. The next block starts at $2^6-1=63$, so the last is 62. The inclusive interval has 32 entries.
+ Write the elements of each finite set in increasing order. This injects the collection into finite sequences of whole numbers. There are infinitely many singletons, so the collection is countably infinite.
+ There are two choices at each of twelve positions, giving $2^12=4096$. Repetition was already allowed in making those independent choices.
+ Put texts of equal length together and order each finite block alphabetically. Every particular text lies after finitely many finite blocks. This argument needs the length of each text to be finite, while allowing the lengths to grow without bound.
]

= The diagonal that escapes

Now give a message one bit at every whole-number position. It has no last bit. Could all these endless messages be listed? A list of messages would be a table with one infinite row per message. Imagine someone claims the following is the beginning of a complete list.

#let diagcell(v)=table.cell(fill:rgb("#c6e5df"),text(fill:accent,weight:700,v))
#plate[
 #table(columns:7,[Row ↓ Bit →],[0],[1],[2],[3],[4],[$…$],
 [0],diagcell("0"),[1],[1],[1],[0],[$…$],
 [1],[0],diagcell("1"),[1],[0],[1],[$…$],
 [2],[1],[1],diagcell("1"),[0],[0],[$…$],
 [3],[0],[1],[0],diagcell("0"),[1],[$…$],
 [4],[0],[0],[1],[0],diagcell("0"),[$…$],
 [$dots.v$],[$dots.v$],[$dots.v$],[$dots.v$],[$dots.v$],[$dots.v$],[$…$])
][Read one bit from each row at the position matching its row number. The first five selected bits are 0, 1, 1, 0, 0.]

#worked[Build a rival message][
  Write $b_(i,j)$ for bit $j$ of row $i$. Define a new sequence $d$ by
  $ d_n=1-b_(n,n). $
  The beginning in the example is $1,0,0,1,1,…$. At row 0 our message differs in position 0. At row 1 it differs in position 1. In general, whatever row $k$ someone suggests, bit $k$ of that row differs from $d_k$. Hence no row is $d$.
]

#pagebreak(weak:true)
== The order of the argument

We began with an arbitrary proposed list, including lists with repeats. For each such list, we constructed a message it misses. Therefore no list can cover every infinite binary sequence. The collection is *uncountable*. This is Cantor’s diagonal method.

It would be quite different to propose a single favorite sequence and insist that all lists overlook it. Someone could put that sequence first. Our answer depends on the proposed list. Adding the answer to the front changes the table, which in turn changes the diagonal we use.

#idea[Why this fails for finite messages][
  List all finite messages as in Lesson 5. Pad each one with zeros forever. This can merge entries such as 1 and 10. Every infinite sequence with only finitely many ones still occurs, since a finite prefix contains all its ones. The flipped diagonal misses every row. Could it be a padded finite message? Try the last exercise below.
]

#practice[
+ In the printed table, at which bit is a disagreement with row 3 guaranteed? Give the values of both bits.
+ A friend suggests changing only the first hundred diagonal bits and filling the rest with zeros. Explain the gap.
+ Prove the infinite sequences of three symbols 0, 1 and 2 are uncountable by giving a rule for the new diagonal.
+ Suppose every infinite binary sequence having only finitely many ones is listed. What must be true of the flipped diagonal? Explain using the earlier lesson.
][
+ Bit 3, the fourth bit, is zero in row 3. The new bit there is one. The other positions of that row are irrelevant.
+ This guarantees a disagreement with rows 0 through 99 only. A later row might equal the proposed sequence. The original construction reserves one position for every row.
+ In each diagonal position use 1 if the old symbol is 0 and 0 otherwise. The new sequence uses permitted symbols and differs at position $n$ from every row $n$, whatever the original symbols were.
+ Such sequences are specified by finite subsets of positions, so they can be listed. The new sequence differs from every listed one. If it had finitely many ones it would be on this exhaustive list, a contradiction. Thus it has infinitely many ones.
]

= Why a line is uncountable

A decimal expansion offers a tempting proof. List numbers in $(0,1)$ and change the diagonal digit in each row. There is a detail to settle. Different digit strings can represent the same number.

#worked[The decimal trap][
  The number $0.5000…$ also has expansion $0.4999…$. To see it, the truncation with $m$ nines after the 4 is $0.5-10^(-(m+1))$. This approaches $0.5$ as $m$ grows. A proof that only changes symbols needs a way to exclude equality of the represented numbers.
]

Choose one expansion for each proposed row, and number rows and decimal places starting at one in this lesson. Build a new decimal. At place $n$ put a 2 if the $n$th digit of row $n$ is 1. In every other case put a 1.

#plate[
 #table(columns:6,[Row],[Tenths],[Hundredths],[Thousandths],[Next],[$…$],
 [1],diagcell("1"),[4],[1],[5],[$…$],
 [2],[9],diagcell("7"),[0],[2],[$…$],
 [3],[3],[0],diagcell("1"),[4],[$…$],
 [4],[1],[2],[4],diagcell("0"),[$…$],
 [New],[2],[1],[2],[1],[$…$])
][The new decimal uses just 1 and 2 forever. It lies strictly between zero and one.]

#pagebreak(weak:true)
== Check equality as numbers

Two decimal strings with a first disagreement at place $k$ differ there by at least $10^(-k)$. Later digits can close a gap by at most
$ 9 dot 10^(-(k+1)) + 9 dot 10^(-(k+2)) + … = 10^(-k). $
Indeed the partial sums telescope, since $9 dot 10^(-j)=10^(-(j-1))-10^(-j)$. To close the whole gap, every later digit of the initially smaller decimal must be 9 and every later digit of the other must be 0.

Our new decimal has neither kind of tail. It disagrees with every row as a number, proving that $(0,1)$ is uncountable. The entire real line contains this interval, so it too is uncountable.

#idea[A consequence for irrational numbers][
  If the irrationals were countable, their list and a rational list could be interleaved to list all real numbers. This contradicts the preceding argument. Thus the irrationals form an uncountable set.
]

#practice[
+ Give two expansions of $0.37$. Show that they agree by summing the tail.
+ Explain why changing every diagonal digit to 0 or 9, always making it different, calls for extra care.
+ Use the map $x ↦ a+(b-a)x$ to prove every nonempty open interval $(a,b)$ is uncountable.
+ Suppose a countable set of real numbers is removed from $(0,1)$. Could what remains be countable?
][
+ The expansions are $0.37000…$ and $0.36999…$. The tail beginning at the thousandths place sums to $0.01$, so the second value is $0.36+0.01=0.37$.
+ An output ending entirely in zeros or entirely in nines can have a second expansion. A digit difference then may describe equality. If every new digit were zero or every one nine, the result would even be an endpoint.
+ The map sends $(0,1)$ into $(a,b)$, and the inverse is $y ↦ (y-a)/(b-a)$. Thus a countable list of $(a,b)$ would supply one of $(0,1)$, impossible.
+ No. The removed portion inside the interval is countable, being a subset of the removed set. Combining it with a countable remainder would make the whole interval countable.
]

= Match two injections

A full matching is sometimes hard to write, yet separate one-to-one maps in opposite directions are easy. Do an injection $f:A → B$ and another $g:B → A$ suffice for a bijection? The Cantor–Schröder–Bernstein theorem says yes. Here is a construction.

Think of the $f$ and $g$ arrows as running back and forth. Some members of $A$ have no incoming $g$ arrow. These must use $f$ if we are choosing between $f$ and reversing $g$. Once such an $a$ takes $f(a)$, the element $g(f(a))$ cannot use the same partner. It too should use $f$.

#plate[
 #table(columns:5,[$A$],[$B$],[$A$],[$B$],[$A$],
 [$a$],[$→ f(a)$],[$→ g(f(a))$],[$→ f(g(f(a)))$],[$→ …$])
][Begin at an unmatched element of $A$ and follow the arrows. Each step back to $A$ marks another input that will use $f$.]

Write $g(B)$ for the image of $B$. Mark the starting set $A_0=A ∖ g(B)$ and then mark
$ A_(n+1)=g(f(A_n)) $
for every $n≥0$. Here a function applied to a set means the image of that set. Let $C$ be the union of the marked sets $A_n$.

#idea[Make the matching][
  If $a ∈ C$, put $h(a)=f(a)$. Otherwise $a$ is outside $A_0$ and therefore equals $g(b)$ for a unique $b ∈ B$. In this case put $h(a)=b$. Injectivity of $g$ makes the second rule unambiguous.
]

#pagebreak(weak:true)
== Prove that every target is used once

The marked inputs fill $f(C)$ without repetition by injectivity of $f$. For an unmarked $a=g(b)$, the output $b$ must lie outside $f(C)$. Otherwise $a$ would be in $g(f(C))$, which is marked at the next step. Two unmarked inputs cannot produce the same $b$, since both would equal $g(b)$.

It remains to show that every $b$ outside $f(C)$ is used. Take $a=g(b)$. It cannot be in $A_0$. If it were marked later it would be $g(f(c))$ for a marked $c$. Injectivity of $g$ would force $b=f(c)$, contrary to our choice. Hence $a$ is unmarked and $h(a)=b$. This proves the theorem.

#plate[
  #image("../art/infinity-pairing.svg", width: 93%, alt: "Use f on a chain starting in A, and reverse g on a chain starting in B.")
][Each circle is a different object. The darker arrows show the pairs to keep. A chain that extends backward forever also uses $g$ in reverse.]

#worked[An example with two interval types][
  There is an injection from $(0,1)$ into $[0,1]$ by inclusion. The reverse direction uses $x ↦ (x+1)/3$, with values between $1/3$ and $2/3$ inclusive. Both maps preserve distinctness. The theorem gives equal cardinality, even though the endpoints differ.
]

#practice[
+ Check the example’s two injections and identify a missing output of each.
+ If $g$ is already onto $A$, what happens to the marked sets and the resulting bijection?
+ Let $A=B=NN$, $f(n)=n+1$ and $g(n)=n+1$. List $A_0,A_1,A_2$. Describe $h$ on even and odd inputs.
+ Show that the real line and $(0,1)$ have equal cardinality. For the harder direction consider $x/(1+|x|)$.
][
+ Inclusion leaves 0 and 1 unused. The linear formula has nonzero slope and its image misses, for example, $1/4$. Each is injective, though neither alone covers its entire target.
+ Since $g(B)=A$, the starting set is empty. All subsequent images are empty. The rule everywhere returns the unique inverse of $g$.
+ We have $A_0={0}$, $A_1={2}$ and $A_2={4}$. The marked set is the evens. An even input goes up by one and an odd input goes down by one. Adjacent pairs exchange places.
+ One injection is inclusion. For the other, $u=x/(1+|x|)$ lies between $-1$ and 1. We can recover $x=u/(1-|u|)$, proving injectivity. Then $(1+u)/2$ is an injective assignment into $(0,1)$. The theorem applies.
]

= How many points are on the line?

The cardinality of the real numbers is called the *continuum*. We will see that the continuum is the size of the set of all infinite binary sequences. To make the comparison, use the two-injections theorem.

First match an infinite binary sequence to a subset of $NN$ by taking the positions of all its ones. The inverse operation puts 1 at positions in the set and 0 elsewhere. For example, the sequence $1,0,0,1,0,0,1,…$ with a 1 every third place gives the multiples of three, including zero. Thus the set of sequences has size $|cal(P)(NN)|$, where $cal(P)(X)$ means the set of all subsets of $X$.

#worked[Inject sequences into real numbers][
  Replace each bit 0 with decimal digit 1 and each bit 1 with decimal digit 2. Put the digits after the decimal point. For example, $1,0,1,1,…$ becomes $0.2122…$. Different bit strings give different decimals because neither a tail of zeros nor one of nines occurs. This gives the first injection.
]

#worked[Inject real numbers into sequences][
  Fix a list $q_0,q_1,…$ of all rationals. Given a real number $x$, set bit $j$ to 1 exactly when $q_j < x$. If $x < y$, choose a rational strictly between them. Its bit is 0 for $x$ and 1 for $y$. Distinct real numbers give distinct sequences.
]

We now have the two required injections. The theorem gives a bijection. In cardinal notation we write $|RR|=2^(ℵ_0)$, where $ℵ_0$ is the size of $NN$. The exponent records independent choices of one of two symbols at every whole-number position.

#pagebreak(weak:true)
== A square and one of its edges

A point of the unit square $[0,1] × [0,1]$ has two coordinates. Each can be encoded as a sequence by the rational test. Place the bits for the first coordinate at even positions and those for the second at odd positions.

#plate[
 #table(columns:6,[Position],[0],[1],[2],[3],[4],
 [Source],[$x_0$],[$y_0$],[$x_1$],[$y_1$],[$x_2$])
][Separate even and odd entries to recover both original codes.]

#plate[
  #image("../art/infinity-bitpairs.svg", width: 93%, alt: "Bits 1, 1, 0, 1 and bits 0, 1, 0, 0 alternate to produce 1, 0, 1, 1, 0, 0, 1, 0.")
][Start counting places at zero. Read every second square from either of the first two squares.]

The combined string determines both coordinates uniquely, so the square injects into the binary sequences, hence into the unit interval by our 1-and-2 decimal rule. Conversely, $x ↦ (x,0)$ puts the interval into the square. Therefore the two sets contain the same number of points in the cardinal sense.

This construction concerns assignment of points. It places no condition on distances. A bijection here need not help with measuring area or preserving neighboring points.

#practice[
+ Which subset of $NN$ corresponds to a sequence that begins 0, 0, 1, 1, 1 and has only zeros afterward?
+ In the rational comparison code, can the all-ones sequence represent a real number? Explain.
+ Describe an injection of a cube into the interval using three strings.
+ Prove the collection of all sequences of real numbers has the same cardinality as $RR$. Use the bus grid to interleave countably many codes.
][
+ The set of one-positions is ${2,3,4}$, since position zero is the first bit.
+ No real number exceeds every rational. Given $x$, a positive integer greater than $x$ is rational and forces a zero in the code. The comparison encoding only needs to be injective.
+ Encode each coordinate separately. Put their $j$th bits at positions $3j,3j+1,3j+2$. Splitting by remainder recovers all three strings. Turn the combined string into a decimal with digits 1 and 2.
+ Assign each term of the real sequence its rational-comparison code. Put bit $j$ of term $i$ at position $p(i,j)$ from Lesson 3. Every bit can be recovered, so the result injects into the binary sequences. For the reverse direction send each real to the constant sequence with that value. Apply the two-injections theorem.
]

= No biggest infinity

The hotel problem gave a sense in which doubling an infinite collection leaves its size unchanged. Yet passing to the collection of *all subsets* always increases size. This holds for finite and infinite sets alike.

#plate[
 #table(columns:3,[$X$],[$cal(P)(X)$],[Sizes],
 [$∅$],[${∅}$],[0 and 1],
 [${a}$],[${∅,{a}}$],[1 and 2],
 [${a,b}$],[${∅,{a},{b},{a,b}}$],[2 and 4])
][On a finite set of size $n$, write an include-or-exclude decision for each element. That gives $2^n$ subsets.]

#worked[Cantor’s theorem][
  The map $x ↦ {x}$ is an injection of $X$ into $cal(P)(X)$. We show there is no surjection in this direction.

  For any proposed function $f:X → cal(P)(X)$ form the subset
  $ D={x ∈ X mid(|) x ∉ f(x)}. $
  If $D=f(a)$ for some $a∈X$, then $a ∈ D$ exactly when $a ∉ f(a)$, which is exactly when $a ∉ D$. This contradiction proves the claim.
]

A suggested reverse injection would combine with the singleton injection to give a bijection by Lesson 8, which we just excluded. So the new set is strictly larger. Repeating this construction yields an unending sequence of larger and larger cardinalities.

#pagebreak(weak:true)
== Does anything lie between?

In ZFC, the Zermelo–Fraenkel axioms of set theory together with the axiom of choice, $ℵ_1$ is the least uncountable cardinal. We know the continuum exceeds $ℵ_0$. Is it $ℵ_1$?

The *continuum hypothesis* (CH) says yes. Equivalently, there is no cardinality strictly between $|NN|$ and $|RR|$. Cantor’s argument supplies a strict inequality. To settle CH we would also need to understand the possibilities between the two ends.

#idea[Independence][
  If ZFC is consistent, neither CH nor its negation has a proof from those axioms. This is a theorem about the reach of a specified system. Gödel established relative consistency in one direction and Cohen in the other. A modern account with mechanically verified proofs is #link("https://arxiv.org/abs/2102.02901")[#text(fill:accent)[Han and van Doorn, _A Formal Proof of the Independence of the Continuum Hypothesis_]].
]

#practice[
+ On $X={0,1,2}$ let $f(0)={1}$, $f(1)={0,1}$ and $f(2)=∅$. Construct $D$ and name one disagreement with each output.
+ If $X=∅$, why does the proof still work? What is the missing subset?
+ Show that the set of all subsets of the real line is larger than the continuum.
+ Someone argues that proving the continuum larger than $ℵ_0$ proves CH. Identify the missing inference.
][
+ Since 0 is absent from its own row, 1 present in its own row and 2 absent from its own row, $D={0,2}$. It disagrees with $f(0)$ at 0, with $f(1)$ at 1 and with $f(2)$ at 2.
+ $D$ is empty. It is a subset of $X$, yet there is no input at which the empty function could return it. Assuming surjectivity would already require an unavailable input.
+ Use $X=RR$ in Cantor’s theorem. The singleton injection goes forward, but any proposed list indexed by reals has a missing subset constructed by the diagonal rule.
+ A cardinal can be larger than $ℵ_0$ without being its immediate successor. CH also requires the absence of any intervening cardinal. That is the part missing from the argument.
]

= The order in which things come

Cardinality forgets order. In a line of guests, there is more structure than the guests alone. An *order isomorphism* is a bijection that also preserves the comparison of every pair in both directions.

An order is a *well-order* if it is linear and every nonempty subset has a first element. The ordering of $NN$ by size is a well-order. The usual ordering of $ZZ$ fails, since the whole set of integers has no first element, although the two sets have the same cardinality.

#plate[
 #table(columns:2,align:left,[Type],[Positions in order],
 [$ω$],[$0,1,2,3,…$],
 [$ω+1$],[$0,1,2,3,…$ followed by one final place],
 [$1+ω$],[One initial place followed by $0,1,2,3,…$])
][An ordinal describes a well-order up to order isomorphism. The first infinite ordinal is $ω$.]

#worked[Move the extra guest][
  The order $1+ω$ matches $ω$ in order. Send the extra first place to 0, and the old place $n$ to $n+1$. Every place is used and all earlier-later comparisons are preserved.

  The order $ω+1$ has a last place. Any order isomorphism would have to send it to a last place of $ω$, which has none. Thus $ω+1≠ω$ as ordinals, even though an ordinary bijection exists.
]

#pagebreak(weak:true)
== Two copies in a row

In ordinal addition $α+β$ means place a copy of order $β$ after a copy of order $α$. Both blocks keep their internal order. The example just proved shows this operation can depend on the order of its inputs.

To form $ω+ω$, label positions by $(i,n)$ with $i=0,1$ and $n∈NN$. Compare block numbers first and positions within the block second. The second block begins with an element that has infinitely many predecessors but no immediate predecessor. This is a *limit position*. The initial 0 is treated separately from nonzero limit ordinals.

#idea[Why induction takes another form][
  To prove something at every position of a well-order, show it for any position assuming it for *all* earlier ones. Any counterexample would have a first occurrence. The premise would hold there, forcing success. At a limit position there is no previous single case to use.
]

#practice[
+ Give an ordinary bijection between $ω+1$ and $NN$. Identify the comparison it breaks.
+ Why is $ω+ω$ countable? Why is it not order isomorphic to $ω$?
+ Is $ω+ω$ a well-order? Give the least-element argument for an arbitrary nonempty subset.
+ Construct a property true at the start and preserved at each immediate successor that fails somewhere in $ω+ω$.
][
+ Send the final place to zero and each earlier $n$ to $n+1$. This is bijective. The old zero precedes the last place, but its image one follows zero.
+ Give the first block the even labels and the second block the odd labels. That is a bijection. The first point of the second block has infinitely many predecessors. No point of $ω$ has that property.
+ If the subset meets the first block, choose its least index in that block. Otherwise choose the least index in the second. Either choice is least in the whole subset.
+ Take “the position is in the first block.” It holds at the start, and each immediate successor of a first-block element remains there. It fails at the beginning of the second block. A limit step would be needed.
]

= A process with no last step

A traveler moves half of the remaining distance to a wall at each step, starting one meter away. The distances traveled are $1/2,1/4,1/8,…$ meters. How far does the traveler get? This question asks about a *limit*, a different use of infinity from counting a set.

#plate[
 #table(columns:4,[Steps],[Last move],[Total distance],[Gap],
 [1],[$1/2$],[$1/2$],[$1/2$],
 [2],[$1/4$],[$3/4$],[$1/4$],
 [3],[$1/8$],[$7/8$],[$1/8$],
 [4],[$1/16$],[$15/16$],[$1/16$])
][At each finite stage, the gap is positive. It can be made smaller than any chosen tolerance.]

After $n$ steps the remaining gap is $2^(-n)$, because it was halved $n$ times. The total distance is therefore $s_n=1-2^(-n)$. To say $s_n$ tends to one means that for every real $ε>0$ we can find an index $N$ such that for every $n≥N$, $|s_n-1|<ε$.

#plate[
  #image("../art/infinity-gap.svg", width: 89%, alt: "The first four moves cover a half, a quarter, an eighth and a sixteenth. One sixteenth remains.")
][The pale gap has exactly the length of the most recent move.]

#worked[Meet any tolerance][
  Choose an integer $N>1/ε$. The elementary bound $2^n≥n+1$ follows by induction, starting with $2^0=1$ and using $2(n+1)≥n+2$. Thus for $n≥N$ we have
  $ |s_n-1|=1/2^n ≤ 1/(n+1)<ε. $
  This proves that the infinite sum, defined as the limit of its finite totals, equals one.
]

#pagebreak(weak:true)
== The same number of terms can behave differently

Compare the harmonic series $1+1/2+1/3+1/4+…$. Its terms tend to zero, but its partial sums grow beyond every bound. Group the denominators into blocks.
$ 1 + (1/2) + (1/3+1/4) + (1/5+…+1/8) + … $

#worked[Lower bound each block][
  The block from denominator $2^(k-1)+1$ through $2^k$ contains $2^(k-1)$ terms. Each is at least $1/2^k$, so together they contribute at least one half. After $m$ blocks beyond the first term the sum is at least $1+m/2$. This quantity exceeds any given bound for sufficiently large $m$.
]

There are countably many terms in both series. Their cardinality tells us how the terms are indexed. To decide convergence we have to examine the magnitudes and the resulting sums.

#practice[
+ How many halvings are needed to reduce the gap below one thousandth of a meter? Prove your answer is the first possible.
+ Find the sum $1/3+1/9+1/27+…$ by subtracting finite sums. Explain why the remainder vanishes.
+ Use the block estimate to find a finite partial sum of the harmonic series guaranteed to exceed ten.
+ A friend claims “if the terms shrink to zero, the series converges.” Give a counterexample and state a correct implication in the other direction.
][
+ $2^9=512$ and $2^10=1024$. The first gap below $1/1000$ is therefore the tenth, since the gaps strictly decrease.
+ Let $s_n$ be the first $n$ terms. Subtracting $s_n$ from $3s_n$ gives $2s_n=1-3^(-n)$. Since $0<3^(-n)≤2^(-n)$, the remainder tends to zero and the sum is $1/2$.
+ Take $m=19$. The sum through denominator $2^19$ is at least $1+19/2=10.5$. This suffices even if an earlier sum already exceeds ten.
+ The harmonic terms $1/n$ tend to zero, while the block proof gives divergence. Conversely, if a series has partial sums $s_n$ tending to $L$, its terms $s_n-s_(n-1)$ tend to $L-L=0$. Indeed, when both sums are within $ε/2$ of $L$, their difference in absolute value is less than $ε$.
]

= A thin set with many points

Start with the closed interval $[0,1]$. Remove its open middle third, keeping both endpoints. From each of the two remaining intervals remove its open middle third. Repeat the same operation on every interval at each stage. The *Cantor set* $C$ consists of the points that survive every stage.

#let cantor-strip(n) = {
  let segments(a,len,k) = if k==0 {
    "<path d='M"+str(a)+" 6h"+str(len)+"' stroke='#00706c' stroke-linecap='butt' stroke-width='8'/>"
  } else {
    segments(a,len/3,k - 1)+segments(a+2*len/3,len/3,k - 1)
  }
  graphic(326,12,segments(1,324,n),"Stage "+str(n)+" of middle-third removal, with "+str(calc.pow(2,n))+" surviving intervals.",width:272pt)
}
#plate[
 #grid(columns:2,column-gutter:15pt,row-gutter:7pt,align:left+horizon,
  ..range(5).map(i=>([Stage #i],cantor-strip(i))).flatten())
][After $n$ stages there are $2^n$ intervals, each of length $1/3^n$. The gaps between separate intervals are open.]

The remaining intervals at stage $n$ have total length $(2/3)^n$. This tends to zero. To see why, begin with $(3/2)^0=1$. Multiplying $1+n/2$ by $3/2$ gives $1+(n+1)/2+n/4$, so induction gives $(3/2)^n≥1+n/2$. Taking reciprocals bounds the total length by $2/(n+2)$. Choose $n>2/ε$ to make it less than any chosen $ε>0$.

#idea[Length zero][
  For every positive $ε$, a sufficiently late finite collection of these intervals covers all of $C$ with total length below $ε$. This is enough to give $C$ length zero in the sense of measure. If open covers are required, choose total length below $ε/2$ and enlarge the finitely many intervals a little, spending less than $ε/2$ in total.
]

#pagebreak(weak:true)
== How many points survive?

Give an infinite binary message the instructions “left” for 0 and “right” for 1. At the first stage choose one of the two remaining intervals. At each later stage choose one of the two children of the interval already selected. This gives a nested sequence of closed intervals.

#worked[One point for every message][
  Let $x$ be the least upper bound of the left endpoints. Such a bound exists by completeness of the reals. Every right endpoint bounds all left endpoints above, by nesting. Thus $x$ lies in every selected interval.

  Their lengths approach zero, so two distinct points cannot both lie in every interval. Two different messages choose disjoint intervals at their first disagreement. Hence they give different points in $C$.
]

This is an injection of all infinite binary messages into $C$. In the reverse size comparison, $C ⊆ [0,1]$. Lesson 9 and the two-injections theorem give $|C|=|RR|$. A set of length zero can have as many points as the line.

#practice[
+ What is the total length left after four stages? What total length has been removed?
+ Do $0,1/3,1/2,1$ survive? Explain what happens at later stages to any endpoint you keep.
+ Which points are named by always choosing left, always choosing right, and choosing left once followed by right forever?
+ Show $C$ contains no nonempty open interval by comparing its width with that of a surviving interval at a late stage.
][
+ The total left is $16/81$. Removed pieces are disjoint and the original length was one, so the removed total is $65/81$.
+ Zero, one third and one are endpoints after stage one and remain endpoints of intervals at every later stage. The number one half lies in the first open gap and is removed.
+ The first message names zero. The second names one. Choosing left once leaves $[0,1/3]$. Choosing right thereafter keeps its right endpoint $1/3$.
+ For any proposed open interval of positive length, take a stage whose surviving intervals are shorter. Our proposed interval cannot fit into one and cannot meet two while avoiding the gap between them. It cannot be contained in $C$.
]

= Numbers beyond all polynomials

The hotel manager wants a label for every real number. Each proposed label gives a nonzero polynomial with integer coefficients and the position of a real root in increasing order. Is this enough to name every real?

A real number is *algebraic* when it is a root of a nonzero polynomial with integer coefficients. The number $sqrt(2)$ is algebraic because it solves $x^2-2=0$. So is every rational $p/q$ with $q≠0$, since it solves $q x-p=0$. A real number that is not algebraic is *transcendental*.

#plate[
 #table(columns:3,align:left,
 [Coefficient list],[Polynomial],[Distinct real roots],
 [$(2,-3,1)$],[$2-3x+x^2$],[1 and 2],
 [$(-2,0,1)$],[$-2+x^2$],[$-sqrt(2)$ and $sqrt(2)$],
 [$(1,0,1)$],[$1+x^2$],[None])
][Write coefficients in order of increasing exponent. The first position holds the constant. The final coefficient is nonzero.]

== Build the directory

There are only countably many finite integer lists by Lesson 5. The nonzero integer polynomials can therefore be put on a list. For each polynomial we want to append the list of its distinct real roots in increasing order, skipping an empty list. To guarantee that every next polynomial will eventually get a turn we need a reason that the previous blocks are finite.

#pagebreak(weak:true)
== A bound on the number of roots

#worked[Root lemma][
  A nonzero polynomial of degree $d$ with real coefficients has at most $d$ distinct real roots. We allow real coefficients because factoring out a root can introduce them.

At degree zero a nonzero constant has no roots. For $d≥1$ the bound holds if there are no roots. Otherwise choose a real root $r$ and write $P(x)=P(x)-P(r)$. The constant cancels. Each remaining term is a multiple of $x^j-r^j$ for a positive $j$. Multiplying out
  $ (x-r) sum_(i=0)^(j-1) x^(j-1-i) r^i $
  gives $x^j-r^j$. The sum adds one term for each $i$ from 0 through $j-1$. At $j=1$ it is just 1. At $j=3$ it is $x^2+x r+r^2$. In the product each intermediate term appears once with each sign. Thus $P(x)=(x-r)Q(x)$, where $Q$ has real coefficients and degree $d-1$. Every other root of $P$ must make $Q$ zero. By induction at most $d-1$ other roots exist.
]

Our directory works for all algebraic reals. It is countable and infinite because the integers already occur. It therefore misses uncountably many real numbers. These are precisely the transcendental numbers. We proved existence in abundance even though the argument never had to name a particular example.

#practice[
+ Give an integer polynomial having $1+sqrt(3)$ as a root. What other real root does your polynomial have?
+ Why is the zero polynomial forbidden? Why would arbitrary real coefficients also undermine the argument?
+ Explain how to obtain a list without repetitions when one number solves many equations.
+ Prove every nonempty open interval contains uncountably many transcendental numbers. Can it also contain infinitely many algebraic numbers?
+ A friend says every real number must have a unique finite description in a fixed finite alphabet. Decide whether this is possible, without restricting the descriptions to polynomials.
][
+ The equation $(x-1)^2=3$ gives $x^2-2x-2=0$. The other root is $1-sqrt(3)$. Both satisfy the original squared equation.
+ Every real number solves the zero polynomial. If real coefficients were allowed, $x-a$ could name any real $a$ using $a$ itself as data. The supply of coefficient lists would already be uncountable.
+ For each polynomial append its roots in increasing order, omitting any that have appeared earlier. Every algebraic number has some finite first position because each previous polynomial has only finitely many roots. This is an existence argument for a list.
+ The interval is uncountable. Its algebraic part is countable. A countable transcendental part would give a countable union of two countable sets, a contradiction. There are also infinitely many rationals there by repeated application of density, and all are algebraic.
+ No. Each finite description has an index in the length-ordered list. If each permitted description identifies just one number, only countably many numbers can be named, while the reals are uncountable. The obstruction is the size of the collection of finite descriptions.
]
