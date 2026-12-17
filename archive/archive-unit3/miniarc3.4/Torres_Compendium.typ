#import "../assets.typ": qa, note, solution-box, question-box

#set page(paper: "a4", numbering: "1")
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

#set math.mat(delim: "[")

#let evaluated(expr, size: 100%) = $lr(#expr|, size: #size)$

#let pd = $partial$
#let pdt2 = $pd^2 / (pd t^2)$
#let pdx2 = $pd^2 / (pd x^2)$
#let tt = $t t$

= POTW 10 Item 1
<compendium_le3_torres>

#qa(auth: "Torres, Aloysius Reve B.")[

Consider the generalized 1-dimensional wave equation:
$
(pd^2 u)/(pd t^2) = a (pd^2 u) / (pd x^2)
, " " a > 0
$

defined on the interval
$
0 < x < 1,
" " t > 0
$


and boundary conditions
$
u(0, t) &= 0
\ u(1, t) &= 0
\ u(x, 0) &= f(x)
\ u_t (x, 0) &= 0
$

where $f(x)$ is defined as:
$
  f(x) = cases(
    3","   & " " 0 < x < 1/2,
    -3","  & " " 1/2 < x < 1,
    0","   & " " x in {0, 1/2, 1},
  )
$

Assume $u$ is separable, that is, $u(x, t) = X(x)T(t)$.

Moreover, assume that $T(t) = cos(n pi sqrt(a) t)$.

Solve for $u(x, t)$.
][

First, we find the partial derivatives of $u$.

By the product rule, we have:
$
(pd^2 u) / (pd t^2) &= pd^2 / (pd t^2) [X(x) T(t)]
\ &= [pdt2 X(x)] T(t) + X(x) [pdt2 T(t)]
$

Since $X(x)$ is not dependent on $t$, $pdt2 X(x) = 0$. Thus,
$
(pd^2 u) / (pd t^2)
  &= 0 + X(x) [pdt2 T(t)]
\ &= X(x) T''(t)
$

Similarly, also by the product rule, we have:
$
(pd^2 u) / (pd t^2) &= pdx2 [X(x) T(t)]
\ &= [pdx2 X(x)] T(t) + X(x) [pdx2 T(t)]
$

Since $T(t)$ is not dependent on $x$, $pdx2 T(t) = 0$. Thus,
$
(pd^2 u) / (pd t^2)
  &= [pdx2 X(x)] T(t) + 0
\ &= X''(x) T(t)
$

Substituting these values into the PDE, we have:
$
X(x) T''(t) &= a X''(x) T(t)
$

Separating the variables, we have:
$
(X''(x)) / (X(x)) = 1/a (T''(t))/(T(t))
$
Since $(X''(x)) / (X(x))$ and $1/a (T''(t))/(T(t))$
only depend on $x$ and $t$ respectively, for the two
expressions to be equal, they must both equal some
constant.

We call such constant $-lambda$, thus:
$
(X''(x)) / (X(x)) = 1/a (T''(t))/(T(t)) = -lambda
$

giving us two ODEs, one dependent on $x$, and another
dependent on $t$.

=== Spatial ODE ($x$)
We have the ODE:
$
(X''(x)) / (X(x)) = -lambda
$
which, when rearranged, gives:
$
X''(x) = -lambda X(x)
$

It can be shown that the solution to this ODE is a
family of eigenpairs with:
$
lambda_n = (n pi)^2
, " "
X_n (x) = sin(n pi x)
$

=== General solution
Substituting in the obtained solution for $X(x)$ and the
given solution for $T(t)$, we have;
$
u_n &= X_n (x) T(t)
\ &= C_n sin(n pi x) cos(n pi sqrt(a) t)
$
for some constant $C_n$.

Since the wave equation is a _linear_ and _homogeneous_ PDE,
we can form the general solution $u(x, t)$ by taking the
sum of the eigenfunctions $u_n (x, t)$:
$
u(x, t) = sum_(n = 1)^infinity C_n sin(n pi x) cos(n pi sqrt(a) t)
$

By boundary condition on $u(x, 0)$, we have that:
$
&& u(x, 0) &= sum_(n=1)^infinity C_n sin(n pi x) cos(n pi sqrt(a) dot 0)
\ => && f(x) &= sum_(n=1)^infinity C_n sin(n pi x) cos(0)
\          &&&= sum_(n=1)^infinity C_n sin(n pi x) dot 1
\ => && f(x) &= sum_(n=1)^infinity C_n sin(n pi x)
$

Notice that the above expression is a Fourier sine series.
We explicity solve for $C_n$.

By the Fourier sine series, half-interval formula, we have:
$
C_n &= 2/L integral_0^L f(x) sin((n pi x) / L) dif x
\ &= 2/1 integral_0^1 f(x) sin(n pi x) dif x
\ &= 2 (
  integral_0^(1/2) f(x) sin(n pi x) dif x +
  integral_(1/2)^1 f(x) sin(n pi x) dif x
)
$

Notice that the bounds of the definite integrals are
contained fully within the intervals of the piecewise
definition of $f(x)$.

Substituting in the definitions for $f(x)$, we have that:
$
C_n &= 2 (
  integral_0^(1/2) f(x) sin(n pi x) dif x +
  integral_(1/2)^1 f(x) sin(n pi x) dif x
)
\ &= 2 (
  integral_0^(1/2) 3 sin(n pi x) dif x +
  integral_(1/2)^1 (-3) sin(n pi x) dif x
)
$
Noting that:
$
integral sin (n pi x)
= -1 / (n pi) cos(n pi x) + C
$

We have:
$
&= 2 (
  3 integral_0^(1/2) sin(n pi x) dif x +
  (-3) integral_(1/2)^1 sin(n pi x) dif x
)
\ &= 6 evaluated((-1 / (n pi) cos(n pi x)))_0^(1/2)
  + (-6) evaluated((-1 / (n pi) cos(n pi x)))_(1/2)^1
\ &= (-6/(n pi)) [cos((n pi)/ 2) - cos(n pi dot 0)]
  + (6/(n pi)) [cos(n pi) - cos((n pi)/ 2)]
\ &= (6/(n pi)) (
    -[cos((n pi)/ 2) - cos(0)]
    + cos(n pi) - cos((n pi)/ 2)
  )
\ &= (6/(n pi)) (- cos((n pi)/ 2) + 1 + cos(n pi) - cos((n pi)/ 2))
\ &= (6/(n pi)) (1 + cos(n pi) - 2cos((n pi) /2))
$

Substituting this for $C_n$, we have that:
$
u(x, t) &= sum_(n = 1)^infinity C_n sin(n pi x) cos(n pi sqrt(a) t)

\ &= sum_(n=1)^infinity
  [(6/(n pi)) (1 + cos(n pi) - 2cos((n pi) /2))]
  sin(n pi x)
  cos(n pi sqrt(a) t)
  
\ &= 6 / pi sum_(n=1)^infinity
  (1/n)(1 + cos(n pi) - 2cos((n pi) /2))
  sin(n pi x)
  cos(n pi sqrt(a) t)
$

Thus, finally, we have:
#solution-box[
$
u(x, t) &= 6 / pi sum_(n=1)^infinity
  (1/n)(1 + cos(n pi) - 2cos((n pi) /2))
  sin(n pi x)
  cos(n pi sqrt(a) t)
$
]
]

=== Remixed problem
#qa(auth: "Torres, Aloysius Reve B.")[

Consider the generalized 1-dimensional wave equation:
$
(pd^2 u)/(pd t^2) = a (pd^2 u) / (pd x^2)
, " " a > 0
$

defined on the interval
$
0 < x < 1,
" " t > 0
$


and boundary conditions
$
u(0, t) &= 0
\ u(1, t) &= 0
\ u(x, 0) &= f(x)
\ u_t (x, 0) &= 0
$

where $f(x)$ is defined as:
$
  f(x) = cases(
    138","   & " " 0 < x < 1/2,
    -138","  & " " 1/2 < x < 1,
    0        & "otherwise"
  )
$

Assume $u$ is separable, that is, $u(x, t) = X(x)T(t)$.

Moreover, assume that $T(t) = cos(n pi sqrt(a) t)$.

Solve for $u(x, t)$. Write the expression as _simply_ as possible
by identifing which Fourier coefficients are nonzero.

_Hint: Limit the values of $n$._

][
_Answer key_. It can be shown that one of the ways to
write the answer is:
$
u(x, t) = 552/pi sum_(k=0)^infinity
  (sin((4k+2) pi x) cos((4k+2) pi sqrt(a) t)) / (2k+1)
$

The expected answer can also look like the original problem's
$u(x, t)$ with extra restrictions on the values of $n$ for the
summation.
]

#pagebreak()
= OpenStax University Physics Vol. 3, Section 7.4
#qa(auth: "Torres, Aloysius Reve B.")[

Consider the 1-dimensional time-independent Schrödinger equation:
$
- planck^2 / (2m) (dif^2 psi)/(dif x^2)
  + V(x) psi(x) = E psi(x)
$

where $m > 0$ is the mass of a particle, $planck > 0$
is the reduced Planck constant, $V(x)$ is the potential energy
function, and $E$ is the energy of the particle.

Suppose that the particle is confined within an
interval of length $L > 0$, such that:
$
V(x) = cases(
  0","        & " " 0 < x < L,
  infinity"," & " " "otherwise"
)
$

Since the particle is confined within the interval,
we impose the following boundary conditions:
$
psi(0) = psi(L) = 0
$

Moreover, $psi(x) = 0$ outside the interval.

Find all possible energy eigenvalues $E_n$ and their
corresponding nontrivial eigenfunctions $psi_n (x)$.

][

Since we are solving for $psi(x)$ within the interval
$0 < x < L$, we have that $V(x) = 0$.

Substituting this into the time-independent
Schrödinger equation, we have:
$
- planck^2 / (2m) (dif^2 psi)/(dif x^2)
  + 0 dot psi(x) &= E psi(x)
\ - planck^2 / (2m) (dif^2 psi)/(dif x^2)
  &= E psi(x)
$

Rearranging, we have:
$
(dif^2 psi)/(dif x^2)
  = - (2m E)/(planck^2) psi(x)
$

Let:
$
lambda = (2m E)/(planck^2)
$

Thus, we obtain the following ODE:
$
psi''(x) = -lambda psi(x)
$

with homogeneous boundary conditions:
$
psi(0) = psi(L) = 0
$

It can be shown that the solution to this ODE,
subject to the given boundary conditions, is a
family of eigenpairs with:
$
lambda_n = ((n pi)/L)^2
, " "
psi_n (x) = C_n sin((n pi x)/L)
$

where $n in ZZ_(>0)$ and $C_n$ is an arbitrary
nonzero constant.

=== Solving for the energy eigenvalues

Recall our definition of $lambda$:
$
lambda = (2m E)/(planck^2)
$

Since $lambda_n = ((n pi)/L)^2$, we have:
$
(2m E_n)/(planck^2) &= ((n pi)/L)^2
\ E_n &= planck^2 / (2m) ((n pi)/L)^2
$

Thus, finally, we have the possible energy eigenvalues
and their corresponding eigenfunctions:

#solution-box[
$
E_n &= planck^2 / (2m) ((n pi)/L)^2
\ psi_n (x) &= C_n sin((n pi x)/L)
$

where $n in ZZ_(>0)$ and $C_n != 0$.
]

]

=== Remixed problem

#qa(auth: "Torres, Aloysius Reve B.")[

Consider the time-independent Schrödinger equation
and the conditions given in the original problem.

In quantum mechanics, $abs(psi(x))^2$ represents
a probability density. Since the particle is confined
within the interval $[0, L]$, we impose an additional
condition on the eigenfunctions, called the
_normalization condition_:
$
integral_0^L abs(psi_n (x))^2 dif x = 1
$

Limit the eigenfunctions $psi_n (x)$ obtained in the
original problem to those that satisfy this condition.

Assume that $C_n$ is real and positive.
][

_Answer key_. It can be shown that imposing the
normalization condition gives:
$
C_n = sqrt(2/L)
$

Thus, the normalized eigenfunctions are:
$
psi_n (x) = sqrt(2/L) sin((n pi x)/L)
$

where $n in ZZ_(>0)$.

The corresponding energy eigenvalues $E_n$ remain
unchanged from the original problem.

]

=== References used
#[
#set par(justify: false)
Ling, S. J., Sanny, J., & Moebs, W. (2016).
_University Physics Volume 3_. OpenStax.
#link("https://openstax.org/books/university-physics-volume-3/pages/7-4-the-quantum-particle-in-a-box")
]
