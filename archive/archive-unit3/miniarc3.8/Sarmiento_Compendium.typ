#import "../assets.typ": notes, definition, theorem, algorithm, example, note, qa
#set math.mat(delim: "[")

#show: notes.with(
  title: [Compendium Problems],
  subtitle: [Separation of Variables, Fourier Transform · Sarmiento, Luis Antonio],
)

= Problem 1
*Jiří Lebl, _Notes on Diffy Qs: Differential Equations for Engineers_, Section 4.6, Exercise 4.6.101.* \ Solve
$ u_t = 3 u_(x x), quad 0 < x < pi, quad t > 0, $
$ u(0, t) = u(pi, t) = 0, quad u(x, 0) = 5 sin x + 2 sin 5 x. $

== Solution
Let $ u(x, t) = X(x) T(t).$

Finding $u_t, u_(x x)$,
$ u_t = X(x) T'(t) $
$ u_(x x)  = X''(x) T(t). $

Substituting $u_t$ and $u_(x x)$ into $u_t = 3 u_(x x)$, we have
$ X(x) T'(t) = 3 X''(x) T(t) $

$ (T'(t)) / (3 T(t)) = (X''(x)) / (X(x)). $

This gives us two ODEs to solve,
$ (X'') / X = -lambda quad => quad X'' + lambda X = 0, $
$ (T') / (3 T) = -lambda quad => quad T' + 3 lambda T = 0. $

Solving $X'' + lambda X = 0$, we have
$ lambda_n = n^2, quad X_n (x) = C sin n x, quad n = 1, 2, 3, dots $

For nonzero solution we need $C != 0$, so
$ X_n (x) = sin n x, quad n = 1, 2, 3, dots $

Solving the other ODE with $lambda = n^2$,
$ (dif T) / (dif t) = -3 n^2 T. $

$ integral 1 / T dif T = integral -3 n^2 dif t quad => quad ln abs(T) = -3 n^2 t + C. $
$ T_n (t) = e^(-3 n^2 t). $

Combining the two solved ODEs, we let
$ u_n (x, t) = X_n (x) T_n (t) = e^(-3 n^2 t) sin n x. $

We now have
$ u(x, t) = sum_(n=1)^infinity B_n e^(-3 n^2 t) sin n x. $

Applying the initial condition $t = 0$, $e^0 = 1$, 
$ u(x, 0) = sum_(n=1)^infinity B_n sin n x = 5 sin x + 2 sin 5 x. $
This is a Fourier sine series on $[0, pi]$ with $L = pi$ and $f(x) = 5 sin x + 2 sin 5 x$, so

$ B_n = 2/pi integral_0^pi f(s) sin(n s) dif s = 2/pi integral_0^pi (5 sin s + 2 sin 5 s) sin(n s) dif s. $
$ B_n = 10/pi integral_0^pi sin s sin(n s) dif s + 4/pi integral_0^pi sin(5 s) sin(n s) dif s. $

Using $sin(m) sin(n) = 1/2 [cos(m - n) - cos(m + n)]$,
$ B_n = 5/pi integral_0^pi [cos((n - 1) s) - cos((n + 1) s)] dif s + 2/pi integral_0^pi [cos((n - 5) s) - cos((n + 5) s)] dif s. $

For an integer $p$, $integral_0^pi cos(p s) dif s = 0$ unless $p = 0$, when it equals $pi$. Since $n >= 1$, only $n - 1$ and $n - 5$ can be zero, so
$ B_1 = 5/pi dot pi = 5, quad B_5 = 2/pi dot pi = 2, quad B_n = 0 "for all other" n. $

Substituting these into the series,
$ u(x, t) = 5 e^(-3 (1)^2 t) sin x + 2 e^(-3 (5)^2 t) sin 5 x. $
$ u(x, t) = 5 e^(-3 t) sin x + 2 e^(-75 t) sin 5 x $

#pagebreak()

= Problem 2
*Victor Ivrii, Problems to Sections 5.1 and 5.2, Problem 5, Items 1 and 6*

(a) Find the Fourier transform of
$ f(x) = cases(1 quad & abs(x) <= a, 0 quad & abs(x) > a.) $

(f) Using (a), calculate
$ integral_(-infinity)^infinity (sin x)/x dif x. $

== Solution
*(a)* The Fourier transform of $f$ is
$ F(w) = 1/(2 pi) integral_(-infinity)^infinity f(x) e^(-i w x) dif x. $

Since $f(x) = 1$ on $[-a, a]$ and $0$ elsewhere, for $w != 0$, we have
$ F(w) = 1/(2 pi) integral_(-a)^a e^(-i w x) dif x. $

$ F(w) = 1/(2 pi) dot (e^(i w a) - e^(-i w a))/(i w). $

Clearly,
$ F(0) = 1/(2 pi) integral_(-a)^a 1 dif x = (2 a)/(2 pi) = a/pi. $

For $w != 0$, the above gives
$ F(w) = 1/(2 pi) lr([ e^(-i w x)/(-i w) ])_(-a)^a = (e^(i w a) - e^(-i w a))/(2 pi i w). $

Hence
$ F(w) = cases(
  display((e^(i w a) - e^(-i w a))/(2 pi i w)) quad & "if" w != 0,
  display(a/pi) quad & "if" w = 0.
) $

This reduces to

$ F(w) = cases(display((sin(w a))/(pi w)) quad & "if" w != 0, display(a/pi) quad & "if" w = 0. )) $

*(f)* The inverse Fourier transform gives
$ f(x) = integral_(-infinity)^infinity F(w) e^(i w x) dif w. $

Substituting $F(w)$ from (a),
$ f(x) = 1/pi integral_(-infinity)^infinity (sin(w a))/w e^(i w x) dif w. $

Let $x = 0$. Since $f$ is continuous at $x = 0$ with $f(0) = 1$, and $e^0 = 1$,
$ 1 = 1/pi integral_(-infinity)^infinity (sin(w a))/w dif w. $

Letting $a = 1$,
$ integral_(-infinity)^infinity (sin w)/w dif w = pi. $

Therefore,
$ integral_(-infinity)^infinity (sin x)/x dif x = pi $

= Remix Problem
Using the Fourier transform, solve
$ u_t = 3 u_(x x), quad -infinity < x < infinity, quad t > 0, $
$ u(x, 0) = cases(1 quad & abs(x) <= 1, 0 quad & abs(x) > 1), quad quad u -> 0 "as" abs(x) -> infinity. $

== Solution
The Fourier transform of $u$ in $x$ is
$ U(w, t) = 1/(2 pi) integral_(-infinity)^infinity u(x, t) e^(-i w x) dif x. $

Finding the Fourier transforms of $u_t$ and $u_(x x)$,
$ u_t -> U_t $
$ u_(x x) -> (i w)^2 U = -w^2 U. $

Substituting these into $u_t = 3 u_(x x)$, we have
$ U_t = -3 w^2 U. $

This is the same ODE as $T' = -3 lambda T$ in Problem 1 with $lambda = w^2$, so
$ U(w, t) = U(w, 0) e^(-3 w^2 t). $

Since $u(x, 0)$ is $f(x)$ from Problem 2 with $a = 1$, for $w != 0$, we have
$ U(w, 0) = (sin w)/(pi w). $

Hence
$ U(w, t) = (sin w)/(pi w) e^(-3 w^2 t). $

The inverse Fourier transform gives
$ u(x, t) = integral_(-infinity)^infinity U(w, t) e^(i w x) dif w = 1/pi integral_(-infinity)^infinity (sin w)/w e^(-3 w^2 t) e^(i w x) dif w. $

Since $e^(i w x) = cos(w x) + i sin(w x)$,
$ u(x, t) = 1/pi integral_(-infinity)^infinity (sin w cos(w x))/w e^(-3 w^2 t) dif w + i/pi integral_(-infinity)^infinity (sin w sin(w x))/w e^(-3 w^2 t) dif w. $

The second integral is $0$ since its integrand is odd in $w$. The first integrand is even in $w$, so 

$ u(x, t) = 2/pi integral_0^infinity (sin w cos(w x))/w e^(-3 w^2 t) dif w $

= References
1. Lebl, J. (2026). Notes on Diffy Qs: Differential equations for engineers (Version 6.11). https://jirka.org/diffyqs/ 
2. Ivrii, V. (2022). Partial differential equations. Department of Mathematics, University of Toronto. https://www.math.utoronto.ca/ivrii/PDE-textbook/PDE-textbook.pdf 