#import "../assets.typ": notes, definition, theorem, algorithm, example, note, qa
#set math.mat(delim: "[")

#show: notes.with(
  title: [Convolution of Functions],
  subtitle: [Convolution Theorem for Fourier Transform · Reyes, Samantha Mikaylah],
)


= Idea

Suppose we have functions $f(t)$ and $g(t)$, we can combine them to obtain a new function using convolution. Convolution works by combining functions by means of integrating their product while one of the functions is shifted. This is useful in Fourier transforms because it allows us to multiply the Fourier transforms of the given functions along with the factor $2pi$ and then apply the inverse Fourier transform to obtain their convolution instead of directly evaluating the convolution integral which could take a longer process.

= Definition
The convolution of two functions $f(t)$ and $g(t)$ is defined as:

$ (f * g)(t) = integral_(-infinity)^infinity f(t-s)g(s) dif s. $

Here, $s$ is the variable of integration while $t$ determines the shift of the function. The resulting convolution is a function of $t$.

= Properties of Convolution
== 1. Commutativity
#theorem[*Commutativity: *
  Given functions $f(t)$ and $g(t)$, their convolution must be commutative by satisfying:
  $ (f * g)(t) = (g * f)(t) $
]

Starting from the definition of convolution:
$
(f * g)(t) = integral_(-infinity)^infinity f(t-s)g(s) dif s.
$
We let $u = t-s$. From this, we can get:
$
s = t-u\
dif s = -dif u
$
By substituting $s "and" dif s$ into the original convolution formula, we get:
$ (f * g)(t) = integral_infinity^(-infinity) f(u)g(t-u)(-dif u) $

We now switch the limits of the integration to eliminate the negative sign:

$
(f * g)(t) = integral_(-infinity)^infinity f(u)g(t-u) dif u.
$

The arithmetic operation multiplication is known to be commutative so we can rewrite the integral as:

$ (f * g)(t) = integral_(-infinity)^infinity g(t-u)f(u) dif u $

This proves that $(f * g)(t) = (g * f)(t).$ Therefore, convolution is commutative.

== 2. Convolution Theorem
This allows us to transform the convolution of two functions into the multiplication of their respective Fourier transforms. The Fourier transform of $f(t)$ can be represented as:
$ cal(F)(f(t)) = F(omega) = frac(1, 2pi) integral_(-infinity)^infinity f(t)e^(-i omega t) dif t $

#theorem[
  *Convolution Theorem:* Given functions $f(t)$ and $g(t)$ with Fourier transforms $F(omega)$ and $G(omega)$, we then have:

  $
  cal(F)((f * g)(t)) = 2pi F(omega)G(omega).
  $
]

Starting from the definition of the Fourier transform, we have:
$
cal(F)((f * g)(t))
= frac(1, 2pi) integral_(-infinity)^infinity (f * g)(t)e^(-i omega t) dif t.
$

We substitute the definition of convolution to get:
$ = frac(1, 2pi) integral_(-infinity)^infinity [ integral_(-infinity)^infinity f(t-s)g(s) dif s ] e^(-i omega t) dif t $

Assuming that functions $f$ and $g$ are integrable, interchanging the order of integration gives us:

$ = frac(1, 2pi) integral_(-infinity)^infinity g(s) [ integral_(-infinity)^infinity f(t-s)e^(-i omega t) dif t ] dif s $

We let $u = t-s$. From this, we can get: $ t = u+s \ dif t = dif u $

By substituting $t "and" dif t$ into the integral, we get:

$
= frac(1, 2pi) integral_(-infinity)^infinity
g(s) [ integral_(-infinity)^infinity f(u)e^(-i omega (u+s)) dif u ] dif s.
$

A property of exponents is $e^(-i omega (u+s)) = e^(-i omega u)e^(-i omega s).$ We then separate the integrals into
$ = frac(1, 2pi) [ integral_(-infinity)^infinity f(u)e^(-i omega u) dif u ] [ integral_(-infinity)^infinity g(s)e^(-i omega s) dif s ] $

By rearranging, we end up with:
$ = 2pi [ frac(1, 2pi) integral_(-infinity)^infinity f(u)e^(-i omega u) dif u ] [ frac(1, 2pi) integral_(-infinity)^infinity g(s)e^(-i omega s) dif s ] $

Using the definition of the Fourier transform, we can represent the two expressions inside the brackets to be $F(omega)$ and $G(omega)$. Therefore, the result $cal(F)((f * g)(t)) = 2pi F(omega)G(omega) $ proves that we can multiply the Fourier transforms of the 2 given functions and also apply the inverse Fourier transform in order to get their convolution.


= Example
#example[ Given $f(x) = g(x) = e^(-x^2)$, find the Fourier transform of their convolution. ]

The Fourier transform of the Gaussian function is known to be: $ cal(F)(e^(-x^2)) = frac(1, 2sqrt(pi))e^(-omega^2/4) $

We let $f(x) = g(x)$. Thus, the Fourier transforms of $f(x) "and" g(x)$ are also equal:
$ F(omega) = G(omega) = frac(1, 2sqrt(pi))e^(-omega^2/4) $

By the convolution theorem, we get:
$
cal(F)((f * g)(x)) = 2pi F(omega)G(omega).
$

We now substitute their Fourier transforms for us to get:

$
cal(F)((f * g)(x)) = 2pi (frac(1, 2sqrt(pi))e^(-omega^2/4))^2 $

We simplify it further to get: 
$ cal(F)((f * g)(x)) = 2pi frac(1, 4pi)e^(-omega^2/2) $

Therefore, the Fourier transform of the resulting convolution is: $ cal(F)((f * g)(x)) = frac(1, 2)e^(-omega^2/2) $

With all things considered, this example shows that we can solve for the Fourier transform of the convolution of the given functions without having to evaluate the convolution integral directly by means of just multiplying their Fourier transforms as well as the factor $2pi$.

= Reference
1. Chen, W. W. L. (2013). Chapter 6: Introduction to Fourier transforms. _Fourier series and transforms_.  Retrieved from: https://uvle.upd.edu.ph/mod/url/view.php?id=103217