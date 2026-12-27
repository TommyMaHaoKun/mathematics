#import "../press.typ": *
#show: course.with("logic", 13, 16, [A rule says every red ticket has a star. Which tickets must you turn over to check it?])
#start[Read a simple equation and work with whole numbers, negatives and fractions. Bring paper for small tables and a few cards you can turn over.][Translate sentences into precise rules, find the cases that break an argument, and build a chain of deductions that covers every possibility.]

= What would settle the question?

A theater prints tickets. Each has a color on one side and a symbol on the other. The printer promises that every red ticket has a star. Four tickets lie on a desk.

#let card(t,fill)=rect(width:75pt,height:56pt,stroke:hairline,radius:3pt,fill:fill,align(center+horizon,text(font:sans,size:12pt,t)))
#plate[
 #grid(columns:4,gutter:8pt, card("Red",rgb("#f7d8d3")), card("Blue",rgb("#d8e8f7")), card("Star",wash),card("Circle",wash))
][Only one side of each ticket is visible. Each color is either red or blue. Each symbol is either a star or a circle.]

Decide which tickets you need to turn over. Write down your choices before reading further. Beside each one, say what you hope to learn. Keep your paper for Lesson 3.

A useful first move in logic is to find out exactly what is being claimed. “Turn over a ticket” asks you to do something. “Is the ticket red?” asks a question. “This ticket is red” makes a claim. Once we agree on which ticket we mean and on the colors, the claim has a truth value, even if someone is hiding the colored side from us.

#idea[Statements][
  In this book we work in classical logic. A *statement* or *proposition* has one of two truth values, true or false. We write T and F. Knowing a statement’s truth value and the statement having one are different matters.
]

#pagebreak(weak:true)
== The missing name

“$x + 2 = 5$” is an open sentence. A choice for $x$ will close it. Writing $P(x)$ gives us a convenient name for this test. When $x$ is 3 the statement $P(3)$ is true. When $x$ is 1 the statement $P(1)$ is false.

A test such as $P$ is called a *predicate*. Its domain tells us which values we are allowed to try. Changing a domain can change the answer to a larger question.

#worked[Which values are allowed?][
  Can $2x = 7$ be true? In the whole numbers $0,1,2,…$ the left side is even and the right side is odd. Every permitted choice fails.

  In the fractions we can take $x = 7/2$. Multiplying by two gives seven. The test has stayed the same, but there is now an allowed value that passes it.
]

== Put the claim on the table

Suppose the theater says its afternoon show is “popular.” Is a full row enough? Do free tickets count? One manager might mean at least 80 of 100 seats are occupied at the start. Another might mean more than half the tickets have been sold. At a show with 60 sales and 60 people present they reach different answers. Decide on a test before trying to reason from it.

#practice[
+ Which of these are statements? “Seven is even.” “Find a seat.” “The number of these four tickets is prime.” “$y>3$.”
+ Let $P(x)$ mean “$x^2 = 9$” on the integers. Test $P(-3)$, $P(0)$ and $P(3)$. Which answers survive if the domain becomes the whole numbers?
+ One ticket has its color covered. Is “the covered color is blue” false, true or unknown to you? How many truth values do we use?
+ Give two precise meanings to “The queue is long.” Find an example in which your tests disagree.
][
+ The first and third are statements. Both are false. Seven is odd, and four has a divisor two besides one and four. The second is a command. The last is open until we give $y$ a value or say how to range over values.
+ The values are T, F, T because the squares are 9, 0, 9. Zero and three remain allowed. The input $-3$ is outside the new domain.
+ The answer is unknown to us. For this fixed ticket the claim is true or false according to its color. We still use two truth values.
+ Try “at least fifteen people are waiting” and “the last person will wait more than ten minutes.” At a slow desk with four people ahead and a twelve-minute wait the first test fails and the second passes.
]

= Building a larger statement

Two lights control a stage. Let $P$ mean “the left light is on” and $Q$ mean “the right light is on.” Each can be switched on or off independently. List all four possible scenes before naming any rule.

A *connective* makes a new statement out of one or more statements. The truth of the result depends here just on the truth values of its parts.

#plate[
  #table(columns:5,
    [$P$],[$Q$],[$¬P$],[$P ∧ Q$],[$P ∨ Q$],
    [T],[T],[F],[T],[T],
    [T],[F],[F],[F],[T],
    [F],[T],[T],[F],[T],
    [F],[F],[T],[F],[F])
][A truth table. Read the two inputs first. Each of the remaining columns describes one rule.]

The symbol $¬$ says “it is not the case that.” Negation reverses the value. The conjunction $P ∧ Q$ says “both.” The disjunction $P ∨ Q$ says “at least one.” A scene with both lights on passes this last test. This inclusive use of “or” is the usual one in mathematics.

#worked[Exactly one light][
  The director asks for one light, with the other dark. Start by requiring at least one. Then forbid both.
  $ (P ∨ Q) ∧ ¬(P ∧ Q) $
  In the first row, both are on, so the second part fails. In the last row the first part fails. The middle two rows pass. This is *exclusive or*.
]

#pagebreak(weak:true)
== Parentheses tell you what to test

Compare $¬(P ∧ Q)$ with $(¬P) ∧ Q$. The first excludes only the scene with both lights on. The second requires the left light off and the right one on. Turn both off to see a difference. The first test passes, the second fails.

When reading a long formula, locate the last operation to be done. For $¬(P ∨ Q)$ it is the outer negation. Make the column for $P ∨ Q$ and then reverse every value. Doing the inner job first avoids guessing what the words “not either” might mean.

#plate[
 #table(columns:4,[$P$],[$Q$],[$¬(P ∧ Q)$],[$(¬P) ∧ Q$],
 [T],[T],[F],[F],
 [T],[F],[T],[F],
 [F],[T],[T],[T],
 [F],[F],[T],[F])
][Cover the final two columns and reconstruct them. Find both disagreements.]

#idea[Getting every row][
  For each new independent letter, take two copies of the rows you already have. Give the letter value T in one copy and F in the other. With three letters there are eight rows. Each possible triple occurs once.
]

#practice[
+ In the row order of the table, write the column for $¬(P ∨ Q)$.
+ Which scenes pass $(P ∧ ¬Q) ∨ (¬P ∧ Q)$? Compare the result with the director’s rule.
+ A third light is $R$. How many of the eight scenes satisfy $P ∧ (Q ∨ R)$? List them in the order $P,Q,R$.
+ A student reads “either both are off or the left is on” as $¬P ∧ (¬Q ∨ P)$. Supply a row that exposes the error and write the intended formula.
][
+ Reverse T, T, T, F to get F, F, F, T. Only the fully dark scene passes.
+ The first half selects T, F. The other selects F, T. The union is the two middle rows, exactly the scenes chosen by the director.
+ $P$ must be true. At least one of the other two must be true. The rows are TTT, TTF and TFT. There are three.
+ With both on, the left is on, so the sentence holds. The student’s first factor $¬P$ fails. Write $(¬P ∧ ¬Q) ∨ P$.
]

= The one way to break a promise

Return to the tickets. Let $P$ mean “its color is red” and $Q$ mean “its symbol is a star.” The printer’s claim about any one ticket takes the form “if $P$, then $Q$,” written $P ⇒ Q$. Decide which single row should count as breaking that rule.

#plate[
 #table(columns:4,[$P$],[$Q$],[Ticket],[$P ⇒ Q$],
 [T],[T],[Red, star],[T],
 [T],[F],[Red, circle],[#text(fill:rust)[F]],
 [F],[T],[Blue, star],[T],
 [F],[F],[Blue, circle],[T])
][The printer made a promise about the red tickets. Either symbol is allowed on blue.]

This truth table defines *material implication*. We can check it using $¬P ∨ Q$. The new formula fails only when $P$ is true and $Q$ is false, just as the promise does. There is no claim here that one fact causes the other.

#worked[Choose the tickets][
  Turn over Red because you might see a circle. Turn over Circle because you might see red. Either discovery would settle the matter against the printer.

  Star already has the required symbol if it is red. Blue is outside the restriction. Turning either over adds no information about a breach. If the two checks succeed, all four tickets pass. Any tickets left at the printer still need their own check.
]

#pagebreak(weak:true)
== Which way does the arrow go?

To be red is a *sufficient* condition for having a star, assuming the promise holds. Having a star is *necessary* for being red. Read “red only if star” as $P ⇒ Q$. The phrase after “only if” names what must follow.

In “if $P$, then $Q$,” the *antecedent* $P$ is the condition and the *consequent* $Q$ is what must follow. “Star if red” places the antecedent second in the sentence, yet it still gives $P ⇒ Q$.

The *converse* $Q ⇒ P$ makes a new demand. It rules out blue stars. The printer could obey the first promise and print a blue star. The *contrapositive* $¬Q ⇒ ¬P$ does follow. A ticket lacking a star cannot be red if the promise is kept. Both the original and its contrapositive forbid the very same row.

#idea[Two arrows][
  The phrase “$P$ if and only if $Q$,” written $P ⇔ Q$, requires both $P ⇒ Q$ and $Q ⇒ P$. Exactly the rows with matching truth values survive. A contract promising this stronger rule would require checking all four cards on the desk.
]

#practice[
+ A second printer promises “all circles are blue.” Under the two-color, two-symbol rules, is this a new condition?
+ Translate “You may enter only if you have a pass.” Does the sentence guarantee admission to every pass holder?
+ For an integer $n$, compare “$n$ is divisible by four” and “$n$ is even.” Which is sufficient for the other? Give a case that rejects the reverse implication.
+ A box contains only blue tickets, some with circles. Evaluate “Every red ticket has a star.” Explain why the result makes sense even though you never saw a red ticket.
][
+ It is the contrapositive of the first promise. Circle means no star, and blue means no red. Both forbid red circles.
+ Write $E ⇒ P$ with $E$ permission to enter and $P$ possession of a pass. A pass holder might still have to wait for a seat. The converse requires a separate promise.
+ If $n=4k$, then $n=2(2k)$ is even. Divisibility by four is sufficient and being even is necessary. Six is even and is not a multiple of four.
+ True. A failure would require a red ticket with a circle. None of the tickets is red, so no ticket can be a failure. This is called vacuous truth.
]

= Same test in different words

Two formulas are *logically equivalent* if they give the same result for every assignment of their letters. To disprove equivalence one different row is enough. To prove it with a table, check every row.

A theater assistant rings a bell if the stage is clear and the door is closed. Let those conditions be $C$ and $D$. The manager asks for an alert whenever the bell condition fails.

#plate[
 #table(columns:6,[$C$],[$D$],[$C ∧ D$],[$¬(C ∧ D)$],[$¬C$],[$¬C ∨ ¬D$],
 [T],[T],[T],[F],[F],[F],
 [T],[F],[F],[T],[F],[T],
 [F],[T],[F],[T],[T],[T],
 [F],[F],[F],[T],[T],[T])
][Compare columns four and six. A single missing condition is enough to trigger the alert.]

#idea[De Morgan’s laws][
  Denying “both” permits either failure. Denying “at least one” requires both failures.
  $ ¬(P ∧ Q) ⇔ (¬P ∨ ¬Q) $
  $ ¬(P ∨ Q) ⇔ (¬P ∧ ¬Q) $
  These are statements true on every row, called *tautologies*. A formula false on every row, such as $P ∧ ¬P$, is a *contradiction*.
]

#pagebreak(weak:true)
== Rewrite just one part at a time

A reliable method for negating a rule is to start with the outermost connective. Keep parentheses around everything to which a rule applies. For an implication, remember its one failure case.

#worked[What evidence would disprove the manager?][
  “If an actor arrives early, then the stage is clear or a room is free.” Write $E ⇒ (C ∨ R)$. A failure needs an early actor and a false conclusion. That gives
  $ E ∧ ¬(C ∨ R) ⇔ E ∧ (¬C ∧ ¬R). $
  Look for one early actor facing both an occupied stage and no free room. Finding only an occupied stage leaves open the possibility of a free room.
]

Why can we replace part of a formula? For any fixed row, equivalent parts deliver the same T or F to the operation above them. That operation therefore delivers the same result. Following this reasoning to the outermost operation preserves the whole answer.

#practice[
+ Show the four results for $¬(P ∨ Q)$ and $¬P ∧ ¬Q$ to check the second law.
+ Rewrite $¬(P ⇒ Q)$ using only negation and “and.” Explain why.
+ Is $(P ∧ Q) ∨ (P ∧ ¬Q)$ equivalent to $P$? Give a two-case argument.
+ Give a formula that holds on some assignments and fails on others. Find a tautology made with that formula and its negation.
][
+ In the order TT, TF, FT, FF each column reads F, F, F, T. Both expressions require two false inputs.
+ $P ∧ ¬Q$ describes the only failure row of the implication. Equivalently, negate $¬P ∨ Q$ and apply De Morgan’s law, then remove the double negation of $P$.
+ When $P$ is false, both parts fail. When $P$ is true, one of $Q$ and $¬Q$ must hold, so one part succeeds. The expression always has the value of $P$.
+ Take $A=P ∧ Q$. It holds on TT and fails on TF. The expression $A ∨ ¬A$ always passes because exactly one of its two parts holds.
]

= Which conclusions must follow?

A stage manager tells you two things. If the band is playing, the sound desk is staffed. The desk is staffed. Can you conclude the band is playing? Try to imagine a rehearsal with a reader on stage and no band. Both claims could be true in that scene.

The starting claims of an argument are its *premises*. The claim we are asked to accept is its *conclusion*. An argument is *valid* when no case makes every premise true and the conclusion false. A case that does so is a *counterexample* to the argument.

#worked[Search in the right rows][
  Let $B$ describe the band and $D$ the staffed desk. The second premise $D$ rules out the two rows where the desk is empty. That leaves only these.
  #align(center)[#table(columns:4,[$B$],[$D$],[$B ⇒ D$],[Conclusion $B$],
  [T],[T],[T],[T],
  [F],[T],[T],[#text(fill:rust)[F]])]
  The second row is a counterexample. This error is called *affirming the consequent*.
]

#plate[
  #image("../art/logic-premises.svg", width: 81%, alt: "The band rehearsals lie inside rehearsals with a staffed desk. A lone reader sits outside the band set but inside the desk set.")
][The dot keeps both premises true and makes the conclusion false.]

== Two reliable moves

Given $B ⇒ D$ and $B$, we may infer $D$. This is *modus ponens*. If $D$ were false the implication would fail. Given $B ⇒ D$ and $¬D$, we may infer $¬B$. This is *modus tollens*. It is the same forward step after taking the contrapositive.

#pagebreak(weak:true)
== Truth and validity

“The stage is empty. If the stage is empty, the show has ended. Therefore the show has ended.” This is a valid pattern. Its second premise may be false during an interval. A valid argument with true premises is called *sound*. To use a conclusion about the real stage, check both the inference and the starting information.

#idea[Try to make it fail][
  Set the conclusion to false. Make each premise true, keeping every previous choice. If a row survives, you have a counterexample. If every possibility closes, you have established validity.
]

For example, take $P ∨ Q$ and $¬P$, with proposed conclusion $Q$. Trying $Q$ false makes $P$ necessary for the disjunction. But $¬P$ rules this out. Every attempt fails. We have established a useful rule called *disjunctive syllogism*.

#practice[
+ The ticket is red. Every red ticket has a star. What follows, and by which move?
+ The ticket is blue. Every red ticket has a star. A student concludes there is no star. Find the offending row.
+ Check the argument from $P ⇒ Q$, $Q ⇒ R$ and $¬R$ to $¬P$ without making eight rows.
+ From $P ∨ Q$ and $P$ someone concludes $¬Q$. Test the argument. What change to the first premise would make it work?
+ Can the two premises $P$ and $¬P$ have a false conclusion while both are true? What does this say about validity and soundness?
][
+ It has a star. Take the individual ticket as the subject of the rule and use modus ponens.
+ A blue ticket with a star gives $P$ false and $Q$ true. The red-ticket promise still holds, but the proposed conclusion fails. This error is called denying the antecedent.
+ Modus tollens on $Q ⇒ R$ and $¬R$ yields $¬Q$. Apply it again to $P ⇒ Q$ to obtain $¬P$. This rules out every assignment that would make $P$ true.
+ TT satisfies both premises and defeats $¬Q$. Require exactly one of the two instead. Then $P$ being true rules out $Q$.
+ The premises are never both true. The definition makes every conclusion valid from this pair, since a counterexample would require the impossible. No such argument is sound.
]

= Every, some and none

One card can tell you that some ticket is red. How would you show that every ticket is red? The difference matters whenever we turn a test about one thing into a claim about a collection.

List the tickets in a box as $a,b,c,d$. For any ticket $x$ write $R(x)$ for “$x$ is red” and $S(x)$ for “$x$ has a star.” The domain for every variable in this example is the tickets in the box.

#plate[
 #table(columns:3,[Ticket],[$R(x)$],[$S(x)$],[a],[T],[T],[b],[F],[T],[c],[F],[F],[d],[T],[T])
][Every row is one object. The entries describe the four tickets we actually have.]

The *universal quantifier* $∀$ means “for every.” The claim $∀x thin S(x)$ asks whether every row passes the star test. Row $c$ refutes it. The *existential quantifier* $∃$ means “for at least one.” The claim $∃x thin S(x)$ needs a single passing row. Row $a$ will do. We call that ticket a *witness*.

#worked[Restricting the claim][
  “Every red ticket has a star” is $∀x (R(x) ⇒ S(x))$. A blue ticket passes this conditional automatically. We check $a$ and $d$, and both have stars.

  “Some red ticket has a star” is $∃x (R(x) ∧ S(x))$. Here a witness must do both jobs. Ticket $b$ has a star but is blue. Ticket $a$ works.
]

#pagebreak(weak:true)
== Negate the whole claim

To deny “every ticket has a star,” find at least one without a star. To deny “some ticket has a star,” rule out a star on every ticket. Negating a quantifier swaps it and negates the test inside.
$ ¬(∀x thin P(x)) ⇔ ∃x thin ¬P(x) $
$ ¬(∃x thin P(x)) ⇔ ∀x thin ¬P(x) $

Now suppose the box has only blue tickets. The conditional for every red ticket is true throughout this box. The existential red-star claim is false. In a large domain, the same rules apply even if we cannot run through all the objects one by one.

#idea[Check who has to do what][
  Use an implication inside “every” to limit an obligation to members of a group. Use a conjunction inside “some” to make the witness belong to that group and pass the test.
]

#practice[
+ Give every witness to $∃x (¬R(x) ∧ S(x))$ in the table.
+ Translate “No blue ticket has a circle” and check it against the table. Keep the same two colors and symbols.
+ Negate “All red tickets have stars.” Write the result with a quantifier and no implication.
+ Over the integers, test $∀x (x^2 ≥ x)$ and $∃x (x^2 < x)$. How do the answers change over the real numbers?
+ Explain how $∃x (R(x) ⇒ S(x))$ could be true in a box with no stars.
][
+ Only $b$ works. Ticket $c$ is blue too but has no star. The other two are red.
+ One form is $¬∃x (¬R(x) ∧ ¬S(x))$. It fails because $c$ has neither red nor a star.
+ A red ticket without a star would refute the claim. Write $∃x (R(x) ∧ ¬S(x))$.
+ For $x≤0$ its square is at least zero. For any integer $x≥1$, multiplying $x≥1$ by $x$ gives $x^2 ≥ x$. Thus the answers are true and false. Over the reals $x=1/2$ has square $1/4$, so the answers reverse.
+ A blue ticket passes the conditional because $R$ is false. A box with just a blue circle has a witness to this formula even though no ticket has a star.
]

= Who chooses first?

Three actors need costumes. A Yes means the costume fits the actor. We are asking about possible fits. For now the actors can try the same costume at different times.

#plate[
 #table(columns:4,[Actor],[Coat A],[Coat B],[Coat C],
 [Ira],[Yes],[Yes],[—],
 [Mia],[—],[Yes],[Yes],
 [Tao],[Yes],[—],[—])
][A dash means the costume does not fit. To find a match for a person, read across. To test one coat for everyone, read down.]

Let $F(x,y)$ mean “coat $y$ fits actor $x$.” Letters $x$ range over actors and letters $y$ over coats. Compare the following.
$ ∀x thin ∃y thin F(x,y) $
$ ∃y thin ∀x thin F(x,y) $

In the first game, a friend names an actor. You may look at the row and choose a suitable coat. In the second, you must announce your coat before your friend chooses an actor.

#worked[Two games, two outcomes][
  In the first game respond A for Ira, B for Mia and A for Tao. You have a reply to every move, so the statement is true.

  In the second game your friend can defeat A with Mia, B with Tao and C with Ira. Each column has at least one dash, so the statement is false.
]

A winning fixed coat in the second game would work for every row in the first. The table shows why the reverse inference fails.

#pagebreak(weak:true)
== Let the witness depend on the input

Over the whole numbers, $∀x thin ∃y (y > x)$ is true. Use $y = x+1$. This is a recipe for responding to any input. But $∃y thin ∀x (y > x)$ fails. Whatever $y$ is proposed, choose $x=y$. That demands $y>y$, which is false.

To deny a sentence with several quantifiers, move the negation past one quantifier at a time. Keep the variables in their places.

#worked[Can dressing always work?][
  Deny “every actor has some fitting coat.”
  $ ¬(∀x thin ∃y thin F(x,y)) $
  $ ⇔ ∃x thin ¬(∃y thin F(x,y)) $
  $ ⇔ ∃x thin ∀y thin ¬F(x,y). $
  We need a row with three dashes. A single Yes anywhere in the row would give that actor a coat.
]

#practice[
+ Add one Yes in the original table so one coat fits everyone. Give every possible single change.
+ Write in words $∀y thin ∃x thin ¬F(x,y)$. Which claim on the previous page does it deny?
+ Over all integers, test $∀x thin ∃y (x+y=0)$ and $∃y thin ∀x (x+y=0)$.
+ All actors must now be dressed at the same time, each in a different coat. Find an assignment. Would having a Yes in every row guarantee one in any table of this size?
][
+ Mark Mia under A or Tao under B. Columns A and B each have just one gap. C has two gaps, so no single mark there is enough.
+ Every coat has at least one actor whom it fails to fit. This negates the claim that one coat fits everyone.
+ The first holds with $y=-x$. For the second, put $x=0$ to force $y=0$. With $x=1$ this same value fails. A single $y$ cannot serve both.
+ Tao needs A. Give Ira B and Mia C. In a different table with A the only fit in all three rows, every actor has some fit but all three would need the same coat. Simultaneous assignment is a stronger requirement.
]

= Exactly one

A stage has six numbered seats. The manager tells us that exactly one is available. To justify this report, pointing to an empty seat is only the first job. We also need to rule out a second one.

Use $A(x)$ to mean seat $x$ is available. The compact notation $∃! x thin A(x)$ means that there is exactly one witness. Here is its expanded version.
$ ∃x (A(x) ∧ ∀y (A(y) ⇒ y=x)) $

Read from the outside in. Choose an available seat $x$. Now any seat $y$ that passes the same test must be the very seat $x$.

#plate[
 #table(columns:4,[Available seats],[At least one],[At most one],[Exactly one],
 [None],[F],[T],[F],
 [4],[T],[T],[T],
 [2 and 4],[T],[F],[F])
][“At most one” rules out two different examples. It allows zero.]

#worked[Prove uniqueness without searching every seat][
  Replace the seats with all integers. Consider $3x+2=17$. The candidate $x=5$ works because $15+2=17$. This establishes existence.

  For uniqueness, suppose $a$ and $b$ both work. Then $3a+2=3b+2$. Subtracting two and dividing by three gives $a=b$. Every pair of solutions must coincide. We never assumed the two had to be different.
]

#pagebreak(weak:true)
== What does a variable name do?

The two statements $∃x thin A(x)$ and $∃y thin A(y)$ have the same meaning. Both variables are *bound* by a quantifier. Their names are local to the part of the formula the quantifier governs, called its *scope*.

In $(∃x thin A(x)) ∧ B(x)$ the last $x$ is free. Choosing a seat for the first half says nothing about that last input. To require one seat to satisfy both properties, write $∃x (A(x) ∧ B(x))$.

#plate[
  #image("../art/logic-witnesses.svg", width: 88%, alt: "Seat four is open. Seats one and six are on the aisles. Both are taken.")
][A cross marks a taken seat. Find an available seat, then an aisle seat. Can the same seat do both jobs?]

#idea[Keep different witnesses apart][
  “A seat is available and a seat is near the aisle” could be true with no available aisle seat. Name the two possible witnesses separately until you have a reason to identify them.
]

#practice[
+ Express “at most one seat is available” with two universal quantifiers and equality. Why does it hold in a full theater?
+ Give the two ways for “exactly one seat is available” to fail. Write the second using two distinct witnesses.
+ Over the integers, which of $x^2=4$, $x^2=0$ and $2x=3$ have exactly one solution? Verify both parts of your answer.
+ Is $∀x thin ∃y (y=x+1)$ still true on the six seat numbers $1,…,6$? How could you restrict the first choice to make it true?
+ A proposed renaming changes $∀x thin ∃y (x≠y)$ into $∀x thin ∃x (x≠x)$. Test on the six seats. What went wrong?
][
+ Write $∀x thin ∀y ((A(x) ∧ A(y)) ⇒ x=y)$. A full theater supplies no pair of available seats, so every antecedent is false.
+ Either none are available, or at least two different ones are. Write the second as $∃x thin ∃y (A(x) ∧ A(y) ∧ x≠y)$.
+ The square four has two integer roots, $-2$ and 2. A number squared is zero exactly when it is zero. This gives one solution. No integer doubled is three. Only the middle equation has exactly one.
+ Seat six would require a seventh seat. Allow $x$ only from one through five while $y$ may still be any seat number. The next seat always works.
+ Every seat has a different seat, so the original holds. In the changed formula both occurrences belong to the inner quantifier. Nothing differs from itself. The new name has captured an occurrence that belonged to the outer quantifier.
]

= A proof on two levels

A running order for a concert can be changed at short notice. The manager knows that if the pianist is delayed, the choir will sing first. If the choir sings first, the doors open early. The pianist has not called yet. Can we still prove a useful statement?

Write $P,C,D$ for the three events in that order. The premises are $P ⇒ C$ and $C ⇒ D$. Our goal is $P ⇒ D$. The goal itself is a conditional. To prove it, step inside the situation it describes.

#plate[
 #table(columns:3,align:(center,left,left),
  [Line],[Statement],[Reason],
  [1],[$P ⇒ C$],[Premise],
  [2],[$C ⇒ D$],[Premise],
  table.cell(fill:wash)[3],table.cell(fill:wash)[$P$],table.cell(fill:wash)[Temporary assumption],
  table.cell(fill:wash)[4],table.cell(fill:wash)[$C$],table.cell(fill:wash)[Lines 1 and 3],
  table.cell(fill:wash)[5],table.cell(fill:wash)[$D$],table.cell(fill:wash)[Lines 2 and 4],
  [6],[$P ⇒ D$],[Close lines 3 through 5])
][The shaded lines belong to the case in which the pianist is delayed.]

This move is *conditional proof*. We discharge the temporary assumption at the end. We may keep the conditional. We may use $D$ on its own only if we also establish $P$ or have some other reason for $D$.

#idea[Why this works][
 On any row where $P$ is false, the new implication is true. On a row with true premises and $P$ true, the two forward steps force $D$. That covers every row on which the premises hold.
]

#pagebreak(weak:true)
== Two temporary routes to the same place

If the opening act is either a choir or an orchestra, and either one requires a conductor, then a conductor is needed. We can make the deduction before finding out which group is coming.

#worked[Proof by cases][
  From $C ∨ O$, $C ⇒ K$ and $O ⇒ K$, prove $K$. In the case $C$, the second premise gives $K$. In the case $O$, the third premise gives $K$. The first premise guarantees at least one case applies. The conclusion survives either way, including the possibility that both perform.
]

Both moves belong to *natural deduction*, a way of recording a proof by rules for the individual connectives. A truth table justifies a proposed rule by its effect on truth. A deduction shows how to assemble a particular argument from such rules.

#practice[
+ Given $A ⇒ B$ and $B ⇒ ¬C$, prove $A ⇒ ¬C$. Identify the temporary assumption.
+ A student writes “Assume $A$. Then $A ∨ B$. Therefore $A ∨ B$ holds with no assumptions.” Repair the last line.
+ Use $A ∨ B$, $A ⇒ C$ and $B ⇒ (C ∧ D)$ to prove $C$. Does $D$ follow too?
+ Starting with $P ⇒ (Q ⇒ R)$, prove $(P ∧ Q) ⇒ R$. Say where each of $P$ and $Q$ comes from.
][
+ Assume $A$. The first arrow yields $B$ and the second yields $¬C$. Discharge $A$ to obtain $A ⇒ ¬C$.
+ Discharging $A$ gives $A ⇒ (A ∨ B)$. The disjunction alone fails when both letters are false. The temporary line cannot be exported on its own.
+ In the first case $A$ gives $C$. In the second, $B$ gives $C ∧ D$, hence $C$. The assignment $A,C$ true and $B,D$ false satisfies every premise and defeats $D$.
+ Assume the conjunction. Its two parts give $P$ and $Q$. Apply the premise to $P$ to get $Q ⇒ R$. Use $Q$ to infer $R$. Close the assumption to obtain the desired conditional.
]

= A world where the rules hold

Imagine a tiny town of three stages. A route from one stage to another is marked by an arrow. A route back needs its own arrow. Let $E(x,y)$ say a direct route runs from $x$ to $y$. We will describe a town using nothing but the names of its stages and the truth of $E$ for each ordered pair.

#plate[
 #grid(columns:2,column-gutter:22pt,align:center+horizon,
   [#text(fill:accent,size:16pt)[$A arrow.r B arrow.r C$]],
   table(columns:4,[$E$],[$A$],[$B$],[$C$],
     [$A$],[0],[1],[0],
     [$B$],[0],[0],[1],
     [$C$],[0],[0],[0]))
][Start at the row label and aim for the column label. A 1 records a direct route. A 0 records its absence.]

This town gives a meaning to each symbol. Its objects form the domain. Its arrows interpret the two-place predicate $E$. Such an arrangement of objects and meanings is a *structure*. When every given rule holds in a structure, we call it a *model* of those rules.

#worked[Which rules hold?][
  $∀x thin ¬E(x,x)$ forbids routes from a stage straight back to itself. Check the three entries on the diagonal. All are zero, so this rule holds.

  $∀x thin ∃y thin E(x,y)$ requires a way out of every stage. The final row is entirely zero. Stage C refutes the rule.

  Joining two routes gives a trip from A to C. A trip with a change is different from the direct route tested by $E(A,C)$.
]

#pagebreak(weak:true)
== A model as a counterexample

Suppose we know that no stage has a direct loop to itself and every stage has an outgoing route. Must there be a pair of stages with direct routes both ways?

#plate[
  #grid(columns: 2, column-gutter: 22pt, align:center+horizon,
     image("../art/logic-routes.svg", width: 105pt, alt: "A one-way circuit from A to B to C and back to A."),
     table(columns:4,[$E$],[$A$],[$B$],[$C$],
       [$A$],[0],[1],[0],
       [$B$],[0],[0],[1],
       [$C$],[1],[0],[0]))
][Add the route from C to A. Each row has a 1. No pair of opposite entries are both 1.]

This town is a model of the two assumptions and a counterexample to the proposed conclusion. It is called a *countermodel*. On two stages the conclusion would be forced, since only the other stage remains as a destination. The size of the domain matters.

#practice[
+ In the first town, test $∃y thin ∀x thin ¬E(x,y)$. Describe a witness if one exists.
+ In the second town, is $∀x thin ∃y thin E(y,x)$ true? Explain which direction you read.
+ A relation is *transitive* if $E(x,y)$ and $E(y,z)$ always imply $E(x,z)$. Add the fewest arrows to make the first town transitive.
+ Can a nonempty finite town have a transitive relation with no direct loops and at least one route out of every stage? Try walking until you return to a stage.
][
+ We seek a stage with no incoming route. Column A contains only zeros. Stage A is a witness.
+ Yes. Every stage has a route coming in. Read down each column to find a source row with 1.
+ A to B followed by B to C forces A to C. Adding just this arrow suffices. No arrow ends at A and none leaves C, so the new arrow creates no longer chain to check.
+ No. Follow outgoing routes indefinitely. A stage must repeat because the town is finite. Along the resulting nonempty closed trip, transitivity combines the first two arrows into one, then the next, until a direct loop remains. That contradicts the rule.
]

= Build a switch from a table

A theater has three judges. Their buttons send T for yes and F for no. A signal should light if and only if at least two judges vote yes. The task now runs backward. We know the results we want and have to design the formula.

#plate[
 #table(columns:5,[$A$],[$B$],[$C$],[Yes votes],[Signal],
 [T],[T],[T],[3],[T],
 [T],[T],[F],[2],[T],
 [T],[F],[T],[2],[T],
 [T],[F],[F],[1],[F],
 [F],[T],[T],[2],[T],
 [F],[T],[F],[1],[F],
 [F],[F],[T],[1],[F],
 [F],[F],[F],[0],[F])
][Each input triple has its own row. The signal column is the full specification.]

#worked[Select a single row][
  Row TTF can be recognized by $A ∧ B ∧ ¬C$. The first two letters must be true and the third false. No other row satisfies all three demands.

  Repeat for each successful row. Join the four tests with “or.”
  $ (A ∧ B ∧ C) ∨ (A ∧ B ∧ ¬C) $
  $ ∨ (A ∧ ¬B ∧ C) ∨ (¬A ∧ B ∧ C) $
  An input passes precisely when one of these rows matches it.
]

This construction gives a *disjunctive normal form*. Each term is an “and” of letters or their negations, and the terms are joined by “or.” It works for any complete finite truth table with a true row. An always-false result can be made with $A ∧ ¬A$.

#pagebreak(weak:true)
== Find a shorter design

Think of a pair of yes votes as a certificate that the signal must light. There are three possible pairs.
$ (A ∧ B) ∨ (A ∧ C) ∨ (B ∧ C) $

Every successful vote contains at least one pair, and any pair is enough. This is a proof of equivalence without another full table. When all three vote yes, three pairs qualify. An inclusive “or” keeps the result true.

#idea[From words to gates][
  A gate is a device that computes a connective. Feed each pair of buttons into an AND gate. Send two of the outputs into an OR gate, then combine that result with the last output using a second OR gate. Each stage can be checked against one small truth table.
]

#plate[
  #image("../art/logic-votes.svg", width: 87%, alt: "Inputs A and B, A and C, and B and C go to three AND gates. Two successive OR gates combine the outputs.")
][Each repeated letter is the same button. If only A and C vote yes, the middle AND gate sends T. Check that both OR gates pass it on.]

#practice[
+ Write a test that passes only row FTF.
+ Give a formula that lights exactly when two judges vote yes. Why is the short pair design insufficient?
+ Three judges now want a light when the votes are unanimous, whether yes or no. Build the formula and give the number of successful rows.
+ A proposed design is $A ∧ (B ∨ C)$. Find all rows where it disagrees with the majority rule. Add one small term to repair it.
+ A fourth judge joins. How many rows does a complete table have? Design a test for three or more yes votes using groups of three.
][
+ $¬A ∧ B ∧ ¬C$ specifies all three positions. Any different row fails at least one factor.
+ Use $(A ∧ B ∧ ¬C) ∨ (A ∧ ¬B ∧ C) ∨ (¬A ∧ B ∧ C)$. The shorter pair test also accepts TTT. To modify that test instead, require in addition that $¬(A ∧ B ∧ C)$ holds.
+ $(A ∧ B ∧ C) ∨ (¬A ∧ ¬B ∧ ¬C)$ accepts TTT and FFF. These are the only two rows where all inputs agree.
+ It detects a winning pair containing A. It misses only FTT. Form $(A ∧ (B ∨ C)) ∨ (B ∧ C)$. The extra pair includes the missing case and adds no losing row.
+ Four independent switches give sixteen rows. Use $(A ∧ B ∧ C) ∨ (A ∧ B ∧ D) ∨ (A ∧ C ∧ D) ∨ (B ∧ C ∧ D)$. Any three yes votes contain one of the listed triples, and each triple suffices.
]

= The missing rehearsal schedule

A theater loses the order of three rehearsals. The groups are the band, the choir and the dancers. One group rehearsed in each of the morning, afternoon and evening slots. Each group rehearsed exactly once.

The stage manager remembers three rules, all of which were obeyed.

+ The band was earlier than the dancers.
+ If the choir was in the morning, the band was in the afternoon.
+ The dancers were in the afternoon or the choir was in the morning.

What follows for certain? Take a moment to write a guess and a reason. Then test whether the rules allow a second timetable.

== Record a whole possibility

Use B, C and D for the groups. Read each string from morning to evening. There are three choices for morning. After each choice there are two choices for afternoon. Evening is forced. This gives six different strings.

#plate[
 #table(columns:4,[Schedule],[Rule 1],[Rule 2],[Rule 3],
 [BCD],[T],[T],[F],
 [BDC],[T],[T],[T],
 [CBD],[T],[T],[T],
 [CDB],[F],[F],[T],
 [DBC],[F],[T],[F],
 [DCB],[F],[T],[F])
][A timetable is a model when it has T in all three columns. Check each entry before using the two surviving rows.]

#worked[Check the row CDB][
  The band was last, so Rule 1 fails. The choir was first, so Rule 2 requires the band in the middle. It fails too. Rule 3 passes because both options hold. One failed rule already eliminates the row.
]

#pagebreak(weak:true)
== A deduction beside the table

Rule 1 allows BCD, BDC or CBD. If the choir takes the morning slot, B must follow and D must be last. If the choir takes some other slot, Rule 3 puts D in the afternoon. Rule 1 then places B first. The only options are CBD and BDC, in agreement with the table.

Rule 2 did no work in this deduction. We can show it is *redundant*. If the choir comes first, Rule 1 orders the two remaining groups, so the band goes second. If the choir does not come first, Rule 2 already holds. We can remove it without changing the possible schedules.

#idea[Report the strength of the evidence][
  A claim is forced when every surviving schedule supports it. It is possible when at least one does. Before asserting that a timetable is unique, give one working schedule and rule out every other one.
]

#practice[
+ Does the band have to play in the morning? Does it have to play before the evening? Support each answer.
+ A fourth note says the dancers went last. Recover the schedule and check all four rules.
+ Restore the original three rules. A reporter states that if the band played first, the choir played last. Must this hold? Explain both surviving cases.
+ Drop Rule 1 and keep Rules 2 and 3. Do new schedules appear? Then try dropping Rule 3 alone instead.
+ Write one additional statement about a single group that forces BDC. Write a different one that makes the information inconsistent. Explain how each changes the table.
][
+ Morning is possible in BDC, but CBD puts the band second. It certainly plays before evening because Rule 1 needs a later slot for the dancers.
+ Only CBD ends with the dancers. The band precedes them. The choir is first and the band second, satisfying Rule 2. The choir is first, satisfying Rule 3. The fourth note holds by construction.
+ Yes. BDC has a true premise and a true conclusion. In CBD the band is second, so the implication also holds. No surviving schedule has the band first and someone else last in place of the choir.
+ Removing Rule 1 leaves BDC and CBD. The other rows fail Rule 2 or Rule 3. Removing Rule 3 alone also admits BCD. Rules 1 and 2 can each be dropped individually, but dropping both would let CDB through.
+ “The choir was last” selects BDC from the two survivors. “The band was last” eliminates both, since the dancers need a later slot. The latter leaves no model, so the notes should be checked for a mistake.
]
