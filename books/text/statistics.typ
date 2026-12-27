#import "../press.typ": *
#show: course.with("statistics", 12, 15, [The line at a school print desk looks shorter. Are students getting served any faster?])
#start[You can order numbers, read a scale, work with fractions and percentages, and square a number. A calculator will help with square roots.][You will design a fair comparison, draw and read graphs, describe variation, and use a small experiment to advise a print desk.]

= What will one row mean?

At noon a student counts four people in line at a print desk. Ten minutes later the count is two. “The wait has been cut in half,” she says. Try to invent two stories that fit the counts but give very different waits.

Perhaps a volunteer opened another counter and served the first four quickly. Perhaps two people left after standing there for ten minutes and the other two are still waiting. The number in line answers a different question from the time a visitor spends there.

The print desk and its records in this book are fictional. You can try the methods with a paper queue and a friend who pretends to run the desk.

== Choose an observation

Ask “How many minutes do students wait for service during lunch this week?” Decide whether a second visit from the same student counts again. Here it does. Our *observational unit* is one visit. Each row records a visit. Each column records a *variable*, a feature that can change from visit to visit.

#plate[
  #table(columns: 5,
    [Visit], [Task], [Joins], [Served], [Wait],
    [A], [Copy], [12:03], [12:03], [0],
    [B], [Print], [12:04], [12:06], [2],
    [C], [Print], [12:04], [12:08], [4],
    [D], [Copy], [12:09], [Left], [—],
    [E], [Bind], [12:11], [12:15], [4])
][Times come from one clock. A dash means no service began. The visit letter lets us check the original row.]

*Task* is categorical. Its values name groups. *Wait* is quantitative. It tells how much time passed. A visit number could be written with digits and still be a label. Averaging a list of identification numbers would tell us little about the queue.

== Make the endpoints precise

Start the clock when the visitor joins the line. Stop when a staff member begins helping that visitor. Use whole minutes from the displayed times. This records zero for service within the same clock minute, even when a few seconds passed. To study very short waits, record seconds.

#worked[Where did visit D go?][
  Four visits reached service. Their recorded waits total $0+2+4+4=10$ minutes, or $10/4=2.5$ minutes per served visit. One of the five visitors left before service.

  Entering zero for D would give $10/5=2$ and count an abandoned visit as immediate service. Report the four completed waits and the one departure separately. If departures matter, record when each person left as well.
]

#practice[
+ In the table, find the fraction of all visits that were for printing. Find the fraction of served visits that waited at least four recorded minutes.
+ A volunteer records one row per sheet printed. What happens to the influence of a visitor who prints 60 sheets compared with someone printing one? Which unit fits a question about visitors' waits?
+ A row reads “joined 12:18, served 12:13.” What check would you make before using the row? What would you record if you cannot resolve it?
+ Design a record for the question “Which lunch break has the most unfinished visits at the final bell?” Define unfinished and specify one row and at least two columns.
][
+ B and C were for printing, giving $2/5$. Of the four served visits, C and E waited at least four minutes, giving $2/4=1/2$.
+ The large job would appear 60 times as often, weighting its wait 60 times as heavily. Record each visit once for a question about waiting per visit. A separate column can hold sheet count.
+ The times imply a negative wait. Check the original time record and whether the two columns were switched. If the error stays unresolved, mark the wait missing and keep a note of the conflict.
+ One design uses a row per lunch break. Record the date, total arrivals, and number of visitors still waiting or being served at the bell. Count early departures separately. The largest unfinished count answers the question under this definition.
]

= Whose voices count?

The school is considering a later closing time. The desk serves a school of 100 students, 80 with early lunch and 20 with late lunch. Whom would you ask? A survey of everyone in the line at closing time might be easy to run. It would miss students who have already left, including anyone who gave up because the desk closes too early.

The *population* is the whole group we want to describe. A *census* attempts to reach everyone in it. A *sample* is the part selected for study. A list used to make the selections is the *sampling frame*. Here the full student roster is a better frame than the list of recent customers.

== Give chance a job

For a *simple random sample* of 20, put one identical folded slip per student into a box. Mix thoroughly and draw 20 without replacement. Every group of 20 should have the same chance. Invite the selected students even if some of them have never visited the desk.

Another plan is to sample separately within lunch groups. These groups are called *strata*. Survey 20 early students chosen uniformly and all 20 late students. This gives a clear look at the smaller group. It also changes how we combine answers.

#plate[
  #image("../art/statistics-frame.svg", width: 97%, alt: "From early lunch, 20 of 80 pupils are interviewed. From late lunch, all 20 are interviewed. The weights are four and one.")
][Each dot stands for five students. Twenty early interviews represent 80 students, while 20 late interviews represent just 20.]

#worked[Rebuild the school][
  Suppose all selected students respond. Eight early students and sixteen late students favor later closing. In the interviews, $(8+16)/40=60%$ support it.

  Each early response represents $80/20=4$ students. Each late response represents one. Estimate $8 times 4+16 times 1=48$ supporters in the whole school, or $48%$. The school estimate gives the early group its actual share of the population.
]

== Can a large survey still go wrong?

*Bias* is a tendency of a method to miss the target systematically. A poll posted beside the printer may favor regular users. Taking more replies from that same doorway could preserve the bias. Even a random selection can be spoiled by *nonresponse* if the students who decline have different views.

Try a neutral question. “Should the desk close at 1:10 or 1:20?” gives both options. “Would you welcome ten valuable extra minutes?” nudges the answer. Keep the wording and the available information the same for everyone.

#practice[
+ What population does a list of last month's paying customers cover? Name a group it misses if the target is the whole school.
+ Under the separate lunch plan, suppose 12 early and 10 late respondents favor a new printer. Estimate the school percentage and compare it with the interview percentage.
+ A student numbers the roster 00 to 99. Each draw picks a pair uniformly and independently. The pairs begin 41, 07, 41, 00, 62. Select four different students. Explain the repeat rule.
+ Of 40 randomly invited students, 30 respond and 21 favor later closing. Find the smallest and largest possible support fractions among the 40 invitees. Explain what is still uncertain.
][
+ It covers customers who paid last month. It misses students who used a free service only, new students, and anyone who stayed away.
+ Use four students per early interview and one per late interview. The estimate is $(12 times 4+10)/100=58%$. The interviews alone give $22/40=55%$. The larger early group had stronger support.
+ Take 41, 07, 00, and 62. Skip the second 41 to avoid selecting someone twice. Among all still eligible labels the next accepted pair remains equally likely.
+ With no further supporters the fraction is $21/40=52.5%$. With all ten supporting, it is $31/40=77.5%$. The missing answers and the views of students outside the sample are both unknown.
]

= Counting categories fairly

The desk receives 18 color requests in the morning and 12 at lunch. The morning needs more color jobs handled. Does it also have the greater *share* of visits asking for color?

#plate[
  #table(columns: 4,
    [Period], [Color], [Plain], [All visits],
    [Morning], [18], [42], [60],
    [Lunch], [12], [18], [30],
    [Total], [30], [60], [90])
][Each visit is classified by whether it includes any color printing. A mixed job goes in the Color column only.]

== Start with the denominator

The number in a category is its *frequency*. Divide by the size of the group under discussion to get the *relative frequency*. Among morning visits the color share is $18/60=30%$. At lunch it is $12/30=40%$. The period with fewer requests has the larger share.

#plate[
  #image("../art/statistics-bars.svg", width: 100%, alt: "Morning leads in color jobs, 18 to 12. Lunch leads in the proportion of visits requesting color, 40% to 30%.")
][The left bars compare workload in jobs. The right bars compare the chance of seeing a color request on a visit chosen at random within each period.]

The question “Among color requests, what fraction came in the morning?” turns the table sideways. Keep the Color column. Now the answer is $18/30=60%$. Saying “60%” without naming the group invites a wrong reading.

== Choose a scale a reader can trust

In a bar chart the length represents the number. Start the bars at zero, make them equally thick, and leave gaps between categories. Use one scale for all bars making the same comparison. Label a separate chart if you change units.

#worked[An eye-catching crop][
  Suppose the right chart starts at 25%. The visible lengths would be 5 and 15 percentage points. Lunch would look three times as large. Measured from zero, the ratio is $40/30=4/3$.

  The increase from 30% to 40% is *10 percentage points*. Measured relative to the starting value, it is $10/30=1/3$, about a 33% increase. Choose the description your reader needs.
]

== Combine the groups

For a visit chosen across the entire day, use all 30 color visits among all 90, giving $1/3$. The simple mean of the two percentages would be 35%. That calculation assigns half the visits to each period. The desk actually sees twice as many morning visits as lunch visits.

#practice[
+ What fraction of lunch visits are plain? What fraction of plain visits come at lunch?
+ The afternoon brings 15 color requests among 50 visits. Which period leads by count? Which leads by share? Find the color share for all three periods together.
+ “The share rose from 4% to 6%, a rise of 2%.” Rewrite this statement two ways so each change is unambiguous.
+ A survey lets students choose several reasons for using the desk. Its bars read 70% for speed, 45% for quality, and 25% for price. Is there necessarily an error? Would slices of a single pie work?
][
+ Among lunch visits the plain share is $18/30=60%$. Among all plain visits the lunch share is $18/60=30%$. The common count is divided by a different total.
+ Morning leads by count with 18. Afternoon has $15/50=30%$, so lunch still leads by share at 40%. The three periods together give $45/140=9/28$, about $32.1%$.
+ The share rose by 2 percentage points. Equivalently it increased by $(6-4)/4=50%$ of its starting value.
+ One person can appear in several bars. The percentages may sum to more than 100%. A pie would require each slice to represent a separate part of one whole. Labeled bars with the multiple-choice rule stated fit this survey.
]

= The shape of a queue

Two days each produced 15 completed waits. For day A the recorded minutes, in order of arrival, were

#align(center)[$2, 0, 3, 1, 6, 2, 9, 4, 3, 1, 16, 4, 8, 2, 5.$]

Before you calculate a summary, try to spot a busy stretch and an unusually long wait. Which of those features survives if you rearrange the numbers from smallest to largest?

#plate[
  #image("../art/statistics-dots.svg", width: 100%, alt: "Each stack counts visits. Day A has waits from zero to 16. Day B stacks at 1 through 7 minutes contain 2, 4, 2, 3, 2, 1 and 1 visits.")
][One dot represents one visit. Stacked dots show equal recorded waits. Both number lines use the same scale.]

== Read a distribution

A *distribution* tells which values occurred and how often. The dot plots preserve all the values while giving up arrival order. On day A, most waits fall near the left, with a few much larger values extending to the right. We call this shape *right-skewed*. On day B, the waits are more tightly grouped.

#worked[How often does a promise fail?][
  The desk hopes to begin service within five minutes, including exactly five. On day A the dots beyond 5 are at 6, 8, 9, and 16. Four of 15 waits missed the target. On day B only the 6 and 7 missed, giving $2/15$.

  Day B has half as many misses. With only one day of each kind we still need a plan to find out whether the difference lasts.
]

== Group many values

A *histogram* groups quantitative observations into intervals called bins. For day A, make the first bin $0 <= x < 2$, the next $2 <= x < 4$, and so on. The lower endpoint goes in and the upper endpoint goes into the next bin. This gives every wait a single home.

#plate[
  #image("../art/statistics-hist.svg", width: 98%, alt: "From left to right, the bin edges are 0, 2, 4, 6, 10 and 18 minutes. Counts are 3, 5, 3, 3 and 1.")
][Numbers above the bars are counts. The last two bins are wider. Each rectangle's area gives the number of visits in that interval.]

When widths differ, set the height to count divided by width. This *frequency density* makes the area equal to the count. The bin from 6 up to 10 contains 6, 8, and 9. Its width is 4 and height $3/4$. The first bin holds three visits too. Its width is 2, so it stands twice as tall.

#practice[
+ Recover day B's sorted list from the dot plot. How many waits lasted exactly two minutes? How many lasted less than two?
+ Find the count and height of the day A bin from 2 up to 4. Which bin holds a wait of 4?
+ Replace the last two day A bins by one from 6 up to 18. Find its height. Name a detail about 16 that this new histogram hides.
+ Reorder day A's waits so that every wait over five minutes occurs at the end. Which graphs above change? What graph would help you see the change?
][
+ The list is $1,1,2,2,2,2,3,3,4,4,4,5,5,6,7$. Four waits equal two minutes and two waits fall below two.
+ Three 2s and two 3s make five visits. The height is $5/2=2.5$. A 4 goes in the bin from 4 up to 6.
+ Four visits fall in the new width of 12 minutes, giving height $4/12=1/3$. The graph hides the gap between the wait of 9 and the isolated wait of 16. It also hides the exact maximum.
+ Move 6, 9, 16, and 8 after all the shorter waits. Neither the dot plot nor the histogram changes. Plot wait against arrival position to see the long waits grouped at the end.
]

= Which number is typical?

A volunteer describes five waits as “about two minutes.” The desk manager allows four minutes per visitor when estimating the total time visitors spend waiting. Can both be reading the same list?

#plate[
  #image("../art/statistics-balance.svg", width: 99%, alt: "Waits of 1, 2, 2 and 3 balance a wait of 12 at 4 minutes. The distances total 8 on each side.")
][The five waits are 1, 2, 2, 3, and 12 minutes. The middle dot by rank sits at 2. The whole collection balances at 4.]

== Three centers

The *mode* is a most frequent value. Here two minutes occurs twice and every other value occurs once. A list can have several modes. You can even find a mode for categories such as printer names.

The *median* splits a sorted list in the middle. With five values, read the third. With six, average the third and fourth. At least half the observations are at or below the median and at least half are at or above it. Here the median is 2.

The *arithmetic mean* shares the total evenly. We write $overline(x)$, read “x bar,” for the mean of a sample. Here
$ overline(x)=(1+2+2+3+12)/5=4. $
Add the gaps below 4 in the picture. They total $3+2+2+1=8$, exactly the gap above 4. This balance always holds. Subtracting the mean once per observation removes the entire total.

#worked[Change one visitor's experience][
  If the longest wait grows from 12 to 32, the total grows by 20. The mean rises by $20/5=4$ to 8 minutes. The middle wait stays at 2. So does the mode.

  For a visitor asking about a middle experience, quote the median and mention the long wait. For the total burden on all five visitors, multiply the mean by five. Using five times the median would miss most of the waiting in the changed list.
]

== Back to day A

In increasing order the fifteen waits were

#align(center)[$0,1,1,2,2,2,3,3,4,4,5,6,8,9,16.$]

The total is 66 minutes, giving a mean of $66/15=4.4$. The eighth wait is 3, the median. The most frequent wait is 2. This order of the three centers fits the long right tail here. To describe the shape of a new list, check its graph.

#practice[
+ Find the mean, median, and mode of $8,2,3,8,4,5$. Show the sorting step.
+ Ten visits average 3 minutes and five visits average 9 minutes. Find the combined mean. Why might 6 look tempting?
+ Six waits average 7 minutes. Five are $4,5,6,8,9$. Find the missing wait and the median of all six.
+ Invent two lists of five nonnegative waits with mean 4. Give one list median 1 and the other median 6. Explain your method.
][
+ Sorted, the waits are $2,3,4,5,8,8$. The total is 30, giving mean 5. The middle pair averages $(4+5)/2=4.5$. The mode is 8.
+ The two totals are 30 and 45 minutes. Share 75 across 15 visits to get 5. Averaging 3 and 9 gives 6, which weights the two groups equally despite their different sizes.
+ The full total is $6 times 7=42$. The five known waits sum to 32, leaving 10. The middle pair in the sorted list is 6 and 8, giving median 7.
+ Both lists need total 20. Fix the third position first. For $1,1,1,8,9$ the middle is 1 and the two largest values supply 17. For $0,1,6,6,7$ the middle is 6 and the three largest supply 19.
]

= Inside the box

Both days have median waits of three minutes. Which would you choose to avoid a long delay?

== Split the halves again

For day A, keep the median separate and split the other values into two equal groups.

#plate[
  #table(columns: 3,
    [Lower seven], [Middle], [Upper seven],
    [$0,1,1,bold(2),2,2,3$], [$3$], [$4,4,5,bold(6),8,9,16$])
][Find the median of each group of seven. Each bold entry is fourth in its own group.]

The medians of the lower and upper halves are the *first quartile* $Q_1=2$ and *third quartile* $Q_3=6$. For odd lengths we leave out the middle observation. For even lengths, cut between the two middle observations. State your rule because quartile conventions vary.

The *range* is maximum minus minimum, $16-0=16$. The *interquartile range*, or IQR, is $Q_3-Q_1=4$ minutes. With ties, more than half the observations may lie inside this middle interval.

#plate[
  #image("../art/statistics-box.svg", width: 100%, alt: "Day A whiskers at 0 and 9, box from 2 to 6, median 3 and separate point 16. Day B whiskers at 1 and 7, box from 2 to 5, median 3.")
][The box spans the quartiles. Its inner line marks the median. Thin whiskers and the separate circle show the tails.]

#worked[How far do the whiskers reach?][
  A common drawing rule sets a lower fence $1.5$ IQRs below $Q_1$ and an upper fence $1.5$ IQRs above $Q_3$. For day A they are $2-1.5(4)=-4$ and $6+1.5(4)=12$.

  The smallest and largest observations on or between the fences are 0 and 9. Draw whiskers to those observed waits. Mark 16 separately as a potential *outlier*, a value unusually far from the middle under this rule. The upper whisker ends at 9 even though the fence is at 12.
]

== What happened at 16?

Check the time record. A transposed digit calls for correction. A real delay caused by a jam belongs in a report about actual waiting. A manager could show a second summary for normal operation and state exactly which visits it excludes.

A box plot is compact enough to compare many groups on the same scale. It hides the number of visits and much of the shape. If a gap or a second cluster matters, show the dots too.

#practice[
+ Read day B's quartiles and whisker ends from the plot. Find its IQR. Which day has the narrower middle interval?
+ Use our convention to draw a box plot for $1,2,3,4,6,6,7,11$. Check both fences.
+ Change day A's largest wait from 16 to 26. What happens to the range, IQR, upper whisker, and mean?
+ Can two lists have identical box plots yet different modes? Use these lists or build your own. Compare $0,1,2,2,3,4,5,6,7$ with $0,1,2,3,3,4,5,6,7$.
][
+ Day B has $Q_1=2$, median 3, and $Q_3=5$. Its whiskers end at 1 and 7. Its IQR of 3 is less than day A's 4.
+ The lower half has middle pair 2 and 3. The upper half has 6 and 7. Thus $Q_1=2.5$, median 5, $Q_3=6.5$, and IQR 4. Both endpoints 1 and 11 fall between $-3.5$ and $12.5$, so both get whiskers.
+ The range rises from 16 to 26. The quartiles stay fixed, so the IQR stays 4 and the upper whisker stays at 9. The mean grows by $10/15$ to $76/15$ minutes, about 5.07.
+ Both have quartiles 1.5 and 5.5, median 3, and whiskers at 0 and 7. In the first list 2 occurs twice. In the second, 3 occurs twice. The repeated position inside a half can move without shifting the box.
]

= How far from the mean?

A quiet desk records waits of $3,4,4,5$ minutes. Another records $1,3,5,7$. Both means are 4. If your friend predicts four minutes for every visit, which desk gives the smaller typical error?

== Measure all the gaps

A *deviation* is a value minus the mean. The second desk gives this table. A negative sign marks a shorter wait than the mean.

#plate[
  #table(columns: 4,
    [Wait], [Deviation], [Distance], [Square],
    [1], [$-3$], [3], [9],
    [3], [$-1$], [1], [1],
    [5], [$+1$], [1], [1],
    [7], [$+3$], [3], [9],
    [Total], [0], [8], [20])
][The signed gaps cancel. The two right columns give different ways to measure the size of the errors.]

Average the distances to get the *mean absolute deviation about the mean*, here $8/4=2$ minutes. This answers a question about the average size of a miss. Squaring instead charges nine units for a miss of 3 minutes and one for a miss of 1 minute. Large errors gain extra influence.

#worked[Square, average, take a root][
  Treat these four visits as the entire population of interest. Average the squared deviations to find the *population variance*, $20/4=5$ square minutes. Take the square root to return to minutes. The *population standard deviation* is $sqrt(5) approx 2.24$ minutes.

  At the quiet desk the deviations are $-1,0,0,1$. The mean absolute deviation is $2/4=0.5$ minute. The standard deviation is $sqrt(2/4) approx 0.71$ minute. Both measures favor the quiet desk.
]

== Why might a calculator offer two answers?

For a full list of $n$ values, dividing the sum of squared deviations by $n$ describes that list. When using an independent random sample of size $n >= 2$ to estimate the variance of a larger distribution, we usually divide by $n-1$ instead. This gives the *sample variance* $s^2$. Its square root is the *sample standard deviation* $s$.

Why adjust? We chose the sample's own mean to fit these very observations. That can only reduce the sum of squared deviations compared with using a fixed population mean. Also, once all but one deviation are known, the last must make the sum zero. For independent draws from one distribution with finite variance, the $n-1$ divisor corrects the average shortfall in the variance estimate.

For the second desk, $s=sqrt(20/3) approx 2.58$ minutes. The two calculator answers address different uses of the data.

#practice[
+ For the full list $2,2,6,6$, find the mean, mean absolute deviation, variance, and standard deviation.
+ Treat the same list as a sample. Calculate $s$. Explain why a sample of size one gives no value for this formula.
+ Add 10 minutes to every wait at the quiet desk. What changes in the mean and standard deviation? Then express both results in seconds.
+ Find two lists with mean 4 and mean absolute deviation 2 but different standard deviations. Try spreading the same total distance over fewer visits.
][
+ The mean is $16/4=4$. Every distance is 2, so the average distance is 2. Every squared distance is 4. The variance is 4 and its square root is 2.
+ The squared deviations sum to 16. Divide by $4-1=3$ and take the square root, $s=sqrt(16/3) approx 2.31$. With one observation the denominator is zero. There is no second observation to show variation.
+ The mean becomes 14 minutes. Every deviation stays fixed because each wait and the mean rise together. In seconds the mean is 840 and the population standard deviation is $60 sqrt(0.5) approx 42.43$.
+ Compare $2,2,6,6$ with $0,4,4,8$. Both total 16 and have total distance 8 from 4. Their sums of squared deviations are 16 and 32, so the full-list standard deviations are 2 and $sqrt(8) approx 2.83$.
]

= Keep the pairs together

Does the number of jobs ahead of you help predict your wait? A volunteer records the pair $(x,y)$ for five visitors, with $x$ the number of jobs ahead and $y$ the wait in minutes.

#align(center)[$(1,2), quad (2,4), quad (3,3), quad (4,6), quad (5,5).$]

If you sort each column separately, the visit $(2,4)$ turns into $(2,3)$. That visitor never had the new wait. Move whole rows together.

#plate[
  #image("../art/statistics-pairs.svg", width: 100%, alt: "For jobs ahead from 1 to 5, waits are 2, 4, 3, 6, 5 minutes. For settings 1 to 5, errors are 4, 1, 0, 1, 4 millimeters.")
][In a scatter plot each point is one pair. The dashed lines cross at the means on the left. The right plot shows a separate example from a paper cutter.]

== Read the picture before calculating

On the left, waits tend to grow with the queue. This is a *positive association*. A downward pattern is negative. Ask whether the pattern is roughly straight or curved, whether the points hug the pattern or scatter widely, and whether any point stands apart.

On the right, cutter settings 1 through 5 give errors of $4,1,0,1,4$ millimeters. Error falls and then rises. A single straight trend could miss this useful pattern completely.

== Give a straight trend a score

For each visit subtract the two means to get $u=x-3$ and $v=y-4$. A pair above both means or below both has $u v>0$. Opposite sides give a negative product. A point on either mean line contributes zero.

#plate[
  #table(columns: 6,
    [Visit], [1], [2], [3], [4], [5],
    [$u$], [$-2$], [$-1$], [0], [1], [2],
    [$v$], [$-2$], [0], [$-1$], [2], [1],
    [$u v$], [4], [0], [0], [2], [2])
][Read down each column to check a product. For example, the fourth visit lies one job and two minutes above the two means.]

#worked[Pearson's correlation][
  Write $sum$ for “add over all visits.” The products sum to 8. Square and add the five entries in each deviation row to get 10 in both cases. Scale the product total by the sizes of both sets of deviations.
  $ r=(sum u v)/sqrt((sum u^2)(sum v^2))=8/sqrt(10 times 10)=0.8. $
  Pearson's correlation runs from $-1$ to $1$ when both variables vary. A value of 1 marks an exact rising straight line and $-1$ a falling one. Here the pattern rises with some scatter.
]

An association invites questions about other influences. Busy periods may bring both longer lines and larger print jobs. To study an effect of changing the queue, we would need a comparison that handles job size too.

#practice[
+ Find the two places in the wait example where the wait drops as the number ahead rises by one. Give both drops.
+ Convert minutes to seconds. What happens to each $v$, the sum of products, the denominator, and $r$?
+ For the cutter plot, pair settings equally far from 3 to explain why $r=0$. What would you tell the operator?
+ If all five visits had exactly three jobs ahead, what would happen to the correlation formula? Explain in words.
][
+ From $(2,4)$ to $(3,3)$ the wait drops by one minute. From $(4,6)$ to $(5,5)$ it also drops by one. A positive trend allows these reversals.
+ Each $v$ is multiplied by 60. The numerator scales by 60 and the sum of squared $v$ values by $60^2$. Taking the root multiplies the denominator by 60 too. The factors cancel, leaving $r=0.8$.
+ Settings 1 and 5 have opposite $u$ and equal $v$, so their products cancel. So do settings 2 and 4. Setting 3 has $u=0$. Both variables vary, giving $r=0$. In these trials setting 3 gives the smallest error. The association is curved.
+ Every $u$ would be zero, making the denominator zero. With the number ahead fixed, these observations give no comparison of waits across different queue sizes.
]

= The winner changes

Printer A beats printer B on short jobs. It also beats B on long jobs. Yet the desk manager reads the totals and says B wins. Before checking the arithmetic, sketch a story that could make all three statements true.

The desk promises delivery within one hour. Each entry shows the number on time divided by the total sent to that printer for that kind of job.

#plate[
  #table(columns: 4,
    [Printer], [Short], [Long], [All],
    [A], [$9/10$], [$30/50$], [$39/60$],
    [B], [$40/50$], [$5/10$], [$45/60$])
][Start by comparing down a column. Then read across a row to see how the jobs were divided.]

#plate[
  #image("../art/statistics-mix.svg", width: 97%, alt: "Printer A leads B for both short and long jobs. Combined, A has 65% on time and B has 75%.")
][Farther right means a higher on-time percentage. Circles show A. Squares show B. Watch where the symbols exchange places.]

== Follow the weights

For short jobs the rates are 90% and 80%. For long jobs they are 60% and 50%. A leads by ten percentage points in both groups. But A gets 50 long jobs among 60, while B gets only 10. Most of B's jobs are short.

The totals give $39/60=65%$ for A and $45/60=75%$ for B. A reversal like this is called *Simpson's paradox*. The two combined rates are weighted averages built with different weights.

#worked[Give each printer the same menu][
  Suppose tomorrow brings 20 short and 20 long jobs for each printer. As a planning exercise, assume that the rates within each kind remain the same.

  For A the estimate is $0.9(20)+0.6(20)=30$ on time out of 40, or 75%. For B it is $0.8(20)+0.5(20)=26$ out of 40, or 65%. A leads once the mixtures match.
]

== Which comparison should we report?

For a report of what customers actually experienced, keep the real mixture and give both the totals and the breakdown. For planning a common workload, specify that workload and apply the two sets of rates to it.

Job length might still hide other differences. Perhaps staff send jobs with special paper to one machine. A stronger test of printer choice would assign similar jobs at random and keep the delivery rule fixed.

#practice[
+ Find B's long-job share among all its jobs. Find the long-job share among only its late jobs.
+ Predict the number on time for each printer with 80 short and 20 long jobs. Use the observed rates as planning assumptions.
+ Explain without trying every possible mixture why A leads by ten percentage points for *any* common mixture under those assumptions.
+ Could the same reversal happen if the printers received identical fractions of short jobs? Could it happen if the only information you matched was their total number of jobs?
][
+ B had 10 long jobs out of 60, giving $1/6$. B delivered 15 jobs late, of which $10-5=5$ were long. Among late jobs the long share is $5/15=1/3$.
+ A gives $0.9(80)+0.6(20)=84$. B gives $0.8(80)+0.5(20)=74$. The ten-job difference out of 100 is ten percentage points.
+ For every short job the rate difference is 0.10. It is also 0.10 for every long job. With $s$ short and $l$ long jobs, the count difference is $0.10 s+0.10 l=0.10(s+l)$. Divide by all $s+l$ jobs.
+ With identical fractions the same weights apply to both printers, so a lead in both groups survives. Equal totals alone still allow the reversal. The original table gives 60 jobs to each printer.
]

= Put time back on the graph

Over six school days the desk records requests in two equal periods per day. Morning comes first, lunch second. The counts are

#align(center)[$4,10,5,11,6,12,7,13,8,14,9,15.$]

Sort these twelve numbers. What feature vanishes? Now draw them in time order. What would you tell a supervisor planning for the next morning?

#plate[
  #image("../art/statistics-order.svg", width: 99%, alt: "Twelve observations alternate between low mornings and high lunches. The moving average rises evenly from 7 to 12.")
][Circles are observed counts. Squares lie halfway between consecutive observations and show the average of the pair.]

== Two patterns can share a line

A *time series* keeps observations in time order. Give equal spans of time equal space on the axis when plotting actual times. Here the axis marks observation numbers, so the overnight gap takes the same space as the gap within a day.

The count jumps up at lunch, then down the next morning. At the same time, the morning counts alone rise from 4 to 9, and lunch rises from 10 to 15. The repeated up-and-down pattern is a *cycle*. The slower rise across the six days is a *trend*.

#worked[Smooth a two-period cycle][
  The first two counts average $(4+10)/2=7$. Slide one place. The next pair averages $(10+5)/2=7.5$. Continue pairing neighbors to make a two-period *moving average*. The last pair gives $(9+15)/2=12$.

  Every pair includes one morning and one lunch. That is why these averages smooth the alternating pattern. Twelve observations give eleven overlapping pairs.
]

== Forecast with a reason

If the two sequences keep rising by one each day, the next morning count will be 10 and lunch 16. Extending the last jump of six would predict 21 next morning, ignoring the cycle. The moving average near 12 gives a useful overall level but blurs the morning and lunch difference.

Six days form a short record. Ask whether a project deadline is approaching or a class has changed its schedule. A reliable-looking sequence may end when the calendar changes.

#idea[Keep the original points][
  Smoothing can hide a sudden rush. Also, neighboring moving averages share observations. A single unusual count can push two squares upward, so the two rises may have just one source.
]

#practice[
+ Find the moving averages centered between observations 3 and 4 and between 4 and 5. Which count do they share?
+ Compute the daily totals. If the pattern continues, what total would you forecast for day 7? Compare with the separate forecasts.
+ A surprise order raises the fourth count from 11 to 19. Which two moving averages change and by how much? Which daily total changes?
+ Lunch periods now last 30 minutes and morning periods 20. A morning brings 8 requests and lunch 12. Compare counts and requests per minute. Which comparison helps plan staffing intensity?
][
+ The averages are $(5+11)/2=8$ and $(11+6)/2=8.5$. Both include observation 4, which has count 11.
+ Add the two counts for each day to get $14,16,18,20,22,24$. A further increase of 2 gives 26, equal to $10+16$ from the separate forecasts.
+ The pairs $(3,4)$ and $(4,5)$ each receive eight extra requests in one position. Their means rise by four to 12 and 12.5. Day 2 gains eight requests, from 16 to 24.
+ Lunch has four more requests in total. The rates are $8/20=0.4$ and $12/30=0.4$ requests per minute. The rates suggest equal average intensity if each request requires similar work. The totals still matter for supplies.
]

= What another sample might say

Imagine that our entire population consists of five waits, $0,2,4,6,8$ minutes. The population mean is 4. You have time to inspect two records chosen at random without replacement. How close will their mean be to 4?

A number describing a population is a *parameter*. A number calculated from a sample is a *statistic*. Here the parameter stays at 4. The statistic changes with the chosen pair.

== Repeat the selection on paper

There are five choices for the first record and four for the second. Swapping order leaves the sample mean alone. Each unordered pair occurs in two orders, giving $5 times 4/2=10$ equally likely samples.

#plate[
  #table(columns: 6,
    [Pair], [0, 2], [0, 4], [0, 6], [0, 8], [2, 4],
    [Mean], [1], [2], [3], [4], [3],
    [Pair], [2, 6], [2, 8], [4, 6], [4, 8], [6, 8],
    [Mean], [4], [5], [5], [6], [7])
][Fix the smaller member of a pair, then pair it with each larger member. This lists every possible sample exactly once.]

#worked[A margin of one minute][
  Being within one minute of 4, including the endpoints, means getting 3, 4, or 5. Each appears twice in the table. Six of the ten samples work. The chance of meeting this accuracy target is $6/10$.

  The mean of all ten sample means is $40/10=4$. Over repeated random selections the estimates balance around the population mean, even though four of the ten miss it by more than one minute.
]

#pagebreak()
== A distribution of estimates

Plot a dot for every possible sample mean, including repeated values. The resulting *sampling distribution* describes what the same sampling method could give on repeated use.

#plate[
  #image("../art/statistics-sampling.svg", width: 98%, alt: "One visit gives means from zero through eight. Two visits give means from one through seven. Four give means from three through five.")
][Each row uses a different sample size. Compare the fraction of dots in an interval, since the rows have different numbers of dots.]

A sample of four omits one record. Leaving out 8 gives $(20-8)/4=3$. Leaving out 0 gives 5. Every size-four sample lands within one minute. Larger random samples here reduce the spread of estimates. Selecting only the shortest waits would still give a biased method.

#practice[
+ Which two samples of size two give mean 4? Which sample gives the largest mean?
+ For a sample of one, find the chance of being within one minute of 4. Compare with sizes two and four.
+ Recover all five means for samples of four by listing the omitted wait. Why does their average equal 4?
+ A reviewer always includes the shortest wait and then chooses one of the other four uniformly. List the possible sample means and find their average. Is this method biased for the population mean?
][
+ The pairs $(0,8)$ and $(2,6)$ both total 8, giving mean 4. The largest two entries 6 and 8 give the largest mean, 7.
+ A single observation must be 4 to be in the interval from 3 to 5. The chance rises from $1/5$ for one to $6/10$ for two and $5/5$ for four.
+ Omitting $0,2,4,6,8$ in turn gives $5,4.5,4,3.5,3$. Their average is 4. Each original wait appears in four of the five samples, so all five waits contribute equally overall.
+ Pair 0 with $2,4,6,8$ to obtain $1,2,3,4$. Their mean is $10/4=2.5$. This method favors low estimates. Its average misses the target by $2.5-4=-1.5$ minutes.
]

= Let chance assign the jobs

A new paper tray may cut preparation time. A supervisor could send the simplest jobs to it and compare their times with the rest. Even if the tray changes nothing, easier work could make the tray look fast. Job difficulty is a *confounder* when it helps determine which tray is used and also affects time.

== Plan a comparison

Use six print jobs. Write their labels on identical slips, mix, and choose three uniformly for the new tray. The other three get the usual tray. Keep the machine, instructions, and timing rule fixed. Reset the tray between jobs so that one job's assignment leaves the next unaffected.

*Random assignment* gives every group of three the same chance to use the new tray. It removes the supervisor's choice of easy jobs. Chance can still put the three easiest jobs together. How often could it do that?

#plate[
  #table(columns: 5,
    [Tray], [Fastest], [Middle], [Slowest], [Mean],
    [New], [2], [4], [6], [4],
    [Usual], [8], [10], [12], [10])
][Times in minutes for three different jobs in each row, shown in increasing order. The comparison is usual mean minus new mean.]

#worked[Replay the assignment][
  Suppose switching trays would make no difference to *any* job. Then each of the six recorded times stays attached to its job when we shuffle the labels. Under this hypothesis, we can calculate what every assignment would have shown.

  There are $6 times 5 times 4$ ordered ways to pick three jobs. Each group occurs in $3 times 2 times 1=6$ orders. That leaves 20 equally likely groups for the new tray. Only the group with times 2, 4, and 6 saves as much as the observed six minutes per job.
]

#plate[
  #image("../art/statistics-randomize.svg", width: 99%, alt: "A symmetric stack of twenty dots centered on zero. The outermost values, minus six and plus six, each occur once.")
][One dot per assignment under the no-effect hypothesis. Swapping the group names reverses the sign of the difference.]

If we planned to look for a saving, the chance of a saving at least this large under the hypothesis is $1/20$. For a change either way, both extremes count, giving $2/20$. Choose the comparison in advance. These fractions describe unusual data under a fixed hypothesis.

== Who was chosen and who got what?

Random selection from a population helps us describe that population. Random assignment of a treatment helps us investigate cause. These six jobs were assigned at random. To generalize to the school's full workload, ask how the six jobs were selected.

#practice[
+ Reassign times 2, 8, and 12 to the new tray. Find both means and the signed saving. Where does this dot belong relative to zero?
+ Why do the two most extreme assignments give differences of equal size and opposite sign?
+ A supervisor tries three new trays separately and reports only the biggest saving. Why might the one-tray calculation exaggerate the surprise?
+ Design a way to ensure that each tray gets one short, one medium, and one long job if the six jobs come in three such pairs. Count the possible assignments.
][
+ The new times total 22 and the usual times total $4+6+10=20$. The means are $22/3$ and $20/3$. Usual minus new gives $-2/3$, just left of zero.
+ To maximize the saving, put the three smallest times in the new group and the largest in the usual group. Swapping them interchanges 4 and 10, so the differences are 6 and $-6$.
+ Three comparisons offer three opportunities for an impressive result. A fair replay would repeat all three comparisons and select the biggest saving each time, just as the supervisor did.
+ Make three pairs by size. Toss a fresh fair coin in each pair to choose which job gets the new tray. There are $2 times 2 times 2=8$ equally likely assignments. A replay must respect these pairs.
]

= Should the shelf stay?

The desk tests a labeled pickup shelf. The school wants to save at least one minute of waiting per visit on average. It also wants to know how often a day goes badly. Your task is to advise the school using an eight-day trial.

Each day has two separate sessions with five scheduled visitors each. A fresh fair coin chooses which session uses the shelf. The other uses the usual counter. The desk resets between sessions. Assume no effect carries over. The same clock rule applies throughout, and every visitor reaches service.

#plate[
  #table(columns: 5,
    [Day], [Usual], [Shelf], [Saved], [Per visit],
    [1], [25], [15], [10], [2],
    [2], [20], [15], [5], [1],
    [3], [30], [15], [15], [3],
    [4], [20], [10], [10], [2],
    [5], [35], [25], [10], [2],
    [6], [25], [20], [5], [1],
    [7], [15], [10], [5], [1],
    [8], [30], [60], [$-30$], [$-6$])
][Usual and Shelf are total minutes waited by the five visitors in that session. A negative saving means more waiting with the shelf.]

#worked[Keep the days paired][
  Day 3 gives $30-15=15$ minutes saved across five visits, or 3 per visit. Day 8 gives $30-60=-30$, or six extra minutes per visit. Each comparison uses two sessions on the same day. This helps account for changes from day to day.

  The desk log confirms that two labels fell off on day 8. The staff spent time sorting the work again. The delay was real.
]

#plate[
  #image("../art/statistics-pilot.svg", width: 98%, alt: "The eight changes in total waiting are 10, 5, 15, 10, 10, 5, 5 and minus 30 minutes.")
][Seven positive differences and one large negative difference. The distance from zero records the size of the change.]

== Three questions for the trial

The mean difference addresses total waiting. The median difference describes a middle trial day. The signs reveal how often the shelf was faster. Decide how much each question matters before writing your recommendation.

For a chance check, imagine the shelf has no effect on either session on any day. Each pair of session totals would then stay fixed. Switching that day's coin toss would reverse the sign of the saving. The two totals differ within each pair. Count the sign patterns as if each sign came from a fresh fair coin.

#worked[Let size count as well][
  To replay the *amount* saved, give the first day either $+10$ or $-10$. From each result, add or subtract 5 for day 2. The running totals are now $15,5,-5,-15$. Carry all four forward. At every new day, make two copies of the list, adding that day's gap to one copy and subtracting it from the other. Keep every repeat.
]

#plate[
  #image("../art/statistics-replay.svg", width: 100%, alt: "Bars from minus 90 to 90 in tens are symmetric. From zero upward their counts are 22, 21, 21, 21, 18, 15, 11, 6, 3, 1.")
][Counts after eight days of doubling the list. Each bar is a possible total. The last seven bars begin at the observed saving of 30 minutes.]

== A report for the desk

Suppose the shelf often helps a little and occasionally causes a long delay. The count of favorable days and the total time saved could tell different stories. Use the school's one-minute goal to decide which comparison should guide your advice.

#practice[
+ Check the sums for each method and find the mean saving per visit. Does the trial reach the school's stated target?
+ Sort the eight daily savings in total minutes. Find their median, quartiles, and IQR. Apply the box-plot fence rule. Convert the median to minutes per visit.
+ How much would the mean saving per visit change if day 8 were left out? Explain how you would use this calculation in a report.
+ Under the no-effect hypothesis, find the chance of at least seven positive days. What if you count seven or more days favoring either method?
+ Use the replay graph to find the chance under no effect of saving at least 30 minutes. Why does it differ from the sign count? Which comparison addresses the school's goal?
+ Write a short recommendation that uses the target, the paired comparison, and the label failure. Propose a follow-up that can tell whether a repair works.
][
+ The totals are 200 usual and 170 shelf minutes across 40 visits per method. The mean waits are 5 and 4.25 minutes. The saving is $30/40=0.75$ minute per visit, below the one-minute target.
+ In order the daily savings are $-30,5,5,5,10,10,10,15$. The middle pair gives 7.5. The quartiles are 5 and 10, so IQR is 5. The fences are $-2.5$ and $17.5$. Only $-30$ is outside. Divide the median by five for a median daily saving of 1.5 minutes per visit.
+ The first seven days saved 60 minutes across 35 visits per method. That gives $60/35 approx 1.71$ minutes per visit, about 0.96 more than the full result. Show this as a sensitivity calculation. Keep day 8 in the main result because a failure of the labels was part of using the shelf.
+ Eight independent coins give $2^8=256$ sign patterns. One is all positive and eight have exactly one negative, giving $9/256$, about $3.5%$. Counting the equally many opposite patterns gives $18/256$, about $7.0%$. This check uses signs and ignores the sizes of the savings.
+ Count the bars from 30 through 90. They hold $21+18+15+11+6+3+1=75$ sign patterns. Their chance is $75/256$, about $29.3%$. A total of 30 can come from many patterns with fewer than seven favorable days. For instance, give negative signs only to the three ten-minute days. This gives five favorable days and a saving of $90-2(30)=30$. For the school's main goal, compare the observed mean with one minute. The total-savings replay measures how unusual that outcome would be under no effect.
+ One report could read, “Keep the shelf on trial. It cut waiting in seven of eight daily comparisons, but the average saving of 0.75 minute per visit fell short of our one-minute goal. On the day the labels came loose, visitors waited six extra minutes each on average in the shelf session. We should test a repair before expanding.”

  One follow-up uses three similar sessions each day. Assign the usual counter, the original shelf, and a shelf with fixed labels in random order. Reset between sessions. Compare the two shelves to isolate the repair and compare the repaired shelf with the counter to judge the target. Include busy days, count label failures, and keep every visit in the main average.
]
