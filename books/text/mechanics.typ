#import "../press.typ": *
#show: course.with("mechanics", 16, 21, [Why does a disk rocking in a curved track keep time differently from a sliding bead?])
#start[You can resolve vectors into components, use trigonometry in radians, differentiate a product and a composite function, and evaluate a definite integral.][You will turn a sketch into equations, test which quantities stay constant and predict the motion of a rolling disk from two different models.]

= A journey ending where it began

A stage cart moves along a straight track. The floor is marked in meters, increasing to your right. A camera records its position $x$ as a function of time $t$ in seconds. For the first four seconds the readings match
$ x(t)=3+4t-t^2. $
Before calculating derivatives, predict when the cart will be farthest to the right. Find its position at the end. Could a second cart have the same starting and finishing positions and travel a shorter distance?

The displacement from $t_1$ to $t_2$ is $x(t_2)-x(t_1)$. Divide it by elapsed time for the average velocity. Taking the limit as the interval shrinks gives the instantaneous *velocity* $v=(dif x)/(dif t)$, the signed slope of the position graph. The speed is $abs(v)$. A second derivative gives *acceleration* $a=(dif v)/(dif t)$, measured in meters per second per second, written $"m"/"s"^2$.

#plate[
  #image("../art/mechanics-velocity.svg", width: 95%, alt: "Velocity falls linearly from 4 meters per second at time zero to minus 4 at four seconds. It crosses zero at two seconds. The signed areas are plus 4 and minus 4 meters.")
][Velocity against time. The areas on opposite sides of the time axis have opposite signs in the displacement calculation.]

#worked[Locate the turn][
  Differentiation gives $v=4-2t$ and $a=-2$. At $t=2$ the velocity passes from positive to negative. The maximum position is $x(2)=7$ m, and the end position is $x(4)=3$ m, back at the start. The velocity at the turn is zero even though the acceleration there is $-2$ m/s².

  By the fundamental theorem of calculus, the integral of velocity is the displacement. The triangles above and below the axis have areas of magnitude $(2 times 4)/2=4$ m. They cancel. The distance traveled counts both legs positively, giving $integral_0^4 abs(v(t)) dif t=8$ m. A cart parked at 3 m throughout would have traveled zero.
]

== Work backward from acceleration

Suppose the horizontal acceleration is recorded as a function of time. Recovering the motion also requires starting data. If $a$ is constant and $v(0)=u$, integration from zero to $t$ gives $v(t)=u+a t$. Integrate again using $x(0)=x_0$ to find
$ x(t)=x_0+u t+1/2 a t^2. $
That factor one half is the area factor of a triangle in the velocity graph. With variable acceleration the integrals still work, but inserting the final acceleration into this formula can give the wrong displacement.

Check the units of every term. A velocity times a time gives a length. So does acceleration times the square of a time. The coefficients in the original polynomial stand for 3 m, 4 m/s and $-1$ m/s². Changing the time unit to minutes changes both numerical coefficients that multiply time.

#practice[
+ Find average velocity and average speed over the four seconds of the cart's trip. During which part does negative acceleration increase speed?
+ A slider has $v=6-3t$ m/s for $0<=t<=3$. Starting at $x=1$ m, find its farthest position to the right, final position and total distance.
+ Suppose $a(t)=6t$ in SI units, $v(0)=-2$ and $x(0)=5$. Find both functions and the first positive time the object stops momentarily.
+ Two motions have identical acceleration at each instant. What can their positions differ by? Give precise starting conditions for identical motion.
][
+ Displacement zero gives average velocity zero. Distance 8 m gives average speed $8/4=2$ m/s. After two seconds the velocity and acceleration are both negative, so the magnitude of velocity increases.
+ Velocity vanishes at 2 s. Integrating gives $x=1+6t-1.5t^2$. The maximum is $x(2)=7$ m, the end is $x(3)=5.5$ m and the distance is $6+1.5=7.5$ m.
+ Integrate once and set the constant using the initial velocity to get $v=3t^2-2$. Integrating again gives $x=t^3-2t+5$. The positive root of $3t^2=2$ is $sqrt(2/3)$ s.
+ The velocity difference has zero derivative, so is some constant $b$. Integrating the difference once more gives $x_1-x_2=c+b t$. The same starting position fixes $c=0$ and the same starting velocity fixes $b=0$.
]

= One fall seen from two frames

A bead hangs from a clip directly above a moving cart. Both travel to the right at 3 m/s. The clip opens when the bead is 5 m above the cart's tray. The cart keeps its velocity. Where on the tray will the bead land?

Use a model with constant downward gravitational acceleration of magnitude $g$ and no air resistance. For numerical examples we often choose $g=10$ m/s² to keep the arithmetic visible. Take $x$ to the right, $y$ upward, and place the origin at tray height under the release point in the room.

#plate[
  #image("../art/mechanics-bead.svg", width: 90%, alt: "The room observer sees the bead move right along a parabola as the cart passes below it. The cart observer sees a vertical fall. Dots at equal times spread out vertically on both paths.")
][Dots on each path are a quarter second apart. The tray mark and the bead have the same horizontal motion in the room.]

== Resolve the motion

Write the position vector as $r=(x,y)$. A dot above a variable denotes differentiation with respect to time. Velocity is $dot(r)=(dot(x),dot(y))$ and acceleration is $dot.double(r)=(dot.double(x),dot.double(y))$. Each component integrates separately.

The initial velocity is $(3,0)$ m/s. Opening the clip leaves that velocity intact at the instant of release. After release take the acceleration to be $(0,-10)$ m/s². Integration gives
$ x=3t, quad y=5-5t^2. $
The bead reaches tray height at $t=1$ s and $x=3$ m. The tray mark that started directly under the clip has also reached $x=3$ m. Eliminating time gives the curved path $y=5-(5x^2)/9$ in the room.

#worked[Ride on the cart][
  Subtract the cart origin's position $(3t,0)$ from the bead's position. In cart coordinates the bead follows $(0,5-5t^2)$. Its motion is vertical throughout the fall. The two observers agree on the landing mark and the elapsed time. Their velocities differ by $(3,0)$, even at impact. Both observers measure the same acceleration.
]

== The rule behind the example

Let frame B have origin $b+U t$ in frame A, with parallel axes and constant vectors $b,U$. Then
$ r_B=r_A-b-U t, quad v_B=v_A-U, quad a_B=a_A. $
These are Galilean transformations for a translation at constant velocity in classical mechanics. The same time is used in both frames. A rotating set of axes would require differentiating the directions of the axes too.

At any given instant, speed is the length of the velocity vector measured in the chosen frame. In the room the bead arrives at speed $sqrt(3^2+10^2)=sqrt(109)$ m/s. The cart observer sees speed 10 m/s. The difference of two speeds would miss the horizontal motion separating the velocity vectors.

#practice[
+ At half a second find the bead's position and velocity in each frame. How far above the tray is it?
+ The cart and bead initially move at 4 m/s. Use the same height and model. How long does the fall last? Find the room-frame horizontal displacement.
+ Suppose that after release the tray mark's room position is $3t+t^2$ meters. Find the landing point relative to that mark on a sufficiently long tray. Compute the bead's cart-frame horizontal acceleration.
+ A bead has initial velocity $(3,4)$ m/s from the origin. With $g=10$ m/s² find its greatest height and the time and horizontal coordinate when it next reaches $y=0$.
][
+ In the room, $r=(1.5,3.75)$ m and $v=(3,-5)$ m/s. Subtract $(1.5,0)$ from the position and $(3,0)$ from velocity for the cart, obtaining $(0,3.75)$ m and $(0,-5)$ m/s. Both give height 3.75 m.
+ Vertical motion is unchanged, so time remains one second. The bead travels 4 m horizontally, as does the new tray mark.
+ Relative horizontal position is $3t-(3t+t^2)=-t^2$ m. At one second the bead lands 1 m behind the mark. Differentiating twice gives $-2$ m/s², the negative of the tray's acceleration.
+ Height is $4t-5t^2$ and vertical velocity $4-10t$ vanishes at 0.4 s. This gives height 0.8 m. The positive root of $t(4-5t)=0$ is 0.8 s. Horizontal position then is $3(0.8)=2.4$ m.
]

= Isolate a body and find its forces

A block rests on a tilted board. The board is gradually inclined. The block stays put for a while and then slides. Gravity pulls throughout. Which other interactions change as the board tilts?

In classical mechanics an *inertial frame* is one in which a body with no resultant external force moves with constant velocity. This is Newton's first law. For a body of constant mass $m$, the second law gives the acceleration of its center of mass in such a frame,
$ sum F_"external"=m a. $
The sum is vector addition. A newton is the force that gives a kilogram an acceleration of one meter per second squared, $1 "N"=1 "kg" dot "m"/"s"^2$.

== Make a free-body diagram

Choose the block alone as the system. Earth's gravity exerts weight of magnitude $m g$ downward. The board exerts a contact force, resolved into a normal force $N$ perpendicular to the surface and a friction force parallel to it. Model the block as small enough to ignore tipping.

#plate[
  #image("../art/mechanics-incline.svg", width: 94%, alt: "A block rests on a 30-degree slope rising to the right. From the block the weight points down, the normal points up and left, and static friction points up the slope.")
][The arrows on the right act on the resting block. The dashed direction runs along the board. Friction points uphill to prevent sliding down.]

Each interaction also exerts an equal and opposite force on the partner, by Newton's third law. The block pushes the board. That force belongs on a diagram of the board. Putting both partners' forces on the block would erase a real interaction from its equation.

#worked[How much grip is required?][
  Choose uphill as positive and let the board angle be $theta$. Weight has downhill component $m g sin theta$ and inward normal component $m g cos theta$. The normal component follows from the angle $theta$ between downward and the inward perpendicular.

  Rest requires $N=m g cos theta$ and friction $f=m g sin theta$. For $m=2$ kg, $g=10$ m/s² and $theta=30 degree$, this gives $N=10sqrt(3)$ N and $f=10$ N.
]

== Static and sliding friction

Use the dry-friction model $abs(f)<=mu_s N$ when there is no slip. Static friction adjusts within this limit. In our example rest is possible if $mu_s>=1/sqrt(3)$. At smaller angles with the same material the required friction is smaller, even though the normal force is larger.

During sliding, model friction by magnitude $mu_k N$ opposing relative slip. For a block sliding down the board with no other forces the downhill acceleration is
$ a_"down"=g(sin theta-mu_k cos theta). $
If this becomes negative, the block slows. Once it stops, test the static condition afresh. Continuing the same equation through a reversal would leave friction pointing in the wrong direction.

#practice[
+ A 3 kg block rests on a horizontal floor with $mu_s=0.4$ and $g=10$ m/s². A horizontal force of 8 N acts to the right. Find the friction and its largest possible static magnitude.
+ Repeat with a 15 N pull and $mu_k=0.3$. Find acceleration once sliding begins.
+ A resting block on a slope has $mu_s=0.5$. Find the largest angle of rest before sliding, assuming no tipping.
+ A 2 kg block slides up the pictured slope after a brief push has ended. Take $mu_k=0.2$ and $g=10$ m/s². Determine its initial acceleration. Explain how the friction direction was chosen.
][
+ There is no vertical acceleration, so $N=30$ N. The limit is $0.4(30)=12$ N. A friction force of 8 N left cancels the pull and satisfies the limit.
+ The pull exceeds 12 N so static friction cannot hold. During rightward sliding the friction magnitude is $0.3(30)=9$ N. Net force 6 N to the right gives acceleration $6/3=2$ m/s² right.
+ The required friction must satisfy $m g sin theta<=0.5m g cos theta$. For angles below a right angle this means $tan theta<=0.5$. The boundary is $arctan(0.5) approx 26.6 degree$.
+ Relative motion is uphill. Both friction and the tangential weight component act downhill. The acceleration is $10(sin 30 degree+0.2 cos 30 degree) approx 6.73$ m/s² downhill. The sliding model applies until the block stops.
]

= When a string sets the acceleration

In a kinetic sculpture one weight hangs on a pulley that moves with it. A string passes under that pulley, over a fixed one, then down to a smaller weight. The other end is fixed to the ceiling. If the large weight descends 1 cm, how far does the other weight rise?

#plate[
  #image("../art/mechanics-pulley.svg", width: 96%, alt: "From its ceiling anchor a string passes under the movable pulley carrying M, rises over a fixed pulley, then descends to m. M has two upward tensions and m has one. Both weights act downward.")
][The two vertical strands supporting M lengthen together. The separate force diagrams on the right show directions only.]

Assume both pulleys turn freely, have negligible mass and keep the strands vertical. Assume the string has negligible mass, is taut and does not stretch. Under these idealizations its tension $T$ is uniform. A force difference across a straight massless segment would leave it with an unbalanced force. A tension difference around an ideal pulley would likewise give an unbalanced turning effect.

== Write a length equation first

Measure both downward coordinates $y_M,y_m$ from the ceiling. The arcs around the pulleys have fixed lengths, and offsets between a weight and its attachment point are constant. All variable string length appears in
$ 2y_M+y_m="constant". $
If $M$ descends 1 cm, $m$ rises 2 cm. Differentiating once gives the velocity relation and twice the acceleration relation. Call the downward acceleration of $M$ simply $a$. The downward acceleration of $m$ is then $-2a$.

#worked[Newton's law for each moving assembly][
  The larger mass and its moving pulley are supported by two strands of tension $T$. The smaller mass is supported by just one. Taking positive downward in both equations gives
  $ M g-2T=M a, quad m g-T=-2m a. $
  The second equation gives $T=m(g+2a)$. Substitute it in the first and collect all terms involving acceleration to obtain
  $ a=(M-2m)/(M+4m) g. $
  For $M=6$ kg, $m=1$ kg and $g=10$ m/s², the large mass accelerates downward at 4 m/s². The smaller mass accelerates upward at 8 m/s² and tension is $1(10+8)=18$ N. Check the first equation directly. Two strands pull upward with a combined 36 N against 60 N downward, leaving $6(4)=24$ N downward.
]

== Test the model at a balance point

The acceleration vanishes at $M=2m$. The heavy side can then weigh twice as much because two strands support it. If the assembly is moving at that mass ratio, its velocities remain constant while the assumptions hold. A zero resultant alone says nothing about whether it has already started moving.

A length constraint counts strands. A force equation counts forces on the chosen object. Each of the two appearances of a factor of two has its own reason. Together they explain the $4m$ in the denominator. Losing either factor gives a motion inconsistent with the apparatus.

#practice[
+ Take $M=3$ kg, $m=2$ kg and $g=10$ m/s². Find the two signed downward accelerations and the tension. Interpret their signs.
+ In the worked example the sculpture starts from rest. How much time does $M$ take to descend 0.5 m? How far has $m$ moved?
+ Replace the apparatus by two masses hanging at opposite ends of a string over one fixed pulley. Derive the new acceleration of $M$.
+ In the original apparatus show that the three tension forces together have zero total instantaneous power. Use the product of signed force and signed velocity along each path.
][
+ Substitution gives $a=-10/11$ m/s² and $-2a=20/11$ m/s². Thus $M$ accelerates upward and $m$ downward. Tension is $2(10-20/11)=180/11$ N. It is positive, consistent with a taut string.
+ With constant acceleration from rest, $0.5=4t^2/2$, so $t=0.5$ s. The length relation gives 1 m upward for the smaller mass.
+ Now $y_M+y_m$ is constant, so the accelerations are $a,-a$. Each mass feels one tension. Add $M g-T=M a$ to $T-m g=m a$ and obtain $a=((M-m)g)/(M+m)$.
+ Let $v$ be the signed downward velocity of $M$. The other signed velocity is $-2v$. Tensions point upward, so their powers sum to $(-2T)v+(-T)(-2v)=0$. They transfer energy between the two moving assemblies.
]

= Work, energy and turning points

A bead slides along a curved wire. Its direction changes constantly. If you need only its speed at the lowest point, can you avoid calculating the time and direction at every point on the way down?

A force $F$ acting on a particle moving with velocity $v$ transfers energy at an instantaneous rate called *power*,
$ P=F dot v=F_x v_x+F_y v_y+F_z v_z. $
Here the centered dot denotes a scalar product. A perpendicular force has zero power even if it changes direction. The work $W$ over a time interval is the integral of power. Since $v dif t=dif r$, write $W=integral F dot dif r$ along the path. On a line this becomes $integral_(x_1)^(x_2) F(x) dif x$ for a position-dependent force.

== Derive the work–energy theorem

For a constant mass, Newton's law and the product rule give
$ sum F dot v=m dot(v) dot v=dif/(dif t)(1/2 m v dot v). $
In this equation $dot(v)$ is the time derivative of the velocity vector. Integrating shows that total work equals the change in *kinetic energy* $K=m norm(v)^2/2$. A joule is one newton-meter. A watt is one joule per second.

A force is *conservative* if its work between points is the decrease in some function $U$ of position, called potential energy. For gravity in a constant field, $U=m g y$ gives exactly the work $-m g(y_2-y_1)$. On a line $F=-(dif U)/(dif x)$ follows by differentiation. An ideal spring with restoring force $-k x$ has $U=k x^2/2$ measured from equilibrium.

#idea[Where is zero?][
  Adding a constant to every value of $U$ leaves its derivative and every difference unchanged. You can set the zero of gravitational energy at the floor or tabletop. Write down the same choice at both ends of a journey. A negative potential energy simply places the state below your reference.
]

#plate[
  #image("../art/mechanics-spring.svg", width: 92%, alt: "The potential energy parabola meets the 0.9-joule total at displacements of minus and plus 0.3 meter. At 0.2 meter a vertical gap represents kinetic energy.")
][For a spring with $k=20$ N/m, the gap between total and potential energy gives kinetic energy. The two intersections mark the turning points.]

#worked[Read a speed from the graph][
  A 0.5 kg mass slides without friction with the spring shown. With no other work the total $E=K+U$ stays at 0.9 J. At $x=0.2$ m the spring holds $10(0.2)^2=0.4$ J. Hence $K=0.5$ J, and speed is $sqrt((2K)/m)=sqrt(2)$ m/s. The same energy permits motion in either direction. At $x=0.3$ m all the energy is potential and the spring pulls inward, reversing the motion.
]

For the bead on a fixed smooth wire, the constraint force is perpendicular to the path and does no work. A drop of height $h$ from rest gives $m g h=m v^2/2$, so the speed is $sqrt(2g h)$ independent of path shape. A rough wire or a moving support may do work. In general add that work to the initial mechanical energy to obtain the final mechanical energy.

#practice[
+ A constant force $(6,-2)$ N acts through displacement $(3,4)$ m. Calculate work. How would an intermediate detour change it?
+ For the pictured spring and mass find the largest speed, the position where it occurs and the greatest magnitude of acceleration.
+ A 2 kg cart starts from rest, descends 1.5 m vertically and loses 14 J of mechanical energy to friction. Take $g=10$ m/s². Find its final speed.
+ On a line $U(x)=x^4-2x^2$ in SI units. Find the force and all equilibrium positions. Which give a restoring force for small displacements?
][
+ Work is $6(3)-2(4)=10$ J. A constant force factors out of the work integral. Only the net displacement remains, so a detour changes nothing.
+ Minimum $U$ is zero at $x=0$. Then $K=0.9$ J and speed is $sqrt(3.6) approx 1.90$ m/s. Maximum restoring force occurs at the ends, $20(0.3)=6$ N, giving maximum acceleration magnitude $6/0.5=12$ m/s².
+ The decrease in gravitational potential energy is $2(10)(1.5)=30$ J. Subtract 14 J to leave 16 J of kinetic energy. Since $m/2=1$ in SI units the speed is 4 m/s.
+ $F=-4x^3+4x=4x(1-x^2)$. Its zeros are $0,1,-1$. At either outer zero the slope of $F$ is $4-12=-8$, so a small displacement gives an opposing force. At zero the positive slope reinforces the displacement.
]

= What a collision preserves

Two gliders meet on a horizontal track and couple together. One has twice the mass of the other. Their initial speeds are equal and their directions opposite. Does the pair come to rest, or does one glider carry the other along?

#plate[
  #image("../art/mechanics-collision.svg", width: 96%, alt: "A 2-kilogram glider moves right and a 1-kilogram glider moves left, each at 3 meters per second. After coupling they move right at 1 meter per second.")
][Positive velocity points to the right. The small glider's initial velocity is $-3$ m/s. The pair shares a single final velocity.]

Define a particle's *momentum* as $p=m v$. Newton's second law for constant mass gives $(dif p)/(dif t)=sum F$. Integrating through a collision gives
$ p_"after"-p_"before"=integral sum F dif t. $
The right side is the *impulse* of the resultant force, measured in newton-seconds. A brief force can have appreciable impulse if its magnitude is large.

== Move the boundary around both gliders

The contact force on one glider is the opposite of the contact force on the other at every instant. Add the momentum equations. Internal impulses cancel and the change in total momentum equals external impulse. This argument extends to any fixed collection of particles with pairwise equal and opposite internal forces.

#worked[Couple the gliders][
  Assume zero horizontal external impulse. The initial horizontal momentum is $2(3)+1(-3)=3$ kg m/s. The combined mass is 3 kg, so the common velocity must be $3/3=1$ m/s to the right. The individual momentum changes are $2(1-3)=-4$ and $1(1+3)=4$ kg m/s, as the internal-force calculation predicts.

  Initial kinetic energy is $(2+1)3^2/2=13.5$ J. Final kinetic energy is $(2+1)1^2/2=1.5$ J. The difference of 12 J can go into deformation, heat and vibration. Total horizontal momentum survived an interaction that changed kinetic energy.
]

== The point that moves steadily

Define total mass $M=sum_i m_i$ and the *center of mass*
$ R=1/M sum_i m_i r_i. $
Differentiate. The masses are constant, so $M dot(R)$ is total momentum and $M dot.double(R)$ equals total external force. In the example the center of mass moves steadily to the right at 1 m/s even while the gliders change velocities.

A collision conserving the total kinetic energy of the moving bodies is called *elastic*. For two equal masses in one dimension, momentum fixes the sum of the two velocities. Kinetic energy fixes the sum of their squares. Squaring the first sum and subtracting the second fixes twice the product. The two final velocities are therefore the roots of the same quadratic as the original pair. If a genuine impact reverses their order of motion, they exchange velocities.

#practice[
+ Two masses of 1 kg and 4 kg sit at $x=-2$ m and $x=3$ m. Find their center of mass. If their velocities are 2 and $-1$ m/s, find its velocity.
+ During a collision the contact force rises linearly from zero to 40 N over 0.02 s and falls linearly to zero over another 0.03 s. Find its impulse. If this is the sole horizontal force on a 0.25 kg cart, how much does its velocity change?
+ The pictured gliders now collide elastically. Find the velocities after impact by imposing both conservation laws. Reject the solution with no interaction.
+ For arbitrary masses $m_1,m_2$ and one-dimensional velocities $u_1,u_2$, show that sticking loses kinetic energy equal to $m_1m_2(u_1-u_2)^2/(2(m_1+m_2))$ when external impulse is zero.
][
+ The weighted position is $(-2+4(3))/5=2$ m. The weighted velocity is $(2+4(-1))/5=-0.4$ m/s. The heavier mass makes a larger contribution to each average.
+ Area under the force graph is a triangle of width 0.05 s and height 40 N. Impulse is $(0.05 times 40)/2=1$ N s. Dividing by 0.25 kg gives a velocity change of 4 m/s in the force direction.
+ Write the final velocities $v,w$. Momentum gives $2v+w=3$ and energy gives $2v^2+w^2=27$. Substitute $w=3-2v$ to get $v^2-2v-3=0$. The root 3 returns the original velocities. The root $-1$ gives $w=5$ m/s and the gliders separate.
+ Write $M=m_1+m_2$ and $P=m_1u_1+m_2u_2$. The final common velocity is $P/M$ and kinetic energy $P^2/(2M)$. Multiply the decrease in energy by $2M$. Expanding $M(m_1u_1^2+m_2u_2^2)-P^2$ cancels the pure terms and leaves $m_1m_2(u_1^2-2u_1u_2+u_2^2)$. Factor and divide back.
]

= Turn a force into a torque

A long bar rotates about a fixed pivot. Push close to the pivot and then near the far end with the same force. The change in rotation depends on the direction of the push as well as where the hand touches the bar. Can we obtain both effects from Newton's law?

Work in the plane with the pivot at the origin. For vectors $r,F$, define their signed planar cross product $r times F=x F_y-y F_x$. It is positive for a counterclockwise turning effect. This quantity is the *torque* about the pivot. Its magnitude is $norm(r) norm(F) abs(sin phi)$, where $phi$ is the angle between the vectors, by resolving the force perpendicular to $r$.

#plate[
  #image("../art/mechanics-torque.svg", width: 90%, alt: "The bar extends up and right from a pivot. The force at its tip points vertically upward. A horizontal segment from the pivot to the vertical line of action marks the lever arm.")
][The lever arm is the shortest distance from the axis to the force's line of action. Sliding the application point along this line keeps the torque fixed.]

== Angular momentum

For a particle define $L=r times p$ about a fixed origin in an inertial frame. The product rule gives
$ dot(L)=v times m v+r times dot(p)=r times F_"net". $
The first term vanishes because the two vectors are parallel. Summing over particles gives total angular momentum. Internal forces cancel in torque when they are equal, opposite and directed along the line joining the particles. A pair then contributes $(r_1-r_2) times F_(1,2)=0$. Under that assumption only external torque changes total $L$.

== A rigid body turning about a fixed axis

For rotation through angle $theta$, a particle at radius $r_i$ travels arc length $r_i theta$ for a positive turn. Its tangential velocity component is $r_i omega$ with $omega=dot(theta)$. Thus its contribution to angular momentum is $m_i r_i^2 omega$. For the whole body write
$ I=sum_i m_i r_i^2, quad L=I omega, quad K=1/2 I omega^2. $
The kinetic energy formula follows by summing individual kinetic energies. The *moment of inertia* $I$ depends on the chosen axis. With constant $I$, torque is $I alpha$, where $alpha=dot(omega)$.

#worked[A ring and a solid disk][
  A thin ring of mass $m$ and radius $R$ has $I=m R^2$ about its central perpendicular axis. For a uniform disk take surface density $sigma=m/(pi R^2)$. A thin annulus at radius $r$ has mass $2pi r sigma dif r$, so
  $ I=integral_0^R 2pi sigma r^3 dif r=1/2 m R^2. $
  The same torque gives the disk twice the angular acceleration of the ring. Its mass lies closer to the axis on average.
]

#practice[
+ A force $(2,5)$ N acts at $(3,1)$ m. Calculate its torque. Give a nonzero force at the same point with zero torque.
+ Two 0.5 kg weights are fixed on a light rod 0.6 m apart. Find the moment of inertia about a perpendicular axis through the midpoint, then through one end.
+ A uniform disk with mass 2 kg and radius 0.4 m receives a constant net torque of 0.8 N m for 3 s from rest. Find final angular speed and kinetic energy.
+ A radial force always points directly toward the origin. Prove that angular momentum is conserved. What happens to the tangential speed if the distance from the origin halves?
][
+ Torque is $3(5)-1(2)=13$ N m counterclockwise. A force $(3,1)$ N lies along the position vector, so the two terms cancel.
+ About the midpoint each mass lies 0.3 m away. The sum is $2(0.5)(0.3)^2=0.09$ kg m². About an end one weight contributes zero and the other gives $0.5(0.6)^2=0.18$ kg m².
+ $I=(2 times 0.4^2)/2=0.16$ kg m². Angular acceleration is $0.8/0.16=5$ rad/s². Three seconds give $omega=15$ rad/s and $K=(0.16 times 15^2)/2=18$ J.
+ The position and force vectors are collinear, so torque vanishes and $dot(L)=0$. For a particle $L=m r v_"tan"$. Halving $r$ doubles the tangential speed for fixed mass and angular momentum. The radial speed plays no part in this identity.
]

= A wheel has two kinds of motion

Watch a dot painted on a wheel rim as the wheel rolls to the right along a fixed floor. At what instant does the dot stop moving relative to the room? Can the center of the wheel keep moving at that instant?

#plate[
  #image("../art/mechanics-rolling.svg", width: 95%, alt: "Equal rightward translation arrows at top, center and bottom combine with clockwise rotation. The top speed doubles, the center retains its speed and the point touching the floor is at rest.")
][Add the center's velocity to the velocity about the center at the same point. In pure rolling the bottom contributions cancel and the top contributions reinforce.]

Let $R$ be the wheel radius and $omega$ the magnitude of its angular speed. The speed due to rotation at the rim is $R omega$. Rolling without slipping requires a zero velocity at contact on the fixed floor, so center speed $v=R omega$. The rim point at contact changes continuously. A point can have zero velocity for an instant and still have acceleration.

== Add the energies carefully

Write the velocity of particle $i$ as $V+u_i$, where $V$ is center-of-mass velocity and $u_i$ describes motion relative to that center. By the center-of-mass definition, $sum_i m_i u_i=0$. Expand the squares in $sum_i m_i norm(V+u_i)^2/2$. The cross terms sum to zero. For a rolling body of mass $m$ with moment of inertia $I$ about its center, the result is
$ K=1/2 m v^2+1/2 I omega^2. $
Set $I=beta m R^2$. In pure rolling this becomes $K=m(1+beta)v^2/2$.

#pagebreak()

#worked[Roll down a straight incline][
  A uniform disk starts at rest. It descends through vertical height $h$ on a fixed slope with sufficient grip. The normal force and static friction act at an instantaneously stationary point, so neither transfers energy to the disk in this ideal model. With $beta=1/2$, conservation gives
  $ m g h=3/4 m v^2, quad v=sqrt((4g h)/3). $
  A ring with $beta=1$ reaches only $sqrt(g h)$. The ring needs a larger share of energy for rotation at any given speed.
]

== How much friction is enough?

Choose downhill acceleration $a$ positive and let uphill friction magnitude be $f$. Only friction exerts torque about the center. In the rolling direction its magnitude is $f R=I a/R$, so $f=beta m a$. Translation requires $m a=m g sin theta-f$. Hence
$ a=(g sin theta)/(1+beta), quad f=beta/(1+beta) m g sin theta. $
The static friction bound requires $mu_s>=(beta tan theta)/(1+beta)$, using $N=m g cos theta$. If the surface fails this test, the no-slip assumption breaks down. Then translation and rotation need separate equations with sliding friction.

#practice[
+ A wheel of radius 0.25 m rolls right without slip at 2 m/s on a fixed floor. Find angular speed and the speeds of the highest and lowest rim points.
+ Find the speed of the rightmost rim point on the same wheel. Give its velocity components using right and up as positive.
+ A disk and ring descend a $30 degree$ slope with $g=10$ m/s². Find their rolling accelerations and minimum static friction coefficients.
+ A uniform disk starts from rest on a perfectly smooth incline. Predict its angular motion and compare its speed after dropping height $h$ with the pure rolling value.
][
+ $omega=v/R=2/0.25=8$ rad/s. At the top the two horizontal velocities add to 4 m/s. At the bottom they cancel to zero.
+ On the rightmost rim the spin velocity points downward at 2 m/s. Adding translation gives $(2,-2)$ m/s of magnitude $2sqrt(2)$ m/s.
+ For the disk $beta=1/2$, giving $a=5/1.5=10/3$ m/s² and $mu_s>=1/(3sqrt(3))$. For the ring $beta=1$, giving $a=2.5$ m/s² and $mu_s>=1/(2sqrt(3))$. The ring needs more grip.
+ Normal force and weight have no torque about the center, so angular speed stays zero. All lost potential energy becomes translation. Speed is $sqrt(2g h)$, larger than $sqrt((4g h)/3)$. Motion is sliding throughout the descent.
]

= Balance, stress and strain

A light rigid beam hangs from two vertical rods. A decoration weighs 30 N and hangs 2 m from the left end of the 3 m beam. How is the weight shared? What else would you need to know to estimate how much each rod stretches?

#plate[
  #image("../art/mechanics-beam.svg", width: 85%, alt: "A light beam spans 3 meters between upward reactions A and B. The 30-newton downward load acts 2 meters from A and 1 meter from B. The arrow at B is twice as long as the arrow at A.")
][Upward forces A and B act at the ends. Taking moments about A eliminates the unknown force there.]

== Two conditions for balance

For a rigid body to remain at rest, the resultant force and the resultant torque must both vanish. Equal and opposite forces alone can still turn the body if their lines of action are separated. Once the resultant force is zero, changing the origin for torque subtracts the shift crossed with that zero resultant. So the choice of origin becomes a convenience.

#worked[Find the rod tensions][
  Force balance reads $A+B=30$ N. The counterclockwise moment of the right support about the left end is $3B$ in newton-meters, with $B$ measured in newtons. The load contributes $-2(30)$. Thus $3B=60$, giving $B=20$ N and $A=10$ N. The nearer support bears the larger share. Check moments about the right end. The left force contributes $-3(10)$ and the weight contributes $1(30)$.
]

#pagebreak()

== Look inside a rod

Imagine cutting a uniform rod transversely. The remaining piece pulls on the cut face. In uniform axial loading a tension $F$ spread over area $S$ gives tensile *stress* $sigma=F/S$. Its unit is a pascal, one newton per square meter. The fractional extension $epsilon=(Delta L)/L$ is the *strain*, with $L$ the unstretched length.

For a small reversible deformation use the linear elastic model $sigma=Y epsilon$, with $Y$ denoting Young's modulus. Combining these definitions gives
$ Delta L=(F L)/(Y S), quad k=(Y S)/L. $
The second formula is the equivalent spring constant. A longer rod stretches more under a given load and a thicker rod stretches less. For identical rods in the beam problem the right one extends twice as much. Keeping the final beam exactly level would require suitably adjusted support heights.

== A material with distributed mass

In a *continuum* model each position can have its own displacement $u(x,t)$. For small longitudinal motion the extension of a short rod element of length $d$ is approximately $d (partial u)/(partial x)$. Dividing by $d$ gives its strain. A partial derivative with respect to $x$ holds $t$ fixed.

For a uniform cross section of area $S$, the net axial force on the element is the difference of end tensions, approximately $S d (partial sigma)/(partial x)$. Its mass is $rho S d$ for density $rho$. Divide Newton's law by $S d$ and let $d$ shrink. With constant $Y$ and no distributed external force we get
$ rho (partial^2 u)/(partial t^2)=(partial sigma)/(partial x)=Y (partial^2 u)/(partial x^2). $
This wave equation predicts how a disturbance travels through a rod. A rigid support approximation drops that internal motion entirely.

#practice[
+ A 4 m light beam supports 60 N at its midpoint and 20 N at the left end. Find the two upward end forces.
+ A rod has $Y=2 times 10^9$ Pa, $S=10^(-4)$ m² and $L=1$ m. Under 20 N tension find stress, strain and extension.
+ Join two identical rods end to end and pull gently. Compare the resulting spring constant with that of two such rods side by side sharing a load equally.
+ Insert $u(x,t)=f(x-c t)$ into the rod equation. For general twice differentiable $f$ find the positive wave speed $c$ and check its dimensions.
][
+ Take moments about the left end. The right reaction satisfies $4B=60(2)$, giving 30 N. Vertical balance requires $A+B=80$ N, so the left reaction is 50 N.
+ Stress is $20/10^(-4)=2 times 10^5$ Pa. Divide by $Y$ to obtain strain $10^(-4)$. The extension is $10^(-4)$ m or 0.1 mm.
+ End to end doubles total length at fixed area, so $k$ halves. Side by side doubles total area at fixed length, so $k$ doubles. The parallel arrangement is four times as stiff as the series arrangement.
+ The time derivative twice gives $c^2 f''$ and the space derivative twice gives $f''$. Matching coefficients gives $c=sqrt(Y/rho)$. Pressure units are kg/(m s²) and density units kg/m³, hence the ratio has units m²/s², as required.
]

= A moving parcel of fluid

In an ideal fluid the pressure $p$ at a point gives a normal force of magnitude $p A$ on a tiny patch of area $A$, including a surface imagined inside the fluid.

Take a stationary vertical column of that area and height $h$ in liquid of constant density $rho$. Pressures at the top and bottom act in opposite directions. The sides give no vertical contribution. Force balance gives
$ (p_"bottom"-p_"top")A=rho A h g. $
Thus pressure increases by $rho g h$ with depth. The area cancels. A pressure difference can support weight even when no solid floor is in contact with the object.

#worked[Why a block floats][
  First imagine the volume occupied by the submerged part of a block filled with the surrounding liquid instead. Since this liquid volume would be stationary, the resultant pressure force on its boundary balances its weight. Putting the block back preserves the pressure distribution at the same depths. Using pressure relative to the atmosphere, the buoyant force is $rho g V$ upward for displaced volume $V$.

  A floating block of uniform density $0.6rho$ and total volume $V_0$ balances when $rho g V=0.6rho g V_0$. Six tenths of its volume must be submerged.
]

== Continuity

Consider steady flow through a fixed tube with no leaks. At each section the fluid moves normally through it with uniform speed. During time $Delta t$ the volume crossing a section is $A v Delta t$. Incompressibility and steady flow make the volume rate $Q=A v$ the same everywhere. Where the area halves, the speed doubles.

#plate[
  #image("../art/mechanics-flow.svg", width: 78%, alt: "A horizontal channel narrows to half its height. The outgoing slice is twice as long as the incoming slice. Arrows point right, with the longer arrow at the outlet.")
][The duct has constant depth into the page. Equal volumes pass in one interval, so the narrower slice is longer.]

== Pressure work supplies kinetic energy

Assume uniform pressure and height over each end section, or follow a narrow stream tube. Ignore viscosity, pumps and heat exchange. In one short interval, volume $Delta V$ enters at pressure $p_1$ and the same volume leaves at pressure $p_2$. Upstream pressure does positive work $p_1 Delta V$. Downstream pressure does negative work $-p_2 Delta V$. The fixed walls exert normal forces and do no work.

For steady motion the fluid occupying the common middle section has unchanged total energy. The net gain in mechanical energy is therefore that of the outgoing slice minus that of the incoming slice. Both have mass $rho Delta V$. Divide the work equation by $Delta V$ and rearrange to obtain Bernoulli's relation
$ p_1+rho g y_1+1/2 rho v_1^2=p_2+rho g y_2+1/2 rho v_2^2. $
Each term has pressure units. Along a horizontal tube an increase in speed requires a pressure decrease. Across a change of elevation the height term matters too. Applying this balance across a pump or substantial friction loss would omit energy transfers.

#practice[
+ A liquid has density 800 kg/m³. Take $g=10$ m/s². Find the pressure increase 0.4 m below the surface and the excess force on a horizontal patch of area 0.02 m² there.
+ A floating object displaces 0.003 m³ of liquid of density 1000 kg/m³. Find its mass. How much volume must it displace in the previous liquid?
+ In a horizontal ideal tube the area falls from 8 cm² to 2 cm². Inlet speed is 0.5 m/s and density is 1000 kg/m³. Calculate volume rate, outlet speed and pressure drop.
+ In a large open tank a small outlet is a height $h$ below the free surface. Use a steady approximation to obtain outflow speed. State where the large-tank assumption enters.
][
+ Pressure rises by $800(10)(0.4)=3200$ Pa. Multiply by area to get $3200(0.02)=64$ N in excess of the force from surface pressure.
+ Buoyancy balance equates the mass to displaced mass $1000(0.003)=3$ kg. In lighter liquid the displaced volume is $3/800=0.00375$ m³, assuming the object has that much available volume.
+ Since 8 cm² is $8 times 10^(-4)$ m², $Q=4 times 10^(-4)$ m³/s. Area shrinks by a factor four, so speed becomes 2 m/s. Bernoulli gives $p_1-p_2=500(2^2-0.5^2)=1875$ Pa.
+ Both the free surface and outgoing jet are at atmospheric pressure. Continuity gives a negligible surface speed if the tank area greatly exceeds the outlet area. The remaining terms yield $rho g h=rho v^2/2$, or $v=sqrt(2g h)$. A slowly changing $h$ permits use of this relation over short intervals.
]

= Gravity and the shape of an orbit

A small body moves under an attractive force always directed toward a fixed center. The path curves. What can be learned without solving for the whole trajectory?

Take unit mass for the moving body, so all energies and angular momenta in this lesson are per unit mass. Use the Newtonian model with acceleration magnitude $mu/r^2$, where $mu>0$ is constant and $r$ is distance to the center. In a two-body problem this fixed-center approximation is useful when one mass dominates the other. Motion is planar if the starting velocity and position lie in a plane through the center, since acceleration stays in that plane.

== Two constants of motion

The central force gives zero torque about the center. Let $ell=r v_"tan"$ be the conserved signed angular momentum. In a short time $dif t$, the radius sweeps out a thin triangle of signed area $1/2 r v_"tan" dif t$. Hence equal time intervals sweep equal areas. For nonzero $ell$ the tangential speed grows as the radius shrinks.

The potential $U=-mu/r$ gives radial acceleration $-(dif U)/(dif r)=-mu/r^2$. Resolve velocity into radial and tangential components. Since $v_"tan"=ell/r$, conservation of energy becomes
$ E=1/2 dot(r)^2+U_("eff")(r), quad U_("eff")(r)=ell^2/(2r^2)-mu/r. $
The *effective potential* includes the kinetic energy of the tangential motion. Its graph shows which radii are accessible. Radial kinetic energy is nonnegative, so $U_"eff"<=E$.

#plate[
  #image("../art/mechanics-orbit.svg", width: 88%, alt: "The effective potential falls to a minimum at radius 1, then approaches zero from below. The line at energy minus three eighths cuts the curve at radii two thirds and two.")
][For $mu=ell=1$ the energy line intersects the effective potential at two radii. Between them there is energy left for radial motion.]

#worked[Turning radii and speeds][
  In the units of the diagram let $E=-3/8$. At a radial turn,
  $ 1/(2r^2)-1/r=-3/8. $
  Multiply by $8r^2$ to get $3r^2-8r+4=0$. Factoring yields $(3r-2)(r-2)=0$, so the allowed radii run from $2/3$ to 2. At a turn only the radial speed vanishes. The tangential speeds there are $3/2$ and $1/2$ respectively.
]

== A circle at the minimum

A body moving uniformly on a circle has position vector $bold(r)(t)=R(cos omega t,sin omega t)$ with constant $omega$. Differentiate twice. The acceleration points inward and has magnitude $R omega^2=v^2/R$. Equating this to $mu/R^2$ gives $v=sqrt(mu/R)$. Thus a circular orbit has $ell^2=mu R$, exactly the relation obtained by setting the derivative of the effective potential to zero.

One revolution takes circumference divided by speed, giving $T=2pi sqrt(R^3/mu)$. The period grows faster than the circumference, since speed itself decreases with radius. For noncircular paths the speed varies. The radial energy relation still applies at every instant.

#practice[
+ For $mu=16$ and a circular orbit of radius 4, find speed, period and energy per unit mass.
+ Two circular orbits around the same center have radii in ratio 1 to 9. Compare their speeds and periods.
+ Show directly that $U_"eff"$ has a strict minimum at $r=ell^2/mu$ when $ell!=0$. What is the minimum value?
+ With $mu=ell=1$, set $E=0$. Find the smallest accessible radius and explain what happens to outward speed at very large radius.
][
+ Speed is $sqrt(16/4)=2$. Divide circumference $8pi$ by 2 to get period $4pi$. Energy is $2^2/2-16/4=-2$.
+ Speed varies as $R^(-1/2)$, so the outer orbit has one third the speed. Period varies as $R^(3/2)$, giving an outer period 27 times as long.
+ Differentiate to get $(mu r-ell^2)/r^3$. For $r>0$ this changes sign from negative to positive at the proposed radius. Substitution gives $-mu^2/(2ell^2)$.
+ The inequality $1/(2r^2)-1/r<=0$ requires $r>=1/2$. For outward motion $dot(r)=sqrt(2/r-1/r^2)$, which tends to zero with no second finite turning radius. Tangential speed $1/r$ also tends to zero.
]

= Oscillations that fade or grow

A sliding stage piece is attached to a spring. Left to itself it moves back and forth. A felt strip reduces the motion over time. A motor supplies a periodic force. How do restoring force, energy loss and external input combine?

Take displacement $x$ from equilibrium. Model the spring force by $-k x$, a resistive force by $-b dot(x)$, and the drive by $F_0 cos(Omega t)$. Here $m,k$ are positive and $b>=0$. The equation is
$ m dot.double(x)+b dot(x)+k x=F_0 cos(Omega t). $
A linear resistance law is a modeling choice. Dry sliding friction of fixed magnitude would give a different equation and a different decay pattern.

== Start with a free spring

Set $b=F_0=0$. Define $omega_0=sqrt(k/m)$. Both cosine and sine at this angular frequency have second derivative equal to $-omega_0^2$ times themselves, so
$ x(t)=x_0 cos(omega_0 t)+v_0/omega_0 sin(omega_0 t) $
satisfies the equation and starts with position $x_0$, velocity $v_0$. To see uniqueness, subtract any two such solutions with the same initial data. The difference solves the free spring equation and has zero initial energy, so it remains zero. For nonzero amplitude the period $(2pi)/omega_0$ is independent of amplitude in this model.

#worked[An exponential envelope][
  For the unforced damped motion set $gamma=b/(2m)$ and try $x=e^(-gamma t)y(t)$. The velocity becomes $e^(-gamma t)(dot(y)-gamma y)$. Differentiate once more. The two terms in $dot(y)$ from acceleration cancel the damping term in $dot(y)$, leaving
  $ dot.double(y)+(omega_0^2-gamma^2)y=0. $
  If $gamma<omega_0$, the result oscillates at $omega_d=sqrt(omega_0^2-gamma^2)$ with a shrinking envelope for positive damping.
]

#plate[
  #image("../art/mechanics-damping.svg", width: 85%, alt: "A decaying oscillation starts at the positive envelope and alternates around zero between two exponential bounds. Successive peaks move closer to zero.")
][The plotted motion is $e^(-0.13t) cos(1.4t)$. The upper and lower curves bound the displacement.]

When $gamma=omega_0$, $y$ is linear in time, so $x=(A+B t)e^(-gamma t)$. This is critical damping. For $gamma>omega_0$, $y$ is a combination of growing and decaying exponentials with exponents $plus.minus sqrt(gamma^2-omega_0^2)$. Both contributions to $x$ decay without periodic motion.

== Follow the energy

Multiply the original equation by $dot(x)$. The product rule gives
$ dif/(dif t)(1/2 m dot(x)^2+1/2 k x^2)=F_0 dot(x) cos(Omega t)-b dot(x)^2. $
The damping term always removes energy or vanishes. The drive adds energy when it points along the velocity. For $b=0$ and $Omega=omega_0$, a nonzero drive gives the particular solution $x=(F_0 t sin(omega_0 t))/(2m omega_0)$, which grows in amplitude. This is resonance in the ideal undamped model. A real device may leave its linear range long before such growth continues very far.

#practice[
+ A free spring has $m=2$ kg and $k=18$ N/m. From $x_0=0.1$ m and $v_0=0.6$ m/s find $x(t)$ and the period.
+ For the same spring with $b=8$ kg/s, calculate $gamma$ and the damped angular frequency. Find the critical value of $b$.
+ Verify the stated resonant solution by differentiation. Does it start from rest?
+ For $b=0$ and $Omega!=omega_0$ with $Omega>0$, find a particular solution of the form $A cos(Omega t)$. Explain the sign of $A$ above the natural frequency for $F_0>0$.
][
+ The natural frequency is $sqrt(18/2)=3$ rad/s. The sine coefficient is $0.6/3=0.2$ m. Thus $x=0.1 cos(3t)+0.2 sin(3t)$ m and $T=2pi/3$ s.
+ $gamma=8/4=2$ per second and $omega_d=sqrt(9-4)=sqrt(5)$ rad/s. Critical damping occurs at $b=2m omega_0=12$ kg/s.
+ Put $C=F_0/(2m omega_0)$. Then $dot(x)=C(sin(omega_0 t)+omega_0 t cos(omega_0 t))$, initially zero. Another derivative gives $dot.double(x)=2C omega_0 cos(omega_0 t)-omega_0^2 x$. Multiplying by $m$ and adding $k x$ leaves the desired drive.
+ Substitution gives $(k-m Omega^2)A=F_0$. Thus $A=F_0/(k-m Omega^2)$. Above $omega_0$ the denominator is negative. This particular displacement is opposite in phase to the force. The full solution may also include free motion.
]

= What a rotating observer measures

A bead slides along a straight radial groove in a horizontal turntable. A seated observer sees a straight path. A camera above the table sees a curved one. Which force gives the bead a sideways acceleration if the groove is perfectly smooth?

Start with a translating frame whose origin in the room is $b(t)$ and whose axes keep their directions. Write the bead position relative to that origin as $s$. Then $r=b+s$ and $m dot.double(s)=F-m dot.double(b)$ by Newton's law in the room. The extra term in the moving frame depends on the frame acceleration. Rotating the axes adds further terms.

#plate[
  #image("../art/mechanics-rotation.svg", width: 91%, alt: "The radial groove points up and right at angle theta to the horizontal. A bead moves outward along it. The second rotating axis points up and left, perpendicular to the groove.")
][The room axes stay fixed. The groove and the first rotating axis turn together. The second rotating axis leads the first by a right angle.]

== Differentiate the directions

Here the origin stays fixed. Let $theta$ increase counterclockwise with constant rate $Omega$. In room coordinates define the two rotating unit vectors
$ e_1=(cos theta,sin theta), quad e_2=(-sin theta,cos theta). $
Differentiating gives $dot(e)_1=Omega e_2$ and $dot(e)_2=-Omega e_1$. Thus even constant coordinates in this basis produce changing position vectors. For a bead at signed distance $s$ along the first axis, $r=s e_1$. Apply the product rule twice to obtain
$ v=dot(s)e_1+s Omega e_2, $
$ a=(dot.double(s)-s Omega^2)e_1+2Omega dot(s)e_2. $
One sideways term comes from the changing direction of $dot(s)e_1$. The other comes from the changing magnitude of $s Omega e_2$. Their equality explains the factor two.

#worked[A smooth groove can still exert force][
  Ignore vertical motion. With no horizontal force along the groove, $dot.double(s)=s Omega^2$. If $s$ starts positive at rest relative to the groove, it starts accelerating outward. The groove itself exerts a transverse reaction $2m Omega dot(s)$ along $e_2$. For $m=0.3$ kg, $Omega=4$ rad/s and outward speed 0.5 m/s, that force is 1.2 N.
]

== Account for the same motion from the table

For arbitrary rotating coordinates, define $J$ to turn any planar vector counterclockwise by a right angle. The derivative as seen in the room of a vector carried in rotating axes is its rotating derivative plus $Omega J$ applied to it. This follows by differentiating both basis vectors above. Apply the rule twice, using $J^2 r=-r$. The equation in the rotating frame becomes
$ m a_"rel"=F+m Omega^2 r-2m Omega J v_"rel". $
The extra terms are called centrifugal and Coriolis forces. They describe the frame dependence of measured acceleration. In the groove the Coriolis term balances the transverse contact force, leaving only radial relative motion. This equation assumes constant angular velocity and a fixed origin.

#practice[
+ A room observer sees a cart accelerating right at 2 m/s². A loose puck has zero horizontal force. What acceleration does a cart observer measure with parallel axes?
+ A bead is held fixed at $s=0.3$ m while the table rotates at 2 rad/s. Find its room acceleration and state what constraint is needed besides the groove.
+ For the freely sliding bead verify that $s=s_0(e^(Omega t)+e^(-Omega t))/2$ solves the radial equation with zero initial relative speed.
+ Prove that the Coriolis term has zero power against the relative velocity. Could the groove's transverse force do work in the room frame?
][
+ Subtract cart acceleration from room acceleration. The puck accelerates left at 2 m/s² relative to the cart, as the cart moves increasingly quickly beneath it.
+ With $dot(s)=dot.double(s)=0$ the acceleration is $-s Omega^2 e_1=-1.2e_1$ m/s². A radial stop or tie must exert the inward force. A smooth straight groove alone supplies only transverse force.
+ Differentiating once gives $s_0 Omega(e^(Omega t)-e^(-Omega t))/2$, zero at the start. The initial position is $s_0$. The second derivative is $Omega^2 s$, as required.
+ $J v_"rel"$ is perpendicular to $v_"rel"$, so their dot product vanishes. In the room the velocity contains $s Omega e_2$. The transverse contact power there is $2m Omega^2 s dot(s)$, generally nonzero. The motor maintaining rotation can transfer energy.
]

= Choose a coordinate that can move

For a pendulum with a taut string of fixed length, the bob's horizontal and vertical positions are tied together. One angle describes both. Can we write an equation directly for that angle without finding the tension?

Let $q$ be a coordinate that already respects the constraint. Define the *Lagrangian* $L(q,dot(q),t)=K-U$ for a conservative mechanical system with ideal constraints. Treat position and velocity as independent arguments of $L$ when taking partial derivatives. The *action* of a path between prescribed times is
$ S[q]=integral_a^b L(q,dot(q),t) dif t. $
The stationary action principle says that small smooth path changes preserving the endpoints have zero first-order effect on $S$ at the actual motion. A stationary value can be a minimum or a saddle. The principle applies here to ideal mechanics without dissipative forces.

#plate[
  #image("../art/mechanics-variation.svg", width: 84%, alt: "A straight path in the time-position diagram joins prescribed points at times a and b. A curved path above and another below meet the same two endpoints.")
][Between prescribed endpoints a free particle moves at constant velocity. The other paths change its action only at second order in the size of the variation.]

== Turn a path condition into an equation

Replace $q(t)$ by $q(t)+epsilon eta(t)$ for any smooth $eta$ with $eta(a)=eta(b)=0$. Differentiate the action with respect to $epsilon$ at zero. Writing $L_q$ and $L_(dot(q))$ for the two partial derivatives, stationarity gives
$ 0=integral_a^b (L_q eta+L_(dot(q)) dot(eta)) dif t. $
Integrate the second term by parts. The endpoint product vanishes, leaving
$ 0=integral_a^b (L_q-dif/(dif t)L_(dot(q))) eta dif t. $
If the continuous coefficient of $eta$ were positive somewhere, a nonnegative bump supported there would give a positive integral. The negative case is similar. Thus the coefficient vanishes, giving the Euler–Lagrange equation
$ dif/(dif t) (partial L)/(partial dot(q))=(partial L)/(partial q). $
For $q=x$ on a line and $K=m dot(x)^2/2$, this is $m dot.double(x)=-U'(x)$, exactly Newton's equation for a conservative force.

#worked[The pendulum][
  Let $theta$ be the angle from the downward vertical and $l$ the length. The bob's speed is $l abs(dot(theta))$ and its height above the lowest point is $l(1-cos theta)$. Thus
  $ L=1/2 m l^2 dot(theta)^2-m g l(1-cos theta). $
  The velocity derivative is $m l^2 dot(theta)$ and the angle derivative is $-m g l sin theta$. Taking the time derivative of the first and equating gives $dot.double(theta)+(g/l)sin theta=0$.
]

The string tension disappeared because allowed displacements are tangent to the circle. For small angles in radians $sin theta approx theta$. The resulting oscillator has period $2pi sqrt(l/g)$. At larger angles the sine changes less rapidly than its tangent at zero, and the linear model loses accuracy.

#practice[
+ Apply the Euler–Lagrange equation to $L=m dot(x)^2/2-k x^2/2$. Find the angular frequency.
+ For a particle constrained to a slope choose distance $q$ downhill and height $y=y_0-q sin theta$. Derive the equation of motion without friction.
+ Prove that for a free particle on a line, varying the straight path by $epsilon eta$ adds exactly $(m epsilon^2/2) integral_a^b dot(eta)^2 dif t$ to the action.
+ In a model with several independent coordinates there is one Euler–Lagrange equation per coordinate. In polar coordinates $K=m(dot(r)^2+r^2 dot(theta)^2)/2$ and $U$ depends only on $r$. What constant follows from the angle equation?
][
+ Differentiate in velocity to get $m dot(x)$ and in position to get $-k x$. Thus $m dot.double(x)=-k x$, with angular frequency $sqrt(k/m)$ for positive $m,k$.
+ Use $L=m dot(q)^2/2-m g(y_0-q sin theta)$. The right side of the equation is $m g sin theta$, hence $dot.double(q)=g sin theta$. The normal force does no work on the allowed motions.
+ Write the constant velocity as $v$. Expand $m(v+epsilon dot(eta))^2/2$ and integrate. The constant term is the original action. The linear term is $m v epsilon(eta(b)-eta(a))=0$. Only the stated quadratic term remains. It is nonnegative.
+ Since $L$ contains no $theta$, the time derivative of $(partial L)/(partial dot(theta))$ vanishes. Therefore $m r^2 dot(theta)$ is constant. This is angular momentum about the origin.
]

= Trace a path through phase space

Two identical oscillators pass through the center at the same instant. One travels left and the other right. A record of position alone would put them at the same point. To predict the next event, record a second coordinate.

Define the *canonical momentum* $p=(partial L)/(partial dot(q))$. For a Cartesian coordinate with kinetic energy $m dot(q)^2/2$ this is ordinary momentum. For a pendulum angle it is angular momentum. A point $(q,p)$ in *phase space* specifies both pieces of initial data when the velocity can be recovered from them.

== Trade velocity for momentum

Suppose we can solve the momentum equation smoothly for $dot(q)=v(q,p,t)$. Define the *Hamiltonian*
$ H(q,p,t)=p v-L(q,v,t). $
When differentiating with respect to $p$, the two terms involving the derivative of $v$ cancel because $L_v=p$. The result is $H_p=v=dot(q)$. For the position derivative the same cancellation gives $H_q=-L_q=-dot(p)$ by the Euler–Lagrange equation. These are Hamilton's equations,
$ dot(q)=(partial H)/(partial p), quad dot(p)=-(partial H)/(partial q). $
Each derivative describes the motion of the other coordinate. The minus sign ensures that if $H$ has no explicit time dependence, then along a trajectory
$ dot(H)=H_q dot(q)+H_p dot(p)=H_q H_p-H_p H_q=0. $

#worked[A spring in the phase plane][
  Starting with $L=m dot(q)^2/2-k q^2/2$, solve $p=m dot(q)$ and substitute $v=p/m$. Then
  $ H=p^2/(2m)+k q^2/2. $
  Here $H$ equals the total energy. Hamilton's equations give $dot(q)=p/m$ and $dot(p)=-k q$. Eliminating $p$ recovers the spring equation.
]

#plate[
  #image("../art/mechanics-phase.svg", width: 86%, alt: "Two concentric ellipses surround equilibrium at zero position and momentum. The trajectories run clockwise. The outer ellipse has larger position and momentum intercepts.")
][The red point is equilibrium. On each ellipse momentum decreases at the rightmost point, so motion is clockwise.]

== Read the geometry

For fixed $E>0$, the phase curve meets the horizontal axis at $q=plus.minus sqrt((2E)/k)$ and the vertical axis at $p=plus.minus sqrt(2m E)$. Greater energy expands both axes. At the point $q=p=0$, both time derivatives vanish. Other trajectories stay on closed curves around it. This shows stability directly. Choosing small enough initial energy keeps both position and momentum small for all time.

If an external adjustment makes $k=k(t)$, explicit time dependence remains. The same chain rule now gives $dot(H)=H_t$. A device changing the stiffness can exchange energy with the oscillator, even when no damping term appears.

#practice[
+ A spring has $m=2$, $k=8$ in SI units and energy 4 J. Find the phase intercepts and direction of travel at the upper intercept.
+ For the pendulum in Lesson 14 derive the Hamiltonian and both first-order equations.
+ If $k(t)$ increases smoothly, calculate $dot(H)$ for the spring. At which position does a given instantaneous change of stiffness transfer no energy?
+ A particle has $m=1$ and $H=p^2/2-q^2/2$. Derive the equations. Exhibit a solution starting arbitrarily near zero that eventually leaves any fixed bounded neighborhood of the origin.
][
+ At $p=0$, $q=plus.minus sqrt(8/8)=plus.minus 1$ m. At $q=0$, $p=plus.minus sqrt(16)=plus.minus 4$ kg m/s. At the upper intercept $dot(q)=4/2=2$ m/s and $dot(p)=0$, so the path goes right.
+ $p=m l^2 dot(theta)$ gives $H=p^2/(2m l^2)+m g l(1-cos theta)$. Thus $dot(theta)=p/(m l^2)$ and $dot(p)=-m g l sin theta$. The second is the gravitational torque.
+ Explicit time differentiation holding $q,p$ fixed gives $dot(H)=dot(k)q^2/2$. The rate is zero when $q=0$. For nonzero displacement increasing the stiffness increases stored energy.
+ Hamilton's equations give $dot(q)=p$ and $dot(p)=q$. The path $q=p=epsilon e^t$ satisfies both and starts with both coordinates $epsilon$. For every positive $epsilon$ it grows without bound. Conservation of this Hamiltonian alone cannot confine the motion.
]

= A disk rocking in a curved track

A kinetic sculpture uses a uniform disk of radius $a$ rolling inside a fixed circular track of radius $R>a$. The track stands in a vertical plane. The designer wants a gentle repeating motion. How does its period compare with a small frictionless bead sliding on the path of the disk's center? How far can the disk be released from the bottom without slipping?

#plate[
  #image("../art/mechanics-bowl.svg", width: 89%, alt: "The radius from O runs through the disk center C to the track contact point. Its two segments have lengths d and a. The angle theta lies between this radius and the downward vertical.")
][The disk's center C follows a circle of radius $d=R-a$ about O. Its angle $theta$ is measured from the downward vertical. The faint circle shows the disk at the bottom.]

== Build a one-coordinate model

Assume the disk stays upright, rolls without slip, and experiences no rolling resistance. Write $I=beta m a^2$ about its center, with $beta=1/2$ for a disk. Choose the positive sense of $theta$ toward the right from the bottom. The center's tangential velocity component is $d dot(theta)$. Let spin $omega$ be positive counterclockwise in the room. At contact, spin contributes signed tangential velocity $a omega$. No slip gives
$ d dot(theta)+a omega=0. $
The spin angle is consequently a constant minus $d theta/a$. This particular rolling constraint allows us to eliminate a coordinate before forming the Lagrangian.

#pagebreak()

#worked[Predict the clock rate][
  Adding translational and rotational energy gives $K=m(1+beta)d^2 dot(theta)^2/2$. Rising from the bottom adds $U=m g d(1-cos theta)$. Use $L=K-U$ and differentiate in the angle and angular velocity.
  $ m(1+beta)d^2 dot.double(theta)=-m g d sin theta. $
  For small $theta$, substitute $sin theta approx theta$. Comparison with a free spring gives
  $ T_0=2pi sqrt(((1+beta)d)/g). $
  A bead sliding on the center's path has no spin energy, so its result uses $beta=0$. The disk takes $sqrt(3/2)$ times as long for a small oscillation. Comparing on the same path isolates rotation from the change of radius.
]

== Can the track supply the required force?

Return to Newton's equations. Let $f$ be the signed friction force along increasing $theta$. For motion along a circle, the tangential acceleration is $d dot.double(theta)$ and the inward acceleration is $d dot(theta)^2$, by differentiating the rotating direction vectors. The tangential and spin equations are
$ m d dot.double(theta)=-m g sin theta+f, quad I dot(omega)=a f. $
Use the no-slip relation in the spin equation. It gives $f=-beta m d dot.double(theta)$. Substitution in the tangential equation reproduces the exact Lagrangian result. This route also gives the contact forces,
$ f=beta/(1+beta) m g sin theta, $
$ N=m g cos theta + m d dot(theta)^2. $
For $0<theta<pi/2$, friction points uphill, supplying the spin needed to roll downhill after release. Static friction can play this role while doing zero work at the stationary contact point.

Release the disk from rest at $0<theta_0<pi/2$. Conservation of energy keeps $abs(theta)<=theta_0$ in the well around the bottom. Throughout this swing, $abs(f)$ is largest at the ends and $N$ is smallest there. In particular $N$ remains positive. Checking the two turning points therefore checks the entire no-slip condition,
$ mu_s>=beta/(1+beta) tan theta_0. $
This test used the full sine and cosine. A small-angle timing formula gives no guarantee of grip at a larger release angle.

#pagebreak()

== Make a prediction you can test

Use $R=0.50$ m, $a=0.10$ m, $g=10$ m/s² and $mu_s=0.25$. For the disk the small-angle period is $2pi sqrt(0.06) approx 1.54$ s. A release at $30 degree$ requires $mu_s>=tan(30 degree)/3 approx 0.192$, so rolling is feasible. For timing, start with much smaller releases and measure several complete cycles between passages through the bottom in the same direction. Opposite-direction passages are only half a cycle apart.

If measured amplitude decays visibly, mechanical energy is leaving the modeled motion. If an orientation mark on the disk turns by an amount different from $-(d Delta theta)/a$, there is slip or an error in the assumed radii. Those observations test separate parts of the model. A single period measurement could hide both effects.

#practice[
+ At the proposed $30 degree$ release calculate the disk's speed at the bottom using energy. Find the ratio of the bottom normal force to its weight.
+ Find the largest release angle consistent with no slip for this disk. Would $40 degree$ work? Repeat for a thin ring of the same radius.
+ Keep $R$ fixed and double the disk radius to 0.20 m. How does the small-angle period change? Explain why the explicit $a^2$ in the moment of inertia disappears.
+ A small-angle trial gives 15.5 s for ten complete cycles on the original track. Infer $beta$ from that observation using the model. Compare with the two ideal shapes.
+ Without a small-angle approximation, use energy to express the exact period as an integral from zero to $theta_0$. Explain why its apparent singularity at the upper endpoint is integrable.
+ In the period integral put $z=sin(theta_0/2)$ and $sin(theta/2)=z sin u$. Remove the endpoint singularity and show every nonzero release angle in our range has a period longer than $T_0$.
][
+ Energy gives $m(1+beta)v^2/2=m g d(1-cos theta_0)$. Thus $v^2=(8(1-sqrt(3)/2))/1.5 approx 0.715$ m²/s² and $v approx 0.845$ m/s. The normal ratio is $1+v^2/(g d) approx 1.179$. The extra upward force changes the direction of the velocity.
+ For the disk $tan theta_0<=3(0.25)=0.75$, giving at most $arctan(0.75) approx 36.87 degree$. A ring has $beta=1$, so the limit becomes $arctan(0.5) approx 26.57 degree$. Neither can sustain pure rolling from $40 degree$ in this model.
+ The center path radius decreases from 0.40 to 0.30 m. The period is multiplied by $sqrt(0.30/0.40)=sqrt(3)/2$, giving about 1.33 s. In $I omega^2$ the $a^2$ from inertia cancels the $1/a^2$ from spin rate at a given center speed.
+ The observed period is 1.55 s. Solve the formula for $beta=g T_0^2/(4pi^2 d)-1$. Substitution gives about 0.521, closer to a disk's 0.5 than a ring's 1. Timing uncertainty and the amplitude approximation affect the inference.
+ The energy difference gives $dot(theta)^2=2g(cos theta-cos theta_0)/((1+beta)d)$. Integrate reciprocal angular speed over a quarter cycle and use symmetry. The result is
  $ T=4sqrt(((1+beta)d)/(2g)) integral_0^(theta_0) (dif theta)/sqrt(cos theta-cos theta_0). $
  Near the endpoint the expression under the root approaches zero like $(theta_0-theta)sin theta_0$. Since $sin theta_0>0$, the integrand grows like a constant times $1/sqrt(theta_0-theta)$, which has a finite integral. The formula describes timing at larger amplitudes whenever rolling remains valid.
+ The cosine difference becomes $2z^2 cos^2 u$ and $dif theta=(2z cos u)/(sqrt(1-z^2 sin^2 u)) dif u$. Cancel $z cos u$ inside the interval. Then
  $ T=4sqrt(((1+beta)d)/g) integral_0^(pi/2) (dif u)/sqrt(1-z^2 sin^2 u). $
  The denominator is at least $sqrt(1-z^2)>0$ and less than one for $u>0$. The integral exceeds $pi/2$, so $T>T_0$. At $30 degree$ numerical integration gives about 1.566 s, roughly 1.7 percent longer.
]
