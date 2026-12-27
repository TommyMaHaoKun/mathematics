#import "../press.typ": *
#show: course.with("algorithms", 14, 17, [What makes a set of instructions finish, give the right answer and stay fast as a book fair grows?])
#start[You can compare numbers, read tables, solve simple inequalities and calculate powers of two. You can work through the instructions with pencil and paper.][You will trace and prove algorithms, compare how their work grows, and combine sorting, route finding and scheduling to plan a day of book deliveries.]

#let program(body) = block(width: 100%, above: 1em, below: 1em, inset: (x: 1em, y: .78em), fill: wash, breakable: false)[
  #set text(size: 1.08em)
  #set par(leading: .36em)
  #body
]

= The first lightest box

A school book exchange has six boxes on a bench. A volunteer wants the lightest one for a short trip. If two boxes tie, take the first one from the left. Look at the weights below. Which position will you give the volunteer? How would you make the same choice if a curtain revealed only one box at a time?

#plate[
  #image("../art/algorithms-boxes.svg", width: 99%, alt: "Boxes numbered 0 through 5 from the left have weights 8, 5, 3, 6, 3 and 7 kilograms. Box 2 is the first of the two lightest.")
][Position 2 holds a three-kilogram box. Another box weighs the same. The position, the weight and the number of boxes are different kinds of answer.]

An *algorithm* is a precise procedure that takes allowed inputs, carries out a sequence of steps and finishes with the required result. A *specification* says what inputs are allowed and what a correct result must be. Writing it first can change the steps you choose.

#idea[The box specification][
  The input is a finite list A of nonnegative weights in bench order. Return the position of the first box of minimum weight. For an empty list return the special answer NONE. Leave the list unchanged.
]

We number positions from zero. A list of length $n$ has positions from $0$ to $n-1$. We write `A[i]` for the value at position $i$. In the picture `A[2]` is 3. There is no `A[6]`.

== Keep a champion

With the curtain in place, remember the position and weight of the lightest box so far. Replace that choice only for a strictly lighter box. If we can read any list position again, remembering its position is enough.

#program[
```
firstLightest(A)
    n ← length(A)
    if n = 0
        return NONE
    best ← 0
    i ← 1
    while i < n
        if A[i] < A[best]
            best ← i
        i ← i + 1
    return best
```
]

These instructions are *pseudocode*. Read `←` as “store the value on the right in the name on the left.” Thus `i ← i + 1` increases $i$ by one. The symbol `=` in a test asks whether values agree. Indented lines belong to the test or loop above them. A *while* loop repeats its indented body while its test is true, checking before each pass. A *return* ends the procedure.

#plate[
  #image("../art/algorithms-prefix.svg", width: 96%, alt: "After four entries, best points at position 2, whose value is 3. The next position i is 4, also holding 3. Two entries remain.")
][Before position 4 is examined, the line separates the examined prefix from the remaining entries.]

#worked[Follow the tie][
  Begin with position 0. At position 1 the weight 5 beats 8, and at position 2 the weight 3 beats 5. Then 6 is heavier. At position 4 the test is $3<3$, which is false. Position 2 keeps its place. Finally 7 is heavier. Now $i=6$, the loop stops, and we return 2.
]

#pagebreak()
== A proof that survives a longer list

A trace follows one input. To prove that the same procedure works for every allowed list, look for a statement that holds before each loop test. Such a statement is a *loop invariant*. The prefix of length $i$ means the first $i$ entries, at positions $0$ through $i-1$.

#idea[What we know at the curtain][
  At each loop test, $1<=i<=n$ and `best` is the position of the first minimum in the prefix of length $i$.
]

*Start.* The empty list has already returned NONE. For a nonempty list the prefix of length one contains only position 0. It is the first minimum there.

*Preserve.* Suppose the statement holds and $i<n$. Both positions we read are valid. A strictly lighter new weight is the unique minimum of the enlarged prefix. Otherwise the old first minimum stays first, including on a tie. Increasing $i$ by one makes the statement true for the next test.

*Finish.* The integer $n-i$ begins nonnegative and falls by one on every pass. It cannot fall forever. At exit, $i>=n$, and the invariant gives $i<=n$. So $i=n$. The prefix is the full list, and our returned position satisfies the specification. No instruction writes to A.

#practice[
+ Trace the algorithm on weights 9, 4, 4, 2, 2, 3. Record `best` after each new position, including the initial choice.
+ How many weight comparisons occur for an empty list, for a single box, and for $n>=1$ boxes? Count only comparisons between two weights.
+ A volunteer changes the inner test to `A[i] ≤ A[best]`. Give the shortest list that exposes the change. What new tie rule does it implement?
+ Suppose the line increasing $i$ is indented under the inner test. Find an input on which the procedure runs forever. Explain why the old termination argument fails.
+ A box is visible only once, and its weight can never be read again. Describe a version that still returns the first lightest position, using only a fixed number of stored values.
][
+ Start at position 0. Position 1 beats it and position 2 ties the new minimum. Position 3 is strictly lighter, position 4 ties it and position 5 is heavier. The record is $0,1,1,3,3,3$. Return 3.
+ An empty list returns immediately. One box skips the loop. Both use zero weight comparisons. For $n>=1$ each position after the first gets one comparison, giving $n-1$.
+ Two equal weights, such as 4 and 4, are enough. Position 1 replaces position 0. A shorter list has no tie. Replacing the old choice whenever the same minimum reappears gives the last minimum.
+ On 2, 5 the first comparison fails. With the extra indentation $i$ stays at 1, so the same comparison repeats forever. The quantity $n-i$ no longer decreases on every pass.
+ Keep the current position, the winning position and its weight. If no box appears, return NONE. Otherwise store the first box as winner. For each later box, compare its visible weight to the saved weight. On a strict improvement update both winning fields. Advance the current position after every box. The saved weight always belongs to the saved winner, so the same prefix proof applies.
]

= Counting work

With six boxes it is easy to find the lightest one. What changes when there are 6,000 boxes? A stopwatch depends on the person or machine carrying out the procedure. A count of weight comparisons lets us compare methods before we build them.

Suppose a second volunteer suggests comparing every pair. Cross out the heavier box each time. On a tie cross out the later one. For this experiment compare even pairs involving a crossed-out position. The first minimum wins every comparison involving it. Every other position loses to that first minimum at least once. This method works. How much work does it use?

#plate[
  #image("../art/algorithms-pairs.svg", width: 94%, alt: "Six by six table of positions. Dots appear only when the column index exceeds the row index. The row counts are 5, 4, 3, 2, 1 and 0.")
][Count a pair only in the row of the earlier position. Comparing a box with itself would land on the slashed diagonal.]

For a list of length $n$, the first box meets $n-1$ others, the next meets $n-2$ new opponents, and so on. In the full square of $n^2$ cells, discard the $n$ diagonal cells and take one of the two equal triangles. For $n>=1$ we get

$ "all pairs" = (n(n-1))/2, quad "champion scan" = n-1. $

At 6,000 boxes these are 17,997,000 comparisons and 5,999 comparisons. The pair method does three thousand times as many weight comparisons as the scan.

#pagebreak()
== What counts as one step?

In a simple *cost model* we count one step for a basic operation such as reading a list position, comparing two ordinary numbers, assigning a value or adding two small integers. We assume numbers and positions fit in one storage slot, and we can go directly to any position in a list. Reading a whole page of text or copying $n$ records requires counting the smaller operations involved.

The comparison count was useful because one pass of the champion loop does at least one comparison and at most a fixed number of basic operations. Doubling the length roughly doubles the total work. In the pair method each comparison also takes bounded work, but doubling the length roughly quadruples the number of comparisons.

#plate[
  #image("../art/algorithms-work.svg", width: 94%, alt: "A graph shows 15 comparisons for one scan at 16 boxes, and 120 for every pair. The scan grows along a straight line while the pair count bends upward.")
][At eight boxes the counts are 7 and 28. At sixteen boxes they are 15 and 120. The ratios get closer to two and four for larger inputs.]

== Upper bounds and tight bounds

Let $T(n)$ be a nonnegative work count. For a comparison function $g(n)$ positive for sufficiently large $n$, we write $T(n)=O(g(n))$ if there are constants $C>0$ and $N$ such that

$ T(n)<=C g(n) quad "for every" n>=N. $

The letter O stands for an upper bound on growth. The constant $C$ and the threshold $N$ must be fixed independently of $n$.

A *tight bound*, written $T(n)=Theta(g(n))$, also requires a positive constant $c$ with $c g(n)<=T(n)$ for every $n>=N$. Read $Theta$ as “theta.” The count stays between two fixed positive multiples of $g(n)$ once $n$ is large enough.

#pagebreak()
#worked[Trap a count between two curves][
  For $n>=2$, we have $n/2<=n-1<=n$. The scan count $n-1$ is therefore $Theta(n)$, called linear growth. Multiplying both sides of the bounds by $n/2$ gives
  $ n^2/4 <= (n(n-1))/2 <= n^2/2. $
  The all-pairs count is $Theta(n^2)$, called quadratic growth. It cannot be $O(n)$. For any proposed $C$ and $N$, choose an integer $n>=N$ with $n>4C$ and $n>=2$. Then $n^2/4>C n$, so even the lower bound exceeds the proposed upper bound.
]

A linear count also has the valid upper bound $O(n^2)$. That looser statement hides useful information. And a growth bound alone does not settle a race at every input size. For $n=10$, $100n$ exceeds $n^2$. For $n=1,000$ the order reverses.

== Which inputs and how much storage?

To find the first box weighing exactly 5, a scan can stop at the first match. It makes just one weight test when the first box matches. If the weight is missing, it makes $n$. The *worst case* is the largest count for a given length. An average would need a rule saying how likely the different inputs are.

The champion scan keeps a fixed number of positions and counters. Its *auxiliary space*, the extra storage beyond the input and required output, is $Theta(1)$. The pair method as described keeps one cross-out mark per position. Its marks use $Theta(n)$ slots. Time and storage are separate resources.

#practice[
+ For 20 boxes compute both comparison counts. How many more comparisons does each method need if a twenty-first box arrives and you rerun it on the longer list?
+ A loop visits positions $0$ through $n-1$. For each position it checks exactly the same three shelves. Is the number of shelf checks linear or quadratic? Give the exact count.
+ Show that $T(n)=4n+13$ is $Theta(n)$ by giving explicit constants. At what positive integer $n$ does $n^2$ first exceed $4n+13$?
+ A lookup scans a list from the start. The requested item occurs once and each of the $n>=1$ positions is equally likely. Find the mean number of tests. How does the answer change if the item is missing half the time and otherwise uniformly placed?
][
+ The scan uses 19 and the pair method uses $(20 times 19)/2=190$. With 21 boxes they use 20 and 210. The increases are one and 20. The new box adds exactly one pair with each old box.
+ The inner count is a fixed three, so there are $3n$ checks. This is linear. Two nested loops need not give quadratic growth when the inner length stays fixed.
+ For $n>=1$, $4n<=4n+13<=17n$. Take $c=4$, $C=17$, $N=1$. Testing positive integers through 6 gives $n^2<=4n+13$, with $36<37$ at 6. At 7 we have $49>41$, the first reversal.
+ Position 0 costs one test, position 1 costs two and so on up to $n$. The mean of $1,2,...,n$ is $(n+1)/2$ by pairing the first and last terms. If the item is missing half the time, half the weight goes to a full scan of $n$ tests. Averaging the two cases gives #box[$(n+(n+1)/2)/2=(3n+1)/4$].
]

= Find the first possible shelf

Ten shelves have weight limits in nondecreasing order, so the numbers never go down. You need the first shelf strong enough for a six-kilogram box. Some limits repeat. If no shelf works, return the number of shelves. That answer lies just beyond the last valid position.

For a sorted list A and a target $t$, the *lower bound position* is the first position with value at least $t$, or $n$ if there is none. The word “first” matters. Finding any shelf marked 6 could skip a perfectly good earlier shelf.

#plate[
  #image("../art/algorithms-boundary.svg", width: 100%, alt: "The list is 2, 3, 4, 6, 6, 6, 8, 9, 12, 14. Middle positions 5, 2, 4 and 3 are examined. The final boundary between positions 2 and 3 gives the answer 3.")
][Faded entries are too small. Dark cells qualify. The white cells are undecided, with the next middle test marked in rust.]

The two markers `lo` and `hi` enclose the undecided entries. The left marker includes position `lo` and the right marker stops *before* position `hi`. This is a half-open range, written `[lo, hi)`. Its length is $h-l$ if the markers are at $l$ and $h$. When the markers meet there are no undecided entries left.

== Cut the range in half

Inspect a middle entry. If it is too small, sorted order tells us that all earlier entries are also too small. Otherwise this entry and all later entries qualify. In each case we learn something about a whole block of positions from a single test.

#program[
```
lowerBound(A, t)
    lo ← 0
    hi ← length(A)
    while lo < hi
        mid ← lo + floor((hi - lo) / 2)
        if A[mid] < t
            lo ← mid + 1
        else
            hi ← mid
    return lo
```
]

Here `floor` rounds down to an integer. The `else` branch runs when the preceding test is false. For a nonempty range the chosen position satisfies `lo ≤ mid < hi`, so it is safe to read.

#worked[Why a match stays on the right][
  In the picture the first middle entry is at position 5. Its value is 6. That qualifies, but positions 3 and 4 might qualify too. Set `hi` to 5. Later the middle is at position 2 with value 4. Discard positions 0 through 2 by setting `lo` to 3. The next two tests both find 6, moving `hi` to 4, then 3.

  The answer is the boundary 3. Position 3 was removed from the undecided range by the last test. We kept the information that everything at or to the right of the boundary qualifies.
]

== Why binary search works

At every test we maintain `0 ≤ lo ≤ hi ≤ n`. Every entry strictly before `lo` is too small. Every entry from `hi` onward qualifies. At the start both claims concern empty stretches. Each update preserves the two claims by sorted order, and the markers stay in bounds.

The number of undecided positions strictly decreases on either branch. Thus the loop finishes. When `lo = hi` all earlier entries are too small and every remaining entry qualifies. The common marker gives exactly the required answer. An empty list starts with both markers at zero and returns zero without reading any entry.

#pagebreak()
== How many middle tests?

If there are $m$ undecided entries, either branch leaves at most $floor(m/2)$. For example, ten entries can shrink to five, two, one and zero. A list of length 1,024 can shrink as follows.

$ 1024,512,256,128,64,32,16,8,4,2,1,0. $

The *base-two logarithm* $log_2 n$ is the exponent giving $n$ as a power of two. Since $2^10=1024$, $log_2 1024=10$. Ten halvings bring us down to one entry, which still takes a final test.

For $n>=1$, let $k$ satisfy $2^k<=n<2^(k+1)$ with $k$ an integer. Then $k=floor(log_2 n)$. After $k+1$ halvings the remaining length is less than one, hence zero. The bound of $k+1$ tests is attained when every entry qualifies, since the left half kept each time has length exactly $floor(m/2)$. The worst-case work grows as $Theta(log_2 n)$ for large $n$, assuming direct access to each middle entry.

#idea[What a search result can tell you][
  To check whether $t$ appears, call `lowerBound(A, t)` and name its answer $p$. First check $p<n$. Only then read `A[p]` and compare it with $t$. The value at $p$ can be greater than $t$ even when $p$ is a valid position.
]

#practice[
+ Trace the search on the pictured shelf limits for targets 5 and 15. List the middle positions in order. Which results are valid shelf positions?
+ Change one comparison to find the first entry *strictly greater* than $t$. Use both searches to count how many shelves have limit exactly 6.
+ Run the original procedure on the unsorted limits 8, 1, 2 for target 7. Which step discards a working shelf?
+ A programmer changes `lo ← mid + 1` to `lo ← mid`. Give a one-entry input on which this loops forever.
+ A list contains 1,000 entries. Find the worst-case number of middle tests. If each test has only two outcomes, can nine tests always distinguish all 1,001 possible boundary positions?
][
+ For 5 the tests visit 5, 2, 4 and 3. Positions 5, 4 and 3 qualify, while 2 is too small, giving 3. For 15 the tests visit 5, 8 and 9, all too small. The return value 10 lies beyond the list. Only 3 is a valid shelf position.
+ Change the inner comparison to `A[mid] ≤ t`. We now discard all values at most $t$ on the left. For 6 the original search gives 3 and the new search gives 6. The equal entries form the range from 3 up to, but excluding, 6. There are $6-3=3$ of them.
+ The first middle position is 1, whose limit is 1. Setting `lo` to 2 discards the workable 8 at position 0. The last test discards 2 as well and returns 3. The inference about earlier entries required sorted order.
+ With one entry 4 and target 5, the middle position is 0. Its value is too small, so the altered procedure sets `lo` to 0 again. Neither marker moves.
+ Since $2^9=512<=1000<1024=2^10$, the worst case uses ten tests. A tree of nine two-outcome tests has at most $2^9=512$ results, even if some branches stop early. A list of distinct even numbers and targets in the intervening gaps, or beyond the ends, can require any of 1,001 different positions. Nine such tests cannot always decide the answer.
]

= Sort a growing row of cards

A return tray holds five cards marked 4A, 2B, 4C, 1D and 3E. The digit gives the shelf number. The letter tells us which card it is. Sort by shelf number, keeping requests for the same shelf in arrival order.

A sorting procedure should put the keys, here the shelf numbers, in nondecreasing order. It must also leave us with exactly the records we started with, each included as often as it appeared. Otherwise a procedure could write five copies of 1D and claim success because the digits never decrease.

A sort is *stable* if records with equal keys stay in their original relative order. For example, 4A must come before 4C. This rule matters when the cards already carry information in their order, such as each request's place in a waiting line.

#plate[
  #image("../art/algorithms-insert.svg", width: 94%, alt: "Five rows show a sorted prefix growing. Inserting 2B, 4C, 1D and 3E takes 1, 0, 3 and 2 shifts. The final order is 1D, 2B, 3E, 4A, 4C.")
][The vertical marker sits just after the sorted prefix. At each step the newly inserted card is outlined in rust.]

Begin with the first card as a sorted prefix of length one. Pick up the next card. Slide larger cards in the prefix one place to the right until the held card fits. Insert it in the gap. This is *insertion sort*.

== What can go wrong during a move?

Sliding cards in a list usually means copying a value over another value. Imagine moving 4C to the right before picking up 3E. The only copy of 3E would vanish. Save the next card first, then regard its former position as a gap. The gap can hold an old value while we work. Ignore that value until we refill the gap.

#plate[
  #image("../art/algorithms-gap.svg", width: 95%, alt: "Holding card 3E away from the tray, shift 4C right, then shift 4A right. The gap moves from position 4 to 3 to 2. Place 3E in the gap.")
][Position $j$ is free for the next write. The last move fills it with the held card. The old value at a gap has no role in comparisons.]

#program[
```
insertionSort(A)
    for i from 1 to length(A) - 1
        held ← A[i]
        j ← i
        while j > 0 and key(A[j-1]) > key(held)
            A[j] ← A[j-1]
            j ← j - 1
        A[j] ← held
```
]

A *for* loop here visits successive integers, including both endpoints. It has no passes if the start exceeds the end. For a list of length zero or one this procedure does nothing. For `and`, test the left condition first. If it is false, skip the right condition. This keeps us from reading position $-1$ when the gap reaches the front.

== Prove the two loops work together

Before pass $i$ of the outer loop, the first $i$ cards are the original first $i$ cards, stably sorted. The rest are still in their original positions. This holds at $i=1$.

Inside a pass, ignore the gap at $j$ and include the held card in our inventory. Each shift fills the gap from its left and creates a new gap there. Thus the inventory stays unchanged. The cards shifted so far are all larger than the held card and keep their order. The gap moves left, so the inner loop must stop.

#pagebreak()
When it stops, either the gap is at the front or its left neighbor has key at most the held key. The earlier prefix was sorted, so all cards before the gap are small enough. Fill the gap. Only strictly larger cards moved past the held card, so earlier equal cards still precede it. The outer invariant now holds for one more card. At the end the prefix is the whole tray.

== Count shifts by counting inversions

An *inversion* is a pair of positions in which the earlier key is strictly larger. In our tray 4A forms three inversions with 2B, 1D and 3E. Card 2B forms one with 1D. Card 4C forms two with 1D and 3E. Six in total.

Each inversion is resolved by one shift when the later card is inserted. A pair in the right order never needs that shift. Thus the total number of shifts equals the initial inversion count $I$.

#worked[When does insertion sort pay?][
  A sorted tray has no inversions. With distinct keys in decreasing order every pair is inverted, giving $(n(n-1))/2$ shifts. Each outer pass uses constant work plus constant work per shift, so total work for $n>=1$ is $Theta(n+I)$. This is linear on already sorted data and quadratic in the worst case. The procedure changes the tray in place and needs just a constant number of extra slots.
]

#practice[
+ Trace the sorted prefixes for 3A, 1B, 2C, 1D. Count shifts on each pass. Check your total by listing the inverted pairs.
+ What happens to 4A and 4C if the inner test shifts on equality too? Does the output still have nondecreasing keys?
+ On the five-card example count key comparisons, including comparisons that stop the inner loop. Explain why the count differs from six.
+ A sorted tray of 100 cards gets one new card at the end with a key strictly smaller than all others. How many shifts are needed? Would a binary search for the correct gap reduce that number?
][
+ Start with 3A. Then the prefixes are 1B, 3A after one shift, 1B, 2C, 3A after one more, and 1B, 1D, 2C, 3A after two more. Card 3A inverts with 1B, 2C and 1D. Card 2C inverts with 1D. Those four pairs account for all four shifts.
+ When 4C is inserted it pushes 4A to the right. Later cards cannot restore their order. The keys remain nondecreasing, but the two equal cards are reversed, so the new sort loses stability.
+ Inserting 2B takes one key comparison. Inserting 4C tests 4A and stops, also one. Inserting 1D uses three successful comparisons, then $j=0$ stops the loop. Inserting 3E uses two successful comparisons and one failed comparison with 2B. The total is $1+1+3+3=8$. Only the six successful tests shift a card.
+ Each old card is larger than the new one, giving 100 inversions and 100 shifts. Binary search could find the gap with fewer comparisons. In a consecutive array each of the old cards still has to move right by one position.
]

= Merge two sorted trays

On the last day of the exchange two volunteers each sort a tray of cards. How can we combine their work? The trays are *runs*, stretches already in sorted order. We can always see the first remaining card in each run.

#plate[
  #image("../art/algorithms-merge.svg", width: 100%, alt: "The left run is 1B, 4A, 4C, 8D. The right run is 2E, 4G, 5H, 6F. Solid and dashed arrows track the two runs into one sorted output. The three 4s appear in order A, C, G.")
][The left run came first in the original list. The order inside each run survives the merge. Trace the three equal keys.]

The smallest key remaining in either run is sitting at its front. Compare the two fronts, append the smaller card to an output tray and advance only that front. If they tie, choose the left front. When one run is empty the rest of the other can go straight into the output.

#worked[Which comparisons matter?][
  Begin with 1B against 2E. Take 1B, leaving 2E still available. Next take 2E ahead of 4A. On two ties take 4A, then 4C, from the left. Now 8D faces 4G, then 5H, then 6F. Take those three from the right. Copy 8D into the last slot. Eight cards needed seven comparisons.
]

For two runs of lengths $p$ and $q$ with $p+q>0$, at most $p+q-1$ front comparisons suffice. Each comparison outputs one card. By the time one card remains, at least one run must be empty.

== Keep the output prefix correct

Here `append` places a card into the next free output slot. We allocate enough slots before starting. Two indices record how many cards have left their original runs. For stability we assume all of L originally preceded all of R.

#program[
```
merge(L, R)
    p ← length(L)
    q ← length(R)
    B ← empty tray with p + q slots
    i ← 0
    j ← 0
    while i < p and j < q
        if key(L[i]) ≤ key(R[j])
            append L[i] to B
            i ← i + 1
        else
            append R[j] to B
            j ← j + 1
    for a from i to p - 1
        append L[a] to B
    for b from j to q - 1
        append R[b] to B
    return B
```
]

At each loop test, B contains exactly the first $i+j$ cards of the desired stable output. They come from the first $i$ of L and the first $j$ of R. This holds at zero. The next card has to be one of the two fronts because the runs are sorted. Our comparison chooses the correct front, including on a tie. Advancing its index preserves the claim and reduces the number of unprocessed cards. When either run ends, copying the remaining suffix completes the required order.

== A procedure that calls itself

To sort a whole list, split it into two consecutive pieces, sort each piece, then merge. Sorting each piece sounds like the original problem. The crucial change is size. Each piece is smaller, until the answer is immediate. This is *recursion*.

#program[
```
mergeSort(A)
    n ← length(A)
    if n ≤ 1
        return a copy of A
    m ← floor(n / 2)
    L ← mergeSort(A[0:m])
    R ← mergeSort(A[m:n])
    return merge(L, R)
```
]

The notation `A[u:v]` selects positions from $u$ through $v-1$. The split makes lengths $floor(n/2)$ and $n-floor(n/2)$, both less than $n$ when $n>=2$.

#plate[
  #image("../art/algorithms-halves.svg", width: 96%, alt: "At the top, eight single cards have keys 4, 1, 4, 8, 2, 6, 4, 5. They merge into four pairs, two runs of four and one sorted run of eight.")
][The top row shows the original list. Arrows show which pieces merge after each split has been carried down to single cards. Each row contains eight records. Only their keys are shown.]

A list of length zero or one is already in stable order. Assume the procedure works for every shorter length than $n>=2$. Both calls return correctly sorted copies by that assumption. The merge proof gives the stable combination, since the entire left half preceded the right half. This proves correctness by induction on length. Each chain of calls terminates because the lengths decrease to the base case.

== Count the work by levels

With $n=2^k$ cards, there are $k$ merge levels. Each level writes $n$ cards in total, even though the number of trays changes. The work per level is $Theta(n)$, including the comparisons, and there are $n$ one-card base cases. Thus the work is $Theta(n log_2 n)$ for $n>=2$.

For other lengths, the pieces on a level split into nearly equal halves. Splitting sizes $s$ and $s+1$ gives child sizes from $floor(s/2)$ to $ceil((s+1)/2)$, differing by at most one. The ceiling rounds up. So the sizes on a level continue to differ by at most one.

After $j$ full splits the average size is $n/2^j$. While this is at least two, every piece still splits. At depth $floor(log_2 n)$ the sizes are one or two, so at most one more split is needed. We get $floor(log_2 n)$ full merge levels and at most one partial level. The same growth bound holds.

#pagebreak()
== Which trays are in use together?

The picture shows all levels at once. A program can release the two input runs of a merge when its output is ready. Suppose it visits the left half fully before starting the right and uses positions to describe the slices. Completed runs waiting for their partners cover disjoint cards. Their lengths sum to at most $n$. During a merge the new output needs at most $n$ more slots. The active chain of calls needs only a fixed number of counters per level. Thus linear extra storage suffices.

#worked[Count live slots for eight cards][
  Suppose the left run of four is waiting. When the two right pairs merge, four cards wait, four cards sit in those pairs and four new output slots are ready. That makes 12 slots. During the final merge the two runs use eight slots and the output needs eight more. The peak is 16 card slots beyond the original, including the final output. Adding all the writes across all levels would count some storage repeatedly.
]

#practice[
+ Merge the left run 1A, 3B, 3C, 9D with the right run 2E, 3F. Show the output and count the front comparisons.
+ Trace the splits and merges of the five keys 7, 2, 4, 1, 3. How many times in total are cards written by merges?
+ For 16 cards, bound the number of front comparisons by adding the separate bounds at each level. Compare this with the largest possible number of insertion-sort shifts.
+ During a merge, a right front has smaller key than the left front. How many inversions between the two runs does this right card make with remaining left cards? Use this to count cross-run inversions in the opening picture.
][
+ Take 1A, 2E, 3B, 3C and 3F, in that order, one comparison each. On the two ties the left front wins. The right run is now empty, so copy 9D without comparison. There are five comparisons.
+ Split into $(7,2)$ and $(4,1,3)$. The left piece gives $(2,7)$ from two singletons. The right splits into 4 and $(1,3)$. Merge 1 and 3, then merge 4 with them to get $(1,3,4)$. The final run is $(1,2,3,4,7)$. Merge sizes are 2, 2, 3 and 5, giving 12 writes.
+ There are eight merges of size two, four of size four, two of size eight and one of size sixteen. The comparison bound is $8 times 1+4 times 3+2 times 7+15=49$. Insertion sort can shift $(16 times 15)/2=120$ times. The counts describe different operations, so include copying costs too when comparing complete procedures.
+ If the left front is larger, every remaining left card is larger and originally preceded the right card. Add the number of left cards remaining. In the picture 2E adds three. The ties go left. Then 4G, 5H and 6F each add one inversion with 8D. The total is six. Each cross-run inversion is counted when its right member is taken.
]

= Who leaves the waiting line?

Requests A, B and C arrive in that order. A volunteer piles the forms on a desk, then picks up the top form. Another volunteer gives the customers numbered tickets and serves the earliest ticket. Both volunteers have the same three requests. Who gets served first?

#plate[
  #image("../art/algorithms-waiting.svg", width: 98%, alt: "A stack holds A at the bottom, B in the middle and C at the top, where both additions and removals occur. A queue has A at the front, then B and C. Add at the back, remove at the front.")
][A stack next removes C. A queue next removes A. Ask which end is accessible before choosing a structure.]

A *data structure* organizes information so certain operations are convenient. A *stack* adds by pushing and removes by popping at the same end. The last item pushed is the first one out. A *queue* adds at the back by enqueuing and removes from the front by dequeuing. The first item in is the first one out.

A stack is useful for undoing changes in reverse order. It also describes the active calls in merge sort. A call waits while a smaller call does its work. The most recent unfinished call is the one we resume first when its child returns.

== A stack for matched symbols

A volunteer uses round and square brackets to group notes. The symbols `([])` fit together. The sequence `([)]` uses the same number of each kind of bracket but closes them in the wrong order. Which opener must a closing bracket match?

#program[
```
balanced(symbols)
    S ← empty stack
    for each symbol x in reading order
        if x is an opening bracket
            push x onto S
        else
            if S is empty
                return false
            y ← pop from S
            if y and x have different bracket types
                return false
    return whether S is empty
```
]

The input here contains only opening and closing brackets. After every accepted prefix, the stack holds exactly the opening brackets still waiting to close, in order of appearance. A new opener goes on top. A closer must match the top opener, since any more recent group must close before an earlier one. A closer with no opener, or the wrong type, makes correct nesting impossible.

#worked[How the stack detects a crossing][
  On `([)]` push the round opener, then the square opener. The round closer now meets a square opener on top. Stop with false. On `([])` the square closer removes the square opener, and then the round closer removes the round opener. The stack is empty at the end. The final check matters for a string such as `(()`.
]

Each symbol causes at most one push or pop. With one slot per possible opener available, stack operations take constant work. A full scan takes linear work and the stack can hold as many entries as there are symbols.

== A queue without sliding all the records

If a queue of $m$ cards occupies the first $m$ slots of a tray, removing the first card and sliding all others forward costs $m-1$ moves for $m>=1$. Emptying it adds the counts from $m-1$ down to zero. This is the same total as the number of pairs, $(m(m-1))/2$ moves. Instead let the position of the front change.

#plate[
  #image("../art/algorithms-ring.svg", width: 91%, alt: "Six array slots in a ring. The queue starts with C at slot 4 and continues with D at 5, E at 0 and F at 1. Slots 2 and 3 are free. Slot 2 is next to receive an entry.")
][The slots of a circular queue are ordinary positions. After the last position, continue at position zero.]

Let $c>0$ be the capacity and let `front` and `size` start at zero. The expression `a mod c` is the remainder after dividing a nonnegative integer $a$ by $c$. Thus `8 mod 6` is 2. For each offset $k$ from zero through `size - 1`, the queue entry at that offset occupies slot `(front + k) mod c`.

#program[
```
enqueue(x)
    if size = c
        return FULL
    A[(front + size) mod c] ← x
    size ← size + 1

dequeue()
    if size = 0
        return EMPTY
    x ← A[front]
    front ← (front + 1) mod c
    size ← size - 1
    return x
```
]

The two operations share the same tray and counters. In an empty queue, the first write is at `front`. Otherwise the next write follows the last item. When `size < c`, that slot is free because fewer than $c$ consecutive positions are in use. Removing the front decreases every remaining offset by one. The formula for occupied slots stays true. Old data in unused slots is simply ignored.

== Growing a tray

What if the queue may outgrow the tray? When full, allocate twice as many slots. Copy the live entries in queue order to the new tray starting at zero. Reset `front` to zero, keep `size` unchanged, and then enqueue normally.

#plate[
  #table(columns: 4, align: center,
    [Arrival], [Old capacity], [New capacity], [Cards copied],
    [2], [1], [2], [1],
    [3], [2], [4], [2],
    [5], [4], [8], [4],
    [9], [8], [16], [8])
][Start with one empty slot and only add cards. Arrival 9 triggers a copy of the eight old cards, followed by the ordinary write.]

One growth step can take linear work. Over a sequence of $m>=1$ additions from an empty one-slot tray, the growth copies total $1+2+4+...+b$ if the last old capacity was $b$. Doubling this sum and subtracting the original sum leaves $2b-1$. Since $b<m$, fewer than $2m$ cards were copied, besides the $m$ ordinary writes. With no growth there are zero copies.

The total work is linear in $m$, including allocation if preparing each slot costs constant work. This gives a constant *amortized cost* per addition. The argument bounds the whole sequence, without assuming the arrivals are random.

#practice[
+ Start empty. Add A and B, remove one item, add C, then remove twice. Give the removal order for a stack and for a queue.
+ Trace the bracket checker on `[()[]]` and `[(()]`. Give the stack contents just before each closing square bracket.
+ From the circular queue shown, remove two entries, then add G, H and I. Give the physical slots, front, size and logical queue order.
+ Begin with one empty slot and make 20 additions without removing. How many old entries get copied by doubling? Compare with growing by one slot every time the tray fills.
+ In a circular queue with capacity six, the next write position and the front position are both zero. Explain why the two positions alone do not tell us whether an enqueue is allowed.
][
+ A stack pops B, then C, then A. Each is the most recent entry still present. A queue removes A, then B, then C, preserving arrival order.
+ For `[()[]]` the round pair cancels. Just before the first square closer the stack holds two square openers. Before the second it holds one. The result is true. For `[(()]` the inner round pair cancels. The stack holds a square opener below a round opener before the square closer. The types clash, giving false.
+ Remove C and D from slots 4 and 5. The front is now 0. E and F remain at 0 and 1. Add G, H and I at 2, 3 and 4. Slot 5 is unused. The size is five and the logical order is E, F, G, H, I.
+ Doubling copies $1+2+4+8+16=31$ old entries. Growing by one copies $1+2+...+19=190$. The 20 ordinary writes are extra in both cases.
+ Both a size of zero and a size of six give `(0 + size) mod 6 = 0`. The empty queue can accept an item. The full one must refuse it or grow. Tracking the size resolves the ambiguity.
]

= Routes with the fewest crossings

The school has several buildings connected by covered walks. On a rainy day a volunteer is willing to cross at most three walks while carrying a box from S. Which buildings can receive boxes? Can you give the volunteer an actual route to each one?

#plate[
  #image("../art/algorithms-walks.svg", width: 99%, alt: "S joins A and B. A joins C and D. B joins D and E. C joins F, D joins F and T, E joins T and F joins T. U is isolated. All walks allow travel both ways.")
][Each link costs one crossing. The physical length of a line on this map has no effect on the count.]

Make a *graph* by using a vertex for each building and an edge for each walk. Two vertices joined by an edge are *neighbors*. A path follows edges between successive vertices without repeating any vertex. A shortest route by number of edges can always be a path, since returning to the same vertex lets us cut out the intervening detour.

Write an *adjacency list* of neighbors at each vertex. In alphabetical order the list at A is C, D, S. At D it is A, B, F, T. The list at U is empty. An undirected edge such as AD appears twice, as D on the list at A and A on the list at D.

== Spread out from S

The source S needs zero crossings. Its neighbors need just one. Explore all of those neighbors before exploring any vertex two steps away. A queue keeps the older discoveries ahead of the newer ones. This is *breadth-first search*, or BFS.

#program[
```
breadthFirst(neighbors, source)
    for each vertex v
        dist[v] ← ∞
        parent[v] ← NONE
    Q ← empty queue
    dist[source] ← 0
    enqueue source into Q
    while Q is not empty
        u ← dequeue from Q
        for each v in neighbors[u]
            if dist[v] = ∞
                dist[v] ← dist[u] + 1
                parent[v] ← u
                enqueue v into Q
    return dist, parent
```
]

Here $infinity$ marks a vertex not yet discovered. On finding a new vertex, record its distance and the vertex that found it *before* enqueuing. The next encounter with it will then be recognized. Every vertex can enter the queue at most once, even when several routes reach it.

#plate[
  #table(columns: 3, align: center,
    [Removed], [New discoveries], [Queue afterward],
    [S], [A, B], [A, B],
    [A], [C, D], [B, C, D],
    [B], [E], [C, D, E],
    [C], [F], [D, E, F],
    [D], [T], [E, F, T],
    [E], [none], [F, T],
    [F], [none], [T],
    [T], [none], [empty])
][The front is on the left. When B examines D, the distance at D is already finite. The queue never needs two copies of D.]

#plate[
  #image("../art/algorithms-layers.svg", width: 99%, alt: "The layers are S, then A and B, then C, D and E, then F and T. Solid arrows go from each parent to its discovery. Dashed edges were not needed. The route S, A, D, T is highlighted.")
][The column headings are crossing counts. A dash at U indicates no route from S.]

#worked[Recover a route from the parent entries][
  Begin at T. Its parent is D, whose parent is A, whose parent is S. Read the chain backward to obtain S, A, D, T. Each reversed step follows an actual walk. There are three steps because each parent has distance one less than its child. The same process works for every reached vertex. U never entered the queue.
]

== Why the first distance is already best

The queue processes vertices in layers. Initially it contains just the source. While processing a layer numbered $d$, every newly discovered neighbor gets number $d+1$ and goes to the back. None can be processed until all remaining vertices numbered $d$ have left. The next layer is now ready. This argument repeats until no entries remain.

Every vertex with a finite number has a route that long, by its parent chain. To rule out shorter routes, consider any route starting at S. Its first vertex has number zero. If the vertex after $j$ steps has number at most $j$, then its next neighbor gets number at most $j+1$. When we process the vertex, either we assign that neighbor the next layer, or it was already discovered at that layer or earlier. This proves the claim along the whole route by induction.

Thus a route of $k$ crossings to a vertex forces its number to be at most $k$. The parent route attains that number. An undiscovered vertex cannot have any route from S.

== Count the list entries

For $V$ vertices and $E$ undirected edges, the adjacency lists contain $2E$ neighbor entries altogether. Initialization visits $V$ vertices. At most $V$ vertices are enqueued and removed, and each list is scanned at most once. With constant-time queue operations the work is $O(V+E)$. The distance and parent arrays and a queue of capacity $V$ use $O(V)$ extra slots.

#worked[What if the map is stored as a square?][
  A table with a row and column for every building can mark each pair as connected or unconnected. This *adjacency matrix* answers a direct question such as “Is A adjacent to D?” in one lookup. Listing all neighbors of A now requires scanning its whole row.

  If all $V$ vertices are reached, BFS with this table scans $V$ complete rows, for $V^2$ checks. On a long chain of buildings there are only $V-1$ edges. Lists would have just $2(V-1)$ entries to scan. The representation changes the cost of the same search.
]

#practice[
+ Starting from S, give the distance and parent of every vertex, using the alphabetical search. List all shortest routes to T.
+ Suppose B is enqueued before A, with all later neighbor lists still alphabetical. What changes about the parent of D and the recovered route to T? Must the distances change?
+ Replace the queue with a stack. Push newly discovered neighbors in alphabetical order and still mark them at once. Trace until C is found. How does its recorded distance compare with the shortest distance?
+ Propose a way to verify a claimed distance list without replaying BFS. Suppose S has number zero, all other reached vertices have positive integer numbers and a parent neighbor one lower. What extra test should we apply to each edge? Explain why it works, including for unreached vertices.
][
+ #block(breakable: false, above: 0pt, below: 0pt)[S has 0 and no parent. A and B have 1 with parent S. C and D have 2 with parent A. E has 2 with parent B. F has 3 with parent C, and T has 3 with parent D. U has infinite distance and no parent. The shortest routes to T are S–A–D–T, S–B–D–T and S–B–E–T. T needs a parent at distance two, so D and E give all possibilities.]
+ B now discovers D and E before A can discover D. D has parent B. D still precedes E in the queue, so it finds T first. The parent route becomes S, B, D, T. Distances remain the minimum crossing counts, independent of order within a layer.
+ After S pushes A and B, pop B. It pushes D and E. Pop E, which discovers T at distance three. Pop T, which discovers F at four because D was already discovered. Pop F, which finds C at five. The route S, A, C needs just two. A stack explored a long branch while A was still waiting.
+ Check that every edge either has two unreached endpoints or has finite numbers at both ends differing by at most one. A parent chain reaches S by decreasing to zero, so each finite number is attainable. Along any route from S the edge checks allow at most one unit of increase per step and never allow a jump to an unreached vertex. Thus no shorter path exists and no vertex marked unreached is reachable.
]

= Put the jobs in order

The exchange must unpack donations, collect requests, list titles, inspect books, match requests to titles, pack orders and send the van. Some jobs can start immediately. Others need one or more earlier jobs to finish. Which jobs are free to start next?

#plate[
  #image("../art/algorithms-jobs.svg", width: 99%, alt: "Arrows show prerequisites. Unpacking A comes before listing C and inspection D. Collecting B and listing C precede matching E. D and E precede packing F. F precedes sending G.")
][An arrow points from a prerequisite toward the job that needs it. Only A and B have no incoming arrows.]

In this *directed graph* an edge has a specified direction. We seek a *topological order*, a list containing each vertex once, with the tail of every arrow earlier than its head. Alphabetical order happens to work in the picture. What if the labels change? What if someone adds a rule that makes the jobs impossible to finish?

== Count unfinished prerequisites

The *indegree* of a vertex counts its incoming edges. In the initial graph the indegrees of A through G are

$ 0, 0, 1, 1, 2, 2, 1. $

Put every zero-indegree vertex in a queue. Remove a ready job, write it to the order, and treat its outgoing arrows as satisfied. Reduce the count at each of its successors. Whenever a count becomes zero, enqueue that newly ready job.

#program[
```
orderJobs(next)
    count ← one zero per vertex
    for each vertex u
        for each v in next[u]
            count[v] ← count[v] + 1
    Q ← queue of all vertices with count zero
    order ← empty list
    while Q is not empty
        u ← dequeue from Q
        append u to order
        for each v in next[u]
            count[v] ← count[v] - 1
            if count[v] = 0
                enqueue v into Q
    if length(order) < number of vertices
        return CYCLE
    return order
```
]

#worked[Trace the two jobs with two prerequisites][
  Start with A and B in the queue. Processing A adds C and D, giving B, C, D. Processing B lowers E's count to one. It still needs C. Processing C makes E ready and the queue becomes D, E.

  Processing D leaves F waiting for E. Processing E releases F. Finally F releases G. The complete order is A, B, C, D, E, F, G. Choosing B first would also be legal.
]

At each removal the count at any unfinished job is the number of arrows into it from other unfinished jobs. We start by counting all arrows. Removing a job accounts for exactly its outgoing arrows. Thus the queue contains the unfinished jobs whose prerequisites have all been satisfied. A job enters just once, when its count first reaches zero. Every arrow is scanned once during setup and at most once during processing. The total work is $O(V+E)$.

== If the queue empties too soon

A *directed cycle* follows one or more arrows back to its start, with no other vertex repeated. A cycle makes a topological order impossible. Consider the earliest cycle vertex in a proposed order. Its predecessor on the cycle should have come earlier.

#plate[
  #image("../art/algorithms-cycle.svg", width: 97%, alt: "A new arrow from F back to C creates a directed cycle C to E to F to C. G is blocked by that cycle but is outside it. A, B and D can still be completed.")
][Someone now wants to pack the orders before listing the titles. Try tracing the remaining counts after A, B and D have been removed.]

Conversely, if the queue is empty with jobs left, every remaining vertex has at least one remaining predecessor. Pick any such vertex and follow arrows backward, each time choosing an unfinished predecessor. Since only finitely many vertices remain, eventually one repeats. The arrows between its two visits, read forward, form a directed cycle. This proves the procedure reports failure exactly when no order is possible.

The last picture also warns against blaming every unfinished job. G can be blocked by a cycle without being part of one.

== Plan several jobs at the same time

Suppose each job has its own crew and takes a fixed number of minutes. The van leaves when the final dispatch job G ends. A job can begin as soon as its last prerequisite finishes. A topological order tells us in what order to *calculate* start and finish times, even if several jobs actually run at once.

For each job, take the largest finish time among its immediate predecessors. Use zero if it has none. Add the job's duration to this earliest possible start to obtain its earliest finish.

#plate[
  #image("../art/algorithms-parallel.svg", width: 99%, alt: "Job A occupies minutes 0 to 3, B 0 to 4, C 3 to 8, D 3 to 5, E 8 to 10, F 10 to 13 and G 13 to 14. The chain A, C, E, F, G fills the entire interval from 0 to 14.")
][Use the original rules. The numbers inside the bars give durations. A, C, E, F, G fill the whole fourteen minutes.]

#worked[Certify the earliest departure][
  E must wait for B and C. Their finish times are 4 and 8, so E starts at 8 and finishes at 10. D finishes at 5, which makes 10 the earliest start for F. F finishes at 13 and G at 14.

  No plan can beat the sum of the durations along the chain A, C, E, F, G. Those five jobs must run in sequence, taking $3+5+2+3+1=14$ minutes. Our schedule attains this bound. Such a longest chain by total time is called a *critical path*.
]

#practice[
+ Give a topological order starting with B and placing D before C. Check each job with two prerequisites.
+ With the extra arrow, after A, B and D finish, trace unfinished predecessors from G. Which repetition reveals a cycle?
+ Under the original rules, let B take ten minutes. Find the earliest finish of G and a chain proving it cannot be earlier.
+ How many different topological orders do the original seven jobs have? First decide which two jobs must be last. Set D aside, list the possible orders of A, B, C and E, then insert D.
+ With the original durations and one crew doing one job at a time, when can the van first leave? Why does the old plan fail?
][
+ B, A, D, C, E, F, G works. E follows B and C. F follows D and E. The only remaining arrows are A to C, A to D and F to G, all forward.
+ Trace backward from G to F, then E, then C, then F again. The repeated F reveals the forward cycle F to C to E to F. The initial G lies outside the cycle.
+ E waits for both B at 10 and C at 8, so E finishes at 12. F waits for D at 5 and E at 12, finishing at 15. G finishes at 16. The chain B, E, F, G needs $10+2+3+1=16$ minutes, which proves optimality.
+ F follows all of A through E, directly or through its prerequisites. G follows F. With D set aside, E must be last of the other four and A must precede C. The orders are A C B E, A B C E and B A C E. Insert D after A in four, four and three possible places respectively, before attaching F and G. There are $4+4+3=11$ orders.
+ The durations sum to $3+4+5+2+2+3+1=20$. One crew cannot overlap A with B or C with D. Any topological order run without idle time achieves the lower bound of 20 minutes.
]

= Routes that take the least time

Return to the covered walks. A box now has to reach T as quickly as possible. The walks take different numbers of minutes. A route with fewer crossings might spend most of its time on a slow stretch.

#plate[
  #image("../art/algorithms-times.svg", width: 100%, alt: "Walk times in minutes are SA 6, SB 2, AC 1, AD 2, BD 1, BE 8, CF 2, DF 6, DT 8, ET 2 and FT 1. Building U remains isolated.")
][The three-edge route S, A, D, T takes $6+2+8=16$ minutes. Look for a faster route even if it uses more edges.]

A number on an edge is its *weight*. The cost of a route is the sum of its edge weights. Throughout this lesson the algorithm assumes nonnegative weights. Zero is allowed. A route that returns to the same vertex can lose that whole detour without increasing its cost. For any reachable vertex some path therefore has least cost, since the finite graph has only finitely many paths.

== Revise before making a number final

Begin with time zero at S and infinity elsewhere. Reaching B directly takes two minutes and reaching A directly takes six. Call those numbers *tentative* because a cheaper route may turn up later. For example, going from S through B and D takes only $2+1+2=5$ minutes to A.

#idea[Dijkstra's choice][
  Among vertices whose times are still tentative, pick one with smallest finite time. Settle it, making its time final. Use each outgoing edge to try to improve the tentative time at the far end. Repeat until no finite tentative time remains.
]

Each improvement is called a *relaxation* of an edge. Store the new predecessor whenever the time actually drops. A tie leaves the old predecessor in place.

#program[
```
leastTime(neighbors, source)
    for each vertex v
        dist[v] ← ∞
        parent[v] ← NONE
        settled[v] ← false
    dist[source] ← 0
    while some unsettled vertex has finite dist
        u ← unsettled vertex with minimum dist
        settled[u] ← true
        for each (v, weight) in neighbors[u]
            if settled[v] = false
                trial ← dist[u] + weight
                if trial < dist[v]
                    dist[v] ← trial
                    parent[v] ← u
    return dist, parent
```
]

#plate[
  #table(columns: 3, align: center,
    [Settle], [Final time], [Improved times],
    [S], [0], [A 6, B 2],
    [B], [2], [D 3, E 10],
    [D], [3], [A 5, F 9, T 11],
    [A], [5], [C 6],
    [C], [6], [F 8],
    [F], [8], [T 9],
    [T], [9], [none],
    [E], [10], [none])
][Choose the smallest remaining time across *all* unsettled vertices, including ones absent from the last row. U keeps infinity.]

#worked[Read the improvements at T][
  D first offers T a time of $3+8=11$. Later F offers $8+1=9$, so T's parent changes to F. F itself was first reached from D and then improved from C. Following the final parents from T gives F, C, A, D, B, S. Reverse this chain to get the delivery route.
]

#plate[
  #image("../art/algorithms-fast.svg", width: 99%, alt: "The fastest route S, B, D, A, C, F, T is highlighted. Final distances from S are 0 at S, 2 at B, 3 at D, 5 at A, 6 at C, 8 at F, 9 at T and 10 at E. U has infinite distance.")
][Numbers beside vertices are times from S. Numbers along edges are individual travel times. The fastest route to T uses six walks.]

== Why settling the smallest time is safe

Every finite tentative time is the cost of an actual route. Initially only the empty route to S is known. Each improvement extends a known route by one edge. Thus our times can overestimate the minimum, but they can never understate it.

Suppose every vertex already settled has its correct minimum time. This holds after settling S, since a negative route is impossible. Let $u$ be the next vertex chosen. Imagine any route from S to $u$. Let $y$ be its first unsettled vertex and $x$ the vertex immediately before $y$. Then $x$ was settled earlier.

When $x$ was settled, we considered the edge to $y$. Since the time at $x$ was optimal, the current tentative time at $y$ is at most the cost of our imagined route up through $y$. It might be lower still, if another route helped. By our choice of $u$,

$ "time at " u <= "time at " y <= "route cost through " y. $

The rest of the route has nonnegative cost, so the time at $u$ is at most the cost of the complete route. This holds for every route to $u$, and the time at $u$ is itself attainable. It must be optimal. Induction justifies every settlement.

If the procedure stops with a reachable vertex still unsettled, follow a route to it. The first unsettled vertex would have received a finite time from the settled vertex before it. This contradicts the stopping rule. At most $V$ settlements occur because each settles a new vertex.

== What does it cost to choose?

Scan the array of $V$ times to find the smallest unsettled finite entry. The same scan can report that none remains. With at most $V$ settlements and one final scan, these choices cost $O(V^2)$ work. The adjacency lists together cost $O(E)$ to inspect. This version uses $O(V^2+E)$ work and $O(V)$ extra storage.

A growing queue worked for equal-cost crossings because the oldest entries were always in the earliest remaining layer. Here a newly found route can move a building ahead of others already waiting. A structure that removes a smallest key is called a *priority queue*. An implementation that can efficiently lower a key can speed up this choice on a large, sparsely connected map.

#practice[
+ Just after D is settled and its edges are examined, list all unsettled vertices with their tentative times and parents. Which is chosen next?
+ The only destination requested is T. At what stage may the procedure stop early? Show the error in stopping as soon as a route to T is first discovered.
+ Change DF to four minutes and keep every other time. Find the new minimum time to T and reconstruct a route.
+ A directed graph has just three arrows, S to A of weight 2, S to B of weight 5 and B to A of weight $-6$. Trace the procedure and identify exactly where the settling proof fails.
+ To check a claimed set of finite minimum times, suppose every time comes with a route attaining it and the source time is zero. What inequality should hold on each directed edge? Explain how these local checks certify minimum times.
][
+ A has 5 via D, C has infinity, E has 10 via B, F has 9 via D, T has 11 via D and U has infinity. C and U have no parent. A is next because 5 is the smallest of these times.
+ Stop when T is selected for settlement. The proof already guarantees its minimum then. First discovery offers 11 via D. F later lowers this to 9, so stopping at discovery would give a result two minutes too high.
+ D still settles at 3 and offers F a time of 7. A and C settle at 5 and 6. The offer of 8 from C fails to improve F. F then settles at 7 and offers T a time of 8, which is next to settle. The route is S, B, D, F, T with cost $2+1+4+1=8$.
+ S gives A time 2 and B time 5. A settles at 2. B later settles at 5 and cannot change A's final time. Yet the route through B costs $5-6=-1$. The prefix through B costs 5, greater than the whole route. The proof used nonnegativity precisely when comparing the prefix cost to the complete route cost.
+ For every edge from $x$ to $y$ of weight $w$, require $d(y)<=d(x)+w$. On an undirected edge test both directions. Following any route from the source and applying the inequality successively shows that the claimed time at its end is at most the sum of the weights. The supplied route attains that time, so it is the minimum.
]

= Fit the most bookings

One cart, eight requests. Each request names a fixed start and finish, measured in time units after opening. A booking occupies the cart for the whole interval and cannot be interrupted. How many requests can we accept?

Assume $0<=s<f$ for the start $s$ and finish $f$ of each request. The booking `[s,f)` includes its start and releases the cart exactly at its finish. This lets one booking end at 3 and the next start at 3. Two bookings are compatible when one finishes at or before the other's start.

#plate[
  #image("../art/algorithms-greedy.svg", width: 98%, alt: "Intervals A [0,3), B [1,5), C [3,6), D [5,7), E [6,9), F [8,10), G [9,11) and H [2,12). The four bookings A, C, E and G are selected.")
][The rows are sorted by finish time. Try following each selected booking down to the first later row whose start is at least its finish.]

The highlighted plan completes four requests. A single plan shows that four are possible. To know whether five are impossible, we need a reason why some plan found by our method is as good as any.

== Which choice leaves the most room?

A *greedy algorithm* makes a local choice and commits to it. To maximize the number of bookings, try the request with earliest finish among those still compatible with the plan. This leaves as much of the day as possible after the choice.

#program[
```
mostBookings(requests)
    sort requests by nondecreasing finish time
    free ← 0
    chosen ← empty list
    for each job in the sorted order
        if start(job) ≥ free
            append job to chosen
            free ← finish(job)
    return chosen
```
]

#worked[Why one pass is enough][
  A finishes at 3. B starts too soon. C starts at 3, so take it and set `free` to 6. D starts at 5 and fails. E qualifies and sets `free` to 9. F fails, G qualifies, and H fails.

  Every accepted request strictly increases `free`. A request rejected for starting too soon will still start too soon after all later choices. The scan never needs to revisit it.
]

Sorting by merge sort takes $O(n log_2 n)$ work for $n>=2$. The scan visits each request once, taking linear work. If the requests already arrive sorted by finish, the scan is all we need.

== Exchange the first booking

Take any nonempty set of available requests. Let X be our proposed earliest-finishing choice. Imagine a plan completing as many requests as possible, and let Y be its first booking.

If Y is X, an optimal plan already begins with our choice. Otherwise X finishes no later than Y. Every later booking in the optimal plan starts at or after the finish of Y. Replacing Y by X keeps every one of those bookings possible. X could not already have been later in that plan, since its positive duration and early finish rule that out.

We have shown that some optimal plan begins with X. After committing to X, the remaining problem has exactly the original form, restricted to bookings starting at or after its finish. The rest of an optimal plan beginning with X must itself be optimal among those requests, or replacing the rest would improve the whole plan.

For no requests the empty plan is optimal. For any larger number, the exchange proves that the first greedy choice is safe, and the remaining problem is smaller. Induction proves the algorithm optimal. In particular the four-request plan in the picture rules out a plan of five.

== Other plausible rules

“Begin as soon as possible” and “get a short job out of the way” both sound useful. Try each rule on the corresponding diagram. Here the aim remains to maximize the number of completed requests.

#plate[
  #image("../art/algorithms-traps.svg", width: 94%, alt: "The first example has an early job from 0 to 10 and four disjoint two-unit jobs between 1 and 9. In the second, the shortest job from 3 to 5 overlaps both P from 0 to 4 and Q from 4 to 8.")
][The top and bottom examples are independent. Each selected rust-colored interval excludes every other booking in its example.]

In the upper example the unique earliest start commits us to a single long booking. Four fit if we wait. In the lower example the unique shortest booking straddles the changeover between two longer ones. Taking it leaves room for neither. One counterexample is enough to disprove a claim that a rule always finds the maximum.

#practice[
+ One cart has requests J from 2 to 5, K from 0 to 4, L from 5 to 6, M from 4 to 7 and N from 6 to 8. Run the earliest-finish rule. Give a different optimal plan if one exists.
+ Two requests tie for earliest finish but have different starts. If both are currently available, can the tie affect the maximum number completed? Explain using the exchange proof.
+ Starting at the end of the day, take the latest-starting request that still fits before your chosen ones. Prove or disprove that this backward rule maximizes the count.
+ Return to bookings A through H. Require one full time unit for inspection between consecutive uses of the cart. Adapt the algorithm and find a maximum plan. No inspection is needed before the first booking.
][
+ The sorted order is K, J, L, M, N. Take K, reject J, take L, reject M, take N. Three fit. Replacing K with J still lets L start at 5, so J, L, N is another maximum plan.
+ Either request leaves the same starting threshold for later requests. Each fits what we have already chosen. Replacing an optimal first available booking by either earliest finisher preserves every later start. The chosen names may change, while the maximum count stays the same.
+ Take an optimal plan and inspect its last booking. A latest-starting request starts no earlier than that last booking, so it fits after all the earlier ones. Exchange it into the last position. Restrict to requests finishing by its start, and repeat on the smaller set. The same induction proves the backward rule.
+ Start `free` at zero and update it to the accepted finish plus one. This extends all finishes by one, preserving their order. Take A, D and F with new thresholds 4, 8 and 11. No other request fits the scan. The exchange proof on extended intervals proves three optimal. The final extra unit only blocks a successor.
]

= Choose the largest total load

The same eight bookings carry different numbers of books. Now the exchange wants the greatest total number of books delivered. A request earns its full load only if we accept the whole booking. We still have one cart, and a new booking can start exactly when the previous one finishes.

#plate[
  #image("../art/algorithms-weighted.svg", width: 100%, alt: "The eight requests of the previous lesson carry 4, 11, 5, 5, 4, 9, 6 and 20 books in order A through H. The selected combination B, D and F carries 25 books.")
][The earliest-finish plan A, C, E, G carries 19 books. Taking the single largest request H gives 20. Three carefully chosen requests carry 25.]

The exchange proof for counting requests allowed one booking to replace another. Under this new objective, replacing B by the earlier-finishing A loses seven books. We need to compare the value of different plans.

== Ask a question about a prefix

Keep the jobs sorted by finish time. Let $M(j)$ be the maximum load obtainable using only the first $j$ jobs. The empty prefix gives $M(0)=0$. The new job in a prefix of length $j$ is the one at list position $j-1$. Call this job J and its load $w_j$.

Consider the first $j-1$ jobs. How many finish by the start of J? Call that number $p(j)$. Because of the finish-time ordering, they occupy exactly the first $p(j)$ positions. Those jobs are compatible with J. Any other earlier job finishes after J starts and at or before J ends. Since every duration is positive, it overlaps J.

#worked[Before adding F][
  F is the sixth job and starts at 8. The earlier finishes are 3, 5, 6, 7 and 9. Four are at most 8, so $p(6)=4$. Any plan using F may combine it with an optimal plan drawn from A through D. The plan can omit some of those four jobs.
]

== Take it or skip it

Every feasible plan for the first $j$ jobs falls into exactly one of two cases. A plan that omits J can achieve at most $M(j-1)$. A plan that takes J can achieve at most $w_j+M(p(j))$. Both bounds can be attained in their respective cases. The first just uses a best earlier plan. The second appends J to the best plan in its compatible prefix.

$ M(j)=max(M(j-1), w_j+M(p(j))). $

Both entries on the right concern shorter prefixes. Compute the answers in increasing order of $j$, storing each one for later use. This is *dynamic programming*. The stored answer for a smaller problem can contribute to several larger problems.

#plate[
  #table(columns: 6, align: center,
    [$j$], [Job], [$p(j)$], [Skip], [Take], [$M(j)$],
    [1], [A], [0], [0], [4], [4],
    [2], [B], [0], [4], [11], [11],
    [3], [C], [1], [11], [9], [11],
    [4], [D], [2], [11], [16], [16],
    [5], [E], [3], [16], [15], [16],
    [6], [F], [4], [16], [25], [25],
    [7], [G], [5], [25], [22], [25],
    [8], [H], [0], [25], [20], [25])
][At row 6, taking F gives $9+M(4)=25$. Skipping F gives $M(5)=16$. The largest total in the last row is 25.]

== How to recover the bookings

Start at the final row. If its optimum equals the previous optimum, it is safe to skip the last job. On a tie we choose to skip. Otherwise the optimum must have taken that job, so record it and jump back to the compatible prefix. Continue until reaching zero.

#plate[
  #image("../art/algorithms-backtrack.svg", width: 99%, alt: "The optimum totals at prefixes 0 through 8 are 0, 4, 11, 11, 16, 16, 25, 25, 25. Arrows follow 8 to 7 to 6, then jump to 4, 2 and 0.")
][Read the arrows from right to left. Each long jump here records one accepted booking. The reverse list F, D, B gives B, D, F in time order.]

#program[
```
chosen ← empty list
j ← n
while j > 0
    if M[j] = M[j-1]
        j ← j - 1
    else
        append jobs[j-1] to chosen
        j ← p[j]
reverse chosen
return chosen
```
]

A skipped row preserves the required total. A taken row removes exactly the load just recorded and keeps every remaining choice compatible. Each step moves to a shorter prefix. At zero the remaining load is zero, so the recorded bookings account for the full optimum.

== Find all the compatible prefixes efficiently

A scan over all earlier jobs for every $j$ could take quadratic work. Instead search their sorted finishes. Find the first position with finish strictly greater than the new start. If none exists, use $j-1$, the length of the earlier prefix. Either result counts how many earlier finishes are at most the new start. This is the second version of binary search from the shelf problem. Use the prefix length as the starting right boundary so the list never needs to be copied.

#program[
```
M[0] ← 0
for j from 1 to n
    J ← jobs[j-1]
    lo ← 0
    hi ← j - 1
    while lo < hi
        mid ← lo + floor((hi - lo) / 2)
        if finish(jobs[mid]) ≤ start(J)
            lo ← mid + 1
        else
            hi ← mid
    p[j] ← lo
    M[j] ← max(M[j-1], load(J) + M[p[j]])
```
]

After sorting, each row takes at most logarithmic work to find its compatible prefix and constant work to compare the two totals. The full procedure takes $O(n log_2 n)$ work for $n>=2$, including merge sort and reconstruction. The lists of prefix positions and optima need linear storage. When $n=0$ both loops skip their bodies and the answer is the empty plan.

#practice[
+ Verify the entries for G and H in the table. Explain why $p(8)=0$ even though H finishes last.
+ Lower F's load from nine to six. Keep the other loads. Find the new optimum and two distinct plans attaining it. Which does the displayed reconstruction return?
+ Put back the original loads. Require one time unit between bookings, as in the previous lesson's final problem. Recalculate the compatible prefix lengths and the maximum load.
+ A tie in total load should now be broken by serving *more* requests. What information could you store at each prefix, and how should you compare the take and skip alternatives? Apply this to the preceding one-unit-gap case.
][
+ G begins at 9, so A through E can precede it. Thus $p(7)=5$. Taking G gives $6+16=22$, below the previous 25. H starts at 2, before even the first finish at 3, so $p(8)=0$. Its load 20 also loses to 25.
+ Rows 1 through 5 stay unchanged. F gives $6+16=22$. G gives $6+16=22$ too, and H gives 20. The optimum is 22, achieved by B, D, F or B, D, G. The reconstruction skips H, skips G on equality and takes F, then D and B.
+ A compatible earlier finish must now be at most the new start minus one. For A through H the prefix lengths become $0,0,0,1,2,4,4,0$. Comparing take and skip gives totals $4,11,11,11,15,20,20,20$. B then F carries $11+9=20$ and H alone also attains 20.
+ Store a pair consisting of load and count, initialized at $(0,0)$. Taking J adds $(w_j,1)$ to the pair at its compatible prefix. Skipping keeps the previous pair. Compare loads first, then counts when the loads agree. An improvement in either comparison stays an improvement after adding the same job. The pair $(20,2)$ from B and F beats $(20,1)$ from H.
]

= Compare two labels

A clerk reads CART on a form. The catalog lists CHATS. How many edits separate these strings? Inserting, deleting or replacing one letter costs one edit. Keeping a letter costs zero. Swapping two letters is not a single operation.

#plate[
  #image("../art/algorithms-edits.svg", width: 96%, alt: "CART and CHATS are aligned as C dash A R T dash and C H A dash T S. Keep C, insert H, keep A, delete R, keep T and insert S for a total cost of 3.")
][A dash means no letter at this position in that row. Read each column as one action. Remove the dashes to recover the two strings.]

The *edit distance* is the minimum number of edits that turns the first string into the second. The picture takes three edits. Could two be enough?

== Why alignments capture all the choices

An *alignment* adds gaps while preserving each row's letter order. Every column has at least one letter. Two letters give a match or replacement. A gap above means insert. A gap below means delete. Reading across gives an edit procedure of the indicated cost.

What if a clever editor makes changes in another order? Imagine each original letter carries a tiny tag. A replacement keeps the tag, a deletion removes it and an insertion creates an untagged letter. The surviving tags keep their order through all the edits.

Align the surviving tagged letters with their final versions. Align deleted originals with gaps and final untagged letters with gaps in the other row, respecting the order between surviving tags. Each changed surviving letter needed at least one replacement, each missing tag needed a deletion and each final untagged letter needed an insertion. Thus the alignment costs no more than the original edits. Looking for a cheapest alignment will find the true edit distance.

== Three possible last steps

Let $D(i,j)$ be the minimum cost to change the first $i$ letters of X to the first $j$ letters of Y. For an empty target, delete all $i$ letters. For an empty source, insert all $j$ letters. Thus $D(i,0)=i$ and $D(0,j)=j$.

For $i,j>0$, the last column of an alignment has just three possibilities. Removing that column leaves a smaller alignment.

#plate[
  #table(columns: 3, align: center,
    [Last action], [Previous cost], [Extra cost],
    [Delete from X], [$D(i-1,j)$], [1],
    [Insert from Y], [$D(i,j-1)$], [1],
    [Pair two letters], [$D(i-1,j-1)$], [0 if equal, else 1])
][Add the extra cost to the previous cost in each row, then take the smallest of the three totals.]

Any alignment pays at least the best cost for its smaller problem plus its last action. Each of the three candidate totals can actually be earned by adding that action to a cheapest smaller alignment. So taking the minimum is exact.

#plate[
  #image("../art/algorithms-last.svg", width: 96%, alt: "To compare CA with CHA, deleting A costs the previous 2 plus 1, inserting the final A costs the previous 1 plus 1 and matching A costs the previous 1 plus 0. The minimum is 1.")
][For CA to CHA, the diagonal predecessor pairs the two final A's. The three candidates are 3, 2 and 1. Only the cheapest one is stored.]

== Fill a grid of shorter strings

After the borders have been filled, each interior entry uses only the cell above, the one to the left and the diagonal above left. A row-by-row calculation from top to bottom, moving left to right across each row, has all three ready.

#plate[
  #image("../art/algorithms-editgrid.svg", width: 84%, alt: "Rows grow through prefixes of CART, columns through prefixes of CHATS. The first row is 0,1,2,3,4,5. The final row is 4,3,3,3,2,3. A cheapest path gives insert H, delete R and insert S among matches.")
][Zero on a border labels the empty prefix. Each later letter labels the prefix ending there. The answer for the two complete strings is at the lower right.]

#worked[Read a cheapest alignment][
  The final cost is three. To reconstruct one alignment, work backward. At each cell look for a predecessor whose value plus the last action's cost gives the value in this cell. There may be ties.

  The highlighted path enters the last cell from the left. That adds S. The preceding diagonal pairs the T's at cost zero. The vertical step before that deletes R. Continuing back gives the alignment in the first picture. The path is shown in forward order, from the empty pair to the full strings.
]

== Translate prefix lengths into positions

A nonempty prefix of length $i$ ends in the letter at position `i-1`. The same adjustment applies to the column. Row zero and column zero have their own initial values. Start the letter comparisons at row one and column one to avoid asking for nonexistent letters.

#program[
```
editDistance(X, Y)
    m ← length(X)
    n ← length(Y)
    for i from 0 to m
        D[i,0] ← i
    for j from 0 to n
        D[0,j] ← j
    for i from 1 to m
        for j from 1 to n
            cost ← 1
            if X[i-1] = Y[j-1]
                cost ← 0
            up ← D[i-1,j] + 1
            left ← D[i,j-1] + 1
            pair ← D[i-1,j-1] + cost
            D[i,j] ← min(up, left, pair)
    return D[m,n]
```
]

There are $(m+1)(n+1)$ cells, each taking constant work. Keeping the entire table also takes that many number slots. If we need only the final distance, the current row and the previous row suffice. After completing a row we can reuse the older row's slots. This reduces storage to $O(n+1)$, but the displayed method of tracing a path backward needs access to earlier rows.

#practice[
+ Give a different alignment of CART with CHATS costing three, using two replacements and an insertion.
+ Fill the distance table for CAT to CUTS. Give a cheapest edit procedure. Explain why one edit cannot suffice.
+ Compare CAT with ACT. Why is the distance two under our edit rules? What would change if swapping adjacent letters were an allowed single operation?
+ The catalog contains MAPS and MATH. Which is closer to MATS? What problem would arise if a clerk always accepted the first closest match?
+ Prove that reversing the roles of source and target preserves edit distance. How can this reduce the two-row storage cost for very different string lengths?
][
+ Pair C with C, replace A by H, replace R by A, pair T with T, then insert S. The resulting columns cost $0+1+1+0+1=3$. This is another cheapest path through the grid.
+ The row for the empty prefix is $0,1,2,3,4$. The rows ending at C, A and T are respectively $1,0,1,2,3$, $2,1,1,2,3$ and $3,2,2,1,2$. Replace A with U, then append S. A single edit would have to insert to increase the length, leaving A still present. Thus the two edits are necessary.
+ Replacing C by A and A by C works. One replacement changes just one position, while both initial positions differ. One insertion or deletion would change the length. The distance is two. A swap of the first two letters would cost one under the alternative rules, so the three-case recurrence would need another possibility.
+ MAPS is one replacement away, changing T to P. MATH is one replacement away, changing S to H. Neither is exact. A first-match rule would choose based on catalog order and conceal the ambiguity.
+ Reverse an edit procedure. Undo each insertion with a deletion, each deletion with an insertion and each replacement with the opposite replacement. This gives the same cost in the opposite direction. Applying the argument both ways proves equality of the two minima. Put the shorter string along the columns to store just two rows of $min(m,n)+1$ entries.
]

= A day of book deliveries

The cart starts at S. Eleven requests arrive for deliveries along the two-way covered walks from the travel-time lesson. Use those walk times. The clerk has copied some destination names incorrectly. Decide which requests to accept, give a timetable and supply routes. The goal is to deliver as many books as possible.

The eight destination names in order A, B, C, D, E, F, T, U are ATHENA, BELL, COURT, DALE, EAST, FELL, TOWER and UNION. Use the unique nearest name by edit distance if that distance is at most one. Set a request aside for review if the best distance ties or exceeds one.

#plate[
  #table(columns: 5, align: center,
    [Request], [Label], [Start], [Finish], [Books],
    [1], [FEL], [23], [41], [16],
    [2], [TELL], [8], [27], [24],
    [3], [EAST], [32], [54], [12],
    [4], [BELL], [0], [6], [4],
    [5], [TWER], [24], [40], [30],
    [6], [ATHENA], [6], [18], [12],
    [7], [COURT], [18], [32], [9],
    [8], [UNION], [0], [60], [30],
    [9], [TOWER], [0], [20], [17],
    [10], [DLE], [42], [50], [5],
    [11], [DALE], [14], [23], [8])
][Times are minutes after opening. Request numbers identify forms even if we sort the rows into a different order.]

Each accepted request reserves the cart from start until finish. At the start, leave S with that load alone. Spend two minutes unloading, then return to S no later than the finish. The return trip can use the same walks in reverse. A cart that returns early still belongs to that booking until its finish. Another booking may start at that very minute.

#pagebreak()
== Which trips are possible?

First resolve the labels. Exact names have distance zero. FEL needs one L to become FELL. DLE needs one A to become DALE. TWER needs one O to become TOWER. Each is the unique closest name. TELL is one replacement away from both BELL and FELL, so set request 2 aside.

One run of the least-time procedure from S serves all the forms, since none of them changes the map. For a destination $v$ at minimum one-way time $d(v)$, a trip needs at least $2d(v)+2$ minutes. A shortest path out and its reverse back attain this lower bound.

#plate[
  #table(columns: 3, align: center,
    [Building], [One way], [Minimum booking],
    [A], [5], [12],
    [B], [2], [6],
    [C], [6], [14],
    [D], [3], [8],
    [E], [10], [22],
    [F], [8], [18],
    [T], [9], [20],
    [U], [unreachable], [impossible])
][The middle column comes from the travel-time map. Doubling a crossing count would use the wrong units.]

#worked[Screen three different cases][
  Request 8 names UNION exactly. Yet U has no covered walk, so the trip is impossible. Request 5 resolves to TOWER, but only $40-24=16$ minutes are booked. A round trip with unloading needs 20. Request 9 gives the same destination exactly 20 minutes, so it qualifies.

  Each remaining form passes its own time test. We can now forget the internal route details while choosing among these bookings. The cart will always be back at S by the time it is needed for the next trip.
]

== Compare complete plans

Sort the eight eligible requests by finish time. Check the proposed alternative of taking the first compatible finish each time. It selects 4, 6, 7 and 3, carrying $4+12+9+12=37$ books. Can fewer trips do better?

#plate[
  #image("../art/algorithms-available.svg", width: 100%, alt: "Bookings in order 4, 6, 9, 11, 7, 1, 10 and 3 are drawn on a minute scale. The chosen rows are 9 to T, 1 to F and 10 to D. Their loads are 17, 16 and 5.")
][Read the original request number at left and the destination inside the bar. The totals below use the row's position in this sorted list.]

#plate[
  #table(columns: 6, align: center,
    [Row $j$], [Request], [$p(j)$], [Skip], [Take], [Best],
    [1], [4], [0], [0], [4], [4],
    [2], [6], [1], [4], [16], [16],
    [3], [9], [0], [16], [17], [17],
    [4], [11], [1], [17], [12], [17],
    [5], [7], [2], [17], [25], [25],
    [6], [1], [4], [25], [33], [33],
    [7], [10], [6], [33], [38], [38],
    [8], [3], [5], [38], [37], [38])
][At row 6 the start is 23. Four earlier finishes are at most 23, including the finish of request 11. Taking request 1 gives $16+17=33$.]

Trace from row 8. Skip 3, take 10, take 1, skip 11 and take 9. Reversing gives requests 9, 1, 10. The take-or-skip proof covers every subset of eligible requests, so 38 is an upper bound as well as the promised load of this plan.

== Hand the driver a route

#plate[
  #image("../art/algorithms-return.svg", width: 99%, alt: "Three bookings run from 0 to 20, 23 to 41 and 42 to 50. Each has two equal travel stretches separated by two minutes to unload. The destinations are T, F and D.")
][Idle gaps are available for waiting at S. Each trip includes its own unloading and return time.]

For T, follow S, B, D, A, C, F, T. The travel times $2+1+2+1+2+1=9$ give arrival at minute 9. Unload until 11 and return by 20.

For F, leave at 23 and follow the same path as far as F. Travel takes eight minutes each way. Unload from 31 to 33 and return by 41. For D, leave at 42, go via B in three minutes, unload from 45 to 47 and return at 50.

These times meet every reservation. The $17+16+5=38$ books on those three forms achieve the bound. The decision depended on four parts of the specification. Names had to be unambiguous, routes had to fit, bookings had to be compatible and loads were the quantity to maximize.

#practice[
+ Why may request 4 be accepted by the naming rule even though FELL is only one edit away from BELL? What test case is provided by request 2?
+ Change the load of request 1 to 15. Recompute the last three rows of the load table. If a tie favors more requests, which plan wins?
+ Make two changes to the original day. The walk DF now takes four minutes. Request 5 now finishes at 42. Can it be used? Find an optimal plan and prove its load is best.
+ For a small test case a second program tries every subset of eligible requests. How many subsets must it check here? Describe how to use this as an independent check of both the maximum load and the returned plan.
+ Suppose there are $r>=2$ requests, $k$ destination names and at most $L$ letters per name or label. The map has $V$ vertices and $E$ edges. Bound the work of comparing every label to every name, finding travel times once and selecting the best bookings. Count route reconstruction separately.
][
+ BELL gives distance zero and FELL gives one. The minimum is unique, so request 4 resolves to B. Request 2 tests whether the clerk checks *all* equally good matches. Both BELL and FELL are distance one from TELL, so that request goes to review even if one of the names is seen first.
+ Through row 5 the best load stays 25. At row 6 take $15+17=32$ over 25. At row 7 take $5+32=37$ over 32. At row 8 skip and take both give 37. The plan 9, 1, 10 now ties 4, 6, 7, 3 in load. The latter wins on count, serving four requests.
+ The route S, B, D, F, T now takes $2+1+4+1=8$ minutes. Request 5 has $42-24=18$ minutes, exactly enough for the round trip and unloading. Take 9, 5, 10 for $17+30+5=52$. The original eight forms remain feasible and have the same reservations, so a plan without 5 still carries at most 38. For a plan using 5, the best prefix finishing by 24 is worth 17. Only request 10 starts at or after 42. It starts exactly at 42 and adds five. These two bounds certify 52.
+ Eight eligible requests give $2^8=256$ subsets, including the empty one. For each subset check every pair for overlap using the original times. Add the loads of compatible subsets and record all subsets attaining the greatest sum. Compare that sum with 38 and check that the reported request numbers form one of the maximizing subsets. Separately check the spelling decisions and add the travel and service times of the supplied routes. This catches a mistake in eligibility that a comparison between two schedulers could miss.
+ Each label comparison fills at most $(L+1)^2$ cells, giving $O(r k (L+1)^2)$ work. The array-based travel search costs $O(V^2+E)$. Time checks are linear in $r$. Sorting and finding the best plan take $O(r log_2 r)$, including the backward scan for the selected requests. Add these bounds for the total. For $b$ accepted trips, following parent chains and writing the outward and return routes costs at most $O(b V)$ more, since each chain visits at most $V$ vertices.
]
