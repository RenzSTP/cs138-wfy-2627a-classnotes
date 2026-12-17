#let numtable(cols, headers, rows) = table(
  columns: cols,
  stroke: 0.5pt,
  align: center,
  table.header(..headers),
  ..rows.flatten(),
)

#align(center)[
  #text(size: 20pt, weight: "bold")[COMPENDIUM PROBLEMS]\
  #text(size: 12pt)[Laplace Equation]\
  #text(size: 11pt)[ZABALA, ROHAN MIGUEL M.]
]

= 1. Laplace Equation - Trench, Exercise 12.3.2

*Given:*

Solve the Laplace equation

$
  u_(x x) + u_(y y) = 0,
  quad 0 < x < 2, quad 0 < y < 3
$

with boundary conditions

$
  u(x, 0) = x^2 (2 - x), quad u(x, 3) = 0,
$

$
  u(0, y) = 0, quad u(2, y) = 0.
$

== Solution

Assume a separable solution

$
  u(x, y) = X(x) Y(y).
$

Substituting into the PDE,

$
  X'' Y + X Y'' = 0
$

$
  frac(X'', X) = -frac(Y'', Y) = -lambda.
$

Hence,

$
  X'' + lambda X = 0,
  quad Y'' - lambda Y = 0.
$

Using $X(0) = 0$ and $X(2) = 0$, the eigenvalues are

$
  lambda_n = (frac(n pi, 2))^2,
  quad n = 1, 2, 3, dots
$

with eigenfunctions

$
  X_n(x) = sin(frac(n pi x, 2)).
$

For $Y(y)$,

$
  Y_n'' - (frac(n pi, 2))^2 Y_n = 0.
$

Its general solution is

$
  Y_n(y) =
  A_n e^((n pi y) / 2)
  + B_n e^(-(n pi y) / 2).
$

Using $Y_n(3) = 0$, we write

$
  Y_n(y) =
  C_n sinh(frac(n pi (3 - y), 2)).
$

Combining the solutions,

$
  u(x, y) =
  sum_(n=1)^infinity
  C_n sinh(frac(n pi (3 - y), 2))
  sin(frac(n pi x, 2)).
$

Apply $u(x, 0) = x^2 (2 - x)$:

$
  x^2 (2 - x) =
  sum_(n=1)^infinity
  C_n sinh(frac(3 n pi, 2))
  sin(frac(n pi x, 2)).
$

Let

$
  b_n = C_n sinh(frac(3 n pi, 2)).
$

Using the Fourier sine coefficient formula,

$
  b_n =
  frac(2, 2)
  integral_0^2
  x^2 (2 - x)
  sin(frac(n pi x, 2)) dif x.
$

Therefore,

$
  b_n =
  integral_0^2
  (2x^2 - x^3)
  sin(frac(n pi x, 2)) dif x.
$

Let $k = frac(n pi, 2)$.

Using integration by parts,

$
  integral (2x^2 - x^3) sin(k x) dif x
  =
  frac((-2x^2 + x^3) cos(k x), k)
  + frac((4x - 3x^2) sin(k x), k^2)
  + frac((4 - 6x) cos(k x), k^3)
  + frac(6 sin(k x), k^4).
$

Evaluating from $0$ to $2$,

$
  b_n =
  frac(-8(-1)^n - 4, k^3).
$

Since $k = frac(n pi, 2)$,

$
  b_n =
  frac(32(-2(-1)^n - 1), n^3 pi^3).
$

Thus,

$
  C_n =
  frac(
    32(-2(-1)^n - 1),
    n^3 pi^3 sinh(frac(3 n pi, 2))
  ).
$

Therefore, the solution is

$
  u(x, y) =
  frac(32, pi^3)
  sum_(n=1)^infinity
  frac(
    (-2(-1)^n - 1)
    sinh(frac(n pi (3 - y), 2))
    sin(frac(n pi x, 2)),
    n^3 sinh(frac(3 n pi, 2))
  ).
$

\ \

= 2. Laplace Equation - Trench, Exercise 12.3.3

*Given:*

Solve the Laplace equation

$
  u_(x x) + u_(y y) = 0,
  quad 0 < x < 2, quad 0 < y < 2
$

with boundary conditions

$
  u(x, 0) =
  cases(
    x & 0 <= x <= 1,
    2 - x & 1 <= x <= 2,
  )
$

$
  u(x, 2) = 0,
  quad u(0, y) = 0,
  quad u(2, y) = 0.
$

== Solution

Assume

$
  u(x, y) = X(x) Y(y).
$

Substituting into the PDE gives

$
  X'' Y + X Y'' = 0
$

$
  frac(X'', X) = -frac(Y'', Y) = -lambda.
$

Thus,

$
  X'' + lambda X = 0,
  quad Y'' - lambda Y = 0.
$

Using $X(0) = X(2) = 0$,

$
  lambda_n = (frac(n pi, 2))^2
$

and

$
  X_n(x) = sin(frac(n pi x, 2)).
$

For $Y(y)$,

$
  Y_n'' - (frac(n pi, 2))^2 Y_n = 0.
$

Using $Y_n(2) = 0$,

$
  Y_n(y) =
  C_n sinh(frac(n pi (2 - y), 2)).
$

Therefore,

$
  u(x, y) =
  sum_(n=1)^infinity
  C_n sinh(frac(n pi (2 - y), 2))
  sin(frac(n pi x, 2)).
$

Apply the boundary condition at $y = 0$.

Let

$
  f(x) =
  cases(
    x & 0 <= x <= 1,
    2 - x & 1 <= x <= 2.
  )
$

Then,

$
  f(x) =
  sum_(n=1)^infinity
  b_n sin(frac(n pi x, 2)),
$

where

$
  b_n = C_n sinh(n pi).
$

Using the Fourier sine coefficient formula,

$
  b_n =
  integral_0^2
  f(x) sin(frac(n pi x, 2)) dif x.
$

Split the integral at $x = 1$:

$
  b_n =
  integral_0^1
  x sin(frac(n pi x, 2)) dif x
  +
  integral_1^2
  (2 - x) sin(frac(n pi x, 2)) dif x.
$

Let $k = frac(n pi, 2)$.

Using integration by parts,

$
  integral x sin(k x) dif x
  =
  -frac(x cos(k x), k)
  + frac(sin(k x), k^2).
$

Similarly,

$
  integral (2 - x) sin(k x) dif x
  =
  -frac((2 - x) cos(k x), k)
  - frac(sin(k x), k^2).
$

Evaluating both integrals,

$
  b_n =
  frac(2 sin(k), k^2).
$

Substituting $k = frac(n pi, 2)$,

$
  b_n =
  frac(
    8 sin(frac(n pi, 2)),
    n^2 pi^2
  ).
$

Thus,

$
  C_n =
  frac(
    8 sin(frac(n pi, 2)),
    n^2 pi^2 sinh(n pi)
  ).
$

For even $n$,

$
  sin(frac(n pi, 2)) = 0.
$

Therefore, only odd values of $n$ contribute.

Hence, the solution is

$
  u(x, y) =
  frac(8, pi^2)
  sum_(n=1)^infinity
  frac(
    sin(frac(n pi, 2))
    sinh(frac(n pi (2 - y), 2))
    sin(frac(n pi x, 2)),
    n^2 sinh(n pi)
  ).
$

Equivalently, using $n = 2k + 1$,

$
  u(x, y) =
  frac(8, pi^2)
  sum_(k=0)^infinity
  frac(
    (-1)^k
    sinh(frac((2k + 1) pi (2 - y), 2))
    sin(frac((2k + 1) pi x, 2)),
    (2k + 1)^2 sinh((2k + 1) pi)
  ).
$

= 3. Remixed Laplace Equation - Based on Trench, Exercise 12.3.4

*Given (modified):*

Solve the Laplace equation

$
  u_(x x) + u_(y y) = 0,
  quad 0 < x < pi, quad 0 < y < 1

$

with boundary conditions

$
  u(x, 0) = 2 sin(x) + sin(2x),
$

$
  u(x, 1) = 0,
  quad u(0, y) = 0,
  quad u(pi, y) = 0.

$

The original exercise uses a boundary function $x sin(x)$. For this remix, the bottom boundary is changed to $2 sin(x) + sin(2x)$, with the upper boundary set at $y = 1$.

== Solution

Assume

$
  u(x, y) = X(x) Y(y).
$

Substituting into the PDE,

$
  X'' Y + X Y'' = 0
$

$
  frac(X'', X) = -frac(Y'', Y) = -lambda.
$

Thus,

$
  X'' + lambda X = 0,
  quad Y'' - lambda Y = 0.
$

Using $X(0) = X(pi) = 0$,

$
  X(x) = A cos(sqrt(lambda) x)
  + B sin(sqrt(lambda) x).
$

From $X(0) = 0$,

$
  A = 0.
$

From $X(pi) = 0$,

$
  sin(sqrt(lambda) pi) = 0.
$

Therefore,

$
  sqrt(lambda) = n,
  quad lambda_n = n^2,
$

where $n = 1, 2, 3, dots$.

The eigenfunctions are

$
  X_n(x) = sin(n x).
$

For $Y(y)$,

$
  Y_n'' - n^2 Y_n = 0.
$

The general solution is

$
  Y_n(y) =
  A_n e^(n y) + B_n e^(-n y).
$

Using $Y_n(1) = 0$,

$
  Y_n(y) = C_n sinh(n(1 - y)).
$

Combining the solutions,

$
  u(x, y) =
  sum_(n=1)^infinity
  C_n sinh(n(1 - y)) sin(n x).
$

Apply the bottom boundary condition:

$
  u(x, 0) = 2 sin(x) + sin(2x).
$

Thus,

$
  sum_(n=1)^infinity
  C_n sinh(n) sin(n x)
  =
  2 sin(x) + sin(2x).
$

Since the boundary contains only the first
two sine modes, all coefficients with $n > 2$
are zero.

For $n = 1$,

$
  C_1 sinh(1) = 2
$

$
  C_1 = frac(2, sinh(1)).
$

For $n = 2$,

$
  C_2 sinh(2) = 1
$

$
  C_2 = frac(1, sinh(2)).
$

Therefore,

$
  u(x, y) =
  frac(2 sinh(1 - y), sinh(1)) sin(x)
  +
  frac(sinh(2(1 - y)), sinh(2)) sin(2x).
$

To verify, each term satisfies

$
  u_(x x) + u_(y y) = 0.
$

At $y = 0$,

$
  u(x, 0)
  = 2 sin(x) + sin(2x).
$

At $y = 1$,

$
  u(x, 1) = 0.
$

The conditions at $x = 0$ and $x = pi$
are also satisfied.

Hence, the solution is

$
  u(x, y) =
  frac(2 sinh(1 - y), sinh(1)) sin(x)
  +
  frac(sinh(2(1 - y)), sinh(2)) sin(2x).
$