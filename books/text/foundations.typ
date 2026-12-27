#import "../press.typ": *
#show: course.with("foundations", 18, 23, [If two mathematical worlds obey the same rules, must the same statements be true in both?])
#start[Read a proof by induction or contradiction. Use functions, sets and equivalence relations. We introduce the logical symbols and work in classical logic unless specified.][Build and compare models, construct number systems, read proofs as typed terms and locate precisely what the incompleteness theorems say.]
#let paper(url,name)=link(url,text(fill:accent,style:"italic",name))

= What do the axioms determine?

Suppose an unfamiliar mathematical theory comes with just a symbol $s$ for a function from a nonempty set to itself and the instruction
$ s(s(x))=x quad "for every" x. $
What can we deduce without knowing what its objects are? Try deciding these claims before reading further. The function is one-to-one. It has a fixed point. If the set is finite, its size is even.

#plate[
 #table(columns:4,align:center,
 [World],[Domain],[Action of $s$],[Fixed points],
 [I],[${a}$],[$a ↦ a$],[One],
 [II],[${a,b}$],[$a ↦ b, b ↦ a$],[None],
 [III],[$ZZ$],[$n ↦ -n$],[One])
][Check the instruction by applying each rule twice. The symbols in the rule acquire meaning in different structures.]

An *axiom* is an assumption of a theory. A *structure* supplies a domain and interpretations of its nonlogical symbols. A *model* of a theory is a structure in which all its axioms hold. Our three examples are models of one theory. World I already refutes any claim that all its models have an even finite size. World II shows a fixed point need not exist.

#worked[A consequence in every model][
  Suppose $s(a)=s(b)$. Apply $s$ to both sides to obtain $s(s(a))=s(s(b))$. The axiom gives $a=b$. Thus $s$ is injective. It is also onto. Given any $y$, the input $s(y)$ maps to $y$. The axiom forces a bijection whose inverse is itself.
]

== Add one axiom

Now require $s(x)≠x$ for every $x$. The remaining models consist of pairs swapped by $s$. Indeed, for every $a$ its partner $s(a)$ differs from it and has $a$ as partner. Two such pairs that overlap must coincide, because every member has exactly one partner.

Consequently every finite model of the stronger theory has even size. To see that every positive even size is possible, take $2n$ objects and arrange them in $n$ pairs, swapping the elements in each. There are infinite models as well. For example, on $NN={0,1,2,…}$ swap $2k$ and $2k+1$ for every $k$.

#idea[Three different tasks][
  To establish a consequence, reason from the assumptions in a way valid in every model. To refute a proposed consequence, produce one model in which it fails. To show a sentence is left open by a theory, give a model where it holds and one where it fails.
]

#plate[
  #image("../art/foundations-pairing.svg", width: 91%, alt: "Two self-loops on a and b and one two-way exchange both square to the identity.")
][On a domain of size two these are all the possibilities. Which one survives the extra axiom?]

#worked[A trap in a table of models][
  In all three worlds in the table, at most one object is fixed. Does this follow from the first axiom? On the domain ${a,b}$ let $s$ fix both objects. Applying $s$ twice still returns each input. This fourth world refutes the claim.

  A list of examples can settle a universal question by containing a counterexample. To establish a universal claim by checking cases, we also need a reason that the cases cover all possibilities.
]

#practice[
+ In the first theory, is the sentence “there are exactly two objects” forced, refuted in all models, or left open? Repeat for the stronger theory.
+ Classify every possible action of $s$ on ${a,b,c}$ under the first axiom. Count the distinct labeled possibilities.
+ Show that the first axiom can be weakened to “$s$ is injective” only at a cost. Give an injective map of $NN$ to itself failing the original axiom.
+ Under the first axiom, on a finite domain of $n$ objects with $f$ fixed points, prove $n-f$ is even. Which values of $f$ are attainable?
][
+ World II has two objects while World I has one. The first theory leaves the sentence open. For the stronger theory compare one swapped pair with two swapped pairs. Both satisfy the stronger axioms, so size two is still open.
+ Every object is fixed or in a swapped pair. Either all three are fixed or we choose one fixed object and swap the other two. These yield one plus three labeled actions, four in all.
+ The successor map $s(n)=n+1$ is injective but $s(s(n))=n+2$. It even misses the output zero. The double-application axiom had more content than injectivity alone.
+ The nonfixed objects are partitioned into two-element sets, so there are $2k=n-f$ of them. For every integer $f$ from zero through $n$ with $n-f$ even, fix $f$ objects and arrange the rest into pairs. These and only these values occur.
]

= Expressions and interpretations

A theory needs a language before it can state rules. Let our first-order language contain a constant $c$, a unary function symbol $s$ and a binary relation symbol $R$, along with equality and logical vocabulary. The *arity* of a symbol is its number of inputs.

A *term* names an object once its variables have been assigned values. Variables and $c$ are terms. If $t$ is a term, so is $s(t)$. An atomic *formula* asks a question with a truth value. If $u,v$ are terms, $u=v$ and $R(u,v)$ are atomic formulas. Connectives and quantifiers build more formulas.

#plate[
 #table(columns:2,align:left,
 [Expression],[Role],
 [$s(s(c))$],[Term with no variables],
 [$R(s(x),c)$],[Formula with $x$ free],
 [$∀x thin R(s(x),c)$],[Sentence],
 [$s(R(x,c))$],[Ill-formed, a formula in a term slot])
][A sentence is a formula with no free variables. In first-order logic the quantified variables here range over individual objects.]

#plate[
  #image("../art/foundations-parse.svg", width: 80%, alt: "In R(s(x),c) the variable x is the input to s. The output of s and the constant c are the two inputs to R.")
][Read from the leaves upward. The term $s(x)$ produces an object, so it can enter the first slot of $R$.]

A quantifier binds occurrences of its variable within its scope. An occurrence outside all matching scopes is free. The connectives $¬,∧,∨,⇒$ mean negation, conjunction, inclusive disjunction and implication. The implication is false exactly when the antecedent holds and the consequent fails. The quantifiers $∀x$ and $∃x$ mean “for every $x$” and “for at least one $x$.”

#pagebreak(weak:true)
== Evaluate by following the construction

#worked[Interpret a sentence][
  Use $NN$ as domain, interpret $c$ as zero, $s$ as successor and $R$ as strict order. Then $∀x thin R(x,s(x))$ is true since $n<n+1$ for all whole numbers. Change $R$ to equality while leaving everything else fixed. The same string is now false.
]

An assignment $v$ gives each variable a domain element. Evaluate terms from the inside out. In the number model with $v(x)=3$, the term $s(x)$ gives 4. The formula $R(c,s(x))$ tests $0<4$. For $∃x thin φ$, evaluate $φ$ under assignments that may change $x$ but agree on all other variables. A single success suffices. For $∀x thin φ$ every such assignment must succeed.

#idea[Binding and capture][
  In $∃y thin R(x,y)$, $y$ is bound and $x$ is free. Replacing free $x$ with the term $y$ directly would produce $∃y thin R(y,y)$. The intended free variable has been captured. Rename the binder to $z$ first, producing $∃z thin R(y,z)$ after substitution.
]

Why is the truth of a sentence independent of the starting assignment? A term’s value depends only on variables occurring in it. Atomic formulas inherit this property. Connectives use only the truth values of their parts. At a quantifier we test all relevant replacements for the bound variable, so the starting value for it disappears. This structural induction shows that only free variables can matter.

#practice[
+ Find the free variables of $(∀x thin R(x,y)) ∧ R(x,c)$. Rename the bound variable without changing the free occurrences.
+ In the number model with $R$ strict order, evaluate $∃x thin ∀y thin ¬R(y,x)$ and $∀x thin ∃y thin R(y,x)$.
+ Construct a one-element interpretation in which $∀x thin R(x,s(x))$ holds. What changes if $R$ is required to be irreflexive?
+ Substitute $s(y)$ for free $x$ in $∀y (R(x,y) ⇒ R(c,x))$. Explain your renaming.
][
+ The $y$ in the first conjunct and $x$ in the second are free. Write $(∀z thin R(z,y)) ∧ R(x,c)$. The first quantifier has no scope in the second conjunct.
+ The first says a least element exists. Zero witnesses it. The second says every number has a smaller one, false at zero.
+ Take the domain ${a}$, put $c=a$, $s(a)=a$ and include $(a,a)$ in $R$. Irreflexivity would exclude that pair, making the sentence impossible in a one-element model.
+ First rename the bound $y$ to a fresh $z$. The result is $∀z (R(s(y),z) ⇒ R(c,s(y)))$. Without renaming, the $y$ introduced by the substituted term would cease to be free.
]

= A proof and a truth condition

For a set of sentences $T$ and a sentence $φ$, write $T ⊨ φ$ when every model of $T$ satisfies $φ$. This is *semantic consequence*. Write $T ⊢ φ$ when a finite derivation of $φ$ from $T$ is available in the chosen proof system. This is *syntactic derivability*.

The two symbols ask different questions. The first ranges over structures. The second asks for a proof object assembled by permitted rules. A system is *sound* when derivability implies semantic consequence. It is *complete* for a semantics when every semantic consequence is derivable.

#plate[
 #table(columns:3,align:left,
 [Input],[Output],[Rule],
 [$A ∧ B$],[$A$],[Left conjunction elimination],
 [$A ∧ B$],[$B$],[Right conjunction elimination],
 [$A$, $B$],[$A ∧ B$],[Conjunction introduction],
 [$A$, $A ⇒ B$],[$B$],[Implication elimination],
 [$A$],[$A ∨ B$],[Disjunction introduction])
][Each row is a rule schema. $A,B$ stand for arbitrary formulas, with the same formula used at every occurrence of the same letter in a row.]

#worked[Why checking a local rule is useful][
  Suppose a structure and assignment satisfy both $A$ and $A ⇒ B$. If $B$ were false, the implication would fail. Thus they satisfy $B$. This proves that implication elimination preserves truth under every fixed interpretation. For conjunction elimination, any truth of $A ∧ B$ already requires the truth of $A$.
]

To prove soundness for derivations using just the displayed rules, fix a model of the premises. Every premise line holds. If every earlier line holds, the local truth-preservation argument makes the next one hold. Induction on line number proves the conclusion. This argument applies to the displayed fragment. A larger calculus needs all of its rules justified too.

#pagebreak(weak:true)
== Rules with assumptions

In natural deduction we may temporarily suppose $A$, derive $B$, and discharge the supposition to obtain $A ⇒ B$. We can no longer use $B$ on its own outside the temporary argument. A soundness proof must track the assumptions still open at each line.

#worked[Discharge a temporary assumption][
  Derive $P ⇒ R$ from $P ⇒ Q$ and $Q ⇒ R$.
  #align(center)[#table(columns:3,align:left,
    [Step],[Line],[Justification],
    [1],[$P ⇒ Q$],[Given],
    [2],[$Q ⇒ R$],[Given],
    [3],[$P$],[Suppose temporarily],
    [4],[$Q$],[1, 3 by elimination],
    [5],[$R$],[2, 4 by elimination],
    [6],[$P ⇒ R$],[Close 3 through 5])]
  In any model of the original assumptions, either $P$ is false and the conditional holds, or $P$ is true and the inner argument gives $R$. In both cases the discharged conclusion is safe.
]

#practice[
+ Derive $(A ∧ B) ⇒ (B ∧ A)$ with no permanent assumptions. Use both projections of conjunction.
+ A proposed rule infers $B$ from $A ∨ B$. Supply a countermodel to soundness for this rule.
+ Suppose a proof system allows only repetition of a premise. Is it sound? Is it complete for ordinary classical truth?
+ A set of sentences has no models. Explain why it semantically entails every sentence. If we have a concrete model, what does soundness tell us about consistency?
][
+ Temporarily assume $A ∧ B$. Project the second part $B$ and first part $A$. Introduce their conjunction in that order. Discharge the assumption to obtain the implication.
+ Assign $A$ true and $B$ false. The premise holds but the conclusion fails. Atomic sentences can be interpreted this way in a structure having two independent predicates.
+ It is sound because a true premise stays true. It is incomplete. From $A ∧ B$ it cannot produce $A$ as a new line, although the entailment holds in all interpretations.
+ Entailment fails only if a model of the premises falsifies the conclusion. Here there are no such models. A concrete model itself proves satisfiability. With soundness it also rules out a derivation of a contradiction from those sentences, since a contradiction could not hold in that model.
]

= Counting from axioms

A pointed successor structure consists of a domain $N$, a special object $0$ and a function $S:N → N$. Consider the following conditions.

+ No successor equals zero.
+ Equal successors have equal predecessors.
+ Every subset of $N$ containing zero and closed under $S$ is all of $N$.

The last condition is a form of induction. It speaks about all subsets, using full second-order semantics. The distinction between this formulation and an induction schema over first-order formulas will matter later.

#worked[Why the third condition is needed][
  Take the ordinary naturals and adjoin a new object $u$. Keep the usual successors and define $S(u)=u$. No successor equals zero. The enlarged successor is injective because the new output appears only at the new input. But the ordinary naturals form a proper subset containing zero and closed under $S$. The third condition excludes the extra object.
]

== The intended chain

Starting at zero, apply the successor finitely many times. Write $S^0(0)=0$ and $S^(n+1)(0)=S(S^n (0))$. Let $C$ collect all these finite iterates, using our ordinary natural numbers in the surrounding mathematics.

The first two conditions ensure that no two iterates coincide. If $m<n$ and $S^m (0)=S^n (0)$, cancel $m$ successors by injectivity. The result is $0=S^(n-m)(0)$ with $n-m>0$, contrary to the first condition. The third condition now gives $C=N$ because $C$ starts at zero and is closed under $S$.

#pagebreak(weak:true)
== What uniqueness means

Consider two such structures $(N,0,S)$ and $(M,e,T)$. Every element of $N$ has a unique representation $S^n (0)$ by the previous argument. Match it to $T^n (e)$ in $M$. The same result on the other side makes the matching a bijection. It preserves the initial object and the successor.

#plate[
  #image("../art/foundations-chains.svg", width: 84%, alt: "The successive elements 0, S(0), S(S(0)) match e, T(e), T(T(e)) respectively.")
][Each dashed arrow matches equal numbers of steps from the start. Moving right then down agrees with moving down then right.]

#idea[Categoricity][
  A theory is categorical in a given semantics when it has a model and all its models are isomorphic. Under full subset semantics, our three conditions characterize the natural-number structure up to isomorphism. The bijection is even forced, since its value at zero and its behavior under successor determine its value on every finite iterate.
]

To introduce addition by recursion prescribe $a+0=a$ and $a+S(b)=S(a+b)$. On these structures we can apply successor to $a$ exactly as many times as the unique representation of $b$ requires. This gives existence. Two operations obeying the clauses agree at zero and at each next argument if they agree at the previous one. Induction gives uniqueness.

#practice[
+ Prove there is no finite nonempty model satisfying just the first two successor axioms.
+ Prove $0+b=b$ by induction using the specified recursion. Why is the base clause $a+0=a$ alone insufficient?
+ Prove $(a+b)+c=a+(b+c)$ by induction on $c$. Show the use of each recursion clause.
+ An isomorphism preserves the initial element and commutes with successor. Why must an isomorphism from the structure to itself be the identity?
][
+ An injective map on a finite set of $n$ elements uses $n$ different outputs. It is therefore onto, which would make zero a successor.
+ At zero the base clause gives $0+0=0$. If $0+b=b$, then $0+S(b)=S(0+b)=S(b)$. The base clause puts zero in the second slot only, so the general first-slot result needs this argument.
+ At zero each side reduces to $a+b$. For the step, $(a+b)+S(c)=S((a+b)+c)=S(a+(b+c))=a+S(b+c)=a+(b+S(c))$, using recursion, the hypothesis and recursion again.
+ An automorphism $h$ sends zero to zero. If $h(x)=x$, then $h(S(x))=S(h(x))=S(x)$. Induction gives $h(x)=x$ for all $x$.
]

= Building numbers from pairs

A ledger entry records credits $a$ and debits $b$, where both are whole numbers. Entries $(7,5)$ and $(4,2)$ have the same balance. To describe that agreement without presupposing negative numbers, bring the debits to opposite sides of an equality.

$ (a,b) ∼ (c,d) quad "when" quad a+d=c+b. $

Reflexivity and symmetry are immediate from equality. For transitivity suppose $a+d=c+b$ and $c+f=e+d$. Add them, reorder and cancel the common $c+d$. This yields $a+f=e+b$, giving $(a,b) ∼ (e,f)$. We have used the ordinary addition and cancellation laws of the whole numbers.

#plate[
 #table(columns:3,align:left,
 [Representatives],[Common form],[Interpretation],
 [$(2,0),(7,5),(4,2)$],[$(2,0)$],[Two credits],
 [$(0,3),(2,5),(6,9)$],[$(0,3)$],[Three debits],
 [$(0,0),(1,1),(4,4)$],[$(0,0)$],[Balanced])
][An integer in this construction is a whole equivalence class of pairs. Each pair is one representative.]

#plate[
  #image("../art/foundations-ledger.svg", width: 80%, alt: "Adding one credit and one debit moves a point along its diagonal. Balances two, zero and negative three are shown.")
][Every lattice point represents a ledger. One step up and one to the right adds a credit and a debit together.]

Write $[a,b]$ for the class of $(a,b)$. Define
$ [a,b]+[c,d]=[a+c,b+d]. $
Before trusting this definition we must show the result is *well-defined*. Replacing an input by an equivalent representative must leave the output class unchanged.

#pagebreak(weak:true)
== Check the hidden obligation

#worked[Addition is well-defined][
  Suppose $(a,b) ∼ (a',b')$ and $(c,d) ∼ (c',d')$. Then $a+b'=a'+b$ and $c+d'=c'+d$. Add the equations.
  $ (a+c)+(b'+d')=(a'+c')+(b+d). $
  This says exactly that $(a+c,b+d) ∼ (a'+c',b'+d')$. Our formula gives one integer for each pair of input integers.
]

The zero class is $[0,0]$ and $[b,a]$ is an additive inverse of $[a,b]$. Embed the original whole numbers by $n ↦ [n,0]$. Equal embedded values force $n+0=m+0$, so the embedding is injective. It preserves addition by the new rule.

To multiply integers, count like signs as credits and unlike signs as debits. Set
$ [a,b] [c,d]=[a c+b d,a d+b c]. $
Adding the same $t$ to both $a$ and $b$ adds $t(c+d)$ to both output entries. Their class stays fixed. Every pair reduces by removing equal amounts to $[k,0]$ or $[0,k]$. Equivalent pairs have the same reduced form by cancellation, so this check handles any change of representative. Symmetry handles the second input.

Multiplying nonzero reduced forms gives a nonzero class because two positive whole numbers have positive product. Distributivity follows by expanding both entries. Thus $u v=u w$ with $u≠0$ implies $u(v-w)=0$ and hence $v=w$.

Fractions use a related construction. Take integer pairs $(a,b)$ with $b>0$ and identify $(a,b)$ with $(c,d)$ when $a d=b c$. An expression such as “the numerator of a rational” now requires a convention. The displayed numerator can change while the rational stays fixed.

#practice[
+ Show directly that $[a,b]+[b,a]=[0,0]$. Does swapping the entries give a well-defined operation on classes?
+ Find a rule on pairs that would fail to define a function on integer classes. Exhibit the failure.
+ Use the relation on rational pairs to prove transitivity, identifying where you use the denominator restriction.
+ For multiplication of rational classes use $(a,b)(c,d)=(a c,b d)$. Check independence of representatives.
][
+ The sum is $[a+b,b+a]=[0,0]$. If $a+d=c+b$, then $b+c=d+a$, so swapping maps equivalent pairs to equivalent pairs.
+ Sending a pair to its first entry would send $(2,0)$ to 2 and $(7,5)$ to 7. The input class is the same but the output changes.
+ If $a d=b c$ and $c f=d e$, multiply the first equality by $f$ and the second by $b$. We obtain $a d f=b d e$. Cancel $d$, which is positive, to obtain $a f=b e$. Nonzero denominators are essential for cancellation.
+ Suppose $a b'=a'b$ and $c d'=c'd$. Multiply these equalities and reorder to get $(a c)(b'd')=(a'c')(b d)$. The products of the positive denominators are positive, so the result is an allowed equivalent pair.
]

= Filling an ordered gap

The rational numbers $QQ$ support the four field operations with division by nonzero numbers. A different property of the real line is *order completeness*. A nonempty set bounded above has a least upper bound. The rationals have gaps in this sense.

Consider the rational numbers that lie on the lower side of the intended positive square root of two. We can describe them using rational arithmetic alone.
$ L={q ∈ QQ mid(|) q<0 "or" q^2<2}. $
The set contains 1 and omits 2. If $p<q$ with $q∈L$, either $p<0$ or $0≤p<q$ and $p^2<q^2<2$. Thus $L$ is downward closed.

#worked[Prove it has no greatest member][
  A negative member has a larger member, zero. For $q≥0$ in $L$ use the rational
  $ r=(2q+2)/(q+2). $
  Then $r-q=(2-q^2)/(q+2)>0$. Direct expansion gives
  $ 2-r^2=(2(2-q^2))/(q+2)^2>0. $
  Hence $r$ belongs to $L$ and exceeds $q$. This supplies a larger member without assuming a square root already exists in our number system.
]

#plate[
 #table(columns:4,
   [$q$],[1],[$4/3$],[$7/5$],
   [$r$],[$4/3$],[$7/5$],[$24/17$],
   [$2-r^2$],[$2/9$],[$1/25$],[$2/289$])
][Each output becomes the next input. A positive gap keeps every output on the lower side of the cut.]

A *Dedekind cut* here is a nonempty proper subset of $QQ$ that is downward closed and has no greatest member. Every rational $a$ gives a cut $L_a={q ∈ QQ mid(|) q<a}$. The midpoint of $q$ and $a$ supplies a larger member for any $q$ in this cut.

#pagebreak(weak:true)
== Recover completeness by union

Order cuts by inclusion. Any two cuts are comparable. Otherwise there would be $x∈A ∖ B$ and $y∈B ∖ A$. If $x<y$, downward closure puts $x∈B$. If $y<x$, it puts $y∈A$. Equality is impossible too. Thus the cuts form a linear order.

#worked[A least upper bound][
  Let $cal(F)$ be a nonempty set of cuts bounded above by a cut $B$. Take $C=union.big_(A ∈ cal(F)) A$. This union is nonempty and lies inside the proper set $B$. Any $x∈C$ belongs to some cut $A$ in the family. That cut supplies every smaller rational and a larger rational still in $C$. So $C$ is itself a cut.

  Every family member is contained in $C$. Every other upper bound contains every member, hence contains $C$. This makes $C$ the least upper bound.
]

When would a cut $A$ have a rational least upper bound $a$? Every member then lies strictly below $a$, since $A$ has no greatest member. Conversely any $q<a$ fails to be an upper bound, so some member exceeds $q$. Downward closure puts $q$ in $A$. Hence $A=L_a$. In the other direction $a$ is the least upper bound of $L_a$ because any smaller rational lies below its midpoint with $a$.

The cuts therefore extend the rational order and have the least upper bound property. To obtain the complete ordered field of real numbers one must also define arithmetic on cuts and verify the field and order laws. We have isolated the order part of that construction.

#practice[
+ Show that $a<b$ implies $L_a$ is a proper subset of $L_b$. Give a rational witnessing strictness.
+ Verify the identity for $2-r^2$ in the proof about $L$.
+ Suppose $L=L_a$ for a rational $a$. Show that neither $a^2<2$ nor $a^2>2$ works. Recall that no rational square equals two.
+ Why is a common upper bound needed to ensure the union of cuts is a cut? Give an unbounded example.
][
+ Every rational below $a$ lies below $b$, while $a$ itself lies in $L_b$ and outside $L_a$.
+ The numerator after putting terms over $(q+2)^2$ is $2(q+2)^2-(2q+2)^2=4-2q^2$. Factor out two to obtain the expression stated.
+ Since $1∈L_a$, $a>1$. If $a^2<2$, then $a∈L$, impossible for $L_a$. If $a^2>2$, take $r=(2a+2)/(a+2)$. The same identities give $0<r<a$ and $r^2>2$, so $r$ belongs to $L_a$ and lies outside $L$. If $a=m/n$ in lowest terms had $a^2=2$, then $m^2=2n^2$ would force $m=2k$. Hence $n^2=2k^2$ and $n$ is even too, contradicting lowest terms. Thus the new cut fills a genuine gap.
+ For the cuts $L_n$ with positive integer $n$, every rational lies in some $L_n$. The union is all of $QQ$, which violates the requirement of being proper.
]

= A universe made of sets

What gives us permission to collect objects into a set? Suppose every formula $φ(x)$ defined a set $A$ with members exactly the objects satisfying $φ$. Apply this to $x ∉ x$. The resulting $R$ would satisfy $R∈R$ precisely when $R∉R$. Russell’s paradox shows the rule is untenable.

In Zermelo–Fraenkel set theory, or ZF, membership is a primitive relation. *Extensionality* says sets with the same elements are equal. A list of axioms and axiom schemas supplies existence principles. Several of the central ones are given here in words.

#plate[
 #table(columns:(1fr,2.15fr),align:left,
  [Principle],[What it gives],
  [Pairing],[The set ${a,b}$ for given $a,b$.],
  [Union],[All members of members of a set.],
  [Power set],[All subsets of a set, collected as a set.],
  [Separation],[The part of an existing set passing a formula’s test.],
  [Replacement],[The image of a set under a formula assigning one value to each input.],
  [Infinity],[A set containing $∅$ and closed under $x ↦ x ∪ {x}$.])
][A schema gives one axiom for each suitable formula in the language. Formulas are not themselves variables of the first-order theory.]

#worked[Apply the dangerous test safely][
  For a given $A$ form $R_A={x ∈ A mid(|) x ∉ x}$ by separation. If $R_A∈A$, testing it gives $R_A ∈ R_A$ exactly when $R_A ∉ R_A$. Thus $R_A∉A$. We have a new subset of $A$ that cannot be one of its elements. In particular a set containing all sets would be impossible.
]

#pagebreak(weak:true)
== A representation of counting

Begin with $0=∅$. Put $S(x)=x ∪ {x}$. The first few successors are $1={0}$, $2={0,1}$ and $3={0,1,2}$. Each number collects its predecessors. Call a set *inductive* if it contains zero and is closed under this successor.

The infinity axiom supplies an inductive set $I$. Use separation on $I$ to select those $x$ lying in every inductive set. Call the result $ω$. Zero passes the test. If $x$ passes, every inductive set containing $x$ contains its successor, which also lies in $I$. Thus $ω$ is inductive and is contained in every inductive set. This yields induction on $ω$.

The other two conditions from Lesson 4 also hold. A successor contains its predecessor, so it is nonempty. If $S(m)=S(n)$ and $m≠n$, then $m∈S(n)$ forces $m∈n$ and $n∈S(m)$ forces $n∈m$. The axiom of foundation excludes such a cycle, as you will check in the last problem.

#idea[Encodings have a job][
  For a concrete representation of an ordered pair, take $(a,b)={{a},{a,b}}$. The intersection of its members is ${a}$ and their union is ${a,b}$. The first identifies $a$. The second gives $b$ as the remaining element, or $b=a$ if none remains. This is why the encoding preserves order even in the equal-coordinate case.
]

#practice[
+ Use pairing and union to justify the existence of $x ∪ {x}$ given $x$.
+ Explain why the set $ω$ constructed using $I$ would be the same if we began with another inductive set $J$.
+ Given sets $A$ and $B$, locate every encoded pair $(a,b)$ with $a∈A,b∈B$ inside $cal(P)(cal(P)(A ∪ B))$. How can we obtain the whole Cartesian product?
+ The foundation axiom says every nonempty set $X$ has some $y∈X$ with $y ∩ X=∅$. Use it to exclude $a∈a$, then to exclude $a∈b∈a$.
][
+ Pairing $x$ with itself gives ${x}$. Pair $x$ with ${x}$ to obtain ${x,{x}}$. Its union is the required $x ∪ {x}$.
+ An object belonging to every inductive set belongs to both $I$ and $J$. Each construction therefore selects precisely the same elements. Extensionality gives equality.
+ Both ${a}$ and ${a,b}$ are subsets of $A ∪ B$. The set comprising them is therefore a subset of its power set and belongs to the second power set. Separation there, using the formula that identifies pairs of allowed coordinates, gives $A × B$.
+ Apply foundation to ${a}$. Its only possible witness is $a$, whose intersection with ${a}$ would contain $a$ if $a∈a$. For a two-cycle, take ${a,b}$. Each possible witness contains the other member and hence intersects the set, contradicting foundation.
]

= Choices and witnesses

A family of nonempty sets is given. Can we choose an element from each? For three sets, standard existential reasoning gives a triple of witnesses. For any finite list, apply induction. If we already have choices for the first $n$, pick one element from the next nonempty set and extend the finite function.

For a family $cal(A)$ of arbitrary size, the *axiom of choice* asserts the existence of a function $f$ on $cal(A)$ with $f(A)∈A$ for each $A∈cal(A)$, provided every member is nonempty. Adding this axiom to ZF gives ZFC.

#worked[An infinite family with a rule][
  Suppose every member is a nonempty subset of the whole numbers. The rule $f(A)=min A$ selects a member. Well-ordering supplies a unique minimum, so a selection is defined without a separate appeal to choice. The same argument works for any supplied common well-order.
]

#plate[
 #table(columns:2,align:left,
  [Local statement],[$∀A∈cal(A) thin ∃x thin (x∈A)$],
  [Simultaneous choice],[$∃f thin ∀A∈cal(A) thin (f(A)∈A)$])
][In the second row $f$ ranges over functions with domain $cal(A)$ and values in the union of the family. One function has to serve the entire family.]

The two statements look like a simple change of quantifier order. Notice the change of object as well. The second row asks for a function whose output can depend on the input set. It remains meaningful even for a family of disjoint sets.

#pagebreak(weak:true)
== A useful equivalent form

A *section* of a function $p:X→Y$ is a function $s:Y→X$ with $p(s(y))=y$ for every $y∈Y$. A surjection has at least one preimage for each $y$. A section simultaneously chooses one.

#plate[
  #image("../art/foundations-section.svg", width: 91%, alt: "The fibers over a, b and c are {1,2,3}, {4,5} and {6,7,8}. A section chooses 3, 4 and 7 respectively.")
][Every element of a cluster maps down to the same label. One upward arrow per label gives a possible section.]

#worked[Choice and sections][
  Assume choice and let $p$ be surjective. The fibers $X_y={x∈X mid(|) p(x)=y}$ form a family of nonempty sets. Choose an element from each fiber to define $s(y)$. Its membership in $X_y$ gives the section identity.

  Conversely, assume every surjection has a section. Given a family $cal(A)$ of nonempty sets, take the set of pairs $(A,x)$ with $A∈cal(A)$ and $x∈A$. Project $(A,x)$ to $A$. The projection is onto. A section necessarily sends each $A$ to a pair $(A,x_A)$. Taking its second coordinate supplies a choice function.
]

The tags in the pairs prevent ambiguity when different members of the family overlap. They let the projection say exactly which choice is being recorded.

#practice[
+ Give two sections of the map from $ZZ$ to $NN$ defined by $p(z)=|z|$. Here $NN$ contains zero.
+ Prove that a function admitting a section is surjective, and that every section is injective.
+ Why does a choice function on ${{1,2},{2,3}}$ not have to select different numbers? What role do tags play?
+ Can a family containing $∅$ have a choice function? What about the family with no members at all?
][
+ Take $s(n)=n$ or $s(n)=-n$. In both cases $p(s(n))=n$ for each whole $n$, and both give 0 at zero.
+ For each $y$ we have a preimage $s(y)$, so the map is onto. If $s(y)=s(z)$, apply $p$ to recover $y=z$. Thus the section is one-to-one.
+ Choosing 2 for both is allowed because 2 lies in both input sets. The tagged outputs $({1,2},2)$ and $({2,3},2)$ differ, so their parent sets can be recovered despite the repeated choice.
+ A choice function would have to choose an element of $∅$, which is impossible. An empty family imposes no conditions. The empty function works there.
]

= What must a proof produce?

In classical logic, $P ∨ ¬P$ is available for every statement $P$. This is the law of excluded middle. A constructive reading of disjunction asks for a choice of side together with evidence for that side. The difference affects what information we can recover from some proofs of existence.

#worked[An existence argument by cases][
  There are irrational real numbers $a,b$ with $a^b$ rational. Take $r=sqrt(2)$, known to be irrational because a reduced fraction for it would have both numerator and denominator even. Let $t=r^r$.

  If $t$ is rational, choose $a=b=r$. If $t$ is irrational, choose $a=t$ and $b=r$. In the second case
  $ a^b=(r^r)^r=r^(r dot r)=r^2=2. $
  These powers obey the stated laws since the base is positive. Classical excluded middle covers the two alternatives. The argument establishes existence without deciding which pair it has supplied.
]

== A particular witness

We can meet the same goal with a specific pair. Choose $a=sqrt(2)$ and $b=2 log_2 3$. Then $a^b=2^(log_2 3)=3$. If $b$ were rational, $log_2 3$ would be rational, say $m/n$ with positive integers $m,n$. This would give $2^m=3^n$, impossible by parity. Thus $b$ is irrational. We used standard real logarithms to produce a definite witness.

The two arguments illustrate a question worth asking of a proof. Which data can we extract from the steps actually given?

#pagebreak(weak:true)
== Negation as a route to contradiction

Write $⊥$ for absurdity. In intuitionistic logic $¬A$ can be read as $A ⇒ ⊥$. We can prove $A ⇒ ¬¬A$ by taking a proof of $A$, temporarily accepting a map from $A$ to absurdity, and applying the map. The reverse implication for arbitrary statements adds classical strength.

#worked[Excluded middle yields double-negation elimination][
  Suppose $¬¬A$. Classical excluded middle supplies $A ∨ ¬A$. In the first case we have $A$. In the second, $¬¬A$ applied to $¬A$ yields absurdity. Using the rule that any proposition follows from absurdity, we again obtain $A$. The proof by cases finishes the implication.
]

There is no need to abandon reasoning by contradiction when proving a negative result constructively. Establishing $¬P$ by deriving absurdity from $P$ is exactly the defining task. The extra classical move is eliminating an arbitrary double negation to conclude a positive statement.

#practice[
+ Give a direct witness for “there exist two irrational numbers whose sum is rational.” Justify both properties.
+ Using the reading of negation above, prove $¬¬(A ∨ ¬A)$ without assuming excluded middle.
+ Deduce that a rule allowing double-negation elimination for every proposition would supply excluded middle.
+ Show constructively that $¬(A ∨ B)$ implies $¬A ∧ ¬B$, and prove the reverse implication.
][
+ Take $sqrt(2)$ and $-sqrt(2)$. Negating a rational gives a rational, so both numbers are irrational. Their sum is zero.
+ Suppose $h$ denies $A ∨ ¬A$. An assumption of $A$ would give the left disjunct and contradict $h$. Thus we get $¬A$. This gives the right disjunct and also contradicts $h$. We have derived absurdity from the assumed denial.
+ Apply the proposed rule to $A ∨ ¬A$ using its double negation from the previous problem. This produces excluded middle for arbitrary $A$.
+ A denial of the disjunction takes either a proof of $A$ or a proof of $B$ to absurdity after disjunction introduction. That gives both negations. Conversely, if both negations are available, eliminate $A ∨ B$ by cases, using the corresponding negation to get absurdity in either case.
]

= Types and proof objects

A different way to organize mathematical objects is to give each expression a type. Write $t:A$ to say that term $t$ has type $A$. For types $A$ and $B$, the function type $A → B$ describes maps that accept an input of type $A$ and return a result of type $B$.

In the simply typed calculus we use here, variables have types supplied by a context. We form expressions using application, abstraction, pairing and projection. Application feeds an argument into a function. Abstraction packages an expression depending on an input as a function of that input.

#plate[
 #table(columns:2,align:left,
  [Assumptions],[Result],
  [$f:A → B$, $a:A$],[$f(a):B$],
  [Given $x:A$, derive $t:B$],[$(λ x:A. thin t):A → B$],
  [$a:A$, $b:B$],[$(a,b):A × B$],
  [$p:A × B$],[$π_1(p):A$, $π_2(p):B$])
][The product type $A × B$ holds pairs. Its projections $π_1$ and $π_2$ return the respective components. The dot after the bound variable starts the body of a lambda expression.]

#worked[Read a term from the inside out][
  With $f:A → B$ and $g:B → C$, assume $x:A$. Then $f(x):B$, so $g(f(x)):C$. Abstract over $x$ to obtain $λ x:A. thin g(f(x))$ of type $A → C$. Applying this term to $a:A$ reduces to $g(f(a))$. This replacement of the bound variable by an argument is called beta reduction. It must avoid capturing free variables.
]

#pagebreak(weak:true)
== Read types as propositions

Under the propositions-as-types interpretation, a proof of an implication transforms a proof of its antecedent into a proof of its consequent. A proof of a conjunction pairs the proofs of its two parts. Application corresponds to implication elimination. Abstraction corresponds to introducing an implication by discharging a hypothesis.

#worked[Swap the conjuncts][
  We seek a term of type $(A × B) → (B × A)$. Suppose $p:A × B$. Project its components, use the second first and form the new pair.
  $ λ p:A × B. thin (π_2(p),π_1(p)) $
  Each step is justified by a typing rule. The proof of $A ∧ B ⇒ B ∧ A$ is now represented by an operation that can actually rearrange evidence.
]

#plate[
  #image("../art/foundations-swap.svg", width: 79%, alt: "From an element a of A paired with an element b of B, the new first entry is b and the second is a.")
][Each output has the type required by its position. Applying the reverse swap recovers the original pair.]

This is a small example of the Curry–Howard correspondence. The type system must be specified before drawing logical conclusions from it. In this fragment unrestricted recursion is absent. Adding a term that loops at every proposed goal type would destroy the reading of every inhabitant as successful evidence.

#practice[
+ Construct a term of type $A → (B → A)$. Identify the argument that is unused.
+ Given $p:(A → B) × A$, construct a term of type $B$ and name the corresponding rule of logic.
+ What goes wrong in $λ x:A. thin x(x)$ when $A$ is a simple atomic type? Why would a type equation $A=A → B$ be problematic for finite simple types?
+ Give a function from $(A × B) → C$ to $A → (B → C)$ and another in the reverse direction. Compute both round trips on arguments.
][
+ $λ x:A. thin λ y:B. thin x$ returns the first argument. The input $y$ is unused. The inner abstraction has type $B → A$.
+ Use $π_1(p)(π_2(p))$. The first projection is a function and the second supplies its argument. This realizes implication elimination after unpacking a conjunction.
+ The function position requires $x$ to have function type. An atomic type has no such form. Trying to make $A$ equal to $A → B$ would make a finite expression equal to a strictly larger expression containing it.
+ Send $f$ to $λ a:A. thin λ b:B. thin f((a,b))$. Send $g$ back to $λ p:A × B. thin g(π_1(p))(π_2(p))$. The first round trip applied to $(a,b)$ gives $f((π_1((a,b)),π_2((a,b))))=f((a,b))$. The second applied to $a$ and then $b$ gives $g(π_1((a,b)))(π_2((a,b)))=g(a)(b)$. This is agreement on arguments.
]

= When the type depends on a value

Suppose a routine takes the first item in a list. On an empty list there is no first item. One design returns an optional result. Another asks the caller for evidence that the list is nonempty. A third uses the length in the type itself.

Write $V(A,n)$ for the type of vectors of length $n$ with entries of type $A$. For this lesson use two constructors. The empty vector has type $V(A,0)$. Given $a:A$ and $v:V(A,n)$, the vector $"cons"(a,v)$ has type $V(A,n+1)$. A function returning the first entry can take an input in $V(A,n+1)$.

#worked[Compute with the constructor][
  Define $"head"("cons"(a,v))=a$. A value built by the empty constructor has length zero. It cannot be an input at a successor length. The constructor case therefore deals with every allowed input. An application to $"cons"(7,"empty")$ reduces to 7, with the input length recorded as one.
]

#idea[Dependent products and sums][
  When $B(x)$ is a type depending on $x:A$, a term of type $Π_(x:A) B(x)$ is a function producing an element of $B(x)$ at each $x$. A term of type $Σ_(x:A) B(x)$ is a pair $(a,b)$ with $a:A$ and $b:B(a)$. The type of the second entry depends on the first.
]

Read the symbols here as type constructors. They are not numerical sums or products. Under a constructive interpretation, the first gives evidence for a universally quantified statement and the second delivers a witness together with its evidence.

#pagebreak(weak:true)
== The content of a choice argument

Suppose $R(x,y)$ is a type of evidence for a relation. We receive
$ h:Π_(x:A) Σ_(y:B) R(x,y). $
At every input, $h(x)$ is already a pair. Its first component has type $B$. Define $f(x)=π_1(h(x))$. Its second component then has type $R(x,f(x))$. These operations build a pair of type
$ Σ_(f:A → B) Π_(x:A) R(x,f(x)). $

#worked[Compare the starting evidence][
  This construction needs no separate selection rule. The input $h$ is a method returning a witness and evidence at every $x$. In the set-theoretic formulation of choice, we began only with nonempty fibers. The difference in the supplied data explains why the typed projection argument does not resolve the status of choice in ZF.
]

When checking a formal proof, identify whether an existential statement is represented by an accessible pair or by a proposition with rules restricting how it may be used. These formulations affect what can be extracted from the proof.

#practice[
+ Construct the dependent pair corresponding to a list of two whole numbers, using $Σ_(n:NN) V(NN,n)$.
+ Give the result type of a function dropping the first entry of $V(A,n+1)$. Define it on the constructor.
+ If $B(x)$ is the same type $C$ for all $x$, what do the dependent product and dependent sum reduce to in ordinary terms?
+ Reverse the construction above. Given a pair $(f,p)$ with $p:Π_(x:A) R(x,f(x))$, construct a function returning a dependent pair for each $x$.
][
+ An example is $(2,"cons"(3,"cons"(8,"empty")))$, recording two applications of the length-increasing constructor. The second entry has type $V(NN,2)$.
+ The result type is $V(A,n)$. Put $"tail"("cons"(a,v))=v$. The constructor supplies exactly a vector of the required length.
+ A function returns an element of $C$ at each input, giving $A → C$. A dependent pair now has an independent second component of type $C$, giving $A × C$.
+ Use $λ x:A. thin (f(x),p(x))$. At each $x$, $p(x)$ proves the required relation for the chosen $f(x)$, so this pair has type $Σ_(y:B) R(x,y)$.
]

= Compactness and unexpected models

Return to classical first-order logic. For this lesson we use its completeness theorem as an established result. For a standard sound and complete first-order calculus with equality, $T ⊨ φ$ implies $T ⊢ φ$. This includes sets of premises that need not be finite. See the formal treatment #paper("https://isa-afp.org/entries/FOL-Fitting.html","First-Order Logic According to Fitting") for soundness and completeness in a first-order calculus.

A derivation is finite. That feature alone, combined with soundness and completeness, yields a striking fact about infinite theories.

#idea[Compactness][
  A set of first-order sentences has a model exactly when every finite subset has a model.
]

#worked[Proof from completeness][
  A model of the whole set is a model of each part. For the other direction, suppose every finite subset of $T$ has a model but $T$ has none. Then $T ⊨ ⊥$. By completeness there is a derivation of $⊥$ from $T$.

  Only finitely many premises occur in that derivation. Call their set $T_0$. Now $T_0 ⊢ ⊥$. Soundness gives $T_0 ⊨ ⊥$, contradicting our assumption that $T_0$ has a model.
]

We used $⊥$ as an always-false sentence. With equality, $∃x thin (x≠x)$ serves the same purpose. The theorem asks for possibly different models of the finite pieces. Its conclusion is the existence of a single model of the whole theory. For another route to the result see #paper("https://isa-afp.org/entries/FOL_Compactness.html","Compactness Theorem for First-Order Logic") in the Archive of Formal Proofs.

#pagebreak(weak:true)
== A number beyond every numeral

Let $T$ be all first-order sentences of arithmetic true in the ordinary naturals, in a language with zero, successor, addition, multiplication and order. Add a new constant $c$. For every ordinary natural $n$, add the sentence $c>overline(n)$, where $overline(n)$ abbreviates the term made by applying successor $n$ times to zero.

For example, the demands $c>overline(2)$, $c>overline(7)$ and $c>overline(10)$ allow $c$ to be eleven. Every standard numeral eventually fails one of the demands if we include all of them.

Any finite portion is true in the standard numbers with $c$ interpreted as a number bigger than every specified numeral. Compactness gives a model satisfying all the sentences. Its $c$ is larger than every standard numeral in the model. No ordinary natural number can play that role.

For each first-order formula $φ(x)$, first-order induction includes the axiom
$ (φ(0) ∧ ∀x (φ(x) ⇒ φ(S(x)))) ⇒ ∀x thin φ(x). $
Any extra free variables in $φ$ are universally quantified outside this statement. Thus we may use elements of the model as parameters.

#idea[Where the extra object fits][
  First-order induction acts on subsets describable by formulas inside the structure. The external collection of finite successor iterates in this new model is a proper inductive subset. It cannot be definable there by such a formula, or the induction schema would force it to be the whole domain.
]

#practice[
+ Write a first-order sentence saying “there are at least three objects.” Generalize the pattern to each fixed positive integer.
+ Use compactness to prove that a first-order theory with arbitrarily large finite models has an infinite model.
+ Could a set of first-order sentences hold in every finite nonempty structure in the equality-only language and in no infinite structure?
+ Does the new arithmetic model disprove any first-order sentence true in the standard naturals? Why is it nevertheless not isomorphic to them?
][
+ Use $∃x thin ∃y thin ∃z (x≠y ∧ x≠z ∧ y≠z)$. For $n$ objects introduce $n$ variables and require every pair with different indices to be unequal.
+ Add all lower-bound sentences from the previous exercise. Every finite selection requires only some finite minimum size, met by a model of the original theory. Compactness gives a model meeting every lower bound, necessarily infinite.
+ No. It would have arbitrarily large finite models, and the previous result would produce an infinite model as well.
+ The original language sentences true in the standard naturals all belong to $T$, so they still hold. An isomorphism would preserve zero, successor and order. It would have to send the element interpreting $c$ to a natural number greater than every ordinary numeral, impossible even after forgetting the name $c$.
]

= Arithmetic describes a proof

When we say a proof is a finite object, we can make that assertion precise. Use a finite alphabet for symbols, writing variable indices as strings of digits. A formula is a finite string and a proof can be serialized as a finite string recording lines and their justifications. Such strings can be coded by natural numbers.

#worked[A reversible example][
  Use the alphabet $a,b,c$ and digits 1, 2, 3 respectively. For the word $b a c$, start at zero and update $u ↦ 4u+d$ for each digit $d$. The values are 2, 9 and 39.

  Divide 39 by four to recover remainder 3 and quotient 9. Repeat to get remainders 1 and 2, then stop at quotient zero. Reading backward recovers $b a c$. The leading digit can never disappear because zero is not a letter. Reserve code zero for the empty word.
]

#plate[
  #image("../art/foundations-code.svg", width: 94%, alt: "The code moves from zero to two to nine to thirty-nine. Dividing by four in reverse recovers remainders 3, 1 and 2.")
][Read right to encode. Read left by dividing by four. The remainders recover the letters from the last to the first.]

Our toy code illustrates the idea of *Gödel numbering*. For formal arithmetic we choose an effective numbering supporting operations on syntax, such as testing a proof and substituting a numeral for a free variable. Write $⌜A⌝$ for the code of $A$, or the numeral denoting it when it occurs inside a formula of arithmetic.

#idea[Two levels of statement][
  $T ⊢ A$ is our assertion, outside the theory, that a proof exists. $"Prov"_T (⌜A⌝)$ is an arithmetic sentence inside the language, expressing that some number codes a $T$-proof of $A$. A third claim, $T ⊢ "Prov"_T (⌜A⌝)$, asks for a derivation of that arithmetic sentence.
]

#pagebreak(weak:true)
== A fixed point for a formula

Call a theory *effectively axiomatized* if an algorithm can list its axioms, eventually reaching every one. A proof certificate can record the step at which each required axiom appeared. We can check the claim by running the listing up to that step. This makes a proposed certificate checkable even when waiting to see if a sentence ever appears might take forever.

For the next lessons let $T$ be an effectively axiomatized classical theory extending first-order Peano arithmetic. This base theory has axioms for zero, successor, addition and multiplication, with induction for first-order formulas as in Lesson 12. We use the representability of the required computable syntax operations in arithmetic. Establishing that coding machinery in full is a separate theorem. A detailed formal development appears in Russell O’Connor’s #paper("https://arxiv.org/abs/cs/0505034","Essential Incompleteness of Arithmetic Verified by Coq").

#worked[The diagonal lemma][
  Given a formula $F(x)$ with one free variable, we seek a sentence $G$ such that $T ⊢ G ⇔ F(⌜G⌝)$. Parentheses around the whole equivalence after $⊢$ are understood.

  Let $d(n)$ take the code of a one-variable formula and return the code obtained by substituting its own code as a numeral into that formula. Give invalid inputs a fixed default output. Write $D(x,y)$ for a representing formula. For a concrete input $m$ with $d(m)=k$, arithmetic proves that $D(overline(m),y)$ holds exactly when $y=overline(k)$.

  Form $B(x)=∃y (D(x,y) ∧ F(y))$ using fresh bound variables. Let $b$ be the code of $B$ and put $G=B(overline(b))$. By the construction of $d$, $d(b)$ is precisely the code of $G$. The representing property reduces $G$ inside $T$ to $F(⌜G⌝)$, as required.
]

#practice[
+ Encode the word $a c b$ with the example code. Decode 30.
+ Why reserve a nonzero leading digit for every nonempty word?
+ Put $F(x)=¬"Prov"_T (x)$. State the equivalence obtained from the lemma. Does the lemma alone assert that $G$ is true?
+ Why do we need the representing property inside $T$ as well as an external calculation of $d(b)$?
][
+ The updates give 1, 7 and 30. Dividing 30 repeatedly by four yields remainders 2, 3, 1. Reading them in reverse gives $a c b$.
+ Leading zeros would erase information about length. Without additional length data, a digit string and another made by prepending zero could receive the same code.
+ The lemma gives $T ⊢ (G ⇔ ¬"Prov"_T (⌜G⌝))$. This is a derivable equivalence. It does not by itself decide either side or assert semantic truth.
+ The target is a derivation of the equivalence within the theory. An external calculation identifies the intended numeral. The representation theorem lets the theory itself replace the coded substitution test with equality to that numeral.
]

= A sentence left undecided

A theory is *consistent* if it does not derive a contradiction. It is *negation-complete* if for every sentence $A$ it proves $A$ or proves $¬A$. This second use of completeness is about what a *theory* settles. The completeness theorem in Lesson 12 concerns what follows from premises under all interpretations.

For this lesson assume $T$ is a consistent effectively axiomatized classical extension of first-order Peano arithmetic. Use a standard arithmetic proof relation $P(p,a)$ meaning that $p$ codes a proof of the sentence coded by $a$. For any pair of concrete numerals the theory can verify either a correct proof check or the failure of an incorrect one. We use this consequence of representability from Lesson 13.

#worked[The first obstruction][
  Choose the fixed point $G$ with
  $ T ⊢ (G ⇔ ¬"Prov"_T (⌜G⌝)). $
  If $T$ proved $G$, some particular number would code a proof. By checking that number $T$ would prove $"Prov"_T (⌜G⌝)$. Yet $G$ and the displayed equivalence would yield its negation. Consistency rules this out. Hence $T$ cannot prove $G$.
]

We cannot run exactly the same argument from a derivation of $¬G$. It would give a proof of an existential claim about a proof code. Mere consistency is not a rule for extracting a standard witness from every existential theorem. A variant due to Rosser uses a finite comparison between proof codes instead.

#idea[The Gödel–Rosser theorem in this setting][
  For such a $T$, there is a sentence $R$ for which neither $T ⊢ R$ nor $T ⊢ ¬R$ holds. The construction below uses only consistency in addition to the stated assumptions on logic, arithmetic and effective presentation.
]

#pagebreak(weak:true)
== Compare the two kinds of certificate

By the diagonal lemma choose $R$ equivalent in $T$ to
$ ∀p (P(p,⌜R⌝) ⇒ ∃q≤p thin P(q,⌜¬R⌝)). $
The code of the negation is obtained from the original code by a representable syntactic operation. The displayed formula abbreviates that internal computation.

One arithmetic fact lets us reason about *all* codes up to a fixed numeral. For example, arithmetic proves
$ q≤overline(2) ⇔ (q=overline(0) ∨ q=overline(1) ∨ q=overline(2)). $
For each larger ordinary bound, a finite proof extends the list using the fact that $q≤n+1$ means $q≤n$ or $q=n+1$.

#worked[Rule out each proof][
  If a proof of $R$ has code $m$, consistency guarantees there is no proof of $¬R$. In particular, each code from zero through $m$ fails that test. Arithmetic can check these finitely many failures and combine them. It also verifies the successful proof at $m$. Thus $T$ refutes the universal condition defining $R$, contradicting its proof of $R$.

  If a proof of $¬R$ has code $k$, consistency rules out every proof of $R$. For inputs $p<k$, arithmetic verifies those finitely many failures. For all $p≥k$ it can use the fixed witness $q=k$ to meet the conclusion. This proves the universal statement in $T$ and hence $R$, again a contradiction.
]

Only finite ranges were checked by explicit enumeration in either argument. The rest of the second argument used one witness that works for all larger inputs. For the formal machinery see #paper("https://arxiv.org/abs/cs/0505034","O’Connor’s mechanized Gödel–Rosser proof").

#practice[
+ Is proving $T$ consistent by exhibiting one model the same as proving that it decides every sentence? Give a counterexample from Lesson 1.
+ If each code below an ordinary integer $m$ fails a proof check, why can arithmetic combine the failures? What goes wrong if we try to combine separate checks at every ordinary numeral?
+ If $T$ has an undecided sentence $R$, show there are models of $T$ satisfying $R$ and models of $T$ satisfying $¬R$. Use classical first-order completeness.
+ Could the entire set of true first-order arithmetic sentences be effectively axiomatized? Justify your answer.
][
+ No. The theory $s(s(x))=x$ has the one-element model, so soundness gives consistency. The fixed-point sentence holds there and fails on a swapped pair. Neither it nor its negation follows.
+ A bounded range of standard size gives finitely many verified cases and a finite proof by cases. Infinitely many separate checks do not supply one finite derivation of a universal statement. A nonstandard model can also have elements outside the standard numerals.
+ If no model satisfied $R$, all models of $T$ would satisfy $¬R$, so completeness would give $T ⊢ ¬R$. Similarly the absence of a model of $¬R$ would force $T ⊢ R$. Both conclusions contradict undecidedness.
+ True arithmetic is consistent by the standard model and decides every sentence of its language. It extends Peano arithmetic. An effective axiomatization would contradict the theorem, so none exists.
]

= Can a theory certify itself?

Continue with the theory $T$ of the preceding lesson. Write $□A$ for $"Prov"_T (⌜A⌝)$. The square is an abbreviation for a sentence of arithmetic. We want to study the particular sentence $"Con"(T)=¬□⊥$, where $⊥$ abbreviates a fixed contradiction such as $0=1$.

A proof of this sentence inside $T$ would assert in its own arithmetized language that there is no proof of that contradiction. To analyze the claim, use the usual proof predicate and the following derivability conditions.

#plate[
 #table(columns:2,align:left,
  [Condition],[Content],
  [1],[If $T ⊢ A$, then $T ⊢ □A$.],
  [2],[$T ⊢ (□(A ⇒ B) ⇒ (□A ⇒ □B))$.],
  [3],[$T ⊢ (□A ⇒ □□A)$.])
][The first condition speaks about turning an actual derivation into another derivation. The next two are schemas of statements proved inside $T$.]

The second reflects the ability to combine proof codes by implication elimination. The third expresses the availability of a verifiable certificate for a provability claim given a proof. Establishing these for a chosen encoding requires work on its arithmetic. We take them as explicit hypotheses and prove the remaining deduction.

#idea[A consequence of the first two conditions][
  Whenever $T ⊢ (A ⇒ B)$, apply condition 1 to that theorem. From $□(A ⇒ B)$ and condition 2 we obtain $T ⊢ (□A ⇒ □B)$. We will use this derived rule to lift an implication into one about provability.
]

#pagebreak(weak:true)
== A short internal argument

Let $G$ be the original fixed point, so $T ⊢ (G ⇔ ¬□G)$. The previous lesson showed that consistency prevents an actual $T$-proof of $G$. Inside $T$ we can now connect the consistency sentence to $G$.

#worked[Gödel’s second incompleteness theorem under the stated hypotheses][
  Lift $G ⇒ ¬□G$ to get $□G ⇒ □(¬□G)$. Also $□G ⇒ □□G$ by condition 3. Since $¬□G$ abbreviates $□G ⇒ ⊥$, condition 2 gives
  $ □(¬□G) ⇒ (□□G ⇒ □⊥). $
  Together these yield $□G ⇒ □⊥$. Take the contrapositive to get $¬□⊥ ⇒ ¬□G$. The other direction of our fixed point gives $¬□G ⇒ G$. Thus
  $ T ⊢ ("Con"(T) ⇒ G). $
  If $T$ proved $"Con"(T)$, it would prove $G$. Consistency excludes this. Therefore $T$ has no proof of this consistency sentence.
]

A stronger background theory may have a proof about $T$. The formula used to express consistency and the conditions on the proof predicate also matter. For a closer study of these assumptions see Taishi Kurahashi, #paper("https://arxiv.org/abs/1902.00895","A Note on Derivability Conditions").

#practice[
+ Locate the use of condition 3. Which two pieces of information must be combined to reach $□⊥$?
+ If a consistent $T$ as above proved $□⊥ ⇒ ⊥$, what would follow? Use the fact that $T$ proves $0≠1$.
+ Suppose $U$ proves $"Con"(T)$. Which extra assertion would be required to obtain a direct conflict with the second theorem for $U$?
+ Why would replacing $□A$ by the constant true statement $0=0$ make the intended reading of the argument fail, even though conditions 1 through 3 hold?
][
+ From $□G$, condition 3 gives $□□G$ and the lifted fixed point gives $□(¬□G)$. Condition 2 combines the two into $□⊥$.
+ Since $T$ proves $¬⊥$, contraposition would give $¬□⊥$, the forbidden consistency theorem.
+ The theorem would need to apply to $U$ and $U$ would have to prove its own usual consistency sentence $"Con"(U)$.
+ The constant predicate ignores derivability. Its proposed consistency statement $¬(0=0)$ is false regardless of $T$ and conveys no information about proof checking.
]

= Design a small theory

Return to the operation of Lesson 1. A designer wants a language for objects that come in pairs. The specification asks that every object has a distinct partner, partnering twice returns you to the original object, and there are exactly three pairs. The objects carry no names in the language.

We have a unary function symbol $s$ and equality. Write $T_6$ for the following first-order theory.

+ $∀x thin s(s(x))=x$.
+ $∀x thin s(x)≠x$.
+ There exist six pairwise distinct elements $x_1,…,x_6$ and every element equals one of them.

The final sentence is an abbreviation. Begin with six existential quantifiers. Join all $x_i≠x_j$ for $1≤i<j≤6$ with conjunction, and require also $∀y thin (y=x_1 ∨ … ∨ y=x_6)$. The ellipsis stands for a finite formula that can be written out.

#worked[A model and a classification][
  On the domain ${0,1,2,3,4,5}$ exchange 0 with 1, 2 with 3 and 4 with 5. This verifies satisfiability.

  Any model has exactly six objects and decomposes into three pairs by Lesson 1. Given two models, match their three pairs bijectively. In each matched pair choose which object corresponds to the first, then match their partners. This yields a bijection $h$ with $h(s(x))=s'(h(x))$, where $s'$ is the other model’s operation. Thus all models are isomorphic.
]

#plate[
  #image("../art/foundations-isomorphism.svg", width: 88%, alt: "The exchanges 0 with 1, 2 with 3 and 4 with 5 correspond to P with R, V with Q and S with T.")
][A relabeling carries each exchange to an exchange. Swap the two labels inside any lower pair to obtain another isomorphism.]

This is an example of categoricity in a finite first-order setting. The choice of six particular labels in our model had no effect on the classification.

#pagebreak(weak:true)
== From a model to a decision method

To decide a sentence of this language, interpret it in the six-object model. Evaluate atomic formulas by the operation table and equality. A universal quantifier requires a check at each of six inputs, and an existential quantifier takes a disjunction of six checks. Every formula has a finite construction. Recursion down that construction terminates.

#idea[Why one model suffices here][
  An isomorphism preserves the values of terms after transporting the assignments. This follows by induction from its agreement with $s$. It therefore preserves atomic equalities. A second induction extends preservation to connectives and quantifiers, using bijectivity for the quantified cases. Every sentence has the same truth in all models of $T_6$.
]

Thus for any sentence $φ$ either $T_6 ⊨ φ$ or $T_6 ⊨ ¬φ$. First-order completeness converts this semantic decision into derivability of the appropriate side. The incompleteness result of Lesson 14 assumed a theory extending arithmetic. Our miniature theory has a finite model and meets no such assumption.

== What is the number six doing here?

A structural reading treats the labels as interchangeable and asks which relations survive every change of representation. A formal reading asks which strings and steps the calculus accepts. A constructive reading asks for the operation that builds a partner or evidence for a decision. In this project we supplied an isomorphism, a reasoning system and a terminating evaluation procedure. These are different mathematical explanations of why the specification works.

Try explaining the theory twice. First describe a partner game to someone who has never met a quantifier. Then give a formula-by-formula account to a reader building an evaluator. In each version keep the actual restrictions on a legal configuration visible.

#pagebreak(weak:true)
== Change one axiom

A new specification reads “some finite number of pairs, with no prescribed upper bound.” For each fixed number of pairs we have a model. Can a single first-order theory describe precisely all these finite worlds? The compactness argument in Lesson 12 will be useful. Keep track of which claim requires finiteness and which concerns only the pairing operation.

#practice[
+ Count the distinct labeled operations on six fixed objects that meet $T_6$. Then count the automorphisms of a single model. Reconcile the two counts by considering all $6!$ possible relabelings.
+ In the original three-pair model evaluate $∀x thin ∃y (y≠x ∧ y≠s(x))$. Give a witness-selection procedure even though the language supplies no names.
+ Change the operation axioms by deleting only the prohibition on fixed points. How many isomorphism types now have six objects? Give a distinguishing property for each.
+ Prove that no first-order theory has as its models exactly all nonempty finite paired sets of arbitrary finite size. State where compactness enters.
+ Show that the two operation axioms together with sentences demanding at least $n$ elements for each positive integer $n$ have a model. Can they have a finite model? Describe two nonisomorphic models.
+ In a classroom version of the game, students record one partner independently for each of six figures. Explain why checking just that nobody picked themselves can miss an illegal diagram. Give a minimal additional check when each figure has one recorded output.
][
+ The first labeled object has five possible partners. Among the four remaining objects the first has three choices, then the last pair is forced. This gives $5·3·1=15$ operations. An automorphism permutes the three pairs and independently chooses which way to match the two members of each pair. There are $3!·2^3=48$. Every labeling producing the same operation differs by such an automorphism, so $15·48=720=6!$.
+ The sentence is true. Excluding $x$ and its partner leaves four possible witnesses. In the concrete evaluator, scan the six stored objects in memory order and choose the first allowed one. The evaluator uses an order that the axioms leave unspecified.
+ The possible fixed-point counts are 0, 2, 4 and 6. The other objects must come in pairs. Each count is realized by fixing that many objects and pairing the remainder. Match the fixed points and then the pairs to obtain an isomorphism whenever the counts agree. Distinct counts cannot be carried to each other by an isomorphism.
+ If such a theory existed, it would have arbitrarily large finite models. Adjoining the lower-bound sentences leaves every finite fragment satisfiable. Compactness supplies an infinite model, contradicting the requirement that all its models be finite.
+ On $NN × {0,1}$ exchange $(a,0)$ with $(a,1)$ for each $a$. Every finite lower bound is satisfied. A finite model would violate the bound one larger than its size. Replacing $NN$ by $RR$ gives an uncountable model, which cannot be isomorphic to the countable one.
+ Two disjoint three-cycles pass the first check, yet two steps along a cycle land at a different figure. Also require that two steps from each figure return to the start.
]
