#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

//
// TAKING ITEM 22 AND 24 FROM HERE:
// https://math.libretexts.org/Bookshelves/Differential_Equations/Elementary_Differential_Equations_with_Boundary_Value_Problems_(Trench)/11%3A_Boundary_Value_Problems_and_Fourier_Expansions/11.02%3A_Fourier_Series_I/11.2E%3A_Fourier_Series_I_(Exercises)

= Compendium Problem 1
#qa(auth: "PACTOLIN, RENZ SERGIO")[
  *Source:* Trench, _Elementary Differential Equations
  with Boundary Value Problems_ (LibreText), Section 11.2,
  Exercise Set 11.2.3., Item 22.

  *Given this eqn:*
  
$
sum_(n=0)^infinity 1/(n^2+1)
= (pi coth pi - 1)/2
$

Find the Fourier series of: $f(x) = (x-pi) sin x
quad "on" [-pi, pi].
$
  
][
  Step 1: Identify the Sturm-Liouville system.

$ y'' + lambda y = 0, quad -pi <= x <= pi, $

$ y(-pi) = y(pi), quad y'(-pi) = y'(pi). $

$ (p y')' + q y + lambda r y = 0 $

Thus, $p(x) = 1$, $q(x) = 0$, and $r(x) = 1$.

$ chevron.l u, v chevron.r_r =
  integral_(-pi)^pi u(x) v(x) d x. $

Step 2: Establish the eigenfunctions and Fourier coefficient formulas.

$ lambda_0 = 0: quad y_0(x) = 1, $

$ lambda_n = n^2: quad
  y_n(x) = cos n x " and " sin n x,
  quad n = 1, 2, 3, dots $

$ chevron.l 1, 1 chevron.r_r = 2 pi, $

$ chevron.l cos n x, cos n x chevron.r_r = pi, $

$ chevron.l sin n x, sin n x chevron.r_r = pi. $

$ a_0 = 1/pi chevron.l f, 1 chevron.r_r, $

$ a_n = 1/pi chevron.l f, cos n x chevron.r_r, $

$ b_n = 1/pi chevron.l f, sin n x chevron.r_r. $

$ f(x) tilde a_0 / 2 + sum_(n=1)^infinity
  (a_n cos n x + b_n sin n x). $

Step 3: Identify the even and odd components.

$ f(x) = f_e(x) + f_o(x), $

$ f_e(x) = x sin x, quad f_o(x) = -pi sin x. $

Step 4: Compute the weighted inner products.

4.1. Constant term

$ chevron.l f, 1 chevron.r_r
  = integral_(-pi)^pi (x - pi) sin x d x
  = 2 integral_0^pi x sin x d x
  = 2 [ -x cos x + sin x ]_0^pi
  = 2 pi. $

4.2. Cosine terms

$ chevron.l f, cos n x chevron.r_r
  = 2 integral_0^pi x sin x cos n x d x. $

$ sin x cos n x
  = 1/2 [sin((n+1)x) + sin((1-n)x)] $

$ chevron.l f, cos n x chevron.r_r
  = integral_0^pi x sin((n+1)x) d x
    + integral_0^pi x sin((1-n)x) d x. $

$ integral_0^pi x sin(m x) d x
  = -(pi cos(m pi))/m + (sin(m pi))/m^2
  = -(pi (-1)^m)/m. $

For $n = 1$:

$ chevron.l f, cos x chevron.r_r
  = integral_0^pi x sin(2x) d x
  = -pi/2. $

For $n >= 2$:

$ chevron.l f, cos n x chevron.r_r
  &= -(pi (-1)^(n+1))/(n+1)
     -(pi (-1)^(n-1))/(1-n) \
  &= (2 pi (-1)^(n+1))/(n^2 - 1). $

4.3. Sine terms

$ chevron.l f, sin n x chevron.r_r
  = -pi integral_(-pi)^pi sin x sin n x d x. $

$ chevron.l f, sin n x chevron.r_r = -pi^2,
  quad n = 1. $

$ chevron.l f, sin n x chevron.r_r = 0,
  quad n != 1. $

Step 5: Compute the Fourier coefficients.

$ a_0 = 1/pi (2 pi) = 2, $

$ a_1 = 1/pi (-pi/2) = -1/2, $

$ a_n = (2 (-1)^(n+1))/(n^2 - 1),
  quad n >= 2, $

$ b_1 = 1/pi (-pi^2) = -pi, $

$ b_n = 0, quad n != 1. $

Step 6: Construct the Fourier series.

#box(
  $
  (x - pi) sin x
  &= 1 - 1/2 cos x - pi sin x \
  &quad + 2 sum_(n=2)^infinity
    ((-1)^(n+1))/(n^2 - 1) cos("nx")
  $
)
]

#pagebreak()
= Compendium Problem 2
#qa(auth: "PACTOLIN, RENZ SERGIO")[
  *Source:* Trench, _Elementary Differential Equations
  with Boundary Value Problems_ (LibreText), Section 11.2,
  Exercise Set 11.2.3., Item 24.

  Find the Fourier series of:

  $ f(x) = cos(k x), quad k in RR \\ ZZ,
    quad "on" [-pi, pi]. $
][
  Step 1: Identify the Sturm-Liouville system.

  $ y'' + lambda y = 0, quad -pi <= x <= pi, $

  $ y(-pi) = y(pi), quad y'(-pi) = y'(pi). $

  $ (p y')' + q y + lambda r y = 0 $

  Thus, $p(x) = 1$, $q(x) = 0$, and $r(x) = 1$.

  $ chevron.l u, v chevron.r_r =
    integral_(-pi)^pi u(x) v(x) d x. $

  Step 2: Establish the eigenfunctions and Fourier coefficient formulas.

  $ lambda_0 = 0: quad y_0(x) = 1, $

  $ lambda_n = n^2: quad
    y_n(x) = cos n x " and " sin n x,
    quad n = 1, 2, 3, dots $

  $ chevron.l 1, 1 chevron.r_r = 2 pi, $

  $ chevron.l cos n x, cos n x chevron.r_r = pi, $

  $ chevron.l sin n x, sin n x chevron.r_r = pi. $

  $ a_0 = 1/pi chevron.l f, 1 chevron.r_r, $

  $ a_n = 1/pi chevron.l f, cos n x chevron.r_r, $

  $ b_n = 1/pi chevron.l f, sin n x chevron.r_r. $

  $ f(x) tilde a_0 / 2 + sum_(n=1)^infinity
    (a_n cos n x + b_n sin n x). $

  Step 3: Identify the even and odd components.

  $ f(x) = f_e(x) + f_o(x), $

  $ f_e(x) = cos(k x), quad f_o(x) = 0. $

  Step 4: Compute the weighted inner products.

  4.1. Constant term

  $ chevron.l f, 1 chevron.r_r
    = integral_(-pi)^pi cos(k x) d x
    = [sin(k x)/k]_(-pi)^pi
    = (2 sin(k pi))/k. $

  4.2. Cosine terms

  $ chevron.l f, cos n x chevron.r_r
    = integral_(-pi)^pi cos(k x) cos(n x) d x
    = 2 integral_0^pi cos(k x) cos(n x) d x. $

  $ cos(k x) cos(n x)
    = 1/2 [cos((k-n)x) + cos((k+n)x)] $

  $ chevron.l f, cos n x chevron.r_r
    = integral_0^pi cos((k-n)x) d x
      + integral_0^pi cos((k+n)x) d x
    = sin((k-n)pi)/(k-n)
      + sin((k+n)pi)/(k+n). $

  Since $k$ is not an integer,

  $ sin((k-n)pi) = (-1)^n sin(k pi), $

  $ sin((k+n)pi) = (-1)^n sin(k pi). $

  $ chevron.l f, cos n x chevron.r_r
    &= (-1)^n sin(k pi)
      (1/(k-n) + 1/(k+n)) \
    &= (2 k (-1)^n sin(k pi))/(k^2-n^2). $

  4.3. Sine terms

  $ chevron.l f, sin n x chevron.r_r
    = integral_(-pi)^pi cos(k x) sin(n x) d x
    = 0. $

  Step 5: Compute the Fourier coefficients.

  $ a_0 = 1/pi (2 sin(k pi)/k)
    = (2 sin(k pi))/(pi k), $

  $ a_n = 1/pi (2 k (-1)^n sin(k pi)/(k^2-n^2))
    = (2 k (-1)^n sin(k pi))/(pi (k^2-n^2)), $

  $ b_n = 0. $

  Step 6: Construct the Fourier series.

  #box(
    $
    cos(k x)
    &= (sin(k pi))/(pi k) \
    &quad + (2 k sin(k pi))/pi
      sum_(n=1)^infinity
      (-1)^n/(k^2-n^2) cos("nx")
    $
  )
]

#pagebreak()
= Remix Problem: Fourier Series of a Frequency-Modulated Rectangular Pulse

#qa(auth: "PACTOLIN, RENZ SERGIO")[
  Consider the function

$ f(x) = cases(
  cos(k x) "," "if" -pi/2 <= x <= pi/2,
  0"," "otherwise",
) $
  where $k in RR \\ ZZ$, defined on the interval $[-pi, pi]$ and extended periodically.

  Determine the Fourier series representation of $f(x)$, expressing the coefficients in terms of $k$.
][
  Step 1: Establish the Fourier series representation.

  $ f(x) tilde a_0 / 2 + sum_(n=1)^infinity
    (a_n cos n x + b_n sin n x). $

  $ a_0 = 1/pi chevron.l f, 1 chevron.r_r, $

  $ a_n = 1/pi chevron.l f, cos n x chevron.r_r, $

  $ b_n = 1/pi chevron.l f, sin n x chevron.r_r. $

  Step 2: Identify the even and odd components.

  $ f(x) = f_e(x) + f_o(x), $

  $ f_e(x) = f(x), quad f_o(x) = 0. $

  Since $f(x)$ is even, only the constant and cosine coefficients contribute. Hence,

  $ b_n = 0. $

  Step 3: Compute the constant coefficient.

  $ a_0
    = 1/pi integral_(-pi/2)^(pi/2) cos(k x) d x
    = 1/pi [sin(k x)/k]_(-pi/2)^(pi/2)
    = (2 sin(k pi/2))/(pi k). $

  Step 4: Compute the cosine coefficients.

  $ a_n
    = 1/pi integral_(-pi/2)^(pi/2)
      cos(k x) cos(n x) d x
    = 2/pi integral_0^(pi/2)
      cos(k x) cos(n x) d x. $

  Using the product-to-sum identity,

  $ cos(k x) cos(n x)
    = 1/2 [cos((k-n)x) + cos((k+n)x)], $

  $ a_n
    = 1/pi integral_0^(pi/2)
      [cos((k-n)x) + cos((k+n)x)] d x. $

  $ a_n
    = 1/pi [
      sin((k-n)pi/2)/(k-n)
      + sin((k+n)pi/2)/(k+n)
    ]. $

  Combining the fractions,

  $ a_n
    = 1/pi [
      ((k+n) sin((k-n)pi/2)
      + (k-n) sin((k+n)pi/2))
      /(k^2-n^2)
    ]. $

  Step 5: Construct the Fourier series.

  Substituting the coefficients into the Fourier series, we obtain:

  #box(
    $
    f(x)
    &= (sin(k pi/2))/(pi k) \
    &quad + sum_(n=1)^infinity 1/pi [
      ((k+n) sin((k-n)pi/2)
      + (k-n) sin((k+n)pi/2))
      /(k^2-n^2)
    ] cos("nx")
    $
  )
]