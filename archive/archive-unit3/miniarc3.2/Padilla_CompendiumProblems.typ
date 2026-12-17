#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

= Compendium Problem 1
#qa(auth: "PADILLA, KLEX FELOUISE")[
  *Source:* Trench, _Elementary Differential Equations
  with Boundary Value Problems_, Section 11.2,
  Exercise Set 11.2.3., Item 21.

  Find the Fourier series of
  $ f(x) = (x - pi) cos x $
  on $[-pi, pi]$.

][
  *Solution.*

  We will follow the procedure for constructing a generalized Fourier series discussed in Section 4 of Mini-Arc 3.2, considering the ordinary Fourier series as a special case.

  *Step 1: Identify the Sturm-Liouville system.*

  The ordinary Fourier series arises from the periodic Sturm-Liouville system
  
  $ y'' + lambda y = 0, quad -pi <= x <= pi, $
  
  $ y(-pi) = y(pi), quad y'(-pi) = y'(pi). $
  
  Comparing this with the Sturm-Liouville form
  
  $ (p y')' + q y + lambda r y = 0, $
  
  we obtain $p(x) = 1$, $q(x) = 0$, and the weight
  function $r(x) = 1$ on the interval
  $[a, b] = [-pi, pi]$.
  
  Hence, the weighted inner product is
  
  $ chevron.l u, v chevron.r_r =
    integral_(-pi)^pi u(x) v(x) d x. $

  *Step 2: Establish the eigenfunctions and Fourier coefficient formulas.*

  The eigenvalues and eigenfunctions of this system are $ lambda_0 = 0: quad y_0(x) = 1, $  $ lambda_n = n^2: quad y_n(x) = cos n x "  and  " sin n x, quad n = 1, 2, 3, dots $
  
  Their weighted inner products with themselves are
  $ chevron.l 1, 1 chevron.r_r = 2 pi, quad
    chevron.l cos n x, cos n x chevron.r_r = pi, quad
    chevron.l sin n x, sin n x chevron.r_r = pi. $
    
  Applying the generalized coefficient formula
  $c_n = chevron.l f, y_n chevron.r_r \/ chevron.l y_n, y_n chevron.r_r$
  to each eigenfunction gives
  $ a_0 = 1/pi chevron.l f, 1 chevron.r_r, quad
    a_n = 1/pi chevron.l f, cos n x chevron.r_r, quad
    b_n = 1/pi chevron.l f, sin n x chevron.r_r, $
  where the constant term of the series is
  $c_0 = chevron.l f, 1 chevron.r_r \/ (2 pi) = a_0 \/ 2$. Thus
  $ f(x) tilde a_0 / 2 + sum_(n=1)^infinity
    (a_n cos n x + b_n sin n x). $

  *Step 3: Identify the even and odd components
  of the function.*

  Write $f(x) = f_e (x) + f_o (x)$, where
  $ f_e (x) = -pi cos x, quad f_o (x) = x cos x. $
  Here $f_e$ is even, since $cos x$ is even, while $f_o$ is odd, as the product of the odd function $x$ and the even function $cos x$. Over the symmetric interval $[-pi, pi]$, the even component can only contribute to the constant and cosine coefficients, while the odd component can only contribute to the sine coefficients.

  *Step 4: Compute the weighted inner products.*

  *4.1. Constant term*

  $ chevron.l f, 1 chevron.r_r
    = integral_(-pi)^pi x cos x d x
      - pi integral_(-pi)^pi cos x d x
    = 0 - pi [sin x]_(-pi)^pi = 0. $
  The first integral vanishes because its integrand is odd.

  *4.2. Cosine terms*

  The odd component $x cos x$ integrates to zero against the
  even function $cos n x$, so only $f_e$ contributes:
  $ chevron.l f, cos n x chevron.r_r
    = -pi integral_(-pi)^pi cos x cos n x d x
    = -pi chevron.l cos x, cos n x chevron.r_r. $
  By orthogonality of the cosines, this equals $-pi^2$
  when $n = 1$ and $0$ for every $n >= 2$:
  $ chevron.l f, cos n x chevron.r_r =
    cases(-pi^2 quad "if" n = 1, 0 quad "if" n >= 2.) $

  *4.3. Sine terms*

  The even component $-pi cos x$ integrates to zero against the
  odd function $sin n x$, so only $f_o$ contributes. Since
  the integrand is even,
  $ chevron.l f, sin n x chevron.r_r
    = integral_(-pi)^pi x cos x sin n x d x
    = 2 integral_0^pi x cos x sin n x d x. $
  Using the product-to-sum identity
  $cos x sin n x = 1/2 [sin((n+1) x) + sin((n-1) x)]$,
  $ chevron.l f, sin n x chevron.r_r
    = integral_0^pi x sin((n+1) x) d x
      + integral_0^pi x sin((n-1) x) d x. $
  By integration by parts, for any integer $m >= 1$,
  $ integral_0^pi x sin m x d x
    = [-(x cos m x) / m]_0^pi + 1/m integral_0^pi cos m x d x
    = -(pi (-1)^m) / m + [sin m x / m^2]_0^pi
    = -(pi (-1)^m) / m, $
  while for $m = 0$ the integral is $0$.

  *Case 1: $n = 1$.*

  The second integral has $m = 0$ and vanishes, leaving
  $ chevron.l f, sin x chevron.r_r
    = integral_0^pi x sin 2 x d x
    = -(pi (-1)^2) / 2 = -pi / 2. $

  *Case 2: $n >= 2$.*

  Both $m = n + 1$ and $m = n - 1$ are positive, so
  $ chevron.l f, sin n x chevron.r_r
    &= -(pi (-1)^(n+1)) / (n+1) - (pi (-1)^(n-1)) / (n-1) \
    &= pi (-1)^n (1/(n+1) + 1/(n-1))
     = (2 pi n (-1)^n) / (n^2 - 1). $

  *Step 5: Compute the Fourier coefficients.*

  Dividing by the norms from Step 2 (equivalently, applying
  the formulas for $a_0$, $a_n$, $b_n$):
  $ a_0 = 1/pi (0) = 0, $
  $ a_n = 1/pi chevron.l f, cos n x chevron.r_r =
    cases(-pi quad "if" n = 1, 0 quad "if" n >= 2,) $
  $ b_n = 1/pi chevron.l f, sin n x chevron.r_r =
    cases(-1/2 quad "if" n = 1, (2 n (-1)^n) / (n^2 - 1) quad "if" n >= 2.) $

  *Step 6: Construct the Fourier series.*

  Substituting these coefficients into
  $f(x) tilde a_0 \/ 2 + sum_(n=1)^infinity (a_n cos n x + b_n sin n x)$
  and separating the $n = 1$ terms, we obtain:

  #solution-box[
    $ f(x) tilde -pi cos x - 1/2 sin x
      + sum_(n=2)^infinity (2 n (-1)^n) / (n^2 - 1) sin n x. $
  ]
]


#pagebreak()
= Compendium Problem 2
#qa(auth: "PADILLA, KLEX FELOUISE")[
  *Source:* Trench, _Elementary Differential Equations with Boundary Value Problems_, Section 11.2, Exercise Set 11.2.3, Item 23.
 
  Find the Fourier series of $ f(x) = sin k x, quad k in RR without ZZ, $ on $[-pi, pi]$.
 
][
  *Solution.*
 
  Using the ordinary Fourier coefficient formulas
  established in Compendium Problem 1, we construct
  the Fourier series of the given function.
 
  *Step 1: Establish the Fourier series representation.*
 
  The ordinary Fourier series of $f$ on $[-pi, pi]$ is
  $ f(x) tilde a_0 / 2 + sum_(n=1)^infinity
    (a_n cos n x + b_n sin n x), $
  where, as in Compendium Problem 1,
  $ a_0 = 1/pi chevron.l f, 1 chevron.r_r, quad
    a_n = 1/pi chevron.l f, cos n x chevron.r_r, quad
    b_n = 1/pi chevron.l f, sin n x chevron.r_r, $
  with weight function $r(x) = 1$.
 
  *Step 2: Use odd symmetry to eliminate the constant
  and cosine coefficients.*
 
  Since $sin k x$ is an odd function of $x$, it is orthogonal
  over $[-pi, pi]$ to the even functions $1$ and $cos n x$.
  Hence
  $ a_0 = 0, quad a_n = 0 quad (n = 1, 2, 3, dots), $
  and only the sine terms remain.
 
  *Step 3: Compute the sine coefficients using
  product-to-sum identities.*
 
  Since the integrand $sin k x sin n x$ is even,
  $ chevron.l f, sin n x chevron.r_r
    = integral_(-pi)^pi sin k x sin n x d x
    = 2 integral_0^pi sin k x sin n x d x. $
  Using the product-to-sum identity
  $sin k x sin n x = 1/2 [cos((k-n) x) - cos((k+n) x)]$,
  $ chevron.l f, sin n x chevron.r_r
    = integral_0^pi [cos((k-n) x) - cos((k+n) x)] d x
    = (sin((k-n) pi)) / (k-n) - (sin((k+n) pi)) / (k+n). $
  Here the divisions are valid because $k in.not ZZ$
  implies $k plus.minus n eq.not 0$ for every integer $n$.
 
  Using the angle-addition formulas together with
  $sin n pi = 0$ and $cos n pi = (-1)^n$,
  $ sin((k-n) pi) = sin k pi cos n pi - cos k pi sin n pi
    = (-1)^n sin k pi, $
  $ sin((k+n) pi) = sin k pi cos n pi + cos k pi sin n pi
    = (-1)^n sin k pi. $
 
  *Step 4: Simplify the resulting coefficients.*
 
  Substituting,
  $ chevron.l f, sin n x chevron.r_r
    = (-1)^n sin k pi (1/(k-n) - 1/(k+n))
    = (2 n (-1)^n sin k pi) / (k^2 - n^2). $
  Dividing by $chevron.l sin n x, sin n x chevron.r_r = pi$,
  $ b_n = 1/pi chevron.l f, sin n x chevron.r_r
    = (2 n (-1)^n sin k pi) / (pi (k^2 - n^2)). $
 
  *Step 5: Construct the Fourier series.*
 
  Substituting $a_0 = a_n = 0$ and the above $b_n$ into the
  Fourier series, we obtain:
 
  #solution-box[
    $ sin k x tilde (2 sin k pi) / pi
      sum_(n=1)^infinity (-1)^n n / (k^2 - n^2) sin n x. $
  ]
]

#pagebreak()
= Remix Problem: Fourier Series Representations of Non-integer Frequency Modulated Functions

#qa(auth: "PADILLA, KLEX FELOUISE")[
  Consider the function
  $ f(x) = (x - pi) cos(k x), quad k in RR \\ ZZ, $

  defined on the interval $[-pi, pi]$.

  A. Determine the Fourier series representation of $f(x)$ for an arbitrary non-integer $k$.

  B. Obtain the explicit Fourier series representation for $k = 3/2$ by simplifying the coefficients derived in part A.
][
  *Solution.*

  *Step A1. Establish the Fourier series representation.*

  The ordinary Fourier series of $f$ on $[-pi, pi]$ is
  $ f(x) tilde a_0 / 2 + sum_(n=1)^infinity
    (a_n cos n x + b_n sin n x), $
  where, as in Compendium Problem 1,
  $ a_0 = 1/pi chevron.l f, 1 chevron.r_r, quad
    a_n = 1/pi chevron.l f, cos n x chevron.r_r, quad
    b_n = 1/pi chevron.l f, sin n x chevron.r_r. $

  *Step A2. Identify even and odd components.*

  Write $f(x) = f_e (x) + f_o (x)$, where
  $ f_e (x) = -pi cos k x, quad f_o (x) = x cos k x. $
  The component $f_e$ is even, and $f_o$ is odd, being the product of the odd function $x$ and the even function $cos k x$. Hence $f_e$ contributes only to $a_0$ and $a_n$, while $f_o$ contributes only to $b_n$.

  *Step A3. Derive the constant coefficient $a_0$.*

  Only $f_e$ contributes:
  $ a_0 = 1/pi integral_(-pi)^pi (-pi cos k x) d x
    = -[(sin k x) / k]_(-pi)^pi
    = -(2 sin k pi) / k. $

  *Step A4. Derive the cosine coefficients $a_n$.*

  Only $f_e$ contributes, and the integrand is even:
  $ a_n = -integral_(-pi)^pi cos k x cos n x d x
    = -2 integral_0^pi cos k x cos n x d x. $
  Using $cos k x cos n x = 1/2 [cos((k-n) x) + cos((k+n) x)]$,
  $ a_n = -[(sin((k-n) pi)) / (k-n) + (sin((k+n) pi)) / (k+n)]. $
  The divisions are valid because $k in.not ZZ$. Since
  $sin((k plus.minus n) pi) = (-1)^n sin k pi$,
  $ a_n = -(-1)^n sin k pi (1/(k-n) + 1/(k+n))
    = -(2 k (-1)^n sin k pi) / (k^2 - n^2). $

  *Step A5. Derive the sine coefficients $b_n$.*

  Only $f_o$ contributes, and the integrand is even:
  $ b_n = 1/pi integral_(-pi)^pi x cos k x sin n x d x
    = 1/pi integral_0^pi x [sin((n+k) x) + sin((n-k) x)] d x, $
  using $cos k x sin n x = 1/2 [sin((n+k) x) + sin((n-k) x)]$.
  By integration by parts, for $m != 0$,
  $ integral_0^pi x sin m x d x
    = -(pi cos m pi) / m + (sin m pi) / m^2. $
  For $m = n + k$ and $m = n - k$ (both nonzero since $k in.not ZZ$), we have
  $ cos((n+k) pi) = cos((n-k) pi) = (-1)^n cos k pi, $
  $ sin((n+k) pi) = (-1)^n sin k pi, quad
    sin((n-k) pi) = -(-1)^n sin k pi. $
  Therefore
  $ pi b_n
    = -pi (-1)^n cos k pi (1/(n+k) + 1/(n-k))
      + (-1)^n sin k pi (1/(n+k)^2 - 1/(n-k)^2). $
  Using
  $1/(n+k) + 1/(n-k) = (2 n) / (n^2 - k^2)$ and
  $1/(n+k)^2 - 1/(n-k)^2 = -(4 n k) / (n^2 - k^2)^2$,
  $ b_n = (-1)^n [ (2 n cos k pi) / (k^2 - n^2)
    - (4 n k sin k pi) / (pi (k^2 - n^2)^2) ]. $

  *Step A6. Construct the general Fourier series.*

  Substituting the coefficients into the series of Step A1
  (note $a_0 \/ 2 = -(sin k pi) \/ k$), we obtain:

  #solution-box[
    $ f(x) tilde -(sin k pi) / k
      + sum_(n=1)^infinity (-1)^n [
        -(2 k sin k pi) / (k^2 - n^2) cos n x
        + ((2 n cos k pi) / (k^2 - n^2)
          - (4 n k sin k pi) / (pi (k^2 - n^2)^2)) sin n x
      ]. $
  ]

  *Step B1. Substitute $k = 3/2$ into the coefficients.*

  For $k = 3/2$, we have $sin k pi = sin(3 pi \/ 2) = -1$, $cos k pi = cos(3 pi \/ 2) = 0$, and $k^2 = 9/4$. Thus
  $ a_0 = -(2 (-1)) / (3 \/ 2) = 4/3, $
  $ a_n = -(2 (3 \/ 2) (-1)^n (-1)) / (9 \/ 4 - n^2)
    = (3 (-1)^n) / (9 \/ 4 - n^2), $
  $ b_n = (-1)^n [0 + (4 n (3 \/ 2)) / (pi (9 \/ 4 - n^2)^2)]
    = (6 n (-1)^n) / (pi (9 \/ 4 - n^2)^2). $

  *Step B2. Simplify the coefficients.*

  Multiplying numerator and denominator by $4$ in $a_n$ and by $16$ in $b_n$,
  $ a_n = (12 (-1)^n) / (9 - 4 n^2), quad
    b_n = (96 n (-1)^n) / (pi (4 n^2 - 9)^2). $
  Since $a_0 \/ 2 = 2/3$, the series for $k = 3/2$ is:

  #solution-box[
    $ f(x) tilde 2/3 + sum_(n=1)^infinity (-1)^n [
      12 / (9 - 4 n^2) cos n x
      + (96 n) / (pi (4 n^2 - 9)^2) sin n x ]. $
  ]
]
