// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
// #set par(justify: true, first-line-indent: 2.0em)
#show title: set align(center)
#show title: set text(size: 48pt)

  // I really hate how this is not the default
#set math.mat(delim: "[")

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")

// IMPORTS
#import "../assets.typ": notes, definition, theorem, algorithm, example, note, section-subheading, section-emphasis, qa

/// END STYLING PREAMBLE
// SECTION HEADER
#show: notes.with(
  title: [Compendium Problem 1],
  subtitle: [Miniarc 3.8 · Matias, Gabriel Ian Carl], 
)

#qa(auth: "MATIAS, Gabriel Ian Carl")[
  *Source:* Problem 1 from Chen (2013):
#let dotline(w) = box(baseline: -0.25em, line(length: w, stroke: (dash: "dotted", thickness: 1.2pt)))

1. Consider the function $f : bb(R) -> bb(C)$, given for every $x in bb(R)$ by
$ f(x) = cases(
  1 - (|x|) / a & "if" |x| <= a\,,
  0 & "if" |x| > a\,,
) $
where $a in bb(R)$ is positive and fixed. Show that its Fourier transform $F$ is given by
$ F(w) = cases(
  (1 - cos(a w)) / (pi a w^2) & "if" w != 0\,,
  a / (2pi) & "if" w = 0\,.
) $
#footnote[In the given reading, it had 
$F(w) = cases(
  (1 - cos(a w)) / (pi a w^2) & "if" w != 0\,,
  0 & "if" w = 0\,.
) $
however, that is apparently a mistake.]Note that a small change has been made to the cases for $F(w)$

][
  *Solution:*

  Recall the formula for the *Fourier transform*:
  $ 
    F[f](w) = 1/(2pi) integral^infinity_(-infinity) f(x) e^(-i w x)dif x
  $
  and *Euler's formula*:
  $
    e^(-i w x) = cos(w x) - i sin(w x)
  $
  Applying the formulas we get:
  $ 
    F[f](w) = 1/(2pi) integral^infinity_(-infinity) (1-(|x|)/a) (cos(w x) - i sin(w x))dif x 
  $ when $-a <= x <= a$ and 
  
  $ 
    F[f](w) = 1/(2pi) integral^infinity_(-infinity) (0) (cos(w x) - i sin(w x))dif x = 0
  $ when $x < -a or x > a$.

  We now focus on $-a <= x <= a$.

  Note that $f(x) = 1-(|x|)/a$ is an *even* function which makes $(1-(|x|)/a) (i sin (w x))$ an *odd* function which will disappear in the symmetric integral.  
  
  As such we now have:
  
  $ 
    F[f](w) &= 1/(2pi) integral^a_(-a) (1-(|x|)/a) (cos(w x) - i sin(w x))dif x \

    &= 1/(2pi) integral^a_(-a) (1-(|x|)/a) cos(w x )dif x \
    
    &= 1/pi integral^a_(0) (1-(|x|)/a) cos(w x )dif x 
  $
  \
  Applying IBP:
  $ 
    F[f](w) &=1/pi ( [(1 - x / a) (sin(w x)) / w]_0^a - integral_0^a (- 1 / a) (sin(w x)) / w dif x)\
    
    &= 1/pi ((0 - 0) - integral_0^a (- 1 / a) (sin(w x)) / w dif x)\
    
    &= 1/pi (1 / (a w) integral_0^a sin(w x) dif x) \
    
    &= 1/pi ( 1 / (a w) [- (cos(w x)) / w]_0^a) \
    
    &= 1/pi ( 1 / (a w^2) (- cos(a w) - (- cos(0)))) \
    &= (1 - cos(a w)) / (pi a w^2) 
  $

  Clearly, this obtained Fourier transform $F$ works for $w != 0$.  To see if it evaluates to $a / (2pi)$ when $w = 0$,  we take the limit of $F$ as $w->0$.

  $
    lim_(w->0) F(w) &= lim_(w->0) (1 - cos(a w)) / (pi a w^2) \

    &= lim_(w->0) (a sin (a w)) / (2pi a w) "(Applying L'Hopital's Rule)"\
    &= lim_(w->0) ( sin (a w)) / (2pi  w)\
    &= lim_(w->0) ( a cos (a w)) / (2pi) "(Applying L'Hopital's Rule)"\
    &=  ( a (1)) / (2pi) \
    &=  a / (2pi) \
  $
  Which is exactly what we wanted to show.
    \
  
]
#show: notes.with(
  title: [Compendium Problem 2],
  subtitle: [ Arc 8 · Matias, Gabriel Ian Carl], 
)

#qa(auth: "MATIAS, Gabriel Ian Carl")[
  *Source:* Problem 2 from Chen (2013):
  
  2. Consider the function $f : bb(R) -> bb(C)$, given for every $x in bb(R)$ by
$ f(x) = cases(
  sin x & "if" |x| <= pi\,,
  0     & "if" |x| > pi\,.
) $
Show that its Fourier transform $F$ is given by
$ F(w) = cases(
  - (i sin(pi w)) / (pi (1 - w^2)) & "if" w != plus.minus 1\,,
  minus.plus i / 2 & "if" w = plus.minus 1\,.
) $][
*Solution:*

  Recall the formula for the *Fourier transform*:
  $ 
    F[f](w) = 1/(2pi) integral^infinity_(-infinity) f(x) e^(-i w x)dif x
  $
  and *Euler's formula*:
  $
    e^(-i w x) = cos(w x) - i sin(w x)
  $
  Applying the formulas we get:
  $ 
    F[f](w) = 1/(2pi) integral^infinity_(-infinity) (sin x) (cos(w x) - i sin(w x))dif x 
  $ when $-pi <= x <= pi$ and 
  
  $ 
    F[f](w) = 1/(2pi) integral^infinity_(-infinity) (0) (cos(w x) - i sin(w x))dif x = 0
  $ when $x < -pi or x > pi$.

  We now focus on $-a <= x <= a$.
  Note that $sin x cos w x$ is an *odd* function which will disappear in the symmetric integral.

  As such, we have:
  $ 
    F[f](w) &= 1/(2pi) integral^pi_(-pi) (sin x) (cos(w x) - i sin(w x))dif x\ 
    &= -1/(pi) integral^pi_(0) i sin(w x) sin x dif x 
  $  

  $
    &= - i / (2 pi) [ (sin((1 - w)x)) / (1 - w) - (sin((1 + w)x)) / (1 + w) ]_0^pi \
    &= - i / (2 pi) [ (sin(pi - pi w)) / (1 - w) - (sin(pi + pi w)) / (1 + w) ] \
    &= - i / (2 pi) [ (sin(pi w)) / (1 - w) + (sin(pi w)) / (1 + w) ] \
    &= - i / (2 pi) sin(pi w) [ 1 / (1 - w) + 1 / (1 + w) ] \
    &= - i / (2 pi) sin(pi w) [ 2 / (1 - w^2) ] \
    &= - (i sin(pi w)) / (pi (1 - w^2)) 
  $

  Note that this obtained Fourier transform $F$ applies when $w != plus.minus 1$.  To see if $F(w) = minus.plus i/2$ when $w = -1 "or" 1$,
  we take the limit of $F$ as $w->-1$ and $w->1$.

  For $w->-1$:
  $
    lim_(w->-1) F(w) &= lim_(w -> 1) - (i sin(pi w)) / (pi (1 - w^2)) \
    &= lim_(w -> 1) (- i pi cos(pi w)) / (- 2 pi w) \
    &= (i cos(pi)) / 2 \
    &= - i / 2 
  $
  For $w->1$:
  $
    lim_(w->1) F(w) &= lim_(w -> 1) - (i sin(pi w)) / (pi (1 - w^2)) \
    &= lim_(w -> -1) (- i pi cos(pi w)) / (- 2 pi w) \
    &= (i cos(-pi)) / (-2) \
    &= i / 2 
  $
  \
  Which is what we wanted to show.
]

#pagebreak()

#show: notes.with(
  title: [Remix Problem],
  subtitle: [ Arc 8 · Matias, Gabriel Ian Carl], 
)

#qa(auth: "MATIAS, Gabriel Ian Carl")[
  Consider the function $F : bb(R) -> bb(C)$, given for every $w in bb(R)$ by
$ F(w) = cases(
  (1 - cos(a w)) / (pi a w^2) & "if" w != 0\,,
  a / (2 pi) & "if" w = 0\,,
) $
where $a in bb(R)$ is positive and fixed. Show that its inverse Fourier transform $f$ is given by
$ f(x) = cases(
  1 - (|x|) / a & "if" |x| <= a\,,
  0 & "if" |x| > a\,.
) $
][
  *Solution:*

  Recall the formula for the *inverse Fourier transform*:
  $ 
    f(x) = integral^infinity_(-infinity) F(w) e^(i w x)dif x
  $


  Plugging this in:

$ f(x)
  &= integral_(-infinity)^infinity F(w) e^(i w x) dif w \
  
  &= integral_(-infinity)^infinity (1 - cos(a w)) / (pi a w^2) (cos(w x) + i sin(w x)) dif w \
  
  &= 2 / (pi a) integral_0^infinity ((1 - cos(a w)) cos(w x)) / w^2 dif w \
  &= 2 / (pi a) ([- ((1 - cos(a w)) cos(w x)) / w]_0^infinity \

  &+ integral_0^infinity (a sin(a w) cos(w x) - x (1 - cos(a w)) sin(w x)) / w dif w) \
  
  &= 2 / (pi a) integral_0^infinity ((a + x) / 2 sin((a + x) w) + (a - x) / 2 sin((a - x) w) - x sin(x w)) / w dif w \
  
  &= 2 / (pi a) integral_0^infinity (|a + x| / 2 sin(|a + x| w) + (|a - x|) / 2 sin(|a - x| w) - |x| sin(|x| w)) / w dif w \
  $
  
  $
  &= 2 / (pi a) ((|a + x|) / 2 dot pi / 2 + (|a - x|) / 2 dot pi / 2 - |x| dot pi / 2) \
  
  &= (|a + x| + |a - x| - 2 |x|) / (2 a) \
  $
  Which resolves into:
  $ f(x) = cases(
  1 - (|x|) / a & "if" |x| <= a\,,
  0 & "if" |x| > a\,.
) $
]
= Reference
#par(hanging-indent: 0.5in)[Chen, W. W. L. (2013). Problems for Chapter 6.  _Fourier series and transforms_.  Retrieved from: https://uvle.upd.edu.ph/mod/url/view.php?id=103217]