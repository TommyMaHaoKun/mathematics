#import "../press.typ": *
#show: course.with("combinatorics", 13, 16, [How many different light patterns can a festival crew make on one circular sign?])
#start[You can multiply and divide whole numbers, use exponents, read a coordinate grid, and expand two brackets.][You will count designs by building them, prove a count in two ways, and decide when rotations give the same design.]

= What counts as one badge?

At a festival you can take a round badge or a diamond badge. Each gets one stamp, a star, a leaf or a wave. Try drawing every possible badge. If the printer makes another round star, have you gained a new design?

Two copies of a round star contribute one *design*. If we counted badges handed out, they would contribute two. Settle what counts as the same before you reach for an operation.

#plate[
  #image("../art/combinatorics-badges.svg", width: 89%, alt: "Two shape branches each divide into three stamp choices. The six ends show the finished badges.")
][Trace one branch at each fork. The ends of the tree are the designs.]

Every badge belongs to exactly one shape branch. Add the two counts to get $3+3=6$. Both branches have the same size, so we can also write $2 times 3=6$.

#idea[Two ways to build a count][
  *Add* the sizes of cases that cover everything and share no outcome. *Multiply* the numbers of choices at successive steps when every partial result at a given step has the same number of continuations. Count each finished result exactly once.
]

#worked[A stamp breaks][
  The wave no longer fits on the diamond. A second table offers either a short ribbon or a long ribbon for every legal badge. How many finished designs are there?

  The round branch still has three stamps, but the diamond branch has two. Each of those five designs can take either length. We get $(3+2) times 2=10$. Check by starting from all twelve designs with ribbons. The broken combination ruled out two, one for each length.
]

== Different choices, equal counts

Print a border with two stamps in a row. You have three stamps, and the second impression must differ from the first. After a star you can use a leaf or a wave. After a leaf you can use a star or a wave. The *menu* changes, but its *size* stays two. There are $3 times 2=6$ borders. Reading from left to right lets us recover both choices.

What if we count a border and its reverse as one design, ignoring which way each stamp points? A star followed by a leaf and a leaf followed by a star now describe one border. List the pairs and you will find three designs. A change to the question has changed the count.

#practice[
+ A third shape fits all three stamps. The original two shapes also fit all three. How many designs are there with a choice of short ribbon, long ribbon or no ribbon?
+ Return to two shapes, with the wave barred on diamonds. Round badges take either of two ribbons. Diamonds take a single fixed ribbon. How many designs can be made?
+ A strip has four positions read from the left. Each takes one of the three stamps. Neighboring stamps must differ. Count the strips. May positions one and three agree?
+ Any of the three stamps can go in each of three positions, including repeats. How many strips contain at least one star? Why would choosing a position for a star and then filling the others freely overcount?
][
+ There are three shapes, three stamps per shape and three ribbon choices, so $3 times 3 times 3=27$. A bare badge accounts for one choice of finish.
+ Round badges give $3 times 2=6$ designs and diamonds give $2 times 1=2$. The shapes separate these cases, so the total is eight.
+ There are three choices for the first stamp and two at every later step. That gives $3 times 2^3=24$. Only the stamp just used is forbidden, so a star, leaf, star, wave strip works.
+ Of $3^3=27$ strips, $2^3=8$ use only leaves and waves. This leaves 19. The proposed method counts a strip with two stars twice because either star could have been placed first.
]

= Who takes the stage first?

Five acts volunteer for three performance slots. Put their five name cards on a table. Deal one card into each slot without replacement.

#plate[
  #table(columns: 4, align: center,
    [Slot], [First], [Second], [Third],
    [Available cards], [5], [4], [3],
    [One outcome], [Flute], [Mime], [Choir])
][The order of the cards is the running order of the show.]

Every first card leaves four choices, and every pair leaves three. We obtain $5 times 4 times 3=60$ running orders. A list of distinct objects in a specified order is a *permutation* of those objects. Changing the positions of the same three acts changes the show.

== A short way to write a long product

If all five acts appear, the count continues down to one. We call this product *five factorial*, written $5! = 5 times 4 times 3 times 2 times 1=120$. For $n$ distinct cards and $k$ slots with $0<=k<=n$, the number of lists is

$ n (n-1) dots.c (n-k+1) = (n!)/((n-k)!). $

For $k>0$ the last factor counts cards available *before* filling slot $k$. With $k=0$ the product has no factors and equals one. For three slots out of five we divide $5!$ by $2!$ to cancel the unused factors. With all slots filled, the denominator becomes $0!$. Give it the value one. There is exactly one way to list no cards, the empty list.

#worked[Two acts share a piano][
  All five acts perform. The pianist and the singer need the piano and must appear next to each other. How many orders work?

  Clip their cards together. Four items move freely. The singer can go first or second within the clip, giving $4! times 2=48$ orders. Every valid program tells us both where to put the clip and which card goes first inside it.
]

== The missing first seat

Suppose five performers sit around an unmarked circular table. A rotation of the whole seating counts as the same arrangement. Clockwise and counterclockwise remain different. A list now has a flaw. Any one of the five performers could have been written first.

#plate[
  #image("../art/combinatorics-seats.svg", width: 85%, alt: "Jo, Cal, Mei, Uma and Di around a table. Starting from Jo and starting from Mei give shifted readings of the same order.")
][Change the first name in the reading. Nobody has to move.]

Pick one performer, Jo, as the starting point and always read clockwise from Jo. The other four names can be listed in $4! = 24$ ways. This also explains $5! / 5=24$. Every circular seating has exactly five readings because all five names differ. Later we will meet a circle on which that last sentence fails.

#practice[
+ Seven acts audition. How many ways can a director choose an opener and a different closer? Explain the last factor.
+ Six distinct acts all perform. The choir goes first and the mime refuses to go last. Count the running orders.
+ Among five distinct acts, two share a drummer and need at least one other act between them. All five perform. Use the clip argument to count the legal programs.
+ Six friends sit around an unmarked round table. Rotations agree and reflections differ. If Ali and Bea sit together, how many seatings are possible? Check by fixing Ali.
][
+ Pick any of seven openers. Only six acts remain eligible for the last slot, so there are $7 times 6=42$ orders.
+ Fix the choir. Of the $5! = 120$ orders for the remaining acts, $4! = 24$ end with the mime. Subtract to get 96. Equivalently choose one of four eligible closers and arrange the other four freely.
+ The forbidden orders have the two drum acts together. Clipping them gives $4! times 2=48$ such orders. The other $5!-48=72$ have an act in between.
+ The clip and the other four friends make five circular items. Their $4!$ orders each allow two internal orders, giving 48. Fixing Ali leaves two neighboring seats for Bea, then $4!$ ways to seat the other four.
]

= When seats lose their names

Five volunteers, A through E, can carry scenery. Choose three for a crew. The list ACB names the same crew as BAC. If we deal out three cards as before, how many times will the crew of A, B and C appear?

#plate[
  #table(columns: 3, align: center,
    [A first], [B first], [C first],
    [ABC], [BAC], [CAB],
    [ACB], [BCA], [CBA])
][Each first card leaves two orders for the other two cards.]

There are six lists for this crew. The same reasoning works for every three-person crew. The 60 lists fall into equal piles of six, so there are $60/6=10$ crews. A *combination* is a selection in which the order of selection makes no difference.

#idea[Counting selections][
  Write $binom(n,k)$, read “$n$ choose $k$,” for the number of $k$-element subsets of $n$ distinct items. Count ordered lists and divide by the $k!$ ways to order each subset.
  $ binom(n,k) = (n!)/(k! (n-k)!) quad (0<=k<=n). $
]

== Count the people left behind

From a photo of the selected crew you can name the two volunteers left behind. From the names of the two left behind you can reconstruct the crew. This reversible pairing is called a *bijection*. Two collections in a bijection have the same size.

Taking the people left behind gives $binom(n,k)=binom(n,n-k)$. It also handles the edges of the range. Choosing all $n$ items and choosing none each have one outcome. We use zero for $binom(n,k)$ when $k<0$ or $k>n$ because then no such subset exists.

#worked[Two crews from eight volunteers][
  Four people take the early shift and the rest take the late shift. Choose the early four. The other four are forced, so the count is
  $ binom(8,4) = (8 times 7 times 6 times 5)/(4 times 3 times 2 times 1)=70. $
  Suppose instead we want two groups of four with no assigned shifts or group names. Each split appears twice in our 70 choices, once for each possible early crew. There are 35 splits.
]

== When is division safe?

Imagine making a three-letter strip from A and B with repetition, then forgetting the order. AAB, ABA and BAA collapse to one result. AAA has just one reading. Dividing all eight strips by a single pile size would fail. The four results can be distinguished by the number of A's, from zero to three. Always identify what a pile contains and why the piles have equal size.

#practice[
+ A six-person team sends two representatives with identical duties. Count the pairs. What changes if one speaks and the other takes notes?
+ How many eight-person crews can be chosen from ten people? Do this with a two-step product and a division.
+ A crew of four is chosen from five builders and three painters. Exactly two painters are required. Count the crews and explain which choices can be recovered from a crew list.
+ Nine distinct people split into three unnamed teams of three. A student chooses a first team, then a second and leaves the third. Find the count and explain the final division.
][
+ There are $binom(6,2)=6 times 5/2=15$ pairs. Assigning different duties lets each pair work in two orders, giving 30 assignments.
+ Choose the two left behind. There are $10 times 9$ lists, with two readings per pair, hence 45 pairs and 45 crews.
+ Choose two of the three painters and two of the five builders. The product $binom(3,2) binom(5,2)=3 times 10=30$ works because each crew uniquely reveals both selections.
+ The ordered teams have $binom(9,3) binom(6,3) binom(3,3)=84 times 20 times 1=1680$ possibilities. Each split has $3! = 6$ orders of its teams, so there are 280 splits. Even unnamed teams differ through their members.
]

= Routes across a grid

The prop cart must move four blocks east and three north. Every street follows the grid. Any westward block needs an extra eastward block to repay it. The same holds for a southward detour. So a shortest route consists of exactly four east steps and three north steps, in some order.

#plate[
  #image("../art/combinatorics-routes.svg", width: 88%, alt: "Grid from bottom left to upper right. Path counts start at one and grow to 35. A route through the point two east and one north is highlighted.")
][At every intersection the number counts routes from the lower left. Cover the upper right number and try to rebuild it.]

Write E for east and N for north. The word EENENNE traces one route. Conversely a route tells us which three of the seven steps are N. Choosing those positions gives $binom(7,3)=35$ routes. Naming the four east steps separately would count distinctions the street map never shows.

== The last move builds the next count

At a point inside the grid, a route ends with either an east step from the left or a north step from below. Remove that last step. Any route to the corresponding neighbor can be extended back, so the two neighboring counts add. Along the bottom and left edges there is only one route per point.

After $n>=1$ moves with $k$ north steps, a last move east leaves $k$ north steps among the previous $n-1$. A last move north leaves $k-1$. Reading the counts as choices gives *Pascal's identity*

$ binom(n,k) = binom(n-1,k) + binom(n-1,k-1). $

Read the grid on successive diagonals, starting at the origin. The rows begin $1$, then $1,1$, then $1,2,1$, then $1,3,3,1$. Extending the grid gives the full triangle of binomial coefficients.

#worked[The repair crew closes an intersection][
  A barrier blocks the point two blocks east and one north of the start. Count the shortest routes still available.

  A route through the barrier would have $binom(3,1)=3$ beginnings and $binom(4,2)=6$ endings. Any beginning joins any ending, so 18 of the 35 routes are lost. This leaves 17. Check by changing the number at the barrier to zero and rebuilding every entry to its right or above it that depends on it.
]

== A third letter joins the word

Arrange three green flags, two orange flags and one white flag in a row. Flags of one color look alike. Choose the three green positions from six, then the two orange positions from the three remaining. White takes the last position. The result is $binom(6,3) binom(3,2)=60$. Starting with six distinct flags and erasing their labels also works. Each color pattern has $3! times 2! times 1!$ readings, so the count is $6!/(3! dot 2! dot 1!)$.

#practice[
+ Count the routes with five east steps and two north steps. How many begin with a north step?
+ Write the row of binomial coefficients for $n=5$ using only neighbor addition starting at $1,3,3,1$. Explain why the row reads the same backward.
+ How many different strings can be made by rearranging the letters of BANANA? Check by choosing positions for B first.
+ On the original four-by-three grid, two intersections are closed, $(1,1)$ and $(3,1)$. Keep a shortest route length of seven. Rebuild the grid with zeros and find the number of routes. Why is subtracting the two individual losses tricky?
][
+ Choose two of seven positions for N, giving $binom(7,2)=21$. Fixing the first N leaves a choice of six positions for the other N.
+ The next row is $1,4,6,4,1$. Adding neighbors once more with outer ones gives $1,5,10,10,5,1$. Choosing the $k$ north positions is equivalent to choosing the other $5-k$ positions, so opposite entries agree.
+ Three A's, two N's and one B give $6!/(3! dot 2! dot 1!)=60$. Alternatively place B in any of six positions, then choose three of five for A. The last two must hold N, giving $6 times 10=60$.
+ Starting with five ones along the bottom, the next rows from left to right are $1,0,1,0,1$, then $1,1,2,2,3$, then $1,2,4,6,9$. Nine routes survive. Some routes go through both closures, so subtracting both losses in full would remove those twice.
]

= One count, two explanations

Four students form every possible pair for a stage exercise. In each pair one person calls the cues. Before doing any multiplication, point to the two decisions that determine an outcome. Could you make them in the opposite order?

#plate[
  #table(columns: 7, align: center,
    [Caller], [AB], [AC], [AD], [BC], [BD], [CD],
    [A], [$bullet$], [$bullet$], [$bullet$], [], [], [],
    [B], [$bullet$], [], [], [$bullet$], [$bullet$], [],
    [C], [], [$bullet$], [], [$bullet$], [], [$bullet$],
    [D], [], [], [$bullet$], [], [$bullet$], [$bullet$])
][Each dot names a pair and a caller in that pair. Count across, then down.]

There are four rows of three dots. Choose the caller, then one of three partners. There are also six columns of two dots. Choose a pair, then choose which member calls. Both $4 times 3$ and $6 times 2$ count the same twelve outcomes.

== From a table to an identity

With $n$ students and crews of size $k$, any crew can choose its caller in $k$ ways. Starting with a caller leaves $k-1$ crew members to pick from the other $n-1$ students. For $1<=k<=n$, we have proved

$ k binom(n,k) = n binom(n-1,k-1). $

This is a *double counting proof*. We can describe the dots without drawing the whole table. A dot consists of a crew together with one marked member. That phrase explains both sides, even for a table with thousands of rows.

#block(breakable: false)[
#worked[Volunteers from two rooms][
  Four volunteers wait in the studio and three in the gym. Any three can carry the banner. Count first by ignoring rooms. There are $binom(7,3)=35$ crews.

  Now sort crews by how many come from the studio. With zero from there the gym supplies all three. With one from there, choose one of four and two of three. Continue through the four cases.

  $ 1 + 4 times 3 + 6 times 3 + 4 times 1 = 35. $

  Every crew reveals its studio count, so the cases have no overlap. If one room held only two volunteers, the impossible choices from it would contribute zero.
]
]

== An entire row at once

Give each of $n$ students a card with a yes side and a no side. A show of cards selects the students willing to help. There are $2^n$ patterns, including the all-no pattern. Sorting by the number of willing students gives

$ binom(n,0)+binom(n,1)+dots.c+binom(n,n)=2^n. $

To test that the two sides count the same thing, ask where the empty crew goes. The all-no pattern supplies it on the right, and the first term supplies it on the left.

#practice[
+ For six volunteers and a three-person crew with a caller, find both counts in the caller identity. Describe one outcome in both orders.
+ Seven people can volunteer or stay home. Count the crews with at least two people without adding six binomial coefficients.
+ Choose three of six students, three in each room. Sort the crews by how many come from the first room. Use the result to explain why $1^2+3^2+3^2+1^2=binom(6,3)$.
+ Eight clubs each send a card to every other club. Each unordered pair of clubs trades two cards. Count all cards in two ways and generalize to $n$ clubs.
][
+ First pick the crew, then its caller, giving $binom(6,3) times 3=60$. First pick the caller and then two others, giving $6 binom(5,2)=60$. Crew ABC with caller B is the same outcome as caller B joined by A and C.
+ There are $2^7=128$ yes or no patterns. Remove one empty crew and seven crews of one. This gives 120.
+ With $j$ from the first room we need $3-j$ from the second. Those counts of selections agree by taking complements in a room of three. Each case therefore contributes $binom(3,j)^2$. The four cases together give $1+9+9+1=20$, the number of ways to choose three of six.
+ By senders there are $8 times 7=56$ cards. By pairs there are $2 binom(8,2)=56$. In general each of $n$ senders has $n-1$ destinations, so $n(n-1)=2 binom(n,2)$.
]

= When lists overlap

Of 30 volunteers, 15 offer to help with music, 13 with dance and 11 with lighting. Some offer to help with two or three. Try adding the list sizes. Where did the nine extra names come from? Could the number of people on more than one list be greater than nine?

#plate[
  #image("../art/combinatorics-lists.svg", width: 86%, alt: "Three overlapping circles. The music, dance and lighting only counts are 6, 5 and 4. Pair only counts are 3, 2 and 1. Four are in all three and five are outside.")
][Each number counts people in just that region. The rectangular frame includes all 30 volunteers.]

The total 39 counts one name per offer. The five people outside the circles made no offers. Of the 25 people inside, six made two offers each and four made three each. These ten people add $6+2 times 4=14$ extra occurrences. Missing five names and adding fourteen copies gives a net increase of nine.

== Repairing the total

A person in both music and dance may also be in lighting. So the size of the music and dance intersection is $3+4=7$. Write $|M inter D|$ for this size. To count names in music *or* dance, including those in both, subtract the intersection once.

$ |M union D|=|M|+|D|-|M inter D|=15+13-7=21. $

#block(breakable: false)[
With three lists the pair intersections have sizes 7, 6 and 5. Subtract them all. Anyone on exactly two lists now contributes $2-1=1$, as desired. Anyone on three lists contributes $3-3=0$, having appeared in three pair intersections. Add the triple intersection back once. This is the *inclusion–exclusion principle* for three lists.

$ 15+13+11 - (7+6+5) + 4 = 25. $
]

#worked[Every color appears][
  Four bulbs in a straight row each show red, blue or green. How many settings use all three colors?

  Of $3^4=81$ settings, $2^4=16$ miss red. The same number miss each other color. The three lists of missing colors overlap. For example, a setting missing both red and blue must be entirely green. Each pair intersection has one setting. No setting misses all three colors. Thus $3 times 16-3=45$ miss at least one color, leaving 36 valid settings.

  Check by picking the repeated color in three ways, its two positions in six ways, then the order of the other colors in two ways. The product is 36.
]

#idea[Count the copies of one object][
  To check an overlap correction, follow a single object. How many times does it enter the sum? How often do you subtract or restore it? A correct union count finishes at one for each member and zero outside.
]

#practice[
+ In a group of 28, 18 can paint, 16 can sew and 9 can do both. How many can do at least one? How many can do neither?
+ In the diagram find how many volunteers offer exactly one job, at least two jobs and music but no lighting. Which of these three totals overlap?
+ Among the numbers 1 through 60, count those divisible by 3 or 5. Then count those divisible by exactly one of the two.
+ Five positions each take a star, a wave or a leaf. How many strips use every stamp? A friend subtracts $3 times 2^5$ from $3^5$. Explain the error by following the all-star strip.
][
+ Adding counts the nine dual volunteers twice. There are $18+16-9=25$ with at least one skill, leaving $28-25=3$ with neither.
+ Exactly one gives $6+5+4=15$. At least two gives $3+2+1+4=10$. Music without lighting gives $6+3=9$. These last nine include six from the first group and three from the second. The first and second groups are disjoint.
+ There are 20 multiples of 3, twelve multiples of 5 and four multiples of both, namely 15, 30, 45 and 60. The union has $20+12-4=28$ numbers. Remove the four common multiples once more to get 24 divisible by exactly one.
+ The all-star strip misses both wave and leaf, so the subtraction removes it twice. Restore it once and do the same for each of the other two single-stamp strips. The answer is $3^5-3 times 2^5+3=150$.
]

= The spaces between lanterns

Five identical lanterns go to three named stalls, East, West and North. A stall may receive none. Only the three totals matter. Try counting by choosing a stall for each lantern. How many of your choices describe a delivery of two, zero and three?

Picking the two lanterns that go east gives ten ways to describe that one delivery. Sending all five east gives just one. We need a description with a single reading for *every* delivery.

#plate[
  #image("../art/combinatorics-dividers.svg", width: 95%, alt: "Five dots and two dividers encode the deliveries two, zero, three and zero, four, one. Adjacent dividers leave the middle stall empty.")
][Read from left to right in the fixed order East, West, North. A divider ends a stall's share.]

== Stars and bars

Use a star for each lantern and a bar between neighboring stalls in the list. The stars can be drawn as dots. A string of five stars and two bars has seven positions. Choose the two positions for bars. The remaining positions must be stars, giving $binom(7,2)=21$ distributions.

Each distribution makes exactly one string by writing the prescribed number of stars for each stall. Each string decodes by counting stars before, between and after the bars. Even an empty share works. Two adjacent bars leave an empty stall between them.

#idea[Distributing identical objects][
  For $m$ identical objects and $r>=1$ named bins with no capacity limit, use $m$ stars and $r-1$ bars. The number of nonnegative integer solutions of $x_1+dots.c+x_r=m$ is $binom(m+r-1,r-1)$.
]

#worked[Every stall must glow][
  Of eight lanterns, reserve one for each of three stalls. The remaining five go anywhere, giving $binom(7,2)=21$ deliveries. Remove one at each stall to reverse the construction.

  Minimums of two, one and three would use six. The two remaining lanterns would give $binom(4,2)=6$ deliveries.
]

== Leave a dark socket in between

A straight rail holds eight sockets. Three must glow, with no two glowing sockets next to each other. Start with the five dark sockets. There are six gaps for a light, including both ends.

#plate[
  #image("../art/combinatorics-gaps.svg", width: 92%, alt: "Five dark sockets give six gaps. Filling gaps one, three and six gives a row with the first, fourth and eighth sockets lit.")
][One light fits in each gap. Remove the lights to recover the gaps.]

Choosing three of these gaps gives $binom(6,3)=20$ rows. In general a line of $n$ positions with $k$ lights leaves $n-k$ dark sockets and $n-k+1$ gaps. The count is $binom(n-k+1,k)$ for $0<=k<=n$. If there are too few gaps, the count correctly gives zero.

#practice[
+ Count the deliveries of six identical lanterns to four named stalls when zero is allowed. How many bars does each string use?
+ Find the number of integer solutions to $x+y+z=12$ with $x>=4$, $y>=2$ and $z>=1$. Write the string for the remaining shares when the original shares are 5, 2 and 5.
+ Count rows of ten sockets with four lights, no two adjacent. How many start with a light?
+ Eight identical lanterns go to three named stalls. East can take at most two. Count by splitting on East's share. Check by removing all distributions with at least three at East.
][
+ Four stalls require three bars. Six stars and three bars occupy nine positions, giving $binom(9,3)=84$ deliveries.
+ The minimum shares use seven, leaving five for three stalls. There are $binom(7,2)=21$ solutions. Subtracting the minimums from the given shares gives 1, 0 and 4, so the string is a star, two bars together, then four stars.
+ Six dark sockets leave seven gaps, giving $binom(7,4)=35$. Starting with a light uses the first gap. Choose the other three among the remaining six gaps to get $binom(6,3)=20$.
+ If East takes 0, 1 or 2, the others split 8, 7 or 6, giving $9+8+7=24$ possibilities. From all $binom(10,2)=45$ subtract those with three reserved at East, $binom(7,2)=21$, again leaving 24.
]

= A count hidden in a product

Three stalls have different shelf sizes. East can take zero, one or two lanterns, West can take zero or one, and North can take zero through three. How many deliveries use exactly four lanterns? Make a list before reading the method below.

Use the exponent of $x$ to record a share. Write $1=x^0$ when the share is zero. The three stalls give three menus, one factor per stall.

$ (1+x+x^2) (1+x) (1+x+x^2+x^3) $

To expand this product you take one term from each factor and multiply. Taking $x^2$, $1$ and $x^2$ gives $x^4$, recording the delivery 2, 0, 2. The exponents add because powers of the same base multiply. When equal powers combine, their *coefficient*, the number in front, counts how many selections gave the same total.

== Build one factor at a time

#plate[
  #table(columns: 8, align: center, inset: (x: .38em, y: .42em),
    [Total], [0], [1], [2], [3], [4], [5], [6],
    [East], [1], [1], [1], [0], [0], [0], [0],
    [East and West], [1], [2], [2], [1], [0], [0], [0],
    [All three], [1], [3], [5], [6], [5], [3], [1])
][Each row includes the stalls above it. The entry under 4 in the last row counts deliveries using four lanterns.]

In the middle row, a total of two can come from East taking two and West zero, or East one and West one. For the final total four, let North take 0, 1, 2 or 3. Read the middle row at totals 4, 3, 2 and 1. Add $0+1+2+2=5$.

The product is a *generating polynomial*. To check it, set $x=1$. Every power becomes one, so the sum of the coefficients must equal the number of unrestricted choices from these menus, $3 times 2 times 4=24$.

#block(breakable: false)[
#worked[Choosing which factors supply a term][
  Expand $(1+x)^5$ in your head. Five stalls each have room for one lantern. A term $x^3$ arises by selecting $x$ from exactly three of the five factors. Its coefficient is $binom(5,3)=10$. Do the same for every power to obtain
  $ (1+x)^5=1+5x+10x^2+10x^3+5x^4+x^5. $
  For the product $(a+b)^n$, choose the $k$ factors that supply $b$. All the others supply $a$. The resulting term is $binom(n,k) a^(n-k) b^k$. Adding these terms for $k=0$ through $n$ gives the *binomial theorem*.
]
]

== When a share has two versions

A stall may take no lantern or one lantern with either of two shades. If shade matters, write $1+2x$. The coefficient two records two different outcomes with the same total. If the stall must take either none or a pair with a fixed shade, write $1+x^2$. Try drawing the two menus. They describe very different choices.

#practice[
+ Two stalls can each take zero, one or two identical lanterns. Expand their product and interpret the coefficient of $x^2$.
+ In the three-stall example, explain the equality of the counts for totals two and four by replacing every shelf's lanterns with its empty places.
+ Find the coefficient of $x^2$ in $(1+2x)^4$. Describe what the factors of your answer count.
+ Four named stalls can each take at most two identical lanterns. Count deliveries of five. Check your result by first ignoring the limit and then removing any delivery that puts three or more at one stall.
][
+ The product $(1+x+x^2)^2$ gives $1+2x+3x^2+2x^3+x^4$. The three deliveries totaling two have shares $(0,2)$, $(1,1)$ and $(2,0)$.
+ The total capacity is six. Change $(e,w,n)$ to $(2-e,1-w,3-n)$. A total of two becomes four. Repeating the change restores the original delivery, so it pairs the two collections exactly.
+ Choose two of four factors to supply $2x$, then choose one of two shades at each selected stall. The count is $binom(4,2)2^2=24$.
+ The product is $(1+x+x^2)^4$. Pair its factors and use the first answer. Totals $(1,4),(2,3),(3,2),(4,1)$ from the two pairs give $2 times 1+3 times 2+2 times 3+1 times 2=16$. Without limits there are $binom(8,3)=56$ deliveries. Put three at one chosen stall, then distribute two freely, giving $4 binom(5,3)=40$ invalid deliveries. Two stalls cannot each hold three of the five. Thus each invalid delivery was removed once, leaving 16.
]

= Build from a shorter strip

The sign shop has tiles one unit long and tiles two units long. Cover a strip of length four from left to right, with no gaps or overlaps. Pieces of the same length look alike. Draw all the coverings. How can you certify that the list is complete?

#plate[
  #image("../art/combinatorics-tiles.svg", width: 93%, alt: "Five tilings of a length four strip, grouped into three ending in a short tile and two ending in a long tile.")
][Look to the left of the dotted line in each group. The beginnings are complete tilings of shorter strips.]

== A last piece we can remove

Let $T_n$ be the number of tilings of a strip of length $n$. If the last tile is short, removing it gives a tiling of length $n-1$. Every such tiling can take a short final tile. In the other case, removing a long tile leaves length $n-2$. The cases are disjoint, so for $n>=2$,

$ T_n=T_(n-1)+T_(n-2). $

An equation that gives later entries from earlier ones is a *recurrence*. It also needs starting values. Here $T_1=1$, and $T_0=1$ because the empty strip has one covering using no tiles. Check length two. A pair of short tiles and a single long tile give $T_2=2$. Taking $T_0=0$ would lose the single long tile.

#plate[
  #table(columns: 10, inset: (x: .44em, y: .42em), align: center,
    [$n$], [0], [1], [2], [3], [4], [5], [6], [7], [8],
    [$T_n$], [1], [1], [2], [3], [5], [8], [13], [21], [34])
][Knowing the two numbers to the left is enough to fill each new cell.]

#worked[Check by counting long pieces][
  For length six we can sort tilings by the number of long tiles instead. If there are two long tiles, they cover four units. Two short tiles cover the other two. Arrange these four pieces by choosing two positions for the long ones.

  With zero, one, two or three long tiles, the respective counts are $1$, $binom(5,1)$, $binom(4,2)$ and $binom(3,3)$. Their sum is $1+5+6+1=13$, agreeing with the recurrence. The positions being chosen here are positions in a list of *tiles*. The list gets shorter as the long tile count increases.
]

== A different problem with the same rule

Write a strip of $n$ symbols using stars and waves, with no two stars in a row. Call the count $S_n$. Ending with a wave permits any legal beginning of length $n-1$. Ending with a star forces a wave immediately before it when $n>=2$. Remove that wave and star together. Any legal strip of length $n-2$ can take this ending.

Thus $S_n=S_(n-1)+S_(n-2)$ for $n>=2$. Here $S_0=1$ and $S_1=2$. These are $T_1$ and $T_2$. Since every later entry is the sum of the previous two, matching entries stay matched, giving $S_n=T_(n+1)$. Sharing a recurrence does not guarantee the same starting point.

#practice[
+ Compute $T_9$ and $T_10$. How many length-ten tilings end in a long tile?
+ A length-eight strip has exactly three long tiles. How many tilings are possible? Explain how you decided the total number of tiles.
+ Find $S_5$ using the recurrence. Check by sorting five-symbol strips by the number of stars and choosing gaps between waves.
+ Long tiles now come in two colors and short tiles in one. Find a recurrence and starting values for the new count $C_n$. Calculate $C_4$ and check it using the five shapes in the diagram.
][
+ Adding the previous two counts gives $T_9=21+34=55$ and $T_10=34+55=89$. A long ending leaves any tiling of length eight, so 34 have that ending.
+ Three long tiles cover six units, so two short tiles are needed. Choose three of the five tile positions for long tiles, giving $binom(5,3)=10$.
+ The count is $T_6=13$. With zero, one, two or three stars the numbers of waves are five, four, three and two. Their gaps give $1+binom(5,1)+binom(4,2)+binom(3,3)=13$. More stars would force neighbors.
+ A short last tile gives $C_(n-1)$ choices. Each shorter tiling that can take a long last tile has two color choices, giving $C_n=C_(n-1)+2C_(n-2)$ for $n>=2$. From $C_0=C_1=1$ we get 3, 5 and 11. The diagram has one shape with no long tile, three with one and one with two, giving $1+3 times 2+4=11$.
]

= What must happen?

The festival has five rehearsal rooms. Sixteen groups sign up, each for exactly one room. Before seeing the schedule, how crowded a room can you guarantee? Try to spread the groups as evenly as you can.

#plate[
  #image("../art/combinatorics-rooms.svg", width: 92%, alt: "Five rooms each have three groups. A sixteenth group is outside, poised to join one of the rooms.")
][A schedule that keeps all rooms at three groups or fewer has space for only fifteen groups.]

If every room had at most three groups, there would be at most fifteen groups in total. One room must have at least four. We can place four in one room and three in each other room, so a room with five is avoidable. A guarantee with an example showing it cannot be improved is called *sharp*.

#idea[The pigeonhole principle][
  Let $r$ be a nonnegative integer. If more than $r b$ objects are assigned to $b>=1$ boxes, some box holds at least $r+1$ objects. Otherwise adding all box sizes gives at most $r b$. For $N$ objects and $b>0$ boxes, some box holds at least $ceil(N/b)$ objects. The ceiling rounds up to the least integer at least as large as the fraction.
]

== Choose the boxes to fit the claim

The useful boxes may be invisible. To force two objects with the same feature, put all objects with that feature into one box. To force two objects with different but related features, put those related features together.

#block(breakable: false)[
#worked[Two tickets add to eleven][
  Choose six different tickets numbered from 1 through 10. Prove that two chosen tickets add to 11. Use the five boxes
  $ (1,10) quad (2,9) quad (3,8) quad (4,7) quad (5,6). $
  Six choices put two tickets into one box. Because tickets are distinct, both members of that pair were chosen. Five would be too few. Choose 1, 2, 3, 4 and 5, and even the largest pair sums to just 9.
]
]

== Count first, then force a collision

Eight classes each send three different students from a common pool of ten volunteers. A student may help several classes. There are $8 times 3=24$ assignments. These assignments are the objects, and the ten volunteers are the boxes. Someone has at least $ceil(24/10)=3$ assignments. Counting only the eight classes as objects would miss the fact that each one creates three demands.

For a different use, take five integer points on a coordinate grid. Each coordinate can be even or odd. There are four pairs of parities. Two points must agree in both parities. Their corresponding coordinate sums are even, so the midpoint has integer coordinates. Here the boxes encoded precisely the condition needed for a midpoint.

#practice[
+ Distribute 37 tasks among six helpers. What is the largest workload you can guarantee at least one helper has? Give a distribution showing sharpness.
+ How many distinct numbers from 1 through 14 force a pair summing to 15? Give a selection just below the threshold that avoids such a pair.
+ A row has twelve sockets. How many must glow to force two neighboring lights? Draw a row showing that your answer is sharp.
+ Four integer points can avoid having any pair with an integer midpoint. Find an example. Extend the five-point argument to integer points in three dimensions and show sharpness there.
][
+ Six helpers taking six tasks each cover only 36 tasks, so someone must take at least seven. Give one helper seven and each other helper six. This totals 37 with no workload above seven.
+ The seven boxes $(1,14)$ through $(7,8)$ contain each number exactly once. Eight choices force two from one box. Choosing 1 through 7 gives seven numbers whose largest pair sums to 13.
+ Group sockets into pairs $(1,2),(3,4),dots.c,(11,12)$. Seven lights force a full pair. Six lights can occupy the odd positions. With 1 for lit and 0 for dark, the row reads $1 thin 0 thin 1 thin 0 thin 1 thin 0 thin 1 thin 0 thin 1 thin 0 thin 1 thin 0$.
+ #block(breakable: false)[Take the four corners of a unit square with coordinates zero or one. Each pair differs by one in at least one coordinate, giving a half-integer midpoint coordinate. In three dimensions there are $2^3=8$ patterns of parity, so nine points force a matching pair. The eight corners of a unit cube avoid one by the same coordinate argument.]
]

= A route that never falls behind

A light board starts with no spare power units. Each E action adds one unit. Each N action spends one. A sequence has four of each action. Spending from an empty board is forbidden, even if a later E would settle the balance. How many sequences work?

Draw the running number of E actions on the horizontal axis and the running number of N actions on the vertical axis. The balance at $(x,y)$ is $x-y$. A legal route stays on or below the diagonal $y=x$. There are $binom(8,4)=70$ unrestricted routes. We will count the forbidden ones with a reversible change.

#plate[
  #image("../art/combinatorics-reflect.svg", width: 99%, alt: "Left route first moves above the diagonal at (1,2). On the right, exchanging the first three east and north steps puts the marked point at (2,1) and changes the endpoint to (5,3).")
][The solid dark prefix ends at the first crossing. Exchange E and N on that prefix. Keep all later step directions.]

== Flip the first overdraft

Read the invalid word E N N E E N N E. The first overdraft occurs after E N N. Exchange E and N in just those three positions. We get N E E E E N N E. The remaining five steps moved to a new starting point, but their order and directions stayed the same.

For any invalid route, the first overdraft ends at some $(j,j+1)$ because a step changes the balance by exactly one. The flipped prefix now ends at $(j+1,j)$. We have gained one E and lost one N. The new endpoint is $(5,3)$.

== Why every new word comes from one old word

Take *any* word with five E's and three N's. Its balance starts at zero and ends at two. It must reach one for the first time somewhere. Flip the prefix up to and including that step.

Before that first visit to one, the balance was zero or negative. Flipping makes it zero or positive. At the marked step it becomes negative one. Thus we have restored an invalid word, with its first overdraft exactly at our mark. The two operations undo one another.

#worked[Subtract the forbidden routes][
  The invalid words therefore correspond exactly to words with five E's and three N's. Choose the three N positions freely. There are $binom(8,3)=56$ invalid words, leaving $70-56=14$ legal ones.

  For $n$ E's and $n$ N's with $n>=1$, the same argument gives
  $ binom(2n,n)-binom(2n,n-1). $
  Since $binom(2n,n-1)$ is $n/(n+1)$ of $binom(2n,n)$ by the factorial formula, this difference is $1/(n+1) binom(2n,n)$. These counts are called the *Catalan numbers*.
]

Choosing just *any* overdraft would spoil the proof. There could be several, and the new word might no longer tell you which step to use on the way back. The first visit provides a rule both directions can recover.

#practice[
+ List every legal word with two E's and two N's. Verify the count by subtraction.
+ Flip the first overdraft in N E N E E N. Where does its image end? Show how you recover the word.
+ Find the number of legal words with three actions of each kind. Check by building a three-by-three grid of route counts with all entries above the diagonal set to zero.
+ Use the same reflection to count words with five E's and three N's that never go into overdraft. What endpoint do invalid words map to now, and why can the inverse still find its mark?
][
+ The words are E E N N and E N E N. The first letter must be E. Either second choice leaves a forced legal ending. Subtraction gives $binom(4,2)-binom(4,1)=6-4=2$.
+ The first N already gives balance negative one. Change it to E, obtaining E E N E E N, ending at $(4,2)$. Its first visit to balance one is step one. Flipping that E back to N restores the input.
+ There are $binom(6,3)-binom(6,2)=20-15=5$. From the bottom up, adding entries from the left and below gives $1,1,1,1$, then $0,1,2,3$, then $0,0,2,5$, and finally $0,0,0,5$.
+ Invalid words gain one E and lose one N, ending at $(6,2)$. Every word ending there has balance four and must first visit one. Flipping up to that visit is the same inverse. Thus $binom(8,3)-binom(8,2)=56-28=28$ words are legal.
]

= The circular sign

The crew's final sign has twelve sockets around a ring. Exactly four must glow. Two glowing sockets may never be neighbors, even across the join between 12 and 1. First assume the sockets are numbered. Make a prediction, then count the designs in two ways.

#plate[
  #image("../art/combinatorics-ring.svg", width: 95%, alt: "A twelve socket ring with lights at 1, 4, 6 and 10. Clockwise from socket 1 the counts of intervening dark sockets are 2, 1, 3 and 2.")
][Begin at the marked light. Each gap counts only the dark sockets before the next light.]

== Cut the ring at one socket

If socket 12 is dark, sockets 1 through 11 form a line. Choosing four lights without neighbors gives $binom(8,4)=70$ by the gap method. If socket 12 glows, sockets 1 and 11 must be dark. Sockets 2 through 10 form a line of nine for the other three lights, giving $binom(7,3)=35$. The total is 105.

Check the effect of the join. Treating all twelve as a line would give $binom(9,4)=126$. The illegal rows have both ends lit, so positions 2 and 11 are dark. Two further lights must fit in the eight positions from 3 to 10. This gives $binom(7,2)=21$ illegal rows, precisely the excess.

#pagebreak()
== Mark one of the lights

Choose any of twelve starting sockets and make it a *marked* light. Traveling clockwise from it, record the four numbers of dark sockets between successive lights. These positive numbers sum to eight. For example, the diagram gives $(2,1,3,2)$.

Each list and start determine one marked design. Step past the indicated number of dark sockets and light the next socket. The sum of the four gaps plus the four lights is twelve, so the last step returns to the starting light exactly.

Reserve one dark socket per gap. The other four can be distributed among the four named gaps in $binom(7,3)=35$ ways. Thus there are $12 times 35=420$ marked designs. Each numbered design has four possible marks. Dividing by four gives 105 again.

#idea[A mark can restore a starting point][
  A mark makes an ordered list of gaps meaningful. On a numbered ring, removing the mark puts exactly four marked designs into each pile because each of the four glowing sockets has its own number.
]

== Remove the numbers

The sign now hangs freely and can spin. Two settings agree when a rotation takes one to the other. Turning the sign over is still forbidden. Dividing 105 by twelve gives a fraction. Which settings spoiled that shortcut?

Call the smallest positive number of socket steps that restores a setting its *period*. It is also the number of distinct readings under rotation. The first several shifts, beginning with zero, are different until the first return. After that they cycle through the same readings again.

The period divides twelve. If we divide twelve by the period and get a positive remainder, shifting through twelve steps would do the same thing as shifting through that smaller remainder. That would contradict the first return. The number of repeated blocks must also divide the four lights, since each block has the same number of lights. So we have four, two or one blocks, with periods 3, 6 or 12.

#block(breakable: false)[
#worked[Count the designs that repeat early][
  With period 3, one of three sockets in a block glows. All three choices work and are rotations of one design.

  A setting unchanged by a shift of six comes from repeating a six-socket circle with two nonadjacent lights. Among $binom(6,2)=15$ pairs, six are neighbors, leaving nine. Three of these nine settings already have period 3. The remaining six have period exactly 6.

  That leaves $105-3-6=96$ settings of period 12. Group the numbered settings by their actual number of distinct rotations.
]
]

#plate[
  #image("../art/combinatorics-periods.svg", width: 97%, alt: "Three examples repeat after three, six and twelve socket positions. Dashed radii separate copies of the shortest repeating block.")
][Read clockwise from a dashed mark. A period of six produces two copies of a six-socket block.]


#plate[
  #table(columns: 3, align: center,
    [Period], [Numbered settings], [Free to spin],
    [3], [3], [$3/3=1$],
    [6], [6], [$6/6=1$],
    [12], [96], [$96/12=8$])
][There are ten designs when the ring can spin. Multiplying each last-column count by its period recovers 105 numbered settings.]

#pagebreak()
== A new request from the crew

Keep the numbers on the sockets. To keep the display easy to follow, the crew allows no more than three dark sockets in any gap. Think about which count makes this restriction easy to impose. A cut at socket 12 might split one long gap in two. The marked-light description keeps each gap whole.

For each of the four gaps choose one, two or three dark sockets. The number of lists totaling eight is the coefficient of $x^8$ in $(x+x^2+x^3)^4$. Remove one $x$ from every factor. We now want the coefficient of $x^4$ in $(1+x+x^2)^4$.

Pair the factors. Each pair gives coefficients $1,2,3,2,1$ at totals zero through four. To get total four, match a choice from the first pair with the complementary total from the second. This gives $1+4+9+4+1=19$ lists. Marking one light and removing the mark gives $12 times 19/4=57$ numbered designs.

#practice[
+ On the original numbered ring, keep exactly four nonadjacent lights and allow any positive gaps. How many designs have both sockets 1 and 2 dark? Explain where the line starts.
+ If sockets 1 and 7 are both lit, find all positions still available for the other two lights. How many designs result?
+ Show that some gap must contain at least two dark sockets. Find all settings with no gap longer than two. How many remain if the sign can spin?
+ Check the count of 19 bounded gap lists without multiplying polynomials. Start with four gaps of size two. How many gaps must decrease by one for each that increases by one?
+ A smaller ring has ten sockets and three nonadjacent lights. Count the numbered settings and the designs free to spin. Explain why dividing by ten works this time.
+ Return to the twelve-socket ring with no gap longer than three. It has 57 numbered settings. How many designs are left when it can spin? Give one example of each period that survives.
][
+ Sockets 3 through 12 form a line of ten. The two fixed dark sockets separate its ends. Four lights leave six dark positions on the line and hence seven gaps. Choose four of these, giving $binom(7,4)=35$.
+ The lit sockets force 12, 2, 6 and 8 dark. This leaves the two triples $(3,4,5)$ and $(9,10,11)$. Pick one from each in nine ways, or both ends of one triple in two ways. There are eleven settings.
+ Eight dark sockets divided among four gaps force a gap of at least two. If all gaps are at most two, each must be two. The lights are then every third socket. There are three numbered settings according to the first light among 1, 2 and 3, and they make one design free to spin.
+ The number of threes must equal the number of ones. All twos give one list. A single three and a single one give $4 times 3=12$ lists. Two threes and two ones give $binom(4,2)=6$. Thus $1+12+6=19$.
+ #block(breakable: false)[Mark a light and distribute seven dark sockets among three positive gaps. Reserving one per gap leaves four, giving $binom(6,2)=15$ lists. There are $10 times 15/3=50$ numbered settings. Any repeat count would divide both ten sockets and three lights, whose only common positive divisor is one. Every setting has ten distinct rotations, so there are five free designs.]
+ Each period-three setting has all gaps equal to two, so all three survive. In any period-six setting, the two gaps of one repeating block sum to four. The options are $(1,3)$, $(2,2)$ or $(3,1)$. The middle choice has period three. The other two have maximum gap three, so all six settings of exact period six survive too. The remaining $57-3-6=48$ have period twelve. This gives $1+1+48/12=6$ free designs. Examples in order of increasing period have lights at $(1,4,7,10)$, $(1,3,7,9)$ and $(1,4,6,10)$. Check the last by reading its gaps. Neither a single gap nor a pair repeats to make the full list.
]
