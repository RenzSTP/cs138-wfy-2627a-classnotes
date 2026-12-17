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

// SECTION HEADER
#show: notes.with(
  title: [Wave equation], 
)

#let th(body) = strong(smallcaps(body))

// SECTION SUBHEADER1

#section-subheading("1", "Problem", target: <wave-problem>)

#h(2em) // fix indent for 1st paragraph

The wave equation is a second-order linear partial differential
equation (PDE), defined as the following:
$
(partial^2 u) / (partial t^2) = c^2 (partial^2 u) / (partial x^2)
$

with initial conditions (ICs):
$
u(x, 0) &= f(x)
\ u_t (x, 0) &= g(x)
$
and boundary conditions (BCs):
$
u(0, t) &= 0
\ u(L, t) &= 0
$

which can be solved by separation of variables.

#note[
#v(0.5em)
Without loss of generality, assume that $c > 0$, since the
PDE depends only on $c^2$.  
]

#section-emphasis[Meaning]

The wave equation describes the propagation of waves
through a medium over space and time.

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
      [$u(x, t)$], [Displacement from equilibrium],
      [$c$], [Wave speed ($c > 0$)],
      [$L$], [Medium length ($L > 0$)],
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
      [$u_t$], [Instantaneous velocity],
      [$u_(t t)$], [Instantaneous acceleration],
      [$u_x$], [Spatial slope],
      [$u_(x x)$], [Spatial change in slope],
    )
  ],
)

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: top,

  [
    The initial conditions specify:
    #v(-0.3em)
    #table(
      columns: (auto, 1fr),
      inset: (x: 0.75em, y: 0.5em),
      align: left + horizon,

      table.header(th[Symbol], th[Meaning]),
      [$f(x)$], [Initial displacement (shape)],
      [$g(x)$], [Initial velocity],
    )
  ],

  [
    The boundary conditions specify:
    #v(-0.3em)
    #table(
      columns: (auto, 1fr),
      inset: (x: 0.75em, y: 0.5em),
      align: left + horizon,

      table.header(th[Condition], th[Meaning]),
      [$u(0, t) = 0$], [Left endpoint is fixed],
      [$u(L, t) = 0$], [Right endpoint is fixed],
    )
  ],
)
A physical example of this problem is a vibrating
string of length $L$ with both ends fixed.

#pagebreak()
#line(length: 100%)
#section-subheading("2", "Solution", target: <wave-solution>)

By separation of variables, assume the solution is of the
form:
$
u = X(x) T(t)
$

For brevity, we rewrite the PDE:
$
(partial^2 u) / (partial t^2) = c^2 (partial^2 u) / (partial x^2)
quad => quad
u_tt = c^2 u_xx
$

We first find the partial derivatives. It can be shown that:
$
u_tt &= X(x) T''(t)
\ u_xx &= X''(x) T(t)
$

Substituting this into the PDE, we have:
$
X T'' = c^2 X'' T
$

Divide both sides by $c^2 X T$  to get:
$
1/c^2 T''/T = X''/X
$

If the function were separable (that is, $T$ is dependent
only on $t$ and $X$ only on $x$), then both must equal some
constant:
$
1/c^2 T''/T = X''/X = -lambda
$

From the equation above, we obtain two ODEs.

If we multiply the following:
$
1/c^2 T''/T = -lambda
$

by $c^2 T$ on both sides, we get:
$
T'' =- c^2 T lambda
$

Meanwhile, if we multiply the following:
$
X''/X = -lambda
$

by $X$ on both sides, we get:
$
X'' = -lambda X
$

Thus, we have two separated ODEs:
$
T'' &=- c^2 T lambda
\  X'' &= -lambda X
$

#v(2em)

#line(length: 100%)
#section-subheading("2.1", [Spatial ODE ($x$)], target: <wave-spatial>)

The spatial ODE is simpler. We have:
$
X'' = -lambda X
$

Recall the boundary conditions:
$
u(0, t) &= X(0) T(t) &&= 0
\ u(L, t) &= X(L) T(t) &&= 0
$
which thus imply, for a non-trivial solution ($T(t) != 0$), that:
$
X(0) &= 0," " X(L) &= 0
$
as our boundary conditions for the spatial ODE.


We have the auxiliary equation
$
m^2 = -lambda
$
with roots
$
m = pm sqrt(-lambda)
$
and thus we have three cases.

#v(1em)
#line(
  length: 100%,
  stroke: (dash: "dashed", thickness: 0.5pt)
)
#v(-1em)
#section-emphasis[Case 1: $lambda < 0$]

Since $lambda < 0$, $-lambda > 0$ and $m = pm sqrt(-lambda)$
is purely real.

Thus, the solution has the form:
$
X = A e^(sqrt(-lambda) x) + B e^(-sqrt(-lambda) x)
$
which we can rewrite as:
$
X = A sinh(sqrt(-lambda) x) + B cosh(sqrt(-lambda) x)
$

Applying the first boundary condition,
$
X(x) &= A sinh(sqrt(-lambda) x) + B cosh(sqrt(-lambda) x)
\ X(0) &= A sinh(sqrt(-lambda) dot 0) + B cosh(sqrt(-lambda) dot 0)
\ 0 &= A sinh(0) + B cosh(0)
\ 0 &= A dot 0 + B dot 1
\ 0 &= B
$
and thus, $B = 0$.

#pagebreak()
Applying the second boundary condition with $B = 0$,
$
X(x) &= A sinh(sqrt(-lambda) x) + B cosh(sqrt(-lambda) x)
\ X(L) &= A sinh(sqrt(-lambda) dot L) + 0 cosh(sqrt(-lambda) dot L)
\ 0 &= A sinh(sqrt(-lambda) dot L) + 0
\ 0 &= A sinh(sqrt(-lambda) dot L)
$

But recall that $sinh(x) = 0$ _if and only if_ $x = 0$ for
real numbers.

Thus, either $A = 0$ (which leads to a trivial solution),
or $sqrt(-lambda) dot L = 0$.

Assuming $L != 0$ such that the boundary conditions identify
two distinct points, then $sqrt(-lambda) = 0$ which implies
that $lambda = 0$.

But recall that $lambda < 0$ by assumption. Thus, only
trivial solutions exist for this ODE.


#v(1em)
#line(
  length: 100%,
  stroke: (dash: "dashed", thickness: 0.5pt)
)
#v(-1em)
#section-emphasis[Case 2: $lambda = 0$]
The ODE here becomes:
$
X'' &= -lambda X
\ X'' &= 0
$

which clearly has the solution form:
$
X = A x + B
$

Applying the first boundary condition,
$
X(x) &= A x + B
\ X(0) &= A dot 0 + B
\ 0 &= B
$
and thus, $B = 0$.

Applying the second boundary condition with $B = 0$,
$
X(x) &= A x + B
\ X(L) &= A dot L + 0
\ 0 &= A L
$

Thus, either $A = 0$ or $L = 0$.

Assuming $L != 0$ such that the boundary conditions identify
two distinct points, then $A = 0$.

Since $A = 0$ and $B = 0$, we have:
$
X(x) = 0
$

Thus, only the trivial solution exists for this ODE.


#v(1em)
#line(
  length: 100%,
  stroke: (dash: "dashed", thickness: 0.5pt)
)
#v(-1em)
#section-emphasis[Case 3: $lambda > 0$]

Since $lambda > 0$, $-lambda < 0$ and $m = pm sqrt(-lambda)$
is purely imaginary. We can rewrite the roots as:
$
m &= pm sqrt(-lambda)
\ &= pm sqrt(-1 dot lambda)
\ &= pm sqrt(-1) sqrt(lambda)
\ &= pm i sqrt(lambda)
$
which is a complex number with real part $0$ and imaginary
part $sqrt(lambda)$).

Thus, the solution has the form:
$
X &= e^(0 x) [A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x)]
\ &= A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x)
$

Applying the first boundary condition,
$
X(x) &= A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x)
\ X(0) &= A cos(sqrt(lambda) dot 0) + B sin(sqrt(lambda) dot 0)
\ 0 &= A cos(0) + B sin(0)
\ 0 &= A dot 1 + B dot 0
\ 0 &= A
$
and thus, $A = 0$.

Applying the second boundary condition with $A = 0$,
$
X(x) &= A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x)
\ X(L) &= 0 cos(sqrt(lambda) dot L) + B sin(sqrt(lambda) dot L)
\ 0 &= 0 + B sin(sqrt(lambda) dot L)
\ 0 &= B sin(sqrt(lambda) dot L)
$

But recall that $sin(x) = 0$ _if and only if_ $x = n pi$
for some integer $n$.

That is:
$
x = n pi, "  " n = 0, 1, 2, 3, ...
$

Thus, either $B = 0$ (which leads to a trivial solution),
or $sqrt(lambda) dot L = n pi$, with $B$ free.

For $n = 0$, notice that this would imply that $sqrt(lambda) dot L = 0$.

But $L > 0$ by assumption, so that the ODE's boundary
conditions define more than one point.

Thus, $sqrt(lambda) = 0$. But this would imply that $lambda = 0$,
which is not true as $lambda > 0$ by assumption.

Thus, we require that $n$ be a _positive_ integer. We have:
$
sin(sqrt(lambda) dot L) = 0
\ => sqrt(lambda) dot L = n pi, "  " n = 1, 2, 3, ...
$

Solving for $lambda$,
$
sqrt(lambda) dot L &= n pi
\ sqrt(lambda) &= (n pi) / L
\ lambda &= ((n pi) / L)^2
$

Thus, non-trivial solutions exist for this ODE whenever
$lambda$ takes on one of the eigenvalues:
$
lambda_n = ((n pi) / L)^2, quad n = 1, 2, 3, dots
$

Substituting these eigenvalues into the solution form
with $A = 0$,
$
X_n (x) &= B_n sin(sqrt(lambda_n) x)
\ &= B_n sin(sqrt(((n pi) / L)^2) x)
\ &= B_n sin((n pi x) / L)
$
with free $B_n$.

Since any nonzero constant multiple of an eigenfunction is
also an eigenfunction, we may choose $B_n = 1$ for each $n$.

Thus, the corresponding eigenvalues and eigenfunctions are:
$
lambda_n = ((n pi) / L)^2
quad X_n (x) = sin((n pi x) / L),
quad n = 1, 2, 3, dots
$


#pagebreak()
#line(length: 100%)
#section-subheading("2.2", [Temporal ODE ($t$)], target: <wave-temporal>)

Recall the temporal ODE obtained earlier:
$
T'' = -c^2 T lambda
$

From the solution to the spatial ODE, we know that
non-trivial solutions exist only for the eigenvalues:
$
lambda_n = ((n pi) / L)^2,
quad n = 1, 2, 3, dots
$

Thus, we need only solve the temporal ODE for these
values of $lambda$.

Substituting $lambda_n$ into the temporal ODE, we have:
$
T_n'' &= -c^2 T_n lambda_n
\ &= -c^2 T_n ((n pi) / L)^2
\ &= -((c n pi) / L)^2 T_n
$

We have the auxiliary equation:
$
m^2 = -((c n pi) / L)^2
$

Solving for the roots,
$
m &= pm sqrt(-((c n pi) / L)^2)
\ &= pm i ((c n pi) / L)
$

Since $c > 0$, $L > 0$, and $n > 0$, the roots are
purely imaginary, with real part $0$ and imaginary
parts $pm (c n pi) / L$.

Thus, the solution has the form:
$
T_n (t) &= e^(0 t) [A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)]
\ &= A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)
$

where $A_n$ and $B_n$ are arbitrary constants for each $n$,
which we will determine later using the initial conditions.

Thus, for each eigenvalue $lambda_n$, the corresponding
solution to the temporal ODE is:
$
T_n (t) = A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L),
quad n = 1, 2, 3, dots
$

#pagebreak()
#line(length: 100%)
#section-subheading("2.3", [General solution], target: <wave-general>)

Recall that we obtained the following solutions to the
spatial and temporal ODEs, respectively:
$
X_n (x) &= sin((n pi x) / L)
\ T_n (t) &= A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)
$
for $n = 1, 2, 3, dots$.

Since we assumed by separation of variables that
$u = X(x) T(t)$, we have a solution for each $n$:
$
u_n (x, t) &= X_n (x) T_n (t)
\ &= sin((n pi x) / L) [A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)]
$

Since the PDE is linear and homogeneous, by the principle
of superposition, we can construct a general solution by
taking the sum of these individual solutions:
$
u(x, t) &= sum_(n=1)^infinity u_n (x, t)
\ &= sum_(n=1)^infinity sin((n pi x) / L) [A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)]
$

At this point, the solution satisfies the PDE and both
boundary conditions. It remains to determine the constants
$A_n$ and $B_n$ using the initial conditions.

#section-emphasis[First initial condition: $u(x, 0) = f(x)$]

Applying the first initial condition,
$
u(x, t) &= sum_(n=1)^infinity sin((n pi x) / L) [A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)]
\ u(x, 0) &= sum_(n=1)^infinity sin((n pi x) / L) [A_n cos(0) + B_n sin(0)]
\ f(x) &= sum_(n=1)^infinity sin((n pi x) / L) [A_n dot 1 + B_n dot 0]
\ f(x) &= sum_(n=1)^infinity A_n sin((n pi x) / L)
$

Notice that this is precisely the form of a Fourier
sine series of $f(x)$ over the interval $[0, L]$.

#pagebreak()
Recall that the coefficients of a Fourier sine series
over this interval are given by:
$
b_n = 2/L integral_0^L f(x) sin((n pi x) / L) dif x
$

Thus, we can determine $A_n$ as follows:
$
A_n = 2/L integral_0^L f(x) sin((n pi x) / L) dif x
$

#section-emphasis[Second initial condition: $u_t (x, 0) = g(x)$]

To apply the second initial condition, we must first
find the partial derivative of $u$ with respect to $t$.

Recall the general solution:
$
u(x, t) = sum_(n=1)^infinity sin((n pi x) / L) [A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)]
$

Since $sin((n pi x) / L)$ is independent of $t$, we have:
$
u_t (x, t) &= sum_(n=1)^infinity sin((n pi x) / L)
partial/(partial t) [A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)]
\ &= sum_(n=1)^infinity sin((n pi x) / L) [-A_n (c n pi) / L sin((c n pi t) / L) + B_n (c n pi) / L cos((c n pi t) / L)]
\ &= sum_(n=1)^infinity (c n pi) / L sin((n pi x) / L) [-A_n sin((c n pi t) / L) + B_n cos((c n pi t) / L)]
$

Applying the second initial condition,
$
u_t (x, 0) &= sum_(n=1)^infinity (c n pi) / L sin((n pi x) / L) [-A_n sin(0) + B_n cos(0)]
\ g(x) &= sum_(n=1)^infinity (c n pi) / L sin((n pi x) / L) [-A_n dot 0 + B_n dot 1]
\ g(x) &= sum_(n=1)^infinity (c n pi) / L B_n sin((n pi x) / L)
$

Notice that this is again a Fourier sine series, this
time of $g(x)$ over the interval $[0, L]$, with coefficients
$(c n pi) / L B_n$.

Thus, we have:
$
(c n pi) / L B_n = 2/L integral_0^L g(x) sin((n pi x) / L) dif x
$

#pagebreak()
Solving for $B_n$,
$
B_n &= L / (c n pi) dot 2/L integral_0^L g(x) sin((n pi x) / L) dif x
\ &= 2 / (c n pi) integral_0^L g(x) sin((n pi x) / L) dif x
$

#section-emphasis[Final solution]

Having determined the constants $A_n$ and $B_n$ using
the initial conditions, we now have the solution to
the wave equation:
$
u(x, t) = sum_(n=1)^infinity sin((n pi x) / L) [A_n cos((c n pi t) / L) + B_n sin((c n pi t) / L)]
$

where:
$
A_n &= 2/L integral_0^L f(x) sin((n pi x) / L) dif x
\ B_n &= 2 / (c n pi) integral_0^L g(x) sin((n pi x) / L) dif x
$

Thus, the initial displacement $f(x)$ determines the
coefficients $A_n$, while the initial velocity $g(x)$
determines the coefficients $B_n$.