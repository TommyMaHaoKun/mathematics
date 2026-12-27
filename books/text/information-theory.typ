#import "../press.typ": *
#show: course.with("information-theory", 17, 22, [How many bits does a lighting cue need, and how many more will get it through a noisy link?])
#start[You can manipulate logarithms, compute conditional probabilities and expectations, and use a derivative and a definite integral.][You will measure uncertainty, design compact binary descriptions, and work out how noise, delay and allowed error limit a communication system.]

= How many questions?

A stage manager must call one of eight lighting cues. The operator hears only yes or no. They may agree on a list of questions beforehand, and the next question may depend on earlier answers. How many answers are enough in the worst case? How do you know a shorter plan cannot succeed?

Number the cues from 0 through 7. Ask first whether the number is at least 4. This leaves four possibilities. Divide that group into two equal halves with the next question, then distinguish the last pair. Recording no as 0 and yes as 1 gives a sequence of three binary digits, or *bits*.

#plate[
  #image("../art/information-theory-bits.svg", width: 95%, alt: "A tree has three levels of binary choices. At each branch the left answer is zero and the right answer one. The eight labels run from 000 to 111.")
][Every downward branch adds one answer. The eight leaves give distinct three-bit descriptions.]

== A counting lower bound

At each question a history can give at most two new histories. After $k$ answers there are at most $2^k$ complete histories, as induction on $k$ shows. If a strategy stops early, pad each finished history to length $k$ in a fixed way. No other valid history could have continued from that same finished decision. Distinct finished histories stay distinct after padding.

To distinguish $M$ possibilities without error using at most $k$ answers therefore requires $2^k>=M$. Taking logarithms gives $k>=log_2 M$. Because the number of answers is an integer, choose the ceiling $ceil(log_2 M)$, the smallest integer at least as large as the logarithm. That number always suffices if any yes-or-no question is available. Assign distinct binary labels of this length and ask for their digits.

#worked[An awkward number of cues][
  For 11 cues, three bits offer only 8 labels and four offer 16. Give the cues labels from 0000 through 1010 in binary order. Five labels remain unused. A received label of 1111 now signals that something went wrong. A mistaken bit can still change one valid label into another, so unused labels alone give no guarantee of detecting every error.
]

== A different measure of cost

Suppose one cue occurs half the time. Asking first whether that cue occurred lets half the performances finish after a single answer. The other seven cues can use three more answers each. Average cost becomes $1/2 times 1+1/2 times 4=2.5$ bits even though the longest description uses four. The equal-depth tree takes three bits every time. The goal of saving on average can justify a longer worst case.

Here the list of possible messages and their probabilities is a *source model*. A binary label is a representation. A physical pulse, mark or sound may carry that representation. We will keep the message, its label and the physical channel distinct.

#practice[
+ How many fixed-length bits are needed for 17 distinct cues? How many labels remain unused?
+ A four-question plan can stop early. Explain why it still cannot identify 18 possibilities without error.
+ There are eight cues. A special cue has probability $p$. A proposed plan uses one answer for it and four for every other cue. For which $p$ does it beat three fixed bits on average?
+ A question device permits one of three answers each time. Find the minimum worst-case depth for 20 messages. State the general counting formula.
][
+ Four bits give 16 labels and five give 32. Five bits are necessary and sufficient. There are $32-17=15$ unused labels.
+ Pad every early stop with zeros to four answers. A stopped path cannot be the start of another valid path. Thus padding preserves distinctness and there can be at most 16 messages.
+ The mean is $p+4(1-p)=4-3p$. It is below three exactly when $p>1/3$. At equality the mean ties, while the fixed code has the shorter maximum length.
+ Two questions give nine possibilities and three give 27, so the depth is three. In general there are at most $3^k$ leaves, giving $ceil(log_3 M)$ questions, achieved by ternary labels.
]

= Surprise and its average

A cue known in advance needs no announcement. Learning that a cue of probability one half occurred feels like resolving one fair choice. Learning that two independent fair choices both landed a particular way resolves two. We want a number that adds when independent events occur together.

If an outcome has probability $p>0$, define its *information content*, or surprise, in bits by
$ i(p)=log_2(1/p)=-log_2 p. $
The logarithm gives $i(p q)=i(p)+i(q)$. Certainty has surprise zero, a one-in-four outcome has two bits, and a one-in-eight outcome has three. An outcome of probability 0.3 has about 1.737 bits of surprise. This number measures the outcome under the source model, without requiring any single label to have a fractional length.

== Weight surprises by how often they occur

Let $X$ be a random variable over finitely many symbols, and write $p(x)=Pr(X=x)$. Its *entropy* is the expected surprise
$ H(X)=-sum_x p(x)log_2 p(x). $
We sum over positive probabilities. A zero-probability symbol contributes zero, consistent with the limit of $-p log_2 p$ as $p$ decreases to zero.

#worked[Four lighting cues][
  Suppose cues A, B, C and D occur with probabilities $1/2,1/4,1/8,1/8$. Compute each contribution before adding.
  #plate[
    #table(columns: 5, [Cue], [A], [B], [C], [D],
      [Surprise], [1], [2], [3], [3],
      [Weighted], [$1/2$], [$1/2$], [$3/8$], [$3/8$])
  ][The rare cues carry greater individual surprise but occur less often.]
  The entropy is $1.75$ bits per cue. Averaging the four surprises with equal weights would give 2.25 and describe the wrong frequencies.
]

== Binary entropy

For a binary variable taking 1 with probability $p$, use $h(p)=-p log_2 p-(1-p)log_2(1-p)$. Reversing the labels sends $p$ to $1-p$ and leaves the entropy unchanged.

#plate[
  #image("../art/information-theory-entropy.svg", width: 90%, alt: "The binary entropy curve is symmetric about p equal to one half, where it reaches one bit. At one quarter and three quarters it is about 0.811 bit. Both endpoints have zero entropy.")
][Binary entropy rises from zero at certainty to one bit at equal chances, then falls symmetrically.]

Differentiating inside $0<p<1$ yields $h'(p)=log_2((1-p)/p)$. The derivative is positive below one half and negative above. Thus the most uncertain binary source is fair. A switch that spends almost all its time in the same state can carry much less than one bit of new information per observation, even though each reading takes one raw binary digit.

#practice[
+ Compute the surprise of a cue with probability $1/16$. If two independent cues have probabilities $1/4$ and $1/8$, find the surprise of their joint occurrence in two ways.
+ Find the entropy of eight equally likely cues. Derive the corresponding result for $M$ equally likely messages.
+ Calculate $h(0.1)$ to three decimals. Compare the surprise of the rare event with the entropy of the source.
+ A source has probabilities $(1/2,1/2,0,0)$. Another has $(1/4,1/4,1/4,1/4)$. Compare their entropies and fixed lengths if only positive-probability symbols need labels.
][
+ The first surprise is $log_2 16=4$ bits. The joint event has probability $1/32$, so it carries 5 bits. Adding the individual surprises $2+3$ gives the same result.
+ Each surprise is $log_2 8=3$ bits, hence so is the mean. In general all $M$ surprises equal $log_2 M$ and their probabilities add to one.
+ The rare event carries $log_2 10 approx 3.322$ bits. The common event carries about 0.152 bit. Weight by 0.1 and 0.9 to obtain $h(0.1) approx 0.469$ bit. The frequent low-surprise outcome pulls the average down.
+ The first uses two supported symbols with surprise 1 each and entropy 1. One fixed bit suffices. The second has entropy 2 and needs two fixed bits. The listed but unused symbols in the first source add no uncertainty.
]

= What an observation leaves unknown

A lighting cue has two features. $X$ is a color, blue or amber. $Y$ is a brightness setting, high or low. The operator knows the joint frequency table below. Seeing a color changes the odds of a brightness choice. How much uncertainty remains about brightness after the color is known?

#plate[
  #table(columns: 4, [Color], [High], [Low], [Total],
    [Blue], [$3/8$], [$1/8$], [$1/2$],
    [Amber], [$1/8$], [$3/8$], [$1/2$],
    [Total], [$1/2$], [$1/2$], [1])
][The four interior entries form the joint distribution. Row and column totals give the marginal distributions.]

Initially either brightness is equally likely, so $H(Y)=1$. Given blue, divide each entry of that row by its total to get conditional probabilities $3/4,1/4$. Given amber these are reversed. Each conditional entropy is $h(1/4) approx 0.811$ bit.

== Average over what you might see

The *conditional entropy* of $Y$ given $X$ is
$ H(Y mid(|) X)=sum_x p(x)H(Y mid(|) X=x). $
A particular observation might raise uncertainty. For instance, a rare warning could tell you that a previously unlikely alternative now has even odds. We will prove that averaging across observations can only reduce or preserve the original entropy.

#worked[Two routes to joint entropy][
  Treat $(X,Y)$ as a single four-symbol source. Its entropy is
  $ H(X,Y)=-2(3/8 log_2(3/8)+1/8 log_2(1/8)), $
  about 1.811 bits. Alternatively, spend one bit of uncertainty on the color, then the remaining $h(1/4)$ on brightness. This gives the same number.
]

#pagebreak()

== Prove the chain rule

For a positive joint probability, factor $p(x,y)=p(x)p(y mid(|) x)$. Take the negative base-two logarithm. The joint surprise becomes the sum of the color surprise and the remaining brightness surprise. Multiply by $p(x,y)$ and sum over both coordinates. The first term reduces to $H(X)$ since summing out $y$ gives $p(x)$. The second averages the conditional surprise.
$ H(X,Y)=H(X)+H(Y mid(|) X). $
The same proof works in the reverse order or with whole blocks of variables. When $X,Y$ are independent, each conditional distribution of $Y$ equals its marginal and the joint entropy is $H(X)+H(Y)$. When $Y$ is a deterministic function of $X$, every conditional distribution is concentrated at one value and the joint entropy is just $H(X)$.

#practice[
+ In the table find the probability of blue given low brightness. Calculate $H(X mid(|) Y)$.
+ Let $X$ be a fair bit and set $Y=1-X$. Find $H(X)$, $H(Y)$, $H(X,Y)$ and $H(Y mid(|) X)$.
+ A fair die is rolled. Let $X$ tell whether it shows six and $Y$ give the face. Find $H(Y mid(|) X)$ by conditioning and then verify the chain rule.
+ Let $X$ and $Y$ be independent fair bits. Set $Z$ to 1 when they differ and 0 otherwise. Find $H(X,Y,Z)$, $H(Z mid(|) X)$ and $H(Z mid(|) X,Y)$. Explain the contrast.
][
+ In the Low column divide $1/8$ by $1/2$ to get $1/4$. Either brightness leaves a color distribution with probabilities one quarter and three quarters in some order. The average is $h(1/4) approx 0.811$.
+ Both marginal variables are fair, giving one bit each. Once $X$ is known, $Y$ is fixed. Thus conditional entropy is zero and joint entropy is one bit.
+ Seeing six leaves zero uncertainty. Otherwise five equiprobable faces remain. The average is $(5/6) log_2 5$. Since $X$ is determined by $Y$, joint entropy is $log_2 6$. Expanding $h(1/6)+(5/6) log_2 5$ gives that same value.
+ The independent pair contributes two bits and determines the third, giving joint entropy two. Knowing only $X$ leaves the independent fair bit $Y$ free to make $Z$ either value, so one bit remains. Knowing both leaves zero.
]

= The cost of using the wrong probabilities

A cue desk predicts probabilities $Q=(1/4,1/2,1/4)$ for A, B and C. The actual source has $P=(1/2,1/4,1/4)$. Both distributions have entropy 1.5 bits. The desk has swapped the frequencies of two cues. What loss could this cause?

#plate[
  #image("../art/information-theory-divergence.svg", width: 94%, alt: "Model P gives A half the probability and B and C a quarter each. Model Q exchanges the widths of A and B, leaving C unchanged.")
][Equal entropy can conceal a poor match between the symbols expected and the symbols observed.]

Score each observation by the surprise the desk assigns to it. The expected score under the actual distribution is the *cross-entropy*
$ H(P,Q)=-sum_x P(x)log_2 Q(x). $
The desk assigns surprises 2, 1 and 2, yielding $0.5(2)+0.25(1)+0.25(2)=1.75$ bits. The excess above the true entropy is 0.25 bit per observation.

== Relative entropy

Subtract $H(P)$ from the cross-entropy. The result is the *Kullback–Leibler divergence*
$ D(P parallel Q)=sum_x P(x)log_2 (P(x)/Q(x)). $
Only positive $P(x)$ enter. If any corresponding $Q(x)$ is zero, the divergence is infinite. A model giving a possible outcome zero probability pays unbounded logarithmic loss there.

#pagebreak()

#worked[Prove the excess is nonnegative][
  For $s>0$, $ln s<=s-1$. Differentiate $s-1-ln s$ to see that its minimum is zero at $s=1$. Apply this to $s=Q(x)/P(x)$ for every term with positive $P(x)$ and $Q(x)$. Then
  $ -P(x) ln(Q(x)/P(x))>=P(x)-Q(x). $
  Summing on the support of $P$ gives a lower bound of one minus the $Q$ mass there, which is nonnegative. Divide by $ln 2$ to convert logarithms. Equality requires $P(x)=Q(x)$ on that support. This already accounts for all the probability mass, so equality holds exactly for matching distributions.
]

Divergence compares a source with an assumed model in a specified order. Reversing the roles generally changes the value. For $P=(1,0)$ and $Q=(1/2,1/2)$, the first divergence is one bit and the reverse is infinite.

== How much uncertainty can a fixed alphabet hold?

Take $Q$ uniform on $M$ symbols. Every assigned surprise is $log_2 M$, so $D(P parallel Q)=log_2 M-H(P)$. Nonnegativity gives $H(P)<=log_2 M$, with equality only at uniform probabilities. For fixed alphabet size, this tells us the precise maximum even when $M$ is not a power of two.

#practice[
+ Calculate $H(P,Q)$ and $D(P parallel Q)$ for $P=(3/4,1/4)$ and $Q=(1/2,1/2)$.
+ Reverse the distributions in the previous question. Show numerically that the divergence changes.
+ A 16-symbol alphabet has entropy 3.6 bits. Find the divergence from its uniform model. What if a source on the same alphabet is reported to have entropy 4.2 bits?
+ Suppose $P$ assigns positive mass only to two symbols and $Q$ spreads one tenth of its mass on other symbols while matching the relative proportions on the two. Calculate the divergence without knowing those proportions.
][
+ Both assigned surprises are one, so $H(P,Q)=1$. Subtract $h(1/4) approx 0.811278$ to obtain about 0.188722 bit.
+ The reversed divergence is $0.5log_2(2/3)+0.5log_2 2=0.5log_2(4/3) approx 0.207519$ bit. The averaging probabilities and the ratios both changed.
+ Uniform surprise is $log_2 16=4$ bits, so the excess is 0.4 bit. A 4.2-bit entropy would exceed the proven maximum for this alphabet.
+ On the support of $P$, $Q(x)=0.9P(x)$. The ratio $P(x)/Q(x)=10/9$ is constant, so its averaged logarithm equals $log_2(10/9) approx 0.152$ bit.
]

= Information shared by two signals

A switch sends a fair bit $X$. A lamp displays $Y$, independently flipping the bit with probability 0.1. The lamp itself still looks fair. Watching it tells us something about the switch, even though the two marginal distributions alone look identical.

Define the *mutual information*
$ I(X,Y)=H(X)-H(X mid(|) Y). $
Here $I$ measures shared uncertainty while $H(X,Y)$ measures the uncertainty of the whole pair. The chain rule gives the equivalent expressions
$ I(X,Y)=H(Y)-H(Y mid(|) X)=H(X)+H(Y)-H(X,Y). $
These show that the shared information is symmetric even when the physical transmission has a direction.

#worked[Evaluate the lamp][
  Given the switch, the lamp's only uncertainty is the flip, so $H(Y mid(|) X)=h(0.1)$. The chance of lamp 1 is $0.5(0.9)+0.5(0.1)=0.5$. Thus $H(Y)=1$ and the mutual information is $1-h(0.1) approx 0.531$ bit. A 90 percent chance of matching has produced a quantity measured in bits, on a different scale from the success probability.
]

== Why the average reduction cannot be negative

Expand the three entropies using the joint distribution to take expectations. The result is
$ I(X,Y)=sum_(x,y) p(x,y)log_2 (p(x,y)/(p(x)p(y))). $
This is the divergence of the joint distribution from the product of the marginals. It is nonnegative, and zero exactly when $p(x,y)=p(x)p(y)$ for all pairs, which is independence. The conditional entropies are themselves nonnegative, so $I(X,Y)<=min(H(X),H(Y))$.

== Can processing add information?

#plate[
  #image("../art/information-theory-chain.svg", width: 86%, alt: "A single directed path leads from X through the observation Y to the processed result Z. Z receives its input from Y alone.")
][Once Y is given, the processor has no other access to X. It can use its own independent randomness.]

Write $I(X,Z mid(|) Y)$ for mutual information computed under each conditional distribution given $Y=y$ and averaged over $y$. It is nonnegative. By the entropy chain rule,
$ I(X,(Y,Z))=I(X,Y)+I(X,Z mid(|) Y). $
One can see this by inserting and subtracting $H(X mid(|) Y)$ in $H(X)-H(X mid(|) Y,Z)$. In the pictured chain $Z$ is independent of $X$ given $Y$, so the last term vanishes. Expanding in the other order gives $I(X,Z)+I(X,Y mid(|) Z)$. Hence
$ I(X,Z)<=I(X,Y). $
This *data processing inequality* applies even if processing makes a display easier for a person to read. The original observation already contained the information used by the processor.

#practice[
+ In the lamp example, find mutual information for flip probabilities 0, one half and 1. Why is a certain flip informative?
+ Let $X$ be a fair die and $Y$ its parity. Calculate mutual information and the entropy left about the die after learning parity.
+ Two independent fair bits $A,B$ determine $C$, which indicates whether they differ. Compute $I(A,C)$ and $I(A,C mid(|) B)$. Explain why conditioning can change a dependence.
+ Let $Z$ be obtained by replacing every lamp output by a fixed symbol. Then let $Z$ instead be the opposite lamp bit. Evaluate both processed mutual informations for flip probability 0.1.
][
+ For 0 and 1 the output is a deterministic invertible function of the fair input, so the shared information is one bit. At one half the lamp is independent of the switch and gives zero. A guaranteed flip can be undone by reversing the bit.
+ Parity is determined by the die and is itself fair. Therefore $I(X,Y)=H(Y)=1$. Three equally likely faces remain, so $H(X mid(|) Y)=log_2 3$.
+ Without $B$, either value of $A$ leaves $C$ fair. Thus the shared information is zero. Given $B$, observing $C$ determines $A$, giving one bit of conditional mutual information. The extra observation reveals how the two variables are related.
+ A fixed symbol has zero entropy and shares no information. Inversion preserves all information since it can be reversed. The result remains $1-h(0.1) approx 0.531$ bit.
]

= A code you can read as it arrives

Assign the lighting cues A, B, C, D the binary words 0, 10, 110, 111. Try reading 0101110 aloud as a sequence of cues. At the first 0, A is already settled. The next two bits give B, the next three give D and the final 0 gives A. There is no need for commas between words.

For a source with at least two symbols, a *prefix code* gives each a distinct nonempty finite word and makes no word the beginning of any longer word. For a single possible symbol and known message count, the empty word suffices. Read from a binary tree. Reaching a leaf completes a symbol. Restart at the root to read the next one.

#plate[
  #image("../art/information-theory-prefix.svg", width: 93%, alt: "Reading a tree from its root gives A at 0, B at 10, C at 110 and D at 111. Each of these four words ends at a leaf.")
][A word is the sequence of branch labels from the leftmost root to a leaf. A short word uses a whole branch of available descriptions.]

== A budget for word lengths

Let the lengths be $ell_1,...,ell_m$ with largest length $L$. Each leaf at depth $ell_i$ occupies $2^(L-ell_i)$ possible length-$L$ strings beginning with that word. The occupied sets are disjoint, since overlapping prefixes would put one word at the start of another. Divide the total count by $2^L$ to obtain *Kraft's inequality*.
$ K=sum_i 2^(-ell_i)<=1. $
Conversely, sort proposed integer lengths from shortest to longest. At each depth, earlier words block a fraction of nodes equal to their partial Kraft sum. Since adding the new word keeps the sum at most one, at least one node remains free at the required depth. Select it and continue. Thus the inequality is sufficient for a binary prefix code as well.

#worked[Why entropy is a lower bound][
  Write $p_i$ for positive source probabilities and $overline(L)=sum_i p_i ell_i$ for expected length. Normalize the code weights by $q_i=2^(-ell_i)/K$. Expanding the divergence gives
  $ D(P parallel Q)=overline(L)+log_2 K-H(P). $
  Since $D>=0$ and $log_2 K<=0$, we get $overline(L)>=H(P)$. Equality needs $K=1$ and $p_i=2^(-ell_i)$. The lighting probabilities $1/2,1/4,1/8,1/8$ and the opening code meet both requirements, so its mean length of 1.75 is optimal.
]

== How close can integer lengths get?

Choose $ell_i=ceil(-log_2 p_i)$. Each $2^(-ell_i)<=p_i$, so Kraft's condition holds. Also $ell_i < -log_2 p_i+1$. Multiply by $p_i$ and add. This constructs a code with
$ H(P)<=overline(L)<H(P)+1. $
This simple rounding guarantee is often improvable. The extra space can matter for a source with very small entropy.

#practice[
+ Encode CABA and decode 111101100 using the opening code. Show the boundaries.
+ Can lengths 1, 2, 2, 3 form a binary prefix code? What about lengths 2, 2, 2, 3? Construct an example when possible.
+ Consider words 0, 01 and 10. Why is this set not a prefix code? Demonstrate ambiguous decoding with a short string.
+ Give rounded surprise lengths for probabilities $0.6,0.3,0.1$. Find the mean length and Kraft sum. Can you shorten one word while preserving feasibility?
][
+ CABA gives 110, 0, 10, 0, concatenated as 1100100. The other string splits as 111, 10, 110, 0, giving DBCA.
+ The first sum is $1/2+1/4+1/4+1/8=9/8$, too large. The second sum is $7/8$. An example is 00, 01, 10 and 110.
+ The word 0 begins the longer word 01. The string 010 can be 0 followed by 10 or 01 followed by 0. Two source sequences give the same stream.
+ The rounded lengths are 1, 2 and 4. Their mean is $0.6+0.6+0.4=1.6$ and the Kraft sum is $13/16$. The last length can be reduced to 2, giving sum one and mean 1.4, for example with 0, 10 and 11.
]

= Join the rarest symbols

A source has probabilities 0.4, 0.3, 0.2 and 0.1. Can we find a prefix code with the smallest possible mean length without drawing every tree? Work backward from a fact about deep leaves. If a frequent symbol were deeper than a rare symbol, swapping their labels would shorten the mean.

Formally, let $p_i>p_j$ and $ell_i>ell_j$. The saving from exchanging their lengths is $(p_i-p_j)(ell_i-ell_j)>0$. Thus an optimal tree places higher probabilities no deeper than lower ones, with ties free to move.

== Huffman coding

#plate[
  #image("../art/information-theory-merge.svg", width: 92%, alt: "C of weight 0.2 and D of weight 0.1 join to form 0.3. This joins B of weight 0.3 to form 0.6. Joining A of weight 0.4 finishes the tree at 1.")
][Read from left to right to merge. The two smallest current weights are replaced by their sum at each step.]

#worked[Build a tree from four weights][
  Combine 0.1 with 0.2, forming a temporary symbol of weight 0.3. The remaining weights are 0.4, 0.3 and 0.3. Merge the two 0.3 weights to get 0.6, then combine 0.6 and 0.4 at the root. To label the tree in reverse, give A the word 0, B the word 10 and C and D the words 110 and 111.

  The mean is $0.4+2(0.3)+3(0.2+0.1)=1.9$ bits. Another way to compute it is to add the merge weights $0.3+0.6+1=1.9$. Each merge adds a bit of length to precisely the symbols under that node.
]

#pagebreak()

Why does this greedy procedure work? An optimal tree for at least two positive-probability symbols can have two children at every internal node. A node with only one child would waste a bit on every leaf below it. Full trees with a fixed number of leaves have bounded depth and finitely many shapes, so a minimum exists. A deepest leaf has a sibling at the same depth. Using swaps, we may put two smallest weights at those siblings without increasing cost.

Collapse them into one leaf. The mean drops by exactly their sum. If the reduced tree were improvable, expanding its new leaf back into those siblings would improve the original, a contradiction. Repeating this argument down to two symbols proves that the merge algorithm is optimal among binary prefix trees.

== Code a block at a time

For independent symbols with common entropy $H$, the chain rule gives entropy $n H$ for a block of $n$. Apply the rounded-length construction to the entire block. A prefix code exists with mean bits per symbol between $H$ and $H+1/n$. Huffman coding can do at least as well as that construction. The gain costs time and memory. An alphabet of size $m$ can generate $m^n$ distinct blocks, and an encoder may have to wait for all $n$ symbols.

#practice[
+ Find Huffman lengths and mean length for weights 0.5, 0.2, 0.2 and 0.1. How can a tie change the tree?
+ For five equally likely symbols, use the merge costs to find an optimal mean length. Give an example code.
+ A binary source has probabilities 0.9 and 0.1, independent on every draw. Find the four probabilities for blocks of two. Compute the optimal mean cost per original symbol by merging.
+ How long a block guarantees an overhead strictly below 0.02 bit per symbol by the rounded-length bound alone? Discuss the number of possible binary blocks.
][
+ Merge 0.1 with either 0.2, then merge 0.3 with the other 0.2. The final merge joins equal weights 0.5. Lengths are 1 for the original 0.5, 2 for the later 0.2, and 3 for the first pair. Mean length is $0.3+0.5+1=1.8$. The tied symbols can exchange lengths.
+ Merge costs are $0.4,0.4,0.6,1$, totaling 2.4 bits. Use 00, 01, 10, 110, 111. Three leaves have depth two and two have depth three, giving $12/5=2.4$.
+ The probabilities are $0.81,0.09,0.09,0.01$. Merge weights are $0.10,0.19,1$, totaling 1.29 bits per pair. Divide by two for 0.645 bit per symbol, below the one-bit cost of single-symbol prefix coding.
+ The inequality is strict at $1/n$. Taking $n=50$ therefore suffices. A binary alphabet has $2^50$ possible blocks, making an explicit table enormous. A guarantee of existence and a compact encoder solve different parts of the problem.
]

= Where most long messages lie

For an independent binary source with probability $1/4$ of a one, which particular 20-bit string is most likely? The all-zero string wins. Yet a randomly generated block is much more likely to contain several ones. The distinction comes from counting how many strings have the same probability.

#plate[
  #image("../art/information-theory-typical.svg", width: 95%, alt: "The probability of a count among 20 bits rises from about 0.003 at zero ones to about 0.202 at five ones, then falls. Counts three through seven are highlighted.")
][Each bar combines all length-20 strings with that many ones. Teal marks counts from three to seven, a sample window around the mean.]

One string containing $k$ ones has probability $(1/4)^k (3/4)^(20-k)$. There are $binom(20,k)$ such strings. The chance of zero ones is $(3/4)^20 approx 0.00317$. The chance of exactly five is about 0.202, although each individual string in that group is far less likely.

== Surprise per symbol concentrates

Let $X_1,...,X_n$ be independent draws from the same finite distribution. For a realized block $x^n$ write $P(x^n)$ for its probability. Its negative log probability per symbol is
$ -1/n log_2 P(x^n)=1/n sum_(j=1)^n i(p(x_j)). $
Independence turned a product into a sum. Each surprise has mean $H$ and finite variance $V$, the average squared distance from $H$. Independence makes the variance of the average $V/n$ because cross terms of centered independent quantities have mean zero.

#pagebreak()

#worked[A probability bound from a square][
  Call the average surprise $S_n$. The square $(S_n-H)^2$ is nonnegative everywhere and exceeds $epsilon^2$ on $abs(S_n-H)>epsilon$. Its mean $V/n$ therefore gives
  $ Pr(abs(S_n-H)>epsilon)<=V/(n epsilon^2). $
  For any fixed positive $epsilon$ the right side tends to zero. This is the particular weak-law estimate we need. A bound above one gives no useful information for a short block.
]

== Count the typical strings

Call a block *typical* when its average surprise is within $epsilon$ of $H$. Exponentiating the two limits gives
$ 2^(-n(H+epsilon))<=P(x^n)<=2^(-n(H-epsilon)). $
Since every typical block has at least the left-hand probability and total mass is at most one, there can be at most $2^(n(H+epsilon))$ typical blocks. If their combined probability is at least $1-delta$, there must be at least $(1-delta)2^(n(H-epsilon))$ of them by the upper probability bound.

This leads to a coding argument. Agree on a list of typical blocks. Send the list index for typical inputs, and a separate failure flag otherwise. One flag bit and $ceil(n(H+epsilon))$ index bits suffice. Divide by $n$, take long blocks and then let $epsilon$ shrink to approach entropy with vanishing failure probability. To retain exact decoding for every possible block, use a flag and raw data on atypical inputs instead. That changes the guarantee to one about average length.

Could a shorter fixed list work? A list of at most $2^(n R)$ entries can cover typical strings of mass at most $2^(n R) 2^(-n(H-epsilon))$. For $R<H$, take $0<epsilon<H-R$. This bound and the entire atypical mass both tend to zero.

#practice[
+ Compute the probability ratio between one specific 20-bit string with five ones and the all-zero string. Why can the whole five-ones group be more likely?
+ For a fair independent source what are $H$ and $V$? How many length-$n$ blocks are typical for any positive tolerance?
+ Suppose $V=0.36$ and $epsilon=0.1$. Choose $n$ making the weak-law bound at most 0.02.
+ Suppose 99 percent of the mass lies in a typical list of at most $2^80$ binary blocks of length 100. Give a lossless flag scheme and bound its mean length.
][
+ Replacing a zero by a one multiplies a string probability by $1/3$. The ratio is $(1/3)^5=1/243$. There are $binom(20,5)=15504$ different strings in the group, more than compensating for the smaller individual probabilities.
+ Every bit contributes exactly one bit of surprise. Hence $H=1,V=0$, and all $2^n$ blocks have exactly the target average.
+ Require $0.36/(0.01n)<=0.02$. Taking $n>=1800$ satisfies the inequality. This is a sufficient estimate that need not be tight.
+ Start with one flag bit. Send 80 index bits for a listed block or 100 raw bits otherwise. The receiver knows the length from the flag. The mean is at most $1+0.99(80)+0.01(100)=81.2$ bits per block.
]

= What a channel can carry

A communication *channel* specifies the probability of every output $y$ given each possible input $x$. The transmitter chooses an input distribution. Together these determine the joint distribution $p(x,y)=p(x)p(y mid(|) x)$. A memoryless channel uses independent noise on successive transmissions, with the same conditional rule at each use.

#plate[
  #image("../art/information-theory-bsc.svg", width: 93%, alt: "From either binary input, an arrow to the matching output carries probability one minus p. The crossing arrow to the other output carries probability p.")
][In a binary symmetric channel either bit flips with probability p. Each input's two outgoing probabilities add to one.]

For a discrete memoryless channel, define its information *capacity* in bits per use by
$ C=max_(p(x)) I(X,Y). $
The maximum ranges over all input distributions on the given finite alphabet. It describes how much dependence the sender can create with the output. We will connect it with reliable communication using long blocks.

#worked[The binary symmetric channel][
  Let $p$ be the flip probability and $q$ the probability the sender uses 1. The chance of output 1 is $(1-q)p+q(1-p)$. Given either input, the remaining output entropy is $h(p)$. Thus
  $ I(X,Y)=h(p+q(1-2p))-h(p). $
  The first term is at most one. Choosing $q=1/2$ makes the output fair for any $p$, so the maximum is $1-h(p)$. When $p=0.1$ the capacity is about 0.531 bit per channel use.
]

A flip probability near one gives high capacity because the receiver can usually reverse the output. Complete unpredictability occurs at $p=1/2$, where the two conditional distributions agree.

== An erased bit is a different kind of uncertainty

Suppose the channel produces an explicit blank with probability $e$, independent of the input, and otherwise copies the input exactly. At a blank the receiver retains all $H(X)$ bits of uncertainty. At either received bit no uncertainty remains. Hence
$ H(X mid(|) Y)=e H(X), quad I(X,Y)=(1-e)H(X). $
A fair input maximizes this at $C=1-e$. With ten percent erasures the capacity is 0.9 bit per use. A ten percent flip rate is more costly here because the receiver is given no mark indicating which bits changed.

== Rate has a denominator

A block code assigns $M$ possible messages to channel inputs of length $n$. Its rate is $(log_2 M)/n$ bits per use, where the numerator means the logarithm of the whole message count. If 16 messages are represented by six channel uses, the rate is $4/6$. This rate counts distinct messages and their cost in channel uses. The error probability still depends on the channel and the decoder.

#practice[
+ A binary symmetric channel has $p=0.2$ and input probability $q=0.25$. Find the output probability of 1, mutual information and capacity.
+ A binary erasure channel has $e=0.3$ and $H(X)=0.8$. Calculate mutual information. How much capacity goes unused by this choice?
+ If a noiseless channel has three input symbols and three corresponding distinct outputs, what is its capacity? What input probabilities realize it?
+ A block code uses 12 channel uses to represent 64 equally likely messages. Compute its rate. If a channel can carry 300 uses per second, what source bit rate does this code offer, ignoring all other costs?
][
+ The output probability is $0.2+0.25(0.6)=0.35$. Thus $I=h(0.35)-h(0.2) approx 0.212$ bit. Capacity is $1-h(0.2) approx 0.278$ bit per use, higher because the chosen input was biased.
+ The mutual information is $0.7(0.8)=0.56$ bit. Capacity is $0.7$ bit per use, leaving a difference of 0.14.
+ Observing the output determines the input, so $I=H(X)$. The largest value is $log_2 3 approx 1.585$ bits per use with probabilities $1/3,1/3,1/3$.
+ The rate is $(log_2 64)/12=6/12=0.5$ bit per use. At 300 uses each second the code offers 150 message bits per second, before allowing for failed transmissions.
]

= Separate messages in a noisy space

A source encoder removes predictable repetition. A channel encoder may deliberately introduce structure so a receiver can recover from noise. To see the difference, send one binary decision as 000 for zero and 111 for one. Decode by majority. A single flip anywhere in the triple leaves the correct majority.

The *Hamming distance* between equal-length strings is the number of positions where they differ. For 01101 and 00111 the differing positions are two and four, so their distance is two. The triangle inequality holds because every position where the first and third strings differ must contribute a mismatch in at least one of the two intervening comparisons.

#plate[
  #image("../art/information-theory-balls.svg", width: 89%, alt: "The set around 000 also contains 001, 010 and 100. The set around 111 also contains 110, 101 and 011. They share no triple.")
][The two sets contain all strings within one change of their centers. Every possible received triple belongs to exactly one set.]

== How much distance suffices?

Let $d$ be the smallest distance between distinct codewords. An alteration of fewer than $d$ bits cannot turn a codeword into a different codeword. Thus checking membership detects every nonzero pattern of up to $d-1$ flips.

#worked[Correct up to t flips][
  Decode to a closest codeword. If a received word were within $t$ changes of two codewords, their mutual distance would be at most $2t$ by the triangle inequality. Therefore $d>=2t+1$ prevents ambiguity. Conversely, two codewords separated by at most $2t$ have a string within $t$ of each. Split their mismatching positions between the two choices as evenly as possible. With that received string no decoder could always decide which was sent.
]

A binary radius-$t$ ball contains $sum_(j=0)^t binom(n,j)$ strings, counting which coordinates flip. To correct every pattern of at most $t$ flips, these balls around $M$ messages must be disjoint. Consequently
$ M sum_(j=0)^t binom(n,j)<=2^n. $
This *sphere-packing bound* gives a necessary condition on length and message count. A passing count still leaves the task of placing the centers.

== A probability calculation

On a binary symmetric channel with independent flip rate $p$, the threefold repetition decoder errs if two or three flips occur. The probability is
$ 3p^2(1-p)+p^3=3p^2-2p^3. $
At $p=0.1$ this is 0.028. The rate is one bit per three uses. The scheme lowers error at a price in time. Increasing repetition indefinitely drives the rate toward zero even on a channel with positive capacity. More efficient codes must protect many messages together.

#practice[
+ A code has minimum distance 5. How many flips can always be detected? How many can always be corrected? Explain the difference.
+ Can a binary length-6 code represent 16 messages and correct every single flip? Apply the counting bound.
+ A code appends one bit to make the total number of ones even. Find the minimum distance when the data contain at least one bit. Give an error it detects and one it misses.
+ For $p=0.2$, compare the error probability of one raw bit with a threefold majority vote. If a single disturbance flips all three together with probability 0.2 and otherwise none, what changes?
][
+ Up to four flips are detectable, since another codeword is at least five away. Two flips are correctable because $2(2)+1=5$. Detecting that a word is invalid requires less separation than determining its unique original.
+ A radius-one ball has $1+6=7$ strings. Sixteen such balls require 112 strings, but only $2^6=64$ exist. The proposed guarantee is impossible.
+ Any single flip changes parity and is detected. Two codewords can differ in one data position and the check bit, so the minimum distance is two. Flipping exactly those two positions changes one valid word to another without detection.
+ The raw error is 0.2. Independence gives $3(0.2)^2-2(0.2)^3=0.104$ after voting. If all errors happen together, the whole triple is wrong with probability 0.2. Voting has no benefit for that noise model.
]

= Codes chosen by chance

Consider a binary symmetric channel with independent flip probability $0<p<1/2$. Sending each bit three times is easy, but its majority error stays positive. Is it possible to make the probability of even one mistake in a whole message tend to zero while sustaining a positive transmission rate?

Think of the channel as drawing a length-$n$ string of noise bits. Read a noise one as an instruction to flip the corresponding input bit. Given any candidate input and the received string, we can reconstruct exactly which noise pattern would have produced that output.

#plate[
  #image("../art/information-theory-overlap.svg", width: 90%, alt: "One sketch shows three disjoint regions of likely outputs. The second shows three regions with overlaps, so some observations fit multiple inputs.")
][Sketch of likely output regions for three inputs. Overlap can make a received word ambiguous. We will bound the chance of encountering an overlap.]

== A decoder that tests the noise

The noise has entropy $h(p)$ per bit. Fix a tolerance $epsilon>0$. Let $T$ contain exactly the noise strings whose average surprise is within $epsilon$ of $h(p)$. Lesson 8 gives two facts. The probability $delta_n$ of noise outside $T$ tends to zero, and the number of strings in $T$ is at most $2^(n(h(p)+epsilon))$.

For a target rate $R>0$, assign each of $M=2^floor(n R)$ messages an independent, uniform $n$-bit word. Share the list. The receiver accepts the unique message whose implied noise belongs to $T$. Report a failure if none or several pass. Count a failure as an error.

#pagebreak()

#worked[The chance that a rival passes][
  Fix the sent message and condition on its codeword and the received string. The random word assigned to any other message is still uniform and independent of these two strings. Comparing it with the received string makes each possible noise string equally likely, since each corresponds to exactly one rival word.

  Hence the probability the rival passes is at most
  $ abs(T)/2^n <= 2^(-n(1-h(p)-epsilon)). $
  A union of events has probability at most the sum of their probabilities. Adding over the $M-1$ rivals gives a bound even if several pass together.
]

== Existence from an average

A mistake requires the true noise to be atypical or some rival to pass. Averaging over the random list, the noise and a uniform message, the error probability satisfies
$ P_e <= delta_n + 2^(-n(1-h(p)-epsilon-R)). $
Whenever $R<C=1-h(p)$, choose $epsilon$ strictly between zero and $C-R$. Both terms then tend to zero. For each $n$ some fixed list achieves at most the average error. Otherwise the average itself would be higher.

Messages sharing a word can never be accepted. The last exercise removes high-error messages at little cost in rate. Even so, a search through all $M$ words could be expensive.

#practice[
+ Input candidate 10110 and output 10011 are compared. Find the implied noise. Which two positions would the channel have changed?
+ Suppose $C=0.53,R=0.40,epsilon=0.03,n=100$. Evaluate the rival term in the bound. What else must be estimated to bound total error?
+ A student fixes a positive tolerance and tries $R=C$. What happens to the rival term? Does this test settle what happens at capacity?
+ A fixed list has mean error $a<1/2$ over uniform messages. Show how to retain at least half the messages with every remaining error at most $2a$. Show that rate drops by at most $1/n$.
][
+ Comparing the five positions gives 00101. Positions three and five differ. Applying these flips to the input restores the stated output.
+ The exponent is $-100(0.53-0.03-0.40)=-10$. The rival term is $1/1024$. The chance of atypical true noise, $delta_n$, must still be included.
+ The exponent becomes $n epsilon$ and the bound grows above one. This choice fails to prove reliability or its impossibility. The proof used a strict rate gap.
+ More than half having error greater than $2a$ would make the mean exceed $a$. Keep all messages of error at most $2a$. Removing rivals can only help under the unique-pass rule. The retained errors are below one, so there are no duplicate words among them. Their count is at least $M/2$, which lowers its base-two logarithm by at most one. Divide by $n$.
]

= A limit for every decoder

The preceding argument found good codes below capacity. To rule out reliable transmission above it, work backward from decoding. If the receiver almost always knows the message, what upper bound can we put on the uncertainty still present after observing the entire noisy output?

Keep the binary symmetric channel and take a uniform message $W$ from $M>=2$ choices. A fixed encoder maps it to $n$ channel bits before transmission. The decoder uses the output $Y^n$ to make one guess $hat(W)$. Any failure indication can be replaced by an arbitrary guess without increasing the error probability. Write $E=1$ if the guess is wrong and $E=0$ otherwise. Let $a=Pr(E=1)$.

#plate[
  #table(columns: 3, [Extra observation], [Messages left], [Entropy at most],
    [Guess correct], [1], [0],
    [Guess wrong], [$M-1$], [$log_2(M-1)$])
][After observing the output, a single extra yes-or-no answer narrows down the possible messages.]

== A bound on remaining uncertainty

Given both $W$ and $Y^n$, the error indicator is known, since the guess is a fixed function of the output. Apply the chain rule in both orders.
$ H(W mid(|) Y^n)=H(E mid(|) Y^n)+H(W mid(|) E,Y^n). $
The first term is at most $H(E)=h(a)$ by nonnegativity of mutual information. Use the table to bound the second term averaged over the two values of $E$. This gives *Fano's inequality* in a useful form,
$ H(W mid(|) Y^n)<=h(a)+a log_2(M-1). $
A coarser upper bound is $1+a log_2 M$. For a binary message the sharper form says $H(W mid(|) Y^n)<=h(a)$, because once told the guess is wrong we know the alternative.

== How much information could have arrived?

The output has at most $2^n$ possibilities, so $H(Y^n)<=n$. Given $W$, the transmitted word is fixed. Each output then has exactly the uncertainty of an independent flip. Thus $H(Y^n mid(|) W)=n h(p)$. Subtracting gives
$ I(W,Y^n)<=n(1-h(p))=n C. $
This calculation allows dependencies among transmitted bits. Independence was needed for the noise conditional on the message. A randomized encoder or decoder using independent random seeds can also be covered. Fix all the seeds first. Each resulting deterministic pair obeys the error bound below, so averaging over seeds preserves that bound.

#worked[Combine the bounds][
  The message entropy $log_2 M$ equals $I(W,Y^n)+H(W mid(|) Y^n)$. It is at most $n C + 1 + a log_2 M$. Rearrange and divide by $n$ to bound the actual rate $R_n=(log_2 M)/n$.
  $ (1-a)R_n<=C+1/n. $
  For a fixed positive rate gap above capacity, $a$ must stay away from zero at large $n$. For instance, with $C=0.5,R_n=0.8,n=100$, even the coarse inequality forces $a>=1-0.51/0.8=0.3625$.
]

Together the two proofs identify capacity as the supremum of rates attainable in the limit with vanishing block error on the binary symmetric channel. They leave room for a large gap between good and poor choices of code at the same finite length.

#practice[
+ There are 16 equiprobable messages and the decoder errs with probability 0.1. Use the sharper Fano bound to give a lower bound on mutual information.
+ A channel has $C=0.4$. A length-200 code transmits 100 fair independent bits. Bound the block error probability below.
+ Show directly that if $p=1/2$, no decoder for $M$ uniform messages has success probability above $1/M$.
+ Replace flips by independent erasures of probability $e$. Let $S$ specify the positions that survive. Show $I(W,Y^n)<=n(1-e)$ by first conditioning on $S$.
][
+ $H(W)=4$ bits. Remaining entropy is at most $h(0.1)+0.1log_2 15 approx 0.860$ bit, so the observation gives at least about 3.140 bits.
+ There are $2^100$ messages, giving $R_n=0.5$. The inequality becomes $(1-a)0.5<=0.4+1/200$. Solving gives $a>=0.19$. This bounds errors of whole messages, which can involve many incorrect bits.
+ Every fixed input makes the output uniform over all strings. The posterior on messages therefore stays uniform after any output. A guess picks one of $M$ equally likely messages, giving success $1/M$ even with independent randomization.
+ The output reveals $S$, and $I(W,S)=0$ by independence. For any fixed surviving set $s$ there are at most $2^abs(s)$ possible strings on those positions, so conditional mutual information is at most $abs(s)$. Its mean is at most the expected count of surviving positions, $n(1-e)$, by adding the survival probabilities.
]

= Measuring a continuous signal

A fader position $X$ is uniform between zero and two. Reporting which half contains it gives one bit of entropy. Reporting which of 256 equal bins contains it gives eight bits. What changed was the resolution.

Suppose a continuous variable has density $f$, so its probability on an interval is the integral of $f$ there. A narrow bin of width $Delta$ near $x$ has probability approximately $f(x)Delta$ when the density changes little across the bin. Splitting the logarithm suggests a term $log_2(1/Delta)$ for resolution and another term for the shape and scale of $f$.

== Differential entropy

Define, when the integral exists,
$ h_(c)(X)=-integral f(x)log_2 f(x) dif x. $
A uniform variable on an interval of width $b$ has density $1/b$ there and zero elsewhere, giving $h_c=log_2 b$. Splitting the interval into exactly $m$ equal bins makes $Delta=b/m$ and discrete entropy $log_2 m=h_c+log_2(1/Delta)$. Here the suggested relation holds exactly.

#worked[Change units][
  For $Y=a X+c$ with $a>0$, an interval of length $d$ in the old units becomes one of length $a d$. Conservation of probability gives density $f((y-c)/a)/a$. Substitute $y=a x+c$ in the entropy integral. The length factor cancels the outside $1/a$, while the logarithm contributes $log_2 a$. Hence $h_(c)(Y)=h_(c)(X)+log_2 a$. A small enough unit conversion can make differential entropy negative.
]

#plate[
  #image("../art/information-theory-density.svg", width: 78%, alt: "The uniform density is level between minus and plus the square root of three. The Gaussian is higher near the center, lower near the uniform endpoints and positive beyond them.")
][Mean zero and variance one. Only the Gaussian extends past $plus.minus sqrt(3)$.]

== Which density has greatest entropy?

For prescribed mean $mu$ and positive variance $sigma^2$, compare a density $f$ with the Gaussian density
$ g(x)=1/sqrt(2pi sigma^2) exp(-(x-mu)^2/(2sigma^2)). $
Use the familiar Gaussian integral $integral_(-infinity)^infinity exp(-t^2/2) dif t=sqrt(2pi)$ for normalization. The logarithm inequality from Lesson 4, integrated instead of summed, gives $integral f log_2(f/g) dif x>=0$. Thus
$ h_(c)(X) <= -integral f(x)log_2 g(x) dif x. $
Expanding the logarithm gives a constant plus $(x-mu)^2/(2sigma^2 ln 2)$. The expected square is $sigma^2$ by assumption. The right side becomes
$ 1/2 log_2(2pi sigma^2)+1/(2ln 2)=1/2 log_2(2pi e sigma^2). $
The Gaussian itself gives equality since the logarithm of the density ratio then vanishes. The bound assumes fixed variance in fixed units. Spreading the variable by a large scale factor removes any finite upper bound if variance is unconstrained.

#practice[
+ A uniform reading ranges from 0 to 0.25. Calculate differential entropy and the discrete entropy of its 16 equal bins.
+ A length is converted from meters to centimeters. How do its differential entropy and its discrete entropy in corresponding physical bins change?
+ Check by integration that the plotted uniform density has variance one. Compare its differential entropy with the Gaussian's to three decimals.
+ Suppose $f$ is supported on an interval of length $b$. Use a comparison density to prove $h_(c)(X)<=log_2 b$ whenever finite.
][
+ The differential value is $log_2(1/4)=-2$. The bin index is uniform on 16 outcomes with entropy four bits. Its bin width is $1/64$, so the resolution term adds six bits.
+ Multiplying by 100 adds $log_2 100 approx 6.644$ to differential entropy. Corresponding bins keep their probabilities and hence their discrete entropy.
+ Symmetry gives mean zero. With $b=sqrt(3)$ the second moment is $(1/b) integral_0^b x^2 dif x=b^2/3=1$. Uniform differential entropy is $log_2(2sqrt(3)) approx 1.792$. Gaussian entropy at variance one is $0.5 log_2(2pi e) approx 2.047$.
+ Compare $f$ with $g=1/b$ throughout the interval. The continuous divergence is nonnegative, so entropy is at most the cross-entropy. That equals the integral of $f$ times the constant $log_2 b$, giving the claim. Equality holds for the uniform density.
]

= Spending bits on fidelity

A lighting rehearsal produces thousands of on-or-off readings. An archive permits a small average fraction of wrong readings in a preview. What rate is needed if the original readings are independent fair bits? The problem has changed because we now give partial credit for a close reconstruction.

For a block $X^n$ and reproduction $hat(X)^n$, use the *distortion* given by their Hamming distance divided by $n$. A fixed-length encoder sends one of $M$ indices over a noiseless link. Each index specifies a reproduction. The *rate* is $R=(log_2 M)/n$ bits per original reading.

#plate[
  #image("../art/information-theory-lossy.svg", width: 90%, alt: "As the allowed error fraction increases from zero to one half, the required rate drops from one bit per input to zero. At an error fraction of 0.1 the marked rate is about 0.531 bit.")
][The limiting rate for expected error fraction D falls from one bit at exact recovery to zero bits when half the readings may be wrong.]

== A lower bound from the errors

Let $E_j$ indicate a mismatch in position $j$, and set $d_j=Pr(E_j=1)$. The expected distortion is the average $overline(d)$ of these probabilities. Knowing the reproduction and the mismatch string recovers the original exactly. Conversely the two strings together determine all mismatches. Hence
$ H(X^n mid(|) hat(X)^n)=H(E^n mid(|) hat(X)^n)<=H(E^n). $
Use the chain rule and the fact that conditioning cannot raise average entropy to get $H(E^n)<=sum_j h(d_j)$.

#worked[Why a single average suffices][
  On $(0,1)$ the second derivative of $h$ is $-1/(p(1-p)ln 2)<0$. Thus the graph is concave and lies below its tangent at $overline(d)$. Average the tangent bounds for $d_j$. The linear deviations from $overline(d)$ cancel, leaving $sum_j h(d_j)<=n h(overline(d))$. If the mean is zero or one, all terms agree.
]

#pagebreak()

Suppose $overline(d)<=D<=1/2$. Binary entropy increases up to one half, so the original block's $n$ bits of entropy have at most $n h(D)$ left unknown. The reproduction has at most $M$ possible values. Therefore
$ n(1-h(D))<=I(X^n,hat(X)^n)<=log_2 M. $

== Why the bound can be approached

Take $0<D<1/2$ and $R>1-h(D)$. Choose $q$ slightly below $D$ with $R>1-h(q)$, using continuity. For a noise model of independent flips of probability $q$, take the typical noise strings from Lesson 8. A typical string with fraction $u$ of ones has average surprise differing from $h(q)$ by $(u-q)log_2((1-q)/q)$. Choose $epsilon$ small enough that every such $u$ satisfies $u<=(q+D)/2$ and $R>1-h(q)+epsilon$.

For large $n$ there are at least $2^(n(h(q)-epsilon))/2$ such strings. For any fixed input, a uniform random reproduction differs from it by one of these patterns with probability at least $s=2^(-n(1-h(q)+epsilon))/2$. Draw $M=2^floor(n R)$ reproductions independently. The chance none works is at most
$ (1-s)^M <= exp(-M s), $
which tends to zero. Select a successful index if possible and any index on failure. Mean distortion is at most $(q+D)/2$ plus the failure probability. This is below $D$ for large $n$, even averaged over random lists. Some fixed list does at least that well.

#practice[
+ Find the limiting rate for $D=0.1$. Give a zero-rate rule when $D=1/2$.
+ Keep the first half of an even-length block and guess zero for all other positions. Compute rate and expected distortion, then compare with the lower bound at this distortion.
+ Give an error pattern model in which each $d_j=0.1$ but $H(E^n)$ is only $h(0.1)$. Identify a loose step in the lower-bound argument.
+ For three fair bits use reproductions 000 and 111 and select the nearer one. Calculate the exact expected distortion. Compare its rate with the limiting rate at that distortion.
][
+ $1-h(0.1) approx 0.531$ bit per reading. An all-zero reproduction needs no transmission and is wrong with probability one half in each position.
+ The rate is $1/2$. Half the positions are exact and half have error probability $1/2$, so mean distortion is $1/4$. The lower bound $1-h(1/4) approx 0.189$ leaves room for better schemes.
+ Let all error bits equal a single random bit with chance 0.1 of being one. Only two strings are possible and their entropy is $h(0.1)$. Bounding the joint entropy by $n$ marginal entropies ignored their complete dependence.
+ Two of eight input strings are reproduced exactly. Each of the other six incurs one mismatch in three places. Expected distortion is $(6/8)/3=1/4$. The rate $1/3$ exceeds the limiting $0.189$ bit per reading. Very short lists need not achieve the limit.
]

= Rehearsal on a narrow link

An installation plays 12 lighting cues each second. Each cue is drawn independently from A, B, C and D with respective probabilities $1/2,1/4,1/8,1/8$. A link accepts 42 binary channel uses each second. Each bit independently flips with probability 0.1. Playback can start after a delay to fill a buffer. Once playback starts, the cues must keep coming at the original pace.

#plate[
  #image("../art/information-theory-switchboard.svg", width: 95%, alt: "Twelve cues become an index, then 42 transmitted bits. After independent flips the received bits lead to an estimated index and finally to playback.")
][Each second brings 12 new cues and permits 42 channel uses. The middle boxes can operate on much longer blocks by pooling many seconds.]

== Check the units first

A fixed two-bit description generates 24 bits per second. Treating every raw binary payload as requiring equally reliable protection would call for a rate of $24/42 approx 0.571$ bit per channel use. The channel's capacity is $1-h(0.1) approx 0.531$. Protecting every possible payload at this rate with vanishing maximum error would in particular work on uniform payloads, contradicting Lesson 12.

But the cues have entropy 1.75 bits each. Their joint entropy per second is $12(1.75)=21$ bits. The link offers $42(1-h(0.1)) approx 22.302$ bits of capacity per second. The small gap suggests an approach that allows sufficiently rare cue blocks to fail.

#worked[Choose an index for each typical block][
  Use blocks of $s$ whole seconds. Form a typical list of $12s$ cues with tolerance $1/24$ bit per cue. Its size is at most
  $ 2^(12s(1.75+1/24))=2^(21.5s). $
  Reserve $22s$ bits for an index. Agree on a default index if the cue block is outside the list, counting that case as an error.
]

#pagebreak()

== Protect every index

The channel code now needs rate $22/42 approx 0.524$, below capacity. Choose an intermediate rate strictly between these values. Lesson 11 then provides sufficiently long codes for $42s$ uses. Even after discarding half the messages to make the maximum error small, the number of protected indices eventually exceeds $2^(22s)$, since the rate gap is fixed.

The index need not be uniform. A bound on the maximum error applies to each index individually. Adding the probability that the true block was atypical to this maximum error gives an upper bound tending to zero. During transmission of one block the next block can be collected. Allow roughly two block durations for the first block to be collected and sent, ignoring processing time.

== What a short deadline changes

A single second of the prefix code 0, 10, 110, 111 takes anywhere from 12 to 36 bits. The exact mean of 21 bits says little about the chance of exceeding a budget of 22 bits in that second. A strict one-second deadline demands a finite calculation of overflow and decoding errors. A long-block existence argument alone offers no such deadline.

#practice[
+ For one cue, compute the variance of the prefix length. Find the mean and variance of the length for 12 cues.
+ Let $b_(j)(k)$ be the chance that $j$ encoded cues need exactly $k$ bits. Give a recurrence with starting values. Find the chance that three cues need more than six bits. With a spreadsheet, extend to 12 cues and a 22-bit budget.
+ Suppose the operator repeats every raw bit three times. How many channel uses are required per second? Compute the probability of at least one decoded bit error among the 24 bits, even if the extra uses were available.
+ If the flip probability rises to 0.15, test whether the original source can still be recovered with vanishing block error. Adapt the converse to a nonuniform message by using the actual entropy on the left.
+ The director requires the probability of any failure during a 50-block show to be at most 0.01. Give a sufficient per-block error bound. Explain what you would measure to decide on a block duration.
][
+ Lengths 1, 2, 3 have probabilities $1/2,1/4,1/4$. Their second moment is $1/2+4/4+9/4=3.75$. Subtract $1.75^2$ to get $0.6875$. Independence gives mean $12(1.75)=21$ and variance $12(0.6875)=8.25$ in squared bits.
+ Start with $b_0(0)=1$ and other entries zero. Condition on the final length to obtain $b_(j)(k)=b_(j-1)(k-1)/2+b_(j-1)(k-2)/4+b_(j-1)(k-3)/4$. For three cues the only length patterns above six are permutations of 133, 223, 233 and 333. Their probabilities add to $(6+3+3+1)/64=13/64$. For the larger block, make one row per cue count and one column per length from 0 to 36. The final row sums to one. Adding columns 23 through 36 gives $622161/2097152 approx 0.29667$. The overflow probability for a one-second block is almost 30 percent.
+ Repetition requires $3(24)=72$ uses per second, exceeding 42. The majority error per triple is 0.028. Independent triples give a whole-second error probability $1-(1-0.028)^24 approx 0.494$.
+ The new capacity in bits per second is $42(1-h(0.15)) approx 16.3867 < 16.39$. A block has entropy $21s$ and at most $4^(12s)$ possible messages. The output provides at most $16.39s$ bits. Fano's argument gives $21s<=16.39s+1+24s a$ using the rounded-up capacity bound. The limiting lower bound on error is at least $4.61/24 approx 0.192$, so vanishing error is impossible.
+ The union bound gives $50a<=0.01$ when $a<=0.0002$. For each proposed duration estimate both the mass outside the source list and the channel decoder's error on protected indices. Check their combined upper bound against the target and the collection, transmission and processing time against the permitted delay. The best choice depends on both tests.
]
