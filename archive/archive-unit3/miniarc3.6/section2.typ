#import "../assets.typ": *

#set page(
  header: numbered-header[CS 138 / Numerical methods for PDEs],
  numbering: "1",
)

#show: notes.with(
  title: [3.6.2 Forward Time Central Space (FTCS)],
  subtitle: [],
)

// justify and indent to preference
#set par(
  justify: true,
  first-line-indent: (amount: fl-indent, all: true),
)
#set enum(indent: 1em)
#set list(indent: 1em)

// ── stencil diagram helpers ──────────────────────────────────────────
#let stencil-node(x, y, body) = place(
  top + left,
  dx: x - 0.45cm,
  dy: y - 0.45cm,
  circle(
    radius: 0.45cm,
    inset: 0pt,
    fill: white,
    stroke: 0.8pt + black,
    align(center + horizon, text(size: 8pt, body)),
  ),
)

#let stencil-edge(x1, y1, x2, y2) = place(
  top + left,
  line(start: (x1, y1), end: (x2, y2), stroke: 0.8pt + black),
)

#let stencil-label(x, y, body) = place(top + left, dx: x, dy: y, body)

#section-subheading(1, [Introduction], target: <toc-a3-6-ftcs-introduction>)

FTCS is an explicit finite difference method for time-dependent PDEs. It uses a forward difference in time and a central difference in space. The next time level can be computed directly from the current one, without solving simultaneous equations.

\
#section-subheading(2, [Heat equation and notation], target: <toc-a3-6-heat-notation>)

Consider a rod of length $L$ with constant thermal diffusivity $alpha > 0$:

$ u_t = alpha u_(x x), quad 0 < x < L, quad t > 0. $

Let $h = Delta x = L slash m$, $k = Delta t$, $x_i = i h$ and $t_j = j k$. Write $w_i^j approx u(x_i, t_j)$, where $i = 0, dots, m$ and $j = 0, 1, dots$. The subscript denotes position and the superscript denotes time (not a power).

\
#section-subheading(3, [Derivation of the FTCS recurrence], target: <toc-a3-6-ftcs-recurrence>)

At an interior grid point, approximate the derivatives by

$ u_t approx (w_i^(j+1) - w_i^j)/k, quad u_(x x) approx (w_(i+1)^j - 2 w_i^j + w_(i-1)^j)/h^2. $

Substitute into the heat equation, multiply by $k$, and set $r = (alpha k)/h^2$:

$
  (w_i^(j+1) - w_i^j)/k &= alpha (w_(i+1)^j - 2 w_i^j + w_(i-1)^j)/h^2, \
  w_i^(j+1) &= w_i^j + r (w_(i+1)^j - 2 w_i^j + w_(i-1)^j), \
  w_i^(j+1) &= r w_(i-1)^j + (1 - 2r) w_i^j + r w_(i+1)^j.
$

#align(center, block(width: 9cm, height: 4.4cm, breakable: false)[
  #stencil-edge(1.5cm, 3.2cm, 4.5cm, 0.8cm)
  #stencil-edge(4.5cm, 3.2cm, 4.5cm, 0.8cm)
  #stencil-edge(7.5cm, 3.2cm, 4.5cm, 0.8cm)
  #stencil-node(1.5cm, 3.2cm, $w_(i-1)^j$)
  #stencil-node(4.5cm, 3.2cm, $w_i^j$)
  #stencil-node(7.5cm, 3.2cm, $w_(i+1)^j$)
  #stencil-node(4.5cm, 0.8cm, $w_i^(j+1)$)
  #stencil-label(2.3cm, 1.6cm, $r$)
  #stencil-label(4.75cm, 1.75cm, $1 - 2r$)
  #stencil-label(6.4cm, 1.6cm, $r$)
  #stencil-label(0cm, 0.6cm, text(size: 9pt, fill: notes-muted)[Next])
  #stencil-label(0cm, 3.0cm, text(size: 9pt, fill: notes-muted)[Current])
])

The stencil combines three known values to calculate a single unknown. Its local truncation error (in the difference equation divided by $k$) is $O(k + h^2)$; the standard sufficient stability restriction is $0 < r <= 1/2$. Detailed analysis is covered in the subsequent sections.

\
#section-subheading(4, [Initial and boundary conditions], target: <toc-a3-6-initial-boundary>)

The initial condition $u(x, 0) = f(x)$ gives $w_i^0 = f(x_i)$. Dirichlet boundary conditions prescribe the endpoint temperatures at every time level.

#align(center, table(
  columns: 3,
  align: center + horizon,
  table.header([*Type*], [*Continuous conditions*], [*Discrete conditions*]),
  [Homogeneous], $u(0, t) = u(L, t) = 0$, $w_0^j = w_m^j = 0$,
  [Nonhomogeneous],
  $u(0, t) = g_1(t), quad u(L, t) = g_2(t)$,
  $w_0^j = g_1(t_j), quad w_m^j = g_2(t_j)$,
))

The recurrence is unchanged for nonhomogeneous Dirichlet conditions; use the prescribed endpoint values at the current time when updating neighboring interior nodes. Assume compatible initial and boundary values at $t = 0$.

\
#section-subheading(5, [Computational procedure], target: <toc-a3-6-computational-procedure>)

+ Choose $h$ and $k$, then compute $r = (alpha k)/h^2$ and check $r <= 1/2$.
+ Fill the initial row from $f(x_i)$ and impose the boundary conditions.
+ Compute each interior entry of the next row using the FTCS recurrence.
+ Set the endpoints of the new row and repeat until the target time.

#note[
  All interior updates must use the previous row, not partially updated values from the new row.
]

\
#section-subheading(6, [Worked example: homogeneous boundaries], target: <toc-a3-6-homogeneous>)

Solve $u_t = u_(x x)$ on $0 < x < 1$ with $u(x, 0) = 4x(1 - x)$ and $u(0, t) = u(1, t) = 0$. Approximate the solution at $t = 0.05$ using $h = 0.25$, $k = 0.025$.

#example(number: "1")[
  *Solution.* $r = 0.025 slash 0.25^2 = 0.4$, $m = 4$, $N = 2$. Thus

  $ w_i^(j+1) = 0.4 w_(i-1)^j + 0.2 w_i^j + 0.4 w_(i+1)^j. $

  The initial row is $(0, 0.75, 1, 0.75, 0)$. At the first time step,

  $
    w_1^1 &= 0.4(0) + 0.2(0.75) + 0.4(1) = 0.55, \
    w_2^1 &= 0.4(0.75) + 0.2(1) + 0.4(0.75) = 0.80, \
    w_3^1 &= 0.4(1) + 0.2(0.75) + 0.4(0) = 0.55.
  $

  At the second time step,

  $
    w_1^2 &= 0.2(0.55) + 0.4(0.80) = 0.43, \
    w_2^2 &= 0.4(0.55) + 0.2(0.80) + 0.4(0.55) = 0.60.
  $

  By symmetry $w_3^2 = 0.43$. The complete grid is

  #align(center, table(
    columns: 6,
    align: center + horizon,
    table.header([*t\\x*], [*0*], [*0.25*], [*0.50*], [*0.75*], [*1*]),
    [0], [0], [0.75], [1.00], [0.75], [0],
    [0.025], [0], [0.55], [0.80], [0.55], [0],
    [0.050], [0], [0.43], [0.60], [0.43], [0],
  ))

  The center temperature decreases as heat dissipates through the endpoints.
]

\ \
#section-subheading(7, [Worked example: nonhomogeneous boundaries], target: <toc-a3-6-nonhomogeneous>)

Consider $u_t = u_(x x)$ on $0 < x < 1$, $u(x, 0) = 100 x^2$, $u(0, t) = 0$ and $u(1, t) = 100$. Use $h = 0.25$ and $k = 0.025$ to approximate the temperature at $t = 0.05$.

#example(number: "2")[
  *Solution.* Again $r = 0.4$ and the initial row is $(0, 6.25, 25, 56.25, 100)$. The right boundary stays at $100$ rather than zero.

  $
    w_1^1 &= 0.4(0) + 0.2(6.25) + 0.4(25) = 11.25, \
    w_2^1 &= 0.4(6.25) + 0.2(25) + 0.4(56.25) = 30, \
    w_3^1 &= 0.4(25) + 0.2(56.25) + 0.4(100) = 61.25.
  $

  At the next time level,

  $
    w_1^2 &= 0.4(0) + 0.2(11.25) + 0.4(30) = 14.25, \
    w_2^2 &= 0.4(11.25) + 0.2(30) + 0.4(61.25) = 35, \
    w_3^2 &= 0.4(30) + 0.2(61.25) + 0.4(100) = 64.25.
  $

  #align(center, table(
    columns: 6,
    align: center + horizon,
    table.header([*t\\x*], [*0*], [*0.25*], [*0.50*], [*0.75*], [*1*]),
    [0], [0], [6.25], [25.00], [56.25], [100],
    [0.025], [0], [11.25], [30.00], [61.25], [100],
    [0.050], [0], [14.25], [35.00], [64.25], [100],
  ))

  The nonzero right boundary affects the update of the adjacent node, and its influence propagates to other interior points through subsequent updates.
]

