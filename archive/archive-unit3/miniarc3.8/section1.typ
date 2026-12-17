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

// SECTION HEADER
#show: notes.with(
  title: [Fourier Transform],
  subtitle: [ Mini Arc 3.8 · Matias, Gabriel Ian Carl], 
)
// SECTION SUBHEADER1
== Introduction

#h(2em) In the previous lectures in this arc, we tackled the *Fourier Series* and its many different uses and forms.  While the Fourier Series is a *discrete* representation of a *periodic* function defined on a *finite* interval $[-L, L]$,
#definition(name: "Fourier Series")[
  $ f(x) = A_0 / 2 + sum_(n=1)^infinity [A_n cos((n pi x) / L) + B_n sin((n pi x) / L)], $
]

the *Fourier Transform* is a *continuous* representation of a *non-periodic* function on *infinity* $(-infinity, infinity)$. 
#definition(name: "Fourier Transform")[Given a function $f : RR → CC$, if there exists a function $F : RR → CC$ for every $w ∈ RR$ such that:
  #align(center)[$ 
  F[f](w) = 1/(2pi) integral^infinity_(-infinity) f(x) e^(-i w x)dif x
$
]
then *$F$* is the *Fourier Transform* for the function *$f.$*
\
]

== Usage
Consider Example 6.1.1 from Chen (2013):
#example(number: "6.1.1")[
  Consider the function $f : RR → CC$, given for every $x ∈ RR$ by $f(x)=e^(−|x|)$
  
  We substitute the formula to get $F[f](x)$:
  $ 
    F[f](x) &= 1/(2pi) integral^infinity_(-infinity) e^(−|x|) e^(-i w x)dif x\
    &= 1/(2pi) integral^infinity_(-infinity) e^(−|x|) (cos w x - i sin w x)dif x\
    &= 1/(pi) integral^infinity_0 e^(−|x|) cos w x space dif x
  $
  Note that both $cos w x$ and $e^(-|x|)$ are both even while $sin w x$ is odd. Applying IBP on the the remaining even term gives:
  $
    F(w) = 1/(pi (1 + w^2))
  $
]
== Theorems and Properties

#h(2em) Chen (2013) proved *14* main theorems related to Fourier Transform.  In the interest of space, the proofs of these theorems will *not* be placed here. Note, however, that the complete proofs can be found in *Chapter 6* of his textbook *_Fourier series and transforms _* which is linked in CS 138 UVLe page. 
\

According to Herman (2024), Laplace transform has* 6 properties*.  It is worth noting, however, that the *forward* Laplace transform formula used in *Herman (2024)* is exactly the *inverse* Laplace transform defined by *Chen (2013)* as seen in the earlier section. Since the theorems discussed by Chen include Herman's properties, we will be focusing on solely Chen's derivation to keep the formula convention consistent.
\

Here is an outline of the *14* theorems mentioned in Chen (2013):

#theorem(name: "6.1")[
  
  Suppose that $f ∈ G(RR)$. Then the Fourier transform $F : RR → CC$ exists and is a continuous function on $R$.
]
\
#theorem(name: "6.2",)[
  Suppose that $f in G(RR)$ with Fourier transform $F(w)$. Then:
  $ lim_(w -> plus.minus infinity) F(w) = 0 $
]
\
#theorem(name: "6.3 (Linearity)")[
   Suppose that $f, g in G(RR)$, and that $h = alpha f + beta g$, where $alpha, beta in CC$. Then $h in G(RR)$, and the Fourier transform $H$ of $h$ is given by:
  $ H(w) = alpha F(w) + beta G(w), quad "if" w in RR $
  where $F$ and $G$ denote the Fourier transforms of $f$ and $g$ respectively
]
\
#theorem(name: "6.4")[
  Suppose that $f in G(RR)$. Suppose further that the function $g : RR -> CC$ is defined for every $x in RR$ by $g(x) = f(alpha x + beta)$, where $alpha, beta in RR$ are fixed and $alpha != 0$. Then $g in G(RR)$ and
  $ G(w) = 1 / (|alpha|) e^(i w beta \/ alpha) F(w / alpha), quad "if" w in RR. $
]
\
#theorem(name: "6.5")[
  Suppose that $f in G(RR)$. Suppose further that the function $g : RR -> CC$ is defined for every $x in RR$ by $g(x) = e^(i gamma x) f(x)$, where $gamma in RR$ is fixed. Then $g in G(RR)$ and
$ G(w) = F(w - gamma), quad "if" w in RR. $
]
\
#theorem(name: "6.6")[
  Suppose that $f in G(RR)$. Suppose further that the functions $c : RR -> CC$ and $s : RR -> CC$ are defined for every $x in RR$ by $c(x) = f(x) cos gamma x$ and $s(x) = f(x) sin gamma x$, where $gamma in RR$ is fixed. Then $c, s in G(RR)$ and
$ C(w) = (F(w - gamma) + F(w + gamma)) / 2 quad "and" quad S(w) = (F(w - gamma) - F(w + gamma)) / (2 i) $
for every $w in RR$.
]
\
#theorem(name: "6.7 (Transform of a Derivative)")[
  Suppose that $f in G(RR)$ is continuous on $RR$, and that $f' in G(RR)$. Then
$ cal(F)[f'](w) = i w cal(F)[f](w), quad "if" w in RR. $
REMARK.
\
Suppose that $f, f', dots, f^((n-1)) in G(RR)$ and are continuous on $RR$, and that $f^((n)) in G(RR)$. Then repeated application of Theorem 6.7 gives
$ cal(F)[f^((n))](w) = (i w)^n cal(F)[f](w), quad "if" w in RR. $
]
\
#theorem(name: "6.8 (Multiplication by x)")[
  Suppose that $f in G(RR)$. Suppose further that the function $g : RR -> CC$, defined for every $x in RR$ by $g(x) = x f(x)$, satisfies $g in G(RR)$. Then the Fourier transform $F$ is continuously differentiable on $RR$, and
$ G(w) = i dif / (dif w) F(w), quad "if" w in RR. $
]
\
#theorem(name: "6.9 (One Sided Derivative)")[
  Suppose that $f in G(RR)$, with Fourier transform $F : RR -> CC$. Then for every point $x in RR$ for which one sided derivatives of $f$ exist, we have
$ lim_(M -> infinity) integral_(-M)^M F(w) e^(i w x) dif w = (f(x + 0) + f(x - 0)) / 2. $
]
\
#theorem(name: "6.10")[
  Suppose that $f in G(RR)$ is continuous with piecewise continuous derivative $f'$. Then the Fourier transform $F$ exists. Furthermore, we have
$ F(w) = 1 / (2 pi) integral_(-infinity)^infinity f(x) e^(-i w x) dif x, quad "if" w in RR, $
and
$ f(x) = "PV" integral_(-infinity)^infinity F(w) e^(i w x) dif w, quad "if" x in RR. $
]
\
#theorem(name: "6.11 (Plancherel identity)")[
  Suppose that $f in G(RR)$, and that the integral
$ integral_(-infinity)^infinity |f(x)|^2 dif x $
exists and is finite. Then for the Fourier transform $F$ of $f$, the integral
$ integral_(-infinity)^infinity |F(w)|^2 dif w $
exists and is finite. Furthermore, we have
$ 1 / (2 pi) integral_(-infinity)^infinity |f(x)|^2 dif x = integral_(-infinity)^infinity |F(w)|^2 dif w. $
]
\
#theorem(name: "6.12 (Generalized Plancherel identity)")[
  Suppose that $f, g in G(RR)$, and that the integrals
$ integral_(-infinity)^infinity |f(x)|^2 dif x quad "and" quad integral_(-infinity)^infinity |g(x)|^2 dif x $
exist and are finite. Then for the Fourier transforms $F$ and $G$ respectively of $f$ and $g$, we have
$ 1 / (2 pi) integral_(-infinity)^infinity f(x) overline(g(x)) dif x = integral_(-infinity)^infinity F(w) overline(G(w)) dif w. $
]
\
#theorem(name: "6.13 (Convolution Integrability)")[
  Suppose that $f, g in G(RR)$. Then the convolution $f * g$ exists, and the integral
$ integral_(-infinity)^infinity |(f * g)(x)| dif x $
exists and is finite.
]
\
#theorem(name: "6.14 (Convolution)")[
 Suppose that $f, g in G(RR)$. Then
$ F[f * g](w) = 2 pi F[f](w) F[g](w), quad "if" w in RR. $
]

== Inverse Fourier Transform
#h(2em) Given the Fourier transform $F : RR → CC$ , in order to recover the function $f : RR → CC$, we must find the integral:
$ f(x) = integral_(-infinity)^infinity F(w) e^(i w x) dif w . $

#h(2em)However, we must first determine whether this integral exists at all.  Chen (2013) uses Theorems 6.9 and 6.10 to prove it. 
\
For Theorem 6.9:

1. $f in G(RR)$ such that $f$ is piecewise continuous on finite intervals.
2. Given $x in RR$, $f'_+(x) $ and  $f'_-(x) $ must  exist.

  \
  which gives:
  $ lim_(M -> infinity) integral_(-M)^M F(w) e^(i w x) dif w = (f(x + 0) + f(x - 0)) / 2. $
  for every $f'_+(x) $ and  $f'_-(x) $ that exists.
  \
  \
This extends further using Theorem 10 where if:

3. $f in G(RR)$ is continuous with piecewise continuous derivative $f'$.
  \
  \
  which gives: 
  $
   f(x) = "PV" integral_(-infinity)^infinity F(w) e^(i w x) dif w, quad "if" x in RR.
  $
== References
#[#set par(hanging-indent: 1.5em, first-line-indent: 0em)
Chen, W. W. L. (2013). Chapter 6: Introduction to Fourier transforms. _Fourier series and transforms_.  Retrieved from: https://uvle.upd.edu.ph/mod/url/view.php?id=103217

Herman, R. (2024). _Introduction to partial differential equations_. Mathematics LibreTexts. https://math.libretexts.org/Bookshelves/Differential_Equations/Introduction_to_Partial_Differential_Equations_(Herman)
]
#pagebreak()

