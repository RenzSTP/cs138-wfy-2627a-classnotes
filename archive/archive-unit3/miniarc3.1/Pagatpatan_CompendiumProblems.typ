#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

= Compendium Problem 1
#qa(auth: "PAGATPATAN, TRANCE KEVIN")[
  *Source:* Differential Equations and Boundary Value Problems Edwards 5th Edition, Section 9.2, Item 13

  Find the Fourier series of
  $
  f(t) = cases(
  0   & -1 < t < 0,
  sin pi t space space space & 0 < t < 1
  )
  $
  with $L = 1$
][
  Substituting $L$, the Fourier Series will take the form 
  $ f(t) = sum_(n=0)^infinity (A_n cos(n pi t) + B_n sin(n pi t)) $

  We first apply even-odd on $f$.
  $ f(-t) = cases(
  -sin(pi t) & -1 < t < 0,
  0 & 0 < t < 1
  ) $
  $ f_e(t) = (f(t) + f(-t)) / 2 = cases(
  -1 / 2 sin(pi t) & -1 < t < 0,
  1 / 2 sin(pi t) & 0 < t < 1
  ) $
  $ f_o(t) = (f(t) - f(-t)) / 2 = 1 / 2 sin(pi t), quad -1 < t < 1 $

  We then compute for $A_0$. We can simplify the integral from $integral_(-L)^L f_e(t) d t$ to  $2integral_(0)^L f_e(t) d t$
  $ A_0 &= 1 / (2L) integral_(-L)^L f_e(t) dif t \
      &= 1 / 2 dot 2 integral_0^1 1 / 2 sin(pi t) dif t \
      &= 1 / 2 integral_0^1 sin(pi t) dif t \
      &= 1 / 2 [- 1 / pi cos(pi t)]_0^1 \
      &= -1 / (2 pi) (-1 - 1) = 1 / pi $

  We then compute for $A_n$
  $ A_n &= 1 / L integral_(-L)^L f_e(t) cos((n pi t) / L) dif t \
      &= 1 / 1 dot 2 integral_0^1 1 / 2 sin(pi t) cos(n pi t) dif t \
      &= integral_0^1 sin(pi t) cos(n pi t) dif t \
      &= 1 / 2 integral_0^1 (sin((n + 1) pi t) - sin((n - 1) pi t)) dif t $

  Compute $n=1$ case separately to avoid division by zero.
  $ A_1 &= 1 / 2 integral_0^1 sin(2 pi t) dif t \
      &= 1 / 2 [- 1 / (2 pi) cos(2 pi t)]_0^1 \
      &= -1 / (4 pi) (1 - 1) = 0 $

  For $n > 1$:
  $ A_n &= 1 / 2 [- 1 / ((n + 1) pi) cos((n + 1) pi t) + 1 / ((n - 1) pi) cos((n - 1) pi t)]_0^1 \
      &= ((-1)^(n + 1) - 1) / (2 pi) (1 / (n - 1) - 1 / (n + 1)) \
      &= ((-1)^(n + 1) - 1) / (pi (n^2 - 1)) $

  This gives two cases for $A_n$
  $
    A_n cases(
      n "is even" &-> 2 / (pi (4k^2 - 1)), 
      n "is odd" &->0
    )
  $

  We now compute for $B_n$
  $ B_n &= 1 / L integral_(-L)^L f_o(t) sin((n pi t) / L) dif t \
        &= integral_(-1)^1 1 / 2 sin(pi t) sin(n pi t) dif t \
        &= 1 / 2 integral_(-1)^1 sin(pi t) sin(n pi t) dif t $
  By the orthogonality theorem, there is only a non-zero coefficient for $B_n$ is when $n = 1$
  $
  B_1 = 1 / 2
  $
  Substitute these back into the series and we'll get

  #solution-box[
  $
    f(t) = 1 / pi + 1 / 2 sin(pi t) - 2 / pi sum_(k=1)^infinity cos(2k pi t) / (4k^2 - 1) 
  $
  ]
  
]

= Compendium Problem 2
#qa(auth: "PAGATPATAN, TRANCE KEVIN")[
  *Source:* Differential Equations and Boundary Value Problems Edwards 5th Edition, Section 9.2, Item 22

   Suppose that p.t/is a polynomial of degree n. Show by
  repeated integration by parts that

$
  integral p(t) g(t) d t = p(t) G_1(t) - p'(t) G_2(t)  \
  + p''(t) G_3(t) - dots.c + (-1)^n p^((n))(t) G_(n+1)(t)
$

][
  Note that differentiating each antiderivative steps down its index by one
  $ G_1'(t) = g(t) quad "and" quad G_(k+1)'(t) = G_k(t) quad "for" k >= 1 $
  
  Let $u = p(t)$ and $dif v = g(t) dif t$. This gives $dif u = p'(t) dif t "and" v = G_1(t)$

  Applying IBP:
  $ integral p(t) g(t) dif t 
  &= p(t) G_1(t) - integral p'(t) G_1(t) dif t \
  &= p(t) G_1(t) - (p'(t) G_2(t) - integral p''(t) G_2(t) dif t) \
  &= p(t) G_1(t) - p'(t) G_2(t) + integral p''(t) G_2(t) dif t  \
  &= p(t) G_1(t) - p'(t) G_2(t) + p''(t) G_3(t) - integral p'''(t) G_3(t) dif t $

  Notice that there is a pattern whenever IBP is performed. After $k$ applications, the integral takes the following form:

  $ integral p(t) g(t) dif t = sum_(j=0)^(k-1) (-1)^j p^((j))(t) G_(j+1)(t) + (-1)^k integral p^((k))(t) G_k(t) dif t $

  Since $p(t)$ is a polynomial of degree $n$, its $(n+1)$th  derivative vanishes
  $ p^((n+1))(t) = 0 $

  We then set $k = n + 1$ to eliminate the remaining integral and we'll get
  $ integral p(t) g(t) dif t = p(t) G_1(t) - p'(t) G_2(t) + p''(t) G_3(t) - dots.c + (-1)^n p^((n))(t) G_(n+1)(t) 

  $

  $square.filled$
]

= Remix Problem

#qa[
  Find the Fourier Series of 
$ f(t) = cases(
  0 & -1 < t < 0,
  t^2 (1 - t) space space space & 0 < t < 1
) $
  With $L = 1$
][
  Substituting $L$, the Fourier Series will take the form 
  $ f(t) = sum_(n=0)^infinity (A_n cos(n pi t) + B_n sin(n pi t)) $
   We first expand $p(t)$ and compute its derivatives up to 3 orders along with their values at $t = 0$ and $t = 1$.

   $ p(t) &= t^2 - t^3 &quad arrow.r.double quad p(0) &= 0, &quad p(1) &= 0 \
  p'(t) &= 2t - 3t^2 &quad arrow.r.double quad p'(0) &= 0, &quad p'(1) &= -1 \
  p''(t) &= 2 - 6t &quad arrow.r.double quad p''(0) &= 2, &quad p''(1) &= -4 \
  p'''(t) &= -6 &quad arrow.r.double quad p'''(0) &= -6, &quad p'''(1) &= -6 $

  We then use the even-odd decomposition on $f$
  $ f_e(t) = cases(
    1 / 2 t^2 (1 + t) & -1 < t < 0,
    1 / 2 t^2 (1 - t) & 0 < t < 1
  ), quad
  f_o(t) = cases(
    -1 / 2 t^2 (1 + t) & -1 < t < 0,
    1 / 2 t^2 (1 - t) & 0 < t < 1
  ) $

  Computing $A_0$,

  $ A_0 &= 1 / (2L) integral_(-L)^L f_e(t) dif t \
      &= 1 / 2 dot 2 integral_0^1 1 / 2 (t^2 - t^3) dif t \
      &= 1 / 2 [t^3 / 3 - t^4 / 4]_0^1 \
      &= 1 / 2 (1 / 3 - 1 / 4) = 1 / 24 $

  Computing $A_n$,
  $ A_n = 1 / L integral_(-L)^L f_e(t) cos((n pi t) / L) dif t = 2 integral_0^1 1 / 2 p(t) cos(n pi t) dif t = integral_0^1 p(t) cos(n pi t) dif t $

  We'll want to apply the shortcut on Compendium Problem 2 instead of repeatedly doing IBP.
  
  We first proceed to find the first four antiderivatives of $g(t) = cos(n pi t)$.
  $ G_1(t) = sin(n pi t) / (n pi), quad G_2(t) = - cos(n pi t) / (n pi)^2, quad G_3(t) = - sin(n pi t) / (n pi)^3, quad G_4(t) = cos(n pi t) / (n pi)^4 $

  Applying this back to the shortcut,
  $ integral p(t) cos(n pi t) dif t &= p(t) G_1(t) - p'(t) G_2(t) + p''(t) G_3(t) - p'''(t) G_4(t) \
  &= p(t) sin(n pi t) / (n pi) + p'(t) cos(n pi t) / (n pi)^2 - p''(t) sin(n pi t) / (n pi)^3 - p'''(t) cos(n pi t) / (n pi)^4 $

  We then proceed to evaluate from $t=0$ to $t=1$. Since $sin(0) = sin(n pi t) = 0$, $G 1$ and $G 3$ vanishes.
  
  $ A_n &= [p'(t) cos(n pi t) / (n pi)^2 - p'''(t) cos(n pi t) / (n pi)^4]_0^1 \
      &= (p'(1) (-1)^n - p'(0)) / (n pi)^2 - (p'''(1) (-1)^n - p'''(0)) / (n pi)^4 \
      &= ((-1)^n (-1) - 0) / (n pi)^2 - (-6 (-1)^n - (-6)) / (n pi)^4 \
      &= (-1)^(n+1) / (n pi)^2 + (6 ((-1)^n - 1)) / (n pi)^4 $

  $A_n$ can then be separated into two cases:
  $
      A_n cases(
      n "is even" &-> - 1 / (4 k^2 pi^2), 
      n "is odd" &->0  1 / ((2k - 1)^2 pi^2) - 12 / ((2k - 1)^4 pi^4)
    )
  $

  For $B_n$, we have the following:
  $ B_n = 1 / L integral_(-L)^L f_o(t) sin((n pi t) / L) dif t = 2 integral_0^1 1 / 2 p(t) sin(n pi t) dif t = integral_0^1 p(t) sin(n pi t) dif t $

  We once again want to use the shortcut on Compendium Problem 2. Find the first four antiderivatives of $g(t) = sin(n pi t)$

  $ G_1(t) = - cos(n pi t) / (n pi), quad G_2(t) = - sin(n pi t) / (n pi)^2, quad G_3(t) = cos(n pi t) / (n pi)^3, quad G_4(t) = sin(n pi t) / (n pi)^4 $

  Applying them to the formula,
  $ integral p(t) sin(n pi t) dif t &= p(t) G_1(t) - p'(t) G_2(t) + p''(t) G_3(t) - p'''(t) G_4(t) \
  &= - p(t) cos(n pi t) / (n pi) + p'(t) sin(n pi t) / (n pi)^2 + p''(t) cos(n pi t) / (n pi)^3 - p'''(t) sin(n pi t) / (n pi)^4 $
  
  We then proceed to evaluate from $t=0$ to $t=1$. Since $sin(n pi t) = 0$, $G 2$ and $G 4$ vanishes.

  $ B_n &= [p''(t) cos(n pi t) / (n pi)^3]_0^1 \
      &= (p''(1) (-1)^n - p''(0)) / (n pi)^3 \
      &= (-4 (-1)^n - 2) / (n pi)^3 \
      &= - (2 (2 (-1)^n + 1)) / (n pi)^3 $

  Substituting everything back into the series, we'll get:
  #solution-box[
  $ f(t) = 1 / 24 + sum_(n=1)^infinity [((-1)^(n+1) / (n pi)^2 + (6 ((-1)^n - 1)) / (n pi)^4) cos(n pi t) - (2 (2 (-1)^n + 1)) / (n pi)^3 sin(n pi t)] $]
]


