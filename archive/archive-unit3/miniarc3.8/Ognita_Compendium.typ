#import "../assets.typ": notes, definition, theorem, algorithm, example, note, qa

#show: notes.with(
  title: [Fourier Transform Solution of Special PDEs],
  subtitle: [Ognita Daniel Dean · Mini Arc 3.8],
)
= Remix Problem

*Reference:* The problem is a remix of Exercise Set 12.3, Problem 1 from Burden & Faires, Numerical Analysis (9th Edition, Chapter 12: _Numerical Solutions to Partial Differential Equations_, page 763 ). 


#qa(
  [
    *Problem:* \
    Consider the Cauchy wave problem on the infinite domain $-infinity < x < infinity$, $t > 0$:
    $ (partial^2 u) / (partial t^2) - 4 (partial^2 u) / (partial x^2) = 0 $
    with propagation speed $a = 2$, subject to the initial conditions:
    $ u(x, 0) = f(x) = cases(
      cos(2 pi x) & "if" |x| <= 0.25,
      0 & "if" |x| > 0.25
    ) $
    $ (partial u) / (partial t)(x, 0) = g(x) = cases(
      1 & "if" |x| <= 0.5,
      0 & "if" |x| > 0.5
    ) $
    
    1. Get analytical solution $u(x, t)$ using D'Alembert's formula.
    2. Get the exact  values of $u(x_i, t)$ at time $t = 0.5$ for the grid points $x_1 = 0.0, x_2 = 0.5, x_3 = 1.0$, and $x_4 = 1.25$.
  ],
  [
    *Solution:*

    *1: Analytical D'Alembert Expression* \
    Given wave speed $a = 2$, the general D'Alembert solution is evaluated as:
    $ u(x, t) = 1 / 2 [f(x + 2t) + f(x - 2t)] + 1 / 4 integral_(x - 2t)^(x + 2t) g(s) dif s $
    At any point $(x, t)$, the integral of $g(s)$ equals the length of the intersection between the interval  $[x - 2t, x + 2t]$ and the support of $g(s)$, which is $[-0.5, 0.5]$:
    $ integral_(x - 2t)^(x + 2t) g(s) dif s = "Length"([x - 2t, x + 2t] inter [-0.5, 0.5]) $

    *2: Exact Evaluations at $t = 0.5$* \
    At $t = 0.5$, the forward and backward characteristic shifts are $2t = 1.0$. The integration interval is $[x - 1, x + 1]$.
    
    - *$x_1 = 0.0$:*
      - $x + 2t = 1.0 > 0.25 => f(1.0) = 0$.
      - $x - 2t = -1.0 < -0.25 => f(-1.0) = 0$.
      - Integration interval: $[-1.0, 1.0]$. The intersection with $[-0.5, 0.5]$ has complete overlap of length $1.0$.
      $ u(0.0, 0.5) = 1 / 2 [0 + 0] + 1 / 4 (1.0) = 0.2500000 $

    - * $x_2 = 0.5$:*
      - $x + 2t = 1.5 => f(1.5) = 0$.
      - $x - 2t = -0.5 => f(-0.5) = 0$.
      - Integration interval: $[0.5 - 1.0, 0.5 + 1.0] = [-0.5, 1.5]$.
      - Intersection with $[-0.5, 0.5]$ is $[-0.5, 0.5]$, which has length $1.0$.
      $ u(0.5, 0.5) = 1 / 2 [0 + 0] + 1 / 4 (1.0) = 0.2500000 $

    - *$x_3 = 1.0$:*
      - $x + 2t = 2.0 => f(2.0) = 0$.
      - $x - 2t = 0.0 => f(0.0) = cos(0) = 1.0$.
      - Integration interval: $[0.0, 2.0]$.
      - Intersection with $[-0.5, 0.5]$ is $[0.0, 0.5]$, which has length $0.5$.
      $ u(1.0, 0.5) = 1 / 2 [0 + 1.0] + 1 / 4 (0.5) = 0.5000000 + 0.1250000 = 0.6250000 $

    - *$x_4 = 1.25$:*
      - $x + 2t = 2.25 => f(2.25) = 0$.
      - $x - 2t = 0.25 => f(0.25) = cos(2 pi dot 0.25) = cos(pi / 2) = 0$.
      - Integration interval: $[0.25, 2.25]$.
      - Intersection with $[-0.5, 0.5]$ is $[0.25, 0.5]$, which has length $0.25$.
      $ u(1.25, 0.5) = 1 / 2 [0 + 0] + 1 / 4 (0.25) = 0.0625000 $

  ],
)
