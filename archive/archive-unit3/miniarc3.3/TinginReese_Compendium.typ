#import "../assets.typ": qa, note, solution-box

#set par(justify: true)
#set math.equation()
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

#let duu = $partial^2 u$

#let duxx = $#duu/(partial x^2)$
#let duyy = $#duu/(partial y^2)$
#let du = $partial u$
#let dy = $partial y$
#let dx = $partial x$
#let dt = $partial t$

// Problems: 
= Partial Differential Equations

== Compendium Problem 1
#qa(auth: "TINGIN, HANNA CHARISSE O.")[
  *Source:* Exercise 8 from Section 12.1 of William Trench, _Elementary Differential Equations with Boundary Value Problems_

  Find the solution of the initial-boundary value problem:
  $ (#du)/(#dt) &= #duxx, quad 0 < x < 1, quad t > 0 \
    u(0, t) &= 0, quad u(1, t) = 0, quad t > 0 \
    u(x, 0) &= x(1 - x), quad 0 lt.eq x lt.eq 1 $
][
  Assume a product solution of the form $u(x, t) = X(x)T(t)$. \
  Substituting this into the PDE gives us:
  $ X(x) T'(t) = X''(x) T(t) $

  Separating variables:
  $ (X''(x))/(X(x)) = (T'(t))/(T(t)) = -lambda $

  This splits into two ordinary differential equations:
  1. Spatial BVP: $X''(x) + lambda X(x) = 0$, with $X(0) = 0$ and $X(1) = 0$
  2. Temporal ODE: $T'(t) + lambda T(t) = 0$

  === Step 1. Solve the Spatial Eigenvalue Problem
  For $lambda > 0$, the general solution to $X'' + lambda X = 0$ is:
  $ X(x) = A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x) $

  Applying $X(0) = 0$:
  $ X(0) &= A cos(sqrt(lambda) dot 0) + B sin(sqrt(lambda) dot 0)\
    0 &= A cos(0) + B sin(0)\
    A &= 0 $

  Applying $X(1) = 0$:
  $ X(1) &= B sin(sqrt(lambda) dot 1)\
    0 &= B sin(sqrt(lambda)) $

  Since we require a non-trivial solution ($B \neq 0$), we must have:
  $ sin(sqrt(lambda)) &= 0\
    sqrt(lambda) &= n pi\
    lambda_n &= (n pi)^2 $

  Thus, the eigenvalues and eigenfunctions are:
  $ lambda_n = (n pi)^2, quad X_n(x) = sin(n pi x), quad n = 1, 2, 3, dots $

  === Step 2. Solve in Time and Apply Initial Condition
  For each mode $n$, the temporal ODE $T'_n(t) + (n pi)^2 T_n(t) = 0$ has the general solution:
  $ T_n(t) = A_n exp(-(n pi)^2 t) $

  By superposition, we get:
  $ u(x, t) = sum_(n=1)^infinity A_n exp(-(n pi)^2 t) sin(n pi x) $

  Applying the initial condition $u(x, 0) = x(1 - x)$:
  $ sum_(n=1)^infinity A_n sin(n pi x) = x(1 - x) $

  Using Fourier half-range sine expansion coefficients, we have:
  $ A_n &= 2 integral_0^1 x(1 - x) sin(n pi x) dx\
    &= frac(4 (1 - (-1)^n), n^3 pi^3) $

  For even $n$, $A_n = 0$; for odd $n = 2k - 1$, $A_n = frac(8, (2k - 1)^3 pi^3)$. \
  Thus:

  #solution-box[$ u(x, t) = sum_(k=1)^infinity frac(8, (2k - 1)^3 pi^3) exp(-((2k - 1) pi)^2 t) sin((2k - 1) pi x) $]
]
== Compendium Problem 2 
#qa(auth: "TINGIN, HANNA CHARISSE O.")[
  *Source:* Exercise 3 from Section 12.2 of William Trench, _Elementary Differential Equations with Boundary Value Problems_
  
  Find the solution of the initial-boundary value problem:
  $ (#duu)/(#dt^2) &= 7 #duxx, quad 0 < x < 1, quad t > 0 \
    u(0, t) &= 0, quad u(1, t) = 0, quad t > 0 \
    u(x, 0) &= x^2(1 - x), quad u_t(x, 0) = 0, quad 0 lt.eq x lt.eq 1 $
][
  Assume a product solution $u(x, t) = X(x)T(t)$. \
  Substituting into the wave equation yields:
  $ (T''(t))/(7 T(t)) = (X''(x))/(X(x)) = -lambda $

  === Step 1. Solve the Spatial Eigenvalue Problem
  Identical to Problem 1, the spatial BVP yields the eigenvalues and eigenfunctions:
  $ lambda_n = (n pi)^2, quad X_n(x) = sin(n pi x), quad n = 1, 2, 3, dots $

  === Step 2. Solve the Temporal ODE
  Substituting $lambda_n$ into the temporal wave equation, we get:
  $ T''_n(t) + 7 (n pi)^2 T_n(t) = 0 $

  The general solution is:
  $ T_n(t) = A_n cos(sqrt(7) n pi t) + B_n sin(sqrt(7) n pi t) $

  === Step 3. Apply Initial Conditions
  By superposition, we have:
  $ u(x, t) = sum_(n=1)^infinity [A_n cos(sqrt(7) n pi t) + B_n sin(sqrt(7) n pi t)] sin(n pi x) $

  Differentiating with respect to $t$ to apply the initial velocity condition $u_t(x, 0) = 0$, we obtain:
  $ u_t(x, t) &= sum_(n=1)^infinity [-sqrt(7) n pi A_n sin(sqrt(7) n pi t) + sqrt(7) n pi B_n cos(sqrt(7) n pi t)] sin(n pi x)\
    u_t(x, 0) &= sum_(n=1)^infinity sqrt(7) n pi B_n sin(n pi x) = 0 => B_n = 0 $

  Applying the initial displacement condition $u(x, 0) = x^2(1 - x)$ using Fourier half-range sine expansion:
  $ A_n &= 2 integral_0^1 x^2(1 - x) sin(n pi x) dx\
    &= frac(2 (2 - (-1)^n (2 - n^2 pi^2)), n^3 pi^3) $

  #solution-box[$ u(x, t) = sum_(n=1)^infinity frac(2 (2 - (-1)^n (2 - n^2 pi^2)), n^3 pi^3) cos(sqrt(7) n pi t) sin(n pi x) $]
]

== Remixed Problem
#qa(auth: "TINGIN, HANNA CHARISSE O.")[
  Consider a specialized cable of unit length $L = 1$ clamped at both ends ($u(0,t)=0, u(1,t)=0$). The transverse displacement $u(x,t)$ inside the medium is has a hybrid wave-diffusion model using internal thermal viscous damping proportional to velocity:
  $ (#duu)/(#dt^2) + 4 (#du)/(#dt) = 7 #duxx, quad 0 < x < 1, quad t > 0 $
  The cable is released from rest ($u_t(x,0) = 0$) with an initial displacement given by $u(x, 0) = x^2(1 - x)$ for $0 lt.eq x lt.eq 1$. 
  
  Using separation of variables, determine the analytical  displacement $u(x, t)$ of the cable.
][
  Assume a product solution $u(x, t) = X(x)T(t)$. Substituting this into the damped wave equation and separating variables yields:
  $ (T''(t) + 4 T'(t))/(7 T(t)) = (X''(x))/(X(x)) = -lambda $

  === Step 1. Solve the Spatial Eigenvalue Problem
  The spatial boundary value problem is identical to Problems 1 and 2:
  $ X''(x) + lambda X(x) = 0, quad X(0) = X(1) = 0 => lambda_n = (n pi)^2, quad X_n(x) = sin(n pi x) $

  === Step 2. Solve the Damped Temporal ODE
  For each mode $n$, substituting $lambda_n$ yields the second-order linear homogeneous ordinary differential equation:
  $ T''_n(t) + 4 T'_n(t) + 7 (n pi)^2 T_n(t) = 0 $

  The characteristic equation $r^2 + 4r + 7n^2 pi^2 = 0$ has roots given by the quadratic formula:
  $ r = -2 plus.minus sqrt(4 - 7n^2 pi^2) $

  For all modes where $7n^2 pi^2 > 4$ (which holds for every positive integer $n \ge 1$), the discriminant is negative, resulting in complex conjugate roots $r = -2 plus.minus i omega_n$, where:
  $ omega_n = sqrt(7n^2 pi^2 - 4) $

  Thus, the general solution for the temporal component is:
  $ T_n(t) = exp(-2t) [C_n cos(omega_n t) + D_n sin(omega_n t)] $

  === Step 3. Apply Initial Conditions and Superposition
  By superposition, the complete displacement field is:
  $ u(x, t) = sum_(n=1)^infinity exp(-2t) [C_n cos(omega_n t) + D_n sin(omega_n t)] sin(n pi x) $

  Differentiating with respect to time to apply the zero initial velocity condition $u_t(x, 0) = 0$:
  $ u_t(x, 0) = sum_(n=1)^infinity [-2 C_n + omega_n D_n] sin(n pi x) = 0 => D_n = frac(2, omega_n) C_n $

  Applying the initial displacement profile $u(x, 0) = x^2(1 - x)$ matches the Fourier sine coefficients $C_n$ with the coefficients derived in Problem 2:
  $ C_n = frac(2 (2 - (-1)^n (2 - n^2 pi^2)), n^3 pi^3) $

  #solution-box[$ u(x, t) = sum_(n=1)^infinity frac(2 (2 - (-1)^n (2 - n^2 pi^2)), n^3 pi^3) exp(-2t) [cos(omega_n t) + frac(2, omega_n) sin(omega_n t)] sin(n pi x) \ "where" omega_n = sqrt(7n^2 pi^2 - 4) $]
]

== Links to Exercises
Trench, W. F. (2013). _Elementary Differential Equations with Boundary Value Problems_. Chapter 12: Fourier Solutions of Partial Differential Equations (Sections 12.1 & 12.2). Open Access Textbooks, American Institute of Mathematics. https://textbooks.aimath.org/textbooks/approved-textbooks/trench-de/