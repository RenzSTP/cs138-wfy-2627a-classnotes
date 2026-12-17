// 3.5 - Laplace Equation (Analytical solutions via Separation of Variables)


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
      *- Laplace Equation -* // topic subtitle
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Domondon, Geron Warren \
      Esma, Georiza \
      Tibay, John Michael \
      Zabala, Rohan Miguel \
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




#import "../assets.typ": toc-entry

/// END STYLING

// TABLE OF CONTENTS
  #text(size: 16pt, weight: "bold")[
    #align(center)[Contents]
  ]
  #v(0.25em)

  // SECTION 1
  #text(weight: "bold")[I. Introduction to Laplace Equation]
  #toc-entry(<toc-a3-5-overview>)[Overview]
  #toc-entry(<toc-a3-5-laplace-equation>)[Laplace Equation]
  
  #v(0.5em)
  
  // SECTION 1
  #text(weight: "bold")[II. Laplace Equation: Separation of Variables]
  #toc-entry(<toc-a3-5-separation>)[Separation of Variables]
  #toc-entry(<toc-a3-5-rectangle>)[Laplace Equation in a Rectangle]
  #toc-entry(<toc-a3-5-examples>)[Examples]
  
  #v(0.5em)
  // SECTION END
  #text(weight: "bold")[III. Miscellaneous]
  #toc-entry(<toc-a3-5-contributions>)[Contribution Log]
  #toc-entry(<toc-a3-5-references>)[References]

// END TITLE PAGE

#pagebreak()

#set par(justify: true, first-line-indent: 2.0em)

// SECTION HEADER
#show: notes.with(
  title: [Laplace Equation],
)

// SECTION SUBHEADER1

#section-subheading("1", "Overview", target: <toc-a3-5-overview>)
#h(2em) // fix indent for 1st paragraph

The Laplace equation is a homogeneous version of the Poisson Equation. It is commonly used to describe steady-state phenomena, such as heat distribution and electrostatic potential @burden2011.

The Poisson equation is
$
  nabla^2 u = f(x,y)
$

When $f(x, y) = 0$, we obtain the Laplace equation:

$
  nabla^2 u = 0.
$

In two dimensions, the Laplace equation is written as

$
  frac(partial^2 u, partial x^2)
  +
  frac(partial^2 u, partial y^2) = 0
$

A twice continuously differentiable function satisfying the Laplace equation is called a *harmonic function* @orloff2023.

\

// add more stuff here please


// SECTION SUBHEADER2
#section-subheading("2", "Laplace Equation", target: <toc-a3-5-laplace-equation>)
#h(2em) // fix indent for 1st paragraph

The Laplace equation is a second-order linear elliptical partial differential equation. It describes the equilibrium of a quantity within a given region. 

For example, the steady-state temperature distribution in a thin metal plate can be modeled using the Laplace Equation @burden2011.

To solve the equation, boundary conditions are specified along the edges of the region. Two common types are:

- *Dirichlet boundary conditions:* Specify the value of the function along the boundary.

- *Neumann boundary conditions:* Specify the normal derivative of the function along the boundary.

For rectangular domains, the Laplace equation can be solved analytically using separation of variables and Fourier series @trench.

#pagebreak()

// SECTION HEADER
#show: notes.with(
  title: [Laplace Equation: Separation of Variables],
)
\ 
// SECTION SUBHEADER3
#section-subheading("1", "Separation of Variables", target: <toc-a3-5-separation>)
#h(2em) // fix indent for 1st paragraph

The main idea is to separate the PDE into two ODEs and then apply the boundary conditions to construct the general solution.

Given the PDE $u_(x x) + u_(y y) = 0$, we first guess that $u = X(x)Y(y)$ is a product of two single-variable functions.

Taking the partial derivatives, we get

$ u_(x x) = X''(x)Y(y) "and" u_(y y) = X(x)Y''(y). $

Substituting these into the PDE, we obtain

$ X''(x)Y(y) + X(x)Y''(y) = 0. $

Dividing both sides by $X(x)Y(y)$ gives

$ (X''(x))/(X(x)) = -(Y''(y))/(Y(y)). $

We make the observation that the only way a function of $x$ and a function of $y$ are equal to each other is if they both equate to a constant. We call this $-lambda$. This gives us two ODEs: $X'' + lambda X = 0 "and" Y'' - lambda Y = 0.$ We can solve them with the characteristic method, which gives us:


$ X(x) =  A cos(sqrt(lambda)x) + B sin(sqrt(lambda)x) $

and 

$ Y(y) = C cosh(sqrt(lambda)y) + D sinh(sqrt(lambda)y) $

or, equivalently,

$ Y(y) = C e^(sqrt(lambda)y) + D e^(-sqrt(lambda)y). $

where the coefficients $A, B, C, "and" D$ depend on the boundary conditions.


\ \
// SECTION SUBHEADER4
#section-subheading("2", "Laplace Equation in a Rectangle ", target: <toc-a3-5-rectangle>)
#h(2em) // fix indent for 1st paragraph

When solving for the steady state of a quantity in a rectangle, such as $0 <= x <= L$, $0 <= y <= H$, this means that we have four boundary equations of one variable.

$ cases(
  u(x,0) = f_1 (x) &  " if" 0 <= x <= L,
  u(x,L) = f_2 (x) & " if" 0 <= x <= L,
  u(0,y) = f_3 (y) & " if" 0 <= y <= H, 
  u(H,y) = f_4 (y) & " if" 0 <= y <= H,
  u_(x x) + u_(y y) = 0 & " if" 0 <= x <= L", " 0 <= y <= H
)
$<4rect>
along with the Laplace equation.

We can solve this by solving 4 separate BVPs: for each BVP, set 3 of the functions $f_i$ as 0. Since the Laplace Equation is linear and homogeneous, we can then add these 4 separate solutions to get a solution for @4rect. Here is a nice illustration taken from Paul's Online Notes.

#image("images/laplaceRect4Boundaries.png", width: 80%, )

We assume the solution is in the form $u(x, y) = X(x) Y(y)$ and solve this using separation of variables.

For the boundary functions, we create 4 BVP problems as below. We solve the solution $u_i (x, y)$ for each by separation of variables.

#table(
  columns: 2,
  stroke: none,
  [
    $ cases(
  u(x,0) = f_1 (x) &  " if" 0 <= x <= L,
  u(x,L) = 0 & " if" 0 <= x <= L,
  u(0,y) = 0 & " if" 0 <= y <= H, 
  u(H,y) = 0 & " if" 0 <= y <= H,
)
$
  ], [
    $ cases(
  u(x,0) = 0 &  " if" 0 <= x <= L,
  u(x,L) = f_2 (x) & " if" 0 <= x <= L,
  u(0,y) = 0 & " if" 0 <= y <= H, 
  u(H,y) = 0 & " if" 0 <= y <= H,
)
$
  ], [
    $ cases(
  u(x,0) = 0 &  " if" 0 <= x <= L,
  u(x,L) = 0 & " if" 0 <= x <= L,
  u(0,y) = f_3 (y) & " if" 0 <= y <= H, 
  u(H,y) = 0 & " if" 0 <= y <= H,
)
$
  ], [
    $ cases(
  u(x,0) = 0 &  " if" 0 <= x <= L,
  u(x,L) = 0 & " if" 0 <= x <= L,
  u(0,y) = 0 & " if" 0 <= y <= H, 
  u(H,y) = f_4 (y) & " if" 0 <= y <= H,
)
$
  ]
)

By using superposition, we can get the solution of the Laplace equation by summing the solutions of the above, 
$ u(x, y) = u_1(x, y) + u_2(x, y) + u_3(x, y)+ u_4(x, y) $
Because Laplace equation is linear, the sum of these solutions is also a valid solution.

\ \
// SECTION SUBHEADER5
#section-subheading("3", "Examples", target: <toc-a3-5-examples>)
#h(2em) // fix indent for 1st paragraph

#example(number: 1)[

  Solve the PDE
  $
    (partial^2 u)/(partial x^2)
    + (partial^2 u) / (partial y^2) = 0
  $

  with boundary conditions

  $
    u(0, y) = 0, u(L, y) = 0, u(x, 0) = 0, u(x, H) = sin((pi x)/L)
  $

  Solution.

  First, we factor the PDE such that

  $
    u(x, y) = X(x)Y(y) // goal
  $

  Starting from the given equation,
  $
        (partial^2 u)/(partial x^2)
    + (partial^2 u) / (partial y^2) = 0
    \
    => X''Y + Y''X = 0 \
    X''Y = -Y''X \
    X''/X = -Y''/Y = - lambda

    
  $

  Now, solve both eigenvalue BVPs. Let us start with $X$.

  $
    X''/X = -lambda, X(0) = 0, X(L) = 0
  $

  Note that the BCs above were derived from those in the given.

  $
    => X'' = -lambda X \

    X'' + lambda X = 0 \
    => m^2 + lambda = 0
     \
     m = +sqrt(-lambda), -sqrt(-lambda)
  $

Case $lambda > 0$:
  
  $
    m = plus.minus sqrt(lambda) i \
    X = A cos (sqrt(lambda ) x) + B sin (sqrt(lambda ) x) \
    X(0) = A cos(0) + B sin(0) = 0 \
    = A = 0 \
    X = B sin(sqrt(lambda) x) \
    X(L) = B sin (sqrt(lambda) L) = 0\

  $

To obtain a non-trivial solution, take $B != 0$

  $
    => sin(sqrt(lambda) L) = 0 \
    => sqrt(lambda) L = n pi \
    => lambda = ((n pi) / L)^2 \
    => X = B sin((n pi x)/L)
  $

Case $lambda < 0$:

  $
    X = A e^(sqrt(-lambda) x) + B e^(-sqrt(-lambda) x) \
    X(0) = A + B = 0 \
    => A = -B \
    X = A(e^(sqrt(-lambda) x) - e^(-sqrt(-lambda) x))
  $
  
For a non-trivial solution, set $A != 0$

  $
    => e^(sqrt(-lambda) x) - e^(-sqrt(-lambda) x) = 0 \
    e^(sqrt(-lambda) x) = e^(-sqrt(-lambda) x) \
    sqrt(-lambda) x = -sqrt(-lambda) x \
    sqrt(-lambda) = -sqrt(-lambda) \
    sqrt(-lambda) sqrt(-lambda) = -sqrt(-lambda) sqrt(-lambda) \
    - lambda = -(-lambda) = lambda \
    lambda = 0   
  $

This result violates our assumption that $lambda < 0$, so this case contributes no valid eigenfunction.

Case $lambda = 0$:

  $
    X''+ lambda X = 0 \
    => X'' = 0 
     \
     X' = C \
     X = C x + D \
     X(0) = D = 0 \
     X(L) = C L  = 0 => C  = 0 \
     
  $
After applying the boundary conditions no nontrivial solutions exist, so $0$ is not an eigenvalue.

Now we consider $Y(y)$. The second BC of $Y$ depends on $x$, which means that $Y(H)$ will not impose any condition on $lambda$. This means that there is at most one condition that is imposed on a second-order ODE, so no eigenvalue problem arises.

This means that we can take $lambda = ((n pi)/L)^2$. Plugging this into Y, we get:

$
  Y'' - ((n pi)/L)^2 Y = 0 \
  => m^2 - ((n pi)/L)^2 = 0 \
  m = plus.minus (n pi)/L \
  => Y = A e^(((n pi)/L)y) + B e^(-((n pi)/L)y) \
  Y(0) = A + B = 0 => A = -B \
  => Y = A e^(((n pi)/L)y) - A e^(-((n pi)/L)y) \
  Y = A (e^(((n pi)/L)y) - e^(-((n pi)/L)y)) \
  = 2A sinh((n pi y)/L)
  
$
Now, we superpose $X$ and $Y$ to obtain the general solution:

$
  u(x, y) = sum_(n=1)^(infinity) B_n sin ((n pi x)/L) sinh ((n pi y)/L)
$
Note that the constants were absorbed by $B_n$. Imposing $u(x. H) = sin((pi x)/L)$, 

$
   sum_(n=1)^(infinity) 
  B_n sin ((n pi x)/L) sinh ((n pi H)/L)
  = sin((pi x)/L) \
$
Solving this, we get
$
  u(x, y) = (sinh((pi y)/L) /sinh((pi H)/L))
  
  sin ((pi x)/L)
$

]

#example(number: 2)[
  Solve the Laplace equation

  $
    frac(partial^2 u, partial x^2)

    +

    frac(partial^2 u, partial y^2) = 0
  $

  on $0 <= x <= 1$ and $0 <= y <= 1$, with boundary conditions
  
  $
    u(0, y) = 0, quad u(1, y) = 0,
  $

  $
    u(x, 0) = x(1 - x), quad u(x, 1) = 0
  $

  Note: This problem is from Trench, Exercise 12.3.1 @trench-exercises

  *Solution.*

  Assume

  $
    u(x, y) = X(x) Y(x)
  $

  Substituting into the PDE,

  $
    X'' Y + X Y'' = 0
  $

  $
    frac(X'', X) = -frac(Y'', Y) = -lambda.
  $

  Thus,

  $
    X'' + lambda X = 0,
    quad Y'' - lambda Y = 0
  $

  From $X(0) = X(1) = 0$, the eigenvalues are

  $
   lambda_n = n^2 pi^2,
  $

  with eigenfunctions 
  
  $
    X_n(x) = sin(n pi x).
  $

  Substituting into the second ODE,

  $
    Y_n'' - n^2 pi^2 Y_n = 0.
  $

  Its general solution is

  $
    Y_n(y) = A_n e^(n pi y) + B_n e^(-n pi y)
  $

  Using $Y_n(1) = 0$, we can write

  $
    Y_n(y) = C_n sinh(n pi (1 - y)).
  $

  Therefore, the general series solution is

  $
    u(x, y) = sum_(n=1)^infinity C_n sinh(n pi (1-y)) sin(n pi x).
  $

  Apply $u(x, 0) = x(1 - x)$:

  $
    x(1-x) = sum_(n=1)^infinity
    C_n sinh(n pi) sin(n pi x)  
  $

  Let $b_n = C_n sinh(n pi)$

  Using the Fourier sine coefficient formula,

  $
    b_n = 2 integral_0^1
    x(1-x) sin(n pi x) dif x
  $

  Expanding,

  $
    b_n = 2 integral_0^1
    (x - x^2) sin(n pi x) dif x
  $

  Applying integration by parts gives 

  $
    b_n = frac(4(1 - (-1)^n), n^3 pi^3).
  $

  For even $n$, $b_n = 0$.

  For odd $n$,

  $
    b_n = frac(8, n^3 pi^3)
  $

  Since $C_n = frac(b_n, sinh(n pi))$,

  $
    C_n = 
    frac(4(1 - (-1)^n), n^3 pi^3 sinh(n pi)).
  $

  Therefore,

  $
    u(x,y) =
    frac(8, pi^3)
    sum_(k=0)^infinity
    frac(
      sinh((2k+1) pi (1-y)) sin((2k + 1) pi x), (2k + 1)^3 sinh((2k+1) pi)
      )
  $
  
]



#pagebreak()

// CONTRIBUTION
#show: notes.with(
  title: [Miscellaneous],
)

#section-subheading("1", "Contribution Log", target: <toc-a3-5-contributions>)

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Contribution*],

  [Domondon, Geron Warren], [Example 1],
  [Esma, Georiza], [Setup, Overview, Laplace Equation in a rectangle],
  [Tibay, John Michael], [Separation of Variables],
  [Zabala, Rohan Miguel], [Section 1: Overview, Section 2: Laplace Equation, Example 2],
)

\


#section-subheading("2", "References", target: <toc-a3-5-references>)

#bibliography("references.bib", style: "apa", title: none, full: true)