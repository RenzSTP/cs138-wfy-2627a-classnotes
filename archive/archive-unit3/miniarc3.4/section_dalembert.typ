// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#show title: set align(center)
#show title: set text(size: 48pt)

// I really hate how this is not the default
#set math.mat(delim: "[")

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")

// IMPORTS
#import "../assets.typ": notes, definition, theorem, algorithm, example, note, section-subheading, section-emphasis

/// END STYLING PREAMBLE


// SECTION HEADER
#show: notes.with(
  title: [d'Alembert's Solution],
)
#set par(
  justify: true,
  first-line-indent: (amount: 2.0em, all: true)
)

// SECTION SUBHEADER1

#v(0.5em)

// Utility functions
#let Coll = $op("Coll")$
#let indent = h(2em)


#section-subheading("1", "Introduction", target: <dalembert-introduction>)

The bonus topic (for lifeline points), d'Alembert's solution, is an explicit formula for the solution of the wave equation, assuming there are no boundaries, so the equation holds for $-infinity < x < infinity$

$
(partial^2 u) / (partial t^2) = c^2 (partial^2 u) / (partial x^2) 
$
or
$
u_(t t) - c^2 u_(x x) = 0
$
with initial displacement $u(x, 0) = psi(x)$ and initial
velocity $(partial u) / (partial t)(x, 0) = gamma(x)$. The constant $c$ is
the _wave speed_.

#definition(name: "d'Alembert's solution (Gockenbach)")[


$
u(x, t) = 1/2 [psi(x - c t) + psi(x + c t)]
+ 1/(2c) integral_(x - c t)^(x + c t) gamma(s) dif s
$

The first term comes from the initial *displacement* and the
second from the initial *velocity*.
]

Essentially, d'Alembert found that the solution is the sum of a right-moving wave and a left-moving wave. Both travel at speed $c$ because
they depend on $x - c t$ and $x + c t$, so each shape just shifts by $c
t$ in time $t$. When $gamma = 0$, each wave carries half of the initial
displacement, which is why a pulse splits into two half-height
copies.

#v(1em)
#section-subheading("2", "Derivation", target: <dalembert-derivation>)
The following derivation is again, based on Gockenbach.


First, the key point in deriving the formula is to notice that the wave operator can be factored:
$
(partial^2) / (partial t^2) - c^2 (partial^2) / (partial x^2)
= (partial / (partial t) - c partial / (partial x))
  (partial / (partial t) + c partial / (partial x))
= (partial / (partial t) + c partial / (partial x))
  (partial / (partial t) - c partial / (partial x)).
$
For example,
$
& (partial / (partial t) - c partial / (partial x))
(partial / (partial t) + c partial / (partial x)) u(x, t)
\ &= (partial^2 u) / (partial t^2) + c (partial^2 u) / (partial t partial x)
- c (partial^2 u) / (partial x partial t) - c^2 (partial^2 u) / (partial x^2)
\ &= (partial^2 u) / (partial t^2) - c^2 (partial^2 u) / (partial x^2).
$
The mixed partial derivatives cancel because, if the second derivatives of
$u(x, t)$ are continuous, then
$(partial^2 u) / (partial t partial x) = (partial^2 u) / (partial x partial t)$.

It follows that any solution $u(x, t)$ of either
$
(partial u) / (partial t) + c (partial u) / (partial x) = 0
quad "or" quad
(partial u) / (partial t) - c (partial u) / (partial x) = 0
$
will also solve the wave equation.

If $f$ is any twice differentiable
function and $u(x, t) = f(x - c t)$, then
$
(partial u) / (partial t) + c (partial u) / (partial x)
= -c f'(x - c t) + c f'(x - c t) = 0.
$
Similarly, if $g$ is twice differentiable, then $u(x, t) = g(x + c t)$
satisfies
$
(partial u) / (partial t) - c (partial u) / (partial x)
= c g'(x + c t) - c g'(x + c t) = 0.
$
Thus, by linearity, every function of the form
$
u(x, t) = f(x - c t) + g(x + c t)
$
is a solution of the wave equation.

By linearity, it suffices to solve
$
(partial^2 u) / (partial t^2) - c^2 (partial^2 u) / (partial x^2) = 0, quad
u(x, 0) = psi(x), quad (partial u) / (partial t)(x, 0) = 0
$
and
$
(partial^2 u) / (partial t^2) - c^2 (partial^2 u) / (partial x^2) = 0, quad
u(x, 0) = 0, quad (partial u) / (partial t)(x, 0) = gamma(x)
$
separately and add the solutions.

#section-emphasis("With initial velocity zero")
Assume $u(x, t) = f(x - c t) + g(x + c t)$. Then $u$ solves the PDE, and we
want to choose $f$ and $g$ so that $u(x, 0) = psi(x)$ and
$(partial u) / (partial t)(x, 0) = 0$. But
$
u(x, 0) = f(x) + g(x)
quad "and" quad
(partial u) / (partial t)(x, 0) = c (g'(x) - f'(x)),
$
so if we take $f(x) = 1/2 psi(x)$ and $g(x) = 1/2 psi(x)$, the required
conditions are satisfied. That is,
$
u(x, t) = 1/2 (psi(x - c t) + psi(x + c t)).
$

#pagebreak()
#section-emphasis("With initial displacement zero")
With $u(x, t) = f(x - c t) + g(x + c t)$, we want $u(x, 0) = 0$ and
$(partial u) / (partial t)(x, 0) = gamma(x)$. This yields two equations:
$
f(x) + g(x) = 0, quad -c f'(x) + c g'(x) = gamma(x).
$
The first equation implies that $f(x) = -g(x)$. Substituting this into the
second equation yields $2 c g'(x) = gamma(x)$. A solution to this is
$
g(x) = 1/(2c) integral_0^x gamma(s) dif s.
$
With $f(x) = -g(x)$, we obtain
$
u(x, t) = -1/(2c) integral_0^(x - c t) gamma(s) dif s
+ 1/(2c) integral_0^(x + c t) gamma(s) dif s
= 1/(2c) integral_(x - c t)^(x + c t) gamma(s) dif s.
$

Adding the two solutions, we obtain
$
u(x, t) = 1/2 (psi(x - c t) + psi(x + c t))
+ 1/(2c) integral_(x - c t)^(x + c t) gamma(s) dif s.
$

#example(number: 1)[
Consider the wave equation
$
(partial^2 u) / (partial t^2) = c^2 (partial^2 u) / (partial x^2)
$
with $u(x, 0) = sin((pi x) / L)$, $(partial u) / (partial t)(x, 0) = 0$,
and $u(0, t) = u(L, t) = 0$. Instead of separation of variables, we can
just use d'Alembert's solution.

Since $gamma = 0$,
$
u(x, t) = 1/2 [psi(x - c t) + psi(x + c t)], quad psi(x) = sin((pi x) / L).
$
Because $sin((pi x) / L)$ is odd and has period $2L$, it is its own odd
extension, so the formula applies directly. Then
$
u(x, t) = 1/2 [sin((pi (x - c t)) / L) + sin((pi (x + c t)) / L)]
= cos((pi c t) / L) sin((pi x) / L),
$
using $sin A + sin B = 2 sin((A + B) / 2) cos((A - B) / 2)$. This is the
same solution found by separation of variables.
]

