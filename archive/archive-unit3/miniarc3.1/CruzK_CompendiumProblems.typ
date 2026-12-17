#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

= Compendium Problem 1
#qa(auth: "CRUZ, KIM GEOFFREY")[
  *Source:* Boyce & DiPrima, _Elementary Differential Equations and Boundary Value Problems_,
  Section 11.3, Problem 24.

  Use the method of homogenization (Problem 23) to solve the nonhomogeneous boundary value problem:
  $ u_t = u_(x x) - 2, quad 0 < x < 1, quad t > 0, $
  $ u(0, t) = 1, quad u(1, t) = 0, quad t > 0, $
  $ u(x, 0) = x^2 - 2x + 2, quad 0 < x < 1. $
][Solution:

  Because both the PDE (source term $-2$) and the boundary condition $u(0, t) = 1$ are nonhomogeneous, we decompose the solution into a time-independent steady-state part $v(x)$ and a transient part $w(x, t)$:
  $ u(x, t) = v(x) + w(x, t). $

  *Step 1: Find the steady-state solution $v(x)$.*

  Setting $u_t = 0$, $v(x)$ must satisfy the ODE and the nonhomogeneous boundary conditions:
  $ v''(x) - 2 = 0 arrow.r.double v''(x) = 2, quad v(0) = 1, quad v(1) = 0. $

  Integrating twice with respect to $x$:
  $ v'(x) = 2x + c_1, $
  $ v(x) = x^2 + c_1 x + c_2. $

  Applying the boundary conditions:
  - $v(0) = c_2 = 1,$
  - $v(1) = 1 + c_1 + 1 = 0 arrow.r.double c_1 = -2.$

  Thus, the steady-state solution is:
  $ v(x) = x^2 - 2x + 1. $

  *Step 2: Formulate the homogeneous problem for $w(x, t)$.*

  Substituting $u(x, t) = v(x) + w(x, t)$ into the PDE, BCs, and IC:
  - *PDE:* $w_t = w_(x x) + v''(x) - 2 = w_(x x) + (2 - 2) arrow.r.double w_t = w_(x x).$
  - *BCs:* $w(0, t) = u(0, t) - v(0) = 1 - 1 = 0$ and $w(1, t) = u(1, t) - v(1) = 0 - 0 = 0.$
  - *Shifted IC:*
    $ w(x, 0) = u(x, 0) - v(x) = (x^2 - 2x + 2) - (x^2 - 2x + 1) = 1. $

  *Step 3: Solve for $w(x, t)$ by separation of variables.*

  Let $w(x, t) = X(x) T(t)$. Substituting into $w_t = w_(x x)$ and separating variables gives:
  $ (T'(t)) / T(t) = (X''(x)) / X(x) = -lambda. $

  This yields the two ODEs:
  $ X''(x) + lambda X(x) = 0, quad X(0) = 0, quad X(1) = 0, $
  $ T'(t) + lambda T(t) = 0. $

  For the spatial Sturm-Liouville problem with homogeneous Dirichlet boundary conditions on $[0, 1]$, the cases $lambda <= 0$ yield only the trivial solution. For $lambda = mu^2 > 0$, $X(x) = A cos(mu x) + B sin(mu x)$. Enforcing $X(0) = 0$ gives $A = 0$, and $X(1) = B sin(mu) = 0$ yields $mu = n pi$ for $n = 1, 2, 3, dots$

  Hence, the eigenvalues and eigenfunctions are:
  $ lambda_n = n^2 pi^2, quad X_n(x) = sin(n pi x), quad n = 1, 2, 3, dots $

  Solving $T_n'(t) + n^2 pi^2 T_n(t) = 0$ gives $T_n(t) = C_n e^(-n^2 pi^2 t)$. By superposition:
  $ w(x, t) = sum_(n = 1)^infinity b_n e^(-n^2 pi^2 t) sin(n pi x). $

  *Step 4: Apply the shifted initial condition $w(x, 0) = 1$.*

  Setting $t = 0$ gives the Fourier Sine Series on $[0, 1]$:
  $ 1 = sum_(n = 1)^infinity b_n sin(n pi x). $

  Computing the Fourier sine coefficients (with $L = 1$):
  $ b_n = 2 / 1 integral_0^1 (1) sin(n pi x) d x = 2 [ - (cos(n pi x)) / (n pi) ]_0^1 = 2 / (n pi) (1 - cos(n pi)) = (2 (1 - (-1)^n)) / (n pi). $

  Note that $b_n = 0$ for even $n$, and $b_(2k-1) = 4 / ((2k - 1) pi)$ for odd $n = 2k - 1$.

  *Step 5: Recombine $u(x, t) = v(x) + w(x, t)$.*

  $ u(x, t) = x^2 - 2x + 1 + sum_(n = 1)^infinity (2 (1 - (-1)^n)) / (n pi) e^(-n^2 pi^2 t) sin(n pi x) $
  or equivalently, indexing only over odd terms:
  $ u(x, t) = x^2 - 2x + 1 + 4 / pi sum_(k = 1)^infinity 1 / (2k - 1) e^(-(2k - 1)^2 pi^2 t) sin((2k - 1) pi x). $

  $square.filled$
]

#pagebreak()

= Compendium Problem 2
#qa(auth: "CRUZ, KIM GEOFFREY")[
  *Source:* Burden & Faires, _Numerical Analysis_, Section 12.2, Exercise Set 12.2, Exercise 14.

  Show that the $(m - 1)$ by $(m - 1)$ tridiagonal method matrix $A$ given by
  $ a_(i j) = cases(-lambda\, & j = i - 1 "or" j = i + 1, 1 + 2 lambda\, "   "& j = i, 0\, & "otherwise,") $
  where $lambda > 0$, is positive definite and diagonally dominant and has eigenvalues
  $ mu_i = 1 + 4 lambda (sin (i pi) / (2m))^2 quad "for each" i = 1, 2, dots, m - 1, $
  with corresponding eigenvectors $bold(v)^((i))$, where $v_j^((i)) = sin((i j pi) / m)$.
][Solution:

  *Step 1: Strict diagonal dominance.*

  Since $lambda > 0$, every diagonal entry is $a_(k k) = 1 + 2 lambda > 0$. Comparing the magnitude of each diagonal entry to the sum of the magnitudes of the off-diagonal entries in the same row:
  - *First and last rows ($k = 1$ and $k = m - 1$):*
    $ sum_(j != k) |a_(k j)| = |-lambda| = lambda < 1 + 2 lambda = |a_(k k)|. $
  - *Interior rows ($2 <= k <= m - 2$):*
    $ sum_(j != k) |a_(k j)| = |-lambda| + |-lambda| = 2 lambda < 1 + 2 lambda = |a_(k k)|. $

  Because $|a_(k k)| > sum_(j != k) |a_(k j)|$ for every row $k = 1, 2, dots, m - 1$, $A$ is *strictly diagonally dominant*.

  *Step 2: Verify the eigenvalues and eigenvectors.*

  Fix $i in {1, 2, dots, m - 1}$ and let $theta = (i pi) / m$, so that $v_j^((i)) = sin(j theta)$ for $j = 1, 2, dots, m - 1$. Extend this notation to the boundary indices $j = 0$ and $j = m$:
  $ v_0^((i)) = sin(0) = 0, quad v_m^((i)) = sin(i pi) = 0. $

  Because $v_0^((i)) = v_m^((i)) = 0$, the $j$-th component of $A bold(v)^((i))$ has the uniform tridiagonal form for *all* $j = 1, 2, dots, m - 1$ (including $j = 1$ and $j = m - 1$):
  $ (A bold(v)^((i)))_j = -lambda sin((j - 1) theta) + (1 + 2 lambda) sin(j theta) - lambda sin((j + 1) theta) $
  $ = (1 + 2 lambda) sin(j theta) - lambda (sin((j + 1) theta) + sin((j - 1) theta)). $

  Apply the angle-addition identity $sin((j + 1) theta) + sin((j - 1) theta) = 2 sin(j theta) cos(theta)$:
  $ (A bold(v)^((i)))_j = (1 + 2 lambda) sin(j theta) - 2 lambda cos(theta) sin(j theta) $
  $ = (1 + 2 lambda (1 - cos(theta))) sin(j theta). $

  Using the half-angle identity $1 - cos(theta) = 2 sin^2(theta / 2)$ and substituting $theta = (i pi) / m$:
  $ (A bold(v)^((i)))_j = (1 + 4 lambda sin^2((i pi) / (2m))) sin((i j pi) / m) = mu_i v_j^((i)). $

  Since $bold(v)^((i)) != bold(0)$ (for instance, $v_1^((i)) = sin((i pi) / m) > 0$ because $0 < (i pi) / m < pi$), we conclude that $A bold(v)^((i)) = mu_i bold(v)^((i))$ for each $i = 1, 2, dots, m - 1$.

  *Step 3: Positive definiteness.*

  From its definition, $a_(i j) = a_(j i)$ for all $i, j$, so $A$ is real symmetric ($A^T = A$). Moreover, because $lambda > 0$ and $sin^2((i pi) / (2m)) > 0$, every eigenvalue satisfies:
  $ mu_i = 1 + 4 lambda sin^2((i pi) / (2m)) > 1 > 0. $

  A real symmetric matrix whose eigenvalues are all strictly positive is *positive definite*. (Equivalently, $A$ is symmetric, strictly diagonally dominant, and has strictly positive diagonal entries, which also guarantees positive definiteness.)

  $square.filled$
]

#pagebreak()

= Remix Problem
#qa(auth: "CRUZ, KIM GEOFFREY")[
  *Problem:* Consider the nonhomogeneous heat equation with a constant heat sink and nonhomogeneous Dirichlet boundary conditions:
  $ (partial u) / (partial t) = (partial^2 u) / (partial x^2) - 2, quad 0 < x < 1, quad t > 0, $
  $ u(0, t) = 1, quad u(1, t) = 0, quad t > 0, $
  $ u(x, 0) = x^2 - 2x + 1 + sin(pi x), quad 0 <= x <= 1. $
  (a) Use homogenization and separation of variables to find the exact analytical solution $u(x, t)$.

  (b) Discretize the PDE using one step of the Backward-Difference (BTCS) method with $m = 3$ ($h = 1/3$) and $k = 1/9$ (so $lambda = k / h^2 = 1$). Compute the approximation $bold(y)^((1))$ at $t = 1/9$ in two ways:
  - directly by solving the $2 times 2$ linear system, and
  - by applying homogenization together with the BTCS eigenvalue formula from Compendium Problem 2.

  (c) Compare the BTCS decay factor $1 / mu_1$ against the exact decay factor $e^(-pi^2 / 9)$ and explain why the absolute error is identical at both interior nodes $x_1 = 1/3$ and $x_2 = 2/3$.
][Solution:

  *Part (a): Exact analytical solution.*

  Decompose $u(x, t) = v(x) + w(x, t)$. From Compendium Problem 1, the steady-state problem $v''(x) = 2$ with $v(0) = 1$ and $v(1) = 0$ has the unique quadratic solution:
  $ v(x) = x^2 - 2x + 1 = (1 - x)^2. $

  The transient part $w(x, t) = u(x, t) - v(x)$ satisfies the homogeneous problem $w_t = w_(x x)$, $w(0, t) = w(1, t) = 0$, with the shifted initial condition:
  $ w(x, 0) = u(x, 0) - v(x) = (x^2 - 2x + 1 + sin(pi x)) - (x^2 - 2x + 1) = sin(pi x). $

  Since $sin(pi x)$ is already the $n = 1$ eigenfunction on $[0, 1]$, orthogonality immediately gives $b_1 = 1$ and $b_n = 0$ for all $n >= 2$. Thus, $w(x, t) = e^(-pi^2 t) sin(pi x)$, and the exact solution is:
  $ u(x, t) = x^2 - 2x + 1 + e^(-pi^2 t) sin(pi x). $

  *Part (b): BTCS approximation at $t = 1/9$ (two ways).*

  With $m = 3$, the spatial nodes are $x_0 = 0$, $x_1 = 1/3$, $x_2 = 2/3$, and $x_3 = 1$, with $h = 1/3$, $k = 1/9$, and $lambda = k / h^2 = 1$. The BTCS discretization of $u_t = u_(x x) - 2$ is:
  $ (y_i^((j+1)) - y_i^((j))) / k = (y_(i-1)^((j+1)) - 2 y_i^((j+1)) + y_(i+1)^((j+1))) / h^2 - 2. $

  Multiplying by $k$ and rearranging gives:
  $ -lambda y_(i-1)^((j+1)) + (1 + 2 lambda) y_i^((j+1)) - lambda y_(i+1)^((j+1)) = y_i^((j)) - 2k. $

  Substituting $lambda = 1$ and $2k = 2/9$, with $y_0^((1)) = 1$ and $y_3^((1)) = 0$:
  $ -y_(i-1)^((1)) + 3 y_i^((1)) - y_(i+1)^((1)) = y_i^((0)) - 2 / 9. $

  Evaluating the initial vector at $x_1 = 1/3$ and $x_2 = 2/3$:
  $ y_1^((0)) = (2 / 3)^2 + sin(pi / 3) = 4 / 9 + sqrt(3) / 2, quad y_2^((0)) = (1 / 3)^2 + sin((2 pi) / 3) = 1 / 9 + sqrt(3) / 2. $

  *Method 1 (Direct $2 times 2$ SLE):*

  Moving the known boundary value $y_0^((1)) = 1$ to the RHS of the $i = 1$ equation:
  - *At $i = 1$:* $3 y_1^((1)) - y_2^((1)) = (4 / 9 + sqrt(3) / 2) - 2 / 9 + 1 = 11 / 9 + sqrt(3) / 2.$
  - *At $i = 2$:* $-y_1^((1)) + 3 y_2^((1)) = (1 / 9 + sqrt(3) / 2) - 2 / 9 = -1 / 9 + sqrt(3) / 2.$

  In matrix form:
  $ mat(3, -1; -1, 3) vec(y_1^((1)), y_2^((1))) = vec(11/9 + sqrt(3)/2, -1/9 + sqrt(3)/2). $

  Multiplying row 1 by $3$ and adding row 2 gives $8 y_1^((1)) = 32 / 9 + 2 sqrt(3)$, so:
  $ y_1^((1)) = 4 / 9 + sqrt(3) / 4 approx 0.877457, $
  $ y_2^((1)) = 3 y_1^((1)) - (11 / 9 + sqrt(3) / 2) = 1 / 9 + sqrt(3) / 4 approx 0.544124. $

  *Method 2 (Homogenization + BTCS Eigenvalue Formula):*

  Let $bold(v) = vec(v(1/3), v(2/3)) = vec(4/9, 1/9)$. Because the three-point central difference differentiates any quadratic polynomial with zero truncation error, $(v(x_(i-1)) - 2 v(x_i) + v(x_(i+1))) / h^2 = 2$ holds identically at both interior nodes, so $bold(v)$ cancels both the boundary term and the source term $-2k$ exactly. Thus, the transient vector $bold(w)^((j)) = bold(y)^((j)) - bold(v)$ satisfies the homogeneous BTCS system:
  $ A bold(w)^((1)) = bold(w)^((0)), quad "where" bold(w)^((0)) = vec(sin(pi / 3), sin((2 pi) / 3)) = vec(sqrt(3) / 2, sqrt(3) / 2). $

  Notice that $bold(w)^((0))$ is precisely the first eigenvector $bold(v)^((1))$ of $A$ from Compendium Problem 2 (with $i = 1$ and $m = 3$, since $v_j^((1)) = sin(j pi / 3)$). Its corresponding eigenvalue is:
  $ mu_1 = 1 + 4 lambda sin^2((1 dot pi) / (2 dot 3)) = 1 + 4 (1) (1 / 2)^2 = 2. $

  Therefore, $A bold(w)^((1)) = bold(w)^((0))$ is solved immediately without matrix inversion:
  $ bold(w)^((1)) = 1 / mu_1 bold(w)^((0)) = 1 / 2 vec(sqrt(3) / 2, sqrt(3) / 2) = vec(sqrt(3) / 4, sqrt(3) / 4). $

  Adding the steady-state vector $bold(v)$ back yields the exact same result:
  $ bold(y)^((1)) = bold(v) + bold(w)^((1)) = vec(4 / 9 + sqrt(3) / 4, 1 / 9 + sqrt(3) / 4) approx vec(0.877457, 0.544124). $

  *Part (c): Error comparison and insight.*

  At $t = 1/9$, the exact values are:
  - $u(1/3, 1/9) = 4 / 9 + e^(-pi^2 / 9) (sqrt(3) / 2) approx 0.733694 arrow.r.double |y_1^((1)) - u(1/3, 1/9)| approx 0.143763,$
  - $u(2/3, 1/9) = 1 / 9 + e^(-pi^2 / 9) (sqrt(3) / 2) approx 0.400361 arrow.r.double |y_2^((1)) - u(2/3, 1/9)| approx 0.143763.$

  The BTCS decay factor $1 / mu_1 = 0.5$ is strictly less than $1$ (confirming unconditional stability from Problem 2), though it damps the mode more slowly than the exact factor $e^(-pi^2 / 9) approx 0.333997$ because BTCS is only first-order accurate in time. Because the quadratic steady-state $v(x) = (1 - x)^2$ is reproduced with zero spatial truncation error, the entire error comes solely from the symmetric transient mode $(1 / mu_1 - e^(-pi^2 / 9)) sin(pi x_i)$, which takes the same value $(0.5 - 0.333997)(sqrt(3) / 2) approx 0.143763$ at both $x_1 = 1/3$ and $x_2 = 2/3$.

  $square.filled$
]