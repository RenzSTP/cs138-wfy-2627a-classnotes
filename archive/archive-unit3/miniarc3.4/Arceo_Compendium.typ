#import "../assets.typ": qa, note, solution-box, question-box

#set page("a4")
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

#set math.mat(delim: "[")

= Lecture Assignment from November 25, 2026
#qa(auth:"ARCEO, Jose Sebastian")[
  Solve the PDE
  $
  (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) = 0
  $
  with BCs
  $
  u(0,y) = 0, u(L,y) = 0, u(x,0) = 0, u(x,H) = sin((pi x)/L)
  $
][
  We initially write the solution as
  $
  u(x,y) = X(x)Y(y)
  $

  Substituting this into the equation, we get:
  $
  X''(x) Y(y) + X(x) Y''(y) = 0
  $
  We rearrange this to get:
  $
  X''(x) Y(y) = -X(x) Y''(y)\
  X''/X = -Y''/y = -lambda
  $

  Thus, we get the equations:
  $
  X''/X = -lambda \
  X'' + lambda X = 0\
  $
  and
  $
  -Y''/Y = -lambda\
  Y'' - lambda Y = 0
  $

  We start with solving the $X$ equation. Assuming $lambda > 0$, we obtain its characteristic equation:
  $
  r^2 + lambda = 0\
  r = plus.minus i sqrt(lambda)
  $
  Thus, we get the general solution:
  $
  X(x) = A cos(sqrt(lambda)x) + B sin(sqrt(lambda)x)
  $
  We apply the boundary conditions. Since $u(0,y) = u(L,y) = 0$, we have $X(0) = X(L) = 0$. Using these,
  $
  X(0) = A cos(0) + B sin(0) = 0\
  X(0) = A = 0\
  X(x) = B sin(sqrt(lambda)x)\
  X(L) = B sin(sqrt(lambda) L) = 0
  $
  For a non-trivial solution, $B != 0$ and $sin(sqrt(lambda)L) = 0$. Therefore,
  $
  sqrt(lambda) L = n pi\
  lambda_n = ((n pi)/L)^2\
  X_n (x) = sin((n pi x)/L)
  $

  We use this eigenvalue to solve $Y(y)$:
  $
  Y_n '' - ((n pi)/L)^2 Y_n = 0\
  "characteristic equation: "r^2 = ((n pi)/L)^2\
  r = (n pi)/L
  $
  
  From this, we obtain the general solution:
  $
  Y_n (y) = C_n cosh((n pi y)/L) + D_n sinh ((n pi y)/L)
  $

  We apply the boundary condition $u(x,0) = 0$, or $Y(0) = 0$:
  $
  Y_n (0) = C_n cosh(0) + D_n sinh(0) = 0\
  C_n = 0\
  Y_n (y) = D_n sinh((n pi y)/L) 
  $

  We now superpose the equations to find the solution for $u(x,y)$. A candidate solution is
  $
  u(x,y) = sum_(n=1)^infinity b_n sinh((n pi y)/L) sin((n pi x)/L)\
  $
  We apply the last boundary condition:
  $
  u(x,H) = sum_(n=1)^infinity b_n sinh((n pi H)/L) sin((n pi x)/L) = sin((pi x)/L)
  $
  We can observe that the only non-zero term is when $n=1$ from the right-hand side of the function. As such:
  $
  b_1 sinh((pi H)/L) sin((pi x)/L) = sin((pi x)/L)\
  b_1 sinh((pi H)/L) = 1\
  b_1 = 1/sinh((pi H)/L)
  $

  Substituting this back into the equation, we arrive at the final solution:
#align(center, box(stroke: 0.6pt, inset: 8pt)[
  $ u(x,y) = (sinh((pi y)/L))/(sinh((pi H)/L)) sin((pi x)/L) $
])
]
#pagebreak()
= Burden and Faires, Numerical Analysis, Exercise Set 12.3, Problem 1 (p.762)
#qa(auth:"ARCEO, Jose Sebastian")[
  Approximate the solution to the wave equation
  $
  (partial^2 u)/(partial t^2) - (partial^2 u)/(partial x^2) = 0, 0 < x < 1, 0 < t;\
  u(0, t) = u(1, t) = 0, 0 < t,\
  u(x,0) = sin pi x,0 ≤ x ≤ 1,\
  (partial u)/(partial t) (x,0) = 0, 0 ≤ x ≤ 1,
  $
  using the Finite-Difference Algorithm with $m = 4, N=4, T = 1.0$. Compare your results at $t = 1.0$ to the actual solution $u(x, t) = cos pi t sin pi x$. 
][
  We first define the spatial and temporal mesh points. Given $Delta x = 1/m = 0.25$, and $Delta t = T/N = 0.25$, we get the spatial mesh points:
  $
  x_i = i Delta x, i = 0,1,2,3,4\
  i Delta x = 0, 0.25, 0.5, 0.75, 1
  $
  and temporal mesh points:
  $
  t_k = k Delta t, k = 0,1,2,3,4\
  k Delta t = 0, 0.25, 0.5, 0.75, 1
  $
  We use the stencil for the wave equation with with $c = 1$ and $(Delta t)/(Delta x) = 1$:
  $
  u_i^(k+1) = 2 u_i^k - u_i^(k-1) + c lr(( (Delta t) / (Delta x) ))^2 (u_(i+1)^k - 2 u_i^k + u_(i-1)^k)\
  u_i^(k+1) = 2 u_i^k - u_i^(k-1) + u_(i+1)^k - 2 u_i^k + u_(i-1)^k\
  u_i^(k+1) = u_(i+1)^k- u_i^(k-1) + u_(i-1)^k
  $
  We start by applying the boundary conditions:
  $
  u(0,t) = u^k_0 = 0\
  u(1,t) = u_4^k = 0
  $
  for all $k$.
  
  Moving on to the initial conditions:
  $
  u^0_i = u(x_i, 0) = sin(pi x_i)\
  $
  $
  u^0_0 = sin(0) = 0\
  u^0_1 = sin(pi/4) = sqrt(2)/2\
  u^0_2 = sin(pi/2) = 1\
  u^0_3 = sin((3pi)/4) = sqrt(2)/2\
  u^0_4 = sin(pi) = 0\
  $
  We now try to solve for the first time step. Since $u^(k-1)_i$ is needed, we must solve for this using central difference around $k = 0$.
  $
  (u^1_i - u^(-1)_i)/(2 Delta t) = 0\
  u^1_i = u^(-1)_i
  $
  Substituting into the stencil:
  $
  u_i^1 = u_(i+1)^0- u_i^1 + u_(i-1)^0\
  u_i^1 = (u_(i+1)^0 + u_(i-1)^0)/2
  $
  Calculating each interior point:
  $
  i=1:&\
  & u_1^1 = (u_(2)^0 + u_(0)^0)/2\
  & u_1^1 = 1/2\
  i=2:&\
  & u_2^1 = (u_(3)^0 + u_(1)^0)/2\
  & u_2^1 = sqrt(2)/2\
  i=3:&\
  & u_3^1 = (u_(4)^0 + u_(2)^0)/2\
  & u_3^1 = 1/2\
  $

  With these values, we can use the recurrence formula for the remaining time steps. 

  At $k = 2, t = 0.5$:
  $
  u_1^2 &= u_2^1 + u_0^1 - u_1^0 \
      &= sqrt(2)/2 + 0 - sqrt(2)/2 \
      &= 0\
  u_2^2 &= u_3^1 + u_1^1 - u_2^0 \
      &= 1/2 + 1/2 - 1 \
      &= 0\
  u_3^2 &= u_4^1 + u_2^1 - u_3^0 \
      &= 0 + sqrt(2)/2 - sqrt(2)/2 \
      &= 0
  $
  At $k = 3, t = 0.75$:
  $
  u_1^3 &= u_2^2 + u_0^2 - u_1^1 \
      &= 0 + 0 - 1/2 \
      &= -1/2\
  u_2^3 &= u_3^2 + u_1^2 - u_2^1 \
      &= 0 + 0 - sqrt(2)/2 \
      &= -sqrt(2)/2\
  u_3^3 &= u_4^2 + u_2^2 - u_3^1 \
      &= 0 + 0 - 0.5 \
      &= -0.5
  $
  At $k = 4, t = 0.5$:
  $
  u_1^4 &= u_2^3 + u_0^3 - u_1^2 \
      &= -sqrt(2)/2 + 0 - 0 \
      &= -sqrt(2)/2\
  $
  $
  u_2^4 &= u_3^3 + u_1^3 - u_2^2 \
      &= -0.5 - 0.5 - 0 \
      &= -1\
  u_3^4 &= u_4^3 + u_2^3 - u_3^2 \
      &= 0 - sqrt(2)/2 - 0 \
      &= -sqrt(2)/2
  $

  Thus, the final values at $t = 1$ are:
  $
  [u_i^4] = [0, -0.707107, -1, -0.707107, 0]
  $
  and we compare these with the actual solution 
  $
  u(x,1) = cos(pi)sin(pi x)\
  u(x,1) = -(sin(pi x))
  $
  since $cos(pi) = -1$.
  
  Solving for these values for every $x_i$:
  $
  u(0,1) &= -sin(0)\
  &= 0\
  u(0.25,1) &= -sin(pi/4)\
  &= -0.707107\
  u(0.5,1) &= -sin(pi/2)\
  &= -1\
  u(0.75,1) &= -sin((3pi)/4)\
  &= -0.707107\
  u(1,1) &= -sin(pi)\
  &= 0\
  $
  Thus, 
  $
  [u(x_i, 1)] = [0, -0.707107, -1, -0.707107, 0]
  $
  with an absolute error of 
  $
  |u(x_i,1)-u_i^4| = 0.
  $
]
#pagebreak()
= Remixed Problem
== Based on Burden and Faires, Numerical Analysis, Exercise Set 12.3, Problem 1 (p.762)
#question-box()[
  Find the analytical solution of
  $
  (partial^2 u)/(partial t^2) - (partial^2 u)/(partial x^2) = 0, 0 < x < 1, 0 < t;\
  u(0, t) = u(1, t) = 0, 0 < t,\
  u(x,0) = sin pi x,0 ≤ x ≤ 1,\
  (partial u)/(partial t) (x,0) = 0, 0 ≤ x ≤ 1,
  $
  using separation of variables.
]