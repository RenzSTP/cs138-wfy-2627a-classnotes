#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")

#let inprodw(x, y, w) = $lr(chevron.l x, y chevron.r)_w$

#set math.equation(numbering: "(1)")

= Compendium Problem 1
#qa(auth: "CRUZ, LOZANO JR")[
  *Source:* Nahin, P. J. (2014). Inside interesting integrals. In Undergraduate lecture notes in physics.
][
  Evaluate 
$
integral_(-1)^(1) cos(x) / (e^(1/x) + 1) dif x
$

Note that any function on a symmetric interval decomposes as $f = f_e + f_o$, where
$ f_e (x) = (f(x) + f(-x)) / 2, quad f_o (x) = (f(x) - f(-x)) / 2. $
Since $f_o$ is odd, $integral_(-1)^(1) f_o (x) dif x = 0$, so

$ I = integral_(-1)^(1) f_e (x) dif x = integral_0^1 (f(x) + f(-x)) dif x. $

Using $cos(-x) = cos(x)$,
$ f(x) + f(-x) = cos(x) (1 / (e^(1/x) + 1) + 1 / (e^(-1/x) + 1)). $

Multiplying the second fraction's numerator and denominator by $e^(1/x)$ gives
$ 1 / (e^(-1/x) + 1) = e^(1/x) / (1 + e^(1/x)), $
so the bracket is
$ 1 / (e^(1/x) + 1) + e^(1/x) / (e^(1/x) + 1) = (1 + e^(1/x)) / (e^(1/x) + 1) = 1. $
Hence
$ f(x) + f(-x) = cos(x). $

Now we have 
$
I = integral_0^1 cos(x) dif x = sin(1) - sin(0) = sin(1) approx 0.841471.
$

]

= Compendium Problem 2
#qa(auth: "CRUZ, LOZANO JR")[
  *Source:* Jordan Bell, "Chebyshev polynomials" (2016)
][
  Show that the Chebyshev polynomials $T_n (x) = cos(n arccos x)$ of the first kind are mutually orthogonal in the inner product 
$
integral_(-1)^1 (f(x)g(x))/sqrt(1-x^2) d x
$

Let $x = cos theta$ with $theta in [0, pi]$.
Then $dif x = -sin theta dif theta$, and since $sin theta >= 0$ on this
interval, $sqrt(1 - x^2) = sin theta$. The limits $x = -1$ and $x = 1$
correspond to $theta = pi$ and $theta = 0$, and $T_n (cos theta) = cos(n theta)$. So
$ integral_(-1)^(1) (T_m (x) T_n (x)) / sqrt(1 - x^2) dif x
  = integral_pi^0 (cos(m theta) cos(n theta)) / (sin theta) (-sin theta) dif theta
  = integral_0^pi cos(m theta) cos(n theta) dif theta. $

 Using
$cos A cos B = 1/2 [cos(A + B) + cos(A - B)]$,
$ integral_0^pi cos(m theta) cos(n theta) dif theta
  = 1/2 integral_0^pi cos((m + n) theta) dif theta
  + 1/2 integral_0^pi cos((m - n) theta) dif theta. 
$

_Case $m != n$._ Since $m, n >= 0$ and $m != n$, both $m + n$ and $m - n$ are
nonzero integers, so
$ 1/2 [ sin((m + n) theta) / (m + n) + sin((m - n) theta) / (m - n) ]_0^pi = 0, $
because $sin(k pi) = 0$ for every integer $k$.

_Case $m = n >= 1$._ The second integral has integrand $cos(0) = 1$, and the first is $integral_0^pi cos(2 n theta) dif theta = 0$. Hence
$ 1/2 integral_0^pi (cos(2 n theta) + 1) dif theta
  = 1/2 [ sin(2 n theta) / (2 n) + theta ]_0^pi = pi / 2. $

_Case $m = n = 0$._ Here $cos(0) cos(0) = 1$, so
$ integral_0^pi 1 dif theta = pi. $

Thus,

$ integral_(-1)^(1) (T_m (x) T_n (x)) / sqrt(1 - x^2) dif x =
  cases(
    0 & "if" m != n,
    pi / 2 & "if" m = n >= 1,
    pi & "if" m = n = 0.
  ) $
]

= Remix Problem
#qa(auth: "CRUZ, LOZANO JR")[
  *Problem*: Let $T_n (x) = cos(n arccos x)$ and define, for $x in (-1, 1) without {0}$,
$ s(x) = 1 / (e^(1 slash x) + 1), quad
  W(x) = s(x) / sqrt(1 - x^2), quad
  lr(chevron.l x, y chevron.r)_W = integral_(-1)^(1) f(x) g(x) W(x) dif x. $

+ Show that $W$ is a positive, integrable weight on $(-1, 1)$.
+ Compute $lr(chevron.l x, y chevron.r)_W$ when $m + n$ is even.
+ Show that $lr(chevron.l x, y chevron.r)_W$ is in general nonzero when $m + n$ is odd, and bound it for $(m, n) = (0, 1)$.

][
*Lemma 1 (pairing).* For $x != 0$,
$ s(x) + s(-x) = 1. $ <pair>

_Proof._ Multiplying numerator and denominator by $e^(1 slash x)$,
$ s(-x) = 1 / (e^(-1 slash x) + 1) = e^(1 slash x) / (1 + e^(1 slash x)), $
so $s(x) + s(-x) = (1 + e^(1 slash x)) / (e^(1 slash x) + 1) = 1$. $square$

Consequently $s(x) = 1/2 + o(x)$, where $o(x) = s(x) - 1/2$ is *odd*:
$ o(-x) = s(-x) - 1/2 = (1 - s(x)) - 1/2 = -o(x). $ <split>
Explicitly, $o(x) = -1/2 tanh(1 / (2 x))$.

*Lemma 2 (parity).* $T_n (-x) = (-1)^n T_n (x)$.

_Proof._ With $x = cos theta$, $-x = cos(pi - theta)$, so
$T_n (-x) = cos(n pi - n theta) = (-1)^n cos(n theta) = (-1)^n T_n (x)$. $square$

Write $w(x) = 1 slash sqrt(1 - x^2)$, which is even. We use the standard result (via $x = cos theta$ and product-to-sum):
$ inprodw(T_m, T_n, W) = integral_(-1)^(1) (T_m T_n) / sqrt(1 - x^2) dif x =
  cases(
    0 & "if" m != n,
    pi / 2 & "if" m = n >= 1,
    pi & "if" m = n = 0.
  ) $ <std>

== (1) $W$ is a legitimate weight

For $x != 0$ we have $0 < s(x) < 1$, hence $0 < W(x) < w(x)$. Since
$integral_(-1)^(1) w dif x = pi < infinity$, $W$ is positive and integrable. The point $x = 0$ has measure zero (note $s(x) -> 1$ as $x -> 0^-$ and $s(x) -> 0$ as $x -> 0^+$, so $s$ has a jump there but stays bounded).

== (2) The case $m + n$ even

Let $P = T_m T_n$. By Lemma 2, $P (-x) = (-1)^(m+n) P(x)$, so $P$ is even. Using @split,
$ inprodw(T_m, T_n, w)
  = 1/2 integral_(-1)^(1) P w dif x + integral_(-1)^(1) P w o dif x. $
In the second integral, $P w$ is even and $o$ is odd, so the integrand is odd and the integral is $0$. Therefore, by @std,
$ inprodw(T_m, T_n, w) = 1/2 inprodw(T_m, T_n, w) =
  cases(
    0 & "if" m != n,
    pi / 4 & "if" m = n >= 1,
    pi/2 & "if" m = n = 0.
  ) $ <even-case>

== (3) The case $m + n$ odd

Now $P$ is odd, so $P w$ is odd and $integral_(-1)^(1) 1/2 P w dif x = 0$. The surviving term is
$ inprodw(T_m, T_n, w) = integral_(-1)^(1) P w o dif x. $
Here $P w$ is odd and $o$ is odd, so the integrand is even, and with $o(x) = -1/2 tanh(1 slash (2x))$,
$ inprodw(T_m, T_n, w) = 2 integral_0^1 P w o dif x
  = - integral_0^1 (T_m (x) T_n (x)) / sqrt(1 - x^2) tanh(1 / (2 x)) dif x. $ <odd-case>

This need not vanish. For $(m, n) = (0, 1)$ we have $T_0 T_1 = x$, so
$ inprodw(T_0, T_1, w) = - c, quad
  c = integral_0^1 (x tanh(1 slash (2x))) / sqrt(1 - x^2) dif x. $
The integrand is strictly positive on $(0, 1)$, so $c > 0$ and $T_0$, $T_1$ are *not* $W$-orthogonal.

*Bounds.* Since $tanh(1 slash (2x))$ is decreasing in $x$, on $(0, 1]$ it lies between $tanh(1/2)$ and $1$. Using
$integral_0^1 x / sqrt(1 - x^2) dif x = [-sqrt(1 - x^2)]_0^1 = 1$,
$ tanh(1/2) < c < 1, quad "so" quad -1 < inprodw(T_0, T_1, w) < -tanh(1/2) approx -0.462. $
]