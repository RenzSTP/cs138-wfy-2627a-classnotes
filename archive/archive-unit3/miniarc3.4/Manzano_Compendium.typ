#import "../assets.typ": qa, note, solution-box, question-box

#set page(paper: "a4")
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

#set math.mat(delim: "[")

= Trench, Elementary Differential Equations with Boundary Value Problems, Section 12.2, Exercise 32
#qa(auth:"Manzano, John")[
  Adapt the proof of Theorem 12.2.2 to find d'Alembert's solution of the
  initial-boundary value problem
  $
  (partial^2 u)/(partial t^2) = c^2 (partial^2 u)/(partial x^2), 0 < x < L, 0 < t,\
  (partial u)/(partial x)(0, t) = 0, quad u(L, t) = 0, 0 < t,\
  u(x, 0) = psi(x), quad (partial u)/(partial t)(x, 0) = gamma(x), 0 <= x <= L.
  $

  For reference, Theorem 12.2.2 in the book (pages 636-637) is stated for the
  problem with both ends fixed. It says that if $f$ and $g$ are piecewise
  smooth on $[0, L]$, then the series solution converges for all $(x, t)$ and
  can be written as
  $
  u(x, t) = 1/2 [S_f (x + a t) + S_f (x - a t)]
  + 1/(2a) integral_(x - a t)^(x + a t) S_g (tau) dif tau,
  $
  where $S_f$ and $S_g$ are the Fourier sine series of $f$ and $g$. (In the
  notation below, $a$, $f$, $g$ correspond to $c$, $psi$, $gamma$.)
][
  The formal solution of the problem is
  $
  u(x,t) = sum_(n=1)^infinity [b_n cos(lambda_n c t) + d_n/(lambda_n c) sin(lambda_n c t)] cos(lambda_n x),
  quad lambda_n = ((2n - 1) pi)/(2L)
  $
  where $C_psi$ and $C_gamma$ are the cosine series of $psi$ and $gamma$:
  $
  C_psi (x) = sum_(n=1)^infinity b_n cos(lambda_n x), quad
  C_gamma (x) = sum_(n=1)^infinity d_n cos(lambda_n x).
  $

  We apply the product-to-sum identities
  $
  cos A cos B = 1/2 [cos(A + B) + cos(A - B)], quad
  sin A cos B = 1/2 [sin(A + B) + sin(A - B)]
  $
  with $A = lambda_n c t$ and $B = lambda_n x$. This gives
  $
  cos(lambda_n c t) cos(lambda_n x)
  = 1/2 [cos(lambda_n (x + c t)) + cos(lambda_n (x - c t))]
  $
  and
  $
  sin(lambda_n c t) cos(lambda_n x)
  = 1/2 [sin(lambda_n (x + c t)) - sin(lambda_n (x - c t))].
  $
  To get the form we want, notice that the bracket in the second identity can be written as an integral, since
  $sin(lambda_n tau)/lambda_n$ is an antiderivative of $cos(lambda_n tau)$:
  $
  integral_(x - c t)^(x + c t) cos(lambda_n tau) dif tau
  = 1/lambda_n [sin(lambda_n (x + c t)) - sin(lambda_n (x - c t))],
  $
  so
  $
  1/(lambda_n c) sin(lambda_n c t) cos(lambda_n x)
  = 1/(2c) integral_(x - c t)^(x + c t) cos(lambda_n tau) dif tau.
  $

  Multiplying by $b_n$ and $d_n$ and summing over $n$ we finally show
  
#align(center, box(stroke: 0.6pt, inset: 8pt)[
  $ u(x,t) = 1/2 [C_psi (x + c t) + C_psi (x - c t)]
  + 1/(2c) integral_(x - c t)^(x + c t) C_gamma (tau) dif tau $
])
]
#pagebreak()
= Edwards and Penney, Differential Equations and Boundary Value Problems: Computing and Modeling, Section 9.6, Problem 17
#qa(auth:"Manzano, John")[
  Suppose that
  $
  u(x,t) = sum_(n=1)^infinity b_n cos((n pi c t)/L) sin((n pi x)/L).
  $
  Square the derivatives $u_t$ and $u_x$ and then integrate termwise,
  applying the orthogonality of the sine and cosine functions, to verify that
  $
  E = 1/2 integral_0^L (rho u_t^2 + T u_x^2) dif x = (pi^2 T)/(4L) sum_(n=1)^infinity n^2 b_n^2.
  $
][
  We differentiate $u$ w.r.t $t$ and $x$:
  $
  u_t = -sum_(n=1)^infinity b_n ((n pi c)/L) sin((n pi c t)/L) sin((n pi x)/L),\
  u_x = sum_(n=1)^infinity b_n ((n pi)/L) cos((n pi c t)/L) cos((n pi x)/L).
  $

  Squaring gives double sums over $n$ and $m$. By orthogonality of
  $sin((n pi x)/L)$ and of $cos((n pi x)/L)$ on $[0, L]$, every term with
  $n != m$ integrates to $0$. The remaining terms use
  $
  integral_0^L sin^2((n pi x)/L) dif x = integral_0^L cos^2((n pi x)/L) dif x = L/2.
  $
  Thus
  $
  integral_0^L u_t^2 dif x = L/2 sum_(n=1)^infinity b_n^2 ((n pi c)/L)^2 sin^2((n pi c t)/L),\
  integral_0^L u_x^2 dif x = L/2 sum_(n=1)^infinity b_n^2 ((n pi)/L)^2 cos^2((n pi c t)/L).
  $

  Since $c^2 = T/rho$, we have $rho ((n pi c)/L)^2 = T ((n pi)/L)^2$. Substituting,
  $
  E &= 1/2 sum_(n=1)^infinity b_n^2 T ((n pi)/L)^2 (L/2) [sin^2((n pi c t)/L) + cos^2((n pi c t)/L)]\
  &= 1/2 sum_(n=1)^infinity b_n^2 T ((n pi)/L)^2 (L/2)
  $
  since $sin^2 + cos^2 = 1$. Simplifying,
#align(center, box(stroke: 0.6pt, inset: 8pt)[
  $ E = (pi^2 T)/(4L) sum_(n=1)^infinity n^2 b_n^2 $
])
  We have now verified the form.
]

= Remixed Problem
#question-box[Let $u(x,t) = 1/2 [f(x + 77 t) + f(x - 77 t)] + 1/154 integral_(x - 77 t)^(x + 77 t) g(s) dif s$
  
Compute $v = u_t + 77 u_x$ and $w = u_t - 77 u_x$.
  
]