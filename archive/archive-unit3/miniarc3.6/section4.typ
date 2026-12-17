#import "../assets.typ": *

#set page(
  header: numbered-header[CS 138 / Numerical methods for PDEs],
  numbering: "1",
)

#show: notes.with(
  target: <toc-a3-6-cfl>,
  title: [3.6.4 CFL Condition and Applications],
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

#section-subheading(1, [Introduction])

Explicit schemes advance directly from known values at $t_k$, but $Delta t$ and $Delta x$ cannot be chosen independently: if $Delta t$ violates the scheme's stability bound, round-off errors amplify exponentially.


== The CFL Condition (Wave Equation)

#definition(name: "Domain of dependence")[
  
  _PDE:_ the part of the problem domain that influences the solution at a point (set by the characteristics). 
  
  _Scheme:_ the set of mesh points that affect the computed value at a mesh point.
]

#definition(name: "CFL condition")[
  A _necessary_ condition for an explicit scheme for a hyperbolic PDE to be stable (Courant, Friedrichs, and Lewy): for every mesh point,
  $ D_"PDE" subset.eq D_"scheme". $
]

Explicit centered scheme for $u_(t t) = c u_(x x)$:
$ u_i^(k+1) = 2 u_i^k - u_i^(k-1) + c ((Delta t) / (Delta x))^2 (u_(i+1)^k - 2 u_i^k + u_(i-1)^k). $

_Derivation of the condition at $(x_0, t_0)$._

*Step 1: PDE.* Characteristics $x plus.minus sqrt(c) t = "const"$, so
$ D_"PDE" = [x_0 - sqrt(c) t_0, thin x_0 + sqrt(c) t_0]. $

*Step 2: scheme.* Each step reaches one neighbour on each side; after $n = t_0 slash Delta t$ steps,
$ D_"scheme" = [x_0 - n Delta x, thin x_0 + n Delta x] = [x_0 - (Delta x) / (Delta t) t_0, thin x_0 + (Delta x) / (Delta t) t_0]. $

*Step 3: containment.*
$ D_"PDE" subset.eq D_"scheme" quad ==> quad sqrt(c) t_0 <= (Delta x) / (Delta t) t_0 quad ==> quad (sqrt(c) Delta t) / (Delta x) <= 1. $

#block(breakable: false)[
#theorem(name: "CFL condition for the explicit wave scheme")[
  $ nu = (sqrt(c) Delta t) / (Delta x) <= 1 quad ==> quad Delta t <= (Delta x) / sqrt(c), $
  where $nu$ is the _Courant number_.
]]

#figure(
  grid(
    columns: 2,
    gutter: 1cm,
    box(width: 5.4cm, height: 3.7cm, {
      place(top + left, polygon(fill: rgb("#cfcfcf"), stroke: 0.8pt + black, (2.7cm, 0.3cm), (1.5cm, 3.0cm), (3.9cm, 3.0cm)))
      place(top + left, polygon(fill: none, stroke: (paint: black, thickness: 0.8pt, dash: "dashed"), (2.7cm, 0.3cm), (0.5cm, 3.0cm), (4.9cm, 3.0cm)))
      place(top + left, line(start: (0cm, 3.0cm), end: (5.4cm, 3.0cm), stroke: 0.8pt + black))
      place(top + left, dx: 0cm, dy: 3.15cm, text(size: 9pt)[(a) $nu <= 1$: allowed])
    }),
    box(width: 5.4cm, height: 3.7cm, {
      place(top + left, polygon(fill: rgb("#cfcfcf"), stroke: 0.8pt + black, (2.7cm, 0.3cm), (1.5cm, 3.0cm), (3.9cm, 3.0cm)))
      place(top + left, polygon(fill: none, stroke: (paint: black, thickness: 0.8pt, dash: "dashed"), (2.7cm, 0.3cm), (2.0cm, 3.0cm), (3.4cm, 3.0cm)))
      place(top + left, line(start: (0cm, 3.0cm), end: (5.4cm, 3.0cm), stroke: 0.8pt + black))
      place(top + left, dx: 0cm, dy: 3.15cm, text(size: 9pt)[(b) $nu > 1$: violates CFL])
    }),
  ),
  caption: [Shaded: $D_"PDE"$ at $(x_0, t_0)$. Dashed: $D_"scheme"$.],
)
\
#section-subheading(2, [Time-Step Restrictions: Parabolic vs. Hyperbolic])


Unlike the wave equation, the heat equation ($u_t = c u_(x x)$) is parabolic (infinite propagation speed), so its FTCS restriction comes from von Neumann stability analysis rather than characteristic cones:

#align(center)[
  #table(
    columns: 4,
    align: (left, left, left, left),
    [*Explicit Scheme*], [*PDE*], [*Time-Step Condition*], [*Cost if $Delta x -> Delta x slash 2$*],
    [FTCS], [Heat ($u_t = c u_(x x)$)], [$r = (c Delta t) / (Delta x)^2 <= 1/2 ==> Delta t <= (Delta x)^2 / (2c)$], [$4 times$ steps ($8 times$ work)],
    [Centered, 3-level], [Wave ($u_(t t) = c u_(x x)$)], [$nu = (sqrt(c) Delta t) / (Delta x) <= 1 ==> Delta t <= (Delta x) / sqrt(c)$], [$2 times$ steps ($4 times$ work)],
  )
]

#block(breakable: false)[
#algorithm(name: "Choosing the time step")[
  + Identify the PDE and the scheme.
  + Bound: $Delta t_max = Delta x^2 slash (2c)$ (FTCS) or $Delta t_max = Delta x slash sqrt(c)$ (wave).
  + Choose $Delta t <= Delta t_max$ with $T slash Delta t$ a whole number.
  + Steps: $N = T slash Delta t$.
]]

_Quick check ($Delta x = 0.1$, $T = 1$):_ For heat with $c = 0.1$, $Delta t_max = 0.1^2 / (2 dot 0.1) = 0.05$ ($N = 20$); halving $Delta x$ to $0.05$ drops $Delta t_max$ to $0.0125$ ($N = 80$, $4 times$ steps). For wave with $c = 4$, $Delta t_max = 0.1 / sqrt(4) = 0.05$ ($N = 20$).

== Stable versus Unstable Solutions

A _stable_ solution remains bounded and matches physical decay or oscillation. An _unstable_ solution develops high-frequency _zigzag oscillations_ (alternating signs at adjacent nodes) that grow exponentially far outside the physical range.

#block(breakable: false)[
#example(number: "1")[
  *Heat Equation (FTCS)* _(Burden & Faires, Sec. 12.2, Ex. 1)._ Solve $u_t - u_(x x) = 0$ ($c = 1$), $0 < x < 1$, $u(0, t) = u(1, t) = 0$, $u(x, 0) = sin(pi x)$, with $Delta x = 0.1$ ($Delta t_max = 0.005$). Exact: $u = e^(-pi^2 t) sin(pi x)$.

  At $x = 0.5$, $t = 0.5$ (exact $u(0.5, 0.5) = 0.00719188$):
  #align(center)[
    #table(
      columns: 5,
      align: center,
      [$Delta t$], [$r$], [Steps $N$], [$w$ at $(0.5, 0.5)$], [Verdict],
      [$0.0005$], [$0.05 <= 1/2$], [$1000$], [$0.00739934$], [Stable ($|w - u| = 2.08 times 10^(-4)$)],
      [$0.01$], [$1.0 > 1/2$], [$50$], [$2.62685 times 10^8$], [Unstable (zigzag blow-up)],
    )
  ]
  For $r = 1$, values across $x = 0.1, dots, 0.5$ alternate signs: $8.2 times 10^7, -1.56 times 10^8, 2.14 times 10^8, -2.51 times 10^8, 2.63 times 10^8$.
]]

#block(breakable: false)[
#example(number: "2")[
  *Wave Equation (CFL)* _(Burden & Faires, Sec. 12.3, Ex. 1)._ Solve $u_(t t) - 4 u_(x x) = 0$ ($c = 4$, $sqrt(c) = 2$), $0 < x < 1$, $u(0, t) = u(1, t) = 0$, $u(x, 0) = sin(pi x)$, $u_t (x, 0) = 0$, with $Delta x = 0.1$ ($Delta t_max = 0.05$). Exact: $u = sin(pi x) cos(2 pi t)$ ($|u| <= 1$).

  - *Stable ($Delta t = 0.05 ==> nu = 1$):* At $t = 1$, $|w - u| approx 4 times 10^(-16)$.
  - *Unstable ($Delta t = 0.06 ==> nu = 1.2 > 1$):* Appears bounded up to step 30 before exploding:
  #align(center)[
    #table(
      columns: 5,
      align: center,
      [Step $j$], [$20$], [$30$], [$40$], [$50$],
      [$t_j = 0.06 j$], [$1.2$], [$1.8$], [$2.4$], [$3.0$],
      [$max_i |w_i^j|$], [$0.296$], [$0.358$], [$4.75 times 10^3$], [$7.68 times 10^8$],
    )
  ]
]]

\
#section-subheading(3, [Advantages and Limitations of Explicit Methods])


- Advantages: Direct single-line update at each grid point; no linear system solver required; low cost per time step and simple implementation.
- Limitation: FTCS requires $Delta t <= (Delta x)^2 / (2c)$, so halving $Delta x$ requires $8 times$ the total work, motivating unconditionally stable implicit methods.
- Limitation: Violating CFL guarantees instability, but satisfying $nu <= 1$ does not by itself guarantee stability for every scheme.
- Limitation: An unstable run can remain deceptively small for many steps before diverging (Example 2).

#section-emphasis[References]

#[
  #set par(first-line-indent: 0pt)
  Burden, R. L., & Faires, J. D. (2011). _Numerical Analysis_ (9th ed.).

  Heath, M. T. (2018). _Scientific Computing: An Introductory Survey_ (Revised 2nd ed.). SIAM.
]