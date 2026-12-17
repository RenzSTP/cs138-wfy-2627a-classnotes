#import "../assets.typ": qa, note, solution-box

#set par(justify: true)
#set math.equation()
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

// Problems: 
= Partial Differential  Equation Problems

== Compendium Problem 1
#qa(auth: "ARANAS, JOHN RAY")[
  *Source:* Exercise 35 from Section 12.1E of William Trench, _Elementary Differential Equations with Boundary Value Problems_

  Find the solution of the initial-boundary value problem:
  $ (partial u) / (partial t) &= 9 (partial^2 u) / (partial x^2), quad 0 < x < 4, quad t > 0 \
    u_x(0, t) &= 0, quad u(4, t) = 0, quad t > 0 \
    u(x, 0) &= x^2, quad 0 lt.eq x lt.eq 4 $
][
  Assume a product solution of the form $u(x, t) = X(x)T(t)$. Substituting into the PDE gives:
  $ X(x) T'(t) = 9 X''(x) T(t) $

  Separating variables:
  $ (X''(x)) / (X(x)) = (T'(t)) / (9 T(t)) = -lambda $

  This splits into two ordinary differential equations:
  1. Spatial BVP: $X''(x) + lambda X(x) = 0$, with $X'(0) = 0$ and $X(4) = 0$
  2. Temporal ODE: $T'(t) + 9 lambda T(t) = 0$

  === Step 1. Solve the Spatial Eigenvalue Problem
  For $lambda > 0$, let $lambda = mu^2$ with $mu > 0$. The general solution to $X'' + mu^2 X = 0$ is:
  $ X(x) = A cos(mu x) + B sin(mu x) $

  Differentiating gives $X'(x) = -A mu sin(mu x) + B mu cos(mu x)$. Applying $X'(0) = 0$:
  $ X'(0) = B mu = 0 ==> B = 0 $

  This leaves $X(x) = A cos(mu x)$. Applying $X(4) = 0$ for a non-trivial solution ($A != 0$):
  $ A cos(4 mu) = 0 ==> cos(4 mu) = 0 $

  Cosine vanishes at odd multiples of $pi / 2$, so for $n = 1, 2, 3, dots$:
  $ 4 mu_n &= ((2n - 1)pi) / 2 \
    mu_n &= ((2n - 1)pi) / 8 \
    lambda_n &= (((2n - 1)pi) / 8)^2 $

  (Cases $lambda lt.eq 0$ yield only trivial solutions under $X'(0) = 0$ and $X(4) = 0$.) Thus, the eigenvalues and eigenfunctions are:
  $ lambda_n = (((2n - 1)pi) / 8)^2, quad X_n(x) = cos(((2n - 1)pi x) / 8) $

  === Step 2. Solve in Time and Apply Initial Condition
  Solving $T'_n(t) + 9 lambda_n T_n(t) = 0$ and superposing gives:
  $ u(x, t) = sum_(n=1)^oo c_n exp(-9 (((2n - 1)pi) / 8)^2 t) cos(((2n - 1)pi x) / 8) $

  Let $omega_n = ((2n - 1)pi) / 8$. At $t = 0$, using orthogonality on $[0, 4]$ (since $integral_0^4 cos^2(omega_n x) d x = 2$):
  $ c_n &= 2 / 4 integral_0^4 x^2 cos(omega_n x) d x \
    &= 1 / 2 [ x^2 / omega_n sin(omega_n x) + (2x) / omega_n^2 cos(omega_n x) - 2 / omega_n^3 sin(omega_n x) ]_0^4 $

  Since $cos(4 omega_n) = 0$ and $sin(4 omega_n) = (-1)^(n-1)$:
  $ c_n &= 1 / 2 (-1)^(n-1) (16 / omega_n - 2 / omega_n^3) \
    &= (-1)^(n-1) (8 / omega_n - 1 / omega_n^3) $

  Substituting $omega_n = ((2n - 1)pi) / 8$ into the series gives:

#solution-box[
  $ u(x, t) = sum_(n=1)^oo (-1)^(n-1) [ 8 / omega_n - 1 / omega_n^3 ] \
    quad times e^(-9 omega_n^2 t) cos(omega_n x), quad omega_n = ((2n - 1)pi) / 8 $
]
]

== Compendium Problem 2
#qa(auth: "ARANAS, JOHN RAY")[
  *Source:* Exercise 50 from Section 12.1E of William Trench, _Elementary Differential Equations with Boundary Value Problems_

  Find the solution of the nonhomogeneous initial-boundary value problem:
  $ (partial u) / (partial t) &= (partial^2 u) / (partial x^2) - 2, quad 0 < x < 1, quad t > 0 \
    u(0, t) &= 1, quad u(1, t) = 3, quad t > 0 \
    u(x, 0) &= 2x^2 + 1, quad 0 lt.eq x lt.eq 1 $
][
  Since the boundary conditions are nonhomogeneous and the PDE contains a constant source term, decompose the solution into a steady-state function $v(x)$ and a transient function $w(x, t)$:
  $ u(x, t) = v(x) + w(x, t) $

  === Step 1. Solve for the Steady-State Solution $v(x)$
  Set $v_t = 0$ in the PDE and apply the nonhomogeneous boundary conditions:
  $ v''(x) - 2 = 0 ==> v''(x) = 2, quad v(0) = 1, quad v(1) = 3 $

  Integrating twice with respect to $x$:
  $ v'(x) &= 2x + c_1 \
    v(x) &= x^2 + c_1 x + c_2 $

  Applying $v(0) = 1$ gives $c_2 = 1$. Applying $v(1) = 3$:
  $ 1^2 + c_1(1) + 1 = 3 ==> c_1 = 1 $

  Thus, the steady-state solution is:
  $ v(x) = x^2 + x + 1 $

  === Step 2. Formulate the Transient Problem for $w(x, t)$
  Substitute $u(x, t) = v(x) + w(x, t)$ into the original IBVP. Since $v''(x) - 2 = 0$, the constant source term cancels out:
  $ (partial w) / (partial t) &= (partial^2 w) / (partial x^2), quad 0 < x < 1, quad t > 0 \
    w(0, t) &= u(0, t) - v(0) = 1 - 1 = 0, quad t > 0 \
    w(1, t) &= u(1, t) - v(1) = 3 - 3 = 0, quad t > 0 \
    w(x, 0) &= u(x, 0) - v(x) = (2x^2 + 1) - (x^2 + x + 1) = x^2 - x, quad 0 lt.eq x lt.eq 1 $

  === Step 3. Solve the Homogeneous Heat IBVP for $w(x, t)$
  Assume a product solution $w(x, t) = X(x)T(t)$ and separate variables with separation constant $-lambda$:
  $ (X''(x)) / (X(x)) = (T'(t)) / (T(t)) = -lambda $

  For $lambda > 0$, solving $X'' + lambda X = 0$ with Dirichlet boundary conditions $X(0) = 0$ and $X(1) = 0$ yields:
  $ lambda_n = (n pi)^2, quad X_n(x) = sin(n pi x), quad n = 1, 2, 3, dots $

  Solving $T'_n(t) + (n pi)^2 T_n(t) = 0$ and applying superposition:
  $ w(x, t) = sum_(n=1)^oo b_n e^(-(n pi)^2 t) sin(n pi x) $

  Applying the initial condition $w(x, 0) = x^2 - x$ on $[0, 1]$:
  $ b_n &= 2 integral_0^1 (x^2 - x) sin(n pi x) d x \
    &= 2 [ -(x^2 - x) / (n pi) cos(n pi x) + (2x - 1) / (n^2 pi^2) sin(n pi x) + 2 / (n^3 pi^3) cos(n pi x) ]_0^1 \
    &= 2 [ 2 / (n^3 pi^3) cos(n pi) - 2 / (n^3 pi^3) ] \
    &= (4((-1)^n - 1)) / (n^3 pi^3) $

  For even $n$, $b_n = 0$; for odd $n = 2k - 1$, $b_(2k-1) = -8 / ((2k - 1)pi)^3$. Thus:
  $ w(x, t) = -sum_(k=1)^oo 8 / ((2k - 1)pi)^3 e^(-((2k - 1)pi)^2 t) sin((2k - 1)pi x) $

  === Step 4. Combine Steady-State and Transient Solutions
  Adding $v(x)$ and $w(x, t)$ together gives the final solution:

  #solution-box[
    $ u(x, t) = x^2 + x + 1 \
      quad - sum_(k=1)^oo 8 / ((2k - 1)pi)^3 e^(-((2k - 1)pi)^2 t) sin((2k - 1)pi x) $
  ]
]


== Remixed Problem
#qa(auth: "ARANAS, JOHN RAY")[

  Solve the nonhomogeneous initial-boundary value problem with mixed boundary conditions:
  $ (partial u) / (partial t) &= (partial^2 u) / (partial x^2) - 4, quad 0 < x < 2, quad t > 0 \
    u_x(0, t) &= 0, quad u(2, t) = 5, quad t > 0 \
    u(x, 0) &= 2x^2 + 1, quad 0 lt.eq x lt.eq 2 $
][
  Since the boundary conditions are nonhomogeneous and the PDE contains a constant source term, decompose the solution into a steady-state function $v(x)$ and a transient function $w(x, t)$:
  $ u(x, t) = v(x) + w(x, t) $

  === Step 1. Solve for the Steady-State Solution $v(x)$
  Set $v_t = 0$ in the PDE and apply the boundary conditions $v'(0) = 0$ and $v(2) = 5$:
  $ v''(x) - 4 = 0 ==> v''(x) = 4, quad v'(0) = 0, quad v(2) = 5 $

  Integrating twice with respect to $x$:
  $ v'(x) &= 4x + c_1 \
    v(x) &= 2x^2 + c_1 x + c_2 $

  Applying $v'(0) = c_1 = 0$ gives $c_1 = 0$. Applying $v(2) = 5$:
  $ 2(2)^2 + c_2 = 5 ==> 8 + c_2 = 5 ==> c_2 = -3 $

  Thus, the steady-state solution is:
  $ v(x) = 2x^2 - 3 $

  === Step 2. Formulate the Transient Problem for $w(x, t)$
  Substitute $u(x, t) = v(x) + w(x, t)$ into the original IBVP. Since $v''(x) - 4 = 0$, the constant source term cancels out:
  $ (partial w) / (partial t) &= (partial^2 w) / (partial x^2), quad 0 < x < 2, quad t > 0 \
    w_x(0, t) &= u_x(0, t) - v'(0) = 0 - 0 = 0, quad t > 0 \
    w(2, t) &= u(2, t) - v(2) = 5 - 5 = 0, quad t > 0 \
    w(x, 0) &= u(x, 0) - v(x) = (2x^2 + 1) - (2x^2 - 3) = 4, quad 0 lt.eq x lt.eq 2 $

  === Step 3. Solve the Spatial Eigenvalue Problem
  Assume $w(x, t) = X(x)T(t)$ and separate variables with separation constant $-lambda$:
  $ (X''(x)) / (X(x)) = (T'(t)) / (T(t)) = -lambda $

  For $lambda > 0$, let $lambda = mu^2$ with $mu > 0$. The spatial BVP $X'' + mu^2 X = 0$ with $X'(0) = 0$ and $X(2) = 0$ yields:
  $ X(x) = A cos(mu x) + B sin(mu x) $
  Applying $X'(0) = 0$ forces $B = 0$. Applying $X(2) = 0$ requires $cos(2 mu) = 0$:
  $ 2 mu_n = ((2n - 1)pi) / 2 ==> mu_n = ((2n - 1)pi) / 4 $

  Thus, the eigenvalues and eigenfunctions are:
  $ lambda_n = (((2n - 1)pi) / 4)^2, quad X_n(x) = cos(((2n - 1)pi x) / 4), quad n = 1, 2, 3, dots $

  === Step 4. Apply Time Solution & Initial Condition
  Solving $T'_n(t) + lambda_n T_n(t) = 0$ and superposing gives:
  $ w(x, t) = sum_(n=1)^oo c_n e^(-(((2n - 1)pi)/4)^2 t) cos(((2n - 1)pi x) / 4) $

  Let $omega_n = ((2n - 1)pi) / 4$. Applying $w(x, 0) = 4$ on $[0, 2]$ using orthogonality (where $integral_0^2 cos^2(omega_n x) d x = 1$):
  $ c_n &= 1 integral_0^2 4 cos(omega_n x) d x \
    &= [ 4 / omega_n sin(omega_n x) ]_0^2 \
    &= 4 / omega_n sin(2 omega_n) \
    &= 4 / omega_n sin(((2n - 1)pi) / 2) \
    &= (4(-1)^(n-1)) / omega_n $

  Substituting $omega_n = ((2n - 1)pi) / 4$:
  $ c_n = (16(-1)^(n-1)) / ((2n - 1)pi) $

  === Step 5. Combine Steady-State and Transient Parts
  Adding $v(x)$ and $w(x, t)$ gives the final solution:

  #solution-box[
    $ u(x, t) = 2x^2 - 3 \
      quad + sum_(n=1)^oo (16(-1)^(n-1)) / ((2n - 1)pi) e^(-(((2n - 1)pi)/4)^2 t) cos(((2n - 1)pi x) / 4) $
  ]
]
