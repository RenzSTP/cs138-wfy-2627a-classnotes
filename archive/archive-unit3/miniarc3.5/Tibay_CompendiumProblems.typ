#let numtable(cols, headers, rows) = table(
  columns: cols,
  stroke: 0.5pt,
  align: center,
  table.header(..headers),
  ..rows.flatten(),
)

#align(center)[
  #text(size: 20pt, weight: "bold")[COMPENDIUM PROBLEMS]\
  #text(size: 12pt)[Laplace Equation]\
  #text(size: 11pt)[TIBAY, JOHN MICHAEL]
]
#set heading(numbering: "1. ")

#let tt = "tt"
#let xx = "xx"
#let nx = "nx"
#let nt = "nt"

Instead of remixing a problem, I'm just choosing another problem from a reference. I chose the problems myself but the solutions are AI generated.

= Choksi Exercise 8.10

*Problem.* *8.10 (Laplace's Equation Should Not Be Viewed as an Evolution Equation).* Suppose we consider Laplace's equation in dimension $N = 2$ and think of $y$ as time $t$. Thus, we consider the initial value problem

$ u_(tt) + u_(xx) = 0, quad u(x,0) = f(x), quad u_t(x,0) = g(x). $

Check directly (i.e., differentiate) that for any positive integer $n$, if $f(x) = 0$ and

$ g_n(x) = sin(nx)/n, $

then a solution is

$ u_n(x,t) = (sinh(nt) sin(nx))/n^2. $

As $n$ tends to infinity, the initial data tends to zero (in fact uniformly). But what happens to the solution at any fixed later time $t$? Hence, is the problem well-posed in terms of stability with respect to small changes in the initial data?

*Solution.* Differentiate the proposed solution with respect to $t$ and $x$:

$ (u_n)_(tt) = (n^2 sinh(nt) sin(nx))/n^2 = sinh(nt) sin(nx), $

$ (u_n)_(xx) = -(n^2 sinh(nt) sin(nx))/n^2 = -sinh(nt) sin(nx). $

Therefore, $(u_n)_(tt) + (u_n)_(xx) = 0$. Also,

$ u_n(x,0) = (sinh(0) sin(nx))/n^2 = 0 = f(x), $

and

$ (u_n)_t(x,t) = (cosh(nt) sin(nx))/n, quad (u_n)_t(x,0) = sin(nx)/n = g_n(x). $

Thus, $u_n$ satisfies the PDE and the given initial conditions.

The initial data converges uniformly to zero, since

$ sup_(x in [0, pi]) |f(x)| = 0, quad sup_(x in [0, pi]) |g_n(x)| = 1/n -> 0. $

However, for any fixed $t > 0$, taking the supremum over $x in [0, pi]$ gives

$ sup_(x in [0, pi]) |u_n(x,t)| = sinh(nt)/n^2 -> infinity, $

because $|sin(nx)|$ attains $1$ on this interval and $sinh(nt) approx e^(nt)/2$ as $n -> infinity$. More strongly, at the fixed point $x = pi/2$, the subsequence $n = 4k + 1$ satisfies $u_n(pi/2,t) = sinh(nt)/n^2 -> infinity$. Thus, the solution does not remain small at any fixed positive time, even though its initial data become uniformly arbitrarily small.

Hence, the initial-value problem is *not stable* with respect to small changes in the initial data, and is therefore not well-posed in this sense. This illustrates why Laplace's equation should not be treated as an evolution equation with $y$ as time.


= Trench exercise 12.3.1 item 1

*Problem.* Find $u(x,y)$ satisfying the boundary-value problem

$ u_(x x) + u_(y y) = 0, quad 0 < x < 1, quad 0 < y < 1, $

$ u(x,0) = x(1-x), quad u(x,1) = 0, quad 0 <= x <= 1, $

$ u(0,y) = 0, quad u(1,y) = 0, quad 0 <= y <= 1. $

*Solution.* Since $u(0,y) = u(1,y) = 0$, expand $u$ as a Fourier sine series in $x$:

$ u(x,y) = sum_(n=1)^infinity A_n (y) sin(n pi x). $

Substituting this series into Laplace's equation gives

$ sum_(n=1)^infinity (A''_n (y) - (n pi)^2 A_n (y)) sin(n pi x) = 0. $

By the orthogonality of the sine functions, each coefficient satisfies

$ A''_n (y) - (n pi)^2 A_n (y) = 0. $

To solve this equation, use the characteristic equation

$ r^2 - (n pi)^2 = 0, $

which has roots $r = plus.minus n pi$. Hence, the general solution is

$ A_n (y) = C_n e^(n pi y) + D_n e^(-n pi y), $

or, equivalently, in hyperbolic form,

$ A_n (y) = C_n cosh(n pi y) + D_n sinh(n pi y). $

The boundary condition $u(x,1)=0$ gives $A_n (1)=0$. At $y=0$, we must have

$ x(1-x) = sum_(n=1)^infinity A_n (0) sin(n pi x) = sum_(n=1)^infinity b_n sin(n pi x), $

where the Fourier sine coefficients are

$ b_n = 2 integral_0^1 x(1-x) sin(n pi x) dif x
      = (4(1-(-1)^n))/(n pi)^3. $

Thus, $b_n = 8/(n pi)^3$ for odd $n$, and $b_n=0$ for even $n$. Since $A_n (0)=b_n$, we obtain $C_n=b_n$. Applying $A_n (1)=0$ then gives

$ b_n cosh(n pi) + D_n sinh(n pi) = 0, $

so $D_n = -b_n (cosh(n pi))/(sinh(n pi))$. Therefore,

$ A_n (y) = b_n (cosh(n pi y) - (cosh(n pi))/(sinh(n pi)) sinh(n pi y)) $

$ quad = b_n (sinh(n pi (1-y)))/(sinh(n pi)). $

Therefore, the solution is

$ u(x,y) = sum_(n=1)^infinity b_n (sinh(n pi (1-y)))/(sinh(n pi)) sin(n pi x) $

or, summing only over the odd integers,

$ u(x,y) = sum_(k=0)^infinity (8/(((2k+1)pi)^3)) (sinh((2k+1)pi(1-y)))/(sinh((2k+1)pi)) sin((2k+1)pi x). $














#show bibliography: none
#bibliography("references.bib")
