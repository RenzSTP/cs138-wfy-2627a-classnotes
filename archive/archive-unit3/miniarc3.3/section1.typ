#import "../assets.typ": notes, definition, theorem, algorithm, example, note, solution-box

// #show: notes.with(
//   title: [Eigenvalue Problems],
//   subtitle: [ Arc 2 · Part 1 · Boundary Value Problems],
// )

// #pagebreak()

#let duu = $partial^2 u$

#let duxx = $#duu/(partial x^2)$
#let duyy = $#duu/(partial y^2)$
#let du = $partial u$
#let dy = $partial y$
#let dx = $partial x$
#let dt = $partial t$


#show: notes.with(
  title: [Introduction to Partial Differential Equations (PDEs)],
  subtitle: [ Arc 9 · Part 3 · Partial Differential Equations],
)

== Motivation <toc-a3-3-pde-motivation>
Unlike ODEs (one independent variable), PDEs describe unknowns depending on two or more variables, such as rod temperature $u(x, t)$ or string displacement $u(x, t)$, using partial derivatives.

#definition(name: "Partial Differential Equation")[ An equation that involves partial derivatives with more than one independent variable, relating an unknown function $u(x_1, dots, x_n)$ and its partial derivatives:
$ F(x_1, dots, x_n, u, u_(x_1), dots, u_(x_n), u_(x_1 x_1), u_(x_1 x_2), dots) = 0. $

For example,

$ (partial T)/(partial t) = alpha (partial^2 T)/(partial x^2) $

with solutions usually in the form $u(x, t)$. \
Note that:
+ The *order* is the highest derivative present in the equation. 
+ A PDE is *linear* if $u$ and its derivatives appear only to the first power and are not multiplied together ($cal(L)[u] = f$).
+ A PDE is *homogeneous* if $f = 0$.
]

=== Where Do PDEs Come From?
For density $u(x, t)$ and flux $q(x, t)$ on $[a, b]$, the net inflow equals the rate of change inside:
$ d / (d t) integral_a^b u(x, t) d x = q(a, t) - q(b, t) = -integral_a^b (partial q) / (partial x) d x => (partial u) / (partial t) + (partial q) / (partial x) = 0. $

A *constitutive law* specifies the flux $q$ and closes the equation:
- *Transport* ($q = c u$, carried at speed $c$): $u_t + c u_x = 0$.
- *Diffusion* ($q = -D u_x$, flow down a gradient): $u_t = D u_(x x)$.

Unlike ODEs (that have arbitrary *constants*), PDE solutions involve arbitrary *functions*. Thus, PDEs require *initial* and *boundary conditions* to isolate a specific solution.

\
== Classification of Second-Order Linear PDEs <toc-a3-3-pde-classification>
*Consider the PDE:*

$ A #duxx  + B #du/(#dx #dy) + C #duyy  + f(x, y, u, #du/#dx, #du/#dy) $

#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 10pt,
  align: horizon,
  table.header(
    [*Type*], [*Time*], [*Physical Processes*], [*Steady State*],  [*Condition*],
  ),
  
  // HYPERBOLIC
  [Hyperbolic],
  [Dependent],
  [Conservative (convection)],
  [Not going there],
  [$B^2 - 4A C > 0$],

  // PARABOLIC
  [Parabolic],
  [Dependent],
  [Dissipative (diffusion)],
  [Going there],
  [$B^2 - 4A C = 0$],

  // ELLIPTIC
  [Elliptic],
  [Independent],
  [#align(center)[---]],
  [Yes],
  [$B^2 - 4A C < 0$]
  
)
#note[
  - *Time-dependent* means the system is actively changing over time, hence why you need to consider time $t$. Meanwhile, *time-independent* is the opposite, the system is in its final state, hence your only inputs are  $x$ and $y$.
]

*EXAMPLES*
#set enum(indent: 1em)
1. Hyperbolic (Wave Equation)
$ #duu/#dt^2 = c^2 #duu/#dx^2 $

2. Parabolic (Diffusion Equation)
$ #du/#dt = partial/#dx (D #du/#dx) $

3. Elliptic (Poisson Equation)
$ #duu/#dx^2 + #duu/#dy^2 = rho(x,y) $

= Heat Equation

== Motivation and Physical Intuition <toc-a3-3-heat-motivation>
\
Now, let's consider a thin, uniform, insulated rod of length $L$ whose temperature varies along position $x in [0, L]$ and time $t >= 0$, denoted $u(x, t)$ (or $T(x, t)$). Suppose we heat a narrow section near the middle of the rod to a high temperature while keeping the endpoints fixed at a lower temperature.

- *Curvature drives change:* Heat naturally flows from warmer regions to cooler regions. At a local temperature peak (concave down, $u_(x x) < 0$), heat leaves faster than it enters, so temperature decreases over time ($u_t < 0$). At a local trough (concave up, $u_(x x) > 0$), heat enters faster than it leaves, so temperature increases ($u_t > 0$).
- *Parabolic behavior:* Unlike wave motion that oscillates indefinitely, thermal diffusion is dissipative and smooths sharp gradients toward equilibrium (steady state) as $t$ grows.

#definition(name: "Heat Equation")[
  The one-dimensional heat (diffusion) equation is the second-order linear parabolic partial differential equation
  $ (partial u) / (partial t) = alpha (partial^2 u) / (partial x^2) $
  where $u(x, t)$ is the temperature (or diffusing quantity) at position $x$ and time $t$, and $alpha > 0$ is the thermal diffusivity constant.
]

== Derivation <toc-a3-3-heat-derivation>

To derive the 1D heat equation, consider heat conduction along a uniform cylindrical rod of cross-sectional area $A$, mass density $rho$, specific heat capacity $c_p$, and thermal conductivity $k$. We examine an infinitesimal control volume bounded between $x$ and $x + dx$.

\

=== 1. Fourier's Law of Heat Conduction
Heat flows down temperature gradients, from hotter to cooler regions. The heat flux $q(x, t)$ (heat energy per unit area per unit time) is given by *Fourier's Law*:
$ q(x, t) = -k (partial u) / (partial x) $
The negative sign ensures that heat flows in the direction of decreasing temperature.

\

=== 2. Conservation of Thermal Energy
The rate of heat entering the slice at $x$ is $A q(x, t)$, and the rate of heat leaving at $x + dx$ is $A q(x + dx, t)$.

By conservation of energy over the control volume $[x, x + dx]$ during time step $dt$:
$ "Rate of Heat Storage" = "Rate of Heat Inflow" - "Rate of Heat Outflow" $

The total thermal energy contained in the slice of length $dx$ is $E = rho c_p A dx u(x, t)$. Differentiating with respect to time gives:
$ rho c_p A dx (partial u) / (partial t) = A q(x, t) - A q(x + dx, t) $

Dividing both sides by $A dx$:
$ rho c_p (partial u) / (partial t) = - (q(x + dx, t) - q(x, t)) / (dx) $

\

=== 3. Taking the Limit $dx -> 0$
Taking the limit as $dx -> 0$ yields the spatial derivative of the heat flux:
$ rho c_p (partial u) / (partial t) = - (partial q) / (partial x) $

Substituting Fourier's Law $q = -k u_x$ into this relation (assuming constant $k$):
$ rho c_p (partial u) / (partial t) = - (partial) / (partial x) (-k (partial u) / (partial x)) = k (partial^2 u) / (partial x^2) $

Isolating the temporal derivative yields:
$ (partial u) / (partial t) = (k) / (rho c_p) (partial^2 u) / (partial x^2) $

Defining the thermal diffusivity constant $alpha = (k) / (rho c_p)$ gives the standard 1D Heat Equation:
$ (partial u) / (partial t) = alpha (partial^2 u) / (partial x^2) $

== Worked Example: Cooling Rod with Sine Initial Profile <toc-a3-3-heat-worked-example>

Consider the heat equation on $0 < x < L$, $t > 0$:
$ (partial u) / (partial t) = k (partial^2 u) / (partial x^2) $
subject to the homogeneous Dirichlet boundary conditions $u(0, t) = 0$ and $u(L, t) = 0$, and initial condition $u(x, 0) = 6 sin((pi x) / L)$.

=== Step 1: Separate Variables
Assume a product solution $u(x, t) = X(x) T(t)$. Substituting into the PDE gives:
$ X(x) T'(t) = k X''(x) T(t) $

Dividing by $k X(x) T(t)$ separates spatial and temporal terms:
$ (T'(t)) / (k T(t)) = (X''(x)) / (X(x)) = -lambda $
where $-lambda$ is the separation constant. This yields two ODEs:
1. Spatial BVP: $X''(x) + lambda X(x) = 0$, with $X(0) = X(L) = 0$.
2. Temporal ODE: $T'(t) = -k lambda T(t)$.

\
=== Step 2: Solve the Spatial Eigenvalue Problem
For $lambda > 0$, the general solution to $X'' + lambda X = 0$ is:
$ X(x) = A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x) $

Applying $X(0) = 0$ forces $A = 0$. Applying $X(L) = 0$ gives $B sin(sqrt(lambda) L) = 0$. For nontrivial solutions, $sqrt(lambda) L = n pi$ ($n = 1, 2, 3, ...$), yielding:
$ lambda_n = ((n pi) / L)^2, quad X_n(x) = sin((n pi x) / L) $
\

=== Step 3: Solve in Time and Apply Initial Condition
For each mode $n$, the temporal ODE $T_n'(t) = -k lambda_n T_n(t)$ has solution:
$ T_n(t) = C_n exp(-k ((n pi) / L)^2 t) $

By superposition, $u(x, t) = sum_(n=1)^(oo) C_n sin((n pi x) / L) exp(-k ((n pi) / L)^2 t)$. Evaluating at $t = 0$:
$ u(x, 0) = sum_(n=1)^(oo) C_n sin((n pi x) / L) = 6 sin((pi x) / L) $

Matching coefficients gives $C_1 = 6$ and $C_n = 0$ for all $n >= 2$:
$ u(x, t) = 6 sin((pi x) / L) exp(-k (pi / L)^2 t) $

=== Step 4: Verification
\
- *BCs:* At $x = 0$ and $x = L$, $sin(0) = sin(pi) = 0$, so $u(0, t) = u(L, t) = 0$.
- *IC:* At $t = 0$, $exp(0) = 1$, recovering $u(x, 0) = 6 sin((pi x) / L)$.
- *PDE:* $u_t = -k (pi / L)^2 u$ and $u_(x x) = -(pi / L)^2 u$, satisfying $u_t = k u_(x x)$.

== Examples <toc-a3-3-heat-examples>
#example(number: "1")[
  *Wave Equation.* \
  Solve the PDE $u(x,t) = X(x)T(t)$\
  $ (#duu)/(#dt^2) = c^2 #duxx $
  with initial conditions $u(x, 0) = sin((pi x) / L)$, $u_t(x, 0) = 0$ and boundary conditions $u(0, t) = 0$ and $u(L, t) = 0$. \
  \
  === Step 1. Separate Variables
  Substituting $u(x, t) = X(x)T(t)$ into the PDE:
  $ X(x) T''(t) = c^2 X''(x) T(t) $ 
  \
  Dividing both sides by $c^2 X(x) T(t)$ separates the variables,
  $ (T''(t)) / (c^2 T(t)) = (X''(x)) / (X(x)) = -lambda $
  where $-lambda$ is the separation constant. 
  
  This yields two ODEs:
  1. Spatial BVP: $X''(x) + lambda X(x) = 0$, with $X(0) = X(L) = 0$.
  2. Temporal ODE: $T''(t) + lambda c^2 T(t) = 0$.\
  \
  === Step 2. Solve the Spatial Eigenvalue Problem
  For nontrivial solutions ($lambda > 0$), the general solution to $X'' + lambda X = 0$ is:
  $ X(x) = A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x) $

  Applying $X(0) = 0$: 
  $ X(0) &= A cos(sqrt(lambda) dot 0) + B sin(sqrt(lambda) dot 0)\
  0 &= A cos(0) + B sin(0)\
  A &= 0 $

  Applying $X(L) = 0$:
  $ X(L) &= B sin(sqrt(lambda) dot L)\
    0 &= B sin(sqrt(lambda) dot L) $

  Since we have a nontrivial solution, $B != 0$, so:
  $ 0 &= sin(sqrt(lambda) dot L) \
    sqrt(lambda) L &= n pi $
  
  for $n = 1, 2, 3, dots$. Thus, the eigenvalues and eigenfunctions are:
  $ lambda_n = ((n pi) / L)^2, quad X_n(x) = sin((n pi x) / L) $
  \
  === Step 3. Solve in Time and Apply Initial Conditions
  Substituting $lambda_n$ into the temporal ODE gives $T_n''(t) + ((n pi c) / L)^2 T_n(t) = 0$, which has the general solution
  $ T_n(t) = C_n cos((n pi c t) / L) + D_n sin((n pi c t) / L) $
  By superposition, we have the general solution:
  $ u(x, t) = sum_(n=1)^(oo) [C_n cos((n pi c t) / L) + D_n sin((n pi c t) / L)] sin((n pi x) / L) $
  1. Applying the initial velocity condition $u_t(x, 0) = 0$:
     $ u_t(x, 0) = sum_(n=1)^(oo) D_n ((n pi c) / L) sin((n pi x) / L) = 0 => D_n = 0 "for all" n >= 1 $

  2. Applying the initial displacement condition $u(x, 0) = sin((pi x) / L)$:
     $ u(x, 0) = sum_(n=1)^(oo) C_n sin((n pi x) / L) = sin((pi x) / L) $

  Matching coefficients gives $C_1 = 1$ and $C_n = 0$ for all $n >= 2$. Thus, the final solution is:
  #solution-box[ $u(x, t) = cos((pi c t) / L) sin((pi x) / L)$ ]
]

#example(number:"2")[
  *Laplace Equation in Rectangular Coordinates* \
  Solve the PDE
  $ #duxx + #duyy = 0 $
  with boundary conditions $u(0, y) = 0$, $u(L, y) = 0$, $u(x, 0) = 0$, and $u(x, H) = sin((pi x) / L)$ \
  \
  === Step 1. Separate Variables
  Assume a product solution $u(x, y) = X(x) Y(y)$. Substituting into Laplace's equation gives us:
  $ X''(x) Y(y) + X(x) Y''(y) = 0 $
  \
  Dividing by $X(x)Y(y)$, we get:
  $ (X''(x)) / (X(x)) = -(Y''(y)) / (Y(y)) = -lambda $
  \
  Since the homogeneous boundary conditions are along $x = 0$ and $x = L$, we assign $-lambda$ to the $x$ equation to form a standard Sturm-Liouville eigenvalue problem:
  1. $X''(x) + lambda X(x) = 0$, with $X(0) = X(L) = 0$
  2. $Y''(y) - lambda Y(y) = 0$, with $Y(0) = 0$ \
  \
  === Step 2. Solve the Spatial Eigenvalue Problem in $x$
  With $X(0) = 0$ and $X(L) = 0$, nontrivial solutions occur for $lambda > 0$:
  $ X(x) = A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x) $
  
  Applying $X(0) = 0$:
  $ X(0) &= A cos(sqrt(lambda) dot 0) + B sin(sqrt(lambda) dot 0)\
    0 &= A cos(0) + B sin(0)\
    A &= 0 $

  Applying $X(L) = 0$:
  $ X(L) &= B sin(sqrt(lambda) dot L)\
    0 &= B sin(sqrt(lambda) dot L) $

  Since we have a nontrivial solution, $B != 0$, so:
  $ 0 &= sin(sqrt(lambda) dot L) \
    sqrt(lambda) L &= n pi $
  
  for $n = 1, 2, 3, dots$.

  Thus, the eigenvalues and eigenfunctions are:
  $ lambda_n = ((n pi) / L)^2, quad X_n(x) = sin((n pi x) / L) $
  \

  === Step 3. Solve the ODE in $y$ and Apply Remaining BCs
  For each $lambda_n$, the $y$-equation becomes $Y_n''(y) - ((n pi) / L)^2 Y_n(y) = 0$, whose general solution in hyperbolic form is:
  $ Y_n(y) = C_n cosh((n pi y) / L) + D_n sinh((n pi y) / L) $

  Applying the bottom boundary condition $Y_n(0) = 0$:
  $ Y_n(0) = C_n (1) + D_n (0) = 0 => C_n = 0 $

  By superposition, the solution satisfying the three homogeneous boundary conditions is:
  $ u(x, y) = sum_(n=1)^(oo) D_n sinh((n pi y) / L) sin((n pi x) / L) $

  Applying the non-homogeneous top boundary condition $u(x, H) = sin((pi x) / L)$:
  $ u(x, H) = sum_(n=1)^(oo) D_n sinh((n pi H) / L) sin((n pi x) / L) = sin((pi x) / L) $

  Matching coefficients gives $D_n = 0$ for all $n >= 2$, and for $n = 1$:
  $ D_1 sinh((pi H) / L) = 1 => D_1 = 1 / (sinh((pi H) / L)) $

  Substituting $D_1$ back into the series yields the final analytical solution:
  #solution-box[$u(x, y) = (sinh((pi y) / L)) / (sinh((pi H) / L)) sin((pi x) / L)$]
]

== References
- CS138 Notes
- Burden & Faires. Numerical Analysis.