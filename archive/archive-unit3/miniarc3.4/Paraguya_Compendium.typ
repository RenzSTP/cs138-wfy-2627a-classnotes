#import "../assets.typ": qa, note, solution-box, question-box

#set page("a4")
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

#set math.mat(delim: "[")

// Problems: Helm 25.3 pp. 28-31, & burden and faires 12.3 #5 (modified to be separation of variables )

= Solved Problems

== HELM Workbook 25.3 pp. 28-31
#qa(auth: "Paraguya, Katrin")[*Problem.* Solve the 1-dimensional wave equation 

$ (partial^2 u)/(partial x^2) = 1/16 (partial^2 u)/(partial t^2), quad "for" 0 < x < 2, quad t > 0 $

The boundary conditions are
$ u(0,t) = quad u(2,t) = 0, $

The initial conditions are \
$ "(i)" u(x,0) = 6 sin(pi x) - 3 sin(4 pi x) quad "(ii)" (partial u)/(partial t)(x,0) = 0 $
][
  *Solution.* Using separation of variables and assuming that the solution can be written as

$ u(x,t) = X(x) T(t) $

The second partial derivatives are

$ (partial^2 u)/(partial x^2) = X''(x) T(t), $

$ (partial^2 u)/(partial t^2) = X(x) T''(t). $

Substituting these expressions into the wave equation:

$ X'' T = 1/16 X T''. $

Divide both sides by $X T$:

$ X''/X = 1/16 T''/T. $

The left-hand side depends only on $x$, while the right-hand side depends only on $t$. Therefore, both sides must equal a separation constant $- lambda$:

$ X''/X = - lambda, quad T''/(16T) = - lambda $

The resulting ordinary differential equations are

$ X'' + lambda X = 0, quad T'' + 16 lambda T = 0 $

Solving the ODEs, \
Case 1: $lambda < 0$ \
$X(x) = c_1 e^(sqrt(-lambda) x) + c_2 e^(-sqrt(-lambda) x)$ \
$X(0) = c_1 + c_2 = 0 arrow.r.double c_2 = -c_1$ \
$X(2) = c_1 (e^(2 sqrt(-lambda)) - e^(-2 sqrt(-lambda))) = 0 arrow.r.double c_1 = 0, quad c_2 = 0$ \
$X(x) = 0$ \

Case 2: $lambda = 0$ \
$X(x) = c_1 + c_2 x$ \
$X(0) = c_1 = 0$ \
$X(2) = c_1 + 2c_2 = 0 arrow.r.double c_2 = 0$ \
$X(x) = 0$ \

Case 3: $lambda > 0$ \
$X(x) = c_1 cos(sqrt(lambda) x) + c_2 sin(sqrt(lambda) x)$ \
$X(0) = c_1 = 0$ \
$X(2) = c_2 sin(2 sqrt(lambda)) = 0$ \

$sin(2 sqrt(lambda)) = 0 arrow.r.double 2 sqrt(lambda) = n pi$ \
$sqrt(lambda_n) = (n pi)/2, quad n = 1, 2, 3, dots$ \
$lambda_n = (n pi/2)^2, quad X_n(x) = sin((n pi x)/2)$ \

$T_n''(t) + 4 n^2 pi^2 T_n(t) = 0$ \ 
$T_n(t) = a_n cos(2 n pi t) + b_n sin(2 n pi t)$ \
$u(x, t) = sum_(n=1)^infinity [a_n cos(2 n pi t) + b_n sin(2 n pi t)] sin((n pi x)/2)$ \

\
Applying the initial conditions,

$u(x, 0) = sum_(n=1)^infinity a_n sin((n pi x)/2) = 6 sin(pi x) - 3 sin(4 pi x)$

For $sin(pi x)$: \
$(n pi x)/2 = pi x arrow.r.double n = 2$ \
$a_2 = 6$ \

For $sin(4 pi x)$: \
$(n pi x)/2 = 4 pi x arrow.r.double n = 8$ \
$a_8 = -3$ \

$a_n = 0 quad (n != 2, 8)$ \

$(partial u)/(partial t)(x, t) = sum_(n=1)^infinity 2 n pi [-a_n sin(2 n pi t) + b_n cos(2 n pi t)] sin((n pi x)/2)$

$(partial u)/(partial t)(x, 0) = sum_(n=1)^infinity 2 n pi b_n sin((n pi x)/2) = 0$

$b_n = 0, quad n = 1, 2, 3, dots$

\
Final Exact Solution

$u(x, t) = 6 sin(pi x) cos(4 pi t) - 3 sin(4 pi x) cos(16 pi t)$

]

== Burden and Faires, Numerical Analysis, Exercise Set 12.3, Problem 5
#qa(auth: "Paraguya, Katrin")[
  *Problem.* Approximate the solution to the wave equation
$ (partial^2 u)/(partial t^2) - (partial^2 u)/(partial x^2) = 0, quad 0 < x < 1, quad 0 < t; $

$ u(0, t) = u(1, t) = 0, quad 0 < t, $

$ u(x, 0) = sin 2 pi x, quad 0 <= x <= 1, $

$ (partial u)/(partial t)(x, 0) = 2 pi sin 2 pi x, quad 0 <= x <= 1, $
][
  *Solution.* \
  Using separation of variables and assuming that the solution can be written as
$ u(x, t) = X(x) T(t) $
$ X(x) T''(t) - X''(x) T(t) = 0 $
$ (T''(t))/T(t) = (X''(x))/X(x) = -lambda $

$ X''(x) + lambda X(x) = 0, quad X(0) = 0, quad X(1) = 0 $
$ T''(t) + lambda T(t) = 0 $

Solving the ODEs, \
Case 1: $lambda < 0$ \
$X(x) = c_1 e^(sqrt(-lambda) x) + c_2 e^(-sqrt(-lambda) x)$ \
$X(0) = c_1 + c_2 = 0 arrow.r.double c_2 = -c_1$ \
$X(1) = c_1 (e^(sqrt(-lambda)) - e^(-sqrt(-lambda))) = 0 arrow.r.double c_1 = 0, quad c_2 = 0$ \
$X(x) = 0$ \

Case 2: $lambda = 0$ \
$X(x) = c_1 + c_2 x$ \
$X(0) = c_1 = 0$ \
$X(1) = c_2 = 0$ \
$X(x) = 0$ \

Case 3: $lambda > 0$ \
$X(x) = c_1 cos(sqrt(lambda) x) + c_2 sin(sqrt(lambda) x)$ \
$X(0) = c_1 = 0$ \
$X(1) = c_2 sin(sqrt(lambda)) = 0$ \
$sin(sqrt(lambda)) = 0 arrow.r.double sqrt(lambda) = n pi, quad n = 1, 2, 3, dots$ \
$lambda_n = (n pi)^2, quad X_n (x) = sin(n pi x), quad n = 1, 2, 3, dots$ \

$T_n ''(t) + (n pi)^2 T_n (t) = 0$ \
$T_n (t) = a_n cos(n pi t) + b_n sin(n pi t)$ \
$u(x, t) = sum_(n=1)^infinity [a_n cos(n pi t) + b_n sin(n pi t)] sin(n pi x)$ \

\
Applying the Initial Conditions, \
$u(x, 0) = sum_(n=1)^infinity a_n sin(n pi x) = sin 2 pi x$ \
$a_2 = 1, quad a_n = 0 quad (n != 2)$ \

$(partial u)/(partial t)(x, t) = sum_(n=1)^infinity n pi [-a_n sin(n pi t) + b_n cos(n pi t)] sin(n pi x)$ \
$(partial u)/(partial t)(x, 0) = sum_(n=1)^infinity (n pi b_n) sin(n pi x) = 2 pi sin 2 pi x$ \
$2 pi b_2 = 2 pi arrow.r.double b_2 = 1, quad b_n = 0 quad (n != 2)$ \

\
Final Exact Solution \
$u(x, t) = sin(2 pi x) (cos(2 pi t) + sin(2 pi t))$ 
]

= Remixed Problem
#question-box[*Problem.* 
Suppose you are given two different strings that are fixed at both ends and you wish to model their vibrations.

String A has a length of 2 meters and a wave speed of 0.25 m/s.

String B has a length of 1 meter and a wave speed of 1 m/s.

1. Formulate the wave equation and boundary conditions for each string
2. Use separation of variables to derive the general solutions for each string.
]