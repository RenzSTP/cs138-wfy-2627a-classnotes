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
  title: [Fourier Series],  
)


// SECTION SUBHEADER1
#section-subheading("1", "Generalized Fourier Series", target: <toc-a3-1-generalized>)

#h(2em)
Periodic functions are generally represented using a linear combination of sines and cosines. Generalized Fourier series expand these over arbitrary sets of orthogonal functions defined on intervals $[a, b]$ wrt a non-negative weight function $r(x)$.

#section-emphasis[Recall Sturm-Liouville Problem]
Let $L$ be the Sturm–Liouville differential operator defined by $L phi.alt = (p phi.alt')' + q phi.alt$ on $[a, b]$, where $p, p', q, r$ are real and continuous with $p, r > 0$. Rewrite the ODE into Sturm–Liouville form to identify $p(x)$, $q(x)$, and the weight function $r(x)$:

$ L phi.alt_n = (p phi.alt_n ')' + q phi.alt_n = -lambda_n r phi.alt_n, quad a <= x <= b $

Solve the differential equation for the general solution across the three eigenvalue cases ($lambda < 0$, $lambda = 0$, and $lambda > 0$):

$ phi.alt(x) = c_1 y_1(x) + c_2 y_2(x) $

Apply the homogeneous separated boundary conditions ($alpha_i, beta_i in RR$) to eliminate trivial solutions ($phi.alt equiv 0$) and determine the ordered eigenvalues $lambda_0 < lambda_1 < dots.c$ along with their eigenfunctions $phi.alt_n (x)$:

$
  B_1(phi.alt_n) &= alpha_1 phi.alt_n (a) + beta_1 phi.alt_n '(a) = 0, \
  B_2(phi.alt_n) &= alpha_2 phi.alt_n (b) + beta_2 phi.alt_n '(b) = 0,
  quad (alpha_i, beta_i) != (0, 0)
$


#section-emphasis[Orthogonality]
Let $L$ be the Sturm–Liouville differential operator defined by $L phi.alt = (p phi.alt')' + q phi.alt$ on $[a, b]$, where $r(x) > 0$ is a continuous weight function. Consider two eigenfunctions $phi.alt_n (x)$ and $phi.alt_m (x)$ satisfying the Sturm–Liouville eigenvalue equations for corresponding eigenvalues $lambda_n$ and $lambda_m$:

$ L phi.alt_n = -lambda_n r phi.alt_n, quad L phi.alt_m = -lambda_m r phi.alt_m $

Multiply the first equation by $phi.alt_m$, multiply the second by $phi.alt_n$, and subtract them. Applying the product rule collapses the differential operator terms into a single derivative via Lagrange's identity, while substituting the right-hand sides factors out $(lambda_m - lambda_n)$:

$
  phi.alt_m L phi.alt_n - phi.alt_n L phi.alt_m &= [p(phi.alt_m phi.alt_n ' - phi.alt_n phi.alt_m ')]' \
  &= (lambda_m - lambda_n) r phi.alt_m phi.alt_n
$
Integrate both sides over $[a, b]$. Under homogeneous separated or periodic Sturm–Liouville boundary conditions, the boundary evaluation on the right-hand side vanishes to $0$:

$ (lambda_m - lambda_n) integral_a^b r phi.alt_m phi.alt_n thin d x = [p(phi.alt_m phi.alt_n ' - phi.alt_n phi.alt_m ')]_a^b = 0 $

Since the eigenvalues of a regular Sturm–Liouville problem are distinct, $m != n$ guarantees $lambda_m != lambda_n$. Dividing both sides by $(lambda_m - lambda_n)$ forces the integral to zero, proving that distinct eigenfunctions are orthogonal with respect to the weight function $r(x)$:

$ m != n quad ==> quad chevron.l phi.alt_m, phi.alt_n chevron.r_r = 0 $

#definition(name: "Orthogonality")[
  A set of non-zero functions ${phi.alt_1, phi.alt_2, ...}$ is said to be orthogonal on $[a, b]$ wrt to $r(x)$ if:
  $ 
  chevron.l phi.alt_m, phi.alt_n chevron.r_r = integral_a^b r(x) phi.alt_m(x) phi.alt_n(x) thin d x = 0 quad "for all" m != n 
  $
]

#section-emphasis[Solving for the Coefficients]
Starting with the series expansion
$ f(x) = sum_(n=0)^oo c_n phi.alt_n (x) $

We pick a fixed target index $m$ and mult8ply both sides with $r(x)$ and $phi.alt_m (x)$
$ ==> r(x) f(x) phi.alt_m (x) = sum_(n=0)^oo c_n r(x) phi.alt_n (x) phi.alt_m (x), quad m = 0, 1, 2, dots.c $

integrate both sides over the interval $[a, b]$
$ ==> integral_a^b r(x) f(x) phi.alt_m (x) thin d x = integral_a^b sum_(n=0)^oo c_n r(x) phi.alt_n (x) phi.alt_m (x) thin d x $
$ ==> integral_a^b r(x) f(x) phi.alt_m (x) thin d x = sum_(n=0)^oo c_n integral_a^b r(x) phi.alt_n (x) phi.alt_m (x) thin d x $

We can then use orthogonality to eliminate every term in the sum except $n = m$
$ ==> integral_a^b r(x) f(x) phi.alt_m (x) thin d x = c_m integral_a^b r(x) phi.alt_m^2 (x) thin d x $
$ ==> chevron.l f, phi.alt_m chevron.r_r = c_m chevron.l phi.alt_m, phi.alt_m chevron.r_r $

Divide both sides by $<phi.alt_m, phi.alt_n>_r$
$ ==> (chevron.l f, phi.alt_m chevron.r_r) / (chevron.l phi.alt_m, phi.alt_m chevron.r_r) = c_m $
$ c_n = (chevron.l f, phi.alt_n chevron.r_r) / (chevron.l phi.alt_n, phi.alt_n chevron.r_r) = (integral_a^b r(x) f(x) phi.alt_n (x) thin d x) / (integral_a^b r(x) phi.alt_n^2 (x) thin d x) $
\ 

#section-emphasis[Generalized Fourier Series Expansion]
We define the formal series expansion of $f(x)$ using $tilde$ to indicate that the series  corresponds to $f(x)$ combined with the coefficient formula $c_n$

$ f(x) tilde sum_(n=0)^oo c_n phi.alt_n (x), quad c_n = (chevron.l f, phi.alt_n chevron.r_r) / (chevron.l phi.alt_n, phi.alt_n chevron.r_r) $

By SL completeness, $S_N(x) = sum_(n=0)^N c_n phi.alt_n x$

$ integral_a^b r f^2 thin d x < oo quad ==> quad lim_(N -> oo) integral_a^b r (f - S_N)^2 thin d x = 0. $

For Fourier sine or cosine series where $f$ is piecewise smooth on the interval $(a, b)$, the partial sums converge at every intertior point $x in (a, b)$ to the average of the limits $f(x^-)$ and $f(x^+)$
$ lim_(N -> oo) S_N (x) = (f(x^-) + f(x^+)) / 2, quad a < x < b. $

This produces the following behaviors:
- When $f$ is continuous, $f(x^-) = f(x^+) = f(x)$ so the series converges to $f(x)$.
- At endpoints $x = a$ and $x = b$, the series converge to the midpoint average with respect to the function's odd, even, or periodic extension across the boundary.
\

#example(number: "1.1")[
  Cauchy-Euler BVP
  $ x^2 y'' + x y' + lambda y = 0, quad y(1) = y(2) = 0 $

  Convert the ODE into Sturm-Liouville form
  $ (x y')' = -lambda 1 / x y, quad p = x, quad q = 0, quad r = 1 / x $

  Let $t = ln x$ to transform the Cauchy-Euler equation into a constant-coefficient ODE
  $ phi.alt_n (x) = sin((n pi ln x) / (ln 2)), quad lambda_n = ((n pi) / (ln 2))^2, quad n >= 1 $

  Compute the weighted norm squared
  $ t = ln x quad ==> quad chevron.l phi.alt_n, phi.alt_n chevron.r_r = integral_0^(ln 2) sin^2((n pi t) / (ln 2)) thin d t = (ln 2) / 2 $

  Substituting them back to the Generalized Fourier coefficient formula, $c_n$, we'll obtain the formula for expanding nay function $f(x)$ on $[1, 2].$
  $ c_n = 2 / (ln 2) integral_1^2 f(x) sin((n pi ln x) / (ln 2)) (d x) / x $
  
]

// SECTION SUBHEADER2
#section-subheading("2", "Fourier Sine Series", target: <toc-a3-1-sine>)
#h(2em) // fix indent for 1st paragraph
When a function $f(x)$ defined on a symmetric interval $[-L, L]$ is *odd* (i.e., $f(-x) = -f(x)$), we can represent it purely as an infinite sum of sine functions, since each basis function $sin((n pi x)/L)$ is itself odd. This representation is known as the *Fourier sine series*.

#definition(name: "Fourier Sine Series on [-L, L]")[
  For an odd, piecewise smooth function $f(x)$ defined on the symmetric interval $[-L, L]$, its *Fourier sine series* is given by
  $ f(x) tilde.op sum_(n=1)^infinity B_n sin((n pi x)/L), $
  where the Fourier sine coefficients $B_n$ are defined as
  $ B_n = 1/L integral_(-L)^L f(x) sin((n pi x)/L) d x = 2/L integral_0^L f(x) sin((n pi x)/L) d x, quad n >= 1. $
]

#section-emphasis[Solving for the Coefficients]
To derive the formula for $B_n$, we use the mutual orthogonality of the sine basis functions. Starting from
$ f(x) = sum_(n=1)^infinity B_n sin((n pi x)/L), $
multiply both sides by $sin((m pi x)/L)$ for an arbitrary positive integer $m in ZZ^+$:
$ f(x) sin((m pi x)/L) = sum_(n=1)^infinity B_n sin((n pi x)/L) sin((m pi x)/L). $

Integrating both sides over $[-L, L]$ and interchanging the integral and summation gives
$ integral_(-L)^L f(x) sin((m pi x)/L) d x = sum_(n=1)^infinity B_n integral_(-L)^L sin((n pi x)/L) sin((m pi x)/L) d x. $

By orthogonality,
$ integral_(-L)^L sin((n pi x)/L) sin((m pi x)/L) d x = cases(
  L & "if" n = m,
  0 & "if" n != m.
) $
Every term in the sum vanishes except when $n = m$, leaving
$ integral_(-L)^L f(x) sin((m pi x)/L) d x = B_m L quad ==> quad B_m = 1/L integral_(-L)^L f(x) sin((m pi x)/L) d x. $
Relabeling $m$ as $n$ yields the coefficient formula. Because both $f(x)$ and $sin((n pi x)/L)$ are odd, their product is even, allowing us to double the integral over $[0, L]$.

#example(number: "1.1")[
  Find the Fourier sine series of $f(x) = x$ on $[-L, L]$.

  Since $f(x) = x$ is odd, its product with $sin((n pi x)/L)$ is even:
  $ B_n = 1/L integral_(-L)^L x sin((n pi x)/L) d x = 2/L integral_0^L x sin((n pi x)/L) d x. $

  Applying integration by parts with $u = x$ and $d v = sin((n pi x)/L) d x$:
  $ B_n &= 2/L [ -(L x)/(n pi) cos((n pi x)/L) + (L^2)/(n^2 pi^2) sin((n pi x)/L) ]_0^L \
        &= 2/L ( -(L^2)/(n pi) cos(n pi) ) = ((-1)^(n+1) 2L)/(n pi), $
  since $cos(n pi) = (-1)^n$ and $sin(n pi) = 0$. Therefore,
  $ x = (2L)/pi sum_(n=1)^infinity ((-1)^(n+1))/n sin((n pi x)/L), quad -L < x < L. $
]

#example(number: "1.2")[
  Compute the Fourier sine coefficients of $f(x) = 1 + x^2$ on $[-L, L]$.

  Here $f(x) = 1 + x^2$ is an *even* function, while $sin((n pi x)/L)$ is *odd*. Their product is therefore odd, and its integral over the symmetric interval $[-L, L]$ vanishes:
  $ B_n = 1/L integral_(-L)^L (1 + x^2) sin((n pi x)/L) d x = 0, quad forall n >= 1. $

  Consequently, there is no sine-only representation of $1 + x^2$ on $[-L, L]$.
]

#section-emphasis[Fourier Sine Series on a "Half" Interval]
Example 1.2 shows that a non-odd function cannot be represented by a sine series on $[-L, L]$. However, if $f(x)$ is only defined on the half-interval $[0, L]$, we can construct its *odd periodic extension* to $[-L, L]$ and expand it in a Fourier sine series.

Because $sin((j pi x)/L) sin((k pi x)/L)$ is an even function, its orthogonality relation on $[0, L]$ is simply half of its value on $[-L, L]$:
$ integral_0^L sin((j pi x)/L) sin((k pi x)/L) d x = cases(
  L/2 & "if" j = k,
  0 & "if" j != k.
) $

Multiplying $f(x) = sum_(n=1)^infinity B_n sin((n pi x)/L)$ by $sin((m pi x)/L)$ and integrating over $[0, L]$ yields
$ integral_0^L f(x) sin((m pi x)/L) d x = B_m L/2 quad ==> quad B_n = 2/L integral_0^L f(x) sin((n pi x)/L) d x. $

#theorem(name: "Half-Range Fourier Sine Series on [0, L]")[
  #v(0.4em) For any piecewise smooth function $f(x)$ defined on $[0, L]$, its half-range Fourier sine series is
  $ f(x) tilde.op sum_(n=1)^infinity B_n sin((n pi x)/L), quad "where" quad B_n = 2/L integral_0^L f(x) sin((n pi x)/L) d x. $
  At interior points $0 < x < L$, the series converges to $(f(x^-) + f(x^+))/2$ (and to $f(x)$ wherever $f$ is continuous); at the endpoints $x = 0$ and $x = L$, the sine series converges to $0$.
]

#example(number: "1.3")[
  Find the Fourier sine series of $f(x) = 1 + x^2$ on $[0, L]$.

  Unlike Example 1.2, we now integrate only over $[0, L]$:
  $ B_n = 2/L integral_0^L (1 + x^2) sin((n pi x)/L) d x. $

  Integrating by parts twice gives
  $ B_n &= 2/(n^3 pi^3) ( (2L^2 - n^2 pi^2 (1 + L^2)) (-1)^n - 2L^2 + n^2 pi^2 ). $

  Thus, on $(0, L)$,
  $ 1 + x^2 tilde.op sum_(n=1)^infinity 2/(n^3 pi^3) ( (2L^2 - n^2 pi^2 (1 + L^2)) (-1)^n - 2L^2 + n^2 pi^2 ) sin((n pi x)/L). $
]

#example(number: "1.4")[
  Find the Fourier sine series on $[0, L]$ of the piecewise function
  $ f(x) = cases(
    L/2 & "if" x in [0, L/2),
    x - L/2 & "if" x in [L/2, L].
  ) $

  Splitting the integral at $x = L/2$:
  $ B_n &= 2/L integral_0^(L/2) L/2 sin((n pi x)/L) d x + 2/L integral_(L/2)^L (x - L/2) sin((n pi x)/L) d x \
        &= L/(n pi) ( 1 + (-1)^(n+1) - cos((n pi)/2) - 2/(n pi) sin((n pi)/2) ). $

  Hence,
  $ f(x) tilde.op L/pi sum_(n=1)^infinity 1/n ( 1 + (-1)^(n+1) - cos((n pi)/2) - 2/(n pi) sin((n pi)/2) ) sin((n pi x)/L). $
]

\

// SECTION SUBHEADER3
#section-subheading("3", "Fourier Cosine Series", target: <toc-a3-1-cosine>)
#h(2em) // fix indent for 1st paragraph
Conversely, an *even* function $f(x)$ on $[-L, L]$ (satisfying $f(-x) = f(x)$) can be represented solely in terms of cosine functions, including the constant mode $n = 0$ since $cos(0) = 1$.

#definition(name: "Fourier Cosine Series")[
  For an even, piecewise smooth function $f(x)$ on $[-L, L]$, its *Fourier cosine series* is
  $ f(x) tilde.op sum_(n=0)^infinity A_n cos((n pi x)/L), $
  where the coefficients are given by
  $ A_n = cases(
    1/(2L) integral_(-L)^L f(x) d x & "if" n = 0,
    1/L integral_(-L)^L f(x) cos((n pi x)/L) d x & "if" n > 0.
  ) $
  For any piecewise smooth function $f(x)$ defined on the half-interval $[0, L]$ (extended evenly to $[-L, L]$), the coefficients become
  $ A_n = cases(
    1/L integral_0^L f(x) d x & "if" n = 0,
    2/L integral_0^L f(x) cos((n pi x)/L) d x & "if" n > 0.
  ) $
]

#h(2em) Notice that the $n = 0$ term carries a different normalizing factor ($1/(2L)$ on $[-L, L]$, or $1/L$ on $[0, L]$) because $integral_(-L)^L cos^2(0) d x = 2L$, whereas $integral_(-L)^L cos^2((n pi x)/L) d x = L$ for all $n >= 1$. Geometrically, $A_0$ is simply the average value of $f(x)$ over the interval.

#example(number: "2.1")[
  Compute the Fourier cosine coefficients of $f(x) = x$ on $[-L, L]$.

  Since $f(x) = x$ is odd and $cos((n pi x)/L)$ is even, both integrands are odd over the symmetric interval $[-L, L]$:
  $ A_0 = 1/(2L) integral_(-L)^L x d x = 0, quad A_n = 1/L integral_(-L)^L x cos((n pi x)/L) d x = 0. $

  Thus $A_0 = A_n = 0$ for all $n >= 1$, confirming that an odd function on $[-L, L]$ has no cosine terms (its full expansion consists only of the sine coefficients $B_n = (2L(-1)^(n+1))/(n pi)$ from Example 1.1).
]

#example(number: "2.2")[
  Find the Fourier cosine series of $f(x) = x$ on the half-interval $[0, L]$.

  Computing $A_0$ and $A_n$ ($n >= 1$) via the half-interval formulas:
  $ A_0 &= 1/L integral_0^L x d x = L/2, \
    A_n &= 2/L integral_0^L x cos((n pi x)/L) d x = (2L)/(n^2 pi^2) ((-1)^n - 1). $

  Therefore, on $[0, L]$,
  $ x = L/2 + (2L)/pi^2 sum_(n=1)^infinity 1/n^2 ((-1)^n - 1) cos((n pi x)/L). $
]

#example(number: "2.3")[
  Find the Fourier cosine series of $f(x) = x^2$ on $[-L, L]$.

  Because $f(x) = x^2$ is even, we can double the integrals over $[0, L]$:
  $ A_0 &= 1/(2L) integral_(-L)^L x^2 d x = 1/L integral_0^L x^2 d x = L^2/3, \
    A_n &= 1/L integral_(-L)^L x^2 cos((n pi x)/L) d x = 2/L integral_0^L x^2 cos((n pi x)/L) d x = (4L^2 (-1)^n)/(n^2 pi^2). $

  Thus,
  $ x^2 = L^2/3 + sum_(n=1)^infinity (4L^2 (-1)^n)/(n^2 pi^2) cos((n pi x)/L). $
]

#example(number: "2.4")[
  Find the Fourier cosine series on $[0, L]$ of the same piecewise function from Example 1.4:
  $ f(x) = cases(
    L/2 & "if" x in [0, L/2),
    x - L/2 & "if" x in [L/2, L].
  ) $

  First, compute the constant term $A_0$:
  $ A_0 = 1/L integral_0^(L/2) L/2 d x + 1/L integral_(L/2)^L (x - L/2) d x = L/4 + L/8 = (3L)/8. $

  Next, for $n >= 1$:
  $ A_n &= 2/L integral_0^(L/2) L/2 cos((n pi x)/L) d x + 2/L integral_(L/2)^L (x - L/2) cos((n pi x)/L) d x \
        &= (2L)/(n^2 pi^2) ( (-1)^n - cos((n pi)/2) + (n pi)/2 sin((n pi)/2) ). $

  Combining these results gives the half-range cosine series:
  $ f(x) tilde.op (3L)/8 + (2L)/pi^2 sum_(n=1)^infinity 1/n^2 ( (-1)^n - cos((n pi)/2) + (n pi)/2 sin((n pi)/2) ) cos((n pi x)/L). $
]

\ 

// SECTION SUBHEADER4
#section-subheading("4", "Full Fourier Series", target: <toc-a3-1-full>)
#h(2em) // fix indent for 1st paragraph
#definition(name: "Fourier Series")[
  A Fourier series of $f(x)$ along the intervals $[-L, L]$:

  We first compute the constant term $A_0$. Since $f(x) = x$ is odd, integrating it on a symmetric interval gives 0
  $ A_0 = 1 / (2 L) integral_(-L)^L x thin d x = 0 $

  We then compute the cosine coefficients $A_n$ for $n > 1$. Since $x$ is odd and $cos((n pi x)/L)$ is even, their product is odd. Therefore, they will integrate to 0.
  $ A_n = 1 / L integral_(-L)^L x cos((n pi x) / L) thin d x = 0 $

  We then compute the sine coefficients. Since both $x$ and $sin((n pi x)/L)$ are even, double the integral over $[0, L]$.
  $ B_n = 1 / L integral_(-L)^L x sin((n pi x) / L) thin d x = 2 / L integral_0^L x sin((n pi x) / L) thin d x = ((-1)^(n+1) 2 L) / (n pi) $

  Substituting them back into the Fourier Series formula, we'll get:
  $ x = (2 L) / pi sum_(n=1)^oo (-1)^(n+1) / n sin((n pi x) / L), quad -L < x < L $
  
  
]

#example(number: "4.1")[
  $f(x) = x, x in [-L, L]$ \
  
  $ f(x) = sum_(n=0)^oo A_n cos((n pi x) / L) + sum_(n=1)^oo B_n sin((n pi x) / L) $
]

#example(number: "4.2")[
  Fourier Series of a Square Wave

  Consider a square wave $f(x)$ defined on the interval $[-pi, pi]$ where $L = pi$
  $ f(x) = cases(-1 & "if" -pi < x < 0, 1 & "if" 0 < x < pi) $

  We first compute the cosine coefficients $A_0$ and $A_n$. Since $f(x)$ is an odd function, and $cos(n x)$ is even, $f(x)cos(n x)$ is odd and their integral = 0
  $ A_0 = 1 / (2 pi) integral_(-pi)^pi f(x) thin d x = 0, quad A_n = 1 / pi integral_(-pi)^pi f(x) cos(n x) thin d x = 0 quad (n >= 1) $

  We then compute the sine coefficients $B_n$. Since both $f(x)$ and $sin(n x)$ are odd, their product is even
  $ B_n = 1 / pi integral_(-pi)^pi f(x) sin(n x) thin d x = 2 / pi integral_0^pi (1) sin(n x) thin d x = 2 / (n pi) (1 - (-1)^n) $

  We separate the cases for $n$
  $ B_n = cases(0 & "if" n "is even", 4 / (n pi) & "if" n "is odd") $
  Substituting back $A_n$ and $B_n$ into the formula, we'll get:
$ f(x) = sum_(k=0)^oo 4 / ((2k + 1) pi) sin((2k + 1) x) = 4 / pi (sin x + (sin 3x) / 3 + (sin 5x) / 5 + dots.c) $]

\

