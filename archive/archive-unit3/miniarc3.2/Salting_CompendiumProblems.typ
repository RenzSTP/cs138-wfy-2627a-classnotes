#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

= Compendium Problem 1
#qa(auth: "SALTING, AMBERNIE GREEN")[
  *Source:* Trench, _Elementary Differential Equations
  with Boundary Value Problems_, Section 12.1,
  Exercise Set 12.1, Item 13.

  Solve the initial-boundary value problem,

  $ &u_t = 4u_(x x), 0 < x < 2, t > 0 \
  &u(0, t) = 0, u(2, t) = 0, t > 0 \
  &u(x, 0) = cases(
    x\, "      " 0 <= x <= 1\,,
    2-x\, " " 1 <= x <= 2
  ) 
  $

  _note: chose this because i forgot the TODE part on the exam_

][
 *Solution*

 *Step 1: Separate the PDE into two ODEs*

 So as usual, we assume a nontrivial solution $u(x, t) = X(x) T(t) != 0$. Substituting $u_t = X T'$ and $u_(x x) = X'' T$ into our original PDE gives us:

 $ X T' = 4 X'' T $

 Then we divide both sides by $4X T$ and equate to $-lambda$,

 $ T'/(4T) = X''/X = -lambda $

 This produces two ODEs:

 1. *Spatial ODE:* $X'' + lambda X = 0$, and
 2. *Time ODE:* $T' +4lambda T = 0$

 *Step 2: Solve the SODE*

 So we start by solving the spatial one first just like a normal eigenvalue problem, by testing for the three cases of $lambda$ with $X(0) = X(2) = 0$.

 - *Case 1 $(lambda = 0)$*:
 We'd get the characteristic equation: $r^2 + 0 = 0$ thus $r = 0$.
 
 This gives the solution $ X(x) = c_1 + c_2x $
 
 Applying $X(0) = 0 => c_1 = 0$, and $X(2) = 0 => c_2(2) = 0 => c_2 = 0$, which is the trivial solution.

  - *Case 2 $(lambda < 0)$*: Let $lambda = -mu^2, mu > 0$
 We'd get the characteristic equation: $r^2 -mu^2 = 0$ thus $r = plus.minus mu$.
 
 This gives the solution $ X(x) = c_1cosh(mu x) + c_2sinh(mu x) $
 
 Applying $X(0) = 0 => c_1 = 0$, and $X(2) = 0 => c_2sinh(2 mu) = 0 => c_2 = 0$, which is the trivial solution.

  - *Case 3 $(lambda > 0)$*: Let $lambda = mu^2, mu > 0$
 We'd get the characteristic equation: $r^2 + mu^2 = 0$ thus $r = plus.minus i mu$.
 
 This gives the solution $ X(x) = c_1cos(mu x) + c_2sin(mu x) $
 
 Applying $X(0) = 0 => c_1 = 0$, and $X(2) = 0 => c_2sin(2 mu) = 0$. For a nontrivial solution, we need $sin(2mu) = 0$, which would only happen when:

 $ 2mu = n pi => mu_n = (n pi)/2, n = 1, 2, 3, ... $

 This would give us the eigenvalues and eigenfunctions:

 $ lambda_n = mu_n^2 = (n^2 pi^2)/4, "     " X_n (x) = sin((n pi x)/2) $

 *Step 3: Solve the TODE*

 First, we substitute the $lambda_n = (n^2pi^2)/4$ we got from earlier into the TODE

 $ T' + 4((n^2 pi^2)/4)T = 0 => T' + n^2 pi^2 T = 0 $

 Thus we have the solution,

 $ T_n (t) = c_n e^(-n^2 pi^2 t) $

 Then by superposition, we sum up all product solutions $u(x, t) = X_n (x) T_n (t)$,

 $ u(x, t) = sum_(n = 1)^infinity b_n e^(-n^2 pi^2 t) sin((n pi x)/2) $

 *Step 4: Apply the Initial Condition*

 Evaluate the series at $t = 0$ and match to the piecewise function

 $ u(x, t) = sum_(n = 1)^infinity b_n sin((n pi x)/2) = f(x) = cases(
    x\, "      " 0 <= x <= 1\,,
    2-x\, " " 1 <= x <= 2
  ) $

  So this is just the Fourier sine series of $f(x)$ on $[0, L] "with" L = 2$, so the coefficients are (just copy from the cheatsheet):

  $ b_n = 2/2 integral_0^2 f(x) sin((n pi x)/2)d x = integral_0^1 x sin((n pi x)/2) d x + integral_1^2 (2-x) sin((n pi x)/2) d x $

  And by some magic (use IBP with using the DI method for easier calculations) and letting $k = (n pi)/2$ we'd get:

  $ integral_0^1 x sin((n pi x)/2) d x = -1/k cos(k) + 1/k^2 sin(k) $

  $ integral_1^2 (2-x) sin((n pi x)/2) d x = 1/k cos(k) + 1/k^2 sin(k) $

  Combining the two,

  $ b_n &= -1/k cos(k) + 1/k^2 sin(k) + 1/k cos(k) + 1/k^2 sin(k) \
  &= 2/k^2 sin(k) \ 
  &= 8/(n^2pi^2) sin((n pi)/2)
  $

  For our *final answer* is,

  *#solution-box($ u(x, t) = 8/pi^2 sum_(n=1)^infinity 1/n^2 sin((n pi)/2) e^(-n^2 pi^2 t) sin((n pi x)/2) $)*

]

#pagebreak()

= Compendium Problem 2
#qa(auth: "SALTING, AMBERNIE GREEN")[
  *Source:* Trench, _Elementary Differential Equations
  with Boundary Value Problems_, Section 11.2,
  Exercise Set 11.2, Item 3.

  Find the Fourier series of $f$ on $[-L, L]$

  $ f(x) = 1 - 3x^2, $

  where 

  $ F_m = a_0 + sum_(n = 1)^m (a_n cos((n pi x)/L) + b_n sin((n pi x)/L)) $

  _note: uhm this is the format given by the problem itself_
][
 *Solution*

 *Step 1: Check for Symmetry*

_ So a good tip would be to first always check for symmetry and other orthogonal properties so that we can cancel out early the irrelevant coefficients._

 Just looking or imagining the graph of $f(x)$, you can easily see that it's an *even function*, so all the *sine* coefficients banish.

 But just for formality, we can check by plugging in $-x$ to the original function and see if we get the original function back:

 $ f(-x) = 1 - 3(-x)^2 = 1 - 3x^2 = f(x) $

 So, we'd only be left with the cosine coefficients.

 *Step 2: Compute the coefficients of $a_0 "and" a_n$*

 For *$a_0$*:
 
 $ a_0 &= 1/(2(1)) integral_(-1)^1 (1 - 3x^2) d x \ &= 1/2 dot 2 integral_(0)^1 (1 - 3x^2) d x \ 
 &= [x - x^3]_0^1 = (1 - 1) - 0 = 0 $

 For *$a_n$*:
 
 $ a_n &= 1/1 integral_(-1)^1 (1 - 3x^2) cos(n pi x) d x \ &=  2 integral_(0)^1 (1 - 3x^2) cos(n pi x) d x $

 Then by some magic again (using the DI method again for IBP) we'll get,

 $ a_n &= 2 [(1-3x^2) sin((n pi x)/(n pi)) - (6x cos(n pi x))/(n^2 pi^2) + (6 sin(n pi x))/(n^3 pi^3)]_0^1 \
 
 &= 2[-(6(-1)^n)/(n^2 pi^2)] \
 &= (12(-1)^(n+1))/(n^2 pi^2)
 $

 Thus, for our final answer the *Fourier Series of $f(x)$* is,

 *#solution-box(

   $ f(x) tilde 12/pi^2 sum_(n =1)^infinity (-1)^(n+1)/n^2 cos(n pi x) $
 )*
]

#pagebreak()

= Remixed Problem: Composite Trapezoid Rule of the Exam
#qa(auth: "SALTING, AMBERNIE GREEN")[
  *Source:* From memory of the exam question (one of the few that got away)
  
  Using the *composite trapezoid rule*, derive expressions for $A_0, A_1, B_1, "and" B_2$ in terms of $f_0, f_1, f_2, f_3, f_4$ and find their value.
  #align(center)[#table(
  columns: 6,
  align: center,
  [$i$], [$0$], [$1$], [$2$], [$3$], [$4$],
  [$x_i$], [$0$], [$pi / 2$], [$pi$], [$(3pi) / 2$], [$2pi$],
  [$f_i = f(x_i)$], [$6$], [$7$], [$1$], [$3$], [$8$],
  )]

  _note: it would've truly been a merry xmas if they gave the formula cus i'm betting most of us forgot_
][
 *Solution*

 *Some prerequisites:*

 The Fourier series is given by

 $ f(x) tilde sum_(n = 0)^infinity A_n cos(n x) + sum_(n = 1)^infinity B_n sin(n x) $

 with $a = 0 "and" b = 2pi$, the coefficients are,

 $ A_0 = 1 / (2pi) integral_0^(2pi) f(x) dif x, quad A_n = 1 / pi integral_0^(2pi) f(x) cos(n x) dif x, quad B_n = 1 / pi integral_0^(2pi) f(x) sin(n x) dif x. $

 And the composite trapezoid formula:

 $ integral_a^b f(x) d x approx h/2 [f_0 + 2 sum_(i=1)^(n-1) f_i + f_n] $

 *Step 1: Setup the Composite Trapezoidal Rule*
 
 So the problem is defined on $[0, 2pi]$ and with $h = (2pi - 0)/4 = pi/2$ thus $h/2 = pi/2 dot 1/2 = pi/4$,

 $ integral_0^(2pi) f(x) d x approx pi/4 [f_0 + 2 (f_1 + f_2 + f_3) + f_4 ] $

 *Step 2: Derive the Expressions in terms of $f_0, f_1, ...$*

 Just take a look at the shortcuts for the coefficients in terms of $n$.

 For *$A_0$*:

 $ A_0 &= 1/(2pi) integral_0^(2pi) f(x) d x \ &= 1/(2pi) dot pi/4 (f_0 + 2(f_1 + f_2 + f_3) + f_4) \ &= (f_0 + 2f_1 + 2f_2 + 2f_3 + f_4)/8 $

 For *$A_1$*, where $cos(x_i) = {1, 0, -1, 0, 1}$ for $i = 0, 1, 2, 3, 4$:

 $ A_1 &= 1/(pi) integral_0^(2pi) f(x) cos(x) d x \ &= 1/(pi) dot pi/4 [f_0(1) + 2(f_1(0) + f_2(-1) + f_3(0)) + f_4(1)] \ &= (f_0 - 2f_2 + f_4)/4 $

 For *$A_2$*, where $cos(2x_i) = {1, -1, 1, -1, 1}$ for $i = 0, 1, 2, 3, 4$:

 $ A_2 &= 1 / pi integral_0^(2pi) f(x) cos(2x) d x \ &= 1 / pi dot pi / 4 [f_0(1) + 2 (f_1(-1) + f_2(1) + f_3(-1)) + f_4(1)] \ &= (f_0 - 2 f_1 + 2 f_2 - 2 f_3 + f_4) / 4 $

 For *$B_1$*, where $sin(x_i) = {0, 1, 0, -1, 0}$ for $i = 0, 1, 2, 3, 4$:

 $ B_1 &= 1 / pi integral_0^(2pi) f(x) sin(x) d x \ &= 1 / pi dot pi / 4 [f_0(0) + 2 (f_1(1) + f_2(0) + f_3(-1)) + f_4(0)] \ &= (2 f_1 - 2 f_3) / 4 = (f_1 - f_3) / 2 $
 
 *Step 3: Evaluate the Coefficients*

 So just substitute the value of $f_i$ from the table into the derived expressions for each coefficient.

 $
  A_0 &approx (6 + 2(7) + 2(1) + 2(3) + 8) / 8 = 36 / 8 = bold(9 / 2) = bold(4.5) \
  A_1 &approx (6 - 2(1) + 8) / 4 = 12 / 4 = bold(3) \
  B_1 &approx (7 - 3) / 2 = 4 / 2 = bold(2) \
  A_2 &approx (6 - 2(7) + 2(1) - 2(3) + 8) / 4 = -4 / 4 = bold(-1)
 $

 Thus our final values are,
 
 *#solution-box($ (A_0, A_1, B_1, A_2) = (4.5, 3, 2, -1) $)*
\
 Thank you po for the sem!
]