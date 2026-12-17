#import "../assets.typ": *

#set page(
  header: numbered-header[CS 138 / Numerical methods for PDEs],
  numbering: "1",
)

#show: notes.with(
  title: [3.6.3 Stability of Explicit Numerical Methods],
  subtitle: [],
)

#set par(
  justify: true,
)
#set enum(indent: 1em)
#set list(indent: 1em)

#let stencil-node(x, y, body, fill-color: white) = place(
  top + left,
  dx: x - 0.42cm,
  dy: y - 0.42cm,
  circle(
    radius: 0.42cm,
    inset: 0pt,
    fill: fill-color,
    stroke: 0.8pt + black,
    align(center + horizon, text(size: 8pt, body)),
  ),
)

#let stencil-edge(x1, y1, x2, y2) = place(
  top + left,
  line(start: (x1, y1), end: (x2, y2), stroke: 0.8pt + black),
)

#let stencil-label(x, y, body) = place(top + left, dx: x, dy: y, body)

#section-subheading(1, [Introduction], target: <toc-a3-6-stability-introduction>)

Time-dependent partial differential equations model physical processes that evolve across both space and time—such as *parabolic* PDEs (for example, the heat or diffusion equation, which describes dissipative processes evolving toward a steady state) and *hyperbolic* PDEs (for example, the wave equation, which describes conservative oscillatory processes that do not evolve toward a steady state).

In a *fully discrete finite difference method*, the continuous space–time domain is replaced by a discrete mesh of points $(t_k, x_i)$, every partial derivative is approximated by a finite difference quotient, and a table of approximate values $u_i^k approx u(t_k, x_i)$ is computed row by row from the initial and boundary data. When a time-stepping formula evaluates each entry $u_i^(k+1)$ at the new time level directly from known values at earlier time levels—without solving a system of linear equations (SLE)—the scheme is *explicit*.

For an explicit finite difference scheme to produce reliable approximations as the mesh is refined ($Delta x, Delta t -> 0$), it must satisfy two properties:

- *Consistency:* The local truncation error introduced by replacing partial derivatives with finite differences vanishes as $Delta x -> 0$ and $Delta t -> 0$.
- *Stability:* Small perturbations in the grid values—such as rounding errors or truncation errors committed at earlier time steps—do not grow without bound as the calculation marches forward in time.

#definition(name: "Numerical Stability and Convergence")[
  A finite difference scheme for a time-dependent PDE is *stable* if errors introduced at any time level remain bounded rather than amplifying exponentially across subsequent time steps. A consistent finite difference scheme *converges* to the exact analytical solution $u(t, x)$ as $Delta x, Delta t -> 0$ if and only if it is stable.
]

\
#section-subheading(2, [Stability of the explicit FTCS scheme (heat equation)], target: <toc-a3-6-stability-ftcs>)

Consider the one-dimensional heat equation on $0 <= x <= 1$, $t >= 0$:
$ (partial u)/(partial t) = c (partial^2 u)/(partial x^2), quad c > 0, $
subject to the initial condition $u(0, x) = f(x)$ and Dirichlet boundary conditions $u(t, 0) = alpha$, $u(t, 1) = beta$. Partitioning $[0, 1]$ into $n + 1$ subintervals of width $Delta x = 1 slash (n + 1)$ gives spatial nodes $x_i = i Delta x$ ($i = 0, 1, dots, n + 1$), and choosing time step $Delta t$ gives time levels $t_k = k Delta t$ ($k = 0, 1, 2, dots$).

Replacing $u_t$ by a forward difference in time and $u_(x x)$ by a centered difference in space yields the explicit Forward-Time Central-Space (FTCS) recurrence for interior nodes $i = 1, dots, n$:

$ u_i^(k+1) = r u_(i-1)^k + (1 - 2r) u_i^k + r u_(i+1)^k, quad r = (c Delta t)/(Delta x)^2. $

#align(center, block(width: 9.2cm, height: 4.2cm, breakable: false)[
  #stencil-edge(1.8cm, 3.1cm, 4.6cm, 0.8cm)
  #stencil-edge(4.6cm, 3.1cm, 4.6cm, 0.8cm)
  #stencil-edge(7.4cm, 3.1cm, 4.6cm, 0.8cm)
  #stencil-node(1.8cm, 3.1cm, $u_(i-1)^k$)
  #stencil-node(4.6cm, 3.1cm, $u_i^k$)
  #stencil-node(7.4cm, 3.1cm, $u_(i+1)^k$)
  #stencil-node(4.6cm, 0.8cm, $u_i^(k+1)$, fill-color: rgb("#ececec"))
  #stencil-label(2.55cm, 1.55cm, $r$)
  #stencil-label(4.85cm, 1.75cm, $1 - 2r$)
  #stencil-label(6.35cm, 1.55cm, $r$)
  #stencil-label(0cm, 0.6cm, text(size: 8.5pt, fill: notes-muted)[Row $t_(k+1)$])
  #stencil-label(0cm, 2.9cm, text(size: 8.5pt, fill: notes-muted)[Row $t_k$])
])

#theorem(name: "Stability Restriction for FTCS")[
  #v(0.2em)
  For $c > 0$, the explicit FTCS scheme for $u_t = c u_(x x)$ is *conditionally stable*, requiring
  $ r = (c Delta t)/(Delta x)^2 <= 1/2, quad "or equivalently," quad Delta t <= (Delta x)^2/(2c). $
  Under this condition, FTCS has spatial truncation error $cal(O)((Delta x)^2)$ and temporal truncation error $cal(O)(Delta t)$.
]

*Why $r <= 1/2$ controls error growth.* The three stencil weights sum to $r + (1 - 2r) + r = 1$:
- When $0 < r <= 1/2$, all three coefficients $r$, $1 - 2r$, and $r$ are nonnegative. Each new value $u_i^(k+1)$ is a weighted average of $u_(i-1)^k$, $u_i^k$, and $u_(i+1)^k$, so no value can exceed the maximum or fall below the minimum of the previous row. Any perturbation in the grid is averaged out and damped over successive time steps.
- When $r > 1/2$, the center weight $1 - 2r$ becomes negative. A small perturbation at a single node changes sign on the next row while its neighboring nodes reinforce the opposite sign, causing sawtooth oscillations that grow larger at every time step.

*Computational cost of refining the grid.* Because $Delta t$ is bounded by $(Delta x)^2 slash (2c)$, halving the spatial step $Delta x$ to improve spatial accuracy requires dividing the time step $Delta t$ by $4$. Marching to the same final time $T$ therefore requires $4$ times as many time steps across twice as many spatial grid points—an $8$-fold increase in arithmetic work.

\
#section-subheading(3, [Stability of the explicit wave equation scheme], target: <toc-a3-6-stability-wave>)

Consider the one-dimensional wave equation on $0 <= x <= 1$, $t >= 0$:
$ (partial^2 u)/(partial t^2) = c (partial^2 u)/(partial x^2), quad c > 0, $
with initial displacement $u(0, x) = f(x)$, initial velocity $u_t (0, x) = g(x)$, and boundary conditions $u(t, 0) = alpha$, $u(t, 1) = beta$.

Replacing both $u_(t t)$ and $u_(x x)$ by centered differences yields an explicit three-level scheme. Defining the mesh ratio $q = c (Delta t slash Delta x)^2$:
- *First time step ($k = 0$):* Incorporating $u_t (0, x_i) = g(x_i)$ avoids introducing a fictitious $t_(-1)$ row:
  $ u_i^1 = f(x_i) + Delta t thin g(x_i) + q/2 (f(x_(i-1)) - 2 f(x_i) + f(x_(i+1))). $
- *Subsequent time steps ($k >= 1$):*
  $ u_i^(k+1) = q u_(i-1)^k + (2 - 2q) u_i^k + q u_(i+1)^k - u_i^(k-1). $

#theorem(name: "Stability Restriction for the Explicit Wave Scheme")[
  #v(0.2em)
  For $c > 0$, the explicit centered finite difference scheme for $u_(t t) = c u_(x x)$ is *conditionally stable*, requiring
  $ q = c ((Delta t)/(Delta x))^2 <= 1, quad "or equivalently," quad Delta t <= (Delta x)/sqrt(c). $
]

Unlike the heat equation's quadratic restriction $Delta t <= (Delta x)^2 slash (2c)$, the wave equation's stability bound scales *linearly* with $Delta x$: halving $Delta x$ only requires halving $Delta t$. When $q > 1$, the center weight $2 - 2q$ on row $t_k$ turns negative and the explicit iteration becomes unstable.

\
#section-subheading(4, [Summary], target: <toc-a3-6-stability-summary>)

Both explicit schemes compute each new row directly from known values at earlier time levels without solving systems of linear equations (SLEs), subject to conditional stability restrictions on the time step $Delta t$:

#align(center, table(
  columns: 4,
  align: center + horizon,
  table.header(
    [*PDE & Explicit Scheme*],
    [*Spatial Error*],
    [*Temporal Error*],
    [*Stability Condition*],
  ),
  [Heat: FTCS], [$cal(O)((Delta x)^2)$], [$cal(O)(Delta t)$], [$r = (c Delta t)/(Delta x)^2 <= 1/2$],
  [Wave: Centered], [$cal(O)((Delta x)^2)$], [$cal(O)((Delta t)^2)$], [$q = c ((Delta t)/(Delta x))^2 <= 1$],
))

#section-emphasis[References]

#[
  #set par(first-line-indent: 0pt)
  Burden, R. L., & Faires, J. D. (2011). _Numerical Analysis_ (9th ed.).
]