#import "../press.typ": *
#show: course.with("linear-algebra", 16, 21, [What can a set of controls produce, what information does a measurement lose, and how can we recover the rest?])
#start[You can expand and factor polynomials, solve two simultaneous equations, plot functions, and use the Pythagorean theorem.][You will solve and analyze linear systems, build bases, study eigenvectors and singular values, and recover a signal from imperfect measurements.]
#let span = math.op("span")
#let rank = math.op("rank")
#let diag = math.op("diag")
#let col = math.op("col")
#let row = math.op("row")
#let nullity = math.op("nullity")

= Two controls and one target

A drawing machine has two controls. Increasing the first by one unit moves a pen two centimeters right and one up. Increasing the second by one moves it one left and two up. Negative settings reverse the corresponding motion, and fractional settings scale it. Can you move from the origin to the point $(3,4)$?

#plate[
  #image("../art/linear-algebra-combination.svg", alt: "From the origin, two steps of (2, 1) lead to (4, 2). A step of (−1, 2) reaches (3, 4). Taking the last step first and then adding (4, 2) reaches the same point.", width: 85%)
][Two copies of $u$ followed by one copy of $v$ reach the target. The dashed segment shows how the trip can start with $v$. Both axes measure centimeters.]

A displacement in the plane has two coordinates. We record it as a *vector*. For our controls use
$ u=vec(2,1), quad v=vec(-1,2). $
We usually write vectors as columns. To save space in sentences we also write $u=(2,1)$, understood as the same column. The coordinates refer to the same horizontal and vertical axes throughout this example.

#block(breakable: false)[
== Add displacements and scale them

Adding two movements adds their horizontal changes and their vertical changes separately. Multiplying by a real number, called a *scalar*, scales each change. Thus
$ 2u+v=vec(4,2)+vec(-1,2)=vec(3,4). $
The order of addition does not matter because the order of real-number addition in each coordinate does not matter. This explains why the two paths in the picture end together.
]

#idea[Linear combination][
  A linear combination of vectors $v_1,dots,v_k$ is an expression $c_1 v_1+dots+c_k v_k$ with scalar coefficients. The *span* is the set of all results as the coefficients vary. To decide whether a target belongs to the span, ask whether any coefficients produce it.
]

The zero vector has every coordinate zero. Taking all coefficients zero shows that every span contains zero. If two control settings give outputs $p$ and $q$, then adding their settings gives $p+q$. Scaling their settings by any scalar scales the output by that scalar. We are assuming an ideal machine with no range limits or interactions between controls.

== Work backward from an arbitrary target

Let $s,t$ be the control settings and $(a,b)$ the required displacement. A vector equality means equality in every coordinate.
$ s u+t v=vec(2s-t,s+2t)=vec(a,b). $
Therefore $2s-t=a$ and $s+2t=b$. Double the first equation and add the second. Then $5s=2a+b$. Subtract the first from twice the second to obtain $5t=2b-a$. We have found
$ s=(2a+b)/5, quad t=(2b-a)/5. $
The equations force these settings for *every* real target. Substitution verifies both coordinates.
$ 2s-t=(4a+2b-2b+a)/5=a, quad s+2t=(2a+b+4b-2a)/5=b. $
Thus every target is reached in exactly one way. The span is the entire plane $RR^2$.

#block(breakable: false)[
#worked[What if the controls point along one line?][
  Replace $v$ by $w=(4,2)=2u$. Every output has the form
  $ s u+t w=(s+2t)u. $
  The target $(3,4)$ is impossible because every such output has first coordinate twice the second. By contrast, $(6,3)$ is reached by any settings satisfying $s+2t=3$. The pairs $(3,0)$ and $(1,1)$ are just two possibilities.
]
]

== More than two coordinates

The same arithmetic applies in $RR^n$, the set of ordered lists of $n$ real coordinates. A vector may record the brightness at four sensors, the coefficients of a polynomial, or a displacement in space. To add two records coordinate by coordinate they must use compatible meanings and the same ordering.

Write the controls side by side as an array, called a *matrix*. Its columns are the outputs produced by the individual controls at unit settings. We define its product with a settings column by the corresponding linear combination.
$ mat(2,-1;1,2) vec(s,t)=s vec(2,1)+t vec(-1,2). $
The search for settings can now be written $A x=b$, with $x$ a vector of unknowns and $b$ a target vector. This one notation will serve for many different machines.

#practice[
+ For $u=(2,1)$ and $v=(-1,2)$, compute $-u+3v$ and $u/2-v$. Interpret a negative coefficient.
+ Find the unique original settings that produce $(-1,7)$. Check them in both coordinates.
+ With the replacement $w=2u$, describe every setting that produces zero. Which settings produce $(5,0)$?
+ Decide whether $(3,2,5)$ and $(3,2,4)$ lie in the span of $(1,0,1)$ and $(0,1,1)$. Find a test for an arbitrary target.
+ Three controls have outputs $u$, $v$ and $u+v$. Give two different settings producing $2u+v$ and find a nonzero setting producing zero.
+ If both original settings must be nonnegative, can the output set still be a span of real vectors? Use a particular displacement and its opposite.
][
+ Coordinate arithmetic gives $(-2, -1)+(-3,6)=(-5,5)$ and $(1,1/2)-(-1,2)=(2,-3/2)$. A negative coefficient reverses the associated motion before scaling its length.
+ The formulas give $s=(-2+7)/5=1$ and $t=(14+1)/5=3$. Then $2s-t=-1$ and $s+2t=7$.
+ Zero requires $s+2t=0$, so all pairs $(-2t,t)$ work. The target $(5,0)$ violates the rule that the first coordinate equals twice the second. No setting reaches it.
+ A combination with coefficients $a,b$ gives $(a,b,a+b)$. The first target uses $(3,2)$ and the second fails because $4!=3+2$. In general the last coordinate must be the sum of the first two.
+ The settings $(2,1,0)$ and $(1,0,1)$ both give $2u+v$. Their difference $(1,1,-1)$ gives $u+v-(u+v)=0$.
+ The output $u$ is permitted, but $-u$ requires the unique settings $(-1,0)$. Every real span contains the negative of each of its vectors. This restricted set fails that condition.
]

= Elimination preserves the answers

Two straight lines can cross, run parallel or coincide. Each common point satisfies both equations. What replaces this picture when there are six variables and twenty observations?

#plate[
  #image("../art/linear-algebra-system.svg", alt: "The falling line x plus twice y equals 7 and the rising line twice x minus y equals 4 meet at (3, 2).", width: 76%)
][The intersection $(3,2)$ satisfies $x+2y=7$ and $2x-y=4$. Subtracting twice the first equation from the second gives $-5y=-10$.]

A *linear system* consists of equations in which the unknowns occur only as a sum of constant multiples, with a constant on the other side. For $m$ equations and $n$ unknowns, collect the coefficients in an $m times n$ matrix $A$. The entry $a_(i j)$ multiplies unknown $x_j$ in equation $i$. The target $b$ has $m$ entries.

The *augmented matrix* $[A ∣ b]$ appends the constants after a divider. Each row still represents an equation, and the order of the columns records the order of the variables.

#idea[Three reversible row operations][
  Exchange two rows. Multiply a row by a nonzero number. Add a scalar multiple of one row to a different row. Undo these by exchanging again, multiplying by the reciprocal or adding the opposite multiple. Each operation preserves the entire solution set when applied to the whole augmented matrix.
]

== Find a pivot and clear a column

Consider a system with three unknowns $x,y,z$.
$ mat(augment: #3,1,2,-1,4;2,5,1,11;-1,-1,4,-1) $
A *pivot* is a leading nonzero entry used to eliminate other entries in its column. Use the first entry of row one. Replace row two by row two minus twice row one, and row three by row three plus row one. This gives
$ mat(augment: #3,1,2,-1,4;0,1,3,3;0,1,3,3). $
Subtract row two from row three. Then subtract twice row two from row one to obtain
$ mat(augment: #3,1,0,-7,-2;0,1,3,3;0,0,0,0). $

#worked[Read every solution][
  The last row is the identity $0=0$. The first two read $x-7z=-2$ and $y+3z=3$. The third variable has no pivot. Let $z=t$ be arbitrary. Then
  $ vec(x,y,z)=vec(-2,3,0)+t vec(7,-3,1). $
  At $t=1$ the solution is $(5,0,1)$. The original rows give $5-1=4$, $10+1=11$ and $-5+4=-1$. Every real $t$ satisfies the final rows and hence the original system.
]

== An algorithm for a rectangular matrix

Work from left to right. Among rows below the pivots already chosen, find the leftmost column with a nonzero entry. Exchange a suitable row into the next position. Divide by its pivot if convenient, then clear the entries below it. Continue until no nonzero rows remain to process. This gives *row echelon form*. Pivots move strictly right as you move down, and zero rows lie at the bottom.

#block(breakable: false)[Scale every pivot to one and clear its column above as well as below to obtain *reduced row echelon form*, or RREF. The procedure terminates because every pivot uses a new row and column. The coefficient columns without pivots correspond to *free variables* when the system is consistent.]

#worked[When a measurement disagrees][
  Change the last entry of the original target from $-1$ to 0. Repeating the first two row operations changes the last row to $(0,1,3 ∣ 4)$ while the second is $(0,1,3 ∣ 3)$. Their difference is $(0,0,0 ∣ 1)$, demanding $0=1$. This is a pivot in the augmented column. The system has no solution.
]

A consistent system has exactly one solution when every variable column has a pivot. Otherwise each free variable can take any real value, giving infinitely many solutions. The number of equations alone does not settle this question. Several equations can repeat the same information.

#practice[
+ Solve $2x+y=8$ and $x-2y=-1$ by a row exchange followed by elimination. Check both results.
+ Row-reduce the system $x+2y+z=3$, $2x+4y+2z=6$. Identify the free variables and write the full solution as a vector plus a linear combination.
+ Replace the last right side in the preceding system by seven. Which row certifies inconsistency?
+ A system with five unknowns is consistent and has three pivot columns in its coefficient matrix. How many independent parameters are needed? Could four equations in five variables ever have a unique real solution?
+ Explain why replacing row two by twice row one, while keeping row one unchanged, is unsafe. Give a two-equation example in which this creates extra solutions.
+ For what values of $a,b$ does the system $x+y=2$, $2x+a y=b$ have one, no or infinitely many solutions?
][
+ Exchange to put $x-2y=-1$ first. Subtract twice this row from the other to get $5y=10$, so $y=2$ and $x=3$. The original left sides are eight and $-1$.
+ The second row vanishes after subtracting twice the first. Let $y=s,z=t$, so $x=3-2s-t$. The vector is $(3,0,0)+s(-2,1,0)+t(-1,0,1)$.
+ Subtract twice the first equation to get $0=7-6=1$. Its augmented row is $(0,0,0 ∣ 1)$.
+ Two columns are free, so two parameters suffice and can vary independently. Four equations can supply at most four pivots. With five unknowns a consistent system must then have a free variable.
+ In $x=1,y=2$, replacing the second row by twice the first gives $x=1,2x=2$. Now $y$ is arbitrary. Its original information cannot be recovered from the two new rows.
+ Elimination gives $(a-2)y=b-4$. If $a!=2$ there is one solution. If $a=2$ and $b!=4$ there is a contradiction. For $a=2,b=4$ the second equation repeats the first and all $(2-t,t)$ work.
]

= What makes a vector space?

A pen displacement, a list of sensor readings and a polynomial look different. Each can be added to another of its kind and scaled by a number. In each case combining two recipes for producing a result gives a new recipe with the same kind of output. Which rules are doing the work?

== The common arithmetic

A *real vector space* is a set $V$ of objects called vectors, with addition of vectors and multiplication by real scalars. Both operations produce vectors in $V$. For all $u,v,w$ in $V$ and all real $a,b$, the following rules hold.

#plate[
  #table(columns: (1fr,1.2fr),
    [Addition commutes], [$u+v=v+u$],
    [Addition associates], [$(u+v)+w=u+(v+w)$],
    [There is a zero vector], [$v+0=v$],
    [Every vector has an opposite], [$v+(-v)=0$],
    [One preserves a vector], [$1v=v$],
    [Scaling associates], [$a(b v)=(a b)v$],
    [Distribute over vectors], [$a(u+v)=a u+a v$],
    [Distribute over scalars], [$(a+b)v=a v+b v$],
  )
][The zero in $v+0$ belongs to the vector space. The one in $1v$ is a scalar.]

These rules, called axioms, have consequences we can prove once for all vector spaces. For instance,
$ 0v=(0+0)v=0v+0v. $
Adding the opposite of $0v$ to both sides gives $0v=0$. Similarly $a 0=0$. Since $(-1)v+v=0v=0$, the opposite of $v$ is $(-1)v$.

== Polynomials and functions as vectors

Let $cal(P)_2$ denote all real polynomials of degree at most two together with the zero polynomial. Their sum and any real multiple still belong to the set. The rules above hold because polynomial coefficients add and scale as real numbers. The constant zero polynomial plays the role of the zero vector.

The collection of polynomials of degree *exactly* two fails. It excludes zero, and adding $x^2$ to $1-x^2$ leaves a constant. The boundary “at most” changes which operations stay in the collection.

For real functions on a fixed set $D$, define addition and scaling point by point. For instance, $(f+g)(t)=f(t)+g(t)$. Every axiom then follows by checking each $t$. The zero vector in this example is the function that is zero at every input.

#idea[Subspace test][
  A subset $W$ of a vector space $V$ is a *subspace* if it is a vector space with the inherited operations. It is enough to show that it contains zero and that $a u+b v$ belongs to $W$ for all $u,v$ in $W$ and every pair of scalars $a,b$. This gives sums, multiples and opposites. The other identities already hold in $V$.
]

#plate[
  #image("../art/linear-algebra-subspace.svg", alt: "The graph of y equals x over two goes through the origin. A parallel line two units higher crosses the vertical axis at 2.", width: 80%)
][Every multiple of a displacement along the solid line remains on that line. The dashed line has the same direction but misses the origin.]

#worked[An equation that defines a subspace][
  Let $W$ consist of triples satisfying $x+2y-z=0$. Zero qualifies. For $u=(u_1,u_2,u_3)$ and $v=(v_1,v_2,v_3)$ in $W$, the left side at $a u+b v$ is
  $ a(u_1+2u_2-u_3)+b(v_1+2v_2-v_3)=0. $
  Thus $W$ is a subspace. Solving $z=x+2y$ also gives the description
  $ W=span((1,0,1),(0,1,2)). $
]

== Build subspaces from old ones

The span of any list is a subspace. Adding two linear combinations adds their coefficients, and scaling a combination scales each coefficient. Any subspace containing the original list contains all such combinations. This makes the span the smallest subspace containing the list.

For subspaces $U,W$, their intersection $U inter W$ is a subspace because a combination of elements belonging to both remains in both. Another construction is the sum
$ U+W=lr({u+w ∣ u in U, w in W}). $
It is closed under combinations because we can combine the $U$ parts and the $W$ parts separately. The union can fail to be a subspace. In the plane the union of the two coordinate axes contains $(1,0)$ and $(0,1)$ but misses their sum.

#practice[
+ Prove that a vector space has only one zero vector. Then prove $a 0=0$ using distributivity.
+ Decide whether each set in the plane is a subspace. Consider $y=-3x$, $x+y=1$, and $x y=0$. Supply a test or a counterexample.
+ Inside $cal(P)_2$, let $W$ consist of polynomials satisfying $p(1)=0$. Verify the subspace test and find two polynomials spanning $W$.
+ Show that the solutions of $A x=0$ form a subspace using the equations row by row. Why do solutions of $A x=b$ with $b!=0$ fail the test?
+ In $RR^3$, let $U$ be the plane $z=0$ and $W$ the plane $y=0$. Describe their intersection and sum using coordinates.
+ Prove that the union of two subspaces is a subspace precisely when one is contained in the other.
][
+ If $z,z'$ are zeros then $z=z+z'=z'$ by the zero rules and commutativity. From $a 0=a(0+0)=a 0+a 0$, add the opposite of $a 0$ to both sides to obtain zero.
+ The line $y=-3x$ is the span of $(1,-3)$. The second set excludes zero. The last is the union of the axes, and $(1,0)+(0,1)=(1,1)$ leaves it.
+ Evaluation at 1 gives zero on the zero polynomial and $(a p+b q)(1)=a p(1)+b q(1)=0$. If $p(t)=c+d t+e t^2$, the constraint gives $c=-d-e$, so $p=d(t-1)+e(t^2-1)$. The two displayed factors span $W$.
+ Each row has left side a sum of scalar multiples of coordinates. At $a u+b v$ it gives $a$ times the result at $u$ plus $b$ times the result at $v$. If both are zero every row stays zero. A nonzero target excludes the zero input since $A 0=0$.
+ Both conditions force $(x,0,0)$ in the intersection. Every triple is $(x,y,0)+(0,0,z)$, so the sum is all of $RR^3$.
+ If one lies inside the other, the union is the larger subspace. Otherwise choose $u$ in $U$ alone and $w$ in $W$ alone. If $u+w$ were in $U$, subtraction would put $w$ in $U$. If it were in $W$, subtraction would put $u$ in $W$. Either conclusion contradicts the choices, so closure fails.
]

= Independent directions and dimension

The three controls $u,v,u+v$ can never give unique settings. Any increase of the third by one can be offset by decreasing each of the first two by one. Such hidden freedom is described by an equation whose output is zero.

#idea[Linear independence][
  A list $v_1,dots,v_k$ is *linearly independent* if
  $ c_1 v_1+dots+c_k v_k=0 $
  forces every coefficient to be zero. Otherwise the list is *dependent*. A *basis* of $V$ is an independent list whose span is $V$. The empty list is the basis of the zero space, and its empty sum is zero.
]

If a relation has $c_j!=0$, solve it for $v_j$. That vector is a combination of the others and can be removed without shrinking the span. Conversely, if a vector is a combination of the others, moving it across the equals sign gives a nonzero coefficient relation. This is the precise sense in which dependence means redundancy.

#plate[
  #image("../art/linear-algebra-basis.svg", alt: "Arrows b₁ and b₂ end at (2, 1) and (1, 2). They form adjacent sides of a parallelogram with diagonal w ending at (3, 3).", width: 71%)
][The vectors $b_1=(2,1)$ and $b_2=(1,2)$ give $w=b_1+b_2$. Adding $w$ as a third control introduces a relation.]

== A basis gives unique coordinates

Spanning gives at least one coefficient list for every vector. If two lists represent the same vector, subtract their combinations. The differences of the coefficients give a relation producing zero. Independence forces the two lists to match entry by entry.

#worked[Use a nonstandard basis][
  For the two vectors in the picture, $s b_1+t b_2=(a,b)$ means $2s+t=a$ and $s+2t=b$. Solving gives
  $ s=(2a-b)/3, quad t=(2b-a)/3. $
  Every vector has a unique representation, so $B=(b_1,b_2)$ is a basis. The *coordinate column* $[w]_B$ is $(1,1)$, while the standard coordinates of $w$ are $(3,3)$. The displacement itself has not changed.
]

In $RR^n$ the standard basis vectors $e_i$ each have a one in position $i$ and zeros elsewhere. Every vector $x$ equals $x_1 e_1+dots+x_n e_n$ uniquely. In $cal(P)_2$ the ordered list $(1,t,t^2)$ is a basis because coefficients in an expanded polynomial are unique.

== Why a space has a well-defined dimension

Could one basis of the same space have fewer vectors than another? The key argument lets us insert independent vectors into a spanning list one at a time.

#worked[Exchange argument][
  Suppose $v_1,dots,v_k$ are independent and $w_1,dots,w_n$ span the space. Express $v_1$ using the $w$ list. Since $v_1!=0$, some coefficient is nonzero. Solve for that $w$ and replace it by $v_1$. The new list still spans because it can recover the removed vector.

  After inserting $v_1,dots,v_j$, express $v_(j+1)$ in the current spanning list. At least one of the remaining $w$ coefficients must be nonzero. Otherwise $v_(j+1)$ would be a combination of the earlier $v$ vectors, contradicting independence. Exchange that $w$ for $v_(j+1)$.

  Each insertion consumes one old slot. We cannot insert an independent vector after all $n$ slots are used, since the first $n$ inserted vectors would already span. Thus $k<=n$.
]

Apply this argument to two finite bases in both directions. Each length is at most the other. Their common length is the *dimension* of $V$, written $dim V$. A space admitting a finite spanning list is called finite-dimensional. From such a list repeatedly remove redundant vectors to obtain a basis.

== Complete or shorten a list

In an $n$-dimensional space, extend an independent list by choosing a vector outside its span whenever possible. Each addition preserves independence because any relation with nonzero coefficient on the new vector would put it in the old span. The exchange bound stops the process at or before $n$ vectors, and it stops only when the list spans. This also shows that every subspace has a basis of size at most $n$.

Consequently, an independent list of $n$ vectors automatically spans, and a spanning list of $n$ is automatically independent. To prove either fact, extend or shorten the list and use the common basis length.

#practice[
+ Determine whether $(1,0,1),(0,1,1),(1,1,2)$ are independent. Remove one vector without changing their span.
+ Find the coordinates of $(4,-1)$ in the basis from the picture. Check by forming the combination.
+ Prove that $(1,1+t,t+t^2)$ is a basis of $cal(P)_2$. Find the coordinates of $2+3t-t^2$.
+ Extend $(1,1,0),(1,0,1)$ to a basis of $RR^3$. Justify your choice.
+ Let $U$ be a subspace of a finite-dimensional space $V$ and suppose $dim U=dim V$. Prove $U=V$.
+ The space of all real polynomials has independent lists of every finite length. Exhibit them and explain why no finite list spans the space.
][
+ The third vector is the sum of the first two. The relation with coefficients $1,1,-1$ proves dependence. Removing the third preserves the span since it can be rebuilt.
+ The formula gives $s=(8+1)/3=3$ and $t=(-2-4)/3=-2$. Then $3(2,1)-2(1,2)=(4,-1)$.
+ A zero combination has quadratic coefficient equal to the third scalar, forcing it to zero. The linear and constant coefficients then force the second and first to vanish. Three independent vectors in this three-dimensional space form a basis. The target has coordinates $(-2,4,-1)$ because $-2+4(1+t)-(t+t^2)=2+3t-t^2$.
+ The original span consists of $(a+b,a,b)$, and the two vectors are independent since their last two coordinates recover $a,b$. Add $(1,0,0)$, which lies outside that span. Three independent vectors form a basis.
+ A basis of $U$ is independent in $V$ and has length $dim V$. It must span $V$. Its span is $U$, giving equality.
+ For every positive $m$, the list $1,t,dots,t^(m-1)$ is independent by uniqueness of coefficients. A spanning list of length $n$ would violate the exchange bound for $m=n+1$.
]

= A linear map is fixed by a basis

Imagine drawing a square grid on a sheet, then moving every point according to a rule $T$. If we know where the two unit arrows go, can we reconstruct the new grid? For a linear map the answer is yes, because every point has coordinates in those two directions.

#plate[
  #image("../art/linear-algebra-map.svg", alt: "A unit square transforms to a parallelogram with vertices (0, 0), (2, 1), (3, 3) and (1, 2).", width: 100%)
][The two edge arrows determine the image of the far corner. The unit square becomes the parallelogram spanned by the new arrows.]

#idea[Linearity][
  A function $T: V -> W$ between real vector spaces is a *linear map* if
  $ T(a u+b v)=a T(u)+b T(v) $
  for all $u,v$ and all real $a,b$. Equivalently, it preserves addition and scalar multiplication. Repeating the rule shows that it preserves every finite linear combination.
]

Taking both scalars zero gives $T(0)=0$. This is a useful first test. Translation by a nonzero vector fails immediately. Passing the test is insufficient. The map $x mapsto x^2$ fixes zero but sends $2 dot 1$ to four instead of twice the image of one.

== Determine the map on a basis

Suppose $B=(v_1,dots,v_n)$ is a basis of $V$. Choose any vectors $w_1,dots,w_n$ in $W$. There is exactly one linear map with $T(v_i)=w_i$ for every index.

#block(breakable: false)[To construct it, write $v=sum_i c_i v_i$ and set $T(v)=sum_i c_i w_i$. Unique coordinates make this a well-defined function. The coordinates of $a u+b v$ are the corresponding combinations of the coordinates of $u$ and $v$, so the proposed rule is linear. Any linear map having those same basis images must use the displayed formula. This proves uniqueness.]

#worked[Reconstruct the grid][
  In the figure $T(e_1)=(2,1)$ and $T(e_2)=(1,2)$. Therefore
  $ T(x,y)=x(2,1)+y(1,2)=(2x+y,x+2y). $
  The point $(1,1)$ goes to $(3,3)$. A horizontal grid line has points $(0,c)+t e_1$. Its image has points $T(0,c)+t(2,1)$, a line in the direction of the first column.
]

== Two views of a matrix

For a linear map $RR^n -> RR^m$ place the images $T(e_j)$ in the columns of an $m times n$ matrix $A$. The column rule for matrix multiplication now gives $T(x)=A x$. Looking at just the $i$th output gives the row formula
$ (A x)_i=sum_(j=1)^n a_(i j) x_j. $
Each row describes how a single output combines all inputs. Each column describes how a single input contributes to all outputs.

#worked[Evaluate a polynomial twice][
  The map $E: cal(P)_2 -> RR^2$ sends $p$ to $(p(0),p(1))$. Evaluating a combination of polynomials combines their evaluations, so $E$ is linear. In the basis $(1,t,t^2)$, the basis images are $(1,1),(0,1),(0,1)$. Thus
  $ E(a+b t+c t^2)=mat(1,0,0;1,1,1) vec(a,b,c). $
  The repeated columns mean the observations cannot distinguish $t$ from $t^2$. For instance, $2+3t$ and $2+3t^2$ both give $(2,5)$.
]

More generally, if $C$ is a basis for the output space, the columns of the matrix are the coordinate vectors $[T(v_j)]_C$. With this matrix we have $[T(v)]_C=A [v]_B$. A matrix records a map *and* the choices of coordinates. Changing the coordinates can change the entries even when every underlying input and output stays fixed.

#block(breakable: false)[
== A limitation of the grid picture

A linear map need not preserve lengths, right angles or even the distinction between different points. For example, $P(x,y)=(x,0)$ sends the whole vertical axis to zero. Its matrix has a zero second column. Every vertical line collapses to a single point on the horizontal axis. The next lesson measures this collapse.
]

#practice[
+ Which maps $RR^2 -> RR^2$ are linear? Test $F(x,y)=(y,-x)$, $G(x,y)=(x+1,y)$ and $H(x,y)=(x y,0)$. Give a proof or a counterexample for each.
+ A linear map takes $(1,0)$ to $(2,-1,0)$ and $(0,1)$ to $(3,0,4)$. Write its matrix and find the image of $(-2,3)$.
+ Find the matrix of reflection across $y=x$ in standard coordinates. Apply it twice and explain the result.
+ A linear rule satisfies $T(1,1)=3$ and $T(1,-1)=5$. Find $T(4,2)$ by a basis expansion. Recover a formula for $T(x,y)$.
+ For the polynomial evaluation map $E$, find all polynomials sent to zero. How many coefficients can be chosen freely?
+ A map $D: cal(P)_2 -> cal(P)_1$ sends $a+b t+c t^2$ to $b+2c t$. Show that it is linear and give its matrix in the increasing-power bases.
][
+ The first map uses coordinate swapping and multiplication by $-1$, each respecting sums and scaling. The second sends zero to $(1,0)$. The third gives zero at both standard basis vectors but sends their sum to $(1,0)$, breaking additivity.
+ The columns give $mat(2,3;-1,0;0,4)$. Multiply the first by $-2$ and add three times the second to get $(5,2,12)$.
+ Reflection exchanges the two standard directions, so the matrix is $mat(0,1;1,0)$. Two swaps return $(x,y)$ to itself.
+ Since $(4,2)=3(1,1)+(1,-1)$, the value is $3 dot 3+5=14$. In general the coefficients are $(x+y)/2$ and $(x-y)/2$. The output is $3(x+y)/2+5(x-y)/2=4x-y$.
+ We need $a=0$ and $a+b+c=0$, so $b=-c$. The full family is $c(t^2-t)$, with one free coefficient.
+ The output coefficients depend linearly on the input coefficients. The images of $1,t,t^2$ are $0,1,2t$ respectively, giving the matrix $mat(0,1,0;0,0,2)$.
]

= What information survives?

A measurement reports only the sum of two settings, $T(x,y)=x+y$. Given an output of two, we cannot tell $(-1,3)$ from $(2,0)$. All the possibilities form a line. Which line, and why is it parallel to the line of settings giving zero?

#plate[
  #image("../art/linear-algebra-fibers.svg", alt: "The sum map sends a solid line through the origin to zero and a parallel dashed line through (2, 0), (1, 1), and (0, 2) to two.", width: 83%)
][The solid line of inputs maps to zero. The dashed line maps to two. Adding $(2,0)$ to every point on the solid line produces the dashed one.]

#idea[Kernel and image][
  For a linear map $T: V -> W$, define
  $ ker T &= lr({v in V ∣ T(v)=0}), \
    im T &= lr({T(v) ∣ v in V}). $
  The *kernel* consists of inputs invisible to the map. The *image* consists of attainable outputs. Their dimensions are the *nullity* and *rank* of $T$, respectively.
]

Both sets are subspaces. A combination of inputs in the kernel still maps to a combination of zeros. A combination of outputs $T(u),T(v)$ is the output of the same combination of inputs. Both sets contain their respective zero vectors.

== Describe every solution with one translation

#block(breakable: false)[If $T(v_0)=b$, then $T(v)=b$ exactly when $T(v-v_0)=0$. Thus every answer has the form
$ v=v_0+k, quad k in ker T. $
This translated subspace is called the *fiber* over $b$. The fiber is empty for an unattainable target. For the sum measurement we may take $v_0=(2,0)$ and $k=t(1,-1)$, obtaining $(2+t,-t)$.]

A map is *injective* if equal outputs force equal inputs. The fiber description shows that a linear map is injective precisely when its kernel contains only zero. It is *surjective* onto $W$ when its image equals $W$.

#worked[Read a kernel from free variables][
  Consider the matrix
  $ A=mat(1,2,-1;2,5,1;-1,-1,4). $
  In the elimination from Lesson 2 the coefficient rows reduced to $(1,0,-7)$, $(0,1,3)$ and zero. With zero target we obtain $x=7z$ and $y=-3z$. Thus $ker A$ has basis $((7,-3,1))$. Its nullity is one. The nonzero target used earlier shifted this line without changing its direction.
]

== A dimension balance

For a finite-dimensional domain, the number of independent input directions equals the number that disappear plus the number of independent output directions. This statement is called the *rank-nullity theorem*.
$ dim V=dim(ker T)+dim(im T) $

#worked[Prove rank-nullity by choosing a basis][
  Choose a basis $k_1,dots,k_r$ of the kernel. Extend it to a basis of $V$ by adding $v_1,dots,v_s$. We claim that $T(v_1),dots,T(v_s)$ form a basis of the image.

  They span because writing any input in the extended basis and applying $T$ removes precisely the kernel terms. For independence, suppose $sum_j c_j T(v_j)=0$. Then $sum_j c_j v_j$ lies in the kernel and can be written as a combination of the $k_i$. Subtract that representation. Independence of the extended basis forces every $c_j$ to be zero.

  The dimensions are therefore $r+s$, $r$ and $s$ as claimed.
]

A linear map $RR^5 -> RR^3$ must have nullity at least two because its image has dimension at most three. No design of three linear sensors can uniquely recover five entirely unrestricted settings.

== Where the pivot columns live

The image of a matrix $A$ is its *column space*, the span of its columns. A relation between those columns is exactly a solution of $A x=0$. Reversible row operations preserve all such relations. In reduced form the pivot columns are independent unit vectors, and each nonpivot column is their combination. The same relations hold among the original columns.

#worked[Use the original columns][
  For the preceding $A$, columns one and two are pivot columns. A basis of its image is $(1,2,-1)$ and $(2,5,-1)$. The kernel relation gives $7A_1-3A_2+A_3=0$, so $A_3=-7A_1+3A_2$. The third column is indeed $(-1,1,4)$. The two unit vectors in the reduced matrix belong to the transformed column space. They need not lie in the original one.
]

This also explains why the reduced form is unique. Scanning columns from left to right, the pivot positions are exactly those columns that add a new independent direction to their predecessors. Those positions are fixed by the original relations. Every nonpivot column has unique coefficients in the earlier pivot columns, and those coefficients specify its entries in reduced form. The same reasoning applies to an augmented matrix treated as one array.

#practice[
+ Find the kernel, image, rank and nullity of $T(x,y,z)=(x-z,y+z)$. Give every input producing $(4,1)$.
+ A linear map from $RR^7$ to $RR^5$ has a three-dimensional kernel. What is its rank? Could it be onto? Could it be injective?
+ Find bases for the kernel and image of $A=mat(1,2,3;2,4,6)$. Explain why taking the first reduced column as an image basis is wrong.
+ For $E(p)=(p(0),p(1))$ on $cal(P)_2$, prove surjectivity by constructing an input for arbitrary target $(a,b)$. Check rank-nullity.
+ Let $U,W$ be subspaces of a finite-dimensional $V$. Add and scale pairs in #box[$U times W$] component by component. Apply rank-nullity to #box[$(u,w) mapsto u+w$] to prove $dim(U+W)=dim U+dim W-dim(U inter W)$.
][
+ A zero output gives $x=z$ and $y=-z$, so the kernel is the span of $(1,-1,1)$ and nullity is one. Taking $z=0$ realizes every pair, so the image is $RR^2$ and rank is two. The target fiber is $(4,1,0)+t(1,-1,1)$.
+ Rank is $7-3=4$. It falls short of the five-dimensional target, so the map is not onto. The nonzero kernel also rules out injectivity.
+ One equation remains, $x+2y+3z=0$. Kernel basis vectors are $(-2,1,0)$ and $(-3,0,1)$. Every column is a multiple of $(1,2)$, giving an image basis. The reduced pivot column $(1,0)$ lies outside that line.
+ Use $p(t)=a+(b-a)t$. Its two evaluations are $a,b$, so the rank is two. The kernel has basis $t^2-t$ and dimension one. The dimensions add to three, the dimension of $cal(P)_2$.
+ The pair space has a basis consisting of $(u_i,0)$ and $(0,w_j)$ from bases of its two parts, so its dimension is $dim U+dim W$. The image is $U+W$. The kernel consists of pairs $(v,-v)$ with $v$ in both subspaces. A basis of the intersection gives a basis of exactly those pairs. Substitution in rank-nullity yields the formula.
]

= Compose maps by multiplying matrices

A first device turns two inputs into three intermediate signals. A second turns those three signals into two outputs. Can a single device compute the same result? We will build its columns by following one input at a time.

#plate[
  #image("../art/linear-algebra-composition.svg", alt: "Matrix B takes the pair (1, 2) to the triple (2, −1, 4). Matrix A then produces (0, 9). Matrix AB sends the input directly to this output.", width: 90%)
][The signal travels through $B$ first and then $A$. The product $A B$ is read from right to left when applied to a column.]

Take the matrices
$ B=mat(2,0;1,-1;0,2), quad A=mat(1,2,0;-1,1,3). $
For the input $(1,2)$ the first device gives $(2,-1,4)$. The second gives $(2-2,-2-1+12)=(0,9)$. The combined map $x mapsto A(B x)$ is linear since each stage preserves combinations.

== Build the product one column at a time

The first standard input gives the first column of $B$. Feed it into $A$ to get the first column of the combined map. The second standard input works the same way.

#block(breakable: false)[
#worked[Follow the two standard inputs][
  The columns of $B$ are $(2,1,0)$ and $(0,-1,2)$. Their images under $A$ are $(4,-1)$ and $(-2,5)$. Thus
  $ A B=mat(4,-2;-1,5). $
  Testing the figure's input gives $A B vec(1,2)=vec(0,9)$. Agreement for every input follows because we constructed the product on a basis.
]
]

#idea[Dimensions and entries][
  If $A$ is $m times n$ and $B$ is $n times p$, the product $A B$ is $m times p$. Its entry in row $i$ and column $j$ is
  $ (A B)_(i j)=sum_(k=1)^n a_(i k) b_(k j). $
  This is row $i$ of $A$ acting on column $j$ of $B$. The shared dimension counts the intermediate signals.
]

Matrices of the same shape add entry by entry. If two devices receive the same input and we add their outputs, $(A+B)x=A x+B x$. Multiplying the entries of $A$ by a scalar $c$ gives the device $x mapsto c(A x)$.

== Order matters, grouping does not

For compatible matrices $A,B,C$, the products $(A B)C$ and $A(B C)$ both send $x$ to $A(B(C x))$. They agree on every input, so their columns agree. This proves associativity. The same action-on-vectors argument gives both distributive laws. The identity matrix $I_n$ has columns $e_1,dots,e_n$ and sends every vector to itself. Thus $A I_n=A=I_m A$ for an $m times n$ matrix.

#worked[Two orders, different pictures][
  Let $P(x,y)=(x,0)$ project to the horizontal axis and $R(x,y)=(-y,x)$ rotate by a quarter turn. Then $R P(x,y)=(0,x)$ while $P R(x,y)=(-y,0)$. Acting on $(1,0)$ gives $(0,1)$ in the first order and zero in the second. The matrices have the same shape in both orders, yet their actions differ.
]

In the opening example $B A$ exists too, but it maps three-dimensional inputs to three-dimensional outputs. It cannot equal the two-by-two matrix $A B$.

#block(breakable: false)[
== Transpose and reverse the order

The *transpose* $A^top$ swaps rows and columns, so $(A^top)_(i j)=a_(j i)$. It has size $n times m$ when $A$ has size $m times n$. Transposing twice recovers $A$.

For a product, compare the entry at $(i,j)$ in each proposed expression.
$ ((A B)^top)_(i j) &= sum_k a_(j k) b_(k i) \
                    &= sum_k (B^top)_(i k) (A^top)_(k j). $
Therefore $(A B)^top=B^top A^top$. The scalar products inside the sum commute, while the matrix order reverses. Later the transpose will connect a measurement with the direction in the input space that it measures.
]

#practice[
+ If $A$ is $4 times 3$, $B$ is $3 times 2$ and $C$ is $2 times 5$, give the shapes of $A B$, $B C$ and $A B C$. Which of $B A$ and $C B$ exist?
+ Compute $B A$ for the opening matrices. Explain why its three columns must be dependent without row-reducing.
+ Find the matrices of $R$ and $P$ from the projection example. Multiply in both orders and check the actions stated in the text.
+ Produce two nonzero two-by-two matrices whose product is zero. Explain the relationship between the first map's image and the next map's kernel.
+ Show that $A^top A$ is symmetric, meaning it equals its transpose. Which size is it for an $m times n$ matrix?
+ An input passes through $C$, then $B$, then $A$. Write the transpose of its combined matrix. If the matrices are all square, must this transpose equal $A^top B^top C^top$?
][
+ The sizes are $4 times 2$, $3 times 5$ and $4 times 5$. The inner dimensions fail to match for both $B A$ and $C B$, so neither exists here.
+ Row-column products give $mat(2,4,0;2,1,-3;-2,2,6)$. All three columns lie in the span of the two columns of $B$. Three vectors in a space of dimension at most two must be dependent.
+ The matrices are $R=mat(0,-1;1,0)$ and $P=mat(1,0;0,0)$. Thus $R P=mat(0,0;1,0)$ and $P R=mat(0,-1;0,0)$, giving $(0,x)$ and $(-y,0)$.
+ Take $A=diag(1,0)$ and $B=diag(0,1)$, where $diag$ puts the listed values on the diagonal and zeros elsewhere. Then $A B=0$ because the vertical axis, the image of $B$, lies in the kernel of $A$.
+ Using the transpose rule gives $(A^top A)^top=A^top (A^top)^top=A^top A$. Its size is $n times n$ because $A^top$ has $n$ rows and $A$ has $n$ columns.
+ The transpose is $C^top B^top A^top$ by two applications of the product rule. Square shape alone does not allow a change of order. Take $C=I$ and the noncommuting $R,P$ above as $A,B$.
]

= Reverse a map or solve a system

A mixer combines two signals by the rule
$ A=mat(2,1;4,3). $
The output is $(5,11)$. We could recover the input by elimination. If thousands of new outputs arrive from the same mixer, which work can we keep?

== An inverse undoes every input

An *inverse* of a square matrix $A$ is a matrix $B$ satisfying $B A=I$ and $A B=I$. It is unique. If both $B,C$ are inverses, then $B=B(A C)=(B A)C=C$. We write it as $A^(-1)$ and call $A$ *invertible* or *nonsingular*. Otherwise $A$ is *singular*.

For a square matrix of size $n$, the following conditions are equivalent.

#plate[
  #table(columns: (1fr,1.15fr),
    [A map on $RR^n$], [A matrix test],
    [No nonzero input maps to zero], [Independent columns],
    [Every target is reached], [$n$ pivot columns],
    [Every target has one solution], [Reduced form $I_n$],
    [A two-sided inverse exists], [Rank $n$],
  )
][In a square system any one of these facts implies all the others. Rectangular maps can pass just one of the injectivity and surjectivity tests.]

Indeed rank-nullity shows that a zero-dimensional kernel and rank $n$ are equivalent. This gives both injectivity and surjectivity, hence a unique preimage for every target. The rule sending a target to its preimage is linear. If $A x=b$ and $A y=c$, then $A(s x+t y)=s b+t c$, so the unique preimage of the combination is the combination of the preimages. Its matrix supplies the inverse. Conversely $B A=I$ already forces a trivial kernel.

== Compute all columns of the inverse

The $j$th column of $A^(-1)$ solves $A x=e_j$. We can solve these systems together by adjoining every standard target at once.

#block(breakable: false)[
#worked[Reduce an identity alongside the mixer][
  Start with $[A ∣ I]$. Subtract twice the first row from the second.
  $ mat(augment: #2,2,1,1,0;4,3,0,1)
    quad -> quad mat(augment: #2,2,1,1,0;0,1,-2,1) $
  Subtract the second row from the first, then halve the first. This produces
  $ mat(augment: #2,1,0,3/2,-1/2;0,1,-2,1). $
  The right block is $A^(-1)$. Multiplying by $(5,11)$ gives $(2,1)$. Check that $2 dot 2+1=5$ and $4 dot 2+3=11$.
]
]

Each row operation is left multiplication by the matrix obtained by applying that same operation to the identity. Thus the entire sequence is multiplication by some invertible $E$. When $E A=I$ the other block becomes $E I=E=A^(-1)$. If the left side cannot reduce to the identity, the rank is too small for an inverse.

== Save the elimination instead

For many targets, a useful approach keeps the multipliers used in elimination. In the opening calculation one elimination step gave
$ U=mat(2,1;0,1). $
Undoing the subtraction means adding twice the first row to the second. Thus
$ A=L U, quad L=mat(1,0;2,1). $
Here $L$ is lower triangular with ones on the diagonal and $U$ is upper triangular. Solving $A x=b$ becomes two systems, $L y=b$ and then $U x=y$.

#plate[
  #image("../art/linear-algebra-triangles.svg", alt: "The lower triangular system has ones on the diagonal and zeros above. Solve downward. The upper triangular system has zeros below the diagonal. Solve upward.", width: 91%)
][Solve the lower system from top to bottom and the upper system from bottom to top. Dots may be zero or nonzero. Each diagonal entry of $U$ must be nonzero for this solve.]

#worked[Reuse the triangular factors][
  For target $(5,11)$ the lower system gives $y_1=5$ and $y_2=11-2 dot 5=1$. The upper system gives $x_2=1$ and $x_1=(5-1)/2=2$. A different target changes only these substitutions. The triangular factors stay fixed.
]

For any invertible square matrix needing no row exchanges, place each elimination multiplier below the diagonal of $L$ in the column of its pivot. To see why, read the elimination backward. Undoing each subtraction restores a multiple of the corresponding pivot row of $U$. Thus row $i$ of $A$ is row $i$ of $U$ plus the recorded multiples of earlier pivot rows.

If exchanges are required, a permutation matrix $P$ records the reordered equations, giving $P A=L U$. Apply the same permutation to $b$ and keep earlier multipliers with their rows. Taking the largest available absolute entry in each pivot column is called *partial pivoting*. It avoids division by a tiny pivot when a larger one is available.

#practice[
+ Decide whether $mat(1,2;2,4)$ is invertible. Use both the kernel and the pivot criterion.
+ Find the inverse of $mat(1,2;3,5)$ by adjoining the identity. Check by multiplication.
+ Prove $(A B)^(-1)=B^(-1) A^(-1)$ for invertible square matrices of the same size. Explain the order.
+ Use the mixer's $L,U$ factors to recover the input for target $(1,5)$. Check it directly.
+ Factor $mat(2,1,1;4,3,3;2,1,2)$ into a unit lower triangular matrix and an upper triangular matrix. Use them to solve for target $(4,10,5)$.
+ Let $A$ select the first two coordinates of a triple, and let $B$ append a zero to a pair. Compute $A B$ and $B A$. Explain why one identity does not force the other in this case.
][
+ The vector $(-2,1)$ goes to zero, so the kernel is nontrivial. The second row is twice the first, leaving just one pivot for two variables. Both tests show singularity.
+ Subtract three times the first row from the second, giving $(0,-1 ∣ -3,1)$. Negate this row and clear the second entry of the first. The inverse is $mat(-5,2;3,-1)$. Multiplying gives diagonal entries $-5+6=1$ and $6-5=1$, and both off-diagonal entries vanish.
+ Multiplying $A B$ by $B^(-1) A^(-1)$ on either side brings adjacent inverse pairs together and gives $I$. Acting on an output first undoes the last operation $A$, then the earlier $B$.
+ Solve $L y=(1,5)$ to get $y=(1,3)$. Then $x_2=3$ and $x_1=(1-3)/2=-1$. Indeed $A(-1,3)=(1,5)$ in column notation.
+ The first pivot uses multipliers two and one. No further subtraction is necessary. This gives $L=mat(1,0,0;2,1,0;1,0,1)$ and $U=mat(2,1,1;0,1,1;0,0,1)$. The lower system gives $y=(4,2,1)$. Back substitution gives $x_3=1$, $x_2=1$, $x_1=1$.
+ $A B=I_2$, while $B A=diag(1,1,0)$ loses the third coordinate. The input and output dimensions differ, so injectivity of $B$ need not give surjectivity onto triples.
]

= A signed measure of stretching

Draw a parallelogram on two arrows from the origin. Keep the first arrow fixed and slide the tip of the second parallel to the first. A whole family of different control systems now sweeps out the same area.

#plate[
  #image("../art/linear-algebra-shear.svg", alt: "A three-by-two rectangle becomes a parallelogram as the upper left corner moves from (0, 2) to (2, 2). Both regions have area six.", width: 94%)
][The second vector gains $2/3$ of the first vector. The height above the base remains two units.]

== Area with an orientation

Let the arrows be $u=(a,c)$ and $v=(b,d)$. Suppose $u$ is nonzero. The vector $(-c,a)$ points a quarter turn counterclockwise from $u$ and has the same length $s=sqrt(a^2+c^2)$. Use $u/s$ and $(-c,a)/s$ as perpendicular unit axes. If $v$ has coordinates $(x,y)$ in these axes, then
$ s b=a x-c y, quad s d=c x+a y. $
Multiply the second equation by $a$ and subtract $c$ times the first. This gives $s(a d-b c)=s^2 y$. Thus the base times the *signed* perpendicular height is
$ s y=a d-b c=det mat(a,b;c,d). $

This number is the *determinant* of the two columns. Its absolute value is the usual area. Its sign records whether the second arrow lies to the left or right as you walk along the first. A zero first column or two parallel arrows give zero, as expected. For the drawing machine in Lesson 1 the determinant is $2 dot 2-(-1) dot 1=5$. One square unit of settings becomes five square units of drawing.

#block(breakable: false)[
== Which features survive in higher dimensions?

Try changing one column at a time in $a d-b c$. Doubling a column doubles the result. Replacing one arrow by a sum produces a sum of two determinants, with the other arrow fixed. Repeating an arrow makes the result zero. Finally, the standard axes in their usual order give one.
]

#idea[Three rules for a determinant][
  For $n$ columns in $RR^n$ seek a number $D(v_1,dots,v_n)$ with three properties.

  + It is linear in each column when all the others are fixed. This is *multilinearity*.
  + It is zero when two columns coincide. This is the *alternating* property.
  + It takes the value one on $e_1,dots,e_n$ in order.
]

Two consequences are immediate once we choose the right input. Put $u+v$ in two different slots. Expand using linearity and discard the repeated columns. In those two slots the equation becomes
$ 0=D(dots,u,dots,v,dots)+D(dots,v,dots,u,dots). $
Swapping columns reverses sign. Also, adding a multiple of another column leaves the answer unchanged. The extra term has two copies of that other column. This proves the shear property from the picture in every dimension.

== The rules force a unique answer

Expand each column of $A=(a_(i j))$ in the standard basis. In every resulting term we have selected one entry from each column. Selecting the same row twice puts identical standard vectors in two slots, killing that term. Thus the surviving choices must use every row exactly once.

A *permutation* $sigma$ is an ordering $sigma(1),dots,sigma(n)$ of $1,dots,n$. Let $N(sigma)$ count its inversions, pairs $j<k$ with $sigma(j)>sigma(k)$. Swapping neighboring entries changes the inversion count by one. The other entries keep their total number of inversions with this pair. Sorting by repeatedly swapping inverted neighbors takes exactly $N(sigma)$ such swaps.

It follows that the determinant on standard vectors in this order is $(-1)^(N(sigma))$. The expansion gives the only possible formula
$ det A=sum_sigma (-1)^(N(sigma)) product_(j=1)^n a_(sigma(j),j). $

#block(breakable: false)[
Does this formula actually work? Every term uses exactly one factor from each column, so the sum is multilinear. Only the identity ordering survives on the identity matrix. For two equal columns, pair each selection with the one swapping their chosen rows. The products agree and the signs are opposite. Indeed swapping positions $j<k$ takes $k-j$ neighboring swaps one way and $k-j-1$ back, an odd total. All terms cancel. This proves existence as well as uniqueness.
]

#worked[Read a term in three dimensions][
  The ordering $(3,1,2)$ picks $a_(3 1) a_(1 2) a_(2 3)$. Its inversions are the pairs of positions $(1,2)$ and $(1,3)$, so the term is positive. For a triangular matrix only the diagonal product can contribute. In the upper triangular case a nonzero term needs $sigma(j)<=j$ for every $j$. The row indices and column indices have equal sums, forcing equality everywhere.
]

The formula gives a proof tool. For actual computation the number of selections grows from $3! =6$ to $10! =3 628 800$. We will use elimination to avoid listing them.

#practice[
+ Find the signed and ordinary areas for $u=(1,3)$ and $v=(2,1)$. Which side of $u$ contains $v$?
+ Replace $u$ by $u-4v$ in the first problem. Predict the determinant and verify by direct calculation.
+ Assume $det[u,v]=7$. Compute $det[2u+v,u-3v]$ using multilinearity.
+ List the six row selections for a three-by-three matrix. Give their signs by counting inversions.
+ Show that multiplying an entire $n$-by-$n$ matrix by $c$ multiplies its determinant by $c^n$. Why is the determinant generally nonlinear as a function of the entire matrix?
+ Prove directly from the three rules that a dependent list of columns has zero determinant.
][
+ $1 dot 1-2 dot 3=-5$. The area is $5$. The negative sign puts $v$ on the right of the directed first arrow.
+ A multiple of the other column can be added freely. The result should stay $-5$. The new first column is $(-7,-1)$, giving $-7-2(-1)=-5$.
+ Repeated columns contribute zero. The remaining terms are $-6det[u,v]+det[v,u]=-42-7=-49$.
+ The lists $123,132,213,231,312,321$ have inversion counts $0,1,1,2,2,3$. Thus the signs in that order are $+,-,-,+,+,-$.
+ Factor $c$ from each column separately, obtaining $n$ factors. For $n>1$, doubling $I$ gives determinant $2^n$ while a linear function taking $I$ to one would give two.
+ A nontrivial relation allows one column to be written as a combination of the others. Expand that column. Every resulting determinant repeats a column and vanishes. A zero column already gives zero by linearity.
]

= Computing with determinants

Two machines act in succession. If one preserves orientation and triples areas while the next reverses orientation and halves areas, their combined signed factor should be $-3/2$. To justify this prediction we need a rule for the determinant of a product.

== Fix one machine

For a fixed square $A$ consider the function of columns
$ F(v_1,dots,v_n)=det[A v_1,dots,A v_n]. $
Linearity of $A$ and multilinearity of the determinant make $F$ multilinear. Equal input columns give equal output columns, so it is alternating. Its value at the standard basis is $det A$.

Recall the expansion proof in Lesson 9. Without normalization every term picks up the same factor, the value at the standard basis. This works even when that value is zero. Taking the $v_j$ to be the columns of $B$ proves
$ det(A B)=det(A)det(B). $

If $A$ is invertible then $1=det(A)det(A^(-1))$, so $det A$ is nonzero. If $A$ is singular its columns are dependent, giving zero. This supplies an additional test for invertibility and shows that the determinant of the inverse is the reciprocal determinant.

== From columns to rows

Transposing exchanges the row and column choices in a determinant term. If column $j$ chose row $sigma(j)$, column $sigma(j)$ of the transpose now chooses row $j$. The resulting permutation is the inverse of $sigma$. Each inverted pair $j<k$ corresponds to the inverted pair $sigma(k)<sigma(j)$ in the inverse ordering. The inversion counts agree and so do the products of selected entries. Therefore
$ det(A^top)=det A. $
Every column rule now has a row version.

#plate[
  #table(columns: (1.65fr,1fr),
    [Operation on rows], [New determinant],
    [Exchange two rows], [$-D$],
    [Multiply one row by $c$], [$c D$],
    [Add a multiple of another row], [$D$],
  )
][Keep the original determinant $D$ distinct from the value after a row operation. Dividing a pivot row changes the value.]

#worked[Eliminate without scaling any rows][
  Consider
  $ A=mat(2,0,1;1,3,2;0,4,1). $
  Subtract half of row one from row two. The new second row is $(0,3,3/2)$. Subtract $4/3$ of this row from the last row. That leaves $(0,0,-1)$. Both steps preserve the determinant. The final triangular matrix gives $2 dot 3 dot (-1)=-6$.
]

The geometric meaning extends to a box with slanting edges. A square matrix sends the unit cube to the parallelepiped whose edges are its columns. Exchanging coordinate axes preserves ordinary volume, stretching a coordinate by $c$ scales it by $abs(c)$, and shearing leaves each slice perpendicular to the unchanged coordinate translated with its size intact. In three dimensions the last claim follows by stacking equal-area slices. The same slicing argument works for higher dimensional volume. Elimination factors an invertible transformation into these elementary changes, giving volume factor $abs(det A)$. A singular map collapses the box into a lower-dimensional subspace.

== Expand along a sparse row

Delete row $i$ and column $j$. The remaining smaller determinant is the *minor* $M_(i j)$, and $C_(i j)=(-1)^(i+j) M_(i j)$ is the *cofactor*.

#plate[
  #image("../art/linear-algebra-minor.svg", alt: "Selecting entry (1, 3) removes row one and column three, leaving rows (1, 3) and (0, 4) with determinant four.", width: 87%)
][Selecting $a_(1 3)$ leaves just rows two and three and columns one and two available. Their minor is $4$.]

Group the terms in the permutation formula by the entry selected in row $i$. To see the sign, move the selected row and column to the front by neighboring swaps. There are $(i-1)+(j-1)$ swaps. The selections using the top left entry now leave precisely the smaller determinant, with the remaining rows and columns still in order. Undoing the swaps contributes $(-1)^(i+j)$. This proves expansion along any fixed row,
$ det A=sum_(j=1)^n a_(i j) C_(i j). $
For the displayed example, row one gives $2(3-8)-0+1(4-0)=-6$. Column expansion follows by transposition.

== Extract one unknown

Suppose $A x=b$ and $det A!=0$. Replace column $j$ by $b=sum_k x_k a_k$, writing $a_k$ for a whole column. In the expansion of this column every term repeats a column except the one with $k=j$. Therefore the replaced matrix $A_j (b)$ satisfies
$ det A_j (b)=x_j det A. $
Dividing gives *Cramer's rule*. For $2x+y=5$, $4x+3y=11$, it gives $x=(15-11)/(6-4)=2$. The formula describes how each solution depends on the entries. Reusing a triangular factorization is generally faster for a large system.

#block(breakable: false)[
#worked[One formula for all the unknowns][
  Expand $det A_j (b)$ down the replacement column. Deleting that column makes the cofactors independent of $b$. Thus
  $ (det A)x_j=sum_(i=1)^n C_(i j)b_i. $
  The index $j$ labels the output coordinate even though it is the column index of $C$. Therefore the inverse of an invertible matrix is the *transpose* of the cofactor matrix divided by $det A$. For the two equations above the cofactor matrix is
  $ C=mat(3,-4;-1,2), quad A^(-1)=1/2 mat(3,-1;-4,2). $
  Compare this with the elimination answer in Lesson 8.
]
]

If the determinant vanishes, the equation relating determinants still holds for any actual solution. A nonzero replacement determinant then proves inconsistency. Having all replacement determinants zero may still leave no solution. For example, starting with the two-by-two zero matrix never gives a nonzero determinant from a single column replacement, yet any nonzero target is impossible.

#practice[
+ Compute $det mat(0,2,1;3,1,0;0,0,4)$ by elimination. Keep track of the sign.
+ Check the preceding answer by expanding down a column with two zeros.
+ An invertible $3$-by-$3$ matrix $B$ has determinant $-2$. Find $det(3 B^top B^(-1))$.
+ Use Cramer's rule to find $y$ when $2x+3y=1$ and $x-y=4$. Verify by substitution.
+ Show that a real matrix $Q$ satisfying $Q^top Q=I$ and having the same number of rows and columns has determinant one or negative one. Give examples of both signs.
+ A parallelepiped has edges $(2,0,1),(1,3,0),(0,2,1)$ from one corner. Find its volume. A linear map sends it to a solid of volume four. What can you deduce about the determinant of the map?
][
+ Exchanging the first two rows gives an upper triangular matrix with diagonal $3,2,4$. The exchange reverses sign, so the original determinant was $-24$.
+ The only nonzero entry in column one is the three in row two. Its cofactor is $-(2 dot 4-0)=-8$. The product is $-24$.
+ Factoring out the scalar from three columns gives $3^3$. The remaining factors are $det B=-2$ and its reciprocal, so the answer is $27$.
+ The coefficient determinant is $-2-3=-5$. The replacement determinant for $y$ is $8-1=7$, so $y=-7/5$. Then $x=4+y=13/5$ and $2x+3y=(26-21)/5=1$.
+ The product rule and transpose rule give $(det Q)^2=1$. The identity has determinant one. Negating just its first column preserves $Q^top Q=I$ and gives determinant negative one.
+ The column matrix has first row $(2,1,0)$. Expansion yields $2(3)-1(0-2)=8$, so the volume is eight. The absolute determinant of the linear transformation must be $4/8=1/2$. A reflection can change its sign without changing the result's volume.
]

= Change the coordinates, keep the map

Record the same sound from two microphones. One description of a sample gives the two readings. A second description gives their average and half their difference. If both readings rise by one, the second description changes in just one place. A good coordinate system separates changes that tend to happen together.

#plate[
  #image("../art/linear-algebra-coordinates.svg", alt: "Starting at zero, two copies of (1, 1) followed by (1, −1) give the vector (3, 1).", width: 78%)
][The readings $(3,1)$ consist of two common units $b_1=(1,1)$ and one difference unit $b_2=(1,-1)$.]

Call this ordered basis $B=(b_1,b_2)$ and the standard basis $E$. For the same vector $v$ we have
$ [v]_E=vec(3,1), quad [v]_B=vec(2,1). $
The entries in the second column of numbers are the coefficients in $v=2b_1+b_2$. An ordered basis works like a set of directions with chosen units. Reordering those directions reorders the coordinate list.

== Conversion has a direction

Write $P$ for the matrix whose columns are the new basis vectors in the old coordinates. Multiplying $P$ by a list of coefficients forms the corresponding linear combination. Therefore
$ [v]_E=P[v]_B, quad [v]_B=P^(-1)[v]_E. $
Here the columns of $P$ are independent and span, so $P$ is invertible. In the microphone example
$ P=mat(1,1;1,-1), quad P^(-1)=1/2 mat(1,1;1,-1). $
Check the direction by asking where the list $(1,0)$ must go. In the new basis this list means $b_1$. The matrix taking it to the original axes must have first column $(1,1)$.

For two arbitrary bases $B,C$ write $P_B$ and $P_C$ for their column matrices in one reference basis. Travel first to that reference system and then to $C$. The combined conversion is
$ [v]_C=P_C^(-1) P_B [v]_B. $

#worked[Changing the origin of a polynomial expansion][
  In polynomials of degree at most two use $E=(1,t,t^2)$ and $B=(1,t-1,(t-1)^2)$. The columns of the conversion matrix are the ordinary power coefficients of the new basis.
  $ P=mat(1,-1,1;0,1,-2;0,0,1). $
  To convert $t^2+2t+3$ into $B$ coordinates, solve $P x=(3,2,1)$. From the bottom, $x_3=1$, $x_2=4$, $x_1=6$. Indeed $6+4(t-1)+(t-1)^2$ expands to the given polynomial. Its value at $t=1$ is now visible in the first coordinate.
]

== Convert before and after a transformation

Let $T$ mix the two readings by $T(x,y)=(2x+y,x+2y)$. In standard coordinates its matrix is $A=mat(2,1;1,2)$. To feed it coefficients in $B$, convert them using $P$, apply $A$, then convert the result back using $P^(-1)$. Writing $D$ for the matrix of the same map in $B$, we obtain
$ D=P^(-1) A P. $

#plate[
  #image("../art/linear-algebra-switch.svg", alt: "From (2, 1) in the new basis, D gives (6, 1). The longer route converts to (3, 1), applies A to obtain (7, 5), then converts back to (6, 1).", width: 91%)
][Read from the lower left. The short route along the bottom and the three-step route around the top give the same new coordinates.]

An even quicker route calculates the columns of $D$ directly. We have $T(b_1)=3b_1$ and $T(b_2)=b_2$. Their coordinate lists give
$ D=mat(3,0;0,1). $
The common sound triples. The difference signal passes through unchanged. For input $(3,1)$ the average rises from two to six, and the half difference remains one. Converting back gives readings $(7,5)$.

== What survives a change of basis?

Matrices related by $D=P^(-1) A P$ for invertible $P$ are called *similar*. The relation $A P=P D$ says in symbols that both routes to a standard output agree. The determinant is unchanged because the two conversion determinants multiply to one. The rank is unchanged because the input conversion reaches every input and the output conversion takes a basis of the image to another basis of equal size.

The same cancellation shows $D^k=P^(-1) A^k P$ for positive integer $k$. In our example repeated mixing just raises three to the $k$th power on the common channel. The possibility of finding such simple coordinates for a general matrix leads to the eigenvector problem.

For a map between different spaces the input and output bases can change independently. With input conversion $P$ and output conversion $Q$ from new to old coordinates, the new matrix is $Q^(-1) A P$. For a square $A$ the determinant becomes $(det A) frac(det P, det Q)$. Equal conversion determinants preserve it. In particular this always happens for a change of basis with $P=Q$.

#block(breakable: false)[
#worked[Report the output in different units][
  Record the inputs as average and half difference, then apply the mixer. This time both output channels are read directly in units twice as large as the input units. Input conversion is $P$, while output conversion to original units is $Q=2I$. Thus the display reports
  $ Q^(-1) A P=1/2 mat(3,1;3,-1). $
  For the list $(2,1)$ this gives $(7/2,5/2)$, the correct readings in larger units. Its determinant is $-3/2$ while $det A=3$. These numbers describe different choices of units and orientation between the two ends of the experiment.
]
]

#practice[
+ Express the pair $(4,-2)$ in the microphone basis. Reconstruct the pair from its new coordinates.
+ Let $C=((1,0),(1,2))$. Convert $[v]_B=(3,2)$ from the microphone basis to $C$.
+ Write $2t^2-3t+4$ in the shifted polynomial basis. Check by expansion.
+ For $S(x,y)=(y,x)$ find its matrix in the microphone basis by following each basis vector. Explain $S^2$.
+ Apply the mixing map $T$ four times to $(3,1)$ using the simple coordinates. Find a formula valid for $k$ applications.
+ Define the trace of a square matrix as the sum of its diagonal entries. Show that $tr(A B)=tr(B A)$ for square matrices of equal size. Deduce that similar matrices have equal trace.
][
+ The average is $(4-2)/2=1$ and the half difference is $(4+2)/2=3$. The reconstruction $b_1+3b_2=(4,-2)$ confirms the list $(1,3)$.
+ First convert to the standard pair $3(1,1)+2(1,-1)=(5,1)$. Now solve $a+b=5$ and $2b=1$. This gives $[v]_C=(9/2,1/2)$.
+ Back substitution in $P x=(4,-3,2)$ gives $x_3=2$, $x_2=1$, $x_1=3$. Expansion of $3+(t-1)+2(t-1)^2$ yields $2t^2+(1-4)t+3-1+2$, as required.
+ The swap fixes $(1,1)$ and negates $(1,-1)$, giving $diag(1,-1)$. Applying it twice squares both factors to one, so $S^2$ is the identity.
+ The input list is $(2,1)$ in $B$. It becomes $(2 dot 3^k,1)$, giving readings $(2 dot 3^k+1,2 dot 3^k-1)$. At $k=4$ this gives $(163,161)$.
+ Summing diagonal entries gives $sum_i sum_j a_(i j)b_(j i)$. Exchange the finite sums and reverse the scalar factors to get $tr(B A)$. Apply this to $P^(-1)$ and $A P$ to obtain $tr(P^(-1) A P)=tr(A P P^(-1))=tr A$.
]

= Length, angle, and the closest point

A point $v$ is off a straight track through the origin. The track runs along a nonzero vector $u$. Which position $t u$ is closest to the point? In the plane you can draw the perpendicular. We want a calculation that works just as well for a thousand coordinates.

#plate[
  #image("../art/linear-algebra-projection.svg", alt: "A right triangle has base p along the track, altitude r equal to v minus p, and hypotenuse v from the origin to the given point.", width: 88%)
][The track is drawn horizontally. The displacement $v$ splits into the along-track part $p$ and a perpendicular remainder $r$.]

== Inner products measure alignment

For real coordinate columns define the *dot product* and *Euclidean norm* by
$ ⟨u,v⟩=u^top v=sum_(i=1)^n u_i v_i, quad norm(v)=sqrt(⟨v,v⟩). $
The norm is length by repeated use of the Pythagorean theorem. The dot product is symmetric and linear in each argument. Its value on $v,v$ is positive except when $v=0$, since it is a sum of squares.

These three properties define a real *inner product* on any real vector space. For instance, on pairs one may choose $⟨u,v⟩=4u_1v_1+u_2v_2$ if changes in the first coordinate should count twice as much in length. Once an inner product is chosen it fixes the meaning of length and distance. In this book coordinate examples use the ordinary dot product unless stated otherwise.

Call $u,v$ *orthogonal* when $⟨u,v⟩=0$, written $u perp v$. Expanding the square gives
$ norm(u+v)^2=norm(u)^2+2⟨u,v⟩+norm(v)^2. $
The middle term vanishes exactly when the Pythagorean identity holds. For ordinary arrows this agrees with perpendicularity. The zero vector is orthogonal to every vector.

== Drop the perpendicular by solving one equation

Require $r=v-t u$ to be orthogonal to $u$. Then
$ 0=⟨u,v-t u⟩=⟨u,v⟩-t⟨u,u⟩. $
Since $u$ is nonzero, the unique candidate for the closest point, or *orthogonal projection*, is
$ p=(⟨u,v⟩)/(⟨u,u⟩) u. $
To prove minimality, compare $p$ with any point $w$ on the line. We have $v-w=r+(p-w)$ and the two summands are orthogonal. Hence
$ norm(v-w)^2=norm(r)^2+norm(p-w)^2. $
The second term is nonnegative and vanishes only at $w=p$. This also proves uniqueness.

#worked[Project onto a tilted track][
  Let $u=(2,1)$ and $v=(1,3)$. The numerator is $2+3=5$, and the denominator is $4+1=5$. Thus $p=u=(2,1)$. The remainder $(-1,2)$ has dot product $-2+2=0$ with the track direction. The distance to the line is $sqrt(5)$. Replacing $u$ by $2u$ halves the coefficient and gives the same point.
]

== Two inequalities from the same picture

The decomposition $v=p+r$ gives $norm(p)^2<=norm(v)^2$. Substitute the projection formula, multiply by $norm(u)^2$ and take square roots.
$ abs(⟨u,v⟩)<=norm(u) norm(v). $
This is the *Cauchy–Schwarz inequality*. For $u!=0$ equality means $r=0$, so $v$ is a multiple of $u$. When $u=0$ both sides vanish as well. Thus equality is equivalent to dependence of the pair.

For nonzero $u,v$ the ratio $⟨u,v⟩/(norm(u) norm(v))$ lies between $-1$ and $1$. Define their angle $theta$ in $[0,pi]$ by taking this ratio as $cos theta$. In the plane it is signed projection length divided by the length of $v$, the familiar cosine. Positive dot products mean acute angles or coincident directions. Negative values mean obtuse angles or opposite directions.

#block(breakable: false)[
Now use the upper bound on the dot product in the earlier expansion. We get
$ norm(u+v)^2<=(norm(u)+norm(v))^2. $
Square roots yield the *triangle inequality*. A direct trip is at most as long as a trip in two stages. Equality for nonzero vectors requires them to point in the same direction.
]

#idea[The transpose transfers a measurement][
  With ordinary dot products, $⟨A x,y⟩=(A x)^top y=x^top A^top y=⟨x,A^top y⟩$. To test the output against $y$, we can instead test the input against $A^top y$. This identity will explain the equations for fitting data.
]

#practice[
+ Find the length of $(2,-1,2)$ and a unit vector in its direction. Which vectors $(a,b,c)$ are perpendicular to it?
+ Project $v=(4,0,2)$ onto the line spanned by $u=(1,1,1)$. Check perpendicularity and give the distance.
+ Find the angle between $(1,1,0)$ and $(0,1,1)$. What happens to the angle if the second vector is negated?
+ Use Cauchy–Schwarz to show $(a+b+c)^2<=3(a^2+b^2+c^2)$. When does equality hold?
+ With the weighted inner product in the text, find the closest multiple of $(1,1)$ to $(1,0)$. Compare the ordinary projection.
+ Prove the reverse triangle inequality $abs(norm(x)-norm(y))<=norm(x-y)$ by considering a two-stage trip.
][
+ The length is $sqrt(4+1+4)=3$, so $(2/3,-1/3,2/3)$ has length one. Orthogonality requires $2a-b+2c=0$, the plane $b=2a+2c$.
+ The coefficient is $(4+0+2)/3=2$. The projection is $(2,2,2)$ and the residual $(2,-2,0)$ has coordinate sum zero, hence dot product zero with $u$. Its length is $sqrt(8)=2sqrt(2)$.
+ The dot product is one and each norm is $sqrt(2)$. The cosine is $1/2$, giving $pi/3$ or $60°$. Negation changes the cosine to $-1/2$ and the angle to $2pi/3$ or $120°$.
+ Apply the inequality to $(a,b,c)$ and $(1,1,1)$ and square both nonnegative sides. Equality requires a multiple of $(1,1,1)$, precisely $a=b=c$.
+ The weighted coefficient is $4/(4+1)=4/5$, giving $(4/5,4/5)$. The ordinary coefficient is $1/2$. Greater weight on the first coordinate moves the closest point toward a first coordinate of one.
+ Write $x=(x-y)+y$. The triangle inequality gives $norm(x)-norm(y)<=norm(x-y)$. Exchange the two vectors and use $norm(y-x)=norm(x-y)$ to bound the opposite difference too. Together these bound the absolute value.
]

= Perpendicular coordinates and QR

If the axes of a coordinate system point in awkward directions, finding coordinates requires a system of equations. With perpendicular unit axes we can read each coordinate independently by taking one dot product. How can we build such axes for a tilted plane in three dimensions?

== An orthonormal list

A list $q_1,dots,q_k$ is *orthonormal* if each member has norm one and $⟨q_i,q_j⟩=0$ for every $i!=j$. Take the inner product of $v=sum_j c_j q_j$ with $q_i$. All terms vanish except $c_i ⟨q_i,q_i⟩=c_i$. This proves both independence and the coordinate formula.

Write $W$ for their span. For any vector $v$, even one outside $W$, form the combination
$ p=sum_(i=1)^k ⟨q_i,v⟩ q_i. $
For each $q_j$ we get $⟨q_j,v-p⟩=0$. By linearity the remainder is perpendicular to every vector in $W$. We write $v-p in W^perp$ and call $W^perp$ the *orthogonal complement* of $W$.

#idea[Projection onto a subspace][
  The closest vector in $W$ is $p$. For any $w in W$, the two parts of $v-w=(v-p)+(p-w)$ are orthogonal, so
  $ norm(v-w)^2=norm(v-p)^2+norm(p-w)^2. $
  The distance is minimized exactly at $w=p$. Uniqueness ensures every orthonormal basis of the same subspace gives the same projection.
]

For the ordinary dot product, place the unit vectors in a matrix $Q$. Then $Q^top Q=I_k$ and $p=Q Q^top v$. If the columns fill the entire space, $Q Q^top=I$ as well and $Q$ is an *orthogonal matrix*. For a smaller orthonormal list, $Q Q^top$ projects onto a proper subspace. In either case
$ norm(Q x)^2=x^top Q^top Q x=x^top x, $
so $Q$ preserves the lengths of its input vectors.

== Manufacture orthonormal axes

Start with an independent list $a_1,dots,a_k$ and take $q_1=a_1/norm(a_1)$. Remove from $a_2$ its projection on $q_1$ and scale the remainder to length one.

#plate[
  #image("../art/linear-algebra-gram.svg", alt: "Project a₂ onto the horizontal line spanned by a₁. Subtract the projected vector to leave the vertical remainder w₂.", width: 82%)
][Subtracting the part along $a_1$ leaves a vector $w_2$ perpendicular to $a_1$. Its direction gives the next unit axis.]

Proceed in order. At step $j$ remove the projection onto all the unit axes already built.
$ w_j=a_j-sum_(i=1)^(j-1) ⟨q_i,a_j⟩q_i, quad q_j=w_j/norm(w_j). $
This is the *Gram–Schmidt process*. After each step the new axes span the same space as the original columns seen so far. Indeed $w_j$ is a combination of $a_j$ and earlier axes, and the formula can be reversed to recover $a_j$. Independence ensures $w_j!=0$, because a zero remainder would put $a_j$ in the earlier span. The projection argument proves orthogonality at every step. For a dependent list, discard each zero remainder and continue.

#worked[Find a plane and its closest point][
  Let $a_1=(1,1,0)$ and $a_2=(1,1,2)$. First $q_1=1/sqrt(2) (1,1,0)$. The coefficient $⟨q_1,a_2⟩=sqrt(2)$ gives projection $(1,1,0)$. Thus $w_2=(0,0,2)$ and $q_2=(0,0,1)$.

  For $v=(3,1,4)$ the coefficients are $4/sqrt(2)$ and $4$. Hence $p=(2,2,4)$, leaving $v-p=(1,-1,0)$. Its dot products with both original columns vanish. The distance to the plane is $sqrt(2)$.
]

== What the process records

Rearrange the formula for $w_j$. Every $a_j$ is a combination of $q_1,dots,q_j$ whose last coefficient is $norm(w_j)$. In matrix form this gives the *reduced QR factorization* of a matrix $A$ with independent columns.
$ A=Q R, quad R=Q^top A. $
Here $Q$ has orthonormal columns and $R$ is square upper triangular with positive diagonal entries. In our example
$ mat(1,1;1,1;0,2)=
 mat(1/sqrt(2),0;1/sqrt(2),0;0,1)
 mat(sqrt(2),sqrt(2);0,2). $

Since $R$ is invertible, $A$ and $Q$ have the same column space. The triangular matrix keeps track of the difference between coordinates in the old columns and the new unit axes. To write the projection $p$ as $A x$, solve $R x=Q^top v$. For the example, $2x_2=4$ gives $x_2=2$ and $sqrt(2)(x_1+x_2)=4/sqrt(2)$ gives $x_1=0$. Indeed $p=2a_2$.

#practice[
+ Check that $1/sqrt(5) (1,2)$ and $1/sqrt(5) (-2,1)$ are orthonormal. Find the coordinates of $(3,1)$ in these axes.
+ Use Gram–Schmidt in order on $(1,0,1)$ and $(1,1,1)$. Find the resulting $Q$ and $R$.
+ For the plane in the worked example find the projection matrix $Q Q^top$. Where does it send $(a,b,c)$?
+ Prove $P^top=P$ and $P^2=P$ for $P=Q Q^top$ with $Q^top Q=I$. Interpret the second property.
+ Apply the process to $(1,0),(2,0),(1,1)$, discarding zero remainders. Explain what information a zero remainder provides.
+ Prove that an orthonormal list in $RR^n$ can be extended to an orthonormal basis. Deduce $dim W+dim W^perp=n$ for any subspace $W$.
][
+ Both squared lengths are $(1+4)/5=1$ and the dot product is $(-2+2)/5=0$. The two dot products with $(3,1)$ give $5/sqrt(5)=sqrt(5)$ and $-5/sqrt(5)=-sqrt(5)$.
+ The first axis is $1/sqrt(2) (1,0,1)$. Subtracting its multiple $sqrt(2)$ leaves $(0,1,0)$, already a unit vector. Take these axes as the columns of $Q$. The first original column is $sqrt(2)q_1$, the second is $sqrt(2)q_1+q_2$, hence $R=mat(sqrt(2),sqrt(2);0,1)$.
+ The matrix is $mat(1/2,1/2,0;1/2,1/2,0;0,0,1)$. The first two coordinates are replaced by their common average $(a+b)/2$. The third stays $c$, as required for projection onto $x=y$.
+ Transposing the product reverses the factors and transposes each one, restoring $Q Q^top$. In $P^2=Q(Q^top Q)Q^top$ the middle factor is the identity. A second projection fixes a vector already in the subspace.
+ Keep $(1,0)$. Subtracting twice this axis from the second vector leaves zero, showing dependence on the earlier list. The last vector leaves $(0,1)$. Together the two retained unit axes span the plane.
+ Extend the independent list to an ordinary basis and apply Gram–Schmidt. The initial orthonormal vectors are unchanged. Start specifically with an orthonormal basis of $W$. The remaining axes lie in $W^perp$, and any vector in $W^perp$ has zero coefficient on the initial axes by the dot product formula. The remaining axes therefore form a basis of $W^perp$, proving the dimension sum.
]

= Four spaces in a measurement problem

A survey team measures the height changes along three directed paths. If the heights at three landmarks are $x_1,x_2,x_3$, the readings are the final height minus the initial height for each path.

#plate[
  #image("../art/linear-algebra-levels.svg", alt: "Arrows from 1 to 2 and 2 to 3 carry height differences x₂ minus x₁ and x₃ minus x₂. The direct arrow from 1 to 3 carries x₃ minus x₁.", width: 88%)
][The change on the direct path must equal the sum of the two changes via landmark 2.]

Writing the changes in the order shown by the two short paths and then the direct path gives
$ A x=mat(-1,1,0;0,-1,1;-1,0,1)vec(x_1,x_2,x_3). $
Two difficulties are already visible. Raising all three landmarks by the same amount leaves every reading unchanged. Also, a list of three readings may violate the path sum and be impossible. One difficulty concerns inputs and the other concerns outputs.

== Start in the input space

For any real $m times n$ matrix $A$, the *row space* $row A$ is the span of the rows, viewed as vectors in $RR^n$. The kernel consists precisely of vectors orthogonal to every row, since each entry of $A x$ is one such dot product. Thus
$ ker A=(row A)^perp. $
The dimension of $W^perp$ is $n-dim W$ in $RR^n$. Indeed an orthonormal basis of $W$ can be extended to one of the entire space, and the remaining axes form the desired basis. We also have $(W^perp)^perp=W$ since the left side contains $W$ and has the same dimension.

By rank-nullity, $dim ker A=n-rank A$. Combining this with the row space identity gives
$ dim row A=n-dim ker A=rank A=dim col A. $
Here $col A$ denotes the column space. The equality of row rank and column rank is quite striking for a tall matrix. A hundred readings of five variables can involve at most five independent rows.

== Move to the output space

Transposing exchanges columns and rows. Apply the same argument to $A^top$ to obtain
$ ker A^top=(col A)^perp, quad col A=(ker A^top)^perp. $
The space $ker A^top$ is called the *left kernel* because $A^top y=0$ means $y^top A=0^top$. If $r=rank A$, its dimension is $m-r$.

#plate[
  #image("../art/linear-algebra-subspaces.svg", alt: "The input splits into an r-dimensional row space and a kernel of dimension n minus r. The row space maps bijectively to the r-dimensional column space. Its perpendicular complement in the output has dimension m minus r.", width: 95%)
][Each side splits into two orthogonal subspaces. The map kills the bottom part of the input. Every attainable output lies in the top part on the right.]

Every input splits uniquely into its row-space projection and a remainder in the kernel. The output depends entirely on the projection. Conversely the map restricted to the row space has trivial kernel. A vector in both subspaces would be perpendicular to itself and therefore zero. So the restriction takes the row space bijectively onto the column space.

#idea[Exact consistency test][
  The system $A x=b$ is consistent if and only if $y^top b=0$ for every $y$ with $A^top y=0$. The forward implication follows by multiplying $A x=b$ by $y^top$. The reverse follows because $b$ then belongs to $(ker A^top)^perp=col A$. It suffices to test a basis of the left kernel.
]

#worked[Return to the survey][
  The first two rows of the survey matrix are independent and sum to the third. Thus $rank A=2$. Its kernel is the line spanned by $(1,1,1)$, and its row space is the plane $x_1+x_2+x_3=0$. A left-kernel basis is $(1,1,-1)$ because row one plus row two minus row three vanishes.

  Readings $(2,3,6)$ fail the test since $2+3-6=-1$. Readings $(2,3,5)$ pass. One set of heights is $(0,2,5)$. Every other set adds a common constant. To obtain the unique solution in the row space subtract the mean $7/3$ from all three heights. This gives $(-7/3,-1/3,8/3)$.
]

The row-space solution also has least norm. Every other solution adds a kernel vector perpendicular to it and hence adds the square of that vector's length to the squared norm. For the survey this amounts to choosing the zero reference so that the average height is zero.

== A row is a linear measurement

A linear map to the scalars is a *linear functional*. In coordinates each one is a row $c^top$, and its value on $x$ is $c^top x$. The set of all such functionals forms the *dual space* under addition and scalar multiplication of outputs. Without coordinates a functional is specified by its values on a basis, just as any linear map is.

Which linear measurements of an unknown $x$ can be recovered from $A x$ alone? Precisely those whose rows lie in the row space. Indeed if $c=A^top y$, then $c^top x=y^top A x$. Conversely a recoverable measurement must agree on inputs that differ by a kernel vector, so $c$ is orthogonal to $ker A$. This puts $c$ in $row A$. The missing absolute heights still allow us to compute any weighted combination whose weights sum to zero.

== The dual basis reads off coordinates

Choose an ordered basis $B=(b_1,dots,b_n)$. For each index define a functional $f_i$ that reads off coefficient $i$ in this basis. Then $f_i (b_i)=1$ and $f_i (b_j)=0$ for $j!=i$. Every functional $g$ is a linear combination of these readers. In fact
$ g=sum_(i=1)^n g(b_i)f_i $
because the two sides agree on each basis vector. Evaluating on $b_j$ recovers the coefficient of $f_j$, proving uniqueness. Thus the $f_i$ form a basis of the dual space, called the *dual basis*.

#block(breakable: false)[
#worked[Read the common sound][
  In the microphone basis of Lesson 11, the first reader is the row $(1/2,1/2)$ and the second is $(1/2,-1/2)$. Stacking the rows gives $P^(-1)$ because the readers extract the new coordinates. A functional reporting twice the first original reading has values two and two on $b_1,b_2$. Accordingly it equals $2f_1+2f_2$, the row $(2,0)$.
]
]

#practice[
+ A matrix with eight rows and five columns has rank three. Give the dimensions of all four spaces and the ambient space for each.
+ Find bases for all four spaces of $A=mat(1,2,0;2,4,0)$.
+ Give a left-kernel certificate that $A x=(3,5)$ is impossible for the preceding matrix. Which targets are possible?
+ For the survey, decide whether $x_1-2x_2+x_3$ and $x_1+x_2$ are recoverable. Express any recoverable measurement using readings.
+ Readings $(4,-1,3)$ pass the survey test. Find all height triples and identify the least-norm one. Check by computing the squared length of a general solution.
+ Given $r=rank A$, prove that the map $A^top$ sends $col A$ bijectively onto $row A$. How do the kernel and left kernel change in the transposed diagram?
][
+ The row space and kernel lie in $RR^5$ and have dimensions three and $5-3=2$. The column space and left kernel lie in $RR^8$ and have dimensions three and $8-3=5$.
+ The first row spans the row space and $(1,2)$ spans the column space. The equation $x_1+2x_2=0$ leaves basis $(-2,1,0),(0,0,1)$ for the kernel. The left kernel has basis $(-2,1)$ because the second row is twice the first.
+ For $y=(-2,1)$ we get $y^top A=0$ and $y^top b=-6+5=-1$. This contradicts consistency. All multiples of $(1,2)$ are possible because this vector is a column and spans the image.
+ The first coefficient sum is zero and the expression equals the second reading minus the first. The second coefficient sum is two. Adding one to every height leaves the data unchanged while increasing $x_1+x_2$ by two.
+ Put $x_1=t$. Then $x=(t,t+4,t+3)$. The average is zero for $t=-7/3$, giving $(-7/3,5/3,2/3)$. Directly, the squared norm is $3t^2+14t+25=3(t+7/3)^2+26/3$, minimized at this value.
+ Since $ker A^top=(col A)^perp$, the restriction to $col A$ is injective. Its image lies in $row A$. Both spaces have dimension $r$, so the restriction is onto. Transposing exchanges the kernel and left kernel.
]

= Fitting inconsistent data

At times $0,1,2$ a moving marker is recorded at heights $1,3,2$. We want one line $h(t)=c+d t$ summarizing the motion. At time one a line must be halfway between its values at zero and two, which would give $3/2$ for a line through the first and last points. No line meets all three.

#plate[
  #image("../art/linear-algebra-fit.svg", alt: "Observations (0, 1), (1, 3), (2, 2) have vertical errors of negative one half, one and negative one half from the fitted line of intercept 1.5 and slope 0.5.", width: 84%)
][The segment at each time is a vertical error in height. Its length measures error in the recorded quantity while the times are held fixed.]

The columns of the model are the predicted heights from one unit of intercept and one unit of slope. Write
$ A=mat(1,0;1,1;1,2), quad x=vec(c,d), quad b=vec(1,3,2). $
The *residual* is $r=b-A x$. Our criterion is to minimize
$ norm(r)^2=(1-c)^2+(3-c-d)^2+(2-c-2d)^2. $
This is the sum of squared vertical errors. Squaring prevents cancellation between errors of opposite signs and gives large errors more influence. Another choice of error measure can produce a different answer.

== Why the normal equations work

As $x$ varies, $A x$ fills the column space of $A$. The closest *prediction* to $b$ is its orthogonal projection onto this subspace.

#block(breakable: false)[
A candidate $hat(x)$ gives the projection exactly when $b-A hat(x)$ is perpendicular to every column. In symbols,
$ A^top (b-A hat(x))=0. $

The resulting *normal equations* are
$ A^top A hat(x)=A^top b. $
]
They always have a solution because the projection belongs to the column space. They also give a direct check of global minimality. Every other prediction differs from the chosen one by a vector perpendicular to its residual. Thus
$ norm(b-A x)^2=norm(b-A hat(x))^2+norm(A(x-hat(x)))^2. $

#worked[Fit the line][
  Taking dot products of the model columns with each other and the data gives
  $ mat(3,3;3,5)vec(c,d)=vec(6,7). $
  Subtract the first equation from the second. Then $2d=1$ and $c=2-d=3/2$. The fitted heights are $(3/2,2,5/2)$ and the residual is $(-1/2,1,-1/2)$.

  The residual sums to zero and its dot product with $(0,1,2)$ is $1-1=0$. These two quick checks certify optimality. The squared error is $1/4+1+1/4=3/2$. The line joining the endpoints would give squared error $(3-3/2)^2=9/4$.
]

== Unique prediction or unique coefficients?

For any real matrix $A$,
$ ker(A^top A)=ker A. $
One inclusion follows by multiplication. For the other, if $A^top A z=0$, then $0=z^top A^top A z=norm(A z)^2$, forcing $A z=0$. Thus $A^top A$ is invertible exactly when the columns are independent. In that case
$ hat(x)=(A^top A)^(-1) A^top b. $
With dependent columns, every minimizer has the form $hat(x)+z$ for some $z in ker A$. Their predictions are identical. Lesson 14 identifies the unique minimizer with smallest norm as the one lying in the row space.

As an example, suppose we try to assign two separate intercepts $c_1,c_2$ in the formula $h(t)=c_1+c_2+d t$. This duplicates a column. The data still determine $c_1+c_2=3/2$ and $d=1/2$ at the optimum. The smallest squared norm occurs at $c_1=c_2=3/4$ because a departure by $s$ in opposite directions increases their squared sum by $2s^2$.

== Solve through QR

For independent columns use $A=Q R$. The projection is $Q Q^top b$, so it suffices to solve $R hat(x)=Q^top b$. This triangular solve avoids explicitly forming $A^top A$.

#worked[Center the times][
  In the line example, normalize the first column to $q_1=1/sqrt(3) (1,1,1)$. Removing the mean from the time column leaves $(-1,0,1)$ and hence $q_2=1/sqrt(2) (-1,0,1)$. The triangular system is
  $ mat(sqrt(3),sqrt(3);0,sqrt(2))vec(c,d)=
  vec(6/sqrt(3),1/sqrt(2)). $
  Back substitution gives $d=1/2$ and $c=3/2$ again. Subtracting the mean time made the second direction perpendicular to the constant column.
]

#idea[Match the criterion to the measurements][
  Positive weights $w_i$ give an objective $sum_i w_i r_i^2$. Multiply row $i$ of $A$ and entry $i$ of $b$ by $sqrt(w_i)$, then apply ordinary least squares. For integer weights this gives the same objective as repeating a reading $w_i$ times. Weighting a row means choosing how strongly its error should count.
]

#practice[
+ Fit a single constant $c$ to $(2,3,10)$ by least squares. Generalize to $n$ readings.
+ Fit a line to heights $(2,2,5)$ at times $0,1,2$. Give a residual check and the squared error.
+ Show that a least-squares line with an intercept always passes through the point of mean time and mean height.
+ In the opening example assign weight two to the middle measurement and weight one to the others. Find the new best line.
+ For the survey of Lesson 14 project the inconsistent reading $(2,3,6)$ onto the column space by removing its component along $(1,1,-1)$. Give one set of heights realizing the result.
+ Consider the model $A x=(x_1+2x_2,x_1+2x_2)$ with target $(1,5)$. Find every least-squares solution, then the one of smallest norm. Explain the two minimizations.
][
+ The one model column is $(1,1,1)$, giving $3c=2+3+10=15$ and $c=5$. For any $n>0$ the normal equation is $n c=sum_i b_i$. Thus the arithmetic mean minimizes squared deviation.
+ The normal equations have the same coefficient matrix as before, with right side $(9,12)$. Subtraction gives $2d=3$ and $c=3-d=3/2$. The residual $(1/2,-1,1/2)$ has zero sum and zero time-weighted sum. Its squared norm is $1/4+1+1/4=3/2$.
+ Orthogonality to the column of ones gives $sum_i (b_i-c-d t_i)=0$. Dividing by the number of readings yields $overline(b)=c+d overline(t)$, precisely the claimed incidence.
+ Adding a second copy of the middle row gives normal equations $4c+4d=9$ and $4c+6d=10$. Thus $d=1/2$ and $c=9/4-1/2=7/4$. The line moves upward by $1/4$ at every time.
+ The left-kernel component is $(-1/3)(1,1,-1)$ because the dot product is $-1$ and the squared length is three. Subtracting it gives $(7/3,10/3,17/3)$. Set the first height to zero, the second to $7/3$, and the last to $17/3$ to realize these changes.
+ The predicted pair must be constant, best at the mean three. Every pair $(3-2s,s)$ minimizes the residual. Its squared input norm is $5s^2-12s+9=5(s-6/5)^2+9/5$, smallest at $s=6/5$. Thus $(3/5,6/5)$ is the shortest input among all those with the best prediction $(3,3)$.
]

= Directions a map preserves

Apply the matrix $A=mat(1,2;2,1)$ to three arrows,
$ u=(1,1), quad v=(1,-1), quad w=(1,0). $
Their images are $(3,3),(-1,1),(1,2)$. The first two stay on their original lines through zero. The third leaves its line.

#plate[
  #image("../art/linear-algebra-eigen.svg", alt: "The map triples u along the rising diagonal, reverses v along the falling diagonal and moves the horizontal arrow w to (1, 2).", width: 94%)
][The dashed lines are invariant. Reversing the arrow on the second line still keeps its image on that line.]

#idea[Eigenvector and eigenvalue][
  A nonzero vector $v$ is an *eigenvector* of a linear operator $A$ if $A v=lambda v$ for some scalar $lambda$, its *eigenvalue*. The *eigenspace* for $lambda$ is
  $ E_lambda=ker(A-lambda I). $
  This subspace contains zero as well as all eigenvectors for that value. We exclude zero itself as an eigenvector because it satisfies the equation for every scalar.
]

The eigenvalue can be zero. In that case an entire nonzero direction is lost, so the map is singular. For nonzero eigenvalues a negative sign reverses direction, and the absolute value gives the length factor. Every nonzero multiple of an eigenvector is another eigenvector for the same eigenvalue, by linearity.

== Find the scale before the arrow

The equation $(lambda I-A)v=0$ has a nonzero solution precisely when its square matrix is singular. This turns the search into a polynomial problem. Define the *characteristic polynomial*
$ p_A (t)=det(t I-A). $
Its roots in the chosen scalar system are exactly the eigenvalues. In dimension $n$ its leading term is $t^n$, since the only way to choose $n$ copies of $t$ in the determinant is to use every diagonal entry. For a two-by-two matrix,
$ p_A (t)=t^2-(tr A)t+det A, $
where $tr A$ is the sum of the diagonal entries. Expand the two-by-two determinant to check the signs. For the opening matrix we obtain $t^2-2t-3=(t-3)(t+1)$, exactly the two scales in the picture.

#worked[Compute the full eigenspaces][
  Take $B=mat(4,2;1,3)$. The polynomial is
  $ (t-4)(t-3)-2=t^2-7t+10=(t-5)(t-2). $
  For $lambda=5$ solve $(B-5I)v=0$. Its two rows give equivalent equations $-x+2y=0$ and $x-2y=0$. Therefore $E_5=span((2,1))$.

  For $lambda=2$ we obtain $x+y=0$, hence $E_2=span((-1,1))$. Check $B(2,1)=(10,5)$ and $B(-1,1)=(-2,2)$, treating pairs as columns. The first line grows faster under repetition.
]

The available eigenvalues do not depend on coordinates. If $D=P^(-1) A P$ then $t I-D=P^(-1)(t I-A)P$. Taking determinants gives $p_D (t)=p_A (t)$. A vector $v$ in the old coordinates becomes $P^(-1)v$ in the new ones and satisfies the corresponding eigenvector equation.

== When a direction is missing

A quarter turn in the real plane has matrix $J=mat(0,-1;1,0)$. Its characteristic polynomial is $t^2+1$. No real number squares to $-1$, consistent with the geometry. No real line through zero remains fixed by a quarter turn.

If we allow complex scalars $a+b i$ with $i^2=-1$, the same matrix on complex coordinate pairs has eigenvalues $i$ and $-i$. For example
$ J vec(1,-i)=vec(i,1)=i vec(1,-i). $
The choice of scalars therefore matters. All subsequent geometric arguments use real coordinates and real inner products.

#block(breakable: false)[
== Independent scales force independent arrows

Eigenvectors $v_1,dots,v_k$ for *distinct* eigenvalues are independent. Suppose there were a dependence and choose a shortest one with every coefficient nonzero,
$ c_1 v_1+dots+c_m v_m=0. $
There must be at least two terms because every vector is nonzero. Apply $A-lambda_m I$. The last term vanishes, leaving a relation on the first $m-1$ vectors with coefficients $c_j (lambda_j-lambda_m)$. Every new coefficient remains nonzero since the eigenvalues are distinct. This contradicts minimality. Consequently $n$ distinct real eigenvalues give a basis of eigenvectors in $RR^n$.
]

#practice[
+ For $A=mat(1,2;2,1)$ decide which of $(2,-2),(1,3),(0,0)$ are eigenvectors. Give the corresponding eigenvalues.
+ Find the eigenvalues and a basis of each eigenspace for $mat(3,4;0,1)$.
+ Explain why the eigenvalues of a triangular matrix are its diagonal entries. Must its standard basis vectors be eigenvectors?
+ Suppose $A v=lambda v$ with $v!=0$. Show $A^k v=lambda^k v$ for positive integers $k$. If $A$ is invertible, find the eigenvalue of $A^(-1)$ on $v$.
+ For $J$ in the text find an eigenvector for $-i$. Explain why $J^2$ has many real eigenvectors even though $J$ has none.
+ Let $v,w$ be eigenvectors for distinct eigenvalues. Prove that $v+w$ cannot be an eigenvector. What changes if the eigenvalues agree?
][
+ The first vector is twice $(1,-1)$, giving eigenvalue $-1$. The second maps to $(7,5)$, whose coordinate ratios $7$ and $5/3$ differ. The zero vector is excluded by definition.
+ The polynomial is $(t-3)(t-1)$. For three the first equation gives $4y=0$ and $(1,0)$ is a basis vector. For one we get $2x+4y=0$, so $(-2,1)$ is a basis vector.
+ The determinant of $t I-A$ is the product of the diagonal terms $t-a_(i i)$. Its roots are the diagonal entries. In the previous matrix the second standard vector maps to $(4,1)$ and leaves its original line.
+ The result holds for $k=1$. From the formula at $k$, applying $A$ once more gives $lambda^k A v=lambda^(k+1)v$. For an invertible matrix $lambda!=0$ and $v=lambda A^(-1)v$, giving eigenvalue $1/lambda$.
+ $J(1,i)=(-i,1)=-i(1,i)$ since $i^2=-1$. Two quarter turns give $J^2=-I$, which takes every nonzero real vector to its negative. All those vectors have eigenvalue $-1$ for the square.
+ If the sum had eigenvalue $mu$, linearity would give $(lambda_v-mu)v+(lambda_w-mu)w=0$. Independence forces both coefficients to vanish, contradicting distinctness. For equal eigenvalues the sum lies in the same eigenspace and is an eigenvector if it is nonzero.
]

= Powers and diagonalization

Suppose a device repeatedly applies the matrix $B=mat(4,2;1,3)$ from Lesson 16. Its starting state is $(1,2)$. How large will the state be after twenty steps? Repeated multiplication is possible. A change of basis will also reveal which part of the starting state controls the long run.

== A diagonal matrix records independent scales

A square matrix is *diagonalizable over the reals* when there is an invertible real matrix $P$ with $P^(-1) A P=D$ diagonal. Equivalently, $A P=P D$. Comparing column $j$ on each side gives
$ A v_j=lambda_j v_j, $
where $v_j$ is column $j$ of $P$ and $lambda_j$ the corresponding diagonal entry of $D$. Invertibility means the columns form a basis. Conversely, placing a basis of real eigenvectors in $P$ and the corresponding eigenvalues in the same order on $D$ gives this equality. Thus diagonalizability is exactly the existence of an eigenbasis.

#worked[Two independent scales for the device][
  From Lesson 16,
  $ P=mat(2,-1;1,1), quad D=mat(5,0;0,2). $
  Write the initial pair as $a(2,1)+b(-1,1)$. The equations $2a-b=1$ and $a+b=2$ give $a=b=1$. Therefore
  $ B^k vec(1,2)=5^k vec(2,1)+2^k vec(-1,1). $
  After twenty steps the exact coordinates are $2 dot 5^20-2^20$ and $5^20+2^20$. Dividing the state by $5^k$ leaves $(2,1)+(2/5)^k (-1,1)$, approaching $(2,1)$ as $k$ grows.
]

An initial state along $(-1,1)$ behaves quite differently. Its coefficient along the faster direction is zero forever. The largest absolute eigenvalue predicts dominant growth only when the corresponding component is present and other equally large scales are accounted for.

== Repeated roots require a dimension check

The *algebraic multiplicity* of $lambda$ is its multiplicity as a root of $p_A$. The *geometric multiplicity* is $dim E_lambda$. To compare them, put a basis of the eigenspace first and extend to a full basis. If that eigenspace has dimension $g$, the resulting matrix has block form
$ mat(lambda I_g,C;0,H). $
Its characteristic polynomial has factor $(t-lambda)^g$. Indeed the first $g$ columns of the characteristic matrix have nonzero entries only at their own diagonal positions. Thus geometric multiplicity never exceeds algebraic multiplicity.

Choose a basis within each real eigenspace. Their union is independent. In a relation group the terms by eigenvalue. Each group sum is either zero or itself an eigenvector. Nonzero group sums would contradict the independence of eigenvectors for distinct eigenvalues. Hence each group sum is zero and independence within each group forces every coefficient to vanish.

Consequently diagonalization succeeds exactly when the real eigenspace dimensions sum to $n$. Equivalently the polynomial must split into real linear factors and every geometric multiplicity must equal the corresponding algebraic multiplicity.

#plate[
  #table(columns: (1fr,1fr,1fr),
    [Matrix], [Polynomial], [Dimension for $1$],
    [$I_2$], [$(t-1)^2$], [2],
    [$mat(1,1;0,1)$], [$(t-1)^2$], [1],
  )
][The same repeated root can have two independent arrows or just one. The characteristic polynomial alone misses this distinction.]

== A shear accumulates

For the second matrix in the table, call it $S$, the equation $(S-I)v=0$ requires the second coordinate to vanish. Its eigenspace is only a line. Each application sends $(x,y)$ to $(x+y,y)$, so $S^k (x,y)=(x+k y,y)$.

#plate[
  #image("../art/linear-algebra-jordan.svg", alt: "Five arrows from the origin end at (0, 1), (1, 1), (2, 1), (3, 1) and (4, 1). Each shear adds one to the horizontal coordinate.", width: 88%)
][The repeated eigenvalue is one. Starting at $(0,1)$ the first coordinate still grows by one at every step.]

Write $S=I+N$ with $N=mat(0,1;0,0)$. Since $N^2=0$, all terms of degree two or higher in $N$ vanish when the product $(I+N)^k$ is expanded. The constant term is $I$, and exactly $k$ products have one copy of $N$. This gives $S^k=I+k N$. The vector $e_2$ is sent by $S-I$ to the eigenvector $e_1$ and then to zero. Such a chain is useful precisely when a basis of eigenvectors is unavailable.

== A polynomial shortcut for powers

For a two-by-two matrix a direct multiplication gives
$ A^2-(tr A)A+(det A)I=0. $
For example, writing its rows as $(a,b)$ and $(c,d)$, the upper left entry on the left is $a^2+b c-(a+d)a+a d-b c=0$. The lower right cancels similarly, while each off-diagonal entry cancels its multiple by $a+d$. Thus the characteristic polynomial vanishes at the matrix itself. Multiplying through by powers of $A$ turns this identity into a recurrence valid even for the shear. For $B$ it gives $B^(k+2)=7 B^(k+1)-10 B^k$.

#block(breakable: false)[
#worked[Why the shortcut works in all dimensions][
  The *Cayley–Hamilton theorem* says $p_A (A)=0$ for every square matrix. In size one this follows from $p_A (t)=t-a$. For size $n>=2$ let $C(t)$ be the transpose of the cofactor matrix of $t I-A$. We have the polynomial identity
  $ (t I-A)C(t)=p_A (t)I. $
  A diagonal entry on the left is exactly a row expansion. An off-diagonal entry expands the determinant after one row is replaced by a copy of another, giving zero. The cofactors used in this expansion are unchanged by replacing the row they omit.

  Write $C(t)=sum_j t^j C_j$ with constant coefficient matrices. In the displayed identity replace each term $t^j M$ by $A^j M$, with the power always on the left. Equal polynomial matrices have equal coefficients, so equal sides remain equal under this operation. On the left the contribution
  $ t^(j+1) C_j-t^j A C_j $
  becomes $A^(j+1)C_j-A^j A C_j=0$. On the right we obtain $p_A (A)$. This proves the theorem and also explains why the order of the matrix factors matters.
]
]

#practice[
+ Diagonalize $A=mat(3,4;0,1)$ and compute $A^k (0,1)$.
+ The matrix $H=diag(2,2,5)$ has a repeated eigenvalue. Give both multiplicities for each eigenvalue and explain why it is diagonalizable.
+ For $K=mat(2,1,0;0,2,0;0,0,5)$ find the eigenspace dimensions and decide whether $K$ is diagonalizable.
+ Find a formula for $mat(3,2;0,3)^k$ when $k>=1$. Check $k=2$.
+ If a real diagonalizable matrix has only eigenvalues zero and one, prove it satisfies $A^2=A$. Conversely show that any matrix satisfying $A^2=A$ is diagonalizable by splitting every input into two parts.
+ Let $z_(k+2)=3z_(k+1)-2z_k$ with $z_0=0,z_1=1$. Write the update of $(z_(k+1),z_k)$ as a matrix and use its eigenvectors to find $z_k$.
][
+ Use columns $(1,0),(-2,1)$ for $P$ with $D=diag(3,1)$. The input equals $2(1,0)+(-2,1)$. After $k$ steps it is $(2 dot 3^k-2,1)$.
+ At two the first two standard vectors span the eigenspace, and the characteristic factor is $(t-2)^2$. Both multiplicities are two. At five the last standard vector spans and the root is simple. The standard basis is already an eigenbasis.
+ For two, $y=0$ and $3z=0$, leaving only $x$ free. For five the equations give $y=0,x=0$ and $z$ free. The dimensions sum to two, short of the required three.
+ Write the matrix as $3I+2N$ with $N$ from the text. The expansion gives $3^k I+2k dot 3^(k-1)N$, since only terms with at most one $N$ survive. At $k=2$ this is $mat(9,12;0,9)$, agreeing with multiplication.
+ In diagonal coordinates $D^2=D$ entry by entry, so $A^2=P D^2 P^(-1)=A$. Conversely write $v=A v+(v-A v)$. The first part is fixed by $A$ and the second is killed. These subspaces intersect only at zero, so joining their bases gives a basis on which $A$ acts by one or zero.
+ The update matrix is $mat(3,-2;1,0)$. Its eigenvectors $(2,1)$ and $(1,1)$ have eigenvalues two and one. The initial pair $(1,0)$ is the first vector minus the second. After $k$ steps the pair is $2^k (2,1)-(1,1)$, whose second coordinate gives $z_k=2^k-1$.
]

= The spectral theorem

A change of basis can separate the scales of a transformation. An orthonormal change has a further benefit. It preserves lengths and angles and its inverse is its transpose. Which real matrices can be diagonalized using such axes?

If $A=Q D Q^top$ with $Q$ orthogonal and $D$ real diagonal, then
$ A^top=Q D^top Q^top=Q D Q^top=A. $
Thus $A$ must be *symmetric*. We will prove that this condition also suffices.

== Why different eigenspaces are perpendicular

For a symmetric matrix, $⟨A x,y⟩=⟨x,A y⟩$. Suppose $u,v$ have eigenvalues $lambda,mu$. Then
$ lambda ⟨u,v⟩=⟨A u,v⟩=⟨u,A v⟩=mu ⟨u,v⟩. $
If $lambda!=mu$, the dot product must vanish. Within one eigenspace any linear combination remains in the eigenspace, so Gram–Schmidt can provide perpendicular unit axes there too. We still have to show that there are enough eigenvectors.

== A maximum supplies the first direction

In one dimension every linear map is scalar multiplication. For $n>=2$, consider $f(x)=x^top A x$ on the unit sphere $norm(x)=1$ in $RR^n$. A unit vector $u$ maximizing $f$ exists. This follows from the extreme value theorem for continuous functions on closed bounded sets in finite dimensions. Here is a justification for this case using completeness of the real line.

Each coordinate of a unit vector lies in $[-1,1]$, so $abs(f(x))$ is bounded by the sum of the absolute values of the entries of $A$. Let $M$ be the least upper bound of the possible values. For each positive integer $k$ choose a unit vector $x_k$ with $f(x_k)>M-1/k$. Otherwise $M-1/k$ would be a smaller upper bound.

Bisect every side of the cube $[-1,1]^n$. At least one smaller closed cube contains infinitely many terms of this sequence. Bisect that cube and repeat. The nested coordinate intervals shrink to single numbers by completeness. These numbers form a vector $u$. Choosing a term from each successive cube with strictly increasing index gives vectors approaching $u$ in every coordinate. Their squared lengths approach $norm(u)^2$ and their values of $f$ approach $f(u)$ by the rules for finite sums and products. Hence $norm(u)=1$ and $f(u)=M$.

== Try a small tilt

Set $lambda=u^top A u$. Let $v$ be any unit vector perpendicular to $u$ and compare $u$ with the unit vector
$ w(t)=(u+t v)/sqrt(1+t^2). $

#plate[
  #image("../art/linear-algebra-sphere.svg", alt: "Perpendicular unit vectors u and v point right and up. The ray from zero to u plus t times v crosses the unit circle at the normalized vector w of t.", width: 60%)
][The point $u+t v$ lies on a tangent line. Dividing by its length gives $w(t)$ on the unit circle in the plane of $u,v$.]

Maximality gives $w(t)^top A w(t)<=lambda$. Multiply through by $1+t^2$ and expand, using symmetry for the cross terms.
$ 2t v^top A u+t^2(v^top A v-lambda)<=0. $
If $v^top A u$ were nonzero, choose $t$ of the same sign with sufficiently small nonzero magnitude. The positive linear term would dominate the quadratic one. Explicitly it suffices to take
$ 0<abs(t)<(2abs(v^top A u))/(1+abs(v^top A v-lambda)). $
This contradicts the inequality. Thus $A u$ is orthogonal to every direction perpendicular to $u$, so it is a multiple of $u$. Taking its dot product with $u$ identifies the multiple as $lambda$. We have our first eigenvector.

== Keep the perpendicular space intact

For every $x perp u$,
$ ⟨A x,u⟩=⟨x,A u⟩=lambda ⟨x,u⟩=0. $
Thus $A$ takes the perpendicular space into itself. The inner product identity gives a symmetric matrix in any orthonormal basis of this space. Repeat until the dimension is one, where every linear map is scalar multiplication.

#idea[Real spectral theorem][
  Every real symmetric $n times n$ matrix has an orthonormal basis of real eigenvectors. With these as the columns of $Q$, write
  $ A=Q D Q^top=sum_(j=1)^n lambda_j q_j q_j^top. $
  Each matrix $q_j q_j^top$ projects onto a single unit axis. Acting on an input means measuring its components, scaling them separately and putting the results back together.
]

#worked[A symmetric matrix with a repeated scale][
  Let $A=mat(2,1,1;1,2,1;1,1,2)$. It adds the sum of the coordinates to every original coordinate. Thus $(1,1,1)$ has eigenvalue four. The plane of vectors whose coordinates sum to zero is fixed pointwise.

  Normalize $(1,1,1)$ by dividing by $sqrt(3)$. In the plane choose $(1,-1,0)$ and $(1,1,-2)$. Their dot product vanishes and their lengths are $sqrt(2)$ and $sqrt(6)$. Normalize them to obtain the remaining columns of $Q$. The diagonal is $(4,1,1)$. Any orthonormal pair in the same plane would work.
]

#practice[
+ Orthogonally diagonalize $mat(2,1;1,2)$. Verify $Q^top Q=I$.
+ Let $u$ be a unit vector and $P=u u^top$. Find the eigenvalues and eigenspaces of $P$ in dimension at least two.
+ Show that the matrix in the worked example satisfies $A^k=I+(4^k-1)u u^top$ for the unit common direction $u$. Apply it at $k=2$ to $(1,0,0)$.
+ Give a real matrix with a full eigenbasis that cannot have an orthonormal eigenbasis. Justify both parts.
+ For a real symmetric $3 times 3$ matrix with eigenvalues $-2,1,5$, find the largest and smallest possible values of $x^top A x$ for unit vectors $x$. Explain why intermediate values occur.
+ Suppose real symmetric matrices $A,B$ commute, so $A B=B A$. Prove they have a common orthonormal eigenbasis by examining each eigenspace of $A$.
][
+ The common and difference axes have scales three and one. Take $Q=1/sqrt(2) mat(1,1;1,-1)$ and $D=diag(3,1)$. Each column has squared norm one and their dot product is zero. Thus $Q^top Q=I$, and $A Q=Q D$ confirms the diagonalization.
+ $P u=u$ and $P x=0$ whenever $u^top x=0$. The line through $u$ has eigenvalue one and its perpendicular space eigenvalue zero. These spaces span the domain, accounting for every eigenvector.
+ The operator scales the line by four and the perpendicular plane by one. After $k$ steps the extra factor on the line is $4^k-1$ beyond the identity, giving the formula. For $k=2$, add $15(1/3,1/3,1/3)$ to the input to get $(6,5,5)$.
+ The matrix $mat(3,4;0,1)$ has distinct real eigenvalues three and one, so it has an eigenbasis. Its off-diagonal entries differ. An orthonormal diagonalization would imply symmetry, so none exists.
+ In unit eigenvector coordinates the expression is $-2a^2+b^2+5c^2$ with $a^2+b^2+c^2=1$. This weighted average lies between $-2$ and $5$, attained on the corresponding axes. Taking $b=0,a=sqrt(1-s),c=sqrt(s)$ gives $-2+7s$ as $s$ ranges from zero to one.
+ If $A v=lambda v$, then $A(B v)=B(A v)=lambda B v$. Hence $B$ preserves every eigenspace of $A$. Its restriction there is symmetric for the inherited inner product. Apply the spectral theorem to each restriction, then join the orthonormal bases. The different eigenspaces of $A$ are mutually orthogonal and span the whole space.
]

= Quadratic forms and principal axes

A traced curve has equation $5x^2-6x y+5y^2=8$. Its intercepts on the horizontal and vertical axes have the same magnitude. Is it a circle? Along $x=y$ the left side is $4x^2$, while along $x=-y$ it is $16x^2$. The same step length has a different cost in those directions.

== Package the cross terms

A *quadratic form* is a sum of terms $c_(i j) z_i z_j$ in the coordinates of a real vector $z$. It can be written $F(z)=z^top A z$ for a symmetric matrix $A$. In two variables,
$ mat(x,y)mat(a,b;b,c)vec(x,y)=a x^2+2b x y+c y^2. $
The off-diagonal entries share the cross coefficient equally. A nonsymmetric coefficient matrix $H$ produces the same scalar as its transpose because a scalar equals its transpose. Thus $z^top H z=z^top ((H+H^top)/2)z$, giving the symmetric representative.

By the spectral theorem choose $A=Q D Q^top$. If $w=Q^top z$ then $z=Q w$ and
$ F(z)=w^top D w=sum_i lambda_i w_i^2, quad norm(z)=norm(w). $
The new axes remove every cross term and preserve distances. These eigenvector directions are called *principal axes*.

#worked[Find the axes of the traced curve][
  In the opening problem $A=mat(5,-3;-3,5)$. The common direction $(1,1)$ has eigenvalue two and the difference direction $(1,-1)$ has eigenvalue eight. Use the corresponding unit axes,
  $ s=(x+y)/sqrt(2), quad t=(x-y)/sqrt(2). $
  The equation becomes $2s^2+8t^2=8$, or $s^2/4+t^2=1$. This is an ellipse with semiaxes two and one. Its longest radius lies along the direction with the smaller eigenvalue.
]

#plate[
  #image("../art/linear-algebra-ellipse.svg", alt: "An ellipse centered at the origin has semiaxis two along the rising diagonal and semiaxis one along the falling diagonal.", width: 80%)
][At the same cost of eight, the radius along the common direction is twice the radius along the difference direction.]

== Read the sign from the spectrum

A real symmetric matrix is *positive definite* if $z^top A z>0$ for every nonzero $z$, and *positive semidefinite* if $z^top A z>=0$ for every $z$. In the eigenbasis these are exactly the conditions that all eigenvalues be positive, or all nonnegative, respectively. Sufficiency follows from the weighted squares. Necessity follows by evaluating on each unit eigenvector.

If the eigenvalues include both signs the form is *indefinite*. Along two different directions it takes positive and negative values. Negating a positive definite matrix gives a negative definite one. The determinant alone misses some distinctions. For example $I_2$ and $-I_2$ both have determinant one.

For a nonzero vector, the quotient
$ (z^top A z)/(z^top z)=sum_i lambda_i w_i^2/(sum_j w_j^2) $
is a weighted average of the eigenvalues with nonnegative weights summing to one. This *Rayleigh quotient* lies between the smallest and largest eigenvalues. Both bounds are attained along the corresponding eigenspaces. In the opening example we immediately get $2norm(z)^2<=F(z)<=8norm(z)^2$.

== A test by completing the square

Eigenvalues are sometimes unnecessary. For $a>0$,
$ a x^2+2b x y+c y^2
  =a(x+b/a y)^2+(c-b^2/a)y^2. $
Positivity for every nonzero input requires $a>0$ by testing $(1,0)$. It also requires $c-b^2/a>0$ by setting $x=-(b/a)y$ with $y!=0$. Conversely these two inequalities suffice. The two-by-two test is therefore $a>0$ and $a c-b^2>0$.

#worked[Find the bottom of a tilted bowl][
  Minimize $G(z)=z^top A z-2b^top z+7$ for the ellipse matrix and $b=(2,2)$. Solve $A z_0=b$. The common direction has eigenvalue two, giving $z_0=(1,1)$. Substitute $z=z_0+h$ and expand,
  $ G(z_0+h)=G(z_0)+2h^top (A z_0-b)+h^top A h. $
  The middle term vanishes. Since $A$ is positive definite, the last term is positive for every nonzero displacement. The unique minimum is $G(z_0)=4-8+7=3$.
]

The same completion explains least squares. Expanding $norm(A x-b)^2$ gives quadratic part $x^top A^top A x$. This matrix is positive semidefinite since the quadratic part equals $norm(A x)^2$. It is positive definite precisely when $A$ has independent columns. The equation that removes the linear term after translation is the normal equation from Lesson 15.

#practice[
+ Write $3x^2+8x y+6y^2$ as a symmetric quadratic form and decide whether it is positive definite.
+ Find the principal axes and semiaxes of $3x^2+2x y+3y^2=12$.
+ Classify $x^2-4x y+4y^2$ and find every zero. What shape is its level set at one?
+ Find all real $b$ for which $mat(2,b;b,8)$ is positive definite. Classify the boundary cases.
+ Use a Rayleigh quotient to find the largest possible $5x^2-6x y+5y^2$ when $x^2+y^2=9$. Identify all maximizing points.
+ Let $A$ be positive definite and $c$ arbitrary. Prove that $z^top A z-2c^top z$ has a unique minimum. Give both the minimizing point and the minimum value.
][
+ The matrix is $mat(3,4;4,6)$. Its first entry is positive and its determinant is $18-16=2>0$. Completing the square therefore gives a positive definite form.
+ The matrix $mat(3,1;1,3)$ has eigenvalues four along $(1,1)$ and two along $(1,-1)$. In unit coordinates the equation is $4s^2+2t^2=12$, giving semiaxes $sqrt(3)$ in the common direction and $sqrt(6)$ in the difference direction.
+ The form is $(x-2y)^2$, nonnegative and zero along $x=2y$. Its matrix is positive semidefinite with a nontrivial kernel. At level one the two parallel lines are $x-2y=1$ and $x-2y=-1$.
+ The determinant must be $16-b^2>0$, so $-4<b<4$. At $b=4$ and $b=-4$ the forms are $2(x+2y)^2$ and $2(x-2y)^2$. Both are positive semidefinite and vanish on a line.
+ The maximum quotient is eight, attained precisely on the difference axis. Multiply by the squared length nine to get $72$. The two points are $plus.minus 3/sqrt(2) (1,-1)$.
+ Positive eigenvalues imply invertibility. Put $z_0=A^(-1)c$ and expand at $z_0$. The linear term vanishes since $A z_0=c$, leaving $-c^top A^(-1)c+(z-z_0)^top A(z-z_0)$. The second term vanishes only at $z_0$ and is positive elsewhere, proving the claims.
]

= Singular values for any matrix

A map takes pairs to triples,
$ A=mat(2,2;1,-1;0,0). $
Its output lives in a different space from its input, so comparing $A v$ with $lambda v$ would compare a triple with a pair. We can still ask which unit inputs produce the longest outputs, and whether there are perpendicular axes on both sides that make the map simple.

#plate[
  #image("../art/linear-algebra-svd.svg", alt: "Perpendicular diagonal radii of the input unit circle become the horizontal and vertical semiaxes of an output ellipse whose width is twice its height.", width: 96%)
][The unit circle maps to an ellipse in the first two output coordinates. Each panel has its own scale. The longest radius is twice the shortest.]

== Look for input directions first

The output's squared length is
$ norm(A x)^2=x^top A^top A x. $
The matrix $A^top A$ is symmetric and positive semidefinite, even when $A$ is rectangular. Choose an orthonormal eigenbasis $v_1,dots,v_n$ with eigenvalues $lambda_1>=dots>=lambda_n>=0$. In these coordinates $x=sum_i c_i v_i$, so
$ norm(A x)^2=sum_i lambda_i c_i^2, quad norm(x)^2=sum_i c_i^2. $
For unit inputs the maximum squared length is $lambda_1$. Restrict the input to be perpendicular to $v_1$ and the maximum becomes $lambda_2$. Continue through the list.

Define the stretch factors $sigma_i=sqrt(lambda_i)$. The positive ones are the *positive singular values* of $A$. Since $ker(A^top A)=ker A$, exactly $r=rank A$ of them are positive. The eigenvectors of $A^top A$ with eigenvalue zero span the kernel of $A$. In a rectangular diagonal matrix there are $min(m,n)$ diagonal places. We list $r$ positive singular values and pad those places with zeros as needed.

== Build the output axes

For each $i<=r$ define $u_i=frac(A v_i,sigma_i)$. These are unit vectors, and
$ ⟨A v_i,A v_j⟩=v_i^top A^top A v_j=lambda_j ⟨v_i,v_j⟩. $
Distinct input axes thus give orthogonal outputs, even when the two positive stretch factors are equal. The $u_i$ form an orthonormal basis of the image since every input decomposes into the $v_i$ and the remaining axes are killed. Complete them to an orthonormal basis of $RR^m$.

#idea[Singular value decomposition][
  Put the input axes in the columns of $V$, the output axes in $U$, and the singular values on the diagonal of the $m times n$ matrix $Sigma$ with all other entries zero. The column identities $A v_i=sigma_i u_i$ for $i<=r$ and $A v_i=0$ otherwise give
  $ A V=U Sigma, quad A=U Sigma V^top. $
  This *SVD* converts an input to orthonormal coordinates, stretches or drops each component, then places the result on orthonormal output axes.
]

#worked[Recover the axes of the opening ellipse][
  For the map from pairs to triples,
  $ A^top A=mat(5,3;3,5). $
  The unit common and difference directions $v_1=1/sqrt(2) (1,1)$ and $v_2=1/sqrt(2) (1,-1)$ have eigenvalues eight and two. Thus $sigma_1=2sqrt(2)$ and $sigma_2=sqrt(2)$. Applying $A$ gives outputs $(2sqrt(2),0,0)$ and $(0,sqrt(2),0)$. Normalizing gives $u_1=e_1$ and $u_2=e_2$. Use $u_3=e_3$ to finish the output basis.

  Consequently $U=I_3$ and
  $ Sigma=mat(2sqrt(2),0;0,sqrt(2);0,0), quad
    V=1/sqrt(2) mat(1,1;1,-1). $
]

Multiplying $Sigma V^top$ restores the original matrix. The axes are perpendicular on both sides, while their physical directions and even their ambient dimensions may differ.

== Read the four spaces again

The first $r$ columns of $V$ span the row space because the remaining ones span the kernel. The first $r$ columns of $U$ span the column space, and the remaining ones span the left kernel. Transposing the factorization gives $A^top=V Sigma^top U^top$, so $A^top u_i=sigma_i v_i$ for every positive stretch. Thus $A A^top$ and $A^top A$ have the same positive eigenvalues with the same multiplicities. Their zero multiplicities can differ.

Expanding the multiplication one direction at a time gives
$ A=sum_(i=1)^r sigma_i u_i v_i^top. $
The outer product $u_i v_i^top$ takes the scalar component $v_i^top x$ and places it along $u_i$. Its image is a single line, so it has rank one. This expansion makes it possible to keep the strongest directions and to reverse the map only where information survives.

#practice[
+ For the opening matrix compute $A(3,1)$ directly and by taking the two input components first. Compare the squared lengths predicted by the SVD.
+ Find a full SVD for $diag(-3,2)$. Explain where the negative sign goes.
+ Let $C=mat(1,2;2,4)$. Find its singular values and corresponding unit input directions. Identify the lost direction.
+ For the single row $A=mat(3,4)$, find $U,Sigma,V$. Identify the kernel despite having only one positive diagonal place.
+ Prove that the singular values of a real symmetric matrix are the absolute values of its eigenvalues, listed with multiplicity.
+ Show that a square matrix is orthogonal exactly when all of its singular values equal one. What happens for a tall matrix with independent columns and all singular values one?
][
+ The direct result is $(8,2,0)$. The two input coefficients are $4/sqrt(2)$ and $2/sqrt(2)$. Scaling gives $8$ and $2$ on $e_1,e_2$. The squared norm is $68$, also $8 dot 8+2 dot 2=68$ from the squared input coefficients and squared stretches.
+ Take $V=I$, $Sigma=diag(3,2)$ and $U=diag(-1,1)$. The negative direction is represented by the first output axis. Every singular value is a nonnegative length factor.
+ The matrix sends $(1,2)$ to $5(1,2)$ and $(-2,1)$ to zero. These directions are perpendicular. Divide each by $sqrt(5)$ to get unit input axes. Then $C^top C=C^2$ has eigenvalues $25,0$, giving singular values five and zero. The line through $(-2,1)$ is lost.
+ The unit direction $(3/5,4/5)$ has output five and the perpendicular direction $(-4/5,3/5)$ has output zero. Use these columns for $V$, the one-by-one identity for $U$ and the row $(5,0)$ for $Sigma$. The second column of $V$ spans the kernel.
+ Write $A=Q D Q^top$. Then $A^top A=A^2=Q D^2 Q^top$, so its eigenvalues are the squares of those of $A$. Taking nonnegative square roots gives the stated absolute values.
+ For an orthogonal matrix $A^top A=I$, so all stretches are one. Conversely, all eigenvalues of the symmetric $A^top A$ then equal one, giving $A^top A=V I V^top=I$. The same conclusion for a tall matrix means its columns are orthonormal and it preserves lengths. The product $A A^top$ projects onto its column space.
]

= Reverse or approximate a map

A sensor array records $b=A x$ with possible measurement error. Some inputs may be invisible and some observed signals may be impossible. The singular value decomposition isolates precisely which components can be recovered. It also tells us what we lose by deliberately discarding a weak direction.

== Undo only positive stretches

Write $A=sum_(i=1)^r sigma_i u_i v_i^top$ as in Lesson 20. Decompose the desired output $b$ into an attainable part and a left-kernel remainder,
$ b=sum_(i=1)^r beta_i u_i+b_perp, quad beta_i=u_i^top b. $
Any input has the form $x=sum_(i=1)^r alpha_i v_i+z$ where $z in ker A$. Hence
$ norm(b-A x)^2=sum_(i=1)^r (beta_i-sigma_i alpha_i)^2+norm(b_perp)^2. $
The last term is unavoidable. Each square in the sum vanishes when $alpha_i=beta_i/sigma_i$. The kernel component $z$ changes the length of the input but leaves the fit alone. Setting it to zero gives the unique shortest input among all best fits.

#idea[Moore–Penrose pseudoinverse][
  The matrix
  $ A^+=sum_(i=1)^r 1/sigma_i v_i u_i^top $
  sends any $b$ to its minimum-norm least-squares solution. For a zero matrix the empty sum gives a zero map in the reverse direction. For an invertible matrix this operation is the usual inverse.
]

The characterization by the unique shortest solution shows that $A^+$ is independent of the chosen singular vectors. Also,
$ A A^+=sum_(i=1)^r u_i u_i^top, quad
  A^+ A=sum_(i=1)^r v_i v_i^top. $
The first projects onto the column space and the second onto the row space. The possible information loss is now explicit on both sides.

#worked[Undo a duplicated measurement][
  Consider $C=mat(1,2;2,4)$ and $b=(3,0)$. From Lesson 20 the one positive stretch is five and both unit axes are $q=1/sqrt(5) (1,2)$. Projecting $b$ onto this axis gives $q(q^top b)=(3/5,6/5)$. Undoing the factor five gives
  $ C^+ b=(3/25,6/25). $
  Multiplying by $C$ produces the projected output. The residual $(12/5,-6/5)$ is perpendicular to the column $(1,2)$. The chosen input is perpendicular to the kernel vector $(-2,1)$, certifying minimum length.
]

== Keep only a few directions

Suppose an array of numbers represents the brightness of a small pattern. A rank-one array is an outer product of a column and a row. Its columns are all multiples of one profile. Several such arrays can represent a common pattern with smaller variations.

#plate[
  #image("../art/linear-algebra-lowrank.svg", alt: "A four-by-four grid alternating between 5 and 3 is the sum of a uniform grid of fours and a pattern of positive and negative ones. The pattern reverses after two rows.", width: 97%)
][The original array is a uniform background plus a signed pattern. Adding entries in the last two panels recovers each original entry.]

Let $e=(1,1,1,1)$, $s=(1,1,-1,-1)$ and $t=(1,-1,1,-1)$. The array in the figure is $M=4e e^top+s t^top$. Each vector has length two, and $e$ is orthogonal to both $s$ and $t$. Hence
$ M=16(e/2)(e/2)^top+4(s/2)(t/2)^top $
is already a singular value expansion. The larger stretch carries the uniform background. The smaller carries all contrast. Which information is valuable depends on the question we ask of the pattern.

== Best approximation in worst-case error

For any matrix $H$ define its *operator norm* by $norm(H)_2=max_(norm(x)=1) norm(H x)$. The largest singular value gives this maximum, as seen in Lesson 20. For $0<=k<r$ let $A_k$ keep the first $k$ terms of the singular expansion. Then
$ norm(A-A_k)_2=sigma_(k+1). $
Indeed the difference has precisely the omitted stretches, and the largest of them is attained on $v_(k+1)$.

#worked[No matrix of rank at most $k$ can do better][
  Let $B$ have rank at most $k$. Restrict $B$ to the span of $v_1,dots,v_(k+1)$. This space has dimension $k+1$, so rank-nullity supplies a unit vector $x$ in it with $B x=0$. Its coefficients $c_i$ in those axes have squared sum one. Hence
  $ norm((A-B)x)^2=norm(A x)^2
    =sum_(i=1)^(k+1) sigma_i^2 c_i^2>=sigma_(k+1)^2. $
  Since the operator norm tests every unit input, $norm(A-B)_2>=sigma_(k+1)$. The truncated expansion attains this lower bound.
]

In the pattern example the best rank-one error is four in this norm. The proof concerns the response of the array as a linear map. A different objective, such as preserving a particular visible edge, may favor a different approximation.

#practice[
+ For the opening matrix of Lesson 20 find $A^+ b$ when $b=(6,2,5)$. Give the prediction and residual.
+ Find the pseudoinverse of the single row $(3,4)$ and the shortest input giving output ten.
+ Prove $A A^+ A=A$ and $A^+ A A^+=A^+$ using the projection interpretation.
+ In the brightness example, give a unit input on which the best rank-one background approximation has error four. What is its error on $e/2$?
+ A matrix has positive singular values $10,3,1,0.2$. What is the smallest rank allowing operator norm error at most $0.5$? Prove that rank is necessary and sufficient.
+ Let $H=u v^top$ for nonzero vectors $u,v$. Find its one positive singular value, a pair of singular vectors and a formula for $H^+$.
][
+ The first two outputs can be matched by solving $2x_1+2x_2=6$ and $x_1-x_2=2$. The unique solution is $(5/2,1/2)$. The third coordinate is always zero, giving prediction $(6,2,0)$ and residual $(0,0,5)$.
+ The positive singular value is five and the unit input axis is $(3/5,4/5)$. The reverse map is the column $(3/25,4/25)$. Multiplying by ten gives $(6/5,8/5)$, perpendicular to the kernel and therefore shortest.
+ The map $A A^+$ is projection onto the image of $A$, so it fixes $A x$ for all $x$. Similarly $A^+ A$ projects onto the row space, which contains every $A^+ b$ by the formula for $A^+$. These identities on all inputs prove both matrix equalities.
+ The omitted term takes $t/2$ to $4(s/2)$, of length four. On $e/2$ its value is zero since $t^top e=0$. The discarded pattern is invisible to that particular input.
+ Keeping the first three terms leaves error $0.2$, within the limit. Rank at most two leaves error at least the third singular value, one. Thus rank three is necessary and sufficient.
+ Set $p=u/norm(u)$ and $q=v/norm(v)$. Then $H=norm(u)norm(v)p q^top$ is a singular expansion with one positive term. Reversing gives $H^+=frac(q p^top,norm(u)norm(v))=frac(v u^top,norm(u)^2 norm(v)^2)$.
]

= When small errors grow

Two nearly identical sensors mix two inputs by
$ A=mat(1.001,0.999;0.999,1.001). $
The input $(1,1)$ gives $b=(2,2)$. Now change the reading to $(2.002,1.998)$ and solve exactly. The input becomes $(2,0)$. Why did an error of one part in a thousand change one recovered coordinate by its entire original value?

#plate[
  #image("../art/linear-algebra-sensitivity.svg", alt: "The common input (1, 1) becomes (2, 2). The difference input (1, −1) becomes (0.002, −0.002). The reverse routes divide by 2 and 0.002.", width: 95%)
][The common and difference directions remain separate. Reading the lower route backward divides the output error by $0.002$.]

The sensors measure the common direction strongly and the difference direction weakly. The matrix is symmetric with eigenvalues two and $0.002$. Its singular values are the same two numbers. A small reading error in the weak direction can imitate a large change in the inputs.

== Sensitivity of an exact solution

For a square invertible $A$ let $sigma_1$ and $sigma_n$ be its largest and smallest singular values. The singular expansion gives
$ sigma_n norm(z)<=norm(A z)<=sigma_1 norm(z). $
Start from $A x=b$ with $b!=0$. Change the data to $b+delta b$ while keeping the matrix fixed. If the exact solution changes by $delta x$, subtraction gives $A delta x=delta b$. Apply the lower bound to $norm(A delta x)$ and the upper bound to $norm(A x)$ to obtain
$ norm(delta x)<=norm(delta b)/sigma_n, quad
  norm(b)<=sigma_1 norm(x). $
Multiplying the first inequality by $1/norm(x)$ and using the second gives the relative error bound
$ norm(delta x)/norm(x)<=sigma_1/sigma_n dot norm(delta b)/norm(b). $

#idea[Condition number in the Euclidean norm][
  Define $kappa_2(A)=sigma_1/sigma_n=norm(A)_2 norm(A^(-1))_2$. The inverse has largest stretch $1/sigma_n$. This condition number is the largest possible ratio of relative solution change to relative data change over nonzero inputs and perturbations of the right side. Equality occurs when the original input is a strongest right singular vector and the perturbation is along a weakest left singular vector.
]

In the sensor example $kappa_2(A)=1000$, and the relative data change is $0.002/2=0.001$. The relative solution change is exactly one, attaining the bound. If the perturbation instead adds $0.002$ to both readings, the recovered input becomes $(1.001,1.001)$. The size and direction of the disturbance both matter.

== A small residual can hide a large error

Let $tilde(x)$ be an approximate solution and $r=b-A tilde(x)$. Since $tilde(x)$ exactly solves the system for $b-r$, the same estimate gives
$ norm(tilde(x)-x)/norm(x)<=kappa_2(A) norm(r)/norm(b). $
A small relative residual certifies a small relative input error when the condition number is moderate. A large condition number explains how two very different inputs can both agree closely with the readings.

== Rounding during elimination

Even a well-conditioned problem can suffer if a calculation magnifies rounding. Consider
$ 0.0001x+y=1, quad x+y=2. $
Subtracting the equations exactly gives $0.9999x=1$, so $x$ is just above one and $y$ just below one.

#worked[Round every arithmetic result to three significant digits][
  Starting with the small pivot gives multiplier $10^4$. Subtracting that multiple of row one from row two produces exact second coefficient $1-10000=-9999$ and right side $2-10000=-9998$. Both round to $-1.00 times 10^4$. The computed result is $y=1$ and then $x=(1-1)/0.0001=0$.

  Exchange the rows first. The multiplier now becomes $0.0001$. Elimination leaves second coefficient $0.9999$ and right side $0.9998$, both rounding to $1.00$. We again get $y=1$, but the first row now gives $x=2-1=1$. Check both approximations in the original equations to see the improvement.
]

Partial pivoting chooses the larger available pivot in this example and keeps the multiplier small. This addresses error introduced by the calculation. The condition number describes the sensitivity already present in the underlying problem.

== A cost of the normal equations

For a tall matrix with independent columns define its condition number by the ratio of its extreme singular values. The eigenvalues of $A^top A$ are their squares, so
$ kappa_2(A^top A)=kappa_2(A)^2. $
The normal equations can therefore produce a much more sensitive square system. An orthogonal factorization offers another route. If $A=Q R$ then $norm(A x)=norm(R x)$ for every input, so $R$ has the same extreme stretches as $A$. This helps explain the use of QR for fitting.

#practice[
+ For $A=diag(100,0.5)$ compute the condition number. Choose $b$ and $delta b$ attaining the relative bound.
+ A system has condition number 50 and relative residual $2 times 10^(-6)$. What relative solution error does the bound allow?
+ Show $kappa_2(c A)=kappa_2(A)$ for nonzero $c$. Use this to explain why a small absolute determinant alone is a poor test of sensitivity.
+ Compute the exact residuals in the rounding example for $(0,1)$ and $(1,1)$. Which approximation has smaller residual norm, and by what factor?
+ A tall design matrix has extreme singular values 20 and $0.02$. Compare the condition numbers of $A$, its triangular factor $R$ and $A^top A$.
+ In the opening example suppose each of the two readings has unknown error at most $0.001$ in absolute value. Find the largest possible error in the recovered half difference and in the recovered average. Give disturbances attaining each.
][
+ The ratio is $100/0.5=200$. Choose $x=(1,0)$, hence $b=(100,0)$, and $delta b=(0,1)$. Then $delta x=(0,2)$, so the relative changes are $1/100$ and two, a factor of 200 apart.
+ Multiply the relative residual by 50. The relative solution error is at most $10^(-4)$, or $0.01%$.
+ All output lengths scale by $abs(c)$, so both extreme stretches scale together and their ratio stays fixed. Yet $abs(det(c A))=abs(c)^n abs(det A)$ can be arbitrarily small. For instance $c I$ always has condition number one when $c!=0$.
+ The residuals $b-A tilde(x)$ are $(0,1)$ and $(-0.0001,0)$ respectively. Their norms are one and $0.0001$. Pivoting reduced the norm by a factor of ten thousand.
+ The ratio for $A$ and $R$ is $20/0.02=1000$. For the normal matrix it is $1000^2=10^6$, since its positive eigenvalues are the squared singular values.
+ Each of the reading average and half difference can change by at most $0.001$ by the triangle inequality. Dividing by the corresponding stretches gives maximum input errors $0.001/0.002=0.5$ for the half difference and $0.001/2=0.0005$ for the average. Opposite extreme errors attain the former, equal extreme errors the latter.
]

= A system that settles down

Two bicycle depots share a fixed stock. In one day a fifth of the bikes at East finish at West, while three tenths of those at West finish at East. The rest finish where they started. We will model these proportions as fixed fractions, allowing fractional stocks to represent average behavior over many days with the same starting conditions.

#plate[
  #image("../art/linear-algebra-markov.svg", alt: "East keeps 80 percent and sends 20 percent west. West keeps 70 percent and sends 30 percent east.", width: 88%)
][Read arrows leaving the same depot. Their labels sum to one, including the loop representing bikes that stay.]

Let $x_k$ list the fractions of the total at East and West after $k$ days. The next East fraction equals $0.8$ times today's East fraction plus $0.3$ times today's West fraction. Thus
$ x_(k+1)=P x_k, quad P=mat(0.8,0.3;0.2,0.7). $
Each column describes one starting depot. The entries of $P$ are nonnegative and every column sums to one. Such a matrix is called *column stochastic*. We use columns for states throughout this lesson.

== What stays fixed?

Let $e$ be the vector of all ones. Then $e^top P=e^top$, giving $e^top P x=e^top x$. This proves that the sum of coordinates is conserved. Nonnegative coordinates also remain nonnegative. A *distribution* is a nonnegative vector with sum one. Multiplication by $P$ sends any distribution to another.

A *stationary distribution* $s$ satisfies $P s=s$. It is an eigenvector with eigenvalue one and a specified normalization. The column sums give a left eigenvector, $e^top$, for this eigenvalue. The stationary state we seek is a right eigenvector.

#worked[Find the balance of flows][
  Write $s=(a,b)$ with $a+b=1$. From $a=0.8a+0.3b$ we get $0.2a=0.3b$. The amount leaving East equals the amount arriving from West. Hence $a=0.6$ and $b=0.4$. This unequal split stays fixed because the two transfer rates differ.
]

== What disappears?

Two distributions differ by a multiple of $(1,-1)$ since the differences sum to zero. The identity $P(1,-1)=(0.5,-0.5)$ shows that every deviation from $s$ halves each day. Thus
$ x_k=s+0.5^k (x_0-s). $

#plate[
  #table(columns: (1fr,1fr,1fr,1.4fr),
    [Day], [East], [West], [East excess],
    [0], [1], [0], [0.4],
    [1], [0.8], [0.2], [0.2],
    [2], [0.7], [0.3], [0.1],
    [3], [0.65], [0.35], [0.05],
    [4], [0.625], [0.375], [0.025],
  )
][All bikes start at East. The excess is measured from $0.6$.]

The matrix $mat(0,1;1,0)$ exchanges the depots daily. Its half-and-half state is stationary, yet bikes starting at East alternate forever between East and West. The difference scale $-1$ reverses the deviation with no loss of magnitude. Stationarity alone does not imply convergence.

== A sufficient condition for many depots

Assume an $n times n$ column stochastic matrix has every entry strictly positive. Choose a number $epsilon>0$ smaller than every entry and smaller than $1/n$. Then we may write
$ P=epsilon e e^top+rho R, quad rho=1-n epsilon, $
where $0<rho<1$ and $R$ is column stochastic. To verify this, subtract $epsilon$ from every entry. Each column now sums to $rho$. Dividing by $rho$ produces $R$.

For vectors write $norm(z)_1=sum_i abs(z_i)$, the sum of absolute values. Nonnegative coefficients and unit column sums yield
$ norm(R z)_1<=sum_i sum_j R_(i j)abs(z_j)=sum_j abs(z_j). $
If $e^top z=0$ then $P z=rho R z$, so $norm(P z)_1<=rho norm(z)_1$. The gap between any two distributions shrinks by at least this geometric rate.

#worked[Prove convergence without assuming a limit][
  Compare successive distributions. Their difference has sum zero, so
  $ norm(x_(k+1)-x_k)_1<=rho^k norm(x_1-x_0)_1. $
  For $m>k$, add the successive differences from $k$ to $m-1$ and use the triangle inequality. Summing the geometric series gives
  $ norm(x_m-x_k)_1<=rho^k/(1-rho) norm(x_1-x_0)_1. $
  The right side tends to zero independently of $m$. Thus every coordinate is a Cauchy sequence, meaning all sufficiently late values are arbitrarily close together. Completeness of the real numbers gives a limit for each coordinate.

  The resulting vector $s$ is nonnegative with sum one. Passing to the limit in the finite sums of $x_(k+1)=P x_k$ gives $s=P s$. If two different stationary distributions existed, their positive distance would shrink under $P$ even though both were fixed. Hence all starting distributions lead to the same $s$.
]

#practice[
+ Start with every bike at West. Find the distribution after three days, first by the deviation formula and then by direct iteration.
+ Starting with all bikes at East, how many complete days are needed for the East fraction to differ from its stationary value by strictly less than $0.01$?
+ Give the stationary distribution and the difference-direction eigenvalue of $P=mat(0.3,0.6;0.7,0.4)$. Explain the sign of the deviation on successive days.
+ Give a column stochastic matrix with more than one stationary distribution. Which hypothesis of the convergence proof fails?
+ Let $P=mat(0.5,0.3,0.2;0.3,0.4,0.3;0.2,0.3,0.5)$. Find its stationary distribution by inspecting row sums. Use $epsilon=0.1$ to bound the distance between two distributions after ten steps.
+ Suppose a column stochastic matrix $P$ has zero entries but $P^2$ has all entries positive. Prove convergence to a unique stationary distribution for $P$.
][
+ The initial deviation is $(-0.6,0.6)$. Divide by eight and add $(0.6,0.4)$ to get $(0.525,0.475)$. Direct steps give $(0.3,0.7)$, then $(0.45,0.55)$, then $(0.525,0.475)$.
+ The excess is $0.4/2^k$. The target requires $2^k>40$. Since $32<40<64$, six complete days suffice and five do not.
+ Balance gives $0.7a=0.6b$ and $a+b=1$, hence $(6/13,7/13)$. Applying $P$ to $(1,-1)$ gives $(-0.3,0.3)$, so a nonzero deviation changes sign each day and shrinks in magnitude by a factor of $0.3$.
+ The identity matrix of size two fixes every distribution. Its off-diagonal zeros prevent a strictly positive lower bound on all entries.
+ Every row sums to one, so the uniform vector $(1/3,1/3,1/3)$ is fixed. Positivity gives uniqueness. Here $rho=1-3(0.1)=0.7$. The initial distance in the sum norm is at most two by the triangle inequality, so the distance after ten steps is at most $2(0.7)^10$, about $0.0565$.
+ The positive column stochastic matrix $P^2$ has a unique stationary distribution $s$ attracting all even iterates. Because $P^2(P s)=P(P^2 s)=P s$, the distribution $P s$ is fixed by $P^2$. Thus $P s=s$. The odd iterates approach $P s=s$ as well. Any distribution fixed by $P$ is fixed by $P^2$ and must equal $s$.
]

= Reconstruct three signals

A recording desk combines three signed signal levels into four tracks. Tracks one and two carry a sum and a difference of the first two signals. Tracks three and four do the same for the last two signals. At one instant we receive the following readings, all in the same units.

#plate[
  #image("../art/linear-algebra-signal.svg", alt: "The sum and difference of signals 1 and 2 read 4.2 and 2.2. The sum and difference of signals 2 and 3 read −1.3 and 2.9.", width: 95%)
][The middle signal reaches all four tracks. Work with signed amplitudes, so a negative reading is allowed.]

Before finding any inverse, try recovering $x_2$ twice. Tracks one and two suggest $(4.2-2.2)/2=1$. Tracks three and four suggest $(-1.3+2.9)/2=0.8$. Treat the mixing rule as exact and allow errors in the recorded levels. We want one defensible reconstruction, an account of the disagreement and a bound on the effect of measurement errors.

== What could be recovered from perfect data?

Write the system as
$ A=mat(1,1,0;1,-1,0;0,1,1;0,1,-1), quad
 b=vec(4.2,2.2,-1.3,2.9). $
The columns are perpendicular with squared lengths two, four and two. Independence gives each attainable target a unique preimage.

Since the rank is three in a four-dimensional output space, exactly one independent consistency condition is available.

The vector $z=(1,-1,-1,-1)$ is perpendicular to every column. It spans the left kernel. Therefore $y$ is an attainable recording exactly when $z^top y=0$. Our data have $z^top b=0.4$. This is twice the discrepancy between the two estimates for the middle signal.

== Decide how to share the disagreement

Assume each track deserves equal weight in squared error. The least-squares prediction is the projection of $b$ onto the column space. We can find it by removing just one direction,
$ r=(z^top b)/(z^top z) z=0.1z, quad
  p=b-r=vec(4.1,2.3,-1.2,3.0). $

#plate[
  #table(columns: (1fr,1.15fr,1.15fr,1.15fr),
    [Track], [Observed], [Predicted], [Residual],
    [1], [4.2], [4.1], [0.1],
    [2], [2.2], [2.3], [$-0.1$],
    [3], [$-1.3$], [$-1.2$], [$-0.1$],
    [4], [2.9], [3.0], [$-0.1$],
  )
][The residual is observed minus predicted. Its squared norm is $0.04$, and its norm is $0.2$.]

The corrected estimates of $x_2$ now agree at $0.9$. Recover $x_1$ by averaging tracks one and two, and $x_3$ by taking half the difference of tracks three and four. This gives $hat(x)=(3.2,0.9,-2.1)$. Multiply the original mixing matrix by this triple to check every prediction.

#worked[An independent calculation][
  Orthogonality of the original columns makes the normal equations diagonal,
  $ A^top A=diag(2,4,2), quad A^top b=(6.4,3.6,-4.2). $
  Dividing by the three diagonal entries gives the same reconstructed input. The middle coordinate is the average of the two raw estimates since the two pairs carry the same weight.
]

== Separate visible and hidden errors

Suppose the true input is $x$ and the error is $e=b-A x$. The residual is the component of $e$ in the left kernel. The rest of the error lies in the column space and acts exactly like a change in the input. In symbols,
$ e=r+A(hat(x)-x). $
These two terms are perpendicular. The discrepancy reveals $r$ completely, while the other component depends on the unknown true input.

The singular values are $2,sqrt(2),sqrt(2)$ because $A^top A$ is diagonal. The smallest stretch is $sqrt(2)$ and the condition number is $sqrt(2)$. If each track has absolute error at most $0.15$, then $norm(e)^2<=4(0.15)^2=0.09$. Pythagoras gives a stronger bound than using the entire possible error for the input change,
$ 2norm(hat(x)-x)^2<=norm(e)^2-norm(r)^2<=0.05. $
Thus the distance between the fitted and true input triples is at most $sqrt(0.025)$, approximately $0.1582$ units when rounded upward.

#worked[A second possible source under the same error limit][
  Suppose the true triple were $(3.25,0.9,-2.1)$. Its ideal output would be $(4.15,2.35,-1.2,3.0)$. The required errors would be $(0.05,-0.15,-0.1,-0.1)$, all within the limit $0.15$. The first input has moved by $0.05$ while the left-kernel discrepancy stays fixed. Distinguishing these two sources requires more information than the error limit supplies.
]

#block(breakable: false)[
#worked[How far away could the true input be?][
  The bound above used the total squared error. To keep the four separate limits, write $hat(x)-x=(a,d,c)$. The first pair of errors is #box[$a+(d+0.1)$ and $a-(d+0.1)$]. The second pair is #box[$(d-0.1)+c$ and $(d-0.1)-c$].

  For real $s,t$, the larger of $abs(s+t)$ and $abs(s-t)$ is $abs(s)+abs(t)$, since one choice makes the terms have matching signs. Thus the limits become
  $ abs(a)+abs(d+0.1)<=0.15, quad abs(c)+abs(d-0.1)<=0.15. $
  Together they force $-0.05<=d<=0.05$. Then $abs(a)<=0.05-d$ and #box[$abs(c)<=0.05+d$], giving
  $ a^2+d^2+c^2 &<= (0.05-d)^2+d^2+(0.05+d)^2 \
                &= 0.005+3d^2<=0.0125. $
  Equality occurs at $(a,d,c)=(0,0.05,0.1)$. The true triple would be $(3.2,0.85,-2.2)$ and its errors $(0.15,-0.15,0.05,-0.15)$. The largest possible distance is therefore $sqrt(0.0125)$, about $0.112$.
]
]

== Could rounding alone explain the readings?

If every true track was rounded to the nearest tenth, every absolute recording error would be at most $0.05$. Yet
$ 0.4=abs(z^top b)=abs(z^top e)<=sum_(i=1)^4 abs(e_i)<=0.2 $
would follow, a contradiction. In fact any common per-track error limit must be at least $0.1$. The residual itself has exactly that maximum magnitude, so $0.1$ is attainable.

#idea[State what the reconstruction answers][
  With the given mixing rule and equally weighted squared errors, the unique best fit is $(3.2,0.9,-2.1)$. The sign pattern of the residual is forced by the one consistency equation. Additional information about the recording process is needed to single out a faulty track. The exercises explore how that information changes the answer.
]

#practice[
+ A second reading is $(4,2.2,-1.2,3)$. Test consistency without elimination. Recover the three signals if possible.
+ For the original recording, suppose a single track was recorded incorrectly, with no bound on the size of that error. Give the four possible corrected recordings and their input triples. Can the data identify the track?
+ Remove track four completely. Find the input fitting the remaining three original readings and predict the missing fourth. Which part of the consistency check is lost?
+ Give each of the first two original tracks weight four and each of the last two weight one. Use the weighted normal equations to find the reconstruction. Explain the movement of the middle estimate.
+ Prove that if the common per-track error limit is exactly $0.1$, the original recording determines the true triple uniquely under that limit.
+ The desk can add two tracks, each a direct reading of one of the three inputs. Repetition is allowed. Which choices maximize the smallest singular value of the expanded system? Find that value and compare the new condition number with the old.
][
+ The test gives $4-2.2+1.2-3=0$. The average and half difference of the first pair give $x_1=3.1$ and $x_2=0.9$. The second pair confirms $x_2=0.9$ and gives $x_3=(-1.2-3)/2=-2.1$.
+ To remove $z^top b=0.4$, lower track one by $0.4$ or raise one of the others by $0.4$. Each row on the left gives a corrected recording. The matching row on the right gives its input triple.
  $ mat(3.8,2.2,-1.3,2.9;4.2,2.6,-1.3,2.9;4.2,2.2,-0.9,2.9;4.2,2.2,-1.3,3.3)
    quad -> quad
    mat(3,0.8,-2.1;3.4,0.8,-2.1;3.2,1,-1.9;3.2,1,-2.3). $
  Substitute each input into the mixing equations to recover its corrected recording. All four cases fit the single-error hypothesis, so it leaves the faulty track undetermined.
+ Tracks one and two give $x_1=3.2,x_2=1$. Track three gives $x_3=-2.3$. Track four would read $1-(-2.3)=3.3$. The three remaining equations determine the three inputs exactly for any triple of readings. There is no longer an independent comparison for the middle signal.
+ Multiply the first two equations by two before forming the normal equations. The weighted column products give diagonal $(8,10,2)$ and right side $(25.6,9.6,-4.2)$. Division gives $(3.2,0.96,-2.1)$. The middle value is the weighted average $(4 dot 1+0.8)/5$, closer to the first pair's estimate.
+ We have $0.4=e_1-e_2-e_3-e_4$ and each of these four signed terms is at most $0.1$. Equality in their sum forces each signed term to equal $0.1$. Therefore $e=(0.1,-0.1,-0.1,-0.1)=r$. The attainable recording is then $b-r$, whose unique preimage is the fitted triple.
+ A direct track for input $j$ adds one to diagonal entry $j$ of $A^top A$ and changes no other entry. Starting from $(2,4,2)$, raising the minimum requires increasing both twos. Choose inputs one and three for diagonal $(3,4,3)$. The least stretch is $sqrt(3)$ and the new condition number is $2/sqrt(3)$, smaller than $sqrt(2)$. Any other pair leaves a two unchanged.
]
