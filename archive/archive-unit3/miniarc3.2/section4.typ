// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true, first-line-indent: 2.0em)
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
  title: [Section 4: Step-by-Step Procedure for Constructing a Generalized Fourier Series],
)

// INTRODUCTION
#h(2em)
Given a piecewise smooth function $f(x)$ on an interval
$[a, b]$ and a Sturm-Liouville system, we can construct
the generalized Fourier series of $f(x)$ using the
corresponding eigenfunctions.

The following procedure applies the properties and
coefficient formula discussed in Sections 2 and 3,
respectively.



// STEP 1
#section-subheading("1", "Identify the Sturm-Liouville System")

Recall from Section 2 that a differential equation in
Sturm-Liouville form is written as

$ (p y')' + q y = lambda r y, quad a <= x <= b. $

Identify the following from the given problem:

- The interval $[a, b]$;
- The coefficient functions $p(x)$ and $q(x)$;
- The weight function $r(x)$; and
- The prescribed homogeneous boundary conditions.

If the differential equation is not yet in
Sturm-Liouville form, use the procedure discussed
in Section 2 to obtain its Sturm-Liouville form.

// STEP 2
#section-subheading("2", "Determine the Eigenvalues and Eigenfunctions", target: <toc-a3-2-eigenvalues>)
#h(1em)

Solve the differential equation subject to the given
boundary conditions to obtain the eigenvalues
$lambda_n$ and their corresponding eigenfunctions
$y_n(x)$.

Recall from the Sturm-Liouville Theorem that the
eigenfunctions form an orthogonal family under the
weighted inner product.

#note[
  The eigenfunctions do not need to be normalized,
  since we will be using the coefficient formula
  derived in Section 3 for orthogonal eigenfunctions.
]

// STEP 3
#section-subheading("3", "Compute the Weighted Inner Products", target: <toc-a3-2-inner-products>)
#h(2em)

Recall that the weighted inner product is defined as

$ chevron.l u, v chevron.r_r
  = integral_a^b u(x) v(x) r(x) d x. $

For each eigenfunction $y_n(x)$, compute the weighted
inner product of $f(x)$ and $y_n(x)$:

$ chevron.l f, y_n chevron.r_r
  = integral_a^b f(x) y_n(x) r(x) d x. $

Similarly, compute the weighted inner product of
$y_n(x)$ with itself:

$ chevron.l y_n, y_n chevron.r_r
  = integral_a^b y_n^2(x) r(x) d x. $

// STEP 4
#section-subheading("4", "Compute the Generalized Fourier Coefficients", target: <toc-a3-2-fourier-coefficients>)
#h(2em)

Using the weighted inner products obtained in the
previous step, apply the generalized Fourier
coefficient formula derived in Section 3:

$ c_n =
  (chevron.l f, y_n chevron.r_r) /
  (chevron.l y_n, y_n chevron.r_r). $

Equivalently,

$ c_n =
  (integral_a^b f(x) y_n(x) r(x) d x) /
  (integral_a^b y_n^2(x) r(x) d x). $

// STEP 5
#section-subheading("5", "Construct the Generalized Fourier Series", target: <toc-a3-2-construction>)
#h(2em)

Substitute the generalized Fourier coefficients
$c_n$ and their corresponding eigenfunctions
$y_n(x)$ into the generalized Fourier series:

$ f(x) tilde sum_n c_n y_n(x). $

The starting index of the summation depends on
the indexing of the eigenfunctions obtained in Step 2.

#note[
  For a system whose eigenfunctions are indexed
  starting at $n = 0$, the corresponding term
  $c_0 y_0(x)$ must also be included. Furthermore, convergence to $f(x)$ at the endpoints
  of the interval is not generally guaranteed.
]


#show: notes.with(
  target: <toc-a3-2-worked-series>,
  title: [Section 5: Worked Example: Generalized Fourier Series],
)

#h(2em)
// WORKED EXAMPLE
#example[
  Construct the generalized Fourier series of $f(x) = 1$ on $[1, e]$ using the Sturm-Liouville problem
  $ x^2 y'' + x y' + lambda y = 0, quad 1 <= x <= e, quad y(1) = 0, quad y(e) = 0. $

  *Step 1 (Identify the Sturm-Liouville System):* \
  Based on Section 2, we first need to rewrite our ODE so it matches the standard Sturm-Liouville form:
  $ (p y')' + q y = lambda r y, quad a <= x <= b. $
  Right now, the derivative of $x^2$ (which is $2x$) does not match the $x$ in front of $y'$, so we cannot collapse it into a product rule yet. To fix this, we divide the equation by $x^2$ to get $y'' + (1/x)y' + (lambda/x^2)y = 0$, which gives an integrating factor of $e^(integral (1/x) d x) = e^(ln x) = x$. Multiplying through by $x$ collapses the first two terms into $(x y')'$:
  $ x y'' + y' + (lambda/x) y = 0 quad ==> quad (x y')' = -lambda (1/x) y. $
  Since our target form has a positive $+lambda r y$ on the right-hand side (and we want $r(x) > 0$), we multiply both sides by $-1$ (meaning our overall multiplier from the original ODE was $-1/x$):
  $ (-x y')' + 0 dot y = lambda (1/x) y. $
  Comparing this piece-by-piece with the standard form, we get:
  - *Interval:* $[a, b] = [1, e]$
  - *Coefficient functions:* $p(x) = -x$ and $q(x) = 0$
  - *Weight function:* $r(x) = 1/x$
  - *Boundary conditions:* $y(1) = 0$ and $y(e) = 0$

  \

  *Step 2 (Determine the Eigenvalues and Eigenfunctions):* \
  Notice that $x^2 y'' + x y' + lambda y = 0$ is a Cauchy-Euler equation, so we try a solution of the form $y = x^m$. Plugging this in gives the characteristic equation:
  $ m(m - 1) + m + lambda = 0 quad ==> quad m^2 + lambda = 0. $
  Next, we test the three possible cases for $lambda$ to see which ones give non-zero solutions:
  - *Case 1 ($lambda = 0$):* \
  
  Here $m^2 = 0$, so $y(x) = A + B ln x$. Applying $y(1) = 0$ forces $A = 0$, and $y(e) = B ln(e) = B = 0$, which leaves only the trivial solution $y equiv 0$.
  \
  
  - *Case 2 ($lambda < 0$):* \
  
  Let $lambda = -mu^2$ with $mu > 0$, so $m = plus.minus mu$ and $y(x) = A x^mu + B x^(-mu)$. Applying $y(1) = 0$ gives $B = -A$, and $y(e) = A(e^mu - e^(-mu)) = 0$ forces $A = 0$, again giving $y equiv 0$.\
  
  - *Case 3 ($lambda > 0$):* \
  
  Let $lambda = mu^2$ with $mu > 0$, so $m = plus.minus i mu$. Based on Euler's formula, the general solution is:
    $ y(x) = A cos(mu ln x) + B sin(mu ln x). $
    Applying the first boundary condition $y(1) = A cos(0) + B sin(0) = 0$ immediately forces $A = 0$. 
    
    Applying the second condition $y(e) = B sin(mu ln e) = B sin(mu) = 0$ gives non-trivial solutions ($B != 0$) only when $sin(mu) = 0$, meaning $mu_n = n pi$ for $n = 1, 2, 3, dots$.

  So our eigenvalues and corresponding unnormalized eigenfunctions (starting at $n = 1$) are:
  $ lambda_n = n^2 pi^2, quad y_n(x) = sin(n pi ln x), quad n = 1, 2, 3, dots $

  \

  *Step 3 (Compute the Weighted Inner Products):* \
  Now we plug $f(x) = 1$, $y_n(x) = sin(n pi ln x)$, and our weight $r(x) = 1/x$ into the weighted inner product integrals on $[1, e]$. To make both integrals clean, let $t = ln x$ so that $d t = (1/x) d x$. DON'T FORGET TO SHIFT LIMITS ALSO: when $x = 1$, $t = ln(1) = 0$, and when $x = e$, $t = ln(e) = 1$.

  First, for the numerator inner product $chevron.l f, y_n chevron.r_r$:
  $ chevron.l f, y_n chevron.r_r
    &= integral_1^e (1) sin(n pi ln x) (1/x) d x \
    &= integral_0^1 sin(n pi t) d t
     = [- (cos(n pi t)) / (n pi)]_0^1
     = (1 - cos(n pi)) / (n pi)
     = (1 - (-1)^n) / (n pi). $

  Next, for the self-overlap denominator $chevron.l y_n, y_n chevron.r_r$, we use the half-angle identity $sin^2(theta) = (1 - cos(2 theta)) / 2$:
  $ chevron.l y_n, y_n chevron.r_r
    &= integral_1^e sin^2(n pi ln x) (1/x) d x \
    &= integral_0^1 sin^2(n pi t) d t
     = integral_0^1 (1 - cos(2 n pi t)) / 2 d t
     = [t/2 - (sin(2 n pi t)) / (4 n pi)]_0^1
     = 1/2. $

  \

  *Step 4 (Compute the Generalized Fourier Coefficients):* \
  Based on the coefficient formula from Section 3, we divide our two weighted inner products to isolate $c_n$:
  $ c_n = (chevron.l f, y_n chevron.r_r) / (chevron.l y_n, y_n chevron.r_r)
        = ((1 - (-1)^n) / (n pi)) / (1/2)
        = (2(1 - (-1)^n)) / (n pi), quad n = 1, 2, 3, dots $

  \

  *Step 5 (Construct the Generalized Fourier Series):* \
  Finally, we substitute $c_n$ and $y_n(x)$ back into the series starting at $n = 1$. Notice that whenever $n$ is even, $1 - (-1)^n = 1 - 1 = 0$, so every even term disappears. Keeping only the odd indices $n = 2k - 1$ (where $1 - (-1)^n = 2$) simplifies our final series to:
  $ 1 tilde sum_(n=1)^infinity (2(1 - (-1)^n)) / (n pi) sin(n pi ln x)
     = 4/pi sum_(k=1)^infinity 1 / (2k - 1) sin((2k - 1) pi ln x). $

    And we're done...
]