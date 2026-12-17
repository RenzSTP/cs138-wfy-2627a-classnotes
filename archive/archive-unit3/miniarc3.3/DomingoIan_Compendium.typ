#import "../assets.typ": qa, note, solution-box

#set par(justify: true)
#set math.equation()
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

// Problems: 
= Partial Differential Equations

#let du = $partial u$
#let duu = $partial^2 u$
#let dt = $partial t$
#let dx = $partial x$

#let w(i,j) = $w_(#i, #j)$

== Compendium Problem 1
#qa(auth: "DOMINGO, ADRIAN CHRISTIAN E.")[
  *Source:* Exercise Set 12.2.1 of Burden & Faires. Numerical Analysis. \

  Approximate the solution to the following partial differential equation using the Backward-Difference method.
  
  $ #du/#dt - #duu/#dx^2 = 0, quad 0 < x < 2, wide 0 < t; $
  $ u(0, t) = u(2, t) = 0, quad 0 < t, quad u(x, 0) = sin pi/2 x, quad 0 <= x <= 2. $

  Use $m = 4$, $T = 0.1$, and $N = 2$, and compare your results to the actual solution $u(x, t) = e^(-(pi^2 \/ 4) t) sin pi/2 x$.
][
  We have the equation
  $ #du/#dt - alpha^2 #duu/#dx^2 = 0 $
  with $alpha = 1$. Since $l = 2$, we have spatial domain $0 <= x <= 2$. Since $T = 0.1$, we have time domain $0 <= t <= 0.1$.

  We first calculate the spatial step size $h$.
  $ h = l/m = 2/4 = 0.5 $
  $ therefore x_0 = 0, x_1 = 0.5, x_2 = 1.0, x_3 = 1.5, x_4 = 2.0 $

  We then calculate time step size $k$.
  $ k = T/N = 0.1/2 = 0.05 $
  $ therefore t_0 = 0, t_1 = 0.05, t_2 = 0.10 $

  Now for mesh ratio $lambda$, we have:
  $ lambda = (alpha^2 k)/h^2 = (1 dot 0.05)/(0.5^2) = 0.2 $

  The backwards-difference method (according to Burden & Faires) is:
  $ (w_(i, j) - w_(i, j-1))/k - alpha^2 (w_(i + 1, j) - 2w_(i,j) + w_(i-1, j))/h^2 $

  Substituting $alpha = 1$, multiplying through by $k$, and substituting $lambda = k/h^2$, we get the following implicit system:
  $ -lambda w_(i-1, j) + (1 + 2 lambda)w_(i,j) - lambda w_(i+1, j) = w_(i, j-1) $

  And with $lambda = 0.2$:
  $ -0.2 w_(i-1,j) + 1.4 w_(i,j) -0.2w_(i+1, j) = w_(i,j-1) $

  We have $i=1,2,3$, creating the matrix and applying the boundary conditions $w_(0,j) = w_(4,j) = 0$ for all $j$, we get the following system $A w^(j) = w^(j-1)$:

  $ mat(1.4, -0.2, 0; -0.2, 1.4, -0.2; 0, -0.2, 1.4) mat(w_(1,j); w_(2,j); w_(3,j)) = mat(w_(1,j-1); w_(2,j-1); w_(3,j-1)) $

  With the initial condition: $j=0, t_0 = 0$

  Evaluating $#w("i", 0) = u (x_i, 0) = e^(-((pi^2)/4)(0)) sin(pi/2 x_i) = sin(pi/2 x_i)$:

  $ #w(0,0) = sin(0) = 0 $
  $ #w(1,0) = sin(pi/4) = sqrt(2)/2 approx 0.7071 $
  $ #w(2,0) = sin(pi/2) = 1 $
  $ #w(3,0) = sin(3pi/4) = sqrt(2)/2 approx 0.7071 $
  $ #w(4,0) = sin(pi) = 0 $

This would result in the following matrix:

#let aw(w1, w2, w3, a, b, c) = $ mat(1.4, -0.2, 0; -0.2, 1.4, -0.2; 0, -0.2, 1.4) mat(#w1 ; #w2 ; #w3) = mat(#a ; #b ; #c) $

#aw(w(1,1), w(2,1), w(3,1), 0.7071, 1, 0.7071)

We get: $#w(1,1) = #w(3,1) approx 0.6329519, #w(2,1) approx 0.8951291$. Now at $j=2, t_2 = 0.10$

#aw(w(1,2), w(2,2), w(3,2), 0.6329519, 0.8951291, 0.6329519)

This would result in $#w(1,2) = #w(3,2) approx 0.5665736, #w(2,2) approx 0.8012561$

Recall that #w($x_i$,$t$) $= u(x_i, t) = e^(-(pi^2/4)(t)) sin(pi/2 x_i)$


$therefore$ We get the following approximations:

#solution-box[
$ #w(0.0,0.1) = u(0, 0.1) = 0  $
$ #w(0.5,0.1) = u(0.5, 0.1) approx 0.5665736  $
$ #w(1.0,0.1) = u(1.0, 0.1) approx 0.8012561  $
$ #w(1.5,0.1) = u(1.5, 0.1) approx 0.5665736  $
$ #w(2.0,0.1) = u(2.0, 0.1) = 0  $
]
\
Now, we compare that to the actual values:

#align(center)[
#table(
  columns: (auto, auto, auto, auto,),
  inset: 10pt,
  align: horizon,table.header([*$i$*], [*$x_i$*], [*$w_(i,2)$*], [*$u(x_i, 0.1)$*]),

  [0],
  [0.0],
  [0],
  [0],

  [1],
  [0.5],
  [0.5665736],
  [0.5524935],

  [2], 
  [1.0],
  [0.8012561],
  [0.7813437],

  [3],
  [1.5],
  [0.5665736],
  [0.5524935],

  [4],
  [2.0],
  [0],
  [0],
)
]
\

]

== Compendium Problem 2
#qa(auth: "DOMINGO, ADRIAN CHRISTIAN E.")[
  *Source:* Exercise 12.2.2 of William Trench. Elementary Differential Equations with Boundary Value Problems. \

  Solve the initial-boundary value problem
  $ (partial^2 u)/(partial t^2) = 9 (partial^2 u)/(partial x^2), quad 0 < x < 1, quad t > 0, $
  $ u(0, t) = 0, quad u(1, t) = 0, quad t > 0, $
  $ u(x, 0) = x(1 - x), quad u_t(x, 0) = 0, quad 0 <= x <= 1. $
][
  We solve this using Separation of Variables by letting $u(x, t) = X(x) T(t)$. Substituting into the wave equation gives
  $ X(x) T''(t) = 9 X''(x) T(t) arrow.r.double (X''(x))/X(x) = (T''(t))/(9 T(t)) = -lambda. $

  This separates into two ordinary Differential equations:
  $ X''(x) + lambda X(x) = 0, quad X(0) = 0, quad X(1) = 0 $
  $ T''(t) + 9 lambda T(t) = 0, quad T'(0) = 0 $

  For the spatial equation with $X(0) = X(1) = 0$, non-trivial solutions occur when $lambda > 0$, giving
  $ lambda_n = (n pi)^2, quad X_n(x) = sin(n pi x), quad n = 1, 2, 3, dots $

  Substituting $lambda_n = (n pi)^2$ into the time equation gives
  $ T_n(t) = A_n cos(3 n pi t) + B_n sin(3 n pi t). $

  Applying $T_n'(0) = 0$, we get $3 n pi B_n = 0 arrow.r.double B_n = 0$. Superposing all modes gives
  $ u(x, t) = sum_(n=1)^infinity A_n cos(3 n pi t) sin(n pi x). $

  Now, we apply the initial condition $u(x, 0) = x(1 - x)$:
  $ u(x, 0) = sum_(n=1)^infinity A_n sin(n pi x) = x(1 - x). $

  Using the Fourier sine series coefficient formula on $[0, 1]$:
  $ A_n = 2 integral_0^1 x(1 - x) sin(n pi x) d x. $

  Integrating by parts twice:
  $ A_n &= 2 [ -(x(1 - x))/(n pi) cos(n pi x) + (1 - 2x)/(n^2 pi^2) sin(n pi x) + 2/(n^3 pi^3) cos(n pi x) ]_0^1 \
        &= 2 [ 2/(n^3 pi^3) cos(n pi) - 2/(n^3 pi^3) ] = (4((-1)^n - 1))/(n^3 pi^3). $

  Note the sign from the second integration by parts:
  $ A_n = 2 [ -(x(1 - x))/(n pi) cos(n pi x) + (1 - 2x)/(n^2 pi^2) sin(n pi x) - 2/(n^3 pi^3) cos(n pi x) ]_0^1 = (4(1 - (-1)^n))/(n^3 pi^3). $

  For even $n$, $A_n = 0$. For odd $n = 2k - 1$ ($k = 1, 2, 3, dots$), $1 - (-1)^n = 2$, so
  $ A_(2k - 1) = 8 / ((2k - 1)^3 pi^3). $

  Therefore, we have the final solution:

  #solution-box[
    $ u(x, t) = 8 / pi^3 sum_(k=1)^infinity 1 / (2k - 1)^3 cos(3(2k - 1) pi t) sin((2k - 1) pi x) $
  ]
]

== Remixed Problem
#qa(auth: "DOMINGO, ADRIAN CHRISTIAN E.")[


  Consider the wave equation on the spatial domain and initial profile from Compendium Problem 1,
  $ (partial^2 u)/(partial t^2) = 9 (partial^2 u)/(partial x^2), quad 0 < x < 2, quad t > 0, $
  $ u(0, t) = u(2, t) = 0, quad t > 0, $
  $ u(x, 0) = sin pi/2 x, quad u_t(x, 0) = 0, quad 0 <= x <= 2. $

  Using Separation of Variables, find the exact displacement $u(x, t)$ and determine the first time $t > 0$ when $u(x_i, t)$ matches the Backward-Difference temperature approximations $w_(i, 2)$ from Compendium Problem 1 at all interior grid points $x_1 = 0.5$, $x_2 = 1.0$, and $x_3 = 1.5$.
][
  Recall from Compendium Problem 2 that for a wave equation $(partial^2 u)/(partial t^2) = c^2 (partial^2 u)/(partial x^2)$ on $0 < x < L$ with $u(0, t) = u(L, t) = 0$ and $u_t(x, 0) = 0$, Separation of Variables gives
  $ u(x, t) = sum_(n=1)^infinity A_n cos((n pi c t)/L) sin((n pi x)/L). $

  Here, $c^2 = 9 arrow.r.double c = 3$ and $L = 2$, so
  $ u(x, t) = sum_(n=1)^infinity A_n cos((3 n pi)/2 t) sin((n pi)/2 x). $

  Applying the initial condition $u(x, 0) = sin(pi/2 x)$:
  $ sum_(n=1)^infinity A_n sin((n pi)/2 x) = sin(pi/2 x). $

  By inspection, $A_1 = 1$ and $A_n = 0$ for all $n >= 2$. Thus, the exact displacement of the string is
  $ u(x, t) = cos((3 pi)/2 t) sin(pi/2 x). $

  From Compendium Problem 1, our Backward-difference approximations at $T = 0.1$ were:
  $ #w(1, 2) = #w(3, 2) approx 0.5665736, quad #w(2, 2) approx 0.8012561. $

  Setting $u(x_i, t) = #w("i", 2)$ at the midpoint $x_2 = 1.0$:
  $ u(1.0, t) = cos((3 pi)/2 t) sin(pi/2) = 0.8012561 arrow.r.double cos((3 pi)/2 t) = 0.8012561. $

  Checking the remaining interior points $x_1 = 0.5$ and $x_3 = 1.5$:
  $ u(0.5, t) = u(1.5, t) = cos((3 pi)/2 t) sin(pi/4) = (0.8012561)(sqrt(2)/2) approx 0.5665736, $
  which matches $#w(1, 2)$ and $#w(3, 2)$ simultaneously.

  Solving for the first positive time $t > 0$:
  $ (3 pi)/2 t = arccos(0.8012561) approx 0.6414047 $
  $ t = 2/(3 pi) (0.6414047) approx 0.1361103. $

  Therefore, we have the final solution:

  #solution-box[
    $ u(x, t) = cos((3 pi)/2 t) sin(pi/2 x), quad t approx 0.1361103 $
  ]
]

