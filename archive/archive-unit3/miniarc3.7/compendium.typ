#include "compendium_title.typ"

#import "../assets.typ": qa, note, solution-box

#set par(justify: true)
#set math.equation()
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

#let du = $partial u$
#let duu = $partial^2 u$
#let dt = $partial t$
#let duxx = $#duu/(partial x^2)$

// Problems:
= Implicit Numerical Methods for PDEs

== Compendium Problem 1
#qa(auth: "TOMISTA, FATIMA SHINE")[
  *Source:* Exercise 2 from Section 12.2 of Richard L. Burden and J. Douglas Faires, _Numerical Analysis_ (9th ed.)

  Approximate the solution to the following partial differential equation using the Backward-Difference method.
  $ (#du)/(#dt) - 1/16 #duxx &= 0, quad 0 < x < 1, quad 0 < t; \
    u(0, t) = u(1, t) &= 0, quad 0 < t, quad u(x, 0) = 2 sin 2 pi x, quad 0 lt.eq x lt.eq 1. $
  Use $m = 3$, $T = 0.1$, and $N = 2$, and compare your results to the actual solution $u(x, t) = 2 e^(-(pi^2 \/ 4) t) sin 2 pi x$.
][
  We use the book's notation: $w_(i,j) approx u(x_i, t_j)$, $h = Delta x$, $k = Delta t$, and $lambda = alpha^2 k \/ h^2$.

  === Step 1. Set Up the Mesh
  Here $alpha^2 = 1\/16$, $h = 1\/m = 1\/3$, and $k = T\/N = 0.05$, so
  $ lambda = (alpha^2 k)/h^2 = ((1\/16)(0.05))/(1\/9) = 0.028125, quad 1 + 2 lambda = 1.05625. $
  The interior nodes are $x_1 = 1\/3$ and $x_2 = 2\/3$, with initial values
  $ w_(1,0) &= 2 sin(2 pi \/ 3) = sqrt(3) approx 1.7320508 \
    w_(2,0) &= 2 sin(4 pi \/ 3) = -sqrt(3) approx -1.7320508 $

  === Step 2. Form the Linear System
  The Backward-Difference method solves
  $ -lambda w_(i-1,j) + (1 + 2 lambda) w_(i,j) - lambda w_(i+1,j) = w_(i,j-1) $
  at every interior node. With $w_(0,j) = w_(3,j) = 0$, each time step is the $2 times 2$ system
  $ mat(1.05625, -0.028125; -0.028125, 1.05625) mat(w_(1,j); w_(2,j)) = mat(w_(1,j-1); w_(2,j-1)). $

  Since $w_(2,0) = -w_(1,0)$ and the system preserves this antisymmetry, $w_(2,j) = -w_(1,j)$ for all $j$. The first row then reduces to
  $ (1.05625 + 0.028125) w_(1,j) &= w_(1,j-1) \
    w_(1,j) &= w_(1,j-1) / 1.084375 $

  === Step 3. Compute Two Time Steps
  $ w_(1,1) &= 1.7320508 / 1.084375 = 1.5972803, quad && w_(2,1) = -1.5972803 \
    w_(1,2) &= 1.5972803 / 1.084375 = 1.4729962, quad && w_(2,2) = -1.4729962 $

  === Step 4. Compare with the Actual Solution
  The actual values are $u(1\/3, t) = sqrt(3) e^(-pi^2 t \/ 4)$ and $u(2\/3, t) = -u(1\/3, t)$:

  #align(center, table(
    columns: 4,
    align: center,
    [*$t_j$*], [*$w_(1,j)$*], [*$u(1\/3, t_j)$*], [*$|w_(1,j) - u|$*],
    [0.05], [1.5972803], [1.5310229], [0.0662574],
    [0.10], [1.4729962], [1.3533270], [0.1196692],
  ))

  By antisymmetry, the errors at $x_2$ are the same. The approximation decays too slowly, mainly because of the coarse spatial grid. With $h = 1\/3$, the centered difference gives this mode a decay rate of $alpha^2 (4\/h^2) sin^2(pi\/3) = 1.6875$ instead of the true $pi^2 \/ 4 approx 2.4674$.

  #solution-box[$ w_(1,2) = 1.4729962, quad w_(2,2) = -1.4729962 quad (t = 0.1) $]
]

== Compendium Problem 2
#qa(auth: "TOMISTA, FATIMA SHINE")[
  *Source:* Exercise 4 from Section 12.2 of Richard L. Burden and J. Douglas Faires, _Numerical Analysis_ (9th ed.)

  Repeat Exercise 2 (Compendium Problem 1) using the Crank--Nicolson Algorithm.
][
  === Step 1. Set Up the Mesh
  As in Problem 1, $h = 1\/3$, $k = 0.05$, $lambda = 0.028125$, and $w_(1,0) = -w_(2,0) = sqrt(3)$. For Crank--Nicolson we also need
  $ 1 + lambda = 1.028125, quad 1 - lambda = 0.971875, quad lambda \/ 2 = 0.0140625. $

  === Step 2. Form the Matrix Formulation
  Crank--Nicolson solves $A bold(w)^((j)) = B bold(w)^((j-1))$, where
  $ A &= mat(1 + lambda, -lambda\/2; -lambda\/2, 1 + lambda) = mat(1.028125, -0.0140625; -0.0140625, 1.028125) \
    B &= mat(1 - lambda, lambda\/2; lambda\/2, 1 - lambda) = mat(0.971875, 0.0140625; 0.0140625, 0.971875) $
  The boundary values are zero, so there is no boundary vector.

  Again $w_(2,j) = -w_(1,j)$, so the first rows of $B bold(w)^((j-1))$ and $A bold(w)^((j))$ reduce to
  $ "RHS" &= (0.971875 - 0.0140625) w_(1,j-1) = 0.9578125 thin w_(1,j-1) \
    "LHS" &= (1.028125 + 0.0140625) w_(1,j) = 1.0421875 thin w_(1,j) $

  === Step 3. Compute Two Time Steps
  For $t_1 = 0.05$:
  $ "RHS" &= 0.9578125 (1.7320508) = 1.6589799 \
    w_(1,1) &= 1.6589799 / 1.0421875 = 1.5918248 $
  For $t_2 = 0.1$:
  $ "RHS" &= 0.9578125 (1.5918248) = 1.5246697 \
    w_(1,2) &= 1.5246697 / 1.0421875 = 1.4629514 $
  By antisymmetry, $w_(2,1) = -1.5918248$ and $w_(2,2) = -1.4629514$.

  === Step 4. Compare with the Actual Solution and Problem 1

  #align(center, table(
    columns: 5,
    align: center,
    [*$t_j$*], [*Crank--Nicolson*], [*Backward-Diff.*], [*Actual*], [*CN error*],
    [0.05], [1.5918248], [1.5972803], [1.5310229], [0.0608019],
    [0.10], [1.4629514], [1.4729962], [1.3533270], [0.1096244],
  ))

  Crank--Nicolson is slightly more accurate than the Backward-Difference method, but the improvement is small. Its advantage is in the time error, while with $h = 1\/3$ the spatial error dominates, and both methods share the same spatial discretization.

  #solution-box[$ w_(1,2) = 1.4629514, quad w_(2,2) = -1.4629514 quad (t = 0.1) $]
]

== Remixed Problem 1
#qa(auth: "TOMISTA, FATIMA SHINE")[
  Consider the same equation as Problems 1 and 2, but with the right end held at temperature 1:
  $ (#du)/(#dt) - 1/16 #duxx &= 0, quad 0 < x < 1, quad 0 < t; \
    u(0, t) = 0, quad u(1, t) &= 1, quad 0 < t, quad u(x, 0) = x + 2 sin 2 pi x, quad 0 lt.eq x lt.eq 1. $
  + Verify that $u(x, t) = x + 2 e^(-(pi^2 \/ 4) t) sin 2 pi x$ is the actual solution.
  + Using $m = 4$, $T = 0.1$, and $N = 2$, write the matrix formulation of the Backward-Difference and Crank--Nicolson methods, including the boundary terms.
  + Compute both approximations at $t = 0.05$ and $t = 0.1$, and compare them with the actual solution.
][
  === Step 1. Verify the Actual Solution
  Let $u = x + 2 e^(-pi^2 t \/ 4) sin 2 pi x$. Then
  $ u_t &= -(pi^2)/2 e^(-pi^2 t \/ 4) sin 2 pi x \
    u_(x x) &= -8 pi^2 e^(-pi^2 t \/ 4) sin 2 pi x $
  so
  $ u_t - 1/16 u_(x x) = -(pi^2)/2 e^(-pi^2 t \/ 4) sin 2 pi x + (pi^2)/2 e^(-pi^2 t \/ 4) sin 2 pi x = 0. $
  Also $u(0, t) = 0$, $u(1, t) = 1 + 0 = 1$, and $u(x, 0) = x + 2 sin 2 pi x$. All conditions hold.

  === Step 2. Form the Matrix Formulations
  Now $h = 1\/4$ and $k = 0.05$, so
  $ lambda = ((1\/16)(0.05))/(1\/16) = 0.05. $
  The interior nodes are $x = 0.25, 0.5, 0.75$. The boundary values $w_(0,j) = 0$ and $w_(4,j) = 1$ give the boundary vector $bold(b) = (0, 0, 1)^T$. Let $A_0 = "tridiag"(1, -2, 1)$.

  _Backward-Difference:_ $(I - lambda A_0) bold(w)^((j)) = bold(w)^((j-1)) + lambda bold(b)$:
  $ mat(1.1, -0.05, 0; -0.05, 1.1, -0.05; 0, -0.05, 1.1) bold(w)^((j)) = bold(w)^((j-1)) + mat(0; 0; 0.05). $

  _Crank--Nicolson:_ $(I - lambda/2 A_0) bold(w)^((j)) = (I + lambda/2 A_0) bold(w)^((j-1)) + lambda/2 (bold(b) + bold(b))$:
  $ mat(1.05, -0.025, 0; -0.025, 1.05, -0.025; 0, -0.025, 1.05) bold(w)^((j)) = mat(0.95, 0.025, 0; 0.025, 0.95, 0.025; 0, 0.025, 0.95) bold(w)^((j-1)) + mat(0; 0; 0.05). $
  Since the boundary value is constant, $lambda/2 (beta + beta) = lambda beta = 0.05$, the same boundary term as the Backward-Difference method.

  === Step 3. Split Off the Steady State
  The initial values are
  $ bold(w)^((0)) = (0.25 + 2, thin 0.5 + 0, thin 0.75 - 2)^T = (2.25, thin 0.5, thin -1.25)^T. $
  Write $bold(w)^((j)) = bold(x) + bold(v)^((j))$ with $bold(x) = (0.25, 0.5, 0.75)^T$. The linear function $x$ has zero second difference, so it satisfies both schemes exactly together with the boundary term. That leaves $bold(v)^((j))$ with zero boundary values and $bold(v)^((0)) = (2, 0, -2)^T$. As in Problems 1 and 2, $v_2 = 0$ and $v_3 = -v_1$ for all $j$, so each method reduces to one scalar recurrence.

  === Step 4. Compute Two Time Steps
  _Backward-Difference:_ the first row gives $1.1 thin v_(1,j) = v_(1,j-1)$:
  $ v_(1,1) &= 2 \/ 1.1 = 1.8181818 \
    v_(1,2) &= 1.8181818 \/ 1.1 = 1.6528926 $
  Hence
  $ bold(w)^((1)) &= (2.0681818, thin 0.5, thin -1.0681818)^T \
    bold(w)^((2)) &= (1.9028926, thin 0.5, thin -0.9028926)^T $
  Check (first row, step 1): $1.1(2.0681818) - 0.05(0.5) = 2.275 - 0.025 = 2.25 = w_(1,0)$. #sym.checkmark

  _Crank--Nicolson:_ the first row gives $1.05 thin v_(1,j) = 0.95 thin v_(1,j-1)$:
  $ v_(1,1) &= 2(0.95 \/ 1.05) = 1.8095238 \
    v_(1,2) &= 1.8095238(0.95 \/ 1.05) = 1.6371882 $
  Hence
  $ bold(w)^((1)) &= (2.0595238, thin 0.5, thin -1.0595238)^T \
    bold(w)^((2)) &= (1.8871882, thin 0.5, thin -0.8871882)^T $
  Check (right-hand side, step 1): $0.95(2.25) + 0.025(0.5) = 2.15$, and $1.05(2.0595238) - 0.025(0.5) = 2.15$. #sym.checkmark

  === Step 5. Compare with the Actual Solution
  At $x_1 = 0.25$ (the errors at $x_3$ are the same, and at $x_2 = 0.5$ both methods are exact because $sin pi = 0$):

  #align(center, table(
    columns: 6,
    align: center,
    [*$t_j$*], [*Actual*], [*Backward-Diff.*], [*Error*], [*Crank--Nicolson*], [*Error*],
    [0.05], [2.0178730], [2.0681818], [0.0503088], [2.0595238], [0.0416508],
    [0.10], [1.8126875], [1.9028926], [0.0902051], [1.8871882], [0.0745007],
  ))

  The boundary value $u(1, t) = 1$ enters only through the boundary vector $lambda bold(b)$. Both methods reproduce the steady state $u = x$ exactly, so the entire error comes from the decaying $sin 2 pi x$ mode. The per-step factors $1\/1.1$ and $0.95\/1.05$ are the amplification factors $G_"BTCS" = 1\/(1 + 2 lambda)$ and $G_"CN" = (1 - lambda)\/(1 + lambda)$ for this mode. Compared with Problems 1 and 2 ($h = 1\/3$), the finer grid $h = 1\/4$ cuts both errors by more than 20%, and Crank--Nicolson stays more accurate at every step.

  #solution-box[$ "BTCS:" quad bold(w)^((2)) = (1.9028926, thin 0.5, thin -0.9028926)^T \
    "CN:" quad bold(w)^((2)) = (1.8871882, thin 0.5, thin -0.8871882)^T quad (t = 0.1) $]
]

== Links to Exercises
Burden, R. L., & Faires, J. D. (2010). _Numerical Analysis_ (9th ed.). Chapter 12: Numerical Solutions to Partial Differential Equations (Section 12.2: Parabolic Partial Differential Equations, Exercise Set 12.2, pp. 736--738). Brooks/Cole, Cengage Learning.

#pagebreak()
== Compendium Problem 3
#qa(auth: "ESQUILONA, LIANA ESTELLE")[
  *Source:* Exercise 5.4.6 of S.R.K. Iyengar and R. K. Jain, _Numerical Methods_
  
  Use the Crank–Nicolson method to solve the heat equation
  $ u_t = u_(x x), quad 0 <= x <= 1, $ with initial and boundary conditions $ u(x, 0) = sin(pi x), quad u(0, t) = u(1, t) = 0. $

  Take one time step with $h = 1/3$ and $lambda = 1/6$. Find the maximum absolute error on the grid using the exact solution $ u(x, t) = e^(-pi^2 t) sin(pi x). $
  ][
  Let $U_i^n$ denote the numerical approximation at position $x_i = i h$ and time $t_n = n k$, where $k$ is the time-step size. Since $lambda = k/h^2$,
  $ k = lambda h^2 = 1/6 (1/3)^2 = 1/54. $

  Thus, one step takes us from $t_0 = 0$ to $t_1 = 1/54$. The four spatial grid points are
  $ x_0 = 0, quad x_1 = 1/3, quad x_2 = 2/3, quad x_3 = 1. $

  At the initial time, $U_i^0 = sin(pi x_i)$, so
  $
    U_0^0 &= sin(0) = 0, \
    U_1^0 &= sin(pi/3) = sqrt(3)/2, \
    U_2^0 &= sin(2 pi/3) = sqrt(3)/2, \
    U_3^0 &= sin(pi) = 0.
  $
  
  The boundary conditions give $U_0^1 = U_3^1 = 0$. The two unknown temperatures are $U_1^1$ and $U_2^1$.
  
  Crank–Nicolson averages the centered second differences at the old time $t_0$ and the new time $t_1$. Applying it to $u_t = u_(x x)$ gives
  $
    frac(U_i^1 - U_i^0, k)
    = 1/2 (
      frac(U_(i-1)^0 - 2 U_i^0 + U_(i+1)^0, h^2)
      + frac(U_(i-1)^1 - 2 U_i^1 + U_(i+1)^1, h^2)
    ).
  $
  
  Multiply both sides by $k$. Each spatial difference now has coefficient $k/(2 h^2) = lambda/2 = 1/12$. Multiplying through by $12$ gives
  $
    12 U_i^1 - 12 U_i^0
    &= U_(i-1)^0 - 2 U_i^0 + U_(i+1)^0 \
    &quad + U_(i-1)^1 - 2 U_i^1 + U_(i+1)^1.
  $
  
  Collect the new-time terms on the left and the old-time terms on the right. Moving $-2 U_i^1$ to the left gives the new center coefficient $12 + 2 = 14$. Moving $-12 U_i^0$ to the right gives the old center coefficient $12 - 2 = 10$. Therefore,
  $
    -U_(i-1)^1 + 14 U_i^1 - U_(i+1)^1
    = U_(i-1)^0 + 10 U_i^0 + U_(i+1)^0.
  $
  
  Let $A = U_1^1$, $B = U_2^1$, and $s = sqrt(3)/2$.
  
  At $i = 1$, the new values from left to right are $(0, A, B)$, and the old values are $(0, s, s)$. Thus,
  $
    -0 + 14 A - B &= 0 + 10 s + s, \
    14 A - B &= 11 s. quad "(1)"
  $
  
  At $i = 2$, the new values are $(A, B, 0)$, and the old values are $(s, s, 0)$. Thus,
  $
    -A + 14 B - 0 &= s + 10 s + 0, \
    -A + 14 B &= 11 s. quad "(2)"
  $
  
  Subtract equation (2) from equation (1):
  $
    (14 A - B) - (-A + 14 B) &= 11 s - 11 s, \
    15 A - 15 B &= 0, \
    A &= B.
  $
  
  Substitute $B = A$ into equation (1):
  $
    14 A - A &= 11 s, \
    13 A &= 11 s, \
    A = B &= 11/13 dot sqrt(3)/2
           = frac(11 sqrt(3), 26)
           approx 0.73279073.
  $
  
  Therefore, the numerical solution after one time step, in order from $x = 0$ to $x = 1$, is
  $
    (U_0^1, U_1^1, U_2^1, U_3^1)
    approx (0, 0.73279073, 0.73279073, 0).
  $
  
  At $t_1 = 1/54$, the exact solution is
  $ u(x, 1/54) = e^(-pi^2/54) sin(pi x). $
  
  At both interior points, the sine factor equals $sqrt(3)/2$. Hence,
  $
    u(1/3, 1/54) = u(2/3, 1/54)
    = e^(-pi^2/54) frac(sqrt(3), 2)
    approx 0.72136395.
  $
  
  At the two endpoints, the numerical and exact temperatures are both zero, so their errors are zero. The maximum absolute error occurs at both $x = 1/3$ and $x = 2/3$:
  $
    E_("max")
    &= abs(frac(11 sqrt(3), 26) - e^(-pi^2/54) frac(sqrt(3), 2)) \
    &approx 0.01142678.
  $

  #solution-box[The numerical temperature at both interior points is *0.73279073*. The maximum absolute error on the grid is approximately *0.01142678.*]
  ]

== Compendium Problem 4
#qa(auth: "ESQUILONA, LIANA ESTELLE")[
  *Source:* Exercise 55 from Section 9.5.4 of Glyn James, _Advanced Modern Engineering Mathematics_

  Use the five-point difference approximation to solve Laplace's equation
  $
    frac(partial^2 u, partial x^2) + frac(partial^2 u, partial y^2) = 0,
    quad 0 <= x <= 1, quad 0 <= y <= 1,
  $
  subject to the boundary conditions
  $
    u(x, 0) &= 0,          & u(0, y) &= 0, \
    u(x, 1) &= x,          & u(1, y) &= y(2-y).
  $
  Find the approximations to $u(1/2, 1/2)$ for the two grid sizes
  $Delta x = Delta y = 1/2$ and $Delta x = Delta y = 1/4$.
][Let $h = Delta x = Delta y$, and let $U_(i,j)$ approximate
$u(i h, j h)$. At an interior grid point, approximate each second
derivative by a centered difference:
$
  frac(partial^2 u, partial x^2)
  &approx frac(U_(i-1,j) - 2U_(i,j) + U_(i+1,j), h^2), \
  frac(partial^2 u, partial y^2)
  &approx frac(U_(i,j-1) - 2U_(i,j) + U_(i,j+1), h^2).
$

Substitute these expressions into Laplace's equation and multiply by
$h^2$. The two center terms combine to give $-4U_(i,j)$:
$
  U_(i-1,j) + U_(i+1,j) + U_(i,j-1) + U_(i,j+1) - 4U_(i,j) = 0.
$
Solving for the center gives
$
  U_(i,j) = frac(
    U_(i-1,j) + U_(i+1,j) + U_(i,j-1) + U_(i,j+1),
    4
  ).
$
Thus, each interior value equals the average of its left, right,
bottom, and top neighbors.

The grid coordinates in each direction are $0, 1/2, 1$. The center
$(1/2, 1/2)$ is the only interior point. Its four neighbors all lie
on the boundary:
$
  "Left"   quad u(0, 1/2)   &= 0, \
  "Right"  quad u(1, 1/2)   &= frac(1,2)(2-frac(1,2)) = frac(3,4), \
  "Bottom" quad u(1/2, 0)   &= 0, \
  "Top"    quad u(1/2, 1)   &= frac(1,2).
$
Averaging these four values gives the first approximation:
$
  U_(1,1)
  = frac(1,4)(0 + frac(3,4) + 0 + frac(1,2))
  = frac(1,4) dot frac(5,4)
  = frac(5,16)
  = 0.3125.
$

The grid coordinates are now $0, 1/4, 1/2, 3/4, 1$. There are nine
interior points. Label them $A$ through $I$, with $E$ at $(1/2, 1/2)$.

The bottom and left boundaries are zero. Along the top, $u(x,1)=x$.
Along the right edge, use $u(1,y)=y(2-y)$:
$
  u(1, 1/4) &= frac(1,4)(2-frac(1,4)) = frac(7,16), \
  u(1, 1/2) &= frac(1,2)(2-frac(1,2)) = frac(3,4), \
  u(1, 3/4) &= frac(3,4)(2-frac(3,4)) = frac(15,16).
$

The columns show $x$, and the rows show $y$.

#align(center)[
  #table(
    columns: 6,
    align: center,
    inset: 4pt,
    stroke: 0.4pt,
    [$y$ / $x$], [$0$], [$1/4$], [$1/2$], [$3/4$], [$1$],
    [$1$],       [$0$], [$1/4$], [$1/2$], [$3/4$], [$1$],
    [$3/4$],     [$0$], [$G$],   [$H$],   [$I$],   [$15/16$],
    [$1/2$],     [$0$], [$D$],   [$E$],   [$F$],   [$3/4$],
    [$1/4$],     [$0$], [$A$],   [$B$],   [$C$],   [$7/16$],
    [$0$],       [$0$], [$0$],   [$0$],   [$0$],   [$0$],
  )
]

The four neighbors of $E$ are $D$ on the left, $F$ on the right,
$B$ below, and $H$ above. The five-point formula gives
$
  4E = B+D+F+H.
$
Since we need only $E$, we can solve for the sum of its four
neighbors without finding each value individually.

Reading the neighbors of each point in the order left, right, bottom, top:
$
  4B &= A+C+0+E, \
  4D &= 0+E+A+G, \
  4F &= E+frac(3,4)+C+I, \
  4H &= G+I+E+frac(1,2).
$
Adding the equations counts each of $A,C,G,I$ twice and $E$ four times.
The boundary terms add to $3/4 + 1/2 = 5/4$, so
$
  4(B+D+F+H) = 2(A+C+G+I) + 4E + frac(5,4).
$
From Step A, $B+D+F+H=4E$. Substitution gives
$
  16E = 2(A+C+G+I) + 4E + frac(5,4). quad "(1)"
$

Applying the five-point formula at the four corners of the interior grid:
$
  4A &= 0+B+0+D, \
  4C &= B+frac(7,16)+0+F, \
  4G &= 0+H+D+frac(1,4), \
  4I &= H+frac(15,16)+F+frac(3,4).
$
Each of $B,D,F,H$ appears twice. The boundary terms add to
$
  frac(7,16) + frac(1,4) + frac(15,16) + frac(3,4)
  = frac(7+4+15+12,16)
  = frac(19,8).
$
Adding the four equations and using $B+D+F+H=4E$ gives
$
  4(A+C+G+I)
  &= 2(B+D+F+H) + frac(19,8) \
  &= 8E + frac(19,8).
$
Divide by $4$:
$
  A+C+G+I = 2E + frac(19,32). quad "(2)"
$

Substituting equation (2) into equation (1):
$
  16E &= 2(2E + frac(19,32)) + 4E + frac(5,4) \
      &= 4E + frac(19,16) + 4E + frac(20,16) \
      &= 8E + frac(39,16).
$
Subtract $8E$ from both sides, then divide by $8$:
$
  8E = frac(39,16)
  quad => quad
  E = frac(39,128) = 0.3046875.
$

Therefore, the final approximations are the following.

#solution-box[$
  h = frac(1,2): quad u(1/2, 1/2) &approx frac(5,16) = 0.3125, \
  h = frac(1,4): quad u(1/2, 1/2) &approx frac(39,128) = 0.3046875
$]
]

== Remixed Problem 2
#qa(auth: "ESQUILONA, LIANA ESTELLE")[A rod satisfies the heat equation $u_t = u_(x x)$ on $0 <= x <= 1$, with both ends held at zero and initial temperature $u(x, 0) = sin(pi x)$. Use the spatial grid with $h = 1/3$.

In Compendium Problem 3, one Crank–Nicolson step of length $1/54$ gave the temperature $frac(11 sqrt(3), 26)$ at both interior grid points.

Suppose you are given this temperature profile and told that it was obtained by taking one BTCS step from the same initial data. What time-step length would you infer?][The initial temperature at each interior point is
$
  s = sin(pi/3) = sin(2 pi/3) = sqrt(3)/2.
$

We can let $T$ for the temperature at each interior point after the step. From Compendium Problem 3,
$
  T = frac(11 sqrt(3), 26) = 11/13 dot s.
$

Thus, the BTCS step must leave exactly $11/13$ of the initial temperature at each interior point.

Let $k$ be the unknown BTCS time-step length and let $r = k/h^2$. Write $U_i^0$ for the initial temperature and $U_i^1$ for the temperature after one step. The BTCS equation is
$
  U_i^1 - U_i^0
  = r (U_(i-1)^1 - 2 U_i^1 + U_(i+1)^1).
$

At $x = 1/3$, the old center temperature is $s$, and the three new temperatures from left to right are $(0, T, T)$. Substituting gives
$
  T - s &= r (0 - 2 T + T) \
        &= -r T.
$

At $x = 2/3$, the three new temperatures are $(T, T, 0)$, so the second interior point gives the same equation. Solving for $r$ gives
$
  T - s &= -r T, \
  s &= (1 + r) T, \
  r &= s/T - 1 \
    &= 13/11 - 1 \
    &= 2/11.
$

Since $r = k/h^2$, the inferred BTCS time step is
$
  k = r h^2 = 2/11 dot (1/3)^2 = 2/99.
$
  #solution-box[BTCS reproduces the given grid temperatures with a time step of $2/99$ or $approx 0.overline(02)$.]
]
== Links to Exercises
Iyengar, S. R. K., & Jain, R. K. (2009). Numerical Methods. Chapter 5, Boundary Value Problems in Ordinary Differential Equations and Initial & Boundary Value Problems in Partial Differential Equations (Section 5.5, Exercise 5.4, Problem 1, p. 289).New Age International.

James, G., Burley, D., Clements, D., Dyke, P., Searl, J., Steele, N., & Wright, J. (2011). Advanced Modern Engineering Mathematics (4th ed.). Chapter 9, Partial Differential Equations (Section 9.5, Exercise 55, p. 801). Prentice Hall, Pearson Education.


#pagebreak()
== Compendium Problem 5
#qa(auth: "LIM, GABRIELLE KYROS")[
  *Source:* Part 2b from Norwegian University of Science and Technology, Institutt for matematiske fag, TMA4125 Matematikk 4N Spring 2017, Exercise Set 13

  A parabolic evolution equation is given by
  $
    frac(partial u, partial t) = frac(partial^2 u, partial x^2) + frac(partial u, partial x), quad 0 < x < 1, t > 0
  $
  with boundary conditions $u(0, t) = 0$, $u(1, t) = 1$, and initial condition $u(x, 0) = x$.

  Modify the Crank-Nicolson scheme to obtain a numerical method for the given equation.

  Using step sizes $h = k = 1/4$, write down a system of linear equations for the first time step.
][
  Here, we have an extra $u_x$ term on the right-hand side, so we must account for it with regards to the Crank-Nicolson scheme.

  Recall that we have the standard derivation using the one-dimensional heat equation $u_t = c u_(x x)$
  $
    (u_(i, j+1)-u_(i, j))/k
    =c/2((u_(i-1, j+1)-2u_(i, j+1)+u_(i+1,j+1))/h^2 + (u_(i-1, j)-2u_(i, j)+u_(i+1,j))/h^2).
  $

  Note that the expression substitution for $u_(x x)$ is based on the central difference approximation for a second-order partial derivative. Thus, we also use central differences for $u_x$, where we make the substitution
  $
    u_x approx 1/2((u_(i+1,j+1) - u_(i-1,j+1))/(2h)+(u_(i+1,j) - u_(i-1,j))/(2h)).
  $

  Also note that $c = 1$ and $h = k = 1/4$, so combining both:
  $
    4(u_(i, j+1)-u_(i, j))
    =8((u_(i-1, j+1)-2u_(i, j+1)+u_(i+1,j+1)) + (u_(i-1, j)-2u_(i, j)+u_(i+1,j))) \ + ((u_(i+1,j+1) - u_(i-1,j+1))+(u_(i+1,j) - u_(i-1,j))).
  $

  Our next step is to move all $(j+1)$-indexed terms to the LHS, while all $j$-indexed terms to the RHS:
  $
    &4(u_(i, j+1) - u_(i, j))
    = 8((u_(i-1, j+1) - 2u_(i, j+1) + u_(i+1, j+1)) + (u_(i-1, j) - 2u_(i, j) + u_(i+1, j))) \
    &quad + ((u_(i+1, j+1) - u_(i-1, j+1)) + (u_(i+1, j) - u_(i-1, j))) \
    &arrow.r.long.double 4u_(i, j+1) - 4u_(i, j)
    = 7u_(i-1, j+1) - 16u_(i, j+1) + 9u_(i+1, j+1) + 7u_(i-1, j) - 16u_(i, j) + 9u_(i+1, j) \
    &arrow.r.long.double -7u_(i-1, j+1) + 20u_(i, j+1) - 9u_(i+1, j+1)
    = 7u_(i-1, j) - 12u_(i, j) + 9u_(i+1, j)
  $

  We have obtained our equation; now, we set up for the first time step (where $j = 0$, $j + 1 = 1$).

  Using our conditions, we have:
  - $u_(0,0) = u(0, 0) = 0$
  - $u_(1,0) = u(1/4, 0) = 1/4$
  - $u_(2,0) = u(1/2, 0) = 1/2$
  - $u_(3,0) = u(3/4, 0) = 3/4$
  - $u_(4,0) = u(1, 0) = 1$
  - $u_(0,1) = u(0, 1/4) = 0$
  - $u_(4,1) = u(1, 1/4) = 1$

  We evaluate the recurrence at each interior node $i = 1, 2, 3$:
  - $i = 1$
    $
      -7(0) + 20u_(1, 1) - 9u_(2, 1)
      = 7(0) - 12(1/4) + 9(1/2) \
      arrow.r.long.double 20u_(1, 1) - 9u_(2, 1) = 3/2
    $
  - $i = 2$
    $
      -7u_(1, 1) + 20u_(2, 1) - 9u_(3, 1)
      = 7(1/4) - 12(1/2) + 9(3/4) \
      arrow.r.long.double -7u_(1, 1) + 20u_(2, 1) - 9u_(3, 1)
      = 5/2
    $
  - $i = 3$
    $
      -7u_(2, 1) + 20u_(3, 1) - 9(1)
      = 7(1/2) - 12(3/4) + 9(1) \
      arrow.r.long.double -7u_(2, 1) + 20u_(3, 1)
      = 25/2
    $

  With this, the final system for the first time step is
  #solution-box[$
  mat(20, -9, 0;
      -7, 20, -9;
      0, -7, 20)
  mat(
    u_(1,1);
    u_(2,1);
    u_(3,1);
  ) =
  mat(
    3/2;
    5/2;
    25/2;
  ).
  $]
]

#pagebreak()
== Compendium Problem 6
#qa(auth: "LIM, GABRIELLE KYROS")[
  *Source:* Item 7b from Mathematics with Applications in Computer Science, Differential Equations and Numerical Solutions, MMT-007/TMA/2026

  Solve the heat conduction equation $u_t = u_(x x)$ in the region $R(0 <= x <= 1, t > 0)$ with the initial and boundary conditions $u(x, 0) = 0$, $u(0, t) = 0$, $u(1, t) = t$ using Crank-Nicolson method with $h = 0.20$ and $r = k/h^2 = 1$ up to two time steps.
][
  Note that $r = k/h^2 = 1 arrow.r.double h^2r = k arrow.r.double 0.20^2(1) = k arrow.r.double k = 0.04$.
  
  From our conditions, we have:
  - $u_(0,0) = u(0, 0) = 0$
  - $u_(0,1) = u(0, 0.04) = 0$
  - $u_(0,2) = u(0, 0.08) = 0$
  - $u_(1,0) = u(0.2, 0) = 0$
  - $u_(2,0) = u(0.4, 0) = 0$
  - $u_(3,0) = u(0.6, 0) = 0$
  - $u_(4,0) = u(0.8, 0) = 0$
  - $u_(5,0) = u(1, 0) = 0$
  - $u_(5,1) = u(1, 0.04) = 0.04$
  - $u_(5,2) = u(1, 0.08) = 0.08$

  Recall the Crank-Nicolson equation
  $
    -frac(r, 2) u_(i-1,j+1)+(1+r)u_(i,j+1)- frac(r, 2)u_(i+1,j+1)=frac(r, 2) u_(i-1,j)+(1-r)u_(i,j) + frac(r, 2)u_(i+1,j) \
    arrow.r.double.long -r u_(i-1,j+1)+2(1+r)u_(i,j+1)- r u_(i+1,j+1)=r u_(i-1,j)+2(1-r)u_(i,j) + r u_(i+1,j)
  $

  With $r = 1$, we evaluate the recurrence at each interior node $i = 1, 2, 3, 4$. At time step $j = 0$:
  - $i = 1$
    $
      4u_(1,1) - u_(2,1) = 0
    $
  - $i = 2$
    $
      -u_(1,1) + 4u_(2,1) - u_(3,1) = 0
    $
  - $i = 3$
    $
      -u_(2,1) + 4u_(3,1) - u_(4,1) = 0
    $
  - $i = 4$
    $
      -u_(3,1) + 4u_(4,1) = 0.04
    $

  So our SLE here is:
  $
  mat(4, -1, 0, 0;
      -1, 4, -1, 0;
      0, -1, 4, -1;
      0, 0, -1, 4)
  mat(
    u_(1,1);
    u_(2,1);
    u_(3,1);
    u_(4,1);
  ) =
  mat(
    0;
    0;
    0;
    0.04;
  ).
  $

  This gives $u_(1,1) = 1/5225 approx 0.000191$, $u_(2,1) = 4/5225 approx 0.000766$, $u_(3,1) = 15/5225 approx 0.002871$, $u_(4,1) = 56/5225 approx 0.010718$.

  Now, we proceed with time step $j = 1$:
  - $i = 1$
  $
    4u_(1,2) - u_(2,2) = u_(0,1) + u_(2,1) = 4/5225
  $
  - $i = 2$
  $
    -u_(1,2) + 4u_(2,2) - u_(3,2) = u_(1,1) + u_(3,1) = 16/5225
  $
  - $i = 3$
  $
    -u_(2,2) + 4u_(3,2) - u_(4,2) = u_(2,1) + u_(4,1) = 60/5225
  $
  - $i = 4$
  $
    -u_(3,2) + 4u_(4,2) - u_(5,2) = u_(3,1) + u_(5,1) arrow.r.double.long -u_(3,2) + 4u_(4,2) = u_(3,1) + u_(5,1) + u_(5,2) = 642/5225
  $

  So our SLE here is:
  $
  mat(4, -1, 0, 0;
      -1, 4, -1, 0;
      0, -1, 4, -1;
      0, 0, -1, 4)
  mat(
    u_(1,2);
    u_(2,2);
    u_(3,2);
    u_(4,2);
  ) =
  1/5225
  mat(
    4;
    16;
    60;
    642;
  ).
  $

  #solution-box[Which yields $u_(1,2) = 1346/1092025 approx 0.001233$, $u_(2,2) = 4548/1092025 approx 0.004165$, $u_(3,2) = 13502/1092025 approx 0.012364$, $u_(4,2) = 36920/1092025 approx 0.033809$].
]

#pagebreak()
== Remixed Problem 3
#qa(auth: "LIM, GABRIELLE KYROS")[
  Compendium Problem 5 fixes the boundary condition $u(1, t) = 1$ and initial condition $u(x, 0) = x$ for the PDE $u_t = u_(x x) + u_x$.

  Redo the problem, but use the conditions from Compendium Problem 6 ($u(x, 0) = 0$, $u(1, t) = t$, and $r = k/h^2 = 1$ (fix $h = 1/4$)) instead, and then solve for two time steps.
][
  We reuse the equation from Compendium Problem 5:
  $
    (u_(i, j+1)-u_(i, j))/k
    = c/2((u_(i-1, j+1)-2u_(i, j+1)+u_(i+1,j+1))/h^2 + (u_(i-1, j)-2u_(i, j)+u_(i+1,j))/h^2) \
    + c/2((u_(i+1,j+1) - u_(i-1,j+1))/(2h) + (u_(i+1,j) - u_(i-1,j))/(2h)).
  $

  Note that $c = 1$, $h = 1/4$, and $r = k/h^2 = 1 arrow.r.double k = 1/16$.

  We substitute then isolate $j$- and $(j+1)$-indexed points:
  $
    &16(u_(i, j+1)-u_(i, j))
    = 8((u_(i-1, j+1)-2u_(i, j+1)+u_(i+1,j+1)) + (u_(i-1, j)-2u_(i, j)+u_(i+1,j))) \
    &quad + ((u_(i+1,j+1) - u_(i-1,j+1)) + (u_(i+1,j) - u_(i-1,j))) \
    &arrow.r.double.long 16u_(i, j+1) - 16u_(i, j)
    = 7u_(i-1, j+1) - 16u_(i, j+1) + 9u_(i+1, j+1) + 7u_(i-1, j) - 16u_(i, j) + 9u_(i+1, j) \
    &arrow.r.double.long -7u_(i-1, j+1) + 32u_(i, j+1) - 9u_(i+1, j+1)
    = 7u_(i-1, j) + 9u_(i+1, j).
  $

  From our conditions, we have:
  - $u_(0,0) = u(0, 0) = 0$
  - $u_(0,1) = u(0, 1/16) = 0$
  - $u_(0,2) = u(0, 1/8) = 0$
  - $u_(1,0) = u(1/4, 0) = 0$
  - $u_(2,0) = u(1/2, 0) = 0$
  - $u_(3,0) = u(3/4, 0) = 0$
  - $u_(4,0) = u(1, 0) = 0$
  - $u_(4,1) = u(1, 1/16) = 1/16$
  - $u_(4,2) = u(1, 1/8) = 1/8$

  We evaluate the recurrence at each interior node $i = 1, 2, 3$. At time step $j = 0$:
  - $i = 1$
      $
        32u_(1,1) - 9u_(2,1) = 0
      $
  - $i = 2$
      $
        -7u_(1,1) + 32u_(2,1) - 9u_(3,1) = 0
      $
  - $i = 3$
      $
        -7u_(2,1) + 32u_(3,1) - 9u_(4,1) = 0 arrow.r.double.long -7u_(2,1) + 32u_(3,1) = 9/16
      $

  So our SLE here is:
  $
  mat(32, -9, 0;
      -7, 32, -9;
      0, -7, 32)
  mat(
    u_(1,1);
    u_(2,1);
    u_(3,1);
  ) =
  mat(
    0;
    0;
    9/16;
  ).
  $

  This gives $u_(1,1) = 729/459776 approx 0.001586$, $u_(2,1) = 2592/459776 = 81/14368 approx 0.005638$, and $u_(3,1) = 8649/459776 approx 0.018811$.

  Proceed with time step $j = 1$:
  - $i = 1$
      $
        32u_(1,2) - 9u_(2,2) = 7u_(0,1) + 9u_(2,1) = 729/14368
      $
  - $i = 2$
      $
        -7u_(1,2) + 32u_(2,2) - 9u_(3,2) = 7u_(1,1) + 9u_(3,1) = 2592/14368
      $
  - $i = 3$
      $
        -7u_(2,2) + 32u_(3,2) - 9u_(4,2) = 7u_(2,1) + 9u_(4,1) \
        arrow.r.double.long -7u_(2,2) + 32u_(3,2) = 7u_(2,1) + 9u_(4,1) + 9u_(4,2) = 24813/14368
      $

  So our SLE is:
  $
  mat(32, -9, 0;
      -7, 32, -9;
      0, -7, 32)
  mat(
    u_(1,2);
    u_(2,2);
    u_(3,2);
  ) =
  1/14368
  mat(
    729;
    2592;
    24813;
  ).
  $

  #solution-box[Which yields $u_(1,2) = 1728459/206439424 approx 0.008373$, $u_(2,2) = 4981824/206439424 approx 0.024132$, and $u_(3,2) = 12230811/206439424 approx 0.059246$.]
]

== References (Compendium Problems 5-6)
Norwegian University of Science
and Technology (2017). _Exercise set 13_ (TMA4125 Matematikk 4N). Retrieved from https://wiki.math.ntnu.no/_media/tma4125/2017v/ex13.pdf

Ignou University (2026). _MMT-007_ (Mathematics with Applications in Computer Science: Differential Equations and Numerical Solutions). Retrieved from https://www.ignou.ac.in/viewFile/SOS/assignments/MMT-007-2026.pdf


#pagebreak()
== Compendium Problem 7
#qa(auth: "FELIX, RAPHAEL ANTON")[
  *Source:* Burden and Faires, _Numerical Analysis_, 9th edition, Section 12.2, Exercise 1

  Use the backward-difference method (BTCS) to approximate
  $ u_t = u_(x x), quad 0 < x < 2, quad t > 0, $
  subject to
  $ u(0,t) = u(2,t) = 0, quad u(x,0) = sin(pi x/2). $
  Take four spatial subintervals and two time steps up to $T = 0.1$.
  Compare the approximations with
  $ u(x,t) = e^(-pi^2 t/4) sin(pi x/2). $
][
  === Step 1. Set up the BTCS system

  Let $w_i^j approx u(x_i,t_j)$, where $x_i = i h$ and $t_j = j k$.
  The mesh parameters are
  $ h = 2/4 = 0.5, quad k = 0.1/2 = 0.05, quad r = k/h^2 = 0.2. $
  Applying BTCS gives
  $ -r w_(i-1)^(j+1) + (1+2r) w_i^(j+1) - r w_(i+1)^(j+1) = w_i^j. $
  The boundary values remain zero. Thus, for the three interior nodes,
  $ mat(1.4,-0.2,0; -0.2,1.4,-0.2; 0,-0.2,1.4)
    vec(w_1^(j+1),w_2^(j+1),w_3^(j+1))
    = vec(w_1^j,w_2^j,w_3^j), $
  with initial vector
  $ bold(w)^0 = vec(sqrt(2)/2,1,sqrt(2)/2). $

  === Step 2. Solve at the two time levels

  Symmetry gives $w_1^j = w_3^j = a_j$ and $w_2^j = b_j$. The system reduces to
  $ 1.4 a_(j+1) - 0.2 b_(j+1) = a_j, $
  $ -0.4 a_(j+1) + 1.4 b_(j+1) = b_j. $
  Solving these equations successively yields
  $ bold(w)^1 approx vec(0.63295186,0.89512910,0.63295186), quad
    bold(w)^2 approx vec(0.56657363,0.80125611,0.56657363). $

  === Step 3. Compare with the exact solution

  #table(
    columns: 5,
    table.header([$t$], [$x$], [BTCS], [Exact], [Absolute error]),
    [0.05], [0.5], [0.63295186], [0.62503749], [0.00791437],
    [0.05], [1.0], [0.89512910], [0.88393650], [0.01119261],
    [0.05], [1.5], [0.63295186], [0.62503749], [0.00791437],
    [0.10], [0.5], [0.56657363], [0.55249345], [0.01408018],
    [0.10], [1.0], [0.80125611], [0.78134373], [0.01991238],
    [0.10], [1.5], [0.56657363], [0.55249345], [0.01408018],
  )

  #solution-box[
    At $t=0.1$, the interior approximation is
    $ bold(w)^2 approx vec(0.56657363,0.80125611,0.56657363). $
    The largest absolute nodal error is approximately $0.01991238$.
  ]
]

#pagebreak()
== Compendium Problem 8
#qa(auth: "FELIX, RAPHAEL ANTON")[
  *Source:* Burden and Faires, _Numerical Analysis_, 9th edition, Section 12.2, Exercise 7 applied to Exercise 5(a)

  Apply BTCS to
  $ u_t = u_(x x), quad 0 < x < 2, quad t > 0, $
  with
  $ u(0,t) = u(2,t) = 0, quad u(x,0) = sin(2 pi x). $
  Use $h=0.4$ and $k=0.1$, and compare the result at $t=0.5$ with
  $ u(x,t) = e^(-4 pi^2 t) sin(2 pi x). $
  Repeat using $k=0.05$ while keeping the same spatial mesh.
][
  === Step 1. Form the system

  The interior nodes are $0.4,0.8,1.2,1.6$, so
  $ bold(w)^0 approx vec(0.58778525,-0.95105652,0.95105652,-0.58778525). $
  For either time step, solve
  $ B(r) bold(w)^(j+1) = bold(w)^j, quad r=k/(0.4)^2, $
  where
  $ B(r) = mat(
    1+2r,-r,0,0;
    -r,1+2r,-r,0;
    0,-r,1+2r,-r;
    0,0,-r,1+2r
  ). $
  With $k=0.1$, $r=0.625$ and five steps are needed. With $k=0.05$,
  $r=0.3125$ and ten steps are needed.

  === Step 2. Compute the repeated updates

  The initial values form a discrete sine mode. Write
  $ w_i^j = A_j sin(2 pi x_i), quad A_0=1. $
  Since
  $ sin(2 pi x_(i-1)) + sin(2 pi x_(i+1))
    = 2 cos(2 pi h) sin(2 pi x_i), $
  substitution into the BTCS equation gives
  $ A_(j+1) = G A_j, quad
    G = 1/(1+4r sin^2(pi h)). $
  Thus $bold(w)^j = G^j bold(w)^0$. This computes the same updates as
  solving the tridiagonal system at every step.

  For $k=0.1$,
  $ G approx 0.30662890, quad
    bold(w)^5 approx vec(0.00159325,-0.00257793,0.00257793,-0.00159325). $
  For $k=0.05$,
  $ G approx 0.46934351, quad
    bold(w)^10 approx vec(0.00030488,-0.00049330,0.00049330,-0.00030488). $
  The calculations use unrounded values of $G$ and the initial vector.

  === Step 3. Compare at the same final time

  At $t=0.5$, the exact solution is $e^(-2 pi^2) sin(2 pi x)$.

  #table(
    columns: 4,
    table.header([$x$], [BTCS, $k=0.1$], [BTCS, $k=0.05$], [Exact]),
    [0.4], [0.00159325], [0.00030488], [$1.57249 times 10^(-9)$],
    [0.8], [−0.00257793], [−0.00049330], [$-2.54435 times 10^(-9)$],
    [1.2], [0.00257793], [0.00049330], [$2.54435 times 10^(-9)$],
    [1.6], [−0.00159325], [−0.00030488], [$-1.57249 times 10^(-9)$],
  )

  #solution-box[
    The maximum absolute nodal error decreases from approximately
    $0.00257793$ to $0.00049330$ when the time step is halved.
  ]

  Both computations remain stable, including the case $r=0.625$.
  The smaller time step improves the result, although the fixed, coarse
  spatial mesh still limits accuracy. Stability does not remove the need
  to check the discretization error.
]

#pagebreak()
== Remixed Problem 4
#qa(auth: "FELIX, RAPHAEL ANTON")[
  *Source:* Original problem combining the BTCS linear-system setup in
  Compendium Problem 7 with the time-step comparison in Compendium Problem 8.

  A short heat pulse is applied near the center of a rod of unit length.
  Both ends are held at the reference temperature. In nondimensional variables,
  the excess temperature satisfies
  $ u_t=u_(x x), quad 0<x<1, quad t>0, $
  $ u(0,t)=u(1,t)=0, quad u(x,0)=max(1-4 abs(x-1/2),0). $
  Use $h=1/4$, giving the interior initial vector $bold(w)^0=vec(0,1,0)$.

  + Find the BTCS approximation at $T=1/16$ using one time step.
  + Repeat using two equal time steps and compare the final profiles.
  + Compute one FTCS step of length $1/16$. Explain whether its result is
    physically reasonable and what the comparison shows about stability.
][
  === Step 1. Take one full BTCS step

  Here $k=1/16$ and $r=k/h^2=1$. Hence
  $ mat(3,-1,0; -1,3,-1; 0,-1,3) bold(w)^1 = vec(0,1,0). $
  By symmetry, let $bold(w)^1=vec(a,b,a)$. Then
  $ 3a-b=0, quad -2a+3b=1. $
  Substituting $b=3a$ gives $7a=1$, so
  $ bold(w)^1 = vec(1/7,3/7,1/7). $

  === Step 2. Take two half steps

  Now $k=1/32$ and $r=1/2$, giving
  $ H=mat(2,-1/2,0; -1/2,2,-1/2; 0,-1/2,2). $
  For the first half step, symmetry reduces $H bold(w)^1=bold(w)^0$ to
  $ 2a-b/2=0, quad -a+2b=1. $
  Thus
  $ bold(w)^1=vec(1/7,4/7,1/7). $
  For the second half step, solve $H bold(w)^2=bold(w)^1$:
  $ 2a-b/2=1/7, quad -a+2b=4/7. $
  The first equation gives $b=4a-2/7$. Substituting into the second gives
  $7a=8/7$. Therefore,
  $ bold(w)^2=vec(8/49,18/49,8/49). $

  === Step 3. Compare with FTCS

  A full FTCS step has $r=1$ and uses
  $ w_i^1 = r w_(i-1)^0 + (1-2r) w_i^0 + r w_(i+1)^0. $
  Applying this to $vec(0,1,0)$ with zero boundary values gives
  $ bold(w)^1=vec(1,-1,1). $

  #table(
    columns: 4,
    table.header([Method at $T=1/16$], [$x=1/4$], [$x=1/2$], [$x=3/4$]),
    [BTCS: one full step], [$1/7$], [$3/7$], [$1/7$],
    [BTCS: two half steps], [$8/49$], [$18/49$], [$8/49$],
    [FTCS: one full step], [$1$], [$-1$], [$1$],
  )

  #solution-box[
    Both BTCS approximations remain nonnegative. The FTCS result gives a
    negative central temperature despite nonnegative initial and boundary
    data, violating the heat equation's maximum principle. Its choice
    $r=1$ exceeds the FTCS stability bound $r <= 1/2$.
  ]

  The two BTCS profiles differ even though they represent the same final
  time. Unconditional stability allows either time step, but it does not
  make the numerical result independent of the time step. Without an exact
  or sufficiently refined reference, this comparison alone does not measure
  which BTCS result is more accurate.
]

=== Reference for Compendium Problems 7 and 8
Burden, R. L., and Faires, J. D. _Numerical Analysis_. 9th ed., Brooks/Cole,
Cengage Learning

