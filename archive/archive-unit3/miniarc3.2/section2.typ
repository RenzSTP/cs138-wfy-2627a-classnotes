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
  title: [Section 2: Sturm-Liouville Prerequisites],
)



// SECTION SUBHEADER1
#section-subheading("1", "Sturm-Liouville Form", target: <toc-a3-2-prerequisites-form>)
#h(2em) // fix indent for 1st paragraph

The Sturm-Liouville form provides useful properties
for the eigenvalues and eigenfunctions of differential
equations. These properties will serve as the foundation
for constructing generalized Fourier series.

#definition(name: "Sturm-Liouville Form")[
  A differential equation written in the form

  $ (p y')' + q y + lambda r y = 0, quad a <= x <= b, $

  is said to be in Sturm-Liouville form, where

  - $p(x)$ and $q(x)$ are coefficient functions;
  - $r(x)$ is the weight function;
  - $lambda$ is the eigenvalue parameter; and
  - $y(x)$ is the unknown function.
]

A Sturm-Liouville eigenvalue problem consists of such a differential equation together with appropriate homogeneous boundary conditions.

\

// SECTION SUBHEADER2
#section-subheading("2", "Achieving Sturm-Liouville Form", target: <toc-a3-2-achieving-form>)
#h(2em) // fix indent for 1st paragraph

Consider the differential equation defined on
$a <= x <= b$:

$ A(x) y'' + B(x) y' + C(x) y + lambda D(x) y = 0. $

Assuming that $A(x) != 0$ throughout the interval,
divide the equation by $A(x)$:

$ y'' + (B(x) / A(x)) y'
  + (C(x) / A(x)) y
  + lambda (D(x) / A(x)) y = 0. $

Let

$ P(x) = B(x) / A(x), quad
  Q(x) = C(x) / A(x), quad
  R(x) = D(x) / A(x). $

The differential equation can then be rewritten as

$ y'' + P(x) y' + Q(x) y + lambda R(x) y = 0. $

Let $mu(x)$ be an integrating factor that transforms
the differential equation into Sturm-Liouville form.

Multiplying the equation by $mu(x)$ gives

$ mu(x) y'' + mu(x) P(x) y'
  + mu(x) Q(x) y + lambda mu(x) R(x) y = 0. $

Recall from the product rule that

$ (mu(x) y')' = mu(x) y'' + mu'(x) y'. $

Thus, to combine the first two terms into a single
derivative, we require

$ mu(x) P(x) = mu'(x). $

Rearranging gives

$ P(x) = mu'(x) / mu(x). $

Separating the variables,

$ P(x) d x = (d mu) / mu(x). $

Integrating both sides,

$ integral P(x) d x = integral (d mu) / mu(x). $

Since the integrating factor can be chosen to be
positive,

$ ln(mu(x)) = integral P(x) d x + C. $

Exponentiating both sides gives

$ mu(x) = K e^(integral P(x) d x), $

where $K = e^C$ is a positive constant. Without loss
of generality, we may take $K = 1$.

Hence, the integrating factor is

$ mu(x) = e^(integral P(x) d x). $

Using this integrating factor, the differential
equation becomes

$ (mu(x) y')' + mu(x) Q(x) y
  + lambda mu(x) R(x) y = 0. $

Comparing this with the standard Sturm-Liouville form,

$ (p y')' + q y + lambda r y = 0, $

we obtain

$ p(x) = mu(x), quad
  q(x) = mu(x) Q(x), quad
  r(x) = mu(x) R(x). $

Therefore, the original differential equation has
been transformed into Sturm-Liouville form.

#note[
  The integrating factor $mu(x)$ and the resulting
  weight function $r(x)$ are not necessarily equal.

  The weight function is given by

  $ r(x) = mu(x) R(x). $
]
// SECTION SUBHEADER3
#section-subheading("3", "Sturm-Liouville Properties", target: <toc-a3-2-form-properties>)

This section focuses on the second and third properties
of the Sturm-Liouville theorem, which are particularly
relevant to generalized Fourier series.

For a regular Sturm-Liouville system, the coefficient
functions must satisfy the appropriate regularity
conditions, with $p(x) > 0$ and $r(x) > 0$ throughout
the interval $[a, b]$. The system must also satisfy
suitable homogeneous separated boundary conditions.

The following properties are taken from Lecture 6
of Arc 2.

#theorem(name: "Sturm-Liouville Theorem 2nd Property")[
  #v(0.4em)

  "Any SL eigenvalue is real (complex eigenvalues only
  yield the trivial case $y_n = 0$). The spectrum
  consists of a countably infinite sequence of distinct
  eigenvalues.

  $ lambda_0 < lambda_1 < ... < lambda_(n - 1) < ...,
    lim_(n -> +infinity) lambda_n = +infinity $
]


#theorem(name: "Sturm-Liouville Theorem 3rd Property")[
  #v(0.4em)

  "The eigenfunctions form an infinite orthogonal
  family under the weighted inner product

  $ chevron.l u, v chevron.r_r
    = integral_a^b u(x) v(x) r(x) d x $
]

where $r(x) > 0$.

The proofs of the theorems above are outside the scope of the class notes, thus we leave them as an exercise to the reader.

In particular, for two eigenfunctions $y_n(x)$ and
$y_m(x)$ corresponding to distinct eigenvalues,

$ chevron.l y_n, y_m chevron.r_r
  = integral_a^b y_n(x) y_m(x) r(x) d x
  = 0, quad n != m. $

This orthogonality property will be used to derive
the generalized Fourier coefficients in Section 3.

The fourth property of the Sturm-Liouville theorem
will also be discussed in Section 3.