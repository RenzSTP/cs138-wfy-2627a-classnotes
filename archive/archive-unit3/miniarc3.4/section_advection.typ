// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true)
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


#let tt = $t t$
#let xx = $x x$
#let pm = $plus.minus$

#show: notes.with(
  title: [Diffusion-Advection Equation],
)

#let th(body) = strong(smallcaps(body))

#section-subheading("1", "Problem", target: <diffusion-advection-problem>)

#h(2em)

The diffusion-advection equation is a second-order linear partial differential
equation (PDE), defined as:
$
(partial u)/(partial t) + a (partial u)/(partial x)
= k (partial^2 u)/(partial x^2)
$
where $a$ is the advection velocity and $k$ is the diffusion coefficient.

We consider the equation on the spatial interval
$0 < x < L$, for $t > 0$,
with initial conditions:
$
u(x, 0) = f(x)
$
and homogeneous Dirichlet boundary conditions (BCs):
$
u(0, t) = 0, " " u(L, t) = 0
$

This problem can be solved by separation of variables.

#note[
#v(0.5em)
Assume that $k > 0$ and $L > 0$, while $a$ is a real constant.
The condition $k > 0$ ensures that the equation has a diffusive term.
]

#section-emphasis[Meaning]

The diffusion-advection equation describes how a quantity changes over
space and time due to two effects: diffusion, which spreads the quantity
from regions of higher concentration to lower concentration, and advection,
which transports the quantity in a preferred direction.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: top,

  [
    Variables and constants:
    #v(-0.3em)
    #set par(justify: false)
    #table(
      columns: (3.5em, 1fr),
      inset: (x: 0.5em, y: 0.5em),
      align: left + horizon,
      table.header(th[Sym.], th[Meaning]),
      [$x$], [Position],
      [$t$], [Time elapsed],
      [$u(x,t)$], [Quantity or concentration],
      [$a$], [Advection velocity],
      [$k$], [Diffusion coefficient ($k > 0$)],
      [$L$], [Length of the spatial interval],
    )
    
    The initial condition specifies:
    #v(-0.3em)
    #table(
      columns: (auto, 1fr),
      inset: (x: 0.75em, y: 0.5em),
      align: left + horizon,
      table.header(th[Symbol], th[Meaning]),
      [$f(x)$], [Initial distribution of the quantity],
    )
  ],

  [
    Partial derivatives:
    #v(-0.3em)
    #set par(justify: false)
    #table(
      columns: (3.5em, 1fr),
      inset: (x: 0.5em, y: 0.5em),
      align: left + horizon,
      table.header(th[Sym.], th[Meaning]),
      [$u_t$], [Rate of change in time],
      [$u_x$], [Spatial rate of change],
      [$u_(x x)$], [Spatial change in gradient],
    )

    
    The boundary conditions specify:
    #v(-0.3em)
    #table(
      columns: (auto, 1fr),
      inset: (x: 0.75em, y: 0.5em),
      align: left + horizon,
      table.header(th[Condition], th[Meaning]),
      [$u(0,t)=0$], [Quantity is zero at the left endpoint],
      [$u(L,t)=0$], [Quantity is zero at the right endpoint],
    )
  ],
)


#pagebreak()
#line(length: 100%)
#section-subheading("2", "Solution", target: <diffusion-advection-solution>)

By separation of variables, assume that the solution is of the form:
$
u(x,t) = X(x) T(t)
$

Rewrite the PDE as:
$
u_t + a u_x = k u_(x x)
$

We first find the partial derivatives. Since $X$ depends only on $x$ and
$T$ depends only on $t$, we have:
$
u_t &= X(x) T'(t)
\ u_x &= X'(x) T(t)
\ u_(x x) &= X''(x) T(t)
$

Substituting these expressions into the PDE gives:
$
X T' + a X' T = k X'' T
$

Divide both sides by $X T$:
$
T'/T + a X'/X = k X''/X
$

Rearranging,
$
T'/T = k X''/X - a X'/X
$

The left-hand side depends only on $t$, while the right-hand side depends
only on $x$. Therefore, both sides must equal a constant. We choose the
separation constant to be $-lambda$:
$
T'/T = k X''/X - a X'/X = -lambda
$

From this equation, we obtain two ordinary differential equations (ODEs).

Multiplying the temporal equation by $T$ gives:
$
T' = -lambda T
$

For the spatial equation, multiply by $X$ and rearrange:
$
k X'' - a X' + lambda X = 0
$

Thus, the two separated ODEs are:
$
T' = -lambda T \
k X'' - a X' + lambda X &= 0
$

#v(2em)

#line(length: 100%)
#section-subheading("2.1", [Temporal ODE ($t$)])
<diffusion-advection-temporal>

The temporal ODE is:
$
T' = -lambda T
$

Separating the variables,
$
(dif T)/T = -lambda dif t
$

Integrating both sides,
$
ln |T| = -lambda t + C
$

Exponentiating and absorbing the multiplicative constant into $C_1$,
$
T(t) = C_1 e^(-lambda t)
$

Therefore, for a given separation constant $lambda$, the temporal solution is:
$
T(t) = C_1 e^(-lambda t)
$

The admissible values of $lambda$ will be determined by solving the spatial
ODE and applying the boundary conditions.

#v(2em)

#line(length: 100%)
#section-subheading("2.2", [Spatial ODE ($x$)])
<diffusion-advection-spatial>

The spatial ODE is:
$
k X'' - a X' + lambda X = 0
$

Recall the boundary conditions:
$
u(0,t) &= X(0)T(t) = 0
\ u(L,t) &= X(L)T(t) = 0
$

For a non-trivial temporal solution, these imply the spatial boundary
conditions:
$
X(0) = 0, "  " X(L) = 0
$

We solve the spatial ODE using the substitution:
$
X(x) = e^(a x/(2k)) Y(x)
$

Differentiating,
$
X' &= e^(a x/(2k)) (Y' + a/(2k) Y)
\ X'' &= e^(a x/(2k)) (Y'' + a/k Y' + a^2/(4k^2)Y)
$

Substitute these derivatives into the spatial ODE:
$
k e^(a x/(2k)) (Y'' + a/k Y' + a^2/(4k^2)Y)
- a e^(a x/(2k)) (Y' + a/(2k)Y)
+ lambda e^(a x/(2k))Y = 0
$

Factor out the nonzero exponential term and simplify:
$
k Y'' + a Y' + a^2/(4k)Y - a Y' - a^2/(2k)Y + lambda Y = 0
$

The $Y'$ terms cancel, leaving:
$
k Y'' + (lambda - a^2/(4k))Y = 0
$

Since the exponential factor is never zero, the boundary conditions become:
$
Y(0) = 0, "  " Y(L) = 0
$

Divide the ODE by $k$:
$
Y'' + (lambda/k - a^2/(4k^2))Y = 0
$

Define
$
mu^2 = lambda/k - a^2/(4k^2)
$
so that the equation becomes:
$
Y'' + mu^2 Y = 0
$

Its general solution is:
$
Y(x) = A cos(mu x) + B sin(mu x)
$

Applying the first boundary condition, $Y(0)=0$:
$
0 = A cos(0) + B sin(0)
\ 0 = A
$

Thus, $A=0$ and:
$
Y(x) = B sin(mu x)
$

Applying the second boundary condition, $Y(L)=0$:
$
0 = B sin(mu L)
$

For a non-trivial solution, $B != 0$, so:
$
sin(mu L) = 0
$

The sine function is zero when its argument is an integer multiple of $pi$:
$
mu L = n pi
$

Because $L > 0$ and the zero mode would give only the trivial solution under
these Dirichlet boundary conditions, we take:
$
mu_n = (n pi)/L, quad n = 1, 2, 3, dots
$

Recall the definition of $mu$:
$
mu_n^2 = lambda_n/k - a^2/(4k^2)
$

Solving for $lambda_n$,
$
lambda_n/k &= (n pi/L)^2 + a^2/(4k^2)
\ lambda_n &= k(n pi/L)^2 + a^2/(4k)
$

Therefore, the eigenvalues are:
$
lambda_n = k(n pi/L)^2 + a^2/(4k),
quad n = 1, 2, 3, dots
$

Since $X(x)=e^(a x/(2k))Y(x)$, the corresponding eigenfunctions are:
$
X_n(x) = e^(a x/(2k)) sin((n pi x)/L)
$

We may choose the arbitrary nonzero multiplicative constant in each
eigenfunction to be $1$.

#pagebreak()
#line(length: 100%)
#section-subheading("2.3", [General solution])
<diffusion-advection-general>

For each positive integer $n$, we have the spatial eigenfunction:
$
X_n(x) = e^(a x/(2k)) sin((n pi x)/L)
$
and the corresponding eigenvalue:
$
lambda_n = k(n pi/L)^2 + a^2/(4k)
$

From the temporal ODE, the corresponding time-dependent factor is:
$
T_n(t) = e^(-lambda_n t)
$

Thus, each separated solution is:
$
u_n(x,t) = X_n(x)T_n(t)
$

Substituting the expressions for $X_n$ and $T_n$,
$
u_n(x,t) =
e^(a x/(2k)) sin((n pi x)/L)
e^(-(k(n pi/L)^2 + a^2/(4k))t)
$

Because the PDE is linear and homogeneous, we can form a general solution
by superposition:
$
u(x,t) =
sum_(n=1)^infinity C_n
e^(a x/(2k)) sin((n pi x)/L)
e^(-(k(n pi/L)^2 + a^2/(4k))t)
$

It remains to determine the coefficients $C_n$ using the initial condition
$u(x,0)=f(x)$.

#section-emphasis[Applying the initial condition: $u(x,0)=f(x)$]

Set $t=0$ in the general solution:
$
f(x) =
sum_(n=1)^infinity C_n e^(a x/(2k)) sin((n pi x)/L)
$

Multiply both sides by $e^(-a x/(2k))$:
$
e^(-a x/(2k)) f(x) =
sum_(n=1)^infinity C_n sin((n pi x)/L)
$

The right-hand side is a Fourier sine series. Therefore, its coefficients
are:
$
C_n =
2/L integral_0^L e^(-a x/(2k)) f(x)
sin((n pi x)/L) dif x
$

#section-emphasis[Final solution]

Substituting the coefficients into the general solution, we obtain:
$
u(x,t) =
sum_(n=1)^infinity C_n
e^(a x/(2k)) sin((n pi x)/L)
e^(-(k(n pi/L)^2 + a^2/(4k))t)
$

where:
$
C_n =
2/L integral_0^L e^(-a x/(2k)) f(x)
sin((n pi x)/L) dif x
$

Thus, the initial distribution $f(x)$ determines the coefficients $C_n$.
Each mode decays exponentially in time, with its decay rate determined by
both the diffusion coefficient $k$ and the advection velocity $a$.

#note[
The derivation above uses homogeneous Dirichlet boundary conditions
$u(0,t)=u(L,t)=0$. Other boundary conditions, such as homogeneous Neumann
conditions, lead to a different spatial eigenvalue problem and are not
covered by this solution.
]

