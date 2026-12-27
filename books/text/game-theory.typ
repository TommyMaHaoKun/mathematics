#import "../press.typ": *
#show: course.with("game-theory", 16, 20, [When does it pay to make your next move predictable, and when should you keep it random?])
#start[You can solve linear equations and inequalities, use fractions and probabilities, and sum a geometric series.][You will analyze choices made together or in sequence, test proposed strategies against deviations, and design rules for a crowded rehearsal space.]

= Two players, one outcome

Two musicians, Aria and Bo, agree to rehearse after lunch. They forget to say where. Each must choose either the Studio or the Hall before seeing the other's choice. Both would rather rehearse together than alone. Aria likes the Studio's acoustics. Bo prefers the Hall's piano.

Choose a room as Aria. Now imagine learning that Bo usually picks the Hall. Would you change your mind? Which facts about the situation did you use in each answer?

== Write down what is known

A *player* is a decision maker. An *action* is an available choice at a decision point. A *strategy* specifies what the player would do at every decision point they might face. In a single simultaneous choice, a pure strategy is just an action. In a longer game, it can include plans for situations that never occur.

A *payoff* assigns a number to the result for one player. Larger numbers mean better outcomes for that player. We will take the numbers in our examples as stipulated preferences. In this first game an unsuccessful meeting earns zero for both.

#plate[
  #table(columns: 3, [Aria / Bo], [Studio], [Hall],
    [Studio], [$(4,2)$], [$(0,0)$],
    [Hall], [$(0,0)$], [$(2,4)$])
][Aria chooses a row and receives the first number. Bo chooses a column and receives the second.]

#worked[Read one row and one column][
  Fix Bo's choice at Studio. Compare the first numbers *down* its column. Aria gets 4 for Studio and 0 for Hall, so Studio is better. Now fix Aria's choice at Hall. Compare the second numbers *across* that row. Bo gets 0 for Studio and 4 for Hall, so Hall is better. These are separate conditional statements.
]

A frequent error is to compare 4 with 2 inside one cell. Those numbers belong to different people. They do not tell Aria whether to change rooms. To evaluate a switch, change only the coordinate Aria controls and compare Aria's two payoffs.

== Timing changes the game

“Simultaneous” means neither observes the other's current action before choosing. The musicians may physically leave at different times. If Bo can instead wait and observe Aria's destination, Bo can plan to follow Aria to whichever room she chooses. That contingent plan has more content than a column label. Anticipating it, Aria can obtain her preferred meeting.

Our game also assumes that payoffs reflect all relevant considerations. If one player values keeping a promise, breaking a promise can change that player's numbers. If the rooms cannot be used on certain days, the action sets change. Before doing algebra, say whose decisions, what information and which alternatives the numbers describe.

#practice[
+ If Aria chooses Hall and Bo chooses Studio, state the payoffs. How much would each gain by switching alone?
+ Suppose only Aria's payoff for meeting in the Hall rises from 2 to 5. Draw the revised table. Which room does Aria prefer if she knows Bo will choose Studio?
+ Aria chooses first and Bo observes her. List all pure strategies for Bo, including choices after either observed room.
+ Each player adds a fixed positive number to every one of their own payoffs. Which comparisons of pure actions can change? Prove your answer.
][
+ The cell gives $(0,0)$. Aria alone can move to Studio to receive 4, gaining 4. Bo alone can move to Hall to receive 4, also gaining 4. The two proposed changes lead to different meetings.
+ The rows become $((4,2),(0,0))$ and $((0,0),(5,4))$. Against Studio, Aria still compares 4 with 0. The new 5 is available only if Bo chooses Hall.
+ In order after Studio and after Hall, the possible pairs are Studio and Studio, Studio and Hall, Hall and Studio, and Hall and Hall. The second pair follows Aria. Each pair specifies two responses even though only one will be used.
+ None. A change from payoff $a$ to payoff $b$ becomes a change from $a+c$ to $b+c$. The difference remains $b-a$, preserving both strict preferences and ties.
]

= A reason to rule out an action

Two groups share a rehearsal room. Each can spend its break resetting the room for the next session, or skip the work. Everyone values the room being ready, but each group would rather have the other do the work. Consider the following payoffs, with the row group receiving the first entry.

#plate[
  #table(columns: 3, [Row / Column], [Reset], [Skip],
    [Reset], [$(3,3)$], [$(0,5)$],
    [Skip], [$(5,0)$], [$(1,1)$])
][Hold one group's decision fixed while comparing the other group's two choices.]

When Column resets, Row gains $5-3=2$ by skipping. When Column skips, Row gains $1-0=1$ by skipping. Thus Skip *strictly dominates* Reset for Row. The table is symmetric, so the same conclusion holds for Column. An action that strictly dominates every alternative is *strictly dominant*.

Both groups choosing Skip gives $(1,1)$. Both choosing Reset gives $(3,3)$, better for each. This tension between individual incentives and a shared improvement is a *prisoner's dilemma*. Each group's gain from a unilateral change differs from the gain when both change. To make Reset attractive, the rules or the payoffs may have to change.

== Eliminate in rounds

#worked[A choice becomes unappealing after another goes][
  Consider a different game.
  #plate[
    #table(columns: 3, [Row / Column], [Left], [Right],
      [Top], [$(3,2)$], [$(1,0)$],
      [Middle], [$(2,4)$], [$(4,1)$],
      [Bottom], [$(1,0)$], [$(0,5)$])
  ][At first Column would prefer Right against Bottom.]
  Top strictly dominates Bottom for Row. Remove Bottom. In the two remaining rows Column now gains by choosing Left, since $2>0$ and $4>1$. Remove Right. Against Left, Top beats Middle by one. The surviving choices are Top and Left.
]

The first deletion only requires Row to avoid a uniformly worse action. The second asks Column to rely on Row doing so. The third asks Row to rely on Column's reasoning. Longer chains require stronger assumptions about what the players know about one another. Check those assumptions before treating a prediction as behavior.

== A tie changes the logic

An action *weakly dominates* another if it gives at least as much against every opposing choice and strictly more against some choice. If Row believes the opponent will certainly choose a column where the two actions tie, using the weakly dominated action could still be a best reply. Removing it may erase stable outcomes. Strict and weak inequalities serve different jobs.

#practice[
+ In the reset game, a rule deducts 1.5 from a group's own payoff whenever it skips. Is either action now strictly dominant?
+ How large must that deduction be for Reset to strictly dominate Skip? What happens exactly at the threshold?
+ In the three-row game, can Middle also eliminate Bottom at the first step? Does doing so alter the subsequent comparisons?
+ Row's two payoff lists against Left and Right are $(2,1)$ for Top and $(2,0)$ for Bottom. Column always receives zero. Explain how removing a weakly dominated row could remove an outcome where neither player wants to switch.
][
+ Against Reset, skipping now gives 3.5 versus 3 for resetting. Against Skip, skipping gives $-0.5$ versus zero. The preferred action changes with the column, so neither dominates strictly.
+ Let the deduction be $d$. Require $3>5-d$ and $0>1-d$. The stronger condition is $d>2$. At $d=2$ resetting ties against Reset and wins against Skip, giving weak dominance.
+ Middle gives 2 against Left and 4 against Right, exceeding Bottom's 1 and 0. Removing the same row leaves the same two comparisons for Column and then the same choice for Row.
+ Top weakly dominates Bottom. At Bottom and Left, Row already receives 2 and would tie by switching. Column is indifferent everywhere. Deleting Bottom therefore removes an outcome with no profitable individual switch.
]

= Best replies and equilibrium

Return to the musicians. If Bo is bound for the Studio, Aria wants to go there too. At their meeting in the Studio, Bo also prefers staying, even though Bo would have liked a meeting in the Hall more. Each decision holds up against a change by its own player.

A *best reply* to a specified opposing strategy maximizes one's own payoff against it. A *Nash equilibrium* is a profile of strategies in which every player is using a best reply to the others. Equivalently, no player can improve their payoff by changing their strategy alone. Every action tied for the highest payoff is a best reply.

#plate[
  #image("../art/game-theory-response.svg", width: 95%, alt: "The two musicians receive 4 and 2 at the Studio and 2 and 4 at the Hall. Both get zero if their rooms differ. Each matching cell has a best reply marked for both musicians.")
][The teal circles mark Aria's best replies down each column. Rust circles mark Bo's best replies across each row. Two circles in one cell identify an equilibrium.]

== Find every equilibrium in pure actions

#worked[Two places to meet][
  In the first column mark the 4 for Aria. In the second mark her 2. In the top row mark Bo's 2 and in the bottom row his 4. Both diagonal cells are equilibria. The two off-diagonal cells each offer a profitable move. Since we inspected every cell we have found every pure equilibrium.
]

Equilibrium alone has not selected the room. A convention such as “meet where we rehearsed yesterday” can coordinate the players if each believes the other follows it. A public draw could select one of the meetings. Later we will compare such a shared draw with independent random choices.

#pagebreak()

== Efficiency asks a different question

An outcome is *Pareto efficient* among a stated set if no other allowed outcome improves at least one player's payoff while making nobody worse off. Both meetings are efficient among pure outcomes. Aria's payoff 4 is available only at the Studio meeting and Bo's payoff 4 only at the Hall meeting. A missed meeting is inefficient because either coordinated meeting helps both.

The reset game offers a different lesson. Both skipping is an equilibrium by strict dominance, but both resetting improves each payoff. A test that allows a coordinated change can reject a profile that survives every individual change.

== A pure equilibrium may be missing

In a matching game both players choose red or blue. Row gets 1 if the colors match and $-1$ otherwise. Column gets the negative of Row. At a match, Column can improve by changing. At a mismatch, Row can improve by changing. These two cases exhaust the table. To look for a stable outcome, we will need a larger strategy set.

#practice[
+ Find the pure equilibria of the reset game with the 1.5 deduction from the preceding lesson. Check all four cells.
+ In a game the top row is $(3,2),(1,2)$ and the bottom row is $(3,1),(4,0)$. Find all pure equilibria. Be careful to retain ties.
+ In the same game, which pure outcomes are Pareto efficient? Compare with the equilibrium list.
+ Three players each choose a color. A player gets 1 when choosing the same color as both others and zero otherwise. With two colors, find all pure equilibria and justify that none are missing.
][
+ Each group now prefers Skip against Reset and Reset against Skip. Thus Reset with Skip and Skip with Reset are equilibria. At both resetting either player wants to skip. At both skipping either wants to reset.
+ Against Left both rows give Row 3, so mark both. Against Right mark Bottom for 4. Against Top both columns give Column 2, and against Bottom mark Left for 1. The doubly marked cells are Top with Left and Bottom with Left.
+ The top-left payoff $(3,2)$ improves on $(1,2)$ and $(3,1)$, leaving those two inefficient. The bottom-right payoff $(4,0)$ has the largest first coordinate and is also efficient. Thus an efficient outcome can fail equilibrium and an equilibrium can fail efficiency.
+ Both unanimous profiles give everyone the greatest payoff, so both are equilibria. In any other profile there are two choosing one color and a lone player choosing the other. That player can switch to turn zero into one.
]

= Why mix between actions?

Imagine that each musician privately flips a weighted coin to choose a room. Let $p$ be Aria's probability of Studio and $q$ be Bo's probability of Studio. Assume the two draws are independent. A *mixed strategy* is a probability distribution over pure strategies. We compare random payoffs by their expected values, taking the numbers in the table as utilities suitable for this calculation.

Against Bo's mix, Aria earns 4 at the Studio if Bo goes there and zero otherwise. The expected payoff of committing to Studio is $4q$. Committing to Hall yields $2(1-q)$. If Aria mixes, her expected payoff becomes
$ p(4q)+(1-p)2(1-q). $

#plate[
  #image("../art/game-theory-mix.svg", width: 92%, alt: "As Bo's Studio probability rises from zero to one, Aria's Studio payoff rises from zero to four and her Hall payoff falls from two to zero. The lines cross at probability one third.")
][Aria prefers Hall to the left of the crossing and Studio to the right. At the crossing both pure choices yield the same expected payoff.]

A weighted average cannot exceed its largest entry. Thus a player will willingly assign positive probability to several actions only when all of them tie for best expected payoff. The set of actions given positive probability is called the *support*.

#worked[Make the other player indifferent][
  For Aria to mix between rooms we need $4q=2(1-q)$, so $q=1/3$. For Bo to mix, his Studio payoff $2p$ must equal his Hall payoff $4(1-p)$, so $p=2/3$. Both probabilities are feasible. At these values every mixture of the two rooms gives Aria $4/3$ against Bo's fixed strategy. The same is true for Bo against Aria. Neither can gain by changing alone.
]

#pagebreak()

Notice whose probability comes from each equation. Aria's indifference determines *Bo's* probability. It would be a mistake to set Aria's probability so that her own two pure actions “average out.” The expected payoff of each pure action depends on what the opponent does.

== Compare independent draws with a convention

The probability of a Studio meeting is $p q=2/9$. The probability of meeting in the Hall is $(1-p)(1-q)=2/9$. Hence the two players miss each other with probability $5/9$. Mixing is stable here, yet it often fails the purpose of meeting.

A shared fair coin selecting either room would produce a meeting every time if both follow it. Each would receive an expected payoff of 3. The same personal probability of one half for each room could come from two independent fair coins. Those would give only a one-half probability of meeting. Joint probabilities matter as much as individual ones.

#practice[
+ If $q=0.6$, compute Aria's expected payoff from each room and from mixing equally. Which is a best reply?
+ Could an equilibrium have Aria choosing Studio for certain and Bo genuinely mixing? Explain.
+ Find the independent mixed equilibrium of the red-blue matching game. Compute both expected payoffs.
+ Change Aria's payoff at a Studio meeting to 6, keeping the other payoffs fixed. Find the new interior mixing probabilities. Which player's probability changes?
][
+ Studio gives $4(0.6)=2.4$, Hall gives $2(0.4)=0.8$, and an equal mixture gives 1.6. Studio alone maximizes Aria's payoff.
+ No. At $p=1$, Bo earns 2 at the Studio and zero at the Hall. A positive Hall probability gives less than 2, so his unique best reply is Studio.
+ If Column chooses red with probability $q$, Row earns $2q-1$ from red and $1-2q$ from blue. Equality gives $q=1/2$. The reversed preferences similarly require $p=1/2$. Each payoff is zero. Either pure choice ties at that value, so no mixture can improve it.
+ Aria's tie now reads $6q=2(1-q)$, giving $q=1/4$. Bo's payoffs have not changed, so $2p=4(1-p)$ still gives $p=2/3$. Bo now chooses Studio less often to keep Aria indifferent.
]

= A worst-case guarantee

A puzzle awards points to Row and charges Column exactly the same number. Such a game is *zero-sum*. Display just the amount Row earns. Row wants a larger value and Column a smaller one. Either player can privately randomize before the simultaneous reveal.

#plate[
  #table(columns: 3, [Row / Column], [Left], [Right],
    [Top], [4], [0],
    [Bottom], [1], [3])
][Row receives the entry and Column its negative.]

If Row commits to Top, Column could hold Row to zero. Bottom guarantees at least one. If Column commits to Left, Row could earn four. Right caps Row at three. The gap between one and three shows that these pure guarantees leave room for improvement.

== Maximize the lower envelope

Let Row choose Top with probability $p$. Against Left the expected return is $4p+1(1-p)=1+3p$. Against Right it is $3(1-p)=3-3p$. Every randomized column gives a weighted average of these two, so the lower one is precisely Row's worst possible expected payoff.

#plate[
  #image("../art/game-theory-floor.svg", width: 92%, alt: "Row's return against Left rises from 1 to 4. Against Right it falls from 3 to zero. The lower of these two lines reaches 2 at a Top probability of one third.")
][Follow the teal lower envelope. At its highest point both opposing pure actions give the same return.]

#pagebreak()

#worked[Meet a lower bound with an upper bound][
  Up to the crossing, the lesser line $1+3p$ increases. Beyond the crossing, $3-3p$ decreases. At $p=1/3$ both equal 2, so Row can guarantee 2 in expectation.

  If Column chooses Left with probability $q$, Top yields $4q$ and Bottom yields $q+3(1-q)=3-2q$. Choosing $q=1/2$ makes both 2. Hence Column holds every row strategy to an expected value of 2. The guarantees match, proving that the pair is an equilibrium with value 2.
]

An individual play can still pay zero or four. The guarantee concerns the expectation against a strategy that cannot see the realized draw before acting.

== A general comparison

Let $F(p,q)$ be Row's expected payoff. For any strategies the minimum over columns at fixed $p$ is at most $F(p,q)$, which in turn is at most the maximum over rows at fixed $q$. Thus the best guarantee Row can secure is at most the tightest cap Column can enforce. This is the *maximin–minimax inequality*. In the worked problem, constructing matching strategies proves equality directly.

For a larger table, try a candidate mix and check *every* opposing pure choice. A tie between two columns is of little use if a third can drive the payoff lower. With several rows, introduce a floor $v$ and require the expected return against each column to be at least $v$. Maximizing $v$ under those linear inequalities and the probability constraints gives a linear program.

#practice[
+ If Row uses $p=0.6$, find the expected payoff against each column. What is the worst case?
+ In a different zero-sum game the top row is $5,2$ and the bottom row $3,1$. Find a pure equilibrium by matching guarantees.
+ Add a third column to the original table, paying 1 against both rows. Find the new value and a pair of strategies certifying it.
+ Suppose Column could see Row's actual draw before acting in the original game. Find Row's best expected return against an opponent who uses this information.
][
+ Against Left the payoff is $1+3(0.6)=2.8$. Against Right it is $3-3(0.6)=1.2$. Right realizes the smaller value, so the guarantee falls to 1.2.
+ Top guarantees at least 2. Right holds either row to at most 2. Their intersection pays 2, certifying a pure equilibrium.
+ The new column caps the value at 1. Bottom gives 1, 3 or 1, so guarantees at least 1. Bottom with the new column attains that value.
+ Column would select Right against Top for zero and Left against Bottom for one. Row's average becomes $1-p$. Its maximum is one at $p=0$. Observing the realized action removes the protection of a private draw.
]

= A threat after entry

A new performance group A is deciding whether to enter a festival. The established group B can share the stage or block access after seeing entry. If A stays away the game ends. If A enters, sharing leaves both better off than a dispute, though B would most like to keep the stage alone.

#plate[
  #image("../art/game-theory-tree.svg", width: 94%, alt: "A can stay for payoffs (1, 4) or enter. Entry lets B choose Share for (3, 2) or Block for (0, 0).")
][Read from left to right. Each dot belongs to the named decision maker. Terminal payoffs list A first.]

== Solve from the last decision

At the right-hand decision B can receive 2 by sharing or zero by blocking. B chooses Share. Replace that decision in A's calculation by the eventual outcome $(3,2)$. A then compares 3 for entry with 1 for staying and chooses Enter. This process of solving from the end is *backward induction*.

The profile Enter and Share is a Nash equilibrium. A would lose by staying and B would lose by blocking. But what happens if A expects a block? Given Block, staying earns 1 instead of zero. Given Stay, B's plan after entry never takes effect, so switching it leaves B's payoff at 4. Thus Stay and Block also pass the unilateral-change test.

#worked[Ask whether the continuation is credible][
  A *subgame* here is the remaining tree from a decision point, including every branch below it. A *subgame-perfect equilibrium* prescribes a Nash equilibrium in every subgame, including the whole game. Test the continuation after entry even if the proposed path avoids it. At that point Block loses two units relative to Share. So Stay and Block fails this stronger test. Enter and Share passes.
]

== Write down complete strategies

In a longer tree the same player may act after several histories. If B also chose an action after Stay, B's strategy would need one response after Stay and another after Enter. That remains true when one history seems implausible. The alternative response can affect A's initial incentives.

Backward induction applies to finite games of perfect information, in which each mover sees exactly which decision node has been reached. Assign a best action at each last node. Assuming the later subtrees already have equilibrium continuations, the mover at the previous node picks a best continuation. A deviation inside any later subtree cannot improve the deviator's payoff there. Working up the finite tree establishes an equilibrium in every subtree. A tie may produce several valid choices and change earlier incentives.

If B cannot tell whether A entered when choosing its plan, B's decisions are linked by missing information. Solving the two possible situations independently could prescribe actions B cannot distinguish. Always draw what the player can observe.

#practice[
+ Change B's payoff from blocking after entry to 3, leaving the other numbers fixed. Solve by backward induction.
+ Instead let B's payoff from blocking be 2. Find all pure subgame-perfect profiles. Is the outcome unique?
+ In the original game, B can sign a binding contract before A moves that forces Block after entry. It costs B one unit regardless of A's action. Should B sign if the subsequent game follows backward induction?
+ Suppose B has three choices after Stay and two choices after Enter, observing which occurred. How many pure strategies does B have? Distinguish a strategy from the action observed on one path.
][
+ At the final decision B receives 3 by blocking versus 2 by sharing. Anticipating zero after entry, A stays for 1. The complete profile is Stay and Block.
+ B is indifferent after entry. Given Share, A chooses Enter. Given Block, A chooses Stay. Both continuations are optimal in the subgame, so both resulting profiles are subgame-perfect with different outcomes.
+ Without a contract B obtains 2. A binding block leads A to stay, earning B $4-1=3$. B benefits by signing. A promise that could be abandoned without cost would leave the old continuation incentives intact.
+ There are $3 times 2=6$ response pairs. Only the action after A's actual move is observed, but the strategy specifies what B would do in the other case too.
]

= Win by leaving a losing position

Place ten counters on a table. Two players alternate, removing one, two or three counters each turn. Whoever takes the last counter wins. With a friend, play once before reading the strategy. Keep track of the counts left after each turn. A pattern is easier to see from the end of the game.

A position is *winning* if the player about to move can force a win. It is *losing* if every legal move gives the opponent a winning position. A player facing zero counters has no legal move and loses. From one, two or three, move directly to zero. From four, every choice leaves one of those winning counts.

#plate[
  #image("../art/game-theory-stones.svg", width: 95%, alt: "Counts one through three each have an arrow to zero. Counts five through seven each have an arrow to four. Zero, four and eight are marked as losing positions.")
][From each teal position an arrow gives a move into a rust position. A player facing a rust position loses against correct play.]

#worked[Prove the pattern for every count][
  The losing counts are exactly the multiples of four, including zero. Every other count can reach the preceding multiple by subtracting its remainder upon division by four. No allowed move joins two multiples. Since every move reduces the count, these two facts and the terminal case prove the claim by induction.

  At ten remove two to leave eight. If your opponent next takes $k$, answer with $4-k$. Each pair consumes four and ends with your move. You will take the last counter.
]

== Two piles change the invariant

Now allow a player to remove any positive number from exactly one of two piles. Normal play still awards the last counter. The losing positions are pairs of equal sizes. From unequal piles, reduce the larger to match the smaller. From an equal pair, any legal move makes them unequal. The empty pair is losing and play is finite. This is the same proof structure using a different property.

== Several piles and a column of bits

The game of *Nim* extends this rule to many piles. Write their sizes in binary and mark columns containing an odd number of ones. A position is losing exactly when no columns are marked.

To prove it, note that changing one pile changes at least one binary digit, flipping that column's parity. Hence a move from an unmarked position always creates a mark. If there are marks, choose a pile with a one in the highest marked column. Flip that pile's digit in every marked column. The highest change is from one to zero, so the pile becomes smaller. Each marked column is repaired and all others stay even. The new position is unmarked. The empty position is unmarked and losing, so induction on the total number of counters proves the claim.

#worked[Repair three columns at once][
  Five, three and one have binary forms 101, 011 and 001. The columns count fours, twos and ones, so 101 represents $4+0+1=5$. All three columns have odd counts of ones. Choose 101 for its leftmost digit and flip all three digits to get 010. Reduce the pile of five to two. The rows 010, 011 and 001 now have column totals zero, two and two.
]

#practice[
+ With 23 counters and moves of one through three, give the first winning move and a reply if the opponent then takes one.
+ Generalize to moves of one through $m$, with the last move winning. Prove your rule.
+ In two-pile Nim the piles contain 7 and 11 counters. What move wins? How should you reply if your opponent then empties one pile?
+ In three-pile Nim the piles are 3, 4 and 6. Write them in binary, identify the marked columns and give a move making every column even.
+ Return to moves of one through three but make taking the last counter lose. Find the losing positive counts and prove them. State how the terminal convention changes.
][
+ Remove the remainder 3 to leave 20. After the opponent takes one, remove three to leave 16. Continuing to make paired moves sum to four preserves the winning plan.
+ Multiples of $m+1$ are losing. A nonmultiple has remainder between one and $m$ and can lose exactly that remainder. Any move from a multiple leaves a nonmultiple. Induction begins at zero.
+ Remove four from 11 to leave seven in each pile. If the opponent empties one, empty the other. This reaches the empty equal pair on your own turn.
+ The binary rows are 011, 100 and 110. Only the ones column is odd. Reduce 3 from 011 to 010, giving piles 2, 4 and 6. Every column now contains an even number of ones.
+ One is losing because its only move takes the last counter. The losing positive counts are $1,5,9,...$. Any larger count outside this list can move to the preceding listed count. Every move from a listed count above one goes outside the list. A player presented with zero has just seen the opponent take the last counter and wins under the revised rule.
]

= Tomorrow changes today's incentive

The two groups resetting a room now face the same decision after every rehearsal. Both resetting gives 3 each. Both skipping gives 1 each. A solitary skipper earns 5 while the group that resets receives zero. In a single meeting, Skip is strictly dominant. Could future rehearsals change the incentives?

== A known last rehearsal

If there are exactly two meetings and the groups see the first outcome, both will skip in the second after every history. No promise to reset in the second meeting can change that strict last-stage comparison. The first meeting therefore adds the same future payoff to either current action. Both skip in the first as well. With a fixed finite number of meetings the same induction works backward through every stage.

Now suppose there is no stated final date. Give future payoffs a weight $delta$ between zero and one, exclusive. The value of a stream starting today is $u_0+delta u_1+delta^2 u_2+...$. A constant stream $c$ has value $c/(1-delta)$. The factor might encode impatience or the chance that interaction continues, provided the assumptions support that interpretation.

#plate[
  #image("../art/game-theory-trigger.svg", width: 96%, alt: "The upper row pays 3 at every rehearsal. The lower row pays 5 once and then 1 at every subsequent rehearsal.")
][Each circle shows a current payoff before discounting. Compare the gain today with the losses from tomorrow onward.]

#pagebreak()

#worked[An unforgiving strategy][
  Consider this public-history strategy. Reset while everyone has reset in every earlier meeting. After any skip, skip forever. When both use this plan, cooperation at a clean history gives $3/(1-delta)$. A first deviation earns 5 now. Thereafter the other group always skips, making one's best response Skip for a stream of ones. The deviation value is $5+delta/(1-delta)$.

  Staying with the plan is at least as good when
  $ 3>=5(1-delta)+delta, $
  or $delta>=1/2$. At a history already containing a skip, skipping is a best reply to perpetual skipping. Thus the punishment is credible.
]

Why did one comparison suffice? Any changed plan that ever differs during cooperation has a first skip. Earlier payoffs match the prescribed plan. At the first difference the inequality compares cooperation with the greatest possible continuation after skipping. Delaying the difference multiplies both sides of that comparison by the same positive discount factor. A randomized deviation averages such possibilities and cannot improve them.

== Many equilibria can coexist

Always skipping is also an equilibrium after every history, for any discount factor, since the other group's actions never change. Patience makes the cooperative plan sustainable under the proposed strategy. It does not force groups to coordinate on it. With unreliable observation an accidental skip can end all future cooperation, so a more forgiving plan may be worth studying separately.

#practice[
+ With $delta=0.6$ calculate the two present values from a clean history. Repeat for $delta=0.3$.
+ Replace the one-time temptation payoff 5 with 7 while leaving all other numbers fixed. Find the new patience threshold.
+ A plan calls for mutual skipping for exactly one future round after a deviation, then cooperation resumes. A new deviation during a cooperative round triggers the same one-round punishment. Test whether skipping once in a cooperative round can pay when $delta<1$.
+ Explain why an announced final rehearsal destroys the backward justification for a punishment threat in this particular game. Identify the property of the stage game used by the argument.
][
+ At 0.6 the values are $3/0.4=7.5$ and $5+0.6/0.4=6.5$. At 0.3 they are about 4.286 and 5.429. The lower weight favors the immediate gain.
+ Require $3>=7(1-delta)+delta$, giving $6delta>=4$. Thus $delta>=2/3$. A larger immediate temptation needs greater weight on future cooperation.
+ A first skip gains two today. Mutual skipping next round loses two compared with cooperation, weighted by $delta$. After that payoffs match. The net gain $2-2delta$ stays positive for every $delta<1$, so the plan fails this deviation test.
+ In the last rehearsal the action Skip is strictly dominant for each player, giving a unique equilibrium regardless of the past. The fixed continuation then leaves the same incentives one stage earlier. Induction gives skipping throughout in a subgame-perfect solution.
]

= A player knows something private

A festival invites a performer. The organizer must reserve either a featured slot or a backup plan. The performer simultaneously chooses whether to volunteer. They know their own preparation level. The organizer knows only that the performer is prepared with probability $p$ and new to the material with probability $1-p$.

A player's privately known characteristic is called a *type*. A strategy for a player who observes their type must prescribe what to do for every possible type. Others use beliefs about those types to calculate expected payoffs.

#plate[
  #table(columns: 3, [Performer / Organizer], [Feature], [Backup],
    [Prepared, volunteer], [$(3,3)$], [$(-1,0)$],
    [New, volunteer], [$(-2,-4)$], [$(-1,0)$],
    [Pass, either type], [$(0,-1)$], [$(0,0)$])
][Only the row appropriate to the performer's type and the option to pass are available to that performer.]

#worked[Check a proposed type-dependent strategy][
  Suppose the prepared performer volunteers, the new performer passes and the organizer chooses Feature. A prepared performer receives 3 for volunteering and zero for passing. A new performer receives $-2$ for volunteering and zero for passing. Both prescriptions are best replies for their types.

  Given those choices, Feature pays the organizer $3p-(1-p)=4p-1$. Backup pays zero. Thus the proposed profile is an equilibrium whenever $p>=1/4$. The organizer averages over types, while the performer conditions on the actual type.
]

This is a *Bayesian Nash equilibrium*. Each type with positive probability chooses a best reply in expected payoff given its information, and so does the uninformed player. We will use priors strictly between zero and one. Another equilibrium here has both types pass and the organizer select Backup. Against Backup even the prepared performer would lose one by volunteering. With both passing, Feature costs the organizer one.

#pagebreak()

== Update after an imperfect observation

Imagine an independent panel records a sample audition before the organizer acts, and the organizer can see its result. Suppose the prior is 0.4. A prepared performer passes the audition with probability 0.8, a new performer with probability 0.2. Here passing the audition is an observation, distinct from declining to volunteer.

#plate[
  #image("../art/game-theory-signals.svg", width: 90%, alt: "Of 40 prepared performers, 32 pass the audition and 8 miss. Of 60 new performers, 12 pass and 48 miss.")
][Think of 100 cases in the proportions specified. Among 44 audition passes, 32 come from prepared performers.]

After a pass, the conditional probability of preparation is $32/(32+12)=8/11$. After a miss it is $8/(8+48)=1/7$. These are *posterior beliefs*. With the volunteering strategy held fixed, they lead to different organizing choices under the threshold test. If the performer anticipates the organizer's use of the audition, the volunteering incentives must also be checked.

#practice[
+ At $p=0.2$, evaluate the organizer's alternatives when only the prepared type volunteers. Does the proposed Feature profile survive?
+ Suppose the organizer randomly selects Feature with probability $q$. At what $q$ is the prepared performer indifferent? Would a new performer ever volunteer?
+ At $p=1/2$ find a mixed equilibrium where the prepared type volunteers with probability $r$ strictly between zero and one and the new type passes. Determine $r$ and $q$.
+ Return to the audition probabilities with prior 0.4. Suppose only the organizer sees the result and uses Feature after a pass and Backup after a miss. Check that only prepared performers volunteering is still a best reply by type.
][
+ Feature gives $4(0.2)-1=-0.2$ while Backup gives zero. The organizer would switch, so that profile fails.
+ A prepared volunteer earns $3q-(1-q)=4q-1$, equal to zero at $q=1/4$. A new volunteer earns $-2q-(1-q)=-1-q$, always below passing.
+ Feature gives 3 if a prepared volunteer appears, with probability $r/2$, and $-1$ otherwise. Its expected value is $2r-1$. Equality with Backup requires $r=1/2$. The previous tie gives $q=1/4$, and the new type strictly prefers passing.
+ A prepared performer expects Feature with probability 0.8, so volunteering gives $4(0.8)-1=2.2$ versus zero. A new performer expects Feature with probability 0.2, giving $-1-0.2=-1.2$ versus zero. The posterior comparisons justify the organizer's rule as well.
]

= A signal someone can choose

An audition result may reveal preparation by chance. A performer can also *choose* whether to send a signal. An organizer seeing a polished demo must now consider who would find it worthwhile to make one.

Use a new game. Nature chooses a prepared performer with probability 0.4 or a new performer with probability 0.6. The performer privately observes the type and decides whether to make a demo. The organizer sees only the demo decision, then selects the performer or uses a backup. Selection is worth 3 to either type before costs. Backup gives the performer zero before costs. A demo costs a prepared performer 1 and a new performer 4, paid regardless of selection.

#plate[
  #table(columns: 3, [Organizer's action], [Prepared], [New],
    [Select], [2], [$-2$],
    [Backup], [0], [0])
][The organizer earns the displayed payoff according to the actual type. Demo costs belong to the performer.]

== Work from beliefs to reactions

Let $r$ be the organizer's belief after observing a particular signal that the performer is prepared. Selection gives $2r-2(1-r)=4r-2$. Backup gives zero. Select when $r>1/2$, take backup when $r<1/2$, and either action works at equality.

#worked[A separating pattern][
  Suppose prepared performers make a demo and new performers do not. Both observations occur with positive probability. Conditional on seeing a demo, preparation has probability one. Without a demo the probability is zero. The organizer should select after a demo and take backup otherwise.

  The prepared type gets $3-1=2$ from the demo versus zero from silence. The new type gets $3-4=-1$ from imitating versus zero from silence. Both prefer the proposed actions. The beliefs, reactions and signals are consistent.
]

== What if nobody sends a demo?

Suppose both types stay silent, a *pooling* pattern. With no demo the organizer retains the prior 0.4 and takes backup. Seeing a demo has probability zero under this plan. Ordinary conditioning on that event would divide by zero. A full account must supply a belief there and check the response.

For example, suppose after a surprise demo the organizer assigns probability 0.2 to preparation and still takes backup. Neither performer gains by spending on a demo. This supports pooling under a test requiring optimal actions at each information set and Bayesian updating wherever the observation has positive probability. Some stronger refinements would challenge that off-path belief. The new type loses from a demo even with certain selection, while the prepared type could gain. Which type would plausibly experiment?

== The cost difference does the work

In the separating example an impressive demo conveys information only because the incentives differ. If both types could make a demo for 1, both would seek selection under the same response rule. That imitation changes the organizer's posterior and breaks the proposed pattern.

#practice[
+ With belief $r=0.65$, compute the organizer's expected payoff from selecting. How does the decision change at $r=0.5$?
+ Keep the separating responses. Let demo costs be $c_P$ and $c_N$. Derive the conditions for both types to follow the separating plan, allowing indifference.
+ Both types now make a demo in a proposed pooling plan at the original costs. Can that plan survive? Use the organizer's posterior and a profitable deviation.
+ Prepared performers make demos with probability 0.75 and new performers with probability 0.25. Under the original prior, compute the posterior after a demo. Test whether both types would actually randomize this way under the original costs.
][
+ Selection gives $4(0.65)-2=0.6$ versus zero for backup. At 0.5 the two values tie, so either choice or any mixture is a best reply.
+ For the prepared type require $3-c_P>=0$. For the new type require $0>=3-c_N$. Thus $c_P<=3<=c_N$. Strict inequalities make both preferences strict.
+ Seeing a demo would reveal nothing, leaving belief 0.4. The organizer would choose backup. A silent deviation avoids the cost and earns at least zero regardless of the off-path reaction. Each type can improve.
+ Demo and prepared has probability $0.4(0.75)=0.3$. Demo and new has probability $0.6(0.25)=0.15$. The posterior is $0.3/0.45=2/3$, inducing selection. The new type would earn $-1$ from a demo and at least zero from silence. Thus the proposed behavior fails.
]

= Design a rule for one scarce slot

Three groups want the same rehearsal slot. Each knows its own nonnegative value for the slot in tokens. No one knows the others' values. The organizer asks for simultaneous sealed bids, awards the slot to the highest bidder and charges the winner the *second-highest* bid. Everyone else pays zero. A fixed priority order settles ties.

Assume each group cares only about its own result. Winning at price $c$ yields value $v-c$, losing yields zero and bids can be any nonnegative real numbers. A group's value stays fixed as the rivals' bids vary. No player faces a separate budget restriction. These assumptions make it possible to compare bids for every fixed pair of rival bids.

#plate[
  #image("../art/game-theory-price.svg", width: 94%, alt: "Two number lines compare the top rival bid with your value. Winning gains the gap if your value is higher. Losing avoids that size of loss if your value is lower.")
][The largest rival bid sets the price if you win. Compare that threshold with your private value.]

#worked[Why bidding your value is safe][
  Hold all rival bids fixed and let $m$ be the largest. When $v>m$, a bid of $v$ wins and pays $m$, earning the positive surplus $v-m$. Any other winning bid pays exactly the same amount. A losing bid gives zero.

  When $v<m$, a truthful bid loses for zero, while a winning overbid would give $v-m<0$. At $v=m$, winning and losing both yield zero. Thus truth telling gives at least as much as every alternative against every rival bid profile. For any different bid, imagine a rival maximum strictly between it and $v$. An underbid loses a positive surplus there and an overbid wins at a loss. This proves weak dominance.
]

This argument uses no probability distribution for rival bids. It also explains why truth need not be a unique best reply. If you know the highest rival bid is 6 and your value is 9, any bid strictly above 6 wins at the same price.

#pagebreak()

== Change the payment, change the incentives

Under *first-price* rules, the winner pays its own bid. A group worth 9 bidding 9 earns zero if it wins. If the highest rival bid is 6, bidding 7 wins a surplus of 2. If that rival bid is 8, the same 7 now loses. The choice trades a larger surplus upon winning against a lower chance of winning.

Under truthful second-price bids the highest-value group receives the slot, maximizing the sum of the allocation values for this one slot. The price transfers tokens to the organizer. Count that transfer once as a cost and once as a receipt if both sides are included in the social total. The payment is still important to each group even though it cancels in that aggregate.

#practice[
+ Values are 11, 8 and 3. Under truthful second-price bids, compute the winner's payoff, other payoffs and organizer's receipts.
+ The group of value 8 bids 12 while the other bids stay truthful. Recalculate its payoff and explain the loss.
+ A group values a slot at 10. The highest rival bid is equally likely to be 4 or 8. Compare first-price bids of 5 and 9, then compute the expected payoff from a truthful second-price bid.
+ A new rule charges the winner the larger of a posted reserve of 7 and the highest rival bid. If nobody meets the reserve, nobody wins. Does the truth-telling proof still work?
][
+ The group of value 11 wins at 8, earning $11-8=3$. Each losing group earns zero. The organizer receives 8.
+ The overbid wins at 11. Its owner earns $8-11=-3$ in place of zero. The bid bought access at a price above the owner's value.
+ The bid 5 wins half the time for a surplus of 5, averaging 2.5. The bid 9 always wins and earns 1. Truthful second-price bidding wins at either 4 or 8, averaging $(6+2)/2=4$.
+ Yes. Write $t=max(7,m)$. Winning pays $v-t$, losing pays zero. Bid $v$ to win when $v>t$ and lose when $v<t$. Either result works at equality. All bids below 7 are equivalent.
]

= Everyone chooses a route

Six groups can warm up in a crowded practice room or walk to an open-air stage. If $k$ groups choose the room, each spends $k$ minutes waiting and preparing. The stage always costs four minutes per group. Each group chooses independently and wants to minimize its own time.

#plate[
  #image("../art/game-theory-room.svg", width: 92%, alt: "Two branches join Start to Finish. The practice room costs one minute per group using it. The open-air stage costs each group four minutes.")
][Both routes reach the same goal. The upper cost depends on how many groups use it.]

== Count yourself after switching

A group currently in the room pays $k$. It will stay when $k<=4$. A group at the stage would bring the room count up to $k+1$ by moving there. It will stay at the stage when $4<=k+1$. Both types are present for an interior split. Together the inequalities give $3<=k<=4$. Neither endpoint $k=0$ nor $k=6$ survives a deviation. Thus the pure equilibria have three or four groups in the room.

#worked[Find the social minimum][
  The $k$ room users contribute $k^2$ minutes altogether. The others contribute $4(6-k)$. Total cost is
  $ C(k)=k^2+4(6-k)=(k-2)^2+20. $
  Its unique minimizing count is 2, giving 20 group-minutes. At $k=3$ the cost is 21 and at $k=4$ it is 24. The ratio of the worst equilibrium cost to the minimum, sometimes called the *price of anarchy* for this class of equilibria, is $24/20=1.2$.
]

#plate[
  #image("../art/game-theory-total.svg", width: 90%, alt: "With zero through six room users, total minutes are 24, 21, 20, 21, 24, 29 and 36. The lowest point occurs with two room users.")
][Only integer counts are attainable. The minimum lies to the left of both equilibrium counts.]

Why does a third group enter when the total cost rises? Its own cost falls from 4 to 3. The two earlier users each lose one minute. The entering group weighs the first change alone. The extra cost to others is an *externality*.

== A quantity that tracks incentives

Consider the *potential*
$ Phi(k)=1+2+...+k+4(6-k), $
taking the empty sum to be zero. The change when one group enters is $Phi(k+1)-Phi(k)=k+1-4$, exactly the entrant's private cost change. A departure reverses the same calculation. Every strictly improving switch reduces $Phi$. Because there are only seven counts, a sequence of strict improvements must stop at equilibrium. Moves that merely tie could continue indefinitely.

The potential differs from total cost. One helps explain where private adjustment stops. The other measures the time all six groups jointly spend.

#practice[
+ At $k=2$, calculate both a stage group's private gain from entering and the change in total cost. Repeat at $k=3$.
+ Compute $Phi(2)$, $Phi(3)$ and $Phi(4)$. How do the equal values relate to the equilibrium counts?
+ If the stage takes 3.5 minutes, find all pure equilibrium counts. What are the socially optimal counts?
+ Generalize the entry cost to $c(k)$ and keep the stage cost at $s$. Construct an exact potential for $n$ groups and show what happens under strict improvements.
][
+ At two the entrant saves $4-3=1$ while total cost rises from 20 to 21. At three the entrant saves zero because joining makes the count four. Total cost rises from 21 to 24.
+ The values are $3+16=19$, $6+12=18$ and $10+8=18$. Switching between counts three and four costs the mover nothing. Leaving this pair outward would increase the mover's cost.
+ Require $k<=3.5<=k+1$, giving only 3. Total cost is $k^2+3.5(6-k)$, a quadratic with continuous minimum at 1.75. The nearest integer is 2, giving the unique social minimum.
+ Set $Phi(k)=sum_(j=1)^k c(j)+s(n-k)$. Entry changes this by $c(k+1)-s$ and leaving by $s-c(k)$, the respective private changes. On a finite set a strictly decreasing potential cannot run forever.
]

= Divide a cooperative surplus

Three clubs can combine their rehearsal equipment. Each possible group, or *coalition*, can generate some number of divisible credits. A coalition can distribute its credits in any way among its members. How should all three divide the total so that no smaller group has a reason to leave together?

#plate[
  #table(columns: 5, [Coalition], [A], [B], [C], [All],
    [Value], [2], [2], [1], [12])
  #v(0.5em)
  #table(columns: 4, [Coalition], [A and B], [A and C], [B and C],
    [Value], [9], [8], [7])
][The empty coalition has value zero. Every value describes what that coalition can achieve on its own.]

== The core

Write an allocation $(a,b,c)$ with $a+b+c=12$. If A and B together get less than 9, they can form their own coalition and share the extra to make both strictly better off. To block that objection require $a+b>=9$. Make the corresponding comparison for every coalition, including each individual. The *core* consists of all allocations passing those tests and distributing the full total.

#worked[Convert lower bounds to upper bounds][
  From $a+b>=9$ and the total, $c<=3$. From $a+c>=8$, $b<=4$. From $b+c>=7$, $a<=5$. The upper limits add to exactly 12. Thus all three must hold with equality. The sole candidate $(5,4,3)$ also gives each club at least its individual value. It lies in the core and no other allocation does.
]

== Reward marginal contributions

Another approach imagines the clubs arriving in a uniformly random order. Each receives the increase in coalition value caused by joining its predecessors. Averaging each club's marginal contribution over all orders gives the *Shapley value*. With three clubs, six orders suffice.

#plate[
  #table(columns: 4, [Order], [A], [B], [C],
    [ABC], [2], [7], [3],
    [ACB], [2], [4], [6],
    [BAC], [7], [2], [3],
    [BCA], [5], [2], [5],
    [CAB], [7], [4], [1],
    [CBA], [5], [6], [1])
][In the order BCA, B starts with 2, C increases the value to 7 and A increases it to 12.]

The column totals are 28, 25 and 19. Dividing by six produces $(28/6,25/6,19/6)$. These add to 12 because each order's increases telescope from zero to the grand total. But A and B together get $53/6<9$. They could improve by leaving. The contribution rule and the coalition stability rule give different judgments.

#practice[
+ Verify the ACB and CAB rows using only the coalition values.
+ Does an equal split of the 12 credits lie in the core? Identify every coalition with a strict objection.
+ Keep all smaller coalition values and change the grand total to 11. Prove the core is empty.
+ Instead raise the total to 13. Exhibit two different core allocations. Explain why checking only individuals could still miss an objection.
][
+ In ACB, A starts at 2, C adds $8-2=6$ and B adds $12-8=4$. In CAB, C starts at 1, A adds $8-1=7$ and B adds 4. Reading in A, B, C order gives the two recorded rows.
+ Each receives 4. The pair A and B gets 8 but can earn 9. The other pairs get 8, meeting or exceeding their values. Individuals all meet their own bounds. Thus A and B alone have a strict objection.
+ The pair constraints imply $c<=2$, $b<=3$ and $a<=4$ when the total is 11. They allow at most 9 altogether, contradicting the required 11.
+ Both $(6,4,3)$ and $(5,5,3)$ distribute 13 and satisfy each individual and pair bound. For contrast, $(2,2,9)$ meets every individual bound but leaves A and B only 4 despite their joint value of 9.
]

= Can a coordinator save rehearsal time?

Return to the six groups. A room used by $k$ groups costs each $k$ minutes. The stage costs each four. The least total time is 20 at $k=2$, yet a third group would benefit by joining. A coordinator can send each group a private recommendation, Room or Stage. The coordinator cannot enforce it. Can clever random recommendations save those extra minutes?

To define the game, the coordinator commits publicly to a probability rule before drawing any assignments. Each group sees only its own recommendation, then all choose simultaneously. Everyone knows the rule and expects the others to obey. A distribution is a *correlated equilibrium* if following one's recommendation is a best reply after every recommendation received with positive probability. A possible deviation can depend on the message, so check each message separately.

== An attractive draw that fails

First choose exactly two room users uniformly from the six. Every group gets the room with probability $2/6$. A group told Room expects a cost of 2 rather than the stage cost of 4. A group told Stage knows that two others are headed for the room. Switching makes three users and saves one minute. The assignment treats all names equally but fails obedience.

#worked[Mix two crowd sizes][
  Choose exactly two room users with probability $p$ and exactly four otherwise. Within each case choose uniformly over the groups. A Room recommendation costs either 2 or 4, so obedience beats or ties the stage. What does a Stage message reveal?

  A given group is told Stage with probability $4/6$ in the two-user case and $2/6$ in the four-user case. By conditional probability,
  $ r=Pr(K=2 mid(|) "Stage")=(4p)/(4p+2(1-p))=(2p)/(1+p). $
  Here $K$ is the recommended room count. A switch would cost 3 in the first case and 5 in the second. For obedience require $4<=3r+5(1-r)$, so $r<=1/2$. Substitution gives $p<=1/3$.
]

At $p=1/3$ this plan gives expected total time $(20+2(24))/3=68/3$. The stable three-user split costs only 21. We have found a rule that sometimes realizes the social optimum, yet performs worse on average than a simple equilibrium.

== Can any recommendation rule beat 21?

Let $K$ now have any distribution induced by the six private messages. Even unequal treatment of named groups is allowed. For a group told Stage, the time cost of switching minus the cost of obeying is $K+1-4=K-3$. Its conditional expected value must be nonnegative. Multiply by the probability of receiving Stage. This gives that group's nonnegative expected contribution, with zero contribution on a Room message.

Sum over groups. In each realized assignment, exactly $6-K$ groups contribute $K-3$ each. Thus every obedient rule satisfies
$ E[(6-K)(K-3)]>=0. $
Let $D=K-3$. Expanding gives $3E[D]>=E[D^2]>=0$. Now return to the total cost.
$ C(K)=20+(K-2)^2=21+2D+D^2. $
Taking expectations proves $E[C(K)]>=21$. Equality requires $D=0$ with probability one, since its expected square must vanish. Uniformly selecting three groups for the room achieves this. Room users prefer to stay for 3 and stage users tie if they enter for 4. Private suggestions alone have reached their limit.

== Change the incentives

Suppose a room user must also contribute 1.5 credits to a common fund. Each group values one credit as highly as one minute saved. The fund returns no personal benefit tied to the payer's own decision. Measure social performance by actual rehearsal time and report the transfer separately.

At an interior equilibrium a room user stays when $k+1.5<=4$. A stage user stays when $4<=k+1+1.5$. The only integer count meeting both is two. At zero a group wants to enter, and at six a group wants to leave. A uniform two-group assignment is now strictly obeyed. The six groups together spend 20 group-minutes and the fund receives 3 credits.

#plate[
  #table(columns: 3, [Rule], [Room count], [Total time],
    [Uniform three], [3], [21],
    [Two or four at the limit], [2 or 4], [$68/3$ on average],
    [Uniform two with fee], [2], [20])
][The last rule needs a transfer. The first two use only recommendations.]

#pagebreak()

A fee can raise a fairness question even when names are treated equally in the draw. Some groups might lack credits or value them differently. Those cases would change the payoff comparisons. A good recommendation says which assumptions about observation, preferences and compliance do the work.

#practice[
+ With $p=1/4$ in the two-or-four draw, find the posterior after Stage. Calculate the cost of a switch and the expected total time under obedience.
+ If $p=1/2$, show how forgetting that the recommendation itself carries information could reverse the decision.
+ Explain why no recommendation rule can attain total time 20 on average without transfers, using only the uniqueness of the optimal count and a deviation.
+ Find all nonnegative room fees giving two as the unique pure equilibrium count when a credit is worth one minute. What happens at the endpoints?
+ Under the fee of 1.5, split receipts equally among all six groups after choices, including the payers. The groups anticipate the rebate. Find the net change in a group's own fee cost when it enters the room. Does two remain the unique pure equilibrium count?
+ Under a uniform three-user draw with no fee, compute a named group's expected time. Compare with the uniform two-user draw including the 1.5 fee and no rebate. Explain the difference between that comparison and the time-saving calculation.
][
+ The posterior is $(2(1/4))/(1+1/4)=2/5$. A switch costs $3(2/5)+5(3/5)=4.2$ minutes in expectation, exceeding the stage cost. The total under obedience averages $(20+3(24))/4=23$.
+ Before the recommendation both counts have probability one half, giving an apparent switch cost of 4, a tie. After Stage the two-user probability rises to $2/3$ and the real conditional cost becomes $3(2/3)+5/3=11/3<4$. A player willing to stay at a tie now strictly prefers entering.
+ Every count costs at least 20 and only two attains it. An average of 20 therefore requires two in every assignment. Each stage user knows a switch would cost three instead of four. Since some stage messages must occur, obedience fails.
+ For fee $s$, an interior count satisfies $k+s<=4<=k+1+s$. To leave only $k=2$ we need $1<s<2$. At 1 both two and three satisfy the weak comparisons. At 2 both one and two do. Outside the closed interval two itself fails a comparison.
+ Entry adds 1.5 in payments and returns $1.5/6=0.25$ of the extra receipts to the entrant. Payments by others are fixed under this deviation. The effective marginal fee is $1.25$, strictly between 1 and 2, so two remains the unique pure equilibrium count.
+ Uniformly drawing three gives each group $(3+4)/2=3.5$ expected minutes. With two and the fee, the expected personal cost in minute equivalents is $(2/6)(2+1.5)+(4/6)4=23/6$. This exceeds 3.5. Actual time falls to $20/6$ per group, while the personal calculation also includes $3/6$ in expected payments. Whether fund receipts are valued changes how the plans are judged.
]
