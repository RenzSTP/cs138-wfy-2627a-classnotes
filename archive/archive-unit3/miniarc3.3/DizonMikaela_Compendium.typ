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

#let wij(i,j) = $w_(#i, #j)$

== Compendium Problem 1
#qa(auth: "DIZON, MIKAELA S.")[
  *Source:* Exercise 12.1.36 of William F. Trench. 
  _Elementary Differential Equations with Boundary Value Problems_. \

  Solve the initial-boundary value problem:

  $ #du/#dt = 3 (#duu/#dx^2), quad 0 < x < 1, quad t > 0 $
  $ (partial u)/(partial x)(0, t) = 0, quad u(1, t) = 0, quad t > 0 $
  $ u(x, 0) = 1 - x, quad 0 <= x <= 1 $
][
  Assume a solution to the problem with the form $u(x, t) = X(x) T(t)$. Substituting into the heat equation, we get
  $ X(x) T'(t) = 3 X''(x) T(t) \ (T'(t))/(3 T(t)) = (X''(x))/(X(x)) = -lambda $

  Using separation of variables, we can split this into two ordinary differential equations:
  $ T'(t) + 3 lambda T(t) = 0 arrow.r.double T(t) = e^(-3 lambda t) $ and the BVP
  $ X''(x) + lambda X(x) = 0, quad X'(0) = 0, quad X(1) = 0. $

  For $lambda <= 0$, only the trivial solution satisfies both $X'(0) = 0$ and $X(1) = 0$. \ For $lambda = k^2 > 0$, the general solution is
  $ X(x) = c_1 cos(k x) + c_2 sin(k x). $

  Differentiating, we get
  $ X'(x) = -c_1 k sin(k x) + c_2 k cos(k x). $

  - Applying $X'(0) = 0$: $space c_2 k = 0 arrow.r.double c_2 = 0$. \
  - Applying $X(1) = 0$: $space c_1 cos(k) = 0$.

  For nontrivial solutions ($c_1 != 0$), we need $cos(k) = 0$, so
  $ k_n = ((2n - 1)pi)/2, quad lambda_n = [((2n - 1)pi)/2]^2, quad n = 1, 2, 3, dots $
\
  Thus, the eigenfunctions are $ X_n(x) = cos(((2n - 1)pi x)/2) $
  
  We get the Fourier series
  $ u(x, t) = sum_(n=1)^infinity c_n cos(((2n - 1)pi x)/2) e^(-3[((2n - 1)pi)/2]^2 t). $

  Applying the initial condition $u(x, 0) = 1 - x$ on $[0, 1]$:
  $ 1 - x = sum_(n=1)^infinity c_n cos(((2n - 1)pi x)/2). $

  Since ${cos(((2n - 1)pi x)/2)}_(n=1)^infinity$ is orthogonal on $[0, 1]$ with $integral_0^1 cos^2(((2n - 1)pi x)/2) d x = 1/2$, we have
  $ c_n = 2 integral_0^1 (1 - x) cos(((2n - 1)pi x)/2) d x. $

  Let $alpha_n = ((2n - 1)pi)/2$. \ Integrating by parts with $p = 1 - x$, $quad d p = -d x$, $quad d q = cos(alpha_n x) d x$, and $q = sin(alpha_n x)/alpha_n$:
  $ integral_0^1 (1 - x) cos(alpha_n x) d x = [((1 - x) sin(alpha_n x))/alpha_n]_0^1 + 1/alpha_n integral_0^1 sin(alpha_n x) d x. $

  The boundary term cancels out at both endpoints, so
  $ c_n = 2/alpha_n [-cos(alpha_n x)/alpha_n]_0^1 = 2/alpha_n^2 (1 - cos(alpha_n)). $

  Because $cos(alpha_n) = cos(((2n - 1)pi)/2) = 0$, we obtain
  $ c_n = 2 / [((2n - 1)pi)/2]^2 = 8 / ((2n - 1)^2 pi^2). $

  Thus, we get the final solution:

  #solution-box[
    $ u(x, t) = 8 / pi^2 sum_(n=1)^infinity 1 / (2n - 1)^2 cos(((2n - 1)pi x)/2) e^(-(3(2n - 1)^2 pi^2 t)/4) $
  ]
]

#pagebreak()
== Compendium Problem 2
#qa(auth: "DIZON, MIKAELA S.")[
  *Source:* Exercise 12.1.43 of William F. Trench. _Elementary Differential Equations with Boundary Value Problems_. \

  Solve the initial-boundary value problem:

  $ #du/#dt = a^2 (#duu/#dx^2), quad 0 < x < L, quad t > 0 $
  $ (partial u)/(partial x)(0, t) = 0, quad (partial u)/(partial x)(L, t) = 0, quad t > 0 $
  $ u(x, 0) = cases(1 quad quad dots space &0 <= x <= L/2, 0 quad quad dots space &L/2 < x < L) $
][
  Assume a solution to the problem with the form $u(x, t) = X(x) T(t)$. Substituting into the heat equation, we get
  $ X(x) T'(t) = a^2 X''(x) T(t) \ (T'(t))/(a^2 T(t)) = (X''(x))/(X(x)) = -lambda. $

  Using separation of variables, we split this into two ordinary differential equations:
  $ T'(t) + a^2 lambda T(t) = 0 arrow.r.double T(t) = e^(-a^2 lambda t) $
  and the BVP
  $ X''(x) + lambda X(x) = 0, quad X'(0) = 0, quad X'(L) = 0. $

  Solving the eigenvalue problem,
  - For $lambda_0 = 0$: $space X_0(x) = 1$, $arrow.double.r T_0(t) = 1$.
  - For $lambda_n = (n pi / L)^2$ $"for" n = 1, 2, 3, dots$: $space X_n(x) = cos((n pi x)/L)$, $arrow.double.r T_n(t) = e^(-(a^2 n^2 pi^2 t)/L^2)$.

  We get the Fourier cosine series solution
  $ u(x, t) = c_0 + sum_(n=1)^infinity c_n cos((n pi x)/L) e^(-(a^2 n^2 pi^2 t)/L^2). $

  Applying the initial condition $u(x, 0)$ on $[0, L]$, the constant term is
  $ c_0 = 1/L integral_0^L u(x, 0) d x = 1/L integral_0^(L/2) 1 d x = 1/2. $
\
\
\
  For $n >= 1$, the Fourier cosine coefficients are
  $ c_n = 2/L integral_0^L u(x, 0) cos((n pi x)/L) d x = 2/L integral_0^(L/2) cos((n pi x)/L) d x. $

  Evaluating the integral gives
  $ c_n = 2/L [L/(n pi) sin((n pi x)/L)]_0^(L/2) = 2/(n pi) sin((n pi)/2). $

  Since $sin(n pi / 2) = 0$ for even $n$ and $sin((2k - 1)pi / 2) = (-1)^(k-1)$ for odd $n = 2k - 1$ ($k = 1, 2, 3, dots$), only the odd terms survive. Reindexing with $n = 2k - 1$, we get the final solution:

  #solution-box[
    $ u(x, t) = 1/2 + 2 / pi sum_(k=1)^infinity ((-1)^(k-1)) / (2k - 1) cos(((2k - 1)pi x)/L) e^(-(a^2 (2k - 1)^2 pi^2 t)/L^2) $
  ]
]
\
== Remixed Problem
#qa(auth: "DIZON, MIKAELA S.")[
  Solve the initial-boundary value problem:

  $ #du/#dt = 2 (#duu/#dx^2), quad 0 < x < 1, quad t > 0 $
  $ u(0, t) = 0, quad (partial u)/(partial x)(1, t) = 1, quad t > 0 $
  $ u(x, 0) = 0, quad 0 <= x <= 1 $
][
  The condition $u_x (1, t) = 1$ is nonhomogeneous, so we cannot separate variables directly. Instead, split $u(x, t) = v(x) + w(x, t)$, where $v$ is the steady-state solution:
  $ v''(x) = 0, quad v(0) = 0, quad v'(1) = 1 arrow.r.double v(x) = x. $

  Then $w$ satisfies the homogeneous problem
  $ w_t = 2 w_(x x), quad w(0, t) = 0, quad w_x (1, t) = 0, quad w(x, 0) = -x. $

  Assume $w(x, t) = X(x) T(t)$. Substituting into the heat equation, we get
  $ X(x) T'(t) = 2 X''(x) T(t) \ (T'(t))/(2 T(t)) = (X''(x))/(X(x)) = -lambda. $

  Using separation of variables, we split this into two ordinary differential equations:
  $ T'(t) + 2 lambda T(t) = 0 arrow.r.double T(t) = e^(-2 lambda t) $
  and the BVP
  $ X''(x) + lambda X(x) = 0, quad X(0) = 0, quad X'(1) = 0. $

  For $lambda <= 0$, only the trivial solution satisfies both conditions. \ For $lambda = k^2 > 0$, the general solution is
  $ X(x) = c_1 cos(k x) + c_2 sin(k x). $
  
  Differentiating, we get
  $ X'(x) = -c_1 k sin(k x) + c_2 k cos(k x). $

  - Applying $X(0) = 0$: $space c_1 = 0$. \
  - Applying $X'(1) = 0$: $space c_2 k cos(k) = 0$.

  For nontrivial solutions ($c_2 != 0$), we need $cos(k) = 0$, so
  $ k_n = ((2n - 1)pi)/2, quad lambda_n = [((2n - 1)pi)/2]^2, quad n = 1, 2, 3, dots $

  Thus, the eigenfunctions are $ X_n(x) = sin(((2n - 1)pi x)/2) $
  We get the Fourier series
  $ w(x, t) = sum_(n=1)^infinity c_n sin(((2n - 1)pi x)/2) e^(-2[((2n - 1)pi)/2]^2 t). $

  Applying the initial condition $w(x, 0) = -x$ on $[0, 1]$:
  $ -x = sum_(n=1)^infinity c_n sin(((2n - 1)pi x)/2). $

  Since ${sin(((2n - 1)pi x)/2)}_(n=1)^infinity$ is orthogonal on $[0, 1]$ with $integral_0^1 sin^2(((2n - 1)pi x)/2) d x = 1/2$,
  $ c_n = -2 integral_0^1 x sin(((2n - 1)pi x)/2) d x. $

  Let $alpha_n = ((2n - 1)pi)/2$. \
  Integrating by parts with $p = x$, $quad d p = d x$, $quad d q = sin(alpha_n x) d x$, and $q = -cos(alpha_n x)/alpha_n$:
  $ integral_0^1 x sin(alpha_n x) d x = [-(x cos(alpha_n x))/alpha_n]_0^1 + 1/alpha_n integral_0^1 cos(alpha_n x) d x. $

  The boundary term vanishes because $cos(alpha_n) = 0$, so
  $ integral_0^1 x sin(alpha_n x) d x = sin(alpha_n)/alpha_n^2 = ((-1)^(n-1))/alpha_n^2. $

  Hence, we obtain
  $ c_n = -2 ((-1)^(n-1))/alpha_n^2 = (8 (-1)^n)/((2n - 1)^2 pi^2). $

  Recombining $u = v + w$, we get the final solution:

  #solution-box[
    $ u(x, t) = x + 8 / pi^2 sum_(n=1)^infinity (-1)^n / (2n - 1)^2 sin(((2n - 1)pi x)/2) e^(-((2n - 1)^2 pi^2 t)/2) $
  ]
]