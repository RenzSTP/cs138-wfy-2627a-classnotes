#import "../assets.typ": qa, note

#set par(justify: true)
#set math.equation(numbering: "(1)")
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")


= Reference Problems

== Compendium Problem 1

#qa(auth: "ALBANO, ELLIOT XANDER")[
  *Source:* Trench, _Elementary Differential Equations with Boundary Value Problems_,
  Section 11.2, Exercise Set 11.2.3, Item 20(a, b).

  a. Find the fourier series of $f(x) = e^x$ on $[-pi, pi]$

  b. Deduce from $(a)$ that $ sum_ (n = 1)^infinity 1/(n^2 + 1) = (pi coth pi - 1)/ 2 $

  Sidenote: The original had a Typo it should be $n = 1$
][Solution:
  Note that $e^x$ is not an odd function, nor an even function. 

  Note that $L = pi$

  So, the Fourier series used will be 

  $ F(x) = a_0 + sum_(n = 1)^infinity (a_n cos(n x) + b_n sin(n x)) $

  We first get the constant term $a_0$:

  $a_0 = (1/(2pi)) (integral_(-pi)^pi e^x d x)$

  $a_0 = (1/(2pi)) (e^x |_(x = -pi)^(x = pi))$

  $a_0 = (1/(2pi)) (e^(pi) - e^(-pi))$

  Cosine Coefficient:

  $a_n = (1/pi) (integral_(-pi)^pi e^x cos(n x) d x)$

  Getting this integral,

  $integral e^x cos(n x) d x$

  By IBP,

  $= cos(n x) e^x - integral -(n) sin(n x) e^x d x$

  $= cos(n x) e^x + n integral sin(n x) e^x d x$

  Getting this integral by IBP, we get

  $integral sin(n x) e^x d x$

  $= sin(n x) e^x - integral (n) cos(n x) e^x d x$

  $= sin(n x) e^x - n integral cos(n x) e^x d x$

  Substitute this back in $integral sin(n x) e^x d x$

  $integral e^x cos(n x) d x = cos(n x) e^x + n (sin(n x) e^x - n integral cos(n x) e^x d x)$

  Let $G = integral e^x cos(n x) d x$

  $G = cos(n x) e^x + n (sin(n x) e^x) - n^2 G$

  $(n^2 + 1) G = cos(n x) e^x + n (sin(n x) e^x)$

  $G = (cos(n x) e^x) / (n^2 + 1) + (n (sin(n x) e^x)) / (n^2 + 1)$

  $G |_(x = -pi)^(x = pi) = (cos(n pi) e^pi) / (n^2 + 1) + (n (sin(n pi) e^pi)) / (n^2 + 1) - ((cos(n (-pi)) e^(-pi)) / (n^2 + 1) + (n (sin(n (-pi)) e^(-pi))) / (n^2 + 1))$

  Note that $sin(n pi) = 0$, $cos(-n pi) = cos(n pi)$

  $G |_(x = -pi)^(x = pi) = (cos(n pi) e^pi) / (n^2 + 1) + (n (0 e^pi)) / (n^2 + 1) - ((cos(n pi) e^(-pi)) / (n^2 + 1) + (n (0 e^(-pi))) / (n^2 + 1))$

  $G |_(x = -pi)^(x = pi) = (cos(n pi) e^pi) / (n^2 + 1) - (cos(n pi) e^(-pi)) / (n^2 + 1)$

  $a_n = (G |_(x = -pi)^(x = pi)) / pi$

  $a_n = ((cos(n pi) e^pi) / (n^2 + 1) - (cos(n pi) e^(-pi)) / (n^2 + 1)) / pi$

  $a_n = cos(n pi) / ((n^2 + 1)pi) (e^pi - e^(-pi))$

  Now, we perform the same computation for $b_n$

  $b_n = (1/pi) (integral_(-pi)^pi e^x sin(n x) d x)$

  $integral e^x sin(n x) d x$

  By IBP,

  $= sin(n x) e^x - integral (n) cos(n x) e^x d x$

  $= sin(n x) e^x - n integral cos(n x) e^x d x$

  Getting this integral by IBP, we get

  $integral cos(n x) e^x d x$

  $= cos(n x) e^x - integral (n) (-sin(n x)) e^x d x$

  $= cos(n x) e^x + n integral sin(n x) e^x d x$

  Substitute this back in $integral cos(n x) e^x d x$

  $integral e^x sin(n x) d x = sin(n x) e^x - n (cos(n x) e^x + n integral sin(n x) e^x d x)$

  $integral e^x sin(n x) d x = sin(n x) e^x - n cos(n x) e^x - n^2 integral sin(n x) e^x d x$

  Let $H = integral e^x cos(n x) d x$

  $H = sin(n x) e^x - n (cos(n x) e^x) - n^2 H$

  $(n^2 + 1) H = sin(n x) e^x - n (cos(n x) e^x)$

  $H = (sin(n x) e^x - n (cos(n x) e^x)) / (n^2 + 1)$

  $H |_(x = -pi)^(x = pi) = ((sin(n pi) cosh(pi) - n (cos(n pi) e^pi)) / (n^2 + 1)) - ((sin(n (-pi)) e^(-pi) - n (cos(n (-pi)) e^(-pi))) / (n^2 + 1))$

  Note that $sin(n pi) = 0$, $cos(-n pi) = cos(n pi)$

  $H |_(x = -pi)^(x = pi) = ((0 e^pi - n (cos(n pi) e^pi)) / (n^2 + 1)) - ((0) e^(-pi) - n (cos(n (pi)) e^(-pi))) / (n^2 + 1))$

  $H |_(x = -pi)^(x = pi) = -(n (cos(n pi) e^pi)) / (n^2 + 1) + (n (cos(n (pi)) e^(-pi))) / (n^2 + 1)$

  $H |_(x = -pi)^(x = pi) = (n (cos(n pi))) / (n^2 + 1) (- e^pi + e^(-pi)) $

  $b_n  = (H |_(x = -pi)^(x = pi)) / pi$

  $b_n = (n (cos(n pi))) / (pi (n^2 + 1)) (- e^pi + e^(-pi))$

  So, 

  $a_0 = (1/(2pi)) (e^(pi) - e^(-pi))$
  
  $a_n = cos(n pi) / ((n^2 + 1)pi) (e^pi - e^(-pi))$ (for $n != 0$)

  $b_n = (n (cos(n pi))) / (pi (n^2 + 1)) (- e^pi + e^(-pi))$

  *Answer for A:*

  So, our Fourier series is now
  
  $ F(x) = (1/(2pi)) (e^(pi) - e^(-pi)) + sum_(n = 1)^infinity (a_n cos(n x) + b_n sin(n x)) $

  with 

  $a_n = cos(n pi) / ((n^2 + 1)pi) (e^pi - e^(-pi))$ (for $n != 0$)

  $b_n = (n (cos(n pi))) / (pi (n^2 + 1)) (- e^pi + e^(-pi))$

  *Solving for B*

  By Theorem 11.2.4 of Trench's Elementary Differential Equations with Boundary Value Problems:

  $F(pi) = (f(pi) + f(-pi)) / 2$

  $F(pi) = (e^pi + e^(-pi)) / 2 = cosh(pi)$

  $ cosh(pi) = (1/(2pi)) (e^(pi) - e^(-pi)) + sum_(n = 1)^infinity (a_n cos(n pi) + b_n sin(n pi)) $

  Note that $sin (n pi) = 0$

  $ cosh(pi) = (1/(2pi)) (e^(pi) - e^(-pi)) + sum_(n = 1)^infinity (a_n cos(n pi) + b_n (0)) $

  $ cosh(pi) = (1/(2pi)) (e^(pi) - e^(-pi)) + sum_(n = 1)^infinity (a_n cos(n pi)) $

  Note that $cos (n pi) = (-1)^n$

  $ cosh(pi) = (1/(2pi)) (e^(pi) - e^(-pi)) + sum_(n = 1)^infinity (a_n (-1)^n) $

  $a_n = (-1)^n / ((n^2 + 1)pi) (e^pi - e^(-pi))$ (for $n != 0$)

  $a_n (-1)^n = (-1^n) ((-1)^n / ((n^2 + 1)pi) (e^pi - e^(-pi)))$

  $a_n (-1)^n = 1 / ((n^2 + 1)pi) (e^pi - e^(-pi))$

  So, now

  $ cosh(pi) = (1/(2pi)) (e^(pi) - e^(-pi)) + sum_(n = 1)^infinity 1 / ((n^2 + 1)pi) (e^pi - e^(-pi)) $

  Divide both sides by $sinh(pi) = (e^pi - e^(-pi)) / 2$

  $ coth(pi) = (1/(pi))+ sum_(n = 1)^infinity 2 / ((n^2 + 1)pi) $

  $ coth(pi) = (1/(pi))+ (2/pi) sum_(n = 1)^infinity 1 / ((n^2 + 1)) $

  $ coth(pi) - 1 / pi =  (2/pi) sum_(n = 1)^infinity 1 / ((n^2 + 1)) $

   $ (pi coth(pi) - 1) / 2 =   sum_(n = 1)^infinity 1 / ((n^2 + 1)) $

   Therefore, this is true, and we are done. $square.filled$
]

#pagebreak()

== Compendium Problem 2:

#qa(auth: "ALBANO, ELLIOT XANDER")[
  *Source:* Trench, _Elementary Differential Equations with Boundary Value Problems_,
  Section 11.2, Exercise Set 11.2.3, Item 28.

 Show that if $f$ is integrable on $[-L, L]$ and $ f(x + L) = -f(x)"          "-L < x < 0 $ (Figure 11.2.9), then the Fourier Series has the form $ sum_(n = 1)^infinity (A_n cos(((2n-1)pi x)/L) + B_n sin(((2n-1)pi x)/L)) $

 where $A_n = 2 / L integral_0^L f(x) cos (((2n-1)pi x)/(L))$ and $B_n = 2 / L integral_0^L f(x) sin (((2n-1)pi x)/(L))$
][Solution:

Note that by the Fourier series:

$ F(x) = a_0 + sum_(n = 1)^(infinity) a_n cos((n pi x) / L) + b_n sin((n pi x) / L) $

First, we compute $a_0$

$2L a_0 =  integral_(-L)^L f(x) d x$

$2L a_0 = integral_(-L)^0 f(x) d x + integral_(0)^L f(x) d x$

$2L a_0 = integral_(0)^L f(x - L) d x + integral_(0)^L f(x) d x$

Note that by the given $f(x - L) = -f(x)$

$2L a_0 = integral_(0)^L -f(x) d x + integral_(0)^L f(x) d x$

$2L a_0 = integral_(0)^L -f(x)  + f(x) d x$

$2L a_0 = integral_(0)^L 0 d x$

$2L a_0 = 0$

$a_0 = 0$

Now, we compute $a_n$

$L a_n = integral_(-L)^L f(x) cos((n pi x) / L) d x$

$L a_n = integral_(-L)^0 f(x) cos((n pi x) / L) d x + integral_(0)^L f(x) cos((n pi x) / L) d x$

$L a_n = integral_(0)^L f(x - L) cos((n pi (x - L)) / L) d x + integral_(0)^L f(x) cos((n pi x) / L) d x$

Note that by the given $f(x - L) = -f(x)$

$L a_n = integral_(0)^L -f(x) cos((n pi (x - L)) / L) d x + integral_(0)^L f(x) cos((n pi x) / L) d x$

$L a_n = integral_(0)^L -f(x) cos((n pi (x - L)) / L) + f(x) cos((n pi x) / L) d x$

$L a_n = integral_(0)^L f(x) (cos((n pi x) / L) - cos((n pi (x - L)) / L)) d x$

$L a_n = integral_(0)^L f(x) (cos((n pi x) / L) - cos((n pi x) / L - n pi)) d x$

If $2 | n$, then $cos((n pi x) / L) - cos((n pi x) / L - n pi) = 0 $

$L a_(2n) = integral_(0)^L f(x) (0) d x$

$L a_(2n) = integral_(0)^L 0 d x$

$L a_(2n) = 0$

$a_(2n) = 0$

If $2 | (n - 1)$ then $cos((n pi x) / L) - cos((n pi x) / L - n pi) = 2 cos((n pi x) / L) $

$L a_(2n-1) = integral_(0)^L f(x) (2 cos(((2n-1) pi x) / L)) d x$

$ a_(2n+1) = (2/L) integral_(0)^L f(x) ( cos((n pi x) / L)) d x$

Now, we compute $b_n$

$L b_n = integral_(-L)^L f(x) sin((n pi x) / L) d x$

$L b_n = integral_(-L)^0 f(x) sin((n pi x) / L) d x + integral_(0)^L f(x) sin((n pi x) / L) d x$

$L b_n = integral_(0)^L f(x - L) sin((n pi (x - L)) / L) d x + integral_(0)^L f(x) sin((n pi x) / L) d x$

Note that by the given $f(x - L) = -f(x)$

$L b_n = integral_(0)^L -f(x) sin((n pi (x - L)) / L) d x + integral_(0)^L f(x) sin((n pi x) / L) d x$

$L b_n = integral_(0)^L -f(x) sin((n pi (x - L)) / L) + f(x) sin((n pi x) / L) d x$

$L b_n = integral_(0)^L f(x) (sin((n pi x) / L) - sin((n pi (x - L)) / L)) d x$

$L b_n = integral_(0)^L f(x) (sin((n pi x) / L) - sin((n pi x) / L - n pi)) d x$

If $2 | n$, then $sin((n pi x) / L) - sin((n pi x) / L - n pi) = 0 $

$L b_(2n) = integral_(0)^L f(x) (0) d x$

$L b_(2n) = integral_(0)^L 0 d x$

$L b_(2n) = 0$

$b_(2n) = 0$

If $2 | (n - 1)$ then $cos((n pi x) / L) - cos((n pi x) / L - n pi) = 2 cos((n pi x) / L) $

$L b_(2n-1) = integral_(0)^L f(x) (2 sin(((2n-1) pi x) / L)) d x$

$ b_(2n-1) = (2/L) integral_(0)^L f(x) ( sin(((2n-1) pi x) / L)) d x$

So our fourier series can be simplified by taking out the even terms because their coefficients are all 0.

$ F(x) =  sum_(n = 1)^(infinity) a_n cos((n pi x) / L) + b_n sin((n pi x) / L) $

Since we only have the odd terms:

$ F(x) =  sum_(n = 1)^(infinity) A_n cos(((2n-1) pi x) / L) + B_n sin(((2n-1) pi x) / L) $

where

$ A_(n) = (2/L) integral_(0)^L f(x) ( cos(((2n-1) pi x) / L)) d x$

$ B_(n) = (2/L) integral_(0)^L f(x) ( sin(((2n-1) pi x) / L)) d x$

This is the desired result. Hence, this is true

$square.filled$
]

#pagebreak()

= Remix Problem

#qa(auth: "ALBANO, ELLIOT XANDER")[
  Problem:

  Given the following piecewise function at $L = 1$

  $ f(x) = cases(
    2x^2 + a x + c x + c - a - 2\, & -1 < x < 0,
    a x^2 + b x - 4c\, & 0 < x < 1
  ) $

  Find $a, b, c$ such that $f(x) = -f(x - 1)$

  From there find the value of the following sequences using the Fourier Series of Cosine and Sine of the function:

  a. $sum_(n=1)^(infinity) (1/(2n-1)^2)$
  
  b. $sum_(n=1)^(infinity) ((-3(pi)^2) / ((2n - 1)) + 8 / ((2n - 1)^3))(-1)^(n) $
  
][Solution:

First, we must set $f(x) = -f(x - 1)$

Note that for every $x$, $0 < x < 1$, $-1 < x - 1 < 0$

Hence, we can set the first piece equal to the second piece.

$f(x) = a x^2 + b x + 4 c$

$f(x - 1) = 2(x - 1)^2 + a(x - 1) + c(x - 1) + c - a - 2$

$= 2(x^2 - 2x + 1) + a x - a + c x - c + c - a - 2$

$= 2x^2 - 4x + 2 + a x - a + c x - c + c - a - 2$

$= 2x^2 - 4x + a x + c x - 2a$

So, 

$f(x) = - f(x - 1)$

$a x^2 + b x - 4 c = - 2x^2 + 4x - a x - c x + 2a$

So, now we get the system of equations to get $a, b, c$ using matching coefficients

$a = -2$

$b = -a - c + 4$

$4c = 2a$

Solving this gives us:

$a = -2$

$c = (2a) / 4 = (2(-2))/4 = 4/4 = -1$

$b = 4 - a - c = 4 - (-2) - (-1) = 7$

$(a, b, c) = (-2, 7, -1)$

So, now our system of equations is

  $ f(x) = cases(
    2x^2 - 3x - 1\, & -1 < x < 0,
    -2 x^2 + 7x - 4\, & 0 < x < 1
  ) $



  
So, now we need to get the coefficients of the respective Fourier series

By the result that we proved previously,

$ F(x) =  sum_(n = 1)^(infinity) A_n cos(((2n-1) pi x) / L) + B_n sin(((2n-1) pi x) / L) $

where

$ A_(n) = (2/L) integral_(0)^L f(x) ( cos(((2n-1) pi x) / L)) d x$

$ B_(n) = (2/L) integral_(0)^L f(x) ( sin(((2n-1) pi x) / L)) d x$

Since $L$ = 1, we can substitute that as follows:

$ F(x) =  sum_(n = 1)^(infinity) A_n cos(((2n-1) pi x)) + B_n sin(((2n-1) pi x)) $

where

$ A_(n) = (2) integral_(0)^L f(x) ( cos(((2n-1) pi x))) d x$

$ B_(n) = (2) integral_(0)^L f(x) ( sin(((2n-1) pi x))) d x$

This means that we only need to integrate the front half.

That is $f(x) = -2 x^2 + 7x - 4$ at $0 < x < 1$

First, let's compute for all of the integrals

$integral cos((2n - 1) pi x) d x$

$= 1 / ((2n - 1) pi) sin((2n - 1) pi x)$

$integral sin((2n - 1) pi x) d x$

$= -1 / ((2n - 1) pi) cos((2n - 1) pi x)$

$integral x cos((2n - 1) pi x) d x$

$= x / ((2n - 1) pi) sin((2n - 1) pi x) - 1 / ((2n - 1) pi) integral sin((2n - 1) pi x) d x$

$= x / ((2n - 1) pi) sin((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 cos((2n - 1) pi x)$

$integral x sin((2n - 1) pi x) d x$

$= -x / ((2n - 1) pi) cos((2n - 1) pi x) + 1 / ((2n - 1) pi) integral cos((2n - 1) pi x) d x$

$= -x / ((2n - 1) pi) cos((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 sin((2n - 1) pi x)$

$integral x^2 cos((2n - 1) pi x) d x$

$= x^2 / ((2n - 1) pi) sin((2n - 1) pi x) - 2 / ((2n - 1) pi) integral x sin((2n - 1) pi x) d x$

$= x^2 / ((2n - 1) pi) sin((2n - 1) pi x) - 2 / ((2n - 1) pi) (-x / ((2n - 1) pi) cos((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 sin((2n - 1) pi x) )$

We can use the previous result for $integral x sin((2n - 1) pi x) d x$

$= x^2 / ((2n - 1) pi) sin((2n - 1) pi x) + 2 / ((2n - 1) pi) (x / ((2n - 1) pi) cos((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 sin((2n - 1) pi x))$

$integral x^2 sin((2n - 1) pi x) d x$

$= -x^2 / ((2n - 1) pi) cos((2n - 1) pi x) + 2 / ((2n - 1) pi) integral x cos((2n - 1) pi x) d x$

Using the previous result of $integral x cos((2n - 1) pi x) d x$

We can get

$= -x^2 / ((2n - 1) pi) cos((2n - 1) pi x) + 2 / ((2n - 1) pi) integral x cos((2n - 1) pi x) d x$

$= -x^2 / ((2n - 1) pi) cos((2n - 1) pi x) + 2 / ((2n - 1) pi) ( x / ((2n - 1) pi) sin((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 cos((2n - 1) pi x))$

Now, using that let's get the respective coefficients

$ A_(n) = (2) integral_(0)^L (-2 x^2 + 7x - 4) ( cos(((2n-1) pi x))) d x$

$ integral_(0)^1 (-2 x^2 + 5x + 4) ( cos(((2n-1) pi x))) d x $


$-2 integral_(0)^1 x^2 cos(((2n-1) pi x)) d x + 7 integral_0^1 x cos(((2n-1) pi x)) d x - 4 integral_0^1 cos(((2n-1) pi x)) d x$

Based on previous computations:

$integral_0^1 x^2 cos((2n-1)pi x) d x = x^2 / ((2n - 1) pi) sin((2n - 1) pi x) + 2 / ((2n - 1) pi) (x / ((2n - 1) pi) cos((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 sin((2n - 1) pi x)) |_0^1$

Note that $sin(n pi) = 0$ for any integer n, so we will remove those first since $x$, $2n - 1$ are both integers.

$= 2 / ((2n - 1) pi) (x / ((2n - 1) pi) cos((2n - 1) pi x)) |_0^1$

$= 2 / ((2n - 1) pi) ((1) / ((2n - 1) pi) cos((2n - 1) pi (1))) - (2 / ((2n - 1) pi) ((0) / ((2n - 1) pi) cos((2n - 1) pi (0))))$

$= -2 / ((2n - 1) pi)^2$

$integral_0^1 x cos(((2n-1) pi x))$

$= x / ((2n - 1) pi) sin((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 cos((2n - 1) pi x) |_0^1$

Removing $sin(x)$ terms for the same reason as earlier

$= (1 / ((2n - 1) pi))^2 cos((2n - 1) pi x) |_0^1$

$= (1 / ((2n - 1) pi))^2 cos((2n - 1) pi (1)) - (1 / ((2n - 1) pi))^2 cos((2n - 1) pi (0)) $

$= -2 (1 / ((2n - 1) pi))^2 $

$integral_0^1 x cos(((2n-1) pi x))$

$= 1 / ((2n - 1) pi) sin((2n - 1) pi x) |_0^1$

$= 0 |_0^1 = 0$

So, 

$-2 integral_(0)^1 x^2 cos(((2n-1) pi x)) d x + 7 integral_0^1 x cos(((2n-1) pi x)) d x - 4 integral_0^1 cos(((2n-1) pi x)) d x$

$= -2( -2 (1 / ((2n - 1) pi))^2 ) + 7 (-2 (1 / ((2n - 1) pi))^2)$

$= -10 (1 / ((2n - 1) pi))^2 $

$A_n = 2 ( -10 (1 / ((2n - 1) pi))^2 )$

$A_n = -20 (1 / ((2n - 1) pi))^2$



$ B_(n) = (2) integral_(0)^L (-2 x^2 + 7x - 4) ( sin(((2n-1) pi x))) d x$

$ integral_(0)^1 (-2 x^2 + 7x - 4) ( sin(((2n-1) pi x))) d x $


$-2 integral_(0)^1 x^2 sin(((2n-1) pi x)) d x + 7 integral_0^1 x sin(((2n-1) pi x)) d x - 4 integral_0^1 sin(((2n-1) pi x)) d x$

Based on previous computations,

$integral_(0)^1 x^2 sin(((2n-1) pi x)) $

$= -x^2 / ((2n - 1) pi) cos((2n - 1) pi x) + 2 / ((2n - 1) pi) ( x / ((2n - 1) pi) sin((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 cos((2n - 1) pi x)) |_0^1$

Removing the sin terms,

$= -x^2 / ((2n - 1) pi) cos((2n - 1) pi x) + 2 / ((2n - 1) pi) ((1 / ((2n - 1) pi))^2 cos((2n - 1) pi x)) |_0^1$

$= -1 / ((2n - 1) pi) cos((2n - 1) pi (1)) + 2 / ((2n - 1) pi) ((1 / ((2n - 1) pi))^2 cos((2n - 1) pi (1))) - (-0^2 / ((2n - 1) pi) cos((2n - 1) pi 0) + 2 / ((2n - 1) pi) ((1 / ((2n - 1) pi))^2 cos((2n - 1) pi 0))) $

$= 1 / ((2n - 1) pi) - 2 / ((2n - 1) pi) ((1 / ((2n - 1) pi))^2) - (2 / ((2n - 1) pi) ((1 / ((2n - 1) pi))^2) $

$= 1 / ((2n - 1) pi) - 4 / ((2n - 1) pi)^3$

$integral_(0)^1 x sin(((2n-1) pi x)) $

$= -x / ((2n - 1) pi) cos((2n - 1) pi x) + (1 / ((2n - 1) pi))^2 sin((2n - 1) pi x) |_0^1$

Removing the sin term:

$= -x / ((2n - 1) pi) cos((2n - 1) pi x) |_0^1$

$= -1 / ((2n - 1) pi) cos((2n - 1) pi (1)) - (0 / ((2n - 1) pi) cos((2n - 1) pi (0)))$

$= -1 / ((2n - 1) pi) cos((2n - 1) pi (1)) - (0 / ((2n - 1) pi) cos((2n - 1) pi (0)))$

$= 1 / ((2n - 1) pi)$

$integral_(0)^1 sin(((2n-1) pi x)) $

$= -1 / ((2n - 1) pi) cos((2n - 1) pi x) |_0^1$

$= -1 / ((2n - 1) pi) cos((2n - 1) pi (1)) - (-1 / ((2n - 1) pi) cos((2n - 1) pi (0)))$

$= 2 / ((2n - 1) pi)$


$-2 integral_(0)^1 x^2 sin(((2n-1) pi x)) d x + 7 integral_0^1 x sin(((2n-1) pi x)) d x - 4 integral_0^1 sin(((2n-1) pi x)) d x$

$= -2 ( 1 / ((2n - 1) pi) - 4 / ((2n - 1) pi)^3) + 7 (1 / ((2n - 1) pi)) - 4 (2 / ((2n - 1) pi))$

$= -3 / ((2n - 1) pi) + 8 / ((2n - 1) pi)^3$

$B_n = 2 (-3 / ((2n - 1) pi) + 8 / ((2n - 1) pi)^3) = (-6 / ((2n - 1) pi) + 16 / ((2n - 1) pi)^3) $

So, our Fourier Series looks like

$ F(x) =  sum_(n = 1)^(infinity) A_n cos(((2n-1) pi x) / L) + B_n sin(((2n-1) pi x) / L) $

$A_n = -20 (1 / ((2n - 1) pi))^2$

$B_n = (-6 / ((2n - 1) pi) + 16 / ((2n - 1) pi)^3) $

So, using Theorem 11.2.4 of Trench

$F(1) = (f(1-) + f(-1+)) / 2$

$f(1-) = -2(1)^2 + 7(1) - 4 = -2 + 7 - 4 = 1$

$f(-1+) = 2(-1)^2 - 3(-1) - 1 = 2 + 3 - 1 = 4$

$F(1) = (f(1-) + f(-1+)) / 2 = (1+4)/2 = 5/2$

Substituting $x = 1$

$ F(1) =  sum_(n = 1)^(infinity) A_n cos(((2n-1) pi (1))) + B_n sin(((2n-1) pi (1))) $

Note that $sin(n pi) = 0$ for any integer n

$ F(1) =  sum_(n = 1)^(infinity) A_n (-1) + B_n (0) $

$ F(1) =  sum_(n = 1)^(infinity) -A_n $

$ F(1) =  sum_(n = 1)^(infinity) -(-20 (1 / ((2n - 1) pi))^2) $

$ 5/2 =  sum_(n = 1)^(infinity) (1 / ((2n - 1)^2 pi^2)) $

$ pi^2/8 =  sum_(n = 1)^(infinity) (1 / ((2n - 1)^2 pi^2)) $

$sum_(n = 1)^(infinity) (1 / ((2n - 1)^2 pi^2)) = (pi^2) / 8$

Now, let's substitute $x = 1/2$ to get the other series

$ F(1/2) =  sum_(n = 1)^(infinity) A_n cos(((2n-1) pi (1/2))) + B_n sin(((2n-1) pi (1/2))) $

Note that $cos(((2n-1) pi (1/2))) = 0$ and
$sin(((2n-1) pi (1/2))) = (-1)^n$ since $sin(pi/2) = 1$, $sin((3pi)/2) = -1$

$ F(1/2) =  sum_(n = 1)^(infinity) B_n (-1)^n $

Since $f$ is continuous at $1/2$

$F(1/2) = f(1/2) = -2(1/2)^2 + 7(1/2) - 4 = -1/2 + 7/2 - 4 = -1$

$ -1 =  sum_(n = 1)^(infinity) B_n (-1)^n $

$ -1 =  sum_(n = 1)^(infinity) (-6 / ((2n - 1) pi) + 16 / ((2n - 1) pi)^3) (-1)^n $

Dividing by 2 and multiplying by $pi^3$ on both sides gives us

$ -1/2 =  sum_(n = 1)^(infinity) (-3 / ((2n - 1) pi) + 8 / ((2n - 1) pi)^3) (-1)^n $

$ -(pi^3)/2 =  sum_(n = 1)^(infinity) (-3(pi^2) / ((2n - 1) pi) + 8 / ((2n - 1))^3) (-1)^n $

And so, we have the ff. series

a. $ sum_(n = 1)^(infinity) (1 / ((2n - 1)^2 pi^2) = (pi^2)) / 8 $

b. $ sum_(n = 1)^(infinity) (-3(pi^2) / ((2n - 1) pi) + 8 / ((2n - 1))^3) (-1)^n =  -(pi^3)/2 $

References for Verification and Theory

https://math.stackexchange.com/questions/1714921/evaluating-sum-n-1-infty-frac1n21?__cf_chl_rt_tk=DQzTUne7lYonRYcH1ril0t2NRUwyPPbG_tCwMAvTktY-1795833137-1.0.1.1-R_ZIKZWJOns2UmViq2RukqTa8qh.U9UjKAf3xkB7ku8 -> series given by trench
https://math.libretexts.org/Bookshelves/Differential_Equations/Elementary_Differential_Equations_with_Boundary_Value_Problems_(Trench)/11%3A_Boundary_Value_Problems_and_Fourier_Expansions/11.02%3A_Fourier_Series_I
https://math.stackexchange.com/questions/108834/use-fourier-series-for-computing-sum-n-1-infty-frac12n-12 -> series in mind for the compendium problem

AI 1: Gemini
Purpose: Verify that Trench's Book had a Typographical Error and verify the answer to compendium problem 1.
Link: THe link for this does not work, however, an exported PDF can be found in the repository

This has filename: Google-Search_summation-of-0-to-infinity-(1-(n^2-+-1)\_20261205-1613

AI 2 and 3: ChatGPT 6
Purpose: Find and fix mistakes in my remix problem. Note that I still verified and fixed the changes myself.
Link:
https://chatgpt.com/share/6b110a4b-42c4-83ec-bd5d-812d03d510e5

https://chatgpt.com/share/6b110bec-f53c-83ec-9024-9620b1f6dc87

This has filenames:

ChatGPT_Correct-Fourier-coefficients_20261205-1614
ChatGPT_Correct-Fourier-coefficients(1)\_20261205-1614

These can be found in the github repository or the google drive submission/
Specifically in Folder archive/archive-unit3/miniarc3.2/Albano_CompendiumArc3LLM

]