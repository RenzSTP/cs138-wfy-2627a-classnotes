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
  title: [Section 3: Generalized Fourier Series],
)

#set math.equation(numbering: none)
// SECTION SUBHEADER1
#section-subheading("1", "Sturm-Liouville Form", target: <toc-a3-2-generalized-form>)

Recall from Section 2 that a differential equation in Sturm-Liouville form is written as

$ (p y')' + q y + lambda r y = 0,
  quad a <= x <= b. $

#h(2em)
Under the assumptions of the Sturm-Liouville theorem, the eigenfunctions of a Sturm-Liouville system form an orthogonal family under the weighted inner product. These eigenfunctions can be used to represent piecewise smooth functions, generalizing the ordinary Fourier series discussed in Mini-Arc 3.1.

#definition(name: "Generalized Fourier Series")[
  A generalized Fourier series is an expansion of a function $f(x)$ in terms of the eigenfunctions $y_n(x)$ of a Sturm-Liouville system:

  $ f(x) tilde sum_(n=0)^infinity c_n y_n(x), $

  where $c_n$ are the generalized Fourier coefficients.
]

#note[
  The eigenfunctions are indexed starting at $n = 0$ for consistency with Section 2. This does not necessarily imply that $lambda_0 = 0$.
]

// SECTION SUBHEADER3
#section-subheading("2", "Piecewise Smoothness Assumptions", target: <toc-a3-2-smoothness>)
#h(2em)

Recall the fourth property of the Sturm-Liouville
theorem presented in Lecture 6 of Arc 2.

#theorem(name: "Sturm-Liouville Theorem 4th Property")[
  #v(0.4em)

  "Any piecewise smooth functions can be represented
  by a generalized Fourier series expansion of the
  eigenfunctions."
]

For the following derivation, we consider a piecewise
smooth function $f(x)$ on the interval $[a, b]$.

#pagebreak()
The following definition is adapted from Definition
11.2.3 of William Trench's _Elementary Differential
Equations with Boundary Value Problems_, accessed
through LibreTexts on November 27, 2026.


#definition(name: "Piecewise Smoothness")[
  A function $f$ is said to be piecewise smooth on
  $[a, b]$ if:

  #enum(
    numbering: "a.",
    [
      $f$ has at most finitely many points of
      discontinuity in $(a, b)$.
    ],
    [
      $f'$ exists and is continuous except possibly
      at finitely many points in $(a, b)$.
    ],
    [
      The finite right-hand limits

      $ f(x_0 +) = lim_(x -> x_0^+) f(x),
        quad
        f'(x_0 +) = lim_(x -> x_0^+) f'(x) $

      exist for $a <= x_0 < b$.
    ],
    [
      The finite left-hand limits

      $ f(x_0 -) = lim_(x -> x_0^-) f(x),
        quad
        f'(x_0 -) = lim_(x -> x_0^-) f'(x) $

      exist for $a < x_0 <= b$.
    ],
  )
]

\

// SECTION SUBHEADER2
#section-subheading("3", "Derivation of Generalized Fourier Coefficients", target: <toc-a3-2-coefficients>)
#h(2em) // fix indent for 1st paragraph

This derivation will be taken from the lecture. Do not confuse this with the material that does not use ORTHONORMAL eigenfunctions.

Note unlike the reference material, the eigenfunctions are not orthonormalized.

The ideas are still similar, and can be seen on Handout given in Uvle (POTW Topic: Generalized Fourier Series)

$f(x) = sum_1^infinity c_n y_n (x)$

Let's try getting a specific $c_n$, specifically $c_m$

So, we multiply both sides by $r(x)$ and $y_m(x)$

$f(x)r(x)(y_m(x)) = sum_1^infinity c_n y_n (x) y_m (x)$ 

Then integrate both sides

$integral_a^b f(x)r(x)(y_m (x)) d x = integral_a^b sum_1^infinity c_n y_n (x) y_m (x) d x$ 

$integral_a^b f(x)r(x)(y_m (x)) d x = sum_1^infinity integral_a^b  c_n y_n (x) y_m (x) d x$ 

Remember by Sturm-Liouville Theorem and the Orthogonality of Eigenfunctions

$chevron.l y_n (x), y_m (x) chevron.r_r = 0$ if $m != n$ and $chevron.l y_m (x), y_m (x) chevron.r _r in RR$

So,

$integral_a^b f(x)r(x)(y_m (x)) d x =  integral_a^b  c_m y_m (x) y_m (x) d x$ 

$integral_a^b f(x)r(x)(y_m (x)) d x =  c_m integral_a^b   y_m (x) y_m (x) d x$ 

$chevron.l f (x), y_m (x) chevron.r_r =  c_m chevron.l y_m (x), y_m (x) chevron.r_r$ 

$c_m = (chevron.l f (x), y_m (x) chevron.r_(r)) / (chevron.l y_m (x), y_m (x) chevron.r_r)$ 



\

// SECTION SUBHEADER2
#section-subheading("4", "Relation to Sin and Cosine Series", target: <toc-a3-2-sine-cosine>)
#h(2em) // fix indent for 1st paragraph

Note the formula for the coefficient:

$c_m = (chevron.l f (x), y_m (x) chevron.r_(r)) / (chevron.l y_m (x), y_m (x) chevron.r_r)$ 

Consider the Sine Series on $[-L, L]$

In the Sine Series this is:

Note the weight function is just 1 because this is the eigenvalue solution of $y'' + lambda y = 0$

Note that in this case $y_m (x) = sin (m pi x / L)$ and $chevron.l y_m (x), y_m (x) chevron.r = L$

$c_m = (chevron.l f (x), y_m (x) chevron.r_(r)) / (chevron.l y_m (x), y_m (x) chevron.r_r)$ 

$c_m = (integral_(-L)^L f (x) y_m (x) d x) / L$

$c_m = (1/L) (integral_(-L)^L f (x) sin ((m pi x) / L) d x)$

Now for the Constant term of Cosine

Note that $y_0 (x) = 1$

$c_m = (chevron.l f (x), 1 chevron.r_(r)) / (chevron.l 1, 1 chevron.r_r)$ 

$c_m = (integral_(-L)^L f (x) d x) / (2L)$

$c_m = (1/(2L)) (integral_(-L)^L f (x) d x)$

Now for the nonconstant terms of Cosine

Note the weight function is just 1 because this is the eigenvalue solution of $y'' + lambda y = 0$

Note that in this case $y_m (x) = cos (m pi x / L)$ and $chevron.l y_m (x), y_m (x) chevron.r = L$

$c_m = (chevron.l f (x), y_m (x) chevron.r_(r)) / (chevron.l y_m (x), y_m (x) chevron.r_r)$ 

$c_m = (integral_(-L)^L f (x) y_m (x) d x) / L$

$c_m = (1/L) (integral_(-L)^L f (x) cos ((m pi x) / L) d x)$

Hence, we have our Cosine and Sine fourier series coefficients.