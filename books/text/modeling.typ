#import "../press.typ": *
#show: course.with("modeling", 15, 19, [How many entry desks will clear a crowded theater lobby before the curtain rises?])
#start[You can solve linear equations, graph functions, use powers and percentages, and calculate a mean. A basic calculator and squared paper will help.][You will build and test predictions, explain their limits and choose a plan that can survive changes in the assumptions.]

= Start with the decision

A theater expects 240 guests. One desk admits 6 guests per minute. The doors open 20 minutes before the curtain. How many desks should open?

Stop for a moment and commit to an answer. Then imagine every guest arriving in the final minute. Would the plan still work?

Two desks could admit $2 times 6 times 20=240$ guests in 20 minutes of continuous work. In the final minute those desks could admit only 12. Both calculations use the same guest count and the same service rate. The difference is when work becomes available.

== Turn a question into a test

A *model* selects features of a situation and gives rules connecting them. Decide what the output should let you do. A manager deciding whether the show can start on time wants the number still waiting at curtain time. A guest deciding when to arrive wants a waiting time. An empty lobby at curtain time can coexist with very long waits earlier.

Use invented theater schedules as experiments throughout this book. Assume for now that each desk works steadily, the desks share a line and everyone already waiting can use any desk. Count arrivals at the beginning of a minute. Count admissions at its end. This makes each arrival eligible for service during that minute. Some may still have to wait.

#plate[
  #image("../art/modeling-gate.svg", width: 97%, alt: "Visitors arrive, join a waiting line, then are admitted. A second arrow from the open entry desks sets the maximum number who can be admitted in one minute.")
][Arrivals supply work. Open desks limit how quickly people can leave the line.]

Call the number waiting before arrivals $Q$, the arrivals $A$ and the number of desks $d$. At most $6d$ guests can enter per minute. At most $Q+A$ guests are available. The smaller number, written $min(Q+A,6d)$, is the actual number admitted under our assumptions.

#worked[Two minutes with two desks][
  Start empty. If 5 arrive, both desks together admit $min(5,12)=5$ and the line ends empty. If 18 arrive next minute, the desks admit 12, leaving 6. Over the two minutes 23 arrived and 17 entered. The difference gives the same six. The seven unused places from the first minute disappeared when the minute ended.
]

== Decide what would change your answer

Separate a *decision variable* such as the number of open desks from an *input* such as an arrival count. A *parameter* is a quantity held fixed in a run, such as the rate of 6 per minute per desk. The waiting count is a *state*. It records what must pass from one minute to the next.

Ask for an observation that might change the rule. If a desk closes for a whole minute, the active count changes. If a family must be admitted together, even one place left unused while people wait may matter. Recording just the total number admitted would hide the distinction. Recording each minute's arrivals, active desks and remaining line lets you check it.

#practice[
+ Three desks serve 5 guests each per minute. Starting with 7 waiting, 11 arrive. How many enter? How many remain?
+ Write a rule for next minute's waiting count in terms of $Q,A,d$ at 6 guests per desk. Why might simple subtraction fail?
+ Two desks are open for three minutes. Compare arrivals $(12,12,12)$ with $(0,12,24)$. Find the closing line for each minute and explain the difference.
+ The manager says, “Open as few desks as possible while keeping the line acceptable.” Replace “acceptable” with two different measurable conditions. Give a schedule satisfying one and failing the other.
][
+ There are $7+11=18$ people available and capacity for 15. Admit 15 and carry the other 3 into the next minute.
+ Subtract the actual admissions to obtain $Q+A-min(Q+A,6d)$. Equivalently use $max(0,Q+A-6d)$, the larger of zero and the difference. Subtracting capacity directly would create a negative line in a quiet minute.
+ The first line ends each minute at zero. The second gives $0,0,12$. The first 12 service places in that run go unused. Matching totals across the full period does not recover those places.
+ For example, require zero waiting at closing or require at most five waiting at every minute end. With one desk taking 6 per minute and arrivals $(12,0)$ the closing line is zero, but six people wait at the first minute end. The first test passes and the second fails.
]

= A scale for the answer

Estimate how much paper a set designer needs to cover a square backdrop. If the side length doubles, the border doubles. The paper covering the face behaves differently. Sketching a small case can settle a disagreement before you collect any prices.

#plate[
  #image("../art/modeling-scale.svg", width: 90%, alt: "Squares one, two and three tiles across contain a single tile, a two-by-two array and a three-by-three array.")
][Measure side length in units of one tile edge. Count tiles across and down.]

A square of side $L$ meters has perimeter $4L$ meters and area $L^2$ square meters. Under a scale change $L -> k L$, perimeter gains a factor $k$, area a factor $k^2$. A similar solid's volume gains a factor $k^3$ because each of three perpendicular lengths scales by $k$. These predictions hold for a change of every length by the same factor. Stretch only the width and the reasoning changes.

== Units as an algebra check

A unit travels with a measurement. Combine like units when adding. Multiply or divide units when multiplying or dividing quantities. To find coverage from a roll 0.8 meters wide and 15 meters long, use $0.8 times 15=12$ square meters. A 48-square-meter backdrop needs at least four rolls by area. Seams and the way strips fit may force you to buy more.

#worked[Area can hide a cutting problem][
  Suppose the backdrop is 6 meters tall and 8 meters wide. Hang full-height vertical strips. Each roll gives two strips, leaving 3 meters unused. Ten strips span the width, so the plan needs five rolls. The area bound was sound. The extra requirement of unbroken strips rules out four.
]

#pagebreak()
== Build a rule from dimensions

Suppose a scale drawing shows a rectangular floor with dimensions $L$ and $W$ in meters. A supplier quotes $p$ tokens per square meter and a fixed fee $F$ in tokens. The total $C$ must have units of tokens. The expression $p(L+W)+F$ tries to add tokens per meter to tokens. The expression $p L W+F$ works because the two lengths cancel the square meters underneath $p$.

A consistent unit check leaves choices open. Both $p L W+F$ and $1.1p L W+F$ have correct units. The second budgets ten percent extra surface material. To choose, ask what the supplier includes and where losses occur.

#idea[Order of magnitude][
  Replace awkward inputs by nearby convenient numbers and note the expected size of the result. For a hall about 30 by 20 meters, one seat per 2 square meters suggests roughly 300 seats. A detailed estimate of 30,000 would prompt a search for a scale error before any further work.
]

#practice[
+ A model uses 1 centimeter for 2 meters. A rectangle measures 7 by 4 centimeters on paper. Estimate the real area.
+ A group of 210 guests is served by three desks at 5 guests per minute per desk. Assuming continuous work from the start, derive the duration with units.
+ A cube-shaped display grows by 20 percent in every direction. Compare the percentage increases in edge length, surface area and volume.
+ A 5-meter-wide backdrop is 4 meters tall. A roll is 1.2 meters wide and 9 meters long. Compare the area bound with the number of rolls for full-height vertical strips. Allow the last strip to be trimmed.
][
+ Multiply each dimension by 2 meters per centimeter. The real lengths are 14 and 8 meters, giving 112 square meters. The area scale factor in the given units is four.
+ The desks together admit 15 guests per minute. Dividing 210 guests by 15 guests per minute leaves 14 minutes. This assumes enough guests wait to occupy all desks.
+ Edge length grows 20 percent. Surface area gains a factor $1.2^2=1.44$, an increase of 44 percent. Volume gains $1.2^3=1.728$, an increase of 72.8 percent.
+ A roll has area $1.2 times 9=10.8$ square meters, so covering 20 needs at least two. Four strips cover only 4.8 meters of width. Five are needed, and two fit on each roll. Thus three rolls suffice and two fall short under the strip rule.
]

= Fixed starts and changing rates

A print shop quotes 8 tokens to prepare a design, then 0.4 token per sheet for the first 50 sheets. Further sheets cost 0.2 token each. What would a graph show that the quote leaves easy to miss?

For one prepared design, let $x$ count printed sheets, a nonnegative integer. Up to 50 sheets, the charge is $C=8+0.4x$. The initial charge fixes the intercept. The rate fixes the slope because increasing $x$ by one adds 0.4. An expression $a+b x$ is called *affine*. If $a=0$, doubling $x$ doubles the output, a special relationship called *direct proportion*.

#plate[
  #image("../art/modeling-rates.svg", width: 94%, alt: "A graph of tokens against sheets rises from 8 tokens at zero sheets to 28 at 50 sheets, then more gently to 38 at 100 sheets.")
][A prepared design costs 8 even at zero sheets. The segments connect the feasible whole-sheet counts to make the two slopes visible.]

== Keep what has already happened

At 50 sheets the cost has reached $8+0.4(50)=28$. Beyond that point only $x-50$ sheets receive the lower rate. This gives a *piecewise model*.
$ C(x)=cases(8+0.4x & quad "if" 0<=x<=50,28+0.2(x-50) & quad "if" x>50). $
Writing $8+0.2x$ as the second expression would discount the early sheets retroactively. The two rules imply different bills. Check at 51 sheets, where the correct quote gives 28.2 while a retroactive discount would give 18.2.

#pagebreak()
#worked[Use a budget in reverse][
  For a budget of 35 tokens, the 50-sheet cost is below budget. The remaining 7 tokens buy $7/0.2=35$ further sheets. Thus 85 sheets fit. To check maximality, the next sheet raises the bill to 35.2. With a budget of only 17 tokens, stay in the first branch. The available 9 tokens pay for $9/0.4=22.5$ sheets, so at most 22 whole sheets fit.
]

== Looking for a rate in data

Suppose you know only the bills at 20 and 40 sheets, 16 and 24 tokens. If you assume one straight segment across that range, the slope is $(24-16)/(40-20)=0.4$. Substituting the first point gives intercept $16-0.4(20)=8$.

Those two bills would predict 48 tokens at 100 sheets if the same rate persisted. The actual quote gives 38. Predicting *between* measured values is interpolation. Predicting *outside* them is extrapolation. The farther you extend the rule, the more opportunities arise for a new rate, capacity or policy. Ask for a quote across the suspected boundary.

#practice[
+ Under the stated quote, find $C(45)$, $C(50)$ and $C(70)$. What is the average cost per sheet at 70?
+ A design budget is 31.5 tokens. Find the maximum feasible number of sheets and the unused budget.
+ Another shop charges $5+0.5x$ for all prepared orders. For which positive integer counts does it cost less? Check both sides of the original breakpoint.
+ Two parking receipts give 7 tokens for 2 hours and 13 for 5 hours. Fit an affine rule. Construct a different rule agreeing at both times but predicting a different bill at 8 hours.
][
+ The first branch gives 26 and 28. At 70, add $20 times 0.2=4$ to 28 to obtain 32. The average $32/70 approx 0.457$ includes preparation and the higher-rate sheets.
+ After 50 sheets there are 3.5 tokens left. They cover 17 whole extra sheets, giving 67 in all. The bill is 31.4, leaving 0.1.
+ Up to 50 solve $5+0.5x<8+0.4x$, giving $x<30$. Above 50 the original cost is $18+0.2x$, so the other shop would need $0.3x<13$, impossible there. Its cheaper counts are 1 through 29.
+ The slope is $(13-7)/(5-2)=2$ tokens per hour, with intercept 3. This gives 19 at eight hours. A daily cap of 15 gives $min(3+2x,15)$, preserving the two receipts but charging 15 at eight hours.
]

= Repeated growth and a ceiling

Eight people know about a rehearsal. In each round, suppose the number of new people hearing the news is half the number who already know. That gives 4 new people in the first round and 6 in the second. The increase itself changes. Compare a different plan that reaches four new people every round.

#plate[
  #table(columns: 5, [Round], [0], [1], [2], [3],
    [Add four], [8], [12], [16], [20],
    [Grow by half], [8], [12], [18], [27])
][Equal first steps can lead to very different forecasts.]

== A recurrence and its shortcut

Let $N_t$ be the number informed after $t$ rounds. A *recurrence* computes a new value using earlier ones. Our rule is $N_(t+1)=N_t+0.5N_t=1.5N_t$. Repeated substitution gives $N_t=8(1.5)^t$. Check the argument by induction. At zero the expression gives 8. If it holds at one round, multiplying by 1.5 gives the expression with exponent one higher. So the rule holds at every nonnegative integer round.

After four rounds the formula gives 40.5. A fraction can represent a smooth planning estimate or an average over repeated trials. If you intend to give exact headcounts, specify a rounding or random allocation rule. Rounding at each round and rounding only the final forecast can produce different totals.

== Account for overlap

Suppose the audience has only 100 people. Some contacts now reach people who have already heard. As an approximation, multiply the earlier increase by the fraction still uninformed.
$ N_(t+1)=N_t+0.5N_(t)(1-N_t/100). $

#plate[
  #image("../art/modeling-growth.svg", width: 94%, alt: "Starting at eight informed people, growth of 50 percent per round reaches about 91 by round six. Growth limited by the remaining audience is slower.")
][Both models start at eight. The rust curve allows the chance of reaching someone new to shrink.]

#worked[Will the revised count ever exceed 100?][
  Write the unused capacity after one step as
  $ 100-N_(t+1)=(100-N_t)(1-0.5N_t/100). $
  For $0<=N_t<=100$ both factors are nonnegative. The increase is also nonnegative, so the new count stays between the old count and 100. This algebra checks every round, even far beyond the plotted values.
]

This *logistic* rule assumes contacts are spread across the audience. Repeatedly telling the same small cluster would slow the spread further. The ceiling captures one reason for slowing. Look for the others by observing which people are reached twice.

#practice[
+ A supply begins at 200 units and loses 15 percent of what remains each day. Give a recurrence, a direct formula and the value after three days.
+ Starting at 8, in which round does the unrestricted growth rule first pass 100? Use neighboring powers to justify the answer.
+ For the limited rule, compare the increases from 20, 50 and 80 informed people. Explain the symmetry.
+ Replace 0.5 in the limited rule by 2. Can a start inside the allowed range give an impossible next value? Identify the step in the bound that breaks.
][
+ Multiply by $1-0.15=0.85$ each day. Thus $S_(t+1)=0.85 S_t$ and $S_t=200(0.85)^t$. At day three it is $122.825$ units, assuming continuous quantities.
+ At round six the count is $8(1.5)^6=91.125$. At seven it is $136.6875$. Growth is positive, so round seven is the first beyond the audience size.
+ The increases are $0.5(20)(0.8)=8$, $0.5(50)(0.5)=12.5$ and $0.5(80)(0.2)=8$. The product $N(100-N)$ stays fixed if its factors exchange, explaining the matched increases.
+ Starting at 80 gives $80+2(80)(0.2)=112$. In the bound the second factor becomes $1-2N_t/100$, which is negative at 80. The new rule requires a smaller step or a different description of contacts.
]

= Fit a rule to measurements

The crew times five setups for moving scenic frames into place. The stopwatch starts with the instruction to begin and ends when every frame is ready. These sample minutes include opening a storage room and clearing the floor. A fixed start plus a cost per frame seems plausible.

#plate[
  #table(columns: 6, [Frames $x$], [1], [2], [3], [4], [5],
    [Minutes $y$], [7], [8], [13], [16], [16])
][Each column describes a different timed setup.]

A line through the first and last observations ignores three readings. A line through the last two predicts no increase at all. To use all the observations we need to decide what qualifies as a good fit.

== Measure a miss

Write the predicted value as $hat(y)=a+b x$. The *residual* $e=y-hat(y)$ is positive when the job takes longer than predicted. Positive and negative errors can cancel, so measure the total squared error $S=sum_i e_i^2$. The index $i$ counts the data columns. Squaring gives large misses extra influence, a choice worth revisiting if a single unusual event dominates the data.

#plate[
  #image("../art/modeling-fit.svg", width: 86%, alt: "For one to five frames the measured times are 7, 8, 13, 16 and 16 minutes. A rising fitted line passes above the second and fifth points and below the other three.")
][The vertical segments measure misses in minutes. A horizontal gap would have units of frames.]

== Why the best line passes through the means

The mean number of frames is $overline(x)=3$, and the mean time is $overline(y)=12$. Center the data by writing $X=x-overline(x)$ and $Y=y-overline(y)$. A candidate line predicts $c+b X$ where $c$ is its value at the mean frame count. Then
$ e=(Y-b X)+(overline(y)-c). $
Square and sum. The cross term disappears because the centered $X$ values sum to zero and so do the centered $Y$ values. The result is
$ S=sum_i (Y_i-b X_i)^2+5(overline(y)-c)^2. $
For any slope choose $c=overline(y)$ to remove the last term. The argument works for any number of samples, with the count replacing 5.

#worked[Choose the slope by completing a square][
  For these readings the $X$ values are $-2,-1,0,1,2$. The $Y$ values are $-5,-4,1,4,4$. Compute $sum_i X_i^2=10$, $sum_i X_i Y_i=26$ and $sum_i Y_i^2=74$. Expanding the remaining sum gives
  $ 74-52b+10b^2=10(b-2.6)^2+6.4. $
  The smallest value occurs at $b=2.6$. The fitted line is $12+2.6(x-3)=4.2+2.6x$. For four frames it predicts 14.6 minutes. The observed 16 gives a residual of $+1.4$ minutes.
]

In general, if the inputs vary, the same expansion yields $b=(sum_i X_i Y_i)/(sum_i X_i^2)$ and $a=overline(y)-b overline(x)$. If all inputs are equal the denominator vanishes. However many repetitions you time at that count, the change per additional frame remains unknown. A better experiment varies the frame count while holding the crew and timing protocol fixed.

#practice[
+ Find all five residuals for the fitted line. Check their sum and sum of squares.
+ The alternative rule $hat(y)=5+2x$ is easier to remember. Compare its squared error with the fitted line's.
+ Fit a least-squares line to $(0,2),(1,5),(2,5)$ by centering the coordinates. Predict at $x=3$.
+ All three measurements at $x=4$ give $y=8,10,12$. Give two different lines with the smallest total squared error and justify why they tie.
][
+ Subtract predictions $6.8,9.4,12,14.6,17.2$ from the observations. The residuals $0.2,-1.4,1,1.4,-1.2$ sum to zero. Their sum of squares is $0.04+1.96+1+1.96+1.44=6.4$.
+ The predictions are $7,9,11,13,15$. Squaring the residuals gives $0+1+4+9+1=15$, more than twice 6.4. The simpler rule fits these measurements less closely by this criterion.
+ The means are $(1,4)$. Centered inputs are $-1,0,1$ and centered outputs $-2,1,1$, so the slope is $3/2$. The intercept is $4-1.5=2.5$ and the prediction is $2.5+4.5=7$.
+ Both $hat(y)=10$ and $hat(y)=2+2x$ give 10 at the only measured input. It is the mean, which minimizes the sum of squared deviations. Each sum of squared errors is $4+0+4=8$. No observation compares their slopes.
]

= Try to break the forecast

A crew member proposes recording the fit error from the five rehearsals as the expected error for opening night. But the same readings helped choose the line. For a more demanding test, put aside some observations before choosing a rule. Use the first group to *calibrate*, then compare frozen predictions with the held-out group to *validate*.

Imagine three more setups on later days under the same timing protocol. Before learning the results, the crew writes down the rule $hat(y)=4.2+2.6x$ and a simple *baseline* of 16 minutes, the last measured setup time. The new observations appear below.

#plate[
  #table(columns: 4, [Frames], [6], [7], [8],
    [Line prediction], [19.8], [22.4], [25.0],
    [Baseline], [16], [16], [16],
    [Observed], [21], [23], [25])
][Every prediction in a row uses the same frozen rule.]

== What sort of error matters?

#worked[Two scores and a decision][
  Add the magnitudes of the line's residuals and divide by three. The *mean absolute error* is $(1.2+0.6+0)/3=0.6$ minute. The baseline gives $(5+7+9)/3=7$ minutes. Under this score the line wins comfortably.

  Suppose instead the next scene is delayed if setup exceeds its allowance by more than one minute. The line would fail that check once, at six frames. A buffer of 1.2 minutes would cover all observed overruns, though a future job might exceed it. Decide on the delay rule before using the score to choose a plan.
]

Repeatedly choosing new rules after checking the same three observations eventually turns those observations into part of calibration. Seek fresh checks for the revised model. For forecasts in time, reserve later runs, since the real task involves future conditions. Mixing frames from a single rehearsal into both groups could conceal a common delay.

== Residuals can tell a story

#plate[
  #image("../art/modeling-residuals.svg", width: 93%, alt: "One sequence of residuals scatters on either side of zero. The other has positive residuals at both ends and a run of negative ones in the middle.")
][Read observations in increasing input order. The middle line denotes zero residual in both sketches.]

The right-hand sketch has positive errors at both extremes and negative errors near the center. A straight rule might be missing curvature. Alternatively, small and large jobs could use a different crew from medium ones. Record the crew and repeat selected counts to separate these explanations. The left sketch gives less visible evidence of a pattern. Small samples still leave much room for chance variation.

An outcome forecast can be useful even when its slope has no simple causal meaning. More frames might trigger extra helpers. Removing one frame while keeping the larger crew could change setup time by less than the fitted slope. To estimate that intervention, arrange comparable runs with the same crew and change only the frame count.

#practice[
+ Predictions are $10,13,15,18$ and observations $9,15,15,15$. Find the mean residual and mean absolute error. Why do they differ?
+ A rule misses three times by $0,0,6$ minutes. Another misses by $2,2,2$. Compare mean absolute error, squared error and the largest miss.
+ A researcher tests 40 rules on the same final rehearsal and publishes the smallest rehearsal error. Design a stronger check with two extra rehearsals.
+ All small orders used crew A and all large ones crew B. Describe an experiment to test whether crew or size explains the observed jump. Give a reason to vary the order of the trials.
][
+ The residuals are $-1,2,0,-3$, so their mean is $-2/4=-0.5$. Taking magnitudes gives $6/4=1.5$. The signed mean allows errors in opposite directions to cancel.
+ Both mean absolute errors are 2. The sums of squared errors are $6^2=36$ and $3(2^2)=12$. The largest misses are 6 and 2. A plan especially sensitive to large delays favors the second rule.
+ Use the original rehearsal to choose a short list, the first extra rehearsal to settle on one rule, and the last as a fresh test. Freeze the rule and score before seeing that last outcome. Repeat on more days if possible to assess variation.
+ Give each crew both small and large orders of matched design. Compare crews at the same size and sizes within a crew. Varying order helps distribute practice and fatigue across conditions instead of tying them to the largest jobs.
]

= Stocks, flows and lost work

A stage crew keeps spare clips in a bin. Some arrive before each rehearsal and others are taken during it. A list of deliveries alone will never tell you how many remain. Take a starting count, then follow every way a clip enters or leaves.

A *stock* is an amount measured at an instant. A *flow* records movement across a boundary. If $I_t$ and $O_t$ are amounts entering and leaving during interval $t$, conservation gives
$ S_(t+1)=S_t+I_t-O_t. $
All four terms have the same units. If your data give rates in clips per hour, multiply by the duration in hours for steady rates. Adding a rate directly to a count silently assumes a time unit and breaks when the interval changes.

== The order of events matters

The bin holds 20 clips. Start with 14. A delivery of 10 arrives, and the crew asks for 8. If deliveries come first, four overflow, leaving 20 before demand and 12 afterward. If demand comes first, 6 remain before delivery and 16 afterward. The same totals led to different states because a boundary blocked one flow.

#worked[Audit the bin][
  Use deliveries first. For stock $S$, delivery $D$ and request $R$, accept $I=min(D,20-S)$. Give out $O=min(R,S+I)$ and carry $S+I-O$ forward. Also record rejected delivery $D-I$ and unmet requests $R-O$.
  #plate[
    #table(columns: 6, [Start], [$D$], [$R$], [$I$], [$O$], [End],
      [14], [10], [8], [6], [8], [12],
      [12], [2], [17], [2], [14], [0],
      [0], [9], [4], [9], [4], [5])
  ][The end of a row becomes the start of the next.]
  Total accepted is $6+2+9=17$. Total given out is $8+14+4=26$. The audit $14+17-26=5$ matches the last row. Three unfilled requests disappeared here. A waiting list would need its own state to carry them forward.
]

== Why an audit works

Write the balance for three intervals and add. An end count such as $S_1$ appears on the left of one equation and the right of the next. Every internal count cancels. The final count equals the first plus all actual inflows minus all actual outflows. This *telescoping* argument works for any number of intervals.

Apply it to the theater lobby. The queue is the stock, arrivals are the inflow and admissions the outflow. A line that ends negative or a bin above capacity violates a physical bound. A count inside its bounds can still be wrong. Check both the bounds and the audit, and keep a record of work that the limits prevented.

#practice[
+ A container holds 30 liters. Initially it contains 18. Liquid flows in at 4 liters per minute and out at 1.5 liters per minute for four minutes. Find the ending amount.
+ Repeat the clip example with demand before delivery in each row. Give the three end counts and total unfilled demand.
+ A line starts with 9 people, receives 41 arrivals and ends with 7. A tally reports 45 admissions. If all other counts are correct and there were no other flows, correct the tally.
+ A 10-unit store starts full. Deliveries of 4 and 4 come before demands of 7 and 7. A student computes $10+8-14=4$. Check each interval. How much demand was lost?
][
+ The net rate is $4-1.5=2.5$ liters per minute. Four minutes add 10 liters to reach 28. This stays below capacity for the entire steadily rising period.
+ Start at 14. Give 8 and add 10 to end at 16. Give 16 of the 17 requested, then add 2 to end at 2. Give 2 of the 4 requested, then add 9 to end at 9. The lost demand is $1+2=3$.
+ Conservation requires $9+41-O=7$, so $O=43$. A count of 45 admissions would leave only 5 waiting.
+ The first delivery cannot fit. The first demand leaves 3. The next delivery raises the count to 7 and the next demand uses all 7. No demand was lost. The missing four units were rejected delivery, so the final stock is zero.
]

= When two stores exchange items

A company has 120 costumes split between a stage wardrobe and a workshop. At each weekly exchange, a quarter of the wardrobe goes to the workshop and half the workshop goes back. Take both fractions from the counts *before* exchange. Newly returned costumes wait a week before they can move again.

#plate[
  #image("../art/modeling-transfer.svg", width: 93%, alt: "Two stocks exchange costumes each week. A quarter of the stage stock moves to the workshop and half the workshop stock returns to the stage.")
][The arrows run in opposite directions. Each fraction is measured against its own starting stock.]

For a planning model use fractional amounts as average counts. Write $S_t,W_t$ for the two stocks. What remains on stage is three quarters of its original stock, joined by half of the workshop. The rest remains in the workshop.
$ S_(t+1)=0.75S_t+0.5W_t, $
$ W_(t+1)=0.25S_t+0.5W_t. $
Add the equations. The coefficients of each old stock sum to one. Thus $S_t+W_t=120$ every week, and we can replace $W_t$ by $120-S_t$.

== Find a balance that lasts

#worked[Where the transfers balance][
  Substituting gives $S_(t+1)=0.25S_t+60$. At an *equilibrium* the stock repeats. Set $S=0.25S+60$, so $0.75S=60$ and $S=80$. This leaves 40 in the workshop. Each week the wardrobe sends 20 and receives 20. Steady counts can hide active transfers.
]

#pagebreak()
Begin instead with all 120 on stage. The recurrence gives $120,90,82.5,80.625$. The gap above 80 shrinks fast. Subtract the equilibrium equation from the recurrence.
$ S_(t+1)-80=0.25(S_t-80). $
The deviation keeps a quarter of its previous size, so after $t$ weeks the exact planning value is $80+(S_0-80)(0.25)^t$. The same formula describes an approach from below.

== Stability is a separate question

For a recurrence $x_(t+1)=a x_t+b$ with equilibrium $E$, the deviation multiplies by $a$. For $abs(a)<1$ every starting deviation shrinks toward zero. A negative multiplier changes its sign at every step. For $abs(a)>1$ a small departure grows. Solving for a fixed point tells us where a balance could persist. Studying deviations tells us whether a disturbed system returns.

There are boundary cases. If $a=-1$, the deviation switches signs with no decay. If $a=1$, the rule adds the same $b$ each time. Then either every point is fixed when $b=0$, or there is no equilibrium. Check before dividing by $1-a$.

#practice[
+ Start with 24 costumes on stage. Compute two weekly updates and check the total each time.
+ From 120 on stage, how many weeks are needed for the predicted stage count to come within one costume of equilibrium?
+ Both sides now send three quarters of their stocks each week. Derive the new one-stock recurrence. Describe its equilibrium and the pattern around it.
+ A stage sends a fraction $p$ and a workshop sends a fraction $q$ of their starting stocks. For total $T$ and $p+q>0$, derive the steady stage count and the deviation multiplier. When can the two stocks swap forever?
][
+ The starting workshop has 96. Week one gives $0.25(24)+60=66$ on stage and 54 away. Week two gives 76.5 on stage and 43.5 away. Each pair totals 120.
+ The gap starts at 40. Successive gaps are 10, 2.5 and 0.625. The third week is the first within one.
+ The stage keeps $0.25S$ and receives $0.75(120-S)$, giving $90-0.5S$. Equilibrium solves $1.5S=90$, so it is 60. Deviations reverse and halve every week.
+ The rule is $(1-p-q)S+q T$. Equating it to $S$ gives $q T/(p+q)$. Subtracting the fixed equation leaves the multiplier $1-p-q$. When $p=q=1$, every costume switches sides. Unequal counts then alternate forever.
]

= What happens between readings?

A pump starts at 1 liter per minute. Its rate rises steadily by 1 liter per minute during each minute that follows. The display reads 5 liters per minute at minute four. How much water has moved by then?

An early guess multiplies the final rate by four, giving 20 liters. A second guess uses the initial rate and gives 4 liters. One treats the fastest rate as if it had applied from the start. The other ignores the increase. Both give useful bounds.

#plate[
  #image("../art/modeling-rates-area.svg", width: 94%, alt: "A straight line rises from 1 to 5 liters per minute in four minutes. Four rectangles of width one minute have heights 1, 2, 3 and 4, all below the line except at their left endpoints.")
][Each shaded rectangle uses the rate at the start of a minute. The rising line gives the continuously changing rate.]

== Accumulation as area

A constant rate of $r$ liters per minute acting for $h$ minutes contributes $r h$ liters. On a rate against time graph, that is a rectangle of height $r$ and width $h$. For an increasing rate, rectangles based on the left endpoint miss some of the area. Right endpoints overshoot.

#worked[Two approximations and an exact answer][
  Four left rectangles give $1+2+3+4=10$ liters. Four right ones give $2+3+4+5=14$. Here the graph is exactly straight. The region consists of a rectangle of area $4 times 1$ and a triangle of area $4 times 4/2$, totaling 12 liters. Averaging the two approximations works exactly because each sloping segment divides its error rectangle in half.
]

For a rising curve, use equal steps of width $h$. Subtract the total left sum from the right sum. Every internal reading appears once in each total, leaving $h$ times the final rate minus $h$ times the initial rate. Halving the step halves this gap. This gives a way to control error without knowing the precise area under the curve, provided the rate indeed rises throughout.

== When the rate depends on the stock

Imagine a tank holding 100 liters. Liquid leaves at a rate equal to 0.2 times the *current* number of liters per minute. Freezing the starting rate for a whole minute gives 80 liters remaining. Freeze it for only half a minute and the first outflow is 10 liters. Now the rate is 18 liters per minute, so the second half removes 9. The estimate rises to 81 liters.

For a step of $h$ minutes the update is $V_"next"=V(1-0.2h)$. At $h=6$ this would predict negative water. The abrupt contradiction exposes a time step too long for the approximation. If a different tank actually releases a fixed fraction only at a clock signal, changing the step changes the underlying process. Decide which meaning your update has before refining it.

#practice[
+ A flow increases linearly from 3 to 9 liters per minute over five minutes. Find the exact volume by splitting an area.
+ A steadily increasing rate has readings 2, 3, 7 and 10 at minutes 0, 1, 2 and 3. Bound the total volume without assuming straight segments. What would joining consecutive readings with straight lines give?
+ For the tank starting at 100 liters, use four quarter-minute updates to estimate the amount after one minute. Compare with the two earlier estimates.
+ A monotone rising rate goes from 4 to 10 liters per minute over three minutes. How many equal subintervals ensure the upper and lower rectangle sums differ by at most half a liter?
][
+ The constant base contributes $5 times 3=15$ liters. The rising triangle adds $(5(9-3))/2=15$ more. The total is 30 liters.
+ Left readings give $2+3+7=12$ liters and right readings give $3+7+10=20$ liters. Straight joins split each gap in half, giving $(12+20)/2=16$ liters. Different continuous rises could give other values inside the bounds.
+ The multiplier is $1-0.2(0.25)=0.95$. Four updates give $100(0.95)^4 approx 81.45$ liters. This exceeds 81 and 80 because shorter steps reduce the time during which an old, higher outflow rate is used.
+ For $n$ intervals the width is $3/n$ minutes. The gap is $(3/n)(10-4)=18/n$ liters. Requiring $18/n<=0.5$ gives $n>=36$. Thirty-six intervals suffice.
]

= Averages and busy nights

A minute at a theater desk brings either 4 guests or 12 guests, each with probability one half. A desk team admits up to 8 guests. Starting empty, the average arrival count equals capacity. Does that leave an average line of zero?

For an uncertain quantity with finitely many possible values, its *expected value* is the sum of each value multiplied by its probability. Think about a long series of similar situations in which the relative frequencies approach those probabilities. Dividing the accumulated total by the number of situations gives those same weights.

#plate[
  #table(columns: 4, [Arrivals], [Probability], [Admitted], [Left],
    [4], [$1/2$], [4], [0],
    [12], [$1/2$], [8], [4])
][Apply the capacity rule within each case before taking an average.]

The expected line is $0(1/2)+4(1/2)=2$. Feeding average arrivals into the rule would instead give $max(0,8-8)=0$. Unused capacity on a quiet night cannot serve guests on a different night. The bend in the maximum function matters.

== Extend the model to a second minute

#worked[Four histories][
  Suppose the next minute is independent of the first, so the chances stay one half after either outcome. Label the arrivals low or high. Each ordered pair then has probability $1/2 times 1/2=1/4$.
  #plate[
    #table(columns: 3, [History], [After one], [After two],
      [Low, low], [0], [0],
      [Low, high], [0], [4],
      [High, low], [4], [0],
      [High, high], [4], [8])
  ][The final column includes the line carried from the first minute.]
  The expected final line is $(0+4+0+8)/4=3$. A line remains with probability $2/4=1/2$. An eight-person line occurs with probability $1/4$. The average and the chance of a long line answer different management questions.
]

Suppose a group bus makes a high first minute always followed by a high second minute, while a low start always stays low. Keep the same first-minute probabilities. Both individual minutes still average eight arrivals, yet the expected final line becomes $(0+8)/2=4$. Clustering changes the answer.

== Simulate a long run by hand

For ten independent minutes there are $2^10=1024$ possible histories. A quick way to sample one is to flip a fair coin ten times, writing 4 for tails and 12 for heads. Start at zero and apply the queue update to each entry. Repeat with fresh flips and tally the fraction ending above a chosen threshold. Separate your uncertainty about the arrival rule from the variation between samples of flips. More flips can refine a poor arrival rule's numerical forecast while leaving the rule poor.

#practice[
+ One empty line faces arrivals 3, 8 and 13 with probabilities $1/4,1/2,1/4$ and capacity 8. Find the expected arrivals, admissions and remaining line.
+ In the two-minute independent example, compute the expected largest minute-end line during the two minutes.
+ Force low to follow high and high to follow low. Start with equal chances for the first minute. Find the expected final line. Compare with the clustered case.
+ Two plans have equal expected remaining lines. Plan A always leaves 3 guests. Plan B leaves zero with probability $3/4$ and 12 otherwise. Recommend a plan if the manager cares about any delay, then if the concern is a line exceeding 6.
][
+ The weighted arrival total is $3/4+4+13/4=8$. Admissions are 3, 8 and 8 in the three cases, averaging $3/4+4+2=6.75$. The remaining line is 5 only in the last case, averaging 1.25. The two outputs add to eight.
+ The maxima along the four histories are 0, 4, 4 and 8. Their average is 4. In particular, high then low has a temporary peak even though the final line clears.
+ Low then high ends at 4. High then low ends at zero. With equal chances the average is 2, half the clustered result of 4.
+ B leaves a line only one quarter of the time, while A always does. For a threshold of six, A never exceeds it and B exceeds it one quarter of the time. Both means equal 3, so the preferred plan depends on the consequence of a long line.
]

= How fragile is a recommendation?

You have exactly 30 minutes to place 240 programs on seats. One person can place 4 programs per minute. If two people work independently and never impede each other, two finish exactly at the deadline. Is that a comfortable recommendation?

Write $T=N/(d r)$, where $N$ is the program count, $d$ the number of workers and $r$ the number delivered per worker per minute. *Sensitivity* describes how much a change to an input changes an output. When the output is close to a decision threshold, even a small change may matter.

== Change one assumption

Raise $N$ by 10 percent with $d$ and $r$ fixed. The time rises by 10 percent. Now restore $N$ and reduce $r$ by 10 percent. Time becomes $T/0.9$, an increase of about 11.1 percent. Dividing by a smaller number gives an asymmetric response. If instead both $N$ and $r$ rise by 10 percent, the two factors cancel exactly.

#plate[
  #table(columns: 4, [Programs], [Rate], [Workers], [Minutes],
    [240], [4.0], [2], [30.00],
    [264], [4.0], [2], [33.00],
    [240], [3.6], [2], [33.33],
    [264], [3.6], [2], [36.67])
][Compare one change at a time, then the combination. Times are rounded after division.]

== Find a bound without a probability

#worked[Plan for a range][
  Suppose $220<=N<=264$ and $3.6<=r<=4.5$ with combinations allowed. A larger $N$ only increases time and a larger $r$ only decreases it. For any fixed crew, the worst corner is $N=264,r=3.6$. The condition
  $ 264/(3.6d)<=30 $
  gives $d>=264/108 approx 2.44$. Choose three people since workers are whole. Their longest time within the range is about 24.44 minutes.
]

#pagebreak()
A plan that meets the target throughout the stated uncertainty set is *robust* for that set. It may spend more than a plan designed for typical conditions. If a larger crew gets in the way, observe the combined rate of a team instead of scaling a solo measurement by $d$.

== What should you measure next?

Suppose you know $N=240$ and hope two workers will suffice. Rearranging the deadline gives $r>=4$. A test establishing a dependable lower bound above four would settle the question for your chosen conditions. Measuring the room length more precisely will not help if setup time and walking distance are already included in the measured rate. Sensitivity guides where an extra observation is valuable.

One caution about corners matters. When the output can both rise and fall as an input increases, checking endpoints can miss the worst case. For example $x(10-x)=25-(x-5)^2$ reaches 25 inside $[0,10]$ despite vanishing at both ends.

#practice[
+ For fixed crew size, both program count and personal rate fall by 20 percent. By what factor does the time change?
+ With 3 workers and $r=3.6$, how many programs can be placed in 25 minutes? How many if opening the boxes consumes two of those minutes before anyone starts? Treat team output as continuous, then round down.
+ A task time is $T=5+N/(d r)$. Let $N$ range from 180 to 210 and $r$ from 2 to 3. Find the smallest whole crew that always finishes within 30 minutes.
+ A device error in arbitrary units is $E(x)=9-(x-2)^2$ for $0<=x<=4$. A designer checks only 0 and 4 against a limit of 6. Decide whether the design passes throughout the range and locate the failures.
][
+ The factor is $0.8/0.8=1$. Under the stated rule the required time stays the same.
+ The team rate is $3(3.6)=10.8$. Over 25 minutes that gives 270. With 23 productive minutes the result is 248.4, so 248 whole programs fit in the continuous approximation.
+ The longest time uses $N=210,r=2$. Requiring $5+210/(2d)<=30$ yields $d>=4.2$. Five workers suffice and four fail in that corner.
+ Both endpoints give 5, yet $E(2)=9$. Failures occur when $(x-2)^2<3$, so $2-sqrt(3)<x<2+sqrt(3)$. The worst case lies between the tested endpoints.
]

= Correcting a moving state

A spotlight in a simulation should center on a mark at position 100. The slider begins at 20. A controller checks its location once per second and moves by a chosen fraction of the gap. A small correction feels slow. A large one can send the spot bouncing across the mark.

Let the target be $R$, the measured position $x_t$ and the multiplier $k$, called the *gain*. At first suppose measurement is exact and the commanded change is applied immediately.
$ x_(t+1)=x_t+k(R-x_t). $
The rule uses the current output to choose the next input. This is *feedback*. A prewritten sequence of moves with no position checks would be an open-loop plan.

#plate[
  #image("../art/modeling-feedback.svg", width: 95%, alt: "Both positions start at 20 with target 100. The first moves to 60 then 80. The second overshoots to 148 then drops to 71.2. Both draw closer to 100 at each step.")
][Starting equally far below the target, a gain of 0.5 approaches from one side. A gain of 1.6 crosses the target repeatedly.]

== Prove the settling condition

#worked[Follow the error][
  Define $e_t=R-x_t$. Subtract the update from $R$ to obtain $e_(t+1)=(1-k)e_t$. Repeating gives $e_t=(1-k)^t e_0$. Every initial error fades if and only if $abs(1-k)<1$, or $0<k<2$. At $k=1$ the controller reaches the mark in one step. At $k=2$ the error flips sign without shrinking. At $k=0$ the spot never moves.
]

With $R=100,x_0=20,k=0.5$ the positions are $20,60,80,90,95$. At $k=1.6$ they begin $20,148,71.2,117.28$. A stable response can still cross an unacceptable limit during its approach. In a scene with a narrow screen, test the whole sequence.

== When disturbances persist

Suppose a steady drift pushes the spot 3 units right each second after the correction. The new update adds 3 at the end, so the error becomes $(1-k)e_t-3$. At steady state $e=(1-k)e-3$, giving $e=-3/k$ for nonzero gain. Even a stable controller settles off target if the disturbance continues. A known constant drift can be canceled by subtracting 3 from each command.

A delay changes the state you need to track. With a one-step delay the controller acts on the previous gap, so $x_(t+1)=x_t+k(R-x_(t-1))$. Knowing $x_t$ alone no longer determines the next position. Supply a starting history and rerun the stability checks. The immediate correction proof used the same gap in both terms.

#practice[
+ With $R=60,x_0=0$ and $k=0.75$, find the first three updated positions. When is the error first less than one unit?
+ Find the response type for $k=0.2,1,1.9,2.1$ by examining the multiplier.
+ With gain $0.5$ and a drift of 3 units after each correction, at what position does the spot settle if the target is 100? Verify by one update.
+ Use the delayed rule with $x_(-1)=x_0=0$, target 10 and gain 1. Generate six further values. Compare with immediate correction and explain whether this sequence settles.
][
+ The error keeps a quarter each step. Starting at 60 it becomes 15, 3.75 and 0.9375. The positions are 45, 56.25 and 59.0625. Step three is the first inside one unit.
+ The multipliers are $0.8,0,-0.9,-1.1$. These give gradual approach, one-step arrival, alternating decay and alternating growth, respectively, for a nonzero initial error.
+ The steady error is $-3/0.5=-6$, so the spot settles at 106. The update $106+0.5(100-106)+3=106$ checks the balance. The multiplier $0.5$ damps deviations.
+ The delayed values are $10,20,20,10,0,0$. The pair of consecutive zeros repeats the starting pair, so the whole motion cycles. Immediate correction reaches 10 in one step and stays there. A stale measurement prompts one extra full correction.
]

= Compare reasonable plans

A scheduling team prepares five trial plans. Each uses some number of desk shifts, a desk staffed for one time block. Each predicts a peak line, the largest count waiting at a block end. Both quantities cost something. The scheduler wants fewer shifts, while the visitors want a shorter line.

#plate[
  #image("../art/modeling-tradeoff.svg", width: 93%, alt: "The horizontal coordinate counts desk shifts and the vertical coordinate measures peak queue size. Among plans using nine shifts, C has a shorter line than D. The smallest peak uses ten shifts.")
][A uses 7 shifts and peaks at 30. B gives (8, 18), C gives (9, 12), D gives (9, 22) and E gives (10, 8).]

== Eliminate a weak option

Plan D uses nine shifts and leaves a peak line of 22. For the same expense C reduces the peak to 12. B improves both figures. We say B *dominates* D because it performs at least as well on each criterion and strictly better on at least one. Discard D if these are the only criteria. Suppose D happens to keep trained staff at both entrances while others leave one unattended. That introduces a third criterion requiring new evidence.

The remaining points form the *Pareto frontier* of the five plans. At each of these points, improving one objective among the offered choices requires worsening the other. Calling a plan efficient in this sense leaves room to disagree about which efficient plan to choose.

#worked[Two ways to choose][
  A hard requirement of at most 15 waiting leaves C and E. Among them C uses fewer shifts. A different rule assigns 8 penalty points per shift and 1 per person at the peak. For A, B, C and E the scores to minimize are
  $ 86, quad 82, quad 84, quad 88. $
  B wins under that score, even though it fails the hard requirement. If 15 is a firm limit, first filter by feasibility and then score the survivors.
]

== Test the value judgment

Let the penalty per shift be $w>=0$ and the peak penalty remain one per person. Comparing B and C means comparing $8w+18$ with $9w+12$. B has the smaller score when $w>6$. At $w=6$ the extra shift exactly compensates for the six-person drop. A recommendation that switches near the chosen weight deserves a report of the switch point.

A peak count also hides duration. A line of ten persisting for four blocks gives 40 person-blocks of end-of-block waiting. A line of fifteen at a single block end and zero at three others gives 15. Neither score records the line inside each block. If the concern is individual waiting time, collect arrival and admission times, then compare the waits of individual guests.

#practice[
+ A sixth plan F gives 8 shifts and a peak of 16. Which earlier plans does it dominate? List the remaining efficient plans.
+ For the original plans, impose a peak limit of 10. Which feasible choice uses fewest shifts? What happens at a peak limit of 7?
+ Using the original plans and the score $w$ per shift plus peak, determine the entire range of $w>=0$ for which C is among the winners.
+ Two lines have block-end counts $(2,2,2,2)$ and $(0,6,0,0)$. Compare their peaks and total person-blocks. Give one limitation of the totals.
][
+ F ties B in shifts and improves its peak, and it improves both figures of D. It cannot improve the lower cost of A or the smaller peaks of C and E. The frontier becomes A, F, C and E.
+ Only E has a peak at most 10, so the minimum feasible count is 10 shifts. No offered plan reaches 7. The team would need new options or a revised requirement.
+ C beats or ties B when $9w+12<=8w+18$, so $w<=6$. Against E the condition is $9w+12<=10w+8$, so $w>=4$. Against A it is $2w<=18$, automatic in that interval. D is dominated. Thus C wins or ties for $4<=w<=6$.
+ The first peak is 2 and the sum is 8. The second peak is 6 and the sum is 6. The first wins by peak, the second by total. The counts leave the within-block waiting times unknown and may count the same guest at several ends.
]

= Design the opening-night schedule

Return to the 240 guests. Instead of asking how many desks stay open for the full 20 minutes, decide how many should be staffed in each of four five-minute blocks. You can move staff at a block boundary with no setup penalty. At most four desks fit. The task is to minimize the sum of the four desk counts.

Two possible arrival patterns matter. In the late pattern a group of 20 moves from block three to block four. In both patterns guests arrive at the start of their assigned block. Each staffed desk can admit 6 guests per minute, or 30 in a block.

#plate[
  #image("../art/modeling-blocks.svg", width: 96%, alt: "Both sets of bars start at 20 and 40 arrivals in the first two time blocks. The last two bars show 100 then 80 for the usual pattern, 80 then 100 for late arrivals.")
][Usual arrivals are 20, 40, 100, 80. Late arrivals are 20, 40, 80, 100. The total stays at 240.]

The manager requires at most 20 waiting at the *end* of every block and zero at the end of the fourth. One schedule must satisfy both patterns. Start with an empty line. Try your own schedule before reading on. Record its cost in desk shifts and keep the two queue histories separate.

== Use a lower bound to guide the search

The total demand requires at least $240/30=8$ desk shifts. Could eight suffice? If at least one desk opens in block one, at least ten places go unused there. Eight shifts would then serve at most 230 guests. But the requirement permits waiting exactly 20 at the first block end. We have to check whether closing all desks initially can recover those places later.

#pagebreak()
#worked[Eight shifts with a delayed opening][
  Try $(0,2,3,3)$ under the usual pattern. The closing lines are $20,0,10,0$. Under the late pattern they are $20,0,0,10$. The last block alone brings 100 guests in that case, forcing four desks there. This leaves four shifts to cover the first three blocks of any eight-shift plan.

  Under the usual pattern 160 people arrive by the end of block three. Four shifts admit at most 120, leaving at least 40. This exceeds 20, regardless of when those shifts occur. Thus every robust schedule needs at least five shifts through block three plus four more in the final block.
]

The proof used a prefix of one scenario and the last block of another. This works because decisions are fixed in advance for both. If the desk count could change after learning which pattern occurred, each pattern could use a different arrangement. The bound would need to be reconsidered.

== Exhibit a schedule that meets the bound

#plate[
  #table(columns: 5, [Block], [1], [2], [3], [4],
    [Desks], [1], [1], [3], [4],
    [Capacity], [30], [30], [90], [120],
    [Usual line], [0], [10], [20], [0],
    [Late line], [0], [10], [0], [0])
][Read one line across at a time. Each next count is the larger of zero and the old line plus arrivals minus capacity.]

Check the tight step for the usual pattern. Ten guests enter block three still waiting. Add 100 and admit 90 to leave 20. In the late pattern the same step starts with ten and adds only 80, leaving zero. Both final lines clear. The cost $1+1+3+4=9$ meets the lower bound exactly. This proves optimality for the stated goal.

#pagebreak()
== Test the boundary of the claim

The schedule meets a block-end condition. In the usual pattern, 110 guests need attention immediately after the third block's arrivals. A manager who meant that no more than 20 people could be physically present in the lobby would need a different model and perhaps timed arrivals outside the lobby.

Before a live trial, use a smaller rehearsal. Record counts just before each block, the arrival times within each block, how many desks actually open and the number admitted. Check conservation for both the lobby and any separate waiting area. Track whether moving a staff member interrupts service. A discrepancy concentrated at staffing changes suggests adding a setup cost. Repeat on a new rehearsal to check the revision.

#practice[
+ Verify the complete schedule by calculating actual admissions in each block for both patterns. Identify every block with unused capacity and check total admissions.
+ If staffing has to remain constant for all four blocks, find the smallest feasible desk count. How many desk shifts does flexible staffing save?
+ Suppose arrivals still occur in the two stated patterns but every desk can admit only 25 guests per block. Find a robust schedule with the fewest shifts. Prove that no cheaper one works.
+ With the original rate, a supervisor learns the arrival pattern before choosing the schedule. Can either pattern alone be handled with eight shifts under the stated closing-line limits? Allow zero desks at the start and justify both answers.
+ A rehearsal follows the usual pattern and the nine-shift plan. The closing lines recorded are $0,10,26,0$. Infer admissions from the counts. Identify the first failed prediction and give two facts worth checking before changing the model.
][
+ Under the usual pattern admit $20,30,90,100$. The unused counts are $10,0,0,20$. Under the late pattern admit $20,30,90,100$ as well. The arrivals change when guests wait, but these admissions still sum to 240. Total spare capacity is $270-240=30$.
+ The late final block alone needs four desks to serve 100 new arrivals. Four everywhere clear every block for both patterns. That uses 16 shifts. Flexibility saves $16-9=7$.
+ Ten shifts are necessary since $9 times 25=225<240$. Try $(1,1,4,4)$. Usual closing lines are $0,15,15,0$, and late lines are $0,15,0,0$. All counts meet the conditions. Ten shifts are therefore sufficient as well.
+ For the usual pattern $(0,2,3,3)$ works as shown. For the late pattern, four shifts must remain for block four. Through block three 140 have arrived, so four earlier shifts must serve all 120 available places to leave just 20 waiting. Try $(0,2,2,4)$. Closing lines are $20,0,20,0$. Both patterns separately can use eight. The better information saves one shift in this model.
+ Actual admissions equal the entering line plus arrivals minus the ending line. These give $20,30,84,106$. The third block first misses its prediction by admitting 6 fewer than 90. Check whether a desk opened late and whether some of the 100 guests arrived near the end of the block. Either could leave early capacity unused. The final block could admit the extra 6 because its capacity was 120.
]
