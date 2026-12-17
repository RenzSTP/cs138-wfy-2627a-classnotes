#import "../assets.typ": notes, definition, theorem, algorithm, example, note, qa
#set math.mat(delim: "[")

#show: notes.with(
  title: [Compendium],
  subtitle: [Convolution Theorem for Fourier Transform · Reyes, Samantha Mikaylah · Mini Arc 3.8],
)

= Problem 1

*Chapter 6, Problem 16 — Chen.* Suppose that $F$ is the Fourier transform of the function $f: RR -> CC$, given for every $x in RR$ by

$
f(x) = cases(
  1 & "if" 0 <= x <= 1,
  0 & "otherwise".
)
$

Without finding $F$, find a function $g: RR -> CC$ with Fourier transform $G$ satisfying $G(omega) = (F(omega))^2$ for every $omega in RR$.

== Solution

#underline[=== Using the Convolution Theorem]

Provided that $G(omega) = (F(omega))^2$, we use the convolution of theorem by computing the convolution $f(x)$ with itself which gives us: 
$ cal(F)((f * f)(x)) = 2pi (F(omega))^2 $

We divide both sides by $2pi$ to get: $ frac(1, 2pi) cal(F)((f * f)(x)) = (F(omega))^2 $

Using the property of the Fourier transform which is linearity, we now have: $ cal(F)(frac(1, 2pi)(f * f)(x)) = G(omega) $

As a result, we can get $g(x)$ without directly computing for $F(omega)$ by using: $ g(x) = frac(1, 2pi)(f * f)(x) $

#underline[=== Determining the Intervals]

We use the definition of convolution which is:
$(f * f)(x) = integral_(-infinity)^infinity f(x-t)f(t) dif t$

From the given function of this problem, $f(t) = 1$ when $0 <= t <= 1$. On the other hand, $f(x-t) = 1$ when $0 <= x-t <= 1.$ We can rearrange the inequality to $x-1 <= t <= x$. Thus, $f(x-t)f(t)$ is equal to the value to 0 if these two intervals don't ever overlap and it becomes equal to 1 if they do overlap.

#underline[=== Computing the Convolution with 3 cases]
*Case 1: $x > 2$ or $x < 0$*

There's no overlap between these two intervals. Therefore, $ (f * f)(x) = 0.$

*Case 2: $0 <= x <= 1$*

Here, the intervals overlap from $t = 0$ to $t = x$ so we now substitute these limits into the convolution integral:
$ (f * f)(x) = integral_0^x 1 dif t $
$ (f * f)(x) = [t]_0^x = x $

*Case 3: $1 < x <= 2$*

Here, the intervals also overlap from $t = x-1$ to $t = 1$ so we substitute these limits into the convolution integral and get:

$
(f * f)(x) = integral_(x-1)^1 1 dif t
$

$
(f * f)(x) = [t]_(x-1)^1
$

$
(f * f)(x) = 1-(x-1) = 2-x.
$

*Final convolution*

$
(f * f)(x) = cases(
  x & "if" 0 <= x <= 1,
  2-x & "if" 1 < x <= 2,
  0 & "otherwise".
)
$

== Final Answer

Given that $g(x) = frac(1, 2pi)(f * f)(x)$, we substitute it to the final convolution to get the final answer of

$
g(x) = cases(
  frac(x, 2pi) & "if" 0 <= x <= 1,
  frac(2-x, 2pi) & "if" 1 < x <= 2,
  0 & "otherwise".
)
$
All in all, by using the convolution theorem and directly evaluating the convolution integral, we were able to find a function $g: RR -> CC$ with Fourier transform $G$ satisfying $G(omega) = (F(omega))^2$ for every $omega in RR$.

\

= Problem 2

*Example 6.3.1 — Chen.* Consider an integral equation of the form

$
integral_(-infinity)^infinity e^(-|x-t|) k(t) dif t
= e^(-|x|) + |x|e^(-|x|).
$

Find a function $k: RR -> CC$ that satisfies this integral equation.

== Solution

#underline[=== Rewriting the Integral Equation
]

The convolution of two functions $ (f * k)(x) = integral_(-infinity)^infinity f(x-t)k(t) dif t.$ From the given integral equation, we let
$f(x) = e^(-|x|)$ and $g(x) = |x|e^(-|x|)$. With this, we can rewrite the integral equation as a convolution: $ (f * k)(x) = f(x) + g(x) $
\
#underline[=== Applying Fourier Transform]
If we apply the Fourier transform to both sides, we get: $cal(F)((f * k)(x)) = cal(F)(f(x) + g(x))$. Thus, using the convolution theorem and linearity of Fourier transform gives us:
$ 2pi F(omega)K(omega) = F(omega) + G(omega) $ $F(omega)$, $G(omega)$, and $K(omega)$ are the Fourier transforms of $f(x)$, $g(x)$, and $k(x)$.

From Examples 6.1.1 and 6.1.4 of the same reference, the Fourier transforms of $f(x)$ and $g(x)$ are:
$ F(omega) = frac(1, pi(1+omega^2)) "and" G(omega) = frac(1-omega^2, pi(1+omega^2)^2) $
We then substitute these into the integral equation:
$ 2pi frac(1, pi(1+omega^2)) K(omega) = frac(1, pi(1+omega^2)) + frac(1-omega^2, pi(1+omega^2)^2) $

#underline[=== Solving the Fourier Transform]
We simplify the left hand side and the right hand side.

$
frac(2, 1+omega^2) K(omega) = frac(1, pi(1+omega^2)) + frac(1-omega^2, pi(1+omega^2)^2) $
$ frac(2, 1+omega^2) K(omega) = frac((1+omega^2)+(1-omega^2), pi(1+omega^2)^2) $
$ frac(2, 1+omega^2) K(omega) = frac(2, pi(1+omega^2)^2) $
We now multiply both sides by $(1+omega^2)/2$:
$ K(omega) = frac(2, pi(1+omega^2)^2) dot frac(1+omega^2, 2) $
$ K(omega) = frac(1, pi(1+omega^2)) $

#underline[=== Applying Inverse Fourier Transform]
We are given that from Example 6.1.1 of the same reference: $cal(F)(e^(-|x|)) = frac(1, pi(1+omega^2)).$ Since the Fourier transform we got for $k(x)$ is equal to this expression, we can apply the inverse Fourier transform and get:
$ k(x) = cal(F)^(-1)(frac(1, pi(1+omega^2))) $
$ k(x) = e^(-|x|) $

== Final Answer
The function that satisfies the given integral equation is: $k(x) = e^(-|x|).$ Overall, we were able to first transform the integral equation into an algebraic equation by expressing the integral equation as a convolution and then applied the convolution theorem to solve for the unknown Fourier transform and also get the function $k(x)$ by using the inverse Fourier transform.
#pagebreak()
= Remix Problem

Given the rectangular pulse
$ f(x) = cases(1 & "if" 0 <= x <= 2, 0 & "otherwise") $
Find an integrable function $k(x)$ that satisfies the integral equation: $ integral_(-infinity)^infinity f(x-t)k(t) dif t = h(x) $
where
$ h(x) = cases(2x & "if" 0 <= x <= 2, 8-2x & "if" 2 < x <= 4, 0 & "otherwise") $

Make sure to use direct convolution and the convolution theorem to solve for $k(x)$.

== Solution

#underline[=== Solving the Convolution]

From the definition of convolution, we rewrite the given integral equation: $ (f * k)(x) = h(x) $

We compute for the self-convolution of $f(x)$:
$ (f * f)(x) = integral_(-infinity)^infinity f(x-t)f(t) dif t $

From the given function, $f(t) = 1$ when $0 <= t <= 2$. Meanwhile, $f(x-t) = 1$ when $0 <= x-t <= 2 => x-2 <= t <= x.$

#underline[=== Determining the Intervals]
*Case 1:* For $x > 4$ or $x < 0$, there's no overlap so $(f * f)(x) = 0$.
*Case 2:* For $0 <= x <= 2$, here the intervals will overlap from $t = 0$ to $t = x$ so we substitute these limits into the convolution integral.
$ (f * f)(x) = integral_0^x 1 dif t = [t]_0^x = x $
*Case 3:* For $2 < x <= 4$, the intervals will also overlap from $t = x-2$ to $t = 2$ so we substitute these limits into the convolution integral.
$ (f * f)(x) = integral_(x-2)^2 1 dif t = [t]_(x-2)^2 = 4-x $
*Final Convolution*
$ (f * f)(x) = cases(x & "if" 0 <= x <= 2, 4-x & "if" 2 < x <= 4, 0 & "otherwise") $
Therefore, we can now rewrite the integral equation as: $ (f * k)(x) = 2(f * f)(x) $

#underline[=== Using the Convolution Theorem]
We now apply the Fourier transform to both sides to solve for the unknown function: $ cal(F)((f * k)(x)) = cal(F)(2(f * f)(x)) $

Using the convolution theorem and the linearity property of the Fourier transform:
$ cal(F)((f * k)(x)) &= 2 cal(F)((f * f)(x)) \ 2pi F(omega)K(omega) &= 2(2pi F(omega)F(omega)) \ 2pi F(omega)K(omega) &= 4pi (F(omega))^2 $

We then divide both the left and the right hand side by $2pi F(omega)$ where $F(omega) != 0$ to get: $ K(omega) = frac(4pi (F(omega))^2, 2pi F(omega)) = 2F(omega) $

Provided that $F(omega)$ has only isolated zeros and Fourier transforms of integrable functions are continuous, the equality will also hold at those isolated zeros.

#underline[=== Applying Inverse Fourier Transform]
We apply it to both the left and the right hand side and use the linearity property to get:
$ cal(F)^(-1)(K(omega)) &= cal(F)^(-1)(2F(omega)) \ k(x) &= 2 cal(F)^(-1)(F(omega)) \ k(x) &= 2f(x) $

Thus, we can choose $k(x) &= 2f(x)$. To verify our answer, we substitute $k(x) = 2f(x)$ into the original convolution: $ (f * k)(x) &= integral_(-infinity)^infinity f(x-t)2f(t) dif t \ &= 2(f * f)(x) \ &= h(x) $

Therefore, we can observe that the resulting function satisfies the integral equation.

== Final Answer

A function that satisfies the given integral equation is: $ k(x) = cases(2 & "if" 0 <= x <= 2, 0 & "otherwise") $

In my remix problem, direct convolution helped us establish the relationship between the functions, while the convolution theorem allowed us to algebraically solve the integral equation.

= Reference
1. Chen, W. W. L. (2013). Chapter 6: Introduction to Fourier transforms. _Fourier series and transforms_.  Retrieved from: https://uvle.upd.edu.ph/mod/url/view.php?id=103217