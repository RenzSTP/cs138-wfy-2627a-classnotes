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
  title: [Preliminaries],
)

// SECTION SUBHEADER1

#section-subheading("1", "Even and Odd Functions", target: <toc-a3-1-even-odd>)

#definition(name: "Even function", [$
f(-x)=-f(x)
$])

#definition(name: "Odd function", [$
f(-x)=-f(x)
$])

#section-emphasis[Multiplicative Properties]

When multiplying odd or even functions, we can observe the following properties:

#theorem(name: "Multiplication of Odd and Even functions")[
Multiplying 2 odd or even functions results in an odd function, while multiplying an odd and even function results in an odd function.
]

This can be easily observed by tracking how the negative signs get affected by doing such operations on $f(-x)$.

#section-emphasis[Integral Properties]

Another set of properties that arise from these function categories are those involving integrals with symmetric bounds.

#theorem(name: "Integrals of odd and even functions on symmetric intervals")[For an even function $f(x)$:
$
integral_(-a)^a f(x) d x = 2 integral_(0)^a f(x) d x
$

For an odd function $g(x)$:
$
integral_(-a)^a f(x) d x = 0
$]

#pagebreak()
== Examples

Odd functions:
- Trig functions: $sin(x), csc(x), tan(x), cot(x)$
- Inverse trig functions: $sin^(-1)(x), csc^(-1)(x), tan^(-1)(x)$
- Polynomials: $x, x^3, x^5, ...$
- Odd roots: $root(, x), root(3, x), ...$
- Error function: $"erf"(x)=2/sqrt(pi) integral_0^x e^(-t^2) d t$
- Hyperbolic trig functions: $sinh(x), tanh(x), coth(x), csch(x)$

Even functions:
- Trig functions: $cos(x), sec(x)$
- Hyperbolic trig functions: $cosh(x), sech(x)$
- Polynomials: $x^2, x^4, x^6, ...$
- Usage of absolute value: $f(|x|)$
- An integer indicator function: $floor(x) + floor(-x)$

#pagebreak()
// SECTION SUBHEADER2
#section-subheading("2", "Orthogonal functions", target: <toc-a3-1-orthogonal>)
#h(2em) // fix indent for 1st paragraph

#definition(name: "Orthogonal functions")[Two non-zero functions $f$ and $g$ are orthogonal on the interval $[a, b]$ if 
$
integral_a^b f(x) g(x) d x = 0
$]
Verify that $P(f, g) = integral_a^b f(x)g(x)$ is an inner product in the space of real-valued functions (also called the $L^2$ inner product defined in that space).

#definition(name: "Mutually Orthogonal Functions")[
A set of non-zero functions $F={f_n (x)}$ is mutually orthogonal on the interval $[a, b]$ if for all non-distinct pairs of elements in $F$, they are orthogonal iff they are not the same function.
]

== Examples 
#example(number: "1")[
The set ${cos((n pi x)/L)| n in bb(N) union {0}}$ is mutually orthogonal in the interval $[L, -L]$.

- *Case 1: $j = k = 0$* \
  Since $cos(0) = 1$, the integrand simplifies directly to $1$:
  $ integral_(-L)^L (1)(1) dif x = [x]_(-L)^L = L - (-L) = 2L $

- *Case 2: $j = k != 0$* \
  Using the half-angle identity $cos^2(theta) = 1/2 (1 + cos(2 theta))$, we rewrite the integral:
  $ integral_(-L)^L cos^2((k pi x) / L) dif x = 1/2 integral_(-L)^L (1 + cos((2 k pi x) / L)) dif x $
  Integrating term-by-term yields:
  #text(size:11pt)[$ 1/2 [x + L / (2 k pi) sin((2 k pi x) / L)]_(-L)^L = 1/2 ((L - (-L)) + L / (2 k pi) (sin(2 k pi) - sin(-2 k pi))) $]
  Since $sin(plus.minus 2 k pi) = 0$ for any integer $k != 0$, this reduces to:
  $ 1/2 (2L + 0) = L $

  - *Case 3: $j != k$* \
  Applying the product-to-sum identity $cos A cos B = 1/2 (cos(A - B) + cos(A + B))$:
  $ 1/2 integral_(-L)^L (cos(((j - k) pi x) / L) + cos(((j + k) pi x) / L)) dif x $
  Since $j != k$ and $j, k >= 0$, both $j - k != 0$ and $j + k != 0$. Evaluating the antiderivatives gives:
  $ 1/2 [ L / ((j - k) pi) sin(((j - k) pi x) / L) + L / ((j + k) pi) sin(((j + k) pi x) / L) ]_(-L)^L $
  Because $sin(n pi) = 0$ for all integers $n$, every sine term vanishes at both bounds $x = L$ and $x = -L$, yielding $0$.

Since the $j != k$ case is the only one that computes to 0, the set is mutually orthogonal.
]

#example(number: "2")[
The set ${sin((n pi x)/L)| n in bb(N) union {0}}$ is mutually orthogonal in the interval $[L, -L]$.


- *Case 1: $j = k$ (for $k != 0$)* \
  Using the half-angle identity $sin^2(theta) = 1/2 (1 - cos(2 theta))$:
  $ integral_(-L)^L sin^2((k pi x) / L) dif x = 1/2 integral_(-L)^L (1 - cos((2 k pi x) / L)) dif x $
  Evaluating the integral gives:
  $ 1/2 [x - L / (2 k pi) sin((2 k pi x) / L)]_(-L)^L = 1/2 (2L - L / (2 k pi)(sin(2 k pi) - sin(-2 k pi))) $
  Since $sin(plus.minus 2 k pi) = 0$, this simplifies to:
  $ 1/2 (2L - 0) = L $

- *Case 2: $j != k$* \
  Applying the product-to-sum identity $sin A sin B = 1/2 (cos(A - B) - cos(A + B))$:
  $ 1/2 integral_(-L)^L (cos(((j - k) pi x) / L) - cos(((j + k) pi x) / L)) dif x $
  Because $j != k$, we have $j - k != 0$ and $j + k != 0$, allowing us to divide by both terms when integrating:
  $ 1/2 [ L / ((j - k) pi) sin(((j - k) pi x) / L) - L / ((j + k) pi) sin(((j + k) pi x) / L) ]_(-L)^L $
  At $x = plus.minus L$, the arguments become integer multiples of $pi$. Since $sin(n pi) = 0$ for all integers $n$, the entire expression evaluates to $0$.

Since the $j != k$ case is the only one that computes to 0, the set is mutually orthogonal.
]

#example(number: "3")[Polynomials Generated from weighted Gram-Schmidt process over a monomial basis (inner product used is some $lr(chevron.l x, y chevron.r)_w$).

#align(center)[#table(columns: 3, [Polynomial], [Interval], [Weight], [Legendre], [[-1, 1]], [1], [Chebyshev (first kind)], [[-1, 1]], [$1/sqrt(1-x^2)$], [Chebyshev (second kind)], [$(-infinity, infinity)$], [$e^(-x^2)$])]
The orthogonality of these polynomial families can be proven via Sturm-Liouville Theory.]