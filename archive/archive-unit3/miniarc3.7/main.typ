// 3.7 - Implicit Numerical Methods for PDEs


// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true, first-line-indent: 2.0em)
#show title: set align(center)
#show title: set text(size: 48pt)

// Matrix delimiters
#set math.mat(delim: "[")

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")

// IMPORTS
#import "../assets.typ": notes, definition, theorem, algorithm, example, note, section-subheading, section-emphasis, notes-hairline, notes-tint

/// END STYLING PREAMBLE


// TITLE PAGE
#page(numbering: none)[
    // #line(length: 100%)

  // title proper
  #align(center)[
    #v(6em)
    #title[CLASS NOTES]
    #align(center)[
      #set text(size: 20pt) 
      #v(-1em)
      *-Implicit Numerical Methods for PDEs-* // topic subtitle
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Esquilona, Liana Estelle \
      Felix, Raphael Anton \
      Lim, Gabrielle Kyros \
      Tomista, Fatima Shine \
    ]
  /// authors end

  

  // filler content 
    #v(13em)
    
    #align(center)[Presented to  \ *UNIVERSITY OF THE PHILIPPINES\
    DEPARTMENT OF COMPUTER SCIENCE*
    ]
    
    #v(18em)
    #align(center)[
      In partial fulfillment of the course \
      *Elementary Numerical Computing II* \

    ] #v(-0.5em)

    
     #text(size: 10pt)[
       
       #datetime.today().display("[month repr:long] [day], [year]")
     ]
    
  /// end filler content
    // #line(length: 100%)
  ]
]
// END TITLE PAGE

#include "table-of-contents.typ"
#pagebreak(weak: true)

// SECTION HEADER
#show: notes.with(
  title: [Implicit Numerical Methods for PDEs],
)

// SECTION SUBHEADER1

#section-subheading("1", "Overview", target: <toc-a3-7-overview>)
#h(2em) // fix indent for 1st paragraph
Explicit methods are deemed simple to compute, but its stability requires $Delta t <= (Delta x)^2 / (2 c)$. Implicit methods are then used for the heat equation because they allow larger time steps without numerical instability. Halving the spatial grid spacing therefore cuts the maximum stable time step to one-quarter.

The trade-off is that implicit methods require solving a system of linear equations at every time step. They remove the stability restriction which explicit methods have.

\ \
// SECTION SUBHEADER2
#section-subheading("2", "Backward-Time, Centered Space (BTCS) Scheme", target: <toc-a3-7-btcs>)

#section-subheading("2.1", "Problem and notation")

Consider the one-dimensional heat equation
$ u_t=c u_(x x), quad 0<x<1, quad t>0, quad c>0, $
with initial and boundary conditions
$ u(0,x)=f(x), quad u(t,0)=alpha, quad u(t,1)=beta. $
Here $u(t,x)$ is the temperature and $c$ is the constant diffusivity. We assume a sufficiently smooth solution and compatible data at the endpoints.

Use a uniform grid with $n$ interior nodes:
$ h=Delta x=1/(n+1), quad x_i=i h, quad i=0,dots,n+1, $
$ tau=Delta t, quad t_k=k tau, quad u_i^k approx u(t_k,x_i), quad r=(c tau)/h^2. $
The subscript $i$ identifies position and the superscript $k$ identifies the time level.

#section-subheading("2.2", "Derivation of the BTCS scheme")

BTCS uses a backward difference in time and a centered difference in space, both evaluated at $(t_(k+1),x_i)$. All derivatives in the expansions below are evaluated at this point.

Expanding one time step backward gives
$ u(t_k,x_i)=u(t_(k+1),x_i)-tau u_t+tau^2/2 u_(t t)+O(tau^3). $
Rearranging and dividing by $tau$ gives the first-order approximation
$ u_t(t_(k+1),x_i)
  = (u(t_(k+1),x_i)-u(t_k,x_i))/tau+O(tau). $
The difference is called *backward* because it uses the preceding time level relative to the point where the derivative is evaluated.

For the spatial derivative, expand on either side of $x_i$:
$ u(t_(k+1),x_i plus.minus h)
  =u plus.minus h u_x+h^2/2 u_(x x) plus.minus h^3/6 u_(x x x)+O(h^4). $
Adding the two expansions cancels the odd-derivative terms. Subtracting $2u$ and dividing by $h^2$ gives
$ u_(x x)(t_(k+1),x_i)
  = (u(t_(k+1),x_(i-1))-2u(t_(k+1),x_i)+u(t_(k+1),x_(i+1)))/h^2
  +O(h^2). $

Replacing the derivatives in the heat equation by these differences yields
$ (u_i^(k+1)-u_i^k)/tau
  =c (u_(i-1)^(k+1)-2u_i^(k+1)+u_(i+1)^(k+1))/h^2. $
Multiply by $tau$ and use $r=c tau/h^2$:
$ u_i^(k+1)=u_i^k+r(u_(i-1)^(k+1)-2u_i^(k+1)+u_(i+1)^(k+1)). $
Collecting the new-time values on the left gives the *BTCS equation*:
$ -r u_(i-1)^(k+1)+(1+2r)u_i^(k+1)-r u_(i+1)^(k+1)=u_i^k,
  quad i=1,dots,n. $
The neighboring interior values at the new time level are also unknown. We therefore solve the interior equations together, which makes BTCS an *implicit* method.

#section-subheading("2.3", "Boundary conditions and matrix form")

For $n>=2$, substituting $u_0^(k+1)=alpha$ and $u_(n+1)^(k+1)=beta$ into the first and last interior equations gives
$ (1+2r)u_1^(k+1)-r u_2^(k+1)=u_1^k+r alpha, $
$ -r u_(n-1)^(k+1)+(1+2r)u_n^(k+1)=u_n^k+r beta. $
The known boundary terms move to the right-hand side.

Let $bold(u)^k=(u_1^k,dots,u_n^k)^T$. Then
$ B bold(u)^(k+1)=bold(u)^k+bold(b), $
$ B=mat(
  1+2r, -r, 0, dots, 0;
  -r, 1+2r, -r, dots, 0;
  0, dots.down, dots.down, dots.down, 0;
  0, dots, -r, 1+2r, -r;
  0, dots, 0, -r, 1+2r
), quad bold(b)=vec(r alpha,0,dots,0,r beta). $
Equivalently, $B=I-r A$, where $A$ has $-2$ on the diagonal and $1$ on the adjacent off-diagonals. For homogeneous boundary conditions, $bold(b)=bold(0)$.

Starting from $u_i^0=f(x_i)$, we solve this tridiagonal system at each time step. With fixed $c,h,tau$, the matrix stays the same, so its factorization can be reused.
\ \
// SECTION SUBHEADER3
#section-subheading("3", "Crank-Nicolson Scheme", target: <toc-a3-7-crank-nicolson>)
#h(2em) // fix indent for 1st paragraph

#section-subheading("3.1", "Derivation of the BTCS scheme")

Here, consider the problem posed in Section 2.1.

Crank-Nicolson uses a centered difference in time and averaged centered difference in space, both evaluated at the midpoint $(t_(k+frac(1, 2)), x_i)$, where $t_(k+frac(1, 2)) = t_k + frac(tau, 2)$. All derivatives in the expansion below are evaluated at this point.

Expanding half a time step on either side of $t_(frac(k+1, 2))$ gives
$
  u(t_(k+frac(1, 2)) plus.minus frac(tau, 2), x_i) = u plus.minus frac(tau, 2)u_t + frac(tau^2, 8)u_(t t) plus.minus frac(tau^3, 48)u_(t t t) + O(tau^4).
$

Rearrange and dividing by $tau$ gives the second-order approximation
$ 
  u_t (t_(k+frac(1, 2)),x_i)
  = (u(t_(k+1),x_i)-u(t_k,x_i))/tau+O(tau^2).
$

The difference is called *centered* because it uses both the preceding and following time levels relative to the midpoint where the derivative is evaluated.

For the spatial derivative, $u_(x x)$ cannot be evaluated directly on the grid at $t_(k + frac(1,2))$, so expand $u_(x x)$ half a time step on either side of $t_(k + frac(1, 2))$:
$
  u_(x x)(t_(k + frac(1,2)) plus.minus frac(tau, 2), x_i) = u_(x x) plus.minus frac(tau, 2)u_(x x t) + frac(tau^2, 8)u_(x x t t) + O(tau^3).
$

Adding the two expansions cancels the odd-derivative terms, and dividing by $2$ gives
$
  u_(x x)(t_(k + frac(1, 2)), x_i) = frac(1, 2)(u_(x x)(t_k, x_i) + u_(x x)(t_(k+1), x_i)) + O(tau^2).
$

Applying the centered spatial difference from Section 2.2 at both $t_k$ and $t_(k+1)$ gives
$
  u_(x x)(t_(k + frac(1, 2)), x_i) &= frac(1, 2)((u(t_(k),x_(i-1))-2u(t_(k),x_i)+u(t_(k),x_(i+1)))/h^2\ &+ (u(t_(k+1),x_(i-1))-2u(t_(k+1),x_i)+u(t_(k+1),x_(i+1)))/h^2) + O(tau^2 + h^2).
$

Replacing the derivatives in the heat equation by these differences yields
$ 
  (u_i^(k+1)-u_i^k)/tau
  =c/2((u_(i-1)^(k)-2u_i^(k)+u_(i+1)^(k))/h^2 + (u_(i-1)^(k+1)-2u_i^(k+1)+u_(i+1)^(k+1))/h^2).
$

Multiply by $tau$ and use $r = (c tau)/h^2$:
$
  u_i^(k+1)
  = u_i^k + r/2(u_(i-1)^(k)-2u_i^(k)+u_(i+1)^(k)) + r/2(u_(i-1)^(k+1)-2u_i^(k+1)+u_(i+1)^(k+1))
$

Collecting the new-time values on the left and the current-time values on the right gives the *Crank-Nicolson equation*:
$
  -frac(r, 2) u_(i-1)^(k+1)+(1+r)u_i^(k+1)- frac(r, 2)u_(i+1)^(k+1)=frac(r, 2) u_(i-1)^(k)+(1-r)u_i^(k)- frac(r, 2)u_(i+1)^(k), quad i=1,dots,n.
$

Like in BTCS, the neighboring interior values at the time level are also unknown, so we solve the interior equations together as an *implicit* method. Averaging the spatial difference across $t_k$ and $t_(k+1)$ upgrades the time accuracy from $O(tau)$ to $O(tau^2)$.
\ \
#section-subheading("3.2", "Boundary conditions and matrix form")

For $n >= 2$, substituting $u_0^k = u_0^(k+1) = alpha$ and $u_(n+1)^k = u_(n+1)^(k+1) = beta$ into the first and last interior equations gives
$ (1+r)u_1^(k+1)-frac(r, 2)u_2^(k+1)=(1-r)u_1^k+frac(r, 2)u_2^k +r alpha, $
$ -frac(r, 2)u_(n-1)^(k+1)+(1+r)u_n^(k+1)=frac(r, 2)u_(n-1)^k+ (1-r)u_n^k +r beta. $

The known boundary terms from both time levels combine and move to the right-hand side.

Let $bold(u)^k=(u_1^k,dots,u_n^k)^T$. Then
$
  M bold(u)^(k+1) = N bold(u)^k + b,
$
$ M=mat(
  1+r, -r/2, 0, dots, 0;
  -r/2, 1+r, -r/2, dots, 0;
  0, dots.down, dots.down, dots.down, 0;
  0, dots, -r/2, 1+r, -r/2;
  0, dots, 0, -r/2, 1+r
), N = mat(
  1-r, r/2, 0, dots, 0;
  r/2, 1-r, r/2, dots, 0;
  0, dots.down, dots.down, dots.down, 0;
  0, dots, r/2, 1-r, r/2;
  0, dots, 0, r/2, 1-r
), \ bold(b)=vec(r alpha,0,dots.v,0,r beta). $

Equivalently, $M = I - r/2 A$ and $N = I + r/2 A$ where $A$ is the same tridiagonal matrix from Section 2.3 with $-2$ on the diagonal and $1$ on the adjacent off-diagonals. For homogeneous boundary conditions, $bold(b) = 0$.

Starting from $u_i^0 = f(x_i)$, each time step first computes the right-hand side $N bold(u)^k + bold(b)$ and then solves the tridiagonal system for $bold(u)^(k+1)$. With fixed $c$, $h$, $tau$, the matrix $M$ stays the same, so its factorization can be reused.

\ \
#section-subheading("4", [Time-Independent PDEs], target: <toc-a3-7-time-independent>)

A time-independent PDE describes a field $u(x,y)$ that depends only on position, such as the steady temperature on a plate. The slides use the two-dimensional *Helmholtz equation* as a model elliptic boundary-value problem.
$ u_(x x) + u_(y y) + lambda u = f(x,y). $

- *Poisson equation.* Set $lambda = 0$ to obtain $u_(x x) + u_(y y) = f(x,y)$.
- *Laplace equation.* Set $lambda = 0$ and $f = 0$ to obtain $u_(x x) + u_(y y) = 0$.

Here we use *Dirichlet boundary conditions*, which prescribe $u$ along the edges. The goal is to find $u$ at the interior grid points.

#section-emphasis([Grid and Centered Differences])

With $n$ interior points along each axis of the unit square, the spacing is $h = 1/(n+1)$. The grid points are $(x_i,y_j) = (i h,j h)$, with interior indices $i,j = 1, dots, n$ and boundary indices $0$ and $n+1$. Write $u_(i,j) approx u(x_i,y_j)$.

At each interior point, approximate the two second derivatives by centered differences.
$
  u_(x x)(x_i,y_j) &approx (u_(i-1,j) - 2u_(i,j) + u_(i+1,j))/h^2, \
  u_(y y)(x_i,y_j) &approx (u_(i,j-1) - 2u_(i,j) + u_(i,j+1))/h^2.
$
For smooth solutions, each approximation is second-order accurate in $h$.

#let elliptic-cross(title, center-value, north, west, east, south) = [
  #align(center, strong(title))
  #v(3pt)
  #align(center, table(
    columns: (3.3em, 4.5em, 3.3em),
    align: center + horizon,
    inset: (x: 2pt, y: 3pt),
    stroke: (x, y) => if x == 1 or y == 1 { notes-hairline },
    fill: (x, y) => if x == 1 and y == 1 { lightgray } else if x == 1 or y == 1 { notes-tint },
    [], north, [],
    west, center-value, east,
    [], south, [],
  ))
]

#block(breakable: false, width: 100%)[
  #section-emphasis([Five-point stencil])

  The center node and its four nearest neighbors in the horizontal and vertical directions. Each interior equation uses the five values shown below.
  
  Substitute the centered differences into the PDE and multiply by $-h^2$.
  $
    (4-lambda h^2)u_(i,j) -
    (u_(i-1,j) + u_(i+1,j) + u_(i,j-1) + u_(i,j+1)) = -h^2 f(x_i,y_j).
  $

  #grid(
    columns: (1fr, 1fr),
    gutter: 12pt,
    elliptic-cross([Grid values], $u_(i,j)$, $u_(i,j+1)$, $u_(i-1,j)$, $u_(i+1,j)$, $u_(i,j-1)$),
    elliptic-cross([Equation weights], $4-lambda h^2$, $-1$, $-1$, $-1$, $-1$),
  )

  For Laplace’s equation, the center weight is $4$ and the right-hand side is $0$, so the center value is the average of its four neighbors.
]

#section-emphasis([Converting the Stencil to a Linear System])

Write one equation per interior node. In its matrix row, place the center weight on the diagonal and $-1$ in the column for each interior neighbor. Add each prescribed boundary neighbor to the right-hand side because its coefficient on the left is $-1$. The resulting $n^2 times n^2$ system has at most five nonzero entries per row, so it is sparse. Solve it once for all interior values.

\ \

// SECTION SUBHEADER5
#section-subheading("5", "Worked Examples", target: <toc-a3-7-worked-examples>)
#h(2em) // fix indent for 1st paragraph

#let st-colors = (
  k: rgb("#9aa6f0"),
  i: rgb("#1f4fd1"),
  t: rgb("#f2b48c"),
  o: rgb("#4cd964"),
  e: luma(238),
)
#let stgrid(rows) = {
  let ncol = rows.at(0).len()
  let nrow = rows.len()
  let cells = ([],)
  for j in range(ncol) { cells.push(align(center, text(size: 8pt, $x_#j$))) }
  for (r, row) in rows.enumerate() {
    cells.push(align(horizon + right, text(size: 8pt, $t_#(nrow - 1 - r)$)))
    for s in row {
      cells.push(align(center, circle(radius: 7pt, fill: st-colors.at(s), stroke: 0.5pt + luma(150))))
    }
  }
  let legend-item(c, label) = box[#box(width: 7pt, height: 7pt, fill: c) #text(size: 8pt, label)]
  align(center, stack(
    spacing: 6pt,
    grid(columns: ncol + 1, column-gutter: 6pt, row-gutter: 4pt, ..cells),
    [#legend-item(st-colors.k, [known]) #h(6pt) #legend-item(st-colors.i, [input]) #h(6pt) #legend-item(st-colors.t, [unknown / target]) #h(6pt) #legend-item(st-colors.o, [computed output])],
  ))
}

#example(number: "1")[
  *BTCS Stencil on a Space--Time Grid.* #metadata(none) <toc-a3-7-btcs-example>

  *Problem.* The grid below has seven spatial nodes $x_0, dots, x_6$, so $n = 5$ interior nodes and $Delta x = 1\/6$. Row $t_0$ comes from the initial condition $u(0, x) = sin(pi x)$, and the columns $x_0$ and $x_6$ come from the boundary values $alpha = beta = 0$:
  $ (u_1^0, u_2^0, u_3^0, u_4^0, u_5^0) = (0.5, thin 0.86603, thin 1, thin 0.86603, thin 0.5). $
  Using BTCS with $r = 1\/2$, (a) identify which nodes the stencil links when computing $u_2^1$, (b) explain why $u_2^1$ cannot be computed on its own, and (c) compute row $t_1$.

  *Solution.*

  *(a) The stencil at $(x_2, t_1)$.* The BTCS equation for $i = 2$, $k = 0$ is
  $ -r u_1^1 + (1 + 2r) u_2^1 - r u_3^1 = u_2^0. $
  It links *one* known value on row $t_0$ (the input $u_2^0$) to *three* unknown values on row $t_1$ ($u_1^1$, $u_2^1$, $u_3^1$):

  #figure(
    stgrid((
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "t", "t", "t", "e", "e", "k"),
        ("k", "k", "i", "k", "k", "k", "k"),
      )),
    caption: [BTCS at $(x_2, t_1)$: one input on row $t_0$, three unknowns on row $t_1$.],
  )

  *(b) Why one node is not enough.* In FTCS, all three neighbours sit on the *known* row, so $u_2^1$ can be computed directly. In BTCS, the neighbours $u_1^1$ and $u_3^1$ are on the *same unknown row* as $u_2^1$. One equation has three unknowns, so $u_2^1$ cannot be isolated. Writing the BTCS equation at every interior node of row $t_1$ gives five equations in five unknowns:
  $ i = 1: quad (1 + 2r) u_1^1 - r u_2^1 = u_1^0 + r u_0^1 $
  $ i = 2, 3, 4: quad -r u_(i-1)^1 + (1 + 2r) u_i^1 - r u_(i+1)^1 = u_i^0 $
  $ i = 5: quad -r u_4^1 + (1 + 2r) u_5^1 = u_5^0 + r u_6^1 $
  The boundary values $u_0^1 = alpha$ and $u_6^1 = beta$ are known, so they move to the right-hand side. The inputs are now all of row $t_0$ plus the two boundary nodes of row $t_1$, and the targets are the whole interior of row $t_1$:

  #figure(
    stgrid((
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "e", "e", "e", "e", "e", "k"),
        ("i", "t", "t", "t", "t", "t", "i"),
        ("k", "i", "i", "i", "i", "i", "k"),
      )),
    caption: [BTCS from $t_0$ to $t_1$: the whole row is found at once from one $5 times 5$ tridiagonal system.],
  )

  *(c) Computing row $t_1$.* With $r = 1\/2$, $1 + 2r = 2$ and $-r = -1\/2$:
  $ mat(2, -1\/2, 0, 0, 0; -1\/2, 2, -1\/2, 0, 0; 0, -1\/2, 2, -1\/2, 0; 0, 0, -1\/2, 2, -1\/2; 0, 0, 0, -1\/2, 2) mat(u_1^1; u_2^1; u_3^1; u_4^1; u_5^1) = mat(0.5; 0.86603; 1; 0.86603; 0.5). $
  The data are symmetric about $x_3$, so $u_5^1 = u_1^1 = a$, $u_4^1 = u_2^1 = b$, and $u_3^1 = c$. The system reduces to
  $ 2a - 1/2 b = 0.5, quad -1/2 a + 2b - 1/2 c = 0.86603, quad -b + 2c = 1. $
  The first and third equations give $a = 0.25 + 0.25 b$ and $c = 0.5 + 0.5 b$. Substituting into the second:
  $ -0.125 - 0.125 b + 2b - 0.25 - 0.25 b = 0.86603 $
  $ 1.625 b = 1.24103 quad => quad b = 0.76371. $
  Hence $a = 0.44093$ and $c = 0.88185$, and row $t_1$ is complete:
  $ (u_1^1, dots, u_5^1) = (0.44093, thin 0.76371, thin 0.88185, thin 0.76371, thin 0.44093). $

  #figure(
    stgrid((
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "o", "o", "o", "o", "o", "k"),
        ("k", "k", "k", "k", "k", "k", "k"),
      )),
    caption: [After one solve, every interior node on row $t_1$ is computed. Row $t_2$ repeats the process with the same matrix.],
  )
]

#example(number: "2")[
  *Crank--Nicolson Stencil on a Space--Time Grid.* #metadata(none) <toc-a3-7-crank-nicolson-example>

  *Problem.* Use the same grid and row $t_0$ as Example 1: $n = 5$, $alpha = beta = 0$, $r = 1\/2$, and $(u_1^0, dots, u_5^0) = (0.5, thin 0.86603, thin 1, thin 0.86603, thin 0.5)$. Using Crank--Nicolson, (a) identify the nodes linked when computing $u_2^1$, and (b) compute row $t_1$.

  *Solution.*

  *(a) The stencil at $(x_2, t_1)$.* The Crank--Nicolson equation for $i = 2$, $k = 0$ is
  $ -r/2 u_1^1 + (1 + r) u_2^1 - r/2 u_3^1 = r/2 u_1^0 + (1 - r) u_2^0 + r/2 u_3^0. $
  It links *three* known values on row $t_0$ to *three* unknown values on row $t_1$, six nodes in all:

  #figure(
    stgrid((
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "t", "t", "t", "e", "e", "k"),
        ("k", "i", "i", "i", "k", "k", "k"),
      )),
    caption: [Crank--Nicolson at $(x_2, t_1)$: three inputs on row $t_0$, three unknowns on row $t_1$.],
  )

  As with BTCS, the three unknowns share a row, so the whole of row $t_1$ must be solved together. The difference is that every right-hand side now uses three old values instead of one.

  *(b) Computing row $t_1$.* This takes two stages, matching the matrix form $(I - r/2 A) bold(u)^1 = (I + r/2 A) bold(u)^0$, where $A$ is the tridiagonal matrix with $-2$ on the diagonal and $1$ on the off-diagonals.

  _Stage 1: explicit part (right-hand side)._ With $r = 1\/2$, the right-hand side is $d_i = 1/4 u_(i-1)^0 + 1/2 u_i^0 + 1/4 u_(i+1)^0$:
  $ d_1 = 1/4 (0) + 1/2 (0.5) + 1/4 (0.86603) = 0.46651 $
  $ d_2 = 1/4 (0.5) + 1/2 (0.86603) + 1/4 (1) = 0.80801 $
  $ d_3 = 1/4 (0.86603) + 1/2 (1) + 1/4 (0.86603) = 0.93301 $
  By symmetry, $d_4 = d_2$ and $d_5 = d_1$.

  _Stage 2: implicit part (tridiagonal solve)._ With $1 + r = 3\/2$ and $-r\/2 = -1\/4$:
  $ mat(3\/2, -1\/4, 0, 0, 0; -1\/4, 3\/2, -1\/4, 0, 0; 0, -1\/4, 3\/2, -1\/4, 0; 0, 0, -1\/4, 3\/2, -1\/4; 0, 0, 0, -1\/4, 3\/2) mat(u_1^1; u_2^1; u_3^1; u_4^1; u_5^1) = mat(0.46651; 0.80801; 0.93301; 0.80801; 0.46651). $
  By symmetry, set $u_1^1 = u_5^1 = a$, $u_2^1 = u_4^1 = b$, $u_3^1 = c$:
  $ 3/2 a - 1/4 b = 0.46651, quad -1/4 a + 3/2 b - 1/4 c = 0.80801, quad -1/2 b + 3/2 c = 0.93301. $
  The first and third equations give $a = 0.31101 + 0.16667 b$ and $c = 0.62201 + 0.33333 b$. Substituting into the second:
  $ 1.375 b = 1.04126 quad => quad b = 0.75728, quad a = 0.43722, quad c = 0.87444. $

  #figure(
    stgrid((
        ("k", "e", "e", "e", "e", "e", "k"),
        ("k", "e", "e", "e", "e", "e", "k"),
        ("i", "o", "o", "o", "o", "o", "i"),
        ("i", "i", "i", "i", "i", "i", "i"),
      )),
    caption: [Crank--Nicolson from $t_0$ to $t_1$: all of row $t_0$ (including its boundary nodes) and the boundary nodes of row $t_1$ feed the solve.],
  )

  _Comparison with BTCS._ If $c = 1$, then $Delta t = r (Delta x)^2 = 1\/72$, and the true solution at $t_1 = 1\/72$ is $e^(-pi^2 \/ 72) sin(pi x_i) approx 0.87190 sin(pi x_i)$, giving $(0.43595, 0.75509, 0.87190)$ at $x_1, x_2, x_3$. Crank--Nicolson's $(0.43722, 0.75728, 0.87444)$ is about four times closer than BTCS's $(0.44093, 0.76371, 0.88185)$ from Example 1.
]

#block(breakable: false, width: 100%)[
  #example(number: "3")[
  *Laplace Equation on the Unit Square.*

  Note that the stencil for the 5-Point Stencil for this is the figure below:
  
  #let laplace-stencil(size: 60%, background: none) = {
  let ink = rgb("#1b2940")
  let blue = rgb("#123e8a")
  let red = rgb("#a91f34")
  let center-x = 174pt
  let center-y = 187pt
  let step = 57pt

  let segment(start, end) = place(
    top + left,
    line(start: start, end: end, stroke: (paint: blue, thickness: 1.15pt, cap: "round")),
  )

  let label(x, y, value) = place(
    top + left, dx: x, dy: y,
    text(21pt, fill: ink, value),
  )

  let stencil = block(width: 330pt, height: 324pt, fill: background)[
    // Four rows of hollow grid nodes.
    #for row in range(-2, 2) {
      for col in range(-1, 3) {
        place(
          top + left,
          dx: center-x + col * step - 3pt,
          dy: center-y + row * step - 3pt,
          circle(radius: 3pt, stroke: 0.9pt + ink),
        )
      }
    }

    // Each arrow points from the center to one adjacent node.
    #for (dx, dy) in ((-1, 0), (1, 0), (0, -1), (0, 1)) {
      let x = center-x + dx * step
      let y = center-y + dy * step
      let tip = (x, y)
      segment((center-x, center-y), tip)
      segment(tip, (x - 4pt * dx - 3pt * dy, y - 4pt * dy + 3pt * dx))
      segment(tip, (x - 4pt * dx + 3pt * dy, y - 4pt * dy - 3pt * dx))
    }

    #place(top + left, dx: center-x - 10.5pt, dy: center-y - 10.5pt,
      circle(radius: 10.5pt, stroke: 1.8pt + red))

    #label(144pt, 102pt, $u_(i,j+1)$)
    #label(50pt, 175pt, $u_(i-1,j)$)
    #label(238pt, 175pt, $u_(i+1,j)$)
    #label(182pt, 193pt, $u_(i,j)$)
    #label(144pt, 250pt, $u_(i,j-1)$)
  ]
  align(center, scale(size, reflow: true, stencil))
  }

  #laplace-stencil()

    Set $u=1$ along the top edge and $u=0$ along the bottom, left, and right edges. With $n=2$, the spacing is $h=1/3$. The top two interior nodes each have a boundary neighbor of value $1$, so only their equations have nonzero right-hand sides.

    For instance, the equation at $(i,j)=(1,2)$ is $4u_(1,2)-u_(1,1)-u_(2,2)=1$. Ordering the unknowns by rows from the bottom up gives
    $
      mat(
        delim: "[",
        4, -1, -1, 0;
        -1, 4, 0, -1;
        -1, 0, 4, -1;
        0, -1, -1, 4
      )
      mat(delim: "[", u_(1,1); u_(2,1); u_(1,2); u_(2,2))
      =
      mat(delim: "[", 0; 0; 1; 1).
    $

    Solving gives $u_(1,1)=u_(2,1)=1/8$ and $u_(1,2)=u_(2,2)=3/8$.
  ]
]

#pagebreak()

// CONTRIBUTION
#show: notes.with(
  title: [Miscellaneous],
)

#section-subheading("1", "Contribution Log", target: <toc-a3-7-contributions>)

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Contribution*],

  [Esquilona, Liana Estelle], [Overview, Time-Independent PDEs, Worked Examples (Laplace Equation)],
  [Felix, Raphael Anton], [BTCS derivation, boundary treatment, matrix formulation, accuracy, stability, and convergence],
  [Lim, Gabrielle Kyros], [Crank-Nicolson derivation, boundary treatment, matrix formulation],
  [Tomista, Fatima Shine], [Worked Examples (BTCS and CN Stencil Walkthrough)],
)
\

#section-subheading("2", "References", target: <toc-a3-7-references>)
+ Ruaya, J. J., & Villar, J. J. (2026). _10. Partial differential equations_ [Lecture slides]. CS 138: Elementary Numerical Computing II.

+ Burden, R. L., Faires, J. D., & Burden, A. M. _Numerical Analysis_ (10th ed.). Cengage Learning. Section 12.2, backward-difference method
+ Edwards, C. H., Penney, D. E., & Calvis, D. (2023). _Differential Equations and Boundary Value Problems: Computing and Modeling_ (6th ed.). Pearson. Section 9.5, “Heat Conduction and Separation of Variables.”
+ Heath, M. T. (2018). _Scientific Computing: An Introductory Survey_. Section 11.3, Time-Independent Problems
// The BTCS derivation follows the supplied lecture notation. Burden et al.
// confirms its implicit system, unconditional stability, and accuracy orders.
// The longer proofs are explanatory expansions of those results.
