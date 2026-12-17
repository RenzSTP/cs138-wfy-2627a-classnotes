#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")


#qa(auth: "ESMA, GEORIZA")[
= Problem 1
  Problem taken from  Elementary Differential Equations with Boundary Value Problems (Trench). Section 12.3.1. Item 5

Laplace Equation with Neumann Boundaries

$u_(x x) + u_(y y) = 0$ $0 < x < 3, 0 < y < 2$ \
$u(x, 0) = 0$, $u_y (x, 2) =x^2$, $0 <= x <= 3 $ \
$u_x (0, y) = 0$, $u_x (3, y) = 0$. $0 <= y <= 2$ \
][
Assume $u(x, y) = X(x) Y(y)$.

$u_(x x) = X''(x) Y(y)$ \
$u_(y y) = X(x) Y''(y)$

Substitute these into the Laplace equation,

$X'' Y + X Y'' = 0$

Separate this and let it be equal to some constant $lambda$

$X'' / X = - Y''/Y = - lambda$

We have
$ X'' + lambda X = 0$ \
$Y'' - lambda Y = 0$

*Solve for $X$. *

(Note I didnt write the lambdas that only lead to trivial solutions)

$X = A cos(sqrt(lambda) x) + B sin(sqrt(lambda) x)$

Deriving this,

$X' = - A sqrt(lambda) sin(sqrt(lambda) x) + B sqrt(lambda) cos(sqrt(lambda) x)$

Using $u_x (0, y) = 0 => X'(0) = 0$,

$X(0)' = - A sqrt(lambda) sin(sqrt(lambda) 0) + B sqrt(lambda) cos(sqrt(lambda) 0) = 0 + B sqrt(lambda) (1) = B sqrt(lambda) = 0$ \
$=> B = 0$

$X' = - A sqrt(lambda) sin(sqrt(lambda) x)$

Using $u_x (3, y) = 0 => X'(3) = 0$

$X'(3) = - A sqrt(lambda) sin(sqrt(lambda) 3) = 0$

We want $sin(sqrt(lambda) 3) = 0$. This means that $sqrt(lambda_n) 3 = n pi => lambda_n = (n^2 pi^2)/9$.

And our corresponding eigenfunction is $X_n = A_n cos((n pi x)/3 )$.

*Solve for $Y$.* 

We substitute our $lambda$ to $Y$.

$Y'' - ((n^2 pi^2)/9) Y = 0$.

Its characteristic equation is $r = plus.minus (n pi)/3$. So it is a distinct real.

$Y = C e^((n pi)/3 y) + D e^(-(n pi)/3 y)$

Using $u(x, 0) = 0 => Y(0) = 0$,

$Y = C e^((n pi)/3 0) + D e^(-(n pi)/3 0) = C + D => D = -C$

$Y = C (e^((n pi)/3 y) - e^(-(n pi)/3 y))$

Combining the $X$ and $Y$,

$u(x, y) = sum_(n=0)^infinity A_n cos((n pi x)/3) (e^((n pi)/3 y) - e^(-(n pi)/3 y))$

We will use $u_y (x, 2) =x^2$.

Taking the partial derivative on $y$,

$u_y (x, y) = sum_(n=0)^infinity A_n cos((n pi x)/3 x) ((n pi)/3 e^((n pi)/3 y) + (n pi)/3 e^(-(n pi)/3 y))$

Factoring out

$u_y (x, y) = sum_(n=0)^infinity pi/3 A_n n cos((n pi x)/3 x) ( e^((n pi)/3 y) + e^(-(n pi)/3 y))$

Using $u_y (x, 2) =x^2$,

$x^2 = sum_(n=0)^infinity  pi/3 A_n n cos((n pi x)/3 x) ( e^((n pi)/3 2) + e^(-(n pi)/3 2))$

Using $cosh x = (e^x + e^(-x))/2$,

$ x^2 =  sum_(n=0)^infinity (2pi)/3 A_n n cos((n pi x)/3 x)  cosh((2 n pi)/3) $

We can use Fourier cosine series on this

$A'_0 = 1/3 integral_0^3 x^2 d x = 1/3 [x^3 / 3]_0^3 = 3$

$A'_n = 2/3 integral_0^3 x^2 cos((n pi x)/3) d x$

Integrating by parts

#table(
  columns: 4,
  [sign], [u], [dv], [equiv],
  [+], [x^2], [$cos((n pi x)/3)$], [$(-1)^n$],
  [-], [2x], [$3/(n pi)sin((n pi x)/3)$], [0],
  [+], [2], [$-9/(n^2 pi^2)cos((n pi x)/3)$], [$(-1)^n$],
  [-], [0], [$-27/(n^3 pi^3)sin((n pi x)/3)$], [$0$],
)

$ A'_n = 2/3 integral_0^3 x^2 cos((n pi x)/3) d x = 2/3[(18 x)/(n^2 pi^2) (-1)^n]_0^3
=  [(12 x)/(n^2 pi^2) (-1)^n]_0^3 = (36)/(n^2 pi^2) (-1)^n $

For $x^2 =  sum_(n=0)^infinity A'_n n cos((n pi x)/3 x)  $, its Fourier cosine representation is
$ x^2 = 3 + sum_(n=0)^infinity (36)/(n^2 pi^2) (-1)^n cos((n pi x)/3 x) $

To find $A_n$ we equate the two equations

$x^2 =  sum_(n=0)^infinity A'_n n cos((n pi x)/3 x)  $

$x^2 =  sum_(n=0)^infinity (2pi)/3 A_n n cos((n pi x)/3 x)  cosh((2 n pi)/3) $


So our $A_n$ is 
$ A_n =  (36)/(n^2 pi^2) (-1) dot 3/(2 n pi cosh((2 n pi)/3)) = (54 (-1)^n)/(n^3 pi^3 cosh((2 n pi)/3) $

So our final solution is

#box(stroke: black, outset: 0.5em,
$ u(x, y) = sum_(n=0)^infinity (54 (-1)^n)/(n^3 pi^3 cosh((2 n pi)/3)) cos((n pi x)/3)  cosh((2 n pi)/3) $)

]



#qa(auth: "ESMA, GEORIZA")[
= Problem 2
Problem taken from  Elementary Differential Equations with Boundary Value Problems (Trench). Section 12.3.1. Item 5

Laplace Equation with Neumann Boundaries

$u_(x x) + u_(y y) = 0$ $0 < x < 3, 0 < y < 2$ \
$u(x, 0) = 0$, $u_x(3, y) = 0$ \
$u(0, y) = y^2(4 - y)$, $u_y(x, 2) = 0$
][
  

From problem 1, we have

$X''(x)Y(y) + X(x)Y''(y) = 0$ \
and

$ X'' + lambda X = 0$ \
$Y'' - lambda Y = 0$

*Solve for $Y$*
$Y'' + lambda Y = 0$

So the auxiliary equation is
$r^2 +  lambda_n = 0$
$ =>r = plus.minus i  sqrt(lambda_n)$

This means

$Y(y) = C cos( sqrt(lambda_n) y) + D sin( sqrt(lambda_n) y)$

Using $u(x, 0) = 0 =>Y(0) = 0$

$C cos(0) + D sin(0) = 0 => C = 0$

So

$Y(y) = D sin( sqrt(lambda_n) y)$

$Y'(y) = D  sqrt(lambda_n) cos( sqrt(lambda_n) y)$

Using $u_y(x, 2) = 0 => Y'(2) = 0$

$D  sqrt(lambda_n) cos(2  sqrt(lambda_n)) = 0$

We want $D != 0$, so

$cos(2  sqrt(lambda_n)) = 0 =>  sqrt(lambda_n) = (2n + 1) pi/2 =>  sqrt(lambda_n) = (2n + 1) pi/4$

The eigenvalues is

$lambda_n = ((2n + 1)^2 pi^2)/16$

corresponding to the functions

$Y_n (y) = sin((2n + 1) pi y/4)$

*Solve for X*

We substitute our eigenvalue into

$X'' - lambda X = 0$

The characteristic equation

$r^2 -  lambda_n = 0 => r = plus.minus  sqrt(lambda_n)$

So,

$X(x) = A cosh( sqrt(lambda_n) x) + B sinh( sqrt(lambda_n) x)$

Differentiate this

$X'(x) = A  sqrt(lambda_n) sinh( sqrt(lambda_n) x) + B  sqrt(lambda_n) cosh( sqrt(lambda_n) x)$

Using $u_x (3, y) = 0 => X'(3) = 0$

$A  sqrt(lambda_n) sinh(3  sqrt(lambda_n)) + B  sqrt(lambda_n) cosh(3  sqrt(lambda_n)) = 0$


Combining our $X$ and $Y$

$u(x, y) = sum_(n=0)^infinity A_n cosh( sqrt(lambda_n) (3-x)) sin( sqrt(lambda_n) y)$

with
$ sqrt(lambda_n) = (2n + 1) pi/4$

Using
$u(0, y) = y^2 (4-y)$

$y^2 (4-y) = sum_(n=0)^infinity A_n cosh(3  (2n + 1) pi / 3) sin( (2n + 1) pi / 3 y)$

$integral_0^2 sin^2( (2n + 1) pi / 3 y) d y = 1$

$A_n cosh(3  (2n + 1) pi / 3) = integral_0^2 y^2 (4-y) sin( (2n + 1) pi / 3 y) d y$

$A_n = [integral_0^2 y^2 (4-y) sin( (2n + 1) pi / 3 y) d y]/cosh(3  (2n + 1) pi / 3)$

Evaluating the integral, we get

$A_n = (-1)^n (8/ lambda_n - 6/ (2n + 1) pi / 3^4)/cosh(3  (2n + 1) pi / 3)$

$
u(x, y) = sum_(n=0)^infinity [(-1)^n (8/ lambda_n - 6/ (2n + 1) pi / 3^4)/cosh(3  (2n + 1) pi / 3)]
  cosh( (2n + 1) pi / 3 (3-x)) sin( (2n + 1) pi / 3 y)$

]



#qa(auth: "ESMA, GEORIZA")[
= Remixed

Knowing that we solved problem 1 and problem 2, solve the
Laplace Equation

$u_(x x) + u_(y y) = 0$ $0 < x < 3, 0 < y < 2$ \

with these boundary conditions

$u_(x x) + u_(y y) = 0$ $0 < x < 3, 0 < y < 2$ \
$u(x, 0) = 0$, $u_y (x, 2) =x^2$, $0 <= x <= 3 $ \
$u (0, y) = x^2$, $u_x (3, y) = 0$. $0 <= y <= 2$ \
][

We solve this using the principle of superposition.

We add solution for $u_1 (x, y)$ and $u_2 (x, y)$
to get

$u (x, y) = u_1 (x, y) + u_2 (x, y)$

$u (x, y) = sum_(n=0)^infinity (54 (-1)^n)/(n^3 pi^3 cosh((2 n pi)/3)) cos((n pi x)/3)  cosh((2 n pi)/3) + sum_(n=0)^infinity [(-1)^n (8/ lambda_n - 6/ (2n + 1) pi / 3^4)/cosh(3  (2n + 1) pi / 3)]
  cosh( (2n + 1) pi / 3 (3-x)) sin( (2n + 1) pi / 3 y)$
  
]