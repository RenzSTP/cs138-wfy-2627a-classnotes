#import "../assets.typ": *

#set page(
  header: numbered-header[CS 138 / Numerical methods for PDEs],
  numbering: "1",
)

#show: notes.with(
  title: [3.6.1 Discretization of PDEs],
  subtitle: [],
)

// justify and indent to preference
#set par(
  justify: true,
  first-line-indent: (amount: fl-indent, all: true),
)
#set enum(indent: 1em)
#set list(indent: 1em)

// ── grid diagram helpers ─────────────────────────────────────────────
#let grid-node(x, y, fill-color: white) = place(
  top + left,
  dx: x - 0.14cm,
  dy: y - 0.14cm,
  circle(
    radius: 0.14cm,
    fill: fill-color,
    stroke: 0.8pt + black,
  ),
)

#let grid-line(x1, y1, x2, y2, stroke-style: 0.6pt + rgb("#8c8c8c")) = place(
  top + left,
  line(start: (x1, y1), end: (x2, y2), stroke: stroke-style),
)

#let grid-label(x, y, body) = place(top + left, dx: x, dy: y, body)

#section-subheading(1, [Introduction to explicit methods], target: <toc-a3-6-explicit-introduction>)

Time-dependent partial differential equations (PDEs), such as the one-dimensional heat equation
$ u_t = alpha u_(x x), quad 0 < x < L, quad t > 0 $
 are solved numerically by replacing the continuous domain with a discrete grid and substituting finite difference approximations for the partial derivatives.

In the lecture, there are two main ways to discretize time-dependent PDEs:
- *Semidiscrete methods (Method of Lines):* We discretize only in space while keeping time $t$ continuous. For the heat equation, replacing $u_(x x)$ with a centered difference gives a system of ODEs
  $ y'_i (t) = alpha / h^2 (y_(i+1) - 2 y_i + y_(i-1)), quad i = 1, dots, m - 1, $
  where $y_i (t) approx u(x_i, t)$, which can then be marched forward in time using an ODE solver.
- *Fully discrete methods:* We discretize both space and time simultaneously on a two-dimensional mesh, turning the PDE into algebraic equations that we solve row by row forward in time.

In an *explicit fully discrete method*, the formula for the solution at the next time step depends only on past values at known time levels. Each unknown node can be computed directly without solving a system of linear equations (SLEs).

\
#section-subheading(2, [Computational grid: spatial and temporal discretization], target: <toc-a3-6-computational-grid>)

Consider a one-dimensional time-dependent domain $0 <= x <= L$ and $0 <= t <= T$. To discretize this continuous region, we partition both axes into uniform subintervals:

- *Spatial discretization:* Split $[0, L]$ into $m$ equal subintervals of step size $h = Delta x = L slash m$ (equivalently $n = m - 1$ interior nodes with $Delta x = L slash (n + 1)$). The spatial grid points are
  $ x_i = i h, quad i = 0, 1, dots, m. $
- *Temporal discretization:* Split $[0, T]$ into $N$ equal subintervals of step size $k = Delta t = T slash N$. The discrete time levels are
  $ t_j = j k, quad j = 0, 1, dots, N. $

At each mesh point $(x_i, t_j)$, we denote the exact analytical solution by $u(x_i, t_j)$ and its numerical approximation by $w_i^j approx u(x_i, t_j)$ (written $u_i^k approx u(t_k, x_i)$ in the lecture slides, where $k$ indexes time). The subscript $i$ indexes spatial position and the superscript $j$ indexes the time level (not an exponent).

#align(center, block(width: 9.5cm, height: 5.0cm, breakable: false)[
  // Axes
  #grid-line(1.5cm, 4.0cm, 8.3cm, 4.0cm, stroke-style: 1.0pt + black)
  #grid-line(1.5cm, 4.0cm, 1.5cm, 0.5cm, stroke-style: 1.0pt + black)
  // Grid lines
  #grid-line(3.0cm, 4.0cm, 3.0cm, 1.0cm)
  #grid-line(4.5cm, 4.0cm, 4.5cm, 1.0cm)
  #grid-line(6.0cm, 4.0cm, 6.0cm, 1.0cm)
  #grid-line(7.5cm, 4.0cm, 7.5cm, 1.0cm)
  #grid-line(1.5cm, 3.0cm, 7.5cm, 3.0cm)
  #grid-line(1.5cm, 2.0cm, 7.5cm, 2.0cm)
  #grid-line(1.5cm, 1.0cm, 7.5cm, 1.0cm)
  // Nodes (boundary/initial in gray, interior in white, highlighted target node in black)
  #grid-node(1.5cm, 4.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(3.0cm, 4.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(4.5cm, 4.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(6.0cm, 4.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(7.5cm, 4.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(1.5cm, 3.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(3.0cm, 3.0cm)
  #grid-node(4.5cm, 3.0cm)
  #grid-node(6.0cm, 3.0cm)
  #grid-node(7.5cm, 3.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(1.5cm, 2.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(3.0cm, 2.0cm)
  #grid-node(4.5cm, 2.0cm, fill-color: black)
  #grid-node(6.0cm, 2.0cm)
  #grid-node(7.5cm, 2.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(1.5cm, 1.0cm, fill-color: rgb("#d0d0d0"))
  #grid-node(3.0cm, 1.0cm)
  #grid-node(4.5cm, 1.0cm)
  #grid-node(6.0cm, 1.0cm)
  #grid-node(7.5cm, 1.0cm, fill-color: rgb("#d0d0d0"))
  // Labels
  #grid-label(8.4cm, 3.85cm, $x$)
  #grid-label(1.35cm, 0.1cm, $t$)
  #grid-label(1.35cm, 4.2cm, $x_0$)
  #grid-label(2.85cm, 4.2cm, $x_1$)
  #grid-label(4.35cm, 4.2cm, $x_i$)
  #grid-label(5.8cm, 4.2cm, $x_(m-1)$)
  #grid-label(7.35cm, 4.2cm, $x_m$)
  #grid-label(0.85cm, 3.85cm, $t_0$)
  #grid-label(0.85cm, 2.85cm, $t_1$)
  #grid-label(0.85cm, 1.85cm, $t_j$)
  #grid-label(0.85cm, 0.85cm, $t_N$)
  #grid-label(4.7cm, 1.65cm, text(size: 8.5pt)[$(x_i, t_j)$])
])

We compute the interior nodes ($1 <= i <= m - 1$, $j >= 1$) by marching forward via the discretized PDE, whereas the shaded nodes on the bottom and vertical edges are fixed by initial and boundary conditions.

\
#section-subheading(3, [Finite difference approximations])

To convert a PDE into an algebraic equation at grid point $(x_i, t_j)$, we replace partial derivatives with finite difference quotients:

#align(center, table(
  columns: 3,
  align: center + horizon,
  table.header([*Derivative*], [*Difference Formula*], [*Order*]),
  [$u_t (x_i, t_j)$ (Forward)], [$(w_i^(j+1) - w_i^j) / k$], [$O(k)$],
  [$u_t (x_i, t_j)$ (Backward)], [$(w_i^j - w_i^(j-1)) / k$], [$O(k)$],
  [$u_(t t)(x_i, t_j)$ (Centered)], [$(w_i^(j+1) - 2 w_i^j + w_i^(j-1)) / k^2$], [$O(k^2)$],
  [$u_(x x)(x_i, t_j)$ (Centered)], [$(w_(i+1)^j - 2 w_i^j + w_(i-1)^j) / h^2$], [$O(h^2)$],
))

\
#section-subheading(4, [Initial and boundary conditions])

A time-dependent PDE on $0 <= x <= L$, $t >= 0$ requires auxiliary conditions along the edges of the space-time domain:

+ *Initial condition:* Given $u(x, 0) = f(x)$ for $0 <= x <= L$, the bottom row ($j = 0$) provides the starting values:
  $ w_i^0 = f(x_i), quad i = 0, 1, dots, m. $
+ *Boundary conditions:* Given boundary values $u(0, t) = g_1(t)$ and $u(L, t) = g_2(t)$ (written $u(t, 0) = alpha$ and $u(t, 1) = beta$ for constant boundaries in the lecture), the outer columns are fixed for all time levels $j >= 0$:
  $ w_0^j = g_1(t_j), quad w_m^j = g_2(t_j). $

\
#section-subheading(5, [Explicit vs. implicit time-stepping])

The choice of time difference determines how unknowns are coupled at the new time level $t_(j+1)$:

- *Explicit discretization:* Using a forward difference in time and a centered difference in space for $u_t = alpha u_(x x)$ evaluates all spatial terms at the known time level $t_j$:
  $ (w_i^(j+1) - w_i^j)/k = alpha (w_(i+1)^j - 2 w_i^j + w_(i-1)^j)/h^2. $
  Isolating $w_i^(j+1)$ lets us compute each interior node directly from level $j$ without solving a linear system (the FTCS scheme, covered in Section 3.6.2).
- *Implicit discretization:* Using a backward difference in time (BTCS) or trapezoidal averaging (Crank–Nicolson) evaluates spatial derivatives at the unknown time level $t_(j+1)$:
  $ (w_i^(j+1) - w_i^j)/k = alpha (w_(i+1)^(j+1) - 2 w_i^(j+1) + w_(i-1)^(j+1))/h^2. $
  Because each equation couples neighboring unknowns $w_(i-1)^(j+1), w_i^(j+1), w_(i+1)^(j+1)$, we must solve a system of linear equations at every time step (covered in Section 3.7).

#note[
  Explicit schemes avoid solving systems of linear equations at each step, whereas implicit schemes require solving an SLE at every time level in exchange for unconditional stability.
]

#section-emphasis[References]

#[
  #set par(first-line-indent: 0pt)
  Burden, R. L., & Faires, J. D. (2011). _Numerical Analysis_ (9th ed.).

  Heath, M. T. (2018). _Scientific Computing: An Introductory Survey_ (Revised 2nd ed.). SIAM.
]