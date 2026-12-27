#import "../press.typ": *
#show: course.with("probability", 12, 15, [If a game offers three prizes, is each prize equally likely?])
#start[You can add, multiply, and divide fractions, read percentages, and find the average of a short list.][You will build a probability model, change it when a clue arrives, and design a strategy for a game with a hidden rule.]

= Four slots, three prizes

Choose a prize before you spin. You get it if the pointer lands on its name. Would you ask for the moon, the star, or the bell? Give a reason before reading on. Then sketch a different wheel that would make all three choices equally good.

#plate[
  #image("../art/probability-wheel.svg", width: 98%, alt: "Starting at the upper right and reading counterclockwise, the four equal sectors show moon, moon, star, bell. A strip on the right assigns two quarters to the moon.")
][Imagine cutting the circle along one radius and laying its four equal arcs end to end. The moon occupies two of them.]

== What gets an equal chance?

In our model every quarter of the circle has the same chance to catch the pointer. If it stops exactly on a line, spin again. Number the slots so that even the two moons are separate. Exactly one of the four numbers will turn up. Their chances must add to 1, so each gets $1/4$.

A possible result, such as slot 2, is an *outcome*. The list of all possible outcomes is the *sample space*. An *event* is a collection of outcomes. The event “win the moon” contains two slots. Its probability is $1/4 + 1/4 = 1/2$. The moon is the best choice.

You could draw three equal slices of $120 degree$ each to make the prizes equally likely. Keeping four equal slices and printing one name per slice would leave a name repeated or a prize missing.

#pagebreak()
#idea[Count the right things][
  For a finite list of equally likely outcomes,
  $ P(A) = ("number in event " A)/("number in the whole list"). $
  With unequal chances, add the chances of the outcomes in $A$. Each probability lies between 0 and 1. The whole list has probability 1.
]

== A wheel in the real world

A lopsided pointer might favor one part of a wheel. The equal chances were a choice in our model. We can compare that choice with observations.

#worked[Twelve spins at a school fair][
  Suppose the record reads M, S, M, B, M, M, S, M, B, S, M, M. The *relative frequency* of moons is the count divided by the number of spins, $7/12$, about $58%$. The model gives $50%$. Even a fair wheel can land on the moon seven times in twelve tries.

  To investigate a suspected tilt, mark one slot, keep the spinning method fixed, and record many spins. Rotate the wheel on the table and repeat. If a favorite direction stays fixed relative to the table, check the table itself.
]

#practice[
+ A fair wheel has eight equal slots. Three show bells and two show stars. The rest show moons. Find the chance of a moon and give it as a percentage.
+ A bag holds one white stone and three black stones of the same size. Kim names two colors and says each has chance $1/2$. Explain the missing assumption and solve for a uniform draw.
+ A wheel gives the moon with chance $0.35$ and the star with chance $0.4$. The only other prize is a bell. Is a bell more likely than a moon?
+ Draw a wheel with equal slots giving stars $1/2$, moons $1/3$, and bells $1/6$. What is the smallest possible slot count?
][
+ There are $8-3-2=3$ moon slots, so the chance is $3/8 = 0.375 = 37.5%$.
+ Two color names would work if they had equal chances. Here each stone has chance $1/4$. One stone gives white and three give black, with chances $1/4$ and $3/4$.
+ All prizes together have probability 1. A bell gets $1-0.35-0.4=0.25$, which is less than $0.35$.
+ Draw six equal slices. Color three for stars, two for moons, and one for bells. A sixth of the slot count must be a whole number for bells, so six is the smallest positive count.
]

= Two turns of a pointer

A new fair wheel has four equal slots numbered 1 through 4. Spin twice and add the numbers. Which total would you choose if you wanted the best chance of a match? Which totals tie for last?

Assume the second spin gets a fresh start. Even if you learn the first result, each number on the second spin still has chance $1/4$. Make a row for each first result, then put four cells in that row. A row has chance $1/4$ and each of its cells gets a quarter of that. Each cell therefore has chance $1/16$.

#plate[
  #image("../art/probability-sum.svg", width: 91%, alt: "A four-by-four grid of sums. The cells for 1 plus 4, 2 plus 3, 3 plus 2 and 4 plus 1 are highlighted.")
][A cell shows the sum. Its row and column identify the ordered pair that produced it. Trace the four dark cells from top to bottom.]

== The same total can come from several pairs

The first spin could be 1 and the second 4, or the first 4 and the second 1. Those are two different records. Together with $(2,3)$ and $(3,2)$ they give $P("total 5")=4/16=1/4$. The totals 2 and 8 each have a single cell. The seven possible totals would make a very uneven seven-slice wheel.

#pagebreak()
#worked[A choice between two tickets][
  Ticket A wins for a sum of 6. Ticket B wins for two matching numbers. Which would you take?

  In the row for 1, the missing partner for a sum of 6 would be 5, off the wheel. The pairs $(2,4)$, $(3,3)$, and $(4,2)$ work, so A wins in three cells. Ticket B wins on the main diagonal, one cell per row. Take B for a chance of $4/16$ against $3/16$.
]

== When a table grows too large

Suppose you add a third fresh spin. Imagine copying the whole grid onto each of four sheets, one sheet per third result. A record now has three entries and there are $4 times 4 times 4 = 64$ equally likely records. The only way to total 3 is $(1,1,1)$, with probability $1/64$.

This *multiplication principle* counts choices. For every first choice, count the available second choices. When every row has the same length, multiply the number of rows by that length. If lengths change, count row by row and add. Whether each record has the same probability is a separate question.

#practice[
+ Find the probability of a sum of 4 on two fresh spins. Name every winning pair.
+ How often is the first number strictly larger than the second? Explain by counting or folding the grid.
+ Spin the four-slot wheel once and roll a fresh fair six-sided die once. Find the chance that the two results add to 7.
+ On three fresh spins of the wheel, how likely is a total of 4? Explain why the total of 9 has a partner total with the same probability.
][
+ The pairs are $(1,3)$, $(2,2)$, and $(3,1)$. Each has chance $1/16$, giving $3/16$.
+ Four diagonal cells are ties. Swapping the two entries pairs every larger-first cell with a smaller-first cell, splitting the other 12 evenly. The chance is $6/16=3/8$.
+ There are $4 times 6=24$ equally likely records. Each wheel value has one valid partner, from 6 down to 3. The chance is $4/24=1/6$.
+ To go one above the smallest total, exactly one position must be 2 and the other two must be 1. This gives $3/64$. Replacing every entry $x$ by $5-x$ changes the sum to 15 minus the old sum. This pairs totals 9 and 6, and the replacement reverses itself.
]

= Count each ticket once

Twelve tickets numbered 1 through 12 lie in a hat. Draw one uniformly, so all twelve have the same chance. A ticket wins if its number is even *or* a multiple of three. Does ticket 6 win? Does it earn two prizes?

Here “or” includes both. The rule promises a prize to every winning ticket. It says nothing about a second prize. Place each ticket in exactly one spot on the diagram.

#plate[
  #image("../art/probability-events.svg", width: 96%, alt: "Only even has 2, 4, 8, 10. Both loops have 6, 12. Only multiples of three has 3, 9. Outside are 1, 5, 7, 11.")
][The rectangle holds all twelve tickets. The loop marked Threes holds multiples of three. The two tickets in the overlap belong to both loops.]

== Two ways to count

Call the even event $E$ and the multiple-of-three event $T$. The *intersection* $E inter T$ means both. The *union* $E union T$ means at least one. Four tickets are even only, two are in the overlap, and two are multiples of three only. The winning chance is $(4+2+2)/12=2/3$.

You could start with the six evens and add all four multiples of three. That counts 6 and 12 twice each. Subtract one copy of the overlap to leave each winner counted once.

#pagebreak()
#idea[Adding events][
  $ P(E union T) = P(E)+P(T)-P(E inter T). $
  This works even with unequal ticket chances. Each ticket's probability is added once, twice, or never. Only those added twice need a correction. Events with no common outcome are *disjoint*. Then the correction is zero.
]

== Turn the question around

The *complement* of an event $A$, written $A^c$, is everything outside it. The event and its complement split the whole space, so $P(A^c)=1-P(A)$. Four tickets lie outside both loops. Counting these losers gives the same win probability, $1-4/12=2/3$.

#worked[At least one 4][
  Spin the fair four-number wheel twice with a fresh start. Winning means a 4 on the first spin, on the second, or on both. Each spin has three ways to miss. That leaves $3 times 3=9$ losing cells out of 16, giving $1-9/16=7/16$ to win.

  As a check, the last row and last column have four cells each and share $(4,4)$. Their union contains $4+4-1=7$ cells.
]

#practice[
+ With the original tickets, find the chance of winning by exactly one rule. How does it differ from the chance of winning?
+ A ticket now wins if it is below 4 or above 9. Are these events disjoint? Find the win probability.
+ A box contains colored cards. On a random draw the chance of a blue card is $0.6$, of a striped card $0.5$, and of both $0.3$. Find the chance of neither.
+ A friend changes the chance of both to $0.05$ and keeps the other two numbers. Could such a box exist? Find the smallest possible overlap.
][
+ Exclude the overlap. There are $4+2=6$ tickets left, giving $1/2$. The difference from $2/3$ is $2/12=1/6$, the chance of satisfying both rules.
+ No number satisfies both conditions. Three numbers fall below 4 and three above 9, so add their chances to get $6/12=1/2$.
+ At least one feature has chance $0.6+0.5-0.3=0.8$. The complement has chance $1-0.8=0.2$.
+ The proposed union would have probability $1.05$, greater than 1. To reduce $1.1$ to at most 1 we must subtract at least $0.1$. Ten equally likely cards can achieve this with one both, five blue only, and four striped only.
]

= A bag that changes

Put three moon tiles and two star tiles in a bag. Mix well, draw one uniformly, and keep it on the table. Draw again from what remains. Would you prefer to earn a point for two moons or for one tile of each kind?

The five tiles could be numbered, giving $5 times 4=20$ equally likely ordered pairs. A *tree diagram* lets us keep track of just the two pictures. Read it from left to right. At every fork the labels tell us how much of the probability arriving there goes down each branch.

#plate[
  #image("../art/probability-tree.svg", width: 100%, alt: "A moon starts with chance 3/5 and a star with 2/5. End weights for MM, MS, SM and SS are 6, 6, 6 and 2 over 20.")
][After a moon the bag holds two moons and two stars. After a star it holds three moons and one star. The outgoing fractions at each fork add to 1.]

== Multiply along a path

To get moon then star, first reach the moon fork with chance $3/5$. A fraction $2/4$ of that chance goes to a star. The chance of taking the whole path is
$ P("MS") = 3/5 times 2/4 = 6/20. $
The multiplication means “half of three fifths.” We used the contents of the bag *after* the first draw. We can also see the six paths by pairing each of the three numbered moons with either of the two numbered stars.

#worked[One of each in either order][
  The path through a star first has probability $2/5 times 3/4=6/20$. The paths MS and SM are disjoint, so the chance of one of each is $6/20+6/20=3/5$. Two moons get just $6/20=3/10$. Choose one of each.

  Check the whole tree. All four ends together get $(6+6+6+2)/20=1$. A missing order would leave a gap.
]

== Put the tile back

If we *replace* the first tile and mix again, both second forks show $3/5$ for a moon and $2/5$ for a star. The chance of two moons changes to $3/5 times 3/5=9/25$. We often shorten $3/5 times 3/5$ to $(3/5)^2$. The small 2 tells us to use two equal factors. Replacing the first moon helps a second moon. Replacing the first star hurts a second moon.

An instruction to “draw twice” leaves this decision open. Before solving, say whether a tile can appear again, how it is chosen, and whether the order matters to the scoring rule.

#practice[
+ Without replacement, find the chance that the second tile is a moon. Add the correct paths and compare with the first draw.
+ With replacement, what is the chance of a match? Explain why the two ends you use can be added.
+ Without replacement, extend just the MM path for one more draw. Find the chance of three moons and the chance of exactly two moons in three draws.
+ A mystery bag has six tiles, all moons or stars. Two uniform draws without replacement give two stars with probability $1/5$. How many stars were in the bag?
][
+ The paths MM and SM end in a moon. They give $6/20+6/20=3/5$, the same as on the first draw. Every numbered tile is as likely as any other to occupy the second position.
+ MM and SS cannot occur together in a single pair. Their probabilities add to $(3/5)^2+(2/5)^2=13/25$.
+ After MM there is one moon among three tiles, so MMM has chance $(6/20)(1/3)=1/10$. MMS has chance $(6/20)(2/3)=1/5$. MSM and SMM each have the same three numerator factors in a different order. The three disjoint orders give $3/5$.
+ There are $6 times 5=30$ ordered pairs, and six must be pairs of stars. Three stars give $3 times 2=6$. Fewer stars give too few pairs and more stars give too many.
]

= A clue changes the group

A music director picks one player uniformly from an ensemble of 40 to introduce a concert. You hear that the player came to an extra rehearsal. How should this news change your guess about the instrument?

#plate[
  #table(columns: 4,
    [Section], [Came], [Missed], [Total],
    [Drums], [18], [6], [24],
    [Strings], [4], [12], [16],
    [Total], [22], [18], [40])
][An invented rehearsal record. Cover the Missed column and the last column with a piece of paper. Which total can you still see?]

== A choice of denominator

Let $D$ mean drums and $C$ mean came. Before the clue, 24 of 40 players are drummers, giving $P(D)=24/40=3/5$. Now we know the player's name is among 22. Eighteen of those names belong to drummers. We write
$ P(D | C) = 18/22 = 9/11. $
Read the bar as “given.” Read the part on the right first to find the group. Then read the part on the left to find the target within it.

The chance of choosing someone who both plays drums and came was $18/40$. That answers a question asked *before* hearing any news. Dividing by $22/40$ rescales the Came column so its total probability becomes 1.

#idea[Conditional probability][
  When $P(C)>0$, the probability of $D$ given $C$ is
  $ P(D | C) = (P(D inter C))/(P(C)). $
  This works with unequal chances too. Keep the probability in the overlap and divide by all the probability that survives the clue. If the clue had zero probability, this division would be undefined.
]

#worked[Change the order of the words][
  “How likely is a drummer to have come?” starts by picking a drummer. Use the Drums row. The answer is $P(C | D)=18/24=3/4$.

  “How likely is someone who came to be a drummer?” uses the Came column. We found $9/11$. The numerator in the count stays at 18. The two questions look at different groups.
]

== Rebuild the overlap

Multiply both sides of the conditional probability formula by $P(C)$. This gives $P(D inter C)=P(C)P(D | C)$. Think of a tree that splits first by attendance, then by instrument. The chance of the path through Came to Drums is $(22/40)(18/22)=18/40$. A tree that starts with instrument gives the same answer.

#practice[
+ Given that the chosen player missed rehearsal, find the chance of strings. Given strings, find the chance of missing rehearsal.
+ Imagine 60 players, of whom 15 play drums. If $2/3$ of the drummers came, what fraction of all players are drummers who came?
+ Two fresh fair coins are tossed. You learn that at least one is heads. Find the chance of two heads. What if you learn instead that the left coin, recorded first, is heads?
+ A host always reports the first coin showing heads, looking left to right, or reports “none.” The host reports “left.” Which answer to the last problem applies? Why does the reporting rule matter?
][
+ Of 18 who missed, 12 play strings, giving $12/18=2/3$. Of 16 string players, 12 missed, giving $12/16=3/4$.
+ The number of drummers who came is $(2/3)15=10$. Their share of all 60 players is $10/60=1/6$.
+ The equally likely pairs are HH, HT, TH, TT. The first clue leaves HH, HT, TH, giving $1/3$. The second leaves HH and HT, giving $1/2$.
+ The left coin is checked first, so “left” occurs for HH or HT and never for TH or TT. The answer is $1/2$. Hearing just “there is a head” under a yes-or-no rule would leave TH possible as well.
]

= Does the clue help?

Twelve cards are equally likely to be drawn. Four cards have a pale tint, six have a dark frame, and some have both. Someone peeks and tells you the card has a frame. Are you more likely to see a tint now?

#plate[
  #image("../art/probability-independent.svg", width: 100%, alt: "Both sets have twelve cards with four tinted and six framed. Two on the left and three on the right have both features.")
][The top row is tinted in each layout. Both have six framed cards. Only the right layout makes a tint more likely after the clue.]

On the left, $4/12$ of all cards and $2/6$ of framed cards are tinted. Learning about the frame leaves the chance of a tint unchanged. On the right it rises from $4/12$ to $3/6$. The arrangement of the frames matters even though all the totals are the same.

== A test that works in either direction

Let $A$ mean tinted and $B$ mean framed. When $P(B)>0$, learning $B$ leaves the chance of $A$ alone exactly when $P(A | B)=P(A)$. Multiply by $P(B)$ to get the test below.

#idea[Independence][
  Events $A$ and $B$ are *independent* when
  $ P(A inter B)=P(A) P(B). $
  This form treats the two events alike and works even when one has probability zero.
]

On the left, the overlap is $2/12=(4/12)(6/12)$. On the right, $3/12$ differs from that product. Disjoint events of positive probability always fail this test. Learning that one happened rules out the other entirely.

#worked[Four chances to ring a bell][
  A bell occupies one of four equal slots. Assume each spin is fresh even after learning the full sequence of previous results. Missing every time in four spins means following four miss branches, each with chance $3/4$.
  $ P("at least one ring")=1-(3/4)^4=175/256. $
  This is about $68%$. Four opportunities do not guarantee a ring. Adding four copies of $1/4$ counts records with several rings more than once.
]

== A streak

If the previous five spins all missed, what happens to the sixth? Under the fresh-spin assumption every next fork still gives the bell $1/4$. The *whole* six-miss path was unlikely before starting. After five misses we are already at the last fork. A real device that heats up or sticks might call for a different assumption.

#practice[
+ In the left layout, find the chance of a frame given a tint. Check the reverse direction of the independence test.
+ Roll a fair die once. Are “even” and “greater than 4” independent? How about “even” and “greater than 3”?
+ Find the smallest number of fresh spins of the bell wheel giving a better than even chance of at least one ring.
+ Toss two fresh fair coins. Let $A$ mean first heads, $B$ second heads, and $C$ a match. Check each pair for independence. Does knowing both $A$ and $B$ leave the chance of $C$ unchanged?
][
+ Two of four tinted cards have a frame, so the chance is $2/4=1/2$. This equals the overall $6/12$.
+ Among 5 and 6, exactly half are even, the same as overall. The first pair is independent. Among 4, 5, and 6 the even fraction rises from $1/2$ to $2/3$. The second pair is dependent.
+ One spin gives $1/4$. Two give $1-9/16=7/16$, still below half. Three give $1-27/64=37/64$, above half, so three is the first count that works.
+ Each event has probability $1/2$. Each pair has just HH in common, with chance $1/4$, the product. But knowing both heads makes a match certain. Independence of every pair alone leaves room for a pattern involving all three.
]

= When a warning light flashes

A stage crew sorts light panels. A scanner flags 90% of flawed panels. One panel gets flagged. Should the crew now give it a 90% chance of having a flaw?

We need two more pieces of information. How common are flaws? How often does a clear panel get flagged? Try an invented batch of 1,000 panels. Exactly 40 have flaws. The scanner flags 90% of those and 5% of the clear panels. Choose one panel uniformly from this batch.

#plate[
  #image("../art/probability-flags.svg", width: 94%, alt: "Among all panels, 40 flawed and 960 clear. Among the flagged panels, 36 flawed and 48 clear.")
][Each strip fills its own width. The lower strip enlarges the group that matters once the light flashes.]

== Count both routes to a flag

Of the 40 flawed panels, $0.90 times 40=36$ are flagged. Of the 960 clear ones, $0.05 times 960=48$ are flagged. So the chance of a flaw *given a flag* is
$ 36/(36+48) = 3/7, $
about 43%. The scanner catches most flaws. Clear panels are so numerous that they still contribute more flags.

A flag is useful information. It raises the flaw chance from $4%$ to about $43%$. Whether to inspect a flagged panel depends on what an inspection costs and what would happen if a flaw went unnoticed.

== From counts to a general rule

Let $F$ mean flaw and $L$ mean a light flashes. The two routes to $L$ go through $F$ or $F^c$. These routes cover every flag and never overlap. Add their path probabilities to obtain $P(L)$.

#idea[Bayes' rule for two routes][
  When both routes have defined branch chances and $P(L)>0$,
  $ P(F | L) = (P(F)P(L | F))/(P(F)P(L | F)+P(F^c)P(L | F^c)). $
  The numerator follows the route of interest. The denominator totals every route consistent with the clue.
]

#worked[A different supplier][
  Suppose a new batch has 200 flawed and 800 clear panels, with the same scanner rates. The scanner now flags 180 flawed and 40 clear. Among flagged panels, the fraction flawed is $180/220=9/11$, about 82%.

  The original fraction of flaws, often called the *base rate*, changed. It changed the answer even though the two scanner rates stayed fixed.
]

#practice[
+ In the original batch, find the chance of a flaw given that the light stays off. Count both ways a panel can avoid a flag.
+ Keep the original batch and the 90% catch rate. A new setting flags just 1 in 40 clear panels. Find the fraction of flagged panels that have flaws.
+ A fair coin chooses between two bags. Bag A holds four moons and one star. Bag B holds one moon and two stars. Draw one tile uniformly. If it is a moon, find the chance the coin selected A.
+ In the original batch, how many clear panels may the scanner flag if *more than half* the flagged panels must have flaws? Keep the catch rate fixed.
][
+ Four flawed and $960-48=912$ clear panels avoid a flag. The chance is $4/(4+912)=1/229$, about $0.44%$.
+ The new setting flags $960/40=24$ clear panels and 36 flawed panels. The fraction is $36/60=3/5$.
+ The A-and-moon route gets $(1/2)(4/5)=12/30$. The B-and-moon route gets $(1/2)(1/3)=5/30$. The A route takes $12/17$ of all moon probability. Counting five moons across the two bags would ignore how the bag was chosen.
+ With 36 flagged flaws, fewer than 36 clear panels may be flagged. The largest possible count is 35. At 36 the fraction would be exactly one half.
]

= How many hits?

A spinner hits a target with chance $1/4$ on each fresh turn. Try four turns. Which is more likely, no hits at all or exactly one hit? The all-miss record is easy to picture. For a single hit there are four places to put it.

== Count paths before weighing them

Use H for a hit and M for a miss. Four turns give $2^4=16$ letter records. A record such as HMMM is more likely than HHHH. Dividing counts by 16 here would give every letter record the same weight.

#plate[
  #image("../art/probability-paths.svg", width: 91%, alt: "Rows of path counts for zero to four turns. The fourth turn gives 1, 4, 6, 4, 1 from zero hits to four.")
][Start with one empty record. A miss goes down left and a hit goes down right. Each row counts records by number of hits, starting with zero hits on the left.]

Why are there six records with two hits? Look at the last turn. Three records with one earlier hit can end in H. Three with two earlier hits can end in M. These groups are disjoint. Adding the two parents at every position builds *Pascal's triangle*. Each outside 1 has just one parent.

#pagebreak()
#worked[Weigh a whole group][
  Every record with exactly one hit has one factor $1/4$ and three factors $3/4$. Multiplication gives the same result in every order. The four records together have probability
  $ 4(1/4)(3/4)^3=108/256. $
  No hits has probability $(3/4)^4=81/256$. One hit wins the comparison. The four different places for a hit more than make up for its smaller chance on one turn.
]

== A reusable method

Write $binom(n,k)$, read “$n$ choose $k$,” for the number of ways to choose $k$ hit positions among $n$ turns. For instance, $binom(4,2)=6$. If each turn has a fresh hit chance $p$ with $0<p<1$, the probability of exactly $k$ hits is
$ binom(n,k) p^k (1-p)^(n-k). $
There are $k$ hits and $n-k$ misses in each record. An exponent of zero gives 1, since that factor is absent. This is the *binomial model*. A draw that empties a bag can change the next hit chance and needs its own tree.

As a check, the five probabilities for zero through four hits in our game have numerators $81,108,54,12,1$ over 256. They add to one whole.

#practice[
+ Build the row of the triangle for five turns. Check its sum against the number of five-letter records.
+ Find the chance of exactly two hits in the four-turn game. List all six qualifying records.
+ Find the chance of at least two hits in four turns in two different ways.
+ A game ends at the first hit or after four turns, whichever comes first. Find the probability that you actually take the fourth turn. Is this the chance of first hitting on turn four?
][
+ Keep the outside ones and add neighbors of $1,4,6,4,1$. The row $1,5,10,10,5,1$ sums to $32=2^5$.
+ HHMM, HMHM, HMMH, MHHM, MHMH, MMHH each have chance $(1/4)^2(3/4)^2=9/256$. Six copies give $54/256$.
+ Add the last three entries to get $(54+12+1)/256=67/256$. Or subtract zero and one hit from the whole, $1-(81+108)/256=67/256$.
+ Everyone whose first three turns miss takes turn four, giving $(3/4)^3=27/64$. A first hit on turn four also needs a final H, so the probability is $(27/64)(1/4)=27/256$.
]

= What is a turn worth?

The first wheel returns. A moon earns 1 point, a star earns 0, and a bell earns 4. A friend offers to exchange each turn for a fixed number of points. Which fixed payment would balance the game on average?

Let $X$ be the score on one spin. A *random variable* is a rule that gives a number for each outcome. Slots 1 and 2 both give $X=1$. Grouping outcomes by their scores gives the *distribution* of $X$.

#plate[
  #table(columns: 4,
    [Score $x$], [0], [1], [4],
    [$P(X=x)$], [$1/4$], [$1/2$], [$1/4$])
][All possible scores appear once. The probability row must add to 1.]

== Level the stacks

Imagine placing a stack of points on each equally likely slot. Share all six points evenly among the four slots. Each slot gets $6/4=1.5$ points.

#plate[
  #image("../art/probability-share.svg", width: 95%, alt: "Stacks of heights 1, 1, 0, 4 compared with four equal stacks of height 1.5.")
][The dashed line marks the height that would use the same total if every stack were level.]

#idea[Expected value][
  Multiply each possible value by its probability, then add. This weighted mean is the *expected value* $E(X)$. For our score,
  $ E(X)=0(1/4)+1(1/2)+4(1/4)=1.5. $
]

A single play can earn 0, 1, or 4 points. The mean describes a balance across possibilities.

#worked[A balanced exchange][
  Give up 2 points to play. The net gains on the four slots become $-1,-1,-2,2$. Their mean is $-2/4=-0.5$. You lose half a point per play on average under the model.

  Every possible gain fell by 2, so the mean fell by 2 as well. A fee of 1.5 points gives zero expected net gain. If the club uses only whole points, charge 3 points for a pair of plays.
]

== Add the rewards

Suppose a second spinner awards a bonus $Y$. To average the total $X+Y$, list the total in each possible record. Adding one column of scores and then the other gives the same sum as adding each row first. Weighting each row by its probability preserves this fact. Thus
$ E(X+Y)=E(X)+E(Y). $
The bonuses may even depend on the first score. A one-point bonus for a moon adds $1 times 1/2=0.5$ to the mean.

#practice[
+ Find the average score of a fair six-sided die. Which single roll earns that score?
+ Change the bell award to $b$ points. What value of $b$ balances a 2-point fee for one play? Keep the other awards fixed.
+ Draw two tiles without replacement from three moons and two stars. Earn 1 per moon. Find your expected score by adding two expectations. Check by listing the possible scores.
+ On the original wheel earn 4 extra points only if the score is zero. Find the new expected score. Why does the addition rule still work?
][
+ Add $1+2+3+4+5+6=21$ and divide by six to get $3.5$. No single roll earns the mean.
+ Two slots earn 1, one earns 0, and one earns $b$. For a mean of 2 the total across four slots must be 8, so $2+b=8$ gives $b=6$.
+ Each position has moon chance $3/5$, giving $E(X)=3/5+3/5=6/5$. From the tree the scores 0, 1, 2 have chances $2/20,12/20,6/20$. Their weighted sum is $(0+12+12)/20=6/5$.
+ Only the star earns the bonus, so it adds $4(1/4)=1$ to the mean of 1.5. The four new scores $1,1,4,4$ average to 2.5. Adding the two score columns works even though the first score determines the bonus.
]

= Two games with the same mean

Game A gives 1 or 3 points with equal chances. Game B gives 0 or 4 with equal chances. You need at least 1 point to finish a puzzle. Which game will you take? What if you need 4 points?

Both games average 2. Game A guarantees at least 1. Only B offers a chance at 4. The mean hides how far individual scores can wander from it.

#plate[
  #image("../art/probability-spread.svg", width: 95%, alt: "On a shared scale centered at 2, game A has points at 1 and 3. Game B has points at 0 and 4.")
][Each dot carries half of its game's probability. Read the brackets as distances in points from the mean.]

== Why square the gaps?

Subtract the mean from each score to get a *deviation*. In game B the deviations are $-2$ and $+2$. Averaging them gives zero. The same cancellation happens for any finite game with mean $mu$ because $E(X-mu)=E(X)-mu=0$.

Absolute distances would give a useful measure. Squaring is another choice. It gives a gap twice as large four times the weight, and leads to a convenient calculation.

#idea[Variance][
  The *variance* is the probability-weighted mean of the squared deviations,
  $ "Var"(X)=E((X-mu)^2). $
]

== Return to points

The *standard deviation* $sigma=sqrt("Var"(X))$ returns to the original units. A square root here means the nonnegative number whose square gives the variance. For example, $sqrt(4)=2$ because $2 times 2=4$. Game A has variance 1 and game B has variance 4 in points squared. Their standard deviations are 1 and 2 points.

#worked[The wheel with scores 0, 1, and 4][
  The mean was $1.5$. Score 0 is $1.5$ below it, score 1 is $0.5$ below it, and score 4 is $2.5$ above it. Use the chances of the three scores.
  $ "Var"(X) = 2.25(1/4)+0.25(1/2)+6.25(1/4) = 2.25. $
  The standard deviation is $sqrt(2.25)=1.5$ points. The bell contributes most of the variance because its award lies far from the mean.
]

== Move or stretch the scale

Add 7 points to every score and the mean moves by 7 too. The gaps stay unchanged. Double each score and the mean doubles, so every gap doubles. The squares grow by a factor of four. A flat bonus shifts a distribution, while a multiplier stretches it.

#practice[
+ A machine gives 3 points every time. Find the mean, variance, and standard deviation. What makes the variance zero?
+ A token is worth 0 with chance $3/4$ and 4 with chance $1/4$. Find the mean and variance. Which outcome contributes more to the variance?
+ Start with game B. Triple every award and then give 1 extra point. Find the new mean and standard deviation. Check by listing the new scores.
+ Design a game with mean 2 and variance 9 using two equally likely scores. Must a score be negative? Can you avoid negative scores if the chances may differ?
][
+ The mean is 3. Every score equals the mean, so every gap is zero. Both the variance and its square root are zero.
+ The mean is $0(3/4)+4(1/4)=1$. The variance is $1(3/4)+9(1/4)=3$. The rarer 4 contributes $9/4$, more than the $3/4$ from zero.
+ The mean becomes $3 times 2+1=7$. The standard deviation becomes $3 times 2=6$. The new scores are 1 and 13, each six points from 7.
+ With equal chances the scores sit equally far from 2. The distance must be 3, giving $-1$ and 5. With unequal chances try 0 with probability $9/13$ and $6.5$ with probability $4/13$. The mean is $26/13=2$ and the variance is $(9 times 4+4 times 4.5^2)/13=9$.
]

= Simulate a stamp collection

A craft table gives one random stamp on each visit. The pictures are a moon, a star, and a bell. Every visit gives each picture a fresh chance of $1/3$. You can visit four times. How likely are you to finish with a complete set?

Try a *simulation*. Use a simpler random device to imitate the stamp rule, repeat the entire four-visit experiment, and count the fraction of experiments that succeed. One *trial* is all four visits.

== Decide the rules before rolling

Use a fair die. Rolls 1 and 2 mean moon, 3 and 4 star, 5 and 6 bell. Roll afresh for every visit. Keep repeats. Mark a success only if the four rolls include every picture. Start the next trial with an empty card.

#worked[Read a short run][
  The first six trials of a computer simulation gave these rolls.
  #align(center)[$3265 quad 2266 quad 5524 quad 6345 quad 6633 quad 5345$]

  The first trial reads star, moon, bell, bell. The second has no star. The third reads bell, bell, moon, star. The last three have no moon. Two of the six trials succeed, giving an estimate of $2/6$.
]

#plate[
  #image("../art/probability-run.svg", width: 100%, alt: "The running fraction jumps in the early stamp trials, then fluctuates near four ninths by trial 240.")
][Each point on the line uses every trial so far. The dots mark 6, 24, 60, 120, and 240 trials. The dashed line comes from counting all possible records.]

== Check the answer by counting

There are $3^4=81$ equally likely picture records. A complete set in four visits must have one picture twice and the other two once each. Choose the repeated picture in 3 ways. Choose its two positions in $binom(4,2)=6$ ways. Arrange the two other pictures in the remaining positions in 2 ways. Each successful record has exactly one such description, giving
$ P("complete")=(3 times 6 times 2)/81=4/9. $

The run ended with 107 successes out of 240, about $44.6%$, close to $4/9$ or $44.4%$. At 60 trials it was $26/60$, about $43.3%$. A running estimate can move away from the target before coming back. Even a very long run will address the wrong question if you silently give a free retry for duplicates.

#practice[
+ Translate the rolls 2156 and 4361 into pictures. Score each trial. Why does 2156 fail even though it has four distinct digits?
+ A teammate uses digits 0 through 9 with equal chances. Assign the digits to pictures to make a fair simulation. What do you do with the spare digit?
+ Find the exact chance of a complete set in three visits. How many of 90 independent three-visit trials would you expect to succeed?
+ Suppose you may return for a fifth stamp. Use the result for four visits and the chance of having just one kind after four to find the five-visit chance.
][
+ The trials give moon, moon, bell, bell and star, star, bell, moon. The first lacks a star. The second succeeds. Two different digits can represent the same picture.
+ Assign 0–2 to moon, 3–5 to star, and 6–8 to bell. Skip every 9 and draw a fresh digit for that same visit. Each picture has three of the nine accepted digits.
+ Of $3^3=27$ records, $3 times 2 times 1=6$ use every picture. The chance is $2/9$. Each trial contributes $2/9$ to the expected count, giving $90(2/9)=20$.
+ All four the same has chance $3/81=1/27$. Exactly two kinds therefore have chance $1-1/27-4/9=14/27$. These trials need the missing kind next, with chance $1/3$. Already complete trials stay complete. The new chance is $4/9+(14/27)(1/3)=50/81$.
]

= The last tile

A fair coin selects one of two boxes in secret. Each box contains four tiles. The host shakes the chosen box and draws one tile at a time uniformly *without replacement*. Before each draw you guess moon or star. You see the tile after guessing and earn 1 point for a correct call. The same box lasts the entire round.

#plate[
  #image("../art/probability-boxes.svg", width: 98%, alt: "Box A holds three moons and one star. Box B holds one moon and three stars.")
][You know both recipes. Only the host knows which box is in play. A new round starts with a fresh coin toss and both boxes full.]

Before calculating, choose a strategy. If the first tile is a moon, should you guess another moon because you suspect box A? Or should you guess a star because one moon has just been removed?

== The first draw teaches us something

The routes to a first moon have probabilities $(1/2)(3/4)=3/8$ through A and $(1/2)(1/4)=1/8$ through B. Together they give $1/2$. The same is true for a first star. Either initial call has the same chance.

#worked[The clue and the missing tile][
  After seeing a moon, the chance of A rises to $(3/8)/(4/8)=3/4$. In A there are two moons among three tiles left. In B there are none. Weight each second-draw chance by the updated chance of its box.
  $ P("second M" | "first M")=3/4 times 2/3 + 1/4 times 0 = 1/2. $
  The two effects cancel exactly. A first star gives the same answer by symmetry.
]

== Look beyond two draws

The events “moon on draw one” and “moon on draw two” are independent even though the draws within either known box are dependent. Does the pattern continue?

Write the visible history on a strip of paper. Stop after two symbols and cross out any impossible box. For each surviving box, list what remains. With two surviving boxes, check whether they still have equal chances. A history that favors a box changes the weights.

Try the game with four scraps of paper in each of two envelopes. Let a partner choose and draw. After a round, check whether your final call depended on the order of the earlier tiles or only on their counts.

#practice[
+ You see MM. Which box was chosen? What is your best chance of a correct third call? Repeat for SS.
+ You see MS. Compare its two path probabilities through A and B. What should you call on draw three? What changes for SM?
+ Find a rule that always wins on the fourth draw. Explain why it works for every possible history, including three identical tiles.
+ Find the largest expected total score a player can earn without seeing the box. Find the chance of a perfect round with your strategy. Compare with being told the box before play and always guessing the more numerous remaining symbol, breaking ties either way.
+ Change the boxes to four moons and one star in A and the reverse in B. Given a first moon, should you now call moon or star on draw two? Give the probability of success.
][
+ MM eliminates B. In A one moon and one star remain, so either call wins with chance $1/2$. SS eliminates A and leaves one of each in B. The same chance applies.
+ The A route has chance $(1/2)(3/4)(1/3)=1/8$. The B route has chance $(1/2)(1/4)(3/3)=1/8$. Both boxes are equally likely. A has two moons left and B two stars. Either call wins with chance $1/2$. For SM, A gives $(1/2)(1/4)(3/3)$ and B gives $(1/2)(3/4)(1/3)$, again $1/8$ per box.
+ Each complete box has an odd number of moons, either one or three. If the first three tiles contain an even number of moons, call moon to make the total odd. If the count is odd, call star. Three moons must be followed by a star and three stars by a moon.
+ At each of the first three calls, every available history leaves a $1/2$ chance for either guess. The last call can be certain. Add the four expected scores to get $1/2+1/2+1/2+1=2.5$. A perfect round requires three correct guesses followed by the certain call, giving $(1/2)^3=1/8$.

  If the box is known, its lone minority tile is equally likely in each position. Suppose it is a star and you break a tie by guessing moon. A star in position 1, 2, or 3 gives exactly one mistake. A star in position 4 gives a perfect round. Reversing the tie choice swaps the last two cases. Thus the mean is $(3+3+3+4)/4=3.25$ and the perfect chance is $1/4$.
+ A first moon now gives A probability $(4/5)/(4/5+1/5)=4/5$. The remaining moon fractions are $3/4$ in A and zero in B. Call moon with chance $(4/5)(3/4)=3/5$ of success. The changed recipes break the earlier cancellation.
]
