#import "../assets.typ": qa, note, solution-box

#set par(justify: true)
#set math.equation(numbering: "(1)")
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

== Compendium Problem 1

#qa(auth: "CELESTINO, LEO")[
  *Source:* Trench, _Elementary Differential Equations
  with Boundary Value Problems_, Section 11.3,
  Exercise Set 11.3.2., Item 13.

  Find the Fourier sine series of 
  $ f(x) = cos(k x) quad k in RR backslash ZZ quad [0,pi] $
][
  *Solution.*

  If $k$ is not an integer, but it _is_ a real number, then $k$ can be represented as a ratio between integers. Let $k = a/b$ where $a, b in R$ and the fraction $a/b$ is in lowest terms. 

  // establish the sine formula for fourier series
  The Fourier sine series represents a function $f(x)$ over the interval $[-L, L]$ using a series of sine functions: 
  $ f(x) ~ sum_(n=1)^infinity B_n sin((n pi x) / L) $
  for some value $L in R$, where 
  $ B_n = 1/L integral_(-L)^L f(x)sin((n pi x)/L) dif x $

  Note that, according to Trench, the "half-interval" version of the Fourier sine series over the interval $[0,L]$ extends the function $f(x)$ over the interval $[-L,0)$ as $-f(-x)$, treating its coefficient as though it applied to the whole interval. Therefore, for the half-interval $[0,L]$: 
  $ B_n = 2/L integral_0^L f(x)sin((n pi x)/L) dif x $

  In order to complete the Fourier sine series representation of $f(x)$, we need to compute $B_n$. 

  $
  B_n =  2/pi integral_0^pi cos(k x)sin((n pi x)/pi) dif x 
  $
  
  Rewrite this using the product-sum identity: 
  $ sin(alpha)cos(beta) = (sin(alpha + beta) + sin(alpha - beta))/2 $
  $
  B_n =  2/pi integral_0^pi cos(k x)sin(n x) dif x \
  = 2/pi integral_0^pi sin(n x + k x) + sin(n x - k x) dif x \ 
  = 2/pi integral_0^pi sin(n x + k x) + sin(n x - k x) dif x \
  
  $

  Split them into separate integrals: 
  $
  B_n = 2/pi integral_0^pi sin((n + k) x) dif x + 2/pi integral_0^pi sin((n - k) x) dif x \
  $

  Solve the first one: 
  $
  2/pi integral_0^pi sin((n + k) x) dif x = -2/(pi(n + k)) cos((n + k)x) bar_(x=0)^(x=pi) \
  = -2/(pi(n + k)) cos((n + k)pi) + 2/(pi(n + k))
  $

  Solve the second one: 
  $
  2/pi integral_0^pi sin((n - k) x) dif x = -2/(pi(n - k)) cos((n - k)x) bar_(x=0)^(x=pi) \
  = -2/(pi(n - k)) cos((n - k)pi) + 2/(pi(n - k))
  $

  Substitute back: 
  $
  B_n = -2/(pi(n + k)) cos((n + k)pi) + 2/(pi(n + k)) -2/(pi(n - k)) cos((n - k)pi) + 2/(pi(n - k)) 
  $

  Separate the integer and non-integer parts by converting back through the product-sum identities: 
  $ cos(alpha)cos(beta) = (cos(alpha - beta) + cos(alpha + beta))/2 $
  $ sin(alpha)sin(beta) = (cos(alpha - beta) - cos(alpha + beta))/2 $
  Note that
  $ 
  cos(alpha)cos(beta) + sin(alpha)sin(beta) = cos(alpha - beta) \
  cos(alpha)cos(beta) - sin(alpha)sin(beta) = cos(alpha + beta)
  $
  So the above becomes: 
  $
  B_n = -2/(pi(n + k)) (cos(n pi)cos(k pi) - sin(n pi)sin(k pi)) + 2/(pi(n + k)) \
  -2/(pi(n - k)) (cos(n pi)cos(k pi) + sin(n pi)sin(k pi)) + 2/(pi(n - k)) 
  $
  $sin(n pi)$ is always equal to 0, so that term can be eliminated. 
  $
  = -2/(pi(n + k)) (cos(n pi)cos(k pi)) + 2/(pi(n + k)) -2/(pi(n - k)) (cos(n pi)cos(k pi)) + 2/(pi(n - k)) \
  = 2/pi (1/(n + k) + 1/(n - k) - 1/(n + k) cos(n pi)cos(k pi) - 1/(n - k) cos(n pi)cos(k pi))
  $

  Convert all fractions to their least common denominator $(n + k)(n - k) = (n^2 - k^2)$. Also note that $cos(n pi)$, when $n in R$, is equivalent to $(-1)^n$. 
  $
  B_n = 2/pi ((n - k) + (n + k) - (n - k)(-1)^n cos(k x) - (n + k)(-1)^n cos(k x))/(n^2 - k^2) \
  = 2/pi ((n - k) + (n + k) + (-n + k - n - k)(-1)^n cos(k x))/(n^2 - k^2) \ 
  = 2/pi (2n - 2n(-1)^n cos(k x))/(n^2 - k^2) 
  $

  Note that $2/pi$ is a constant, so due to the property of distributivity of addition, it can be moved out of the series notation (which after all represents a summation). 

  Therefore, the completed Fourier sine series is: 
  #solution-box[$ f(x) = cos(k x) quad k in RR ~ 4/pi sum_(n=1)^infinity (1 - 1(-1)^n cos(k x))n/(n^2 - k^2) sin((n pi x) / L) $]
  ]

== Compendium Problem 2
#qa(auth: "CELESTINO, LEO")[
  *Source:* Trench, _Elementary Differential Equations
  with Boundary Value Problems_, Section 11.3,
  Exercise Set 11.3.2, Item 12. 
  
  Find the Fourier sine series of 
  $ f(x) = (1 - x) quad [0,1] $
][
  *Solution.*

  The Fourier sine series is 
  $ f(x) ~ sum_(n=1)^infinity B_n sin((n pi x) / L) $
  for some value $L in R$, where 
  $ B_n = 1/L integral_(-L)^L f(x)sin((n pi x)/L) dif x $

  For this particular half-interval problem, where $f(x) = (1-x)$, and $L = 1$, $B_n$ will be computed as: 

  $ B_n = 2 integral_0^1 (1 -x)sin(n pi x) dif x $

  Split them into separate integrals: 
  $ B_n = 2 integral_0^1 (1)sin(n pi x) dif x - 2 integral_0^1 (x)sin(n pi x) dif x $

  Solve the first by u-substitution ($u = n pi x, dif u = n pi dif x$): 
  $
  2 integral_0^1 (1)sin(n pi x) dif x = 2 integral_0^1 sin(n pi x) dif x \
  = 2 integral_0^(n pi) 1/(n pi) sin(u) dif u \
  = 2/(n pi) integral_0^(n pi) sin(u) dif u \
  = -2/(n pi) cos(u) bar_(u=0)^(u=n pi) \
  = -2/(n pi) cos(n pi x) bar_(x=0)^(x=1) \
  = -2/(n pi) [cos(n pi) - cos(0)]
  = -(2cos(n pi))/(n pi) + 2/(n pi)
  $

  Solve the second by IBP ($u = x, dif u = dif x, dif v = sin (n pi x), v = -1/(n pi) cos(n pi x)$): 
  $
  2 integral_0^1 (x)sin(n pi x) dif x = 2 integral_0^1 x sin(n pi x) dif x \ 
  = 2[-x/(n pi)cos(n pi x) + integral 1/(n pi)cos(n pi x)dif x] bar_(x=0)^(x=1) \
  = 2[-x/(n pi) cos(n pi x) + 1/(n^2 pi^2)sin(n pi x)] bar_(x=0)^(x=1) \
  = 2[-1/(n pi)cos(n pi)+ 0 + 0 - 0] = -(2cos(n pi))/(n pi) 
  $

  Subtract the two: 
  $ 
  B_n = 2 integral_0^1 (1 -x)sin(n pi x) dif x \
  = -(2cos(n pi))/(n pi) + 2/(n pi) - [-(2cos(n pi))/(n pi)]  
  = 2/(n pi)
  $
  Note that $2/pi$ is a constant, so due to the property of distributivity of addition, it can be moved out of the series notation (which after all represents a summation). 

  Therefore, the completed Fourier sine series is: 
  #solution-box[$ f(x) = (1 - x) ~ 2/pi sum_(n=1)^infinity 1/n sin((n pi x) / L) $]
  ]

== Remix Problem 1
#qa(auth: "CELESTINO, LEO")[
  Find the Fourier sine _and cosine_ series of 
  $ f(x) = cos(k x) quad k in RR backslash ZZ quad [0,pi] $
][
  *Solution.*

  
  ]

== Remix Problem 2 
#qa(auth: "CELESTINO, LEO")[
  Find the generalized Fourier series of 
  $ f(x) = (1 - x) quad [0,1] $
  using the set of functions ${1, sin((n pi x)/L)}, cos((n pi x)/L)}$
  and compare it to the Fourier sine and cosine series obtained via the ordinary formulas. 

][
  *Solution.*

  // get r(x) by referring to the Sturm-Liouville problem used for the ordinary fourier series
  The weight part of the weighted product funtion 

  // present the formula for the generalized fourier series
  The formula for the generalized Fourier series for $f(x)$ over an interval $[0, L]$ is: 
  $ f(x) ~ sum_(n=1)^infinity c_n Phi_n $ 
  for a set of mutually orthogonal basis functions ${Phi_n}$, where 
  $ c_n = (chevron.l f, Phi_n chevron.r)/(chevron.l Phi_n, Phi_n chevron.r) = (integral_0^L f(x)Phi_n(x) dif x)/(integral_0^L Phi_n^2(x) dif x) $

  // compute c_n for 1, sine, and cosine
  We need to compute the $c_n$ for each of the three basis functions in the set given above, with $L = 1$. 

  Calculate each function's weighted product with itself (using in the case of sine and cosine the identities of $cos 2 theta$: 
  $ 
  chevron.l 1, 1 chevron.r = integral_0^1 1 dif x = x bar_0^1 = 1 \
  chevron.l sin(n pi x), sin(n pi x) chevron.r = integral_0^1 sin^2(n pi x) dif x \
  = 1/2 integral_0^1 1 - cos(2n pi x) dif x 
  = 1/2 integral_0^1 1 dif x - 1/2 integral_0^1 cos(2n pi x) dif x \
  = 1/2 - 1/(4n pi) sin (2n pi) = 1/2 \
  chevron.l cos(n pi x), cos(n pi x) chevron.r = 
  integral_0^1 cos^2(n pi x) dif x \
  = 1/2 integral_0^1 1 + cos(2n pi x) dif x dif x 
  = 1/2 integral_0^1 1 dif x + 1/2 integral_0^1 cos(2n pi x) dif x \
  = 1/2 + 1/(4n pi) sin (2n pi) = 1/2 \
  $

  Now calculate each function's weighted product with $f$: 
  $
  chevron.l (1-x), 1 chevron.r = integral_0^1 (1-x) dif x \
  = integral_0^1 1 dif x - integral_0^1 x dif x = 1 - 1/2 = 1/2
  $
  The ones involving sine and cosine will require integration by parts. 
  $
  chevron.l (1-x), sin(n pi x) chevron.r = integral_0^1 (1 - x)sin(n pi x) dif x \
  = integral_0^1 sin(n pi x) dif x - integral_0^1 x sin(n pi x) dif x \
  = -1/(n pi) (cos(n pi) - 1) - (- 1/(n pi) cos(n pi)) \
  = (1 - (-1)^n)/(n pi) + (-1)^n/(n pi) = 1/(n pi)
  $

  $
  chevron.l (1-x), cos(n pi x) chevron.r = integral_0^1 (1 - x)cos(n pi x) dif x \
  = integral_0^1 cos(n pi x) dif x - integral_0^1 x cos(n pi x) dif x \
  = 0 - (1/(n^2 pi^2) cos(n pi) - 1/(n^2 pi^2)) \
  = (1 - (-1)^n)/(n^2 pi^2)
  $

  From here, we can construct the generalized Fourier series on these basis functions. 
  $
  f(x) ~ sum_(n=1)^infinity (1/2)/1(1) + 1/(n pi) / (1/2) sin(n pi x) + (1 - (-1)^n)/(n^2 pi^2) / (1/2) cos(n pi x) \
  => sum_(n=1)^infinity 1/2 + 2/(n pi) sin(n pi x) + (2(1 - (-1)^n))/(n^2 pi^2) cos(n pi x) \
  => 1/2 + sum_(n=1)^infinity 2/(n pi) sin(n pi x) + (2(1 - (-1)^n))/(n^2 pi^2) cos(n pi x)
  $

  // compre cosine coefficient to the one obtained in #2
  Let's compare it to the series obtained by the "ordinary" formula: 
  $ f(x) ~ A_0 + sum_(n=1)^infinity A_n cos((n pi x)/L) + B_n sin((n pi x)/L) $

  Substitute in $L = 1$: 
  $ f(x) ~ A_0 + sum_(n=1)^infinity A_n cos(n pi x) + B_n sin(n pi x) $

  Solve for $A_0$, $A_n$, and $B_n$, also with $L = 1$ (use the half-interval formula for this problem, since the interval is only $[0,1]$): 
  $
  A_0 = 1/L integral_0^L f(x) dif x = integral_0^1 (1-x) dif x \
  = integral_0^1 1 dif x - integral_0^1 x dif x = 1 - 1/2 = 1/2
  $

  $
  A_n = 2 integral_0^1 (1-x)cos(n pi x) dif x \
  = 2 integral_0^1 cos(n pi x) dif x - 2 integral_0^1 x cos(n pi x) dif x \
  = 0 - 2(1/(n^2 pi^2) cos(n pi) - 1/(n^2 pi^2)) \
  = (2(1 - (-1)^n))/(n^2 pi^2)
  $

  $
  B_n = 2 integral_0^1 (1-x)sin(n pi x) dif x \
  = 2 integral_0^1 sin(n pi x) dif x - 2 integral_0^1 x sin(n pi x) dif x \
  = -2/(n pi) (cos(n pi) - 1) - (- 2/(n pi) cos(n pi)) \
  = 2[(1 - (-1)^n)/(n pi) + (-1)^n/(n pi)] = 2/(n pi)
  $

  Substitute them back in: 
  $ 
  f(x) ~ A_0 + sum_(n=1)^infinity A_n cos(n pi x) + B_n sin(n pi x) \
  => 1/2 + sum_(n=1)^infinity (2(1 - (-1)^n))/(n^2 pi^2) cos(n pi x) + 2/(n pi) sin(n pi x) 
  $

  // note that the comparison still works over half intervals 
  The coefficients are the same.

  It can be noted from this solution that the "ordinary" Fourier series formulae calculate the weighted product of $f$ with each basis function --- the numerator of each coefficient function. It cann also be noted that the weighted products of sin and cosine with themselves over the interval $[0,1]$, for all $n$, are $1/2$, so that the denominator of each coefficient function is $1/2$ (which is equivalent to multiplying by 2, as is done in the "ordinary" formula). 

  (The weighted products of sine and cosine with themselves over the interval $[0,1]$, for all $n$, in fact evaluate to 1, so the generalized formula checks out over the whole interval.)
  ]
