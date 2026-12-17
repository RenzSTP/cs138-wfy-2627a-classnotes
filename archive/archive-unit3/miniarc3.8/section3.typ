#import "../assets.typ": notes, definition, theorem, algorithm, example, note, qa

#show: notes.with(
  title: [Fourier Transform Solution of Special PDEs],
  subtitle: [Ognita, Daniel Dean · 1D Wave Equation \ Sarmiento, Luis Antonio  · 1D Heat Equation],
)

= Introduction

The Fourier transform provides a way of solving linear partial differential equations (PDEs) over unbounded domains ($x in (-infinity, infinity)$).  Fourier series expansions which require a finite  interval $[-L, L]$ extend into continuous integral representations as the period $T -> infinity$.

= 1D Wave Equation (D'Alembert's Formula)

The Cauchy problem for the one-dimensional wave equation on an unbounded domain is modeled as such:
$ (partial^2 u) / (partial t^2) - a^2 (partial^2 u) / (partial x^2) = 0, quad -infinity < x < infinity, quad t > 0 $
with initial position and initial velocity:
$ u(x, 0) = f(x), quad (partial u) / (partial t)(x, 0) = g(x) $

== Transform Derivation

   Apply $cal(F)_x$ to the wave equation:
   $ (partial^2 U(omega, t)) / (partial t^2) - a^2 (i omega)^2 U(omega, t) = 0 $
   $ (partial^2 U(omega, t)) / (partial t^2) + a^2 omega^2 U(omega, t) = 0 $

   The second-order ODE in $t$ with constant frequency parameter $a omega$ has the general exponential solution:
   $ U(omega, t) = C_1(omega) e^(i omega a t) + C_2(omega) e^(-i omega a t) $

   multiplying by $e^(i omega (plus.minus a t))$ in the frequency domain corresponds to a pure spatial translation in physical space:
   $ cal(F)^(-1){C_1(omega) e^(i omega a t)} = c_1(x + a t), quad cal(F)^(-1){C_2(omega) e^(-i omega a t)} = c_2(x - a t) $
   where $c_1(x) = cal(F)^(-1){C_1(omega)}$ and $c_2(x) = cal(F)^(-1){C_2(omega)}$.
   
   the solution in physical space is  composed of two waves:
   $ u(x, t) = c_1(x + a t) + c_2(x - a t) $


   - At $t = 0$:
     $ u(x, 0) = c_1(x) + c_2(x) = f(x) $ <eq:ic1>
   - Taking the partial derivative with respect to $t$:
     $ (partial u) / (partial t)(x, t) = a c_1'(x + a t) - a c_2'(x - a t) $
     Evaluating at $t = 0$:
     $ a c_1'(x) - a c_2'(x) = g(x) quad => quad c_1'(x) - c_2'(x) = 1 / a g(x) $
   - Integrating from $0$ to $x$:
     $ [c_1(x) - c_1(0)] - [c_2(x) - c_2(0)] = 1 / a integral_0^x g(s) dif s $
     $ c_1(x) - c_2(x) = 1 / a integral_0^x g(s) dif s + [c_1(0) - c_2(0)] $ <eq:ic2>


   Adding and subtracting equations @eq:ic1 and @eq:ic2:
   $ c_1(x) = 1 / 2 f(x) + 1 / (2 a) integral_0^x g(s) dif s + 1 / 2 [c_1(0) - c_2(0)] $
   $ c_2(x) = 1 / 2 f(x) - 1 / (2 a) integral_0^x g(s) dif s - 1 / 2 [c_1(0) - c_2(0)] $

   Substitute $x -> x + a t$ for $c_1$ and $x -> x - a t$ for $c_2$:
   $ u(x, t) &= c_1(x + a t) + c_2(x - a t) \
   &= 1 / 2 [f(x + a t) + f(x - a t)] + 1 / (2 a) [ integral_0^(x + a t) g(s) dif s - integral_0^(x - a t) g(s) dif s ] $
   Combining the integrals:
   $ u(x, t) = 1 / 2 [f(x + a t) + f(x - a t)] + 1 / (2 a) integral_(x - a t)^(x + a t) g(s) dif s $

#theorem(name: "D'Alembert's Formula")[
  The solution of the 1D wave equation represents the  two waves traveling in opposite directions at speed $a$:
  - $1 / 2 f(x - a t)$ travels to the right (forward in $x$).
  - $1 / 2 f(x + a t)$ travels to the left (backward in $x$).
 

]

#line(length: 100%, stroke: 0.5pt + luma(180))


= Exercise Remix & Numerical Solution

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

= 1D Heat Equation
The Cauchy problem for the one-dimensional heat equation on an unbounded domain is:
$ (partial u) / (partial t) - a^2 (partial^2 u) / (partial x^2) = 0, quad -infinity < x < infinity, quad t > 0 $

with initial temperature:
$ u(x,0) = f(x) $

== Transform Derivation

Apply $cal(F)_x$ to the heat equation:

$ (partial U(omega, t)) / (partial t) - a^2 (i omega)^2 U(omega, t) = 0 $

$ (partial U(omega, t)) / (partial t) + a^2 omega^2 U(omega, t) = 0 $

The first-order ODE in $t$ with constant parameter $a^2 omega^2$ has the general exponential solution:

$ U(omega, t) = C(omega) e^(-a^2 omega^2 t) $

- At $t = 0$:

$ U(omega, 0) = C(omega) = cal(F){f(x)} = F(omega) $

$ U(omega, t) = F(omega) underbrace(e^(-a^2 omega^2 t), G(omega, t)) $

Applying $cal(F)^(-1)$, by the convolution theorem:

$ u(x, t) = 1 / (2 pi) f(x) * g(x, t), quad cal(F){g(x, t)} = G(omega, t) $

$ u(x, t) = 1 / (2 pi) integral_(-infinity)^infinity f(x - s) g(s, t) dif s $ 

where
$ g(x, t) = cal(F)^(-1){e^(-a^2 omega^2 t)} $

Recall from the convolution theorem section:

$ cal(F){e^(-x^2)} = 1 / (2 sqrt(pi)) e^(-omega^2 \/ 4) $

For fixed $t$, $e^(-a^2 omega^2 t)$ has the same Gaussian form $e^(-omega^2)$ as (11), but with a different constant in the exponent:

$ "known:" -omega^2 / 4 quad quad "needed:" -a^2 omega^2 t $

Replacing $omega$ with $omega \/ alpha$ in the known exponent and solving for $alpha$:

$ -(omega / alpha)^2 / 4 = -a^2 omega^2 t $

$ -omega^2 / (4 alpha^2) = -a^2 omega^2 t $

$ 1 / (4 alpha^2) = a^2 t $

$ alpha^2 = 1 / (4 a^2 t) quad => quad alpha = 1 / sqrt(4 a^2 t) $

Replacing $x$ with $alpha x = x \/ sqrt(4 a^2 t)$ in (11) turns $omega$ into $omega \/ alpha$ and multiplies the transform by $1 \/ alpha = sqrt(4 a^2 t)$:

$ cal(F){e^(-(x / sqrt(4 a^2 t))^2)} = sqrt(4 a^2 t) / (2 sqrt(pi)) e^(-a^2 omega^2 t) $

$ e^(-a^2 omega^2 t) = (2 sqrt(pi)) / sqrt(4 a^2 t) cal(F){e^(-(x / sqrt(4 a^2 t))^2)} $ 

$ g(x, t) = cal(F)^(-1){e^(-a^2 omega^2 t)} = sqrt(pi / (a^2 t)) e^(-(x / sqrt(4 a^2 t))^2) $

Substituting (19) into (9):

$ u(x, t) = 1 / (2 pi) integral_(-infinity)^infinity f(x - s)sqrt(pi / (a^2 t)) e^(-s^2 / (4 a^2 t)) dif s $

$ u(x, t) = 1 / (2 a sqrt(pi t)) integral_(-infinity)^infinity f(x - s) e^(-s^2 / (4 a^2 t)) dif s $