#import "../assets.typ": qa, note, solution-box, question-box

#set page("a4")
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

#set math.mat(delim: "[")

= Solved Problems
== Trench, Elementary Differential Equations with Boundary Value Problems, Section 12.2, Exercise 63.a

#qa(auth: "ELIZARDE, Samantha Coleen")[
  Suppose $g$ is differentiable and $f$ is twice differentiable on $(-infinity, infinity)$, and let $ u_0(x,t) = (f(x+a t)+f(x-a t))/(2) $ and $ u_1(x,t)=(1)/(2a) integral_(x-a t)^(x+a t) g(u)d u $
  (a) Show that $ (partial^2u_0)/(partial t^2) = a^2 (partial^2 u_0)/(partial x^2), #h(1em) -infinity<x<infinity, #h(1em) t>0 $
  and $ u_0(x,0)=f(x), #h(1em) (partial u_0)/(partial t)(x,0)=0, #h(1em) -infinity<x<infinity $
][
  We get the partial derivatives with respect to $x$ and $t$, then differentiate it again with respect to $x$ and $t$ respectively to get the second partial derivatives.
  $ u_0(x,t)=1/2[f(x+a t)+f(x-a t)] $
  Getting the first partial derivative with respect to $x$ using the Chain Rule,
  $ (partial u_0)/(partial x)=1/2[f'(x+a t) (partial(x+a t))/(partial x)+f'(x-a t)(partial(x-a t))/(partial x)] $
  Simplifying $ (partial(x+a t))/(partial x)=(partial(x-a t))/(partial x)=1 $
  So we get
  $ (partial u_0)/(partial x)=1/2[f'(x+a t)+f'(x-a t)] $
  Differentiating with respect to $x$,
  $ (partial^2 u_0)/(partial x^2)=1/2[f''(x+a t) (partial(x+a t))/(partial x)+f''(x-a t)(partial(x-a t))/(partial x)] $
  Simplifying, we get the second partial derivative with respect to $x$,
  $ (partial^2 u_0)/(partial x^2)=1/2[f''(x+a t)+f''(x-a t)] $
  Getting the first partial derivative with respect to $t$ using the Chain Rule,
  $ (partial u_0)/(partial t)=1/2[f'(x+a t) (partial(x+a t))/(partial t)+f'(x-a t)(partial(x-a t))/(partial t)] $
  Simplifying $ (partial(x+a t))/(partial t)=a \
  (partial(x-a t))/(partial t)=-a $
  So we get
  $ (partial u_0)/(partial t)=1/2[a f'(x+a t)-a f'(x-a t)] \
  (partial u_0)/(partial t)=a/2[f'(x+a t)-f'(x-a t)]
  $
  Differentiating with respect to $t$,
  $ (partial^2 u_0)/(partial t^2)=a/2[f''(x+a t) (partial(x+a t))/(partial t)-f''(x-a t)(partial(x-a t))/(partial t)] $
  Simplifying, we get the second partial derivative with respect to $t$,
  $ (partial^2 u_0)/(partial t^2)=a/2[a f''(x+a t)+a f''(x-a t)]\
  (partial^2 u_0)/(partial t^2)=a^2/2[f''(x+a t)+f''(x-a t)]
  $
  From these two equations, we notice that the second partial derivative with respect to $x$ is simply the second partial derivate with respect to $t$ multiplied by the constant $a$ squared.
  $ (partial^2 u_0)/(partial t^2)=a^2/2[f''(x+a t)+f''(x-a t)] \ = a^2(1/2[f''(x+a t)+f''(x-a t)])=a^2((partial^2 u_0)/(partial x^2)) $
  $ =>(partial^2 u_0)/(partial t^2)=a^2(partial^2 u_0)/(partial x^2) $
  Next, we verify the initial condition $u_0(x,0)=f(x)$
  $ u_0(x,0)&=(f(x+a(0))+f(x-a(0)))/(2) \
  &=(f(x)+f(x))/2 \
  &=f(x)
  $
  Thus, the condition $u_0(x,0)=f(x)$ is satisfied. 
  
  We then verify the initial condition $(partial u_0)/(partial t)(x,0)=0$
  From our previous calculation for $(partial u_0)/(partial t)$,
  $ 
  (partial u_0)/(partial t)(x,0)&=a/2[f'(x+a(0))-f'(x-a(0))] \
  &= a/2[f'(x)-f'(x)] \
  &=0 
  $ 
  Thus, $(partial u_0)/(partial t)(x,0)=0$. 
  
  All conditions have been proven. #box(square(size: 0.5em, fill: black))

  (Part b of this problem asks us to prove $u_1$, and the initial conditions $u_1(x,0)=0$ and $(partial u_1)/(partial t)(x,0)=g(x)$. This, together with the proof above, can be used to arrive at d'Alembert's formula $ u(x,t)=(f(x+a t)+f(x-a t))/(2)+1/(2a) integral_(x-a t)^(x+a t)g(s)d s $ for part c.)
]

== Trench, Elementary Differential Equations with Boundary Value Problems, Section 12.2, Exercise 67

#qa(auth: "ELIZARDE, Samantha Coleen")[
  In Exercises 64-68 use the result of Exercise 63 to find a solution of
  $ u_(t t) = a^2 u_(x x), −infinity < x < infinity $ 
  that satisfies the given initial conditions.

  67. $ u(x,0)=x^3, #h(1em) u_(t)(x,0)=6x^2, #h(1em) -infinity<x<infinity $
][
  First, we determine the initial conditions $f(x)$ and $g(x)$ which represent the initial displacement and initial velocity, respectively.

  From the given, at $t=0$, $u(x,0)=x^3$, which gives the initial displacement. 
  $ f(x) = x^3 $
  Additionally, $u_(t)(x,0)=6x^3$, which gives the initial velocity.
  $ g(x) = 6x^2 $
  Substituting these into d'Alembert's formula,
  $ u(x,t)=((x+a t)^3+(x-a t)^3)/(2)+1/(2a) integral_(x-a t)^(x+a t)6s^2 d s $
  Expanding and simplifying the first term,
  $
  &=u(x,t)=((x+a t)^3+(x-a t)^3)/(2) \
  &=((x^3+3x^2a t+3x a^2t^2+a^3t^3) + (x^3-3x^2a t+3x a^2t^2-a^3t^3))/2 \
  &=(2x^3+6x a^2t^2)/2 \
  &=x^3+3x a^2t^2
  $
  Evaluating the second term,
  $
  &=1/(2a) integral_(x-a t)^(x+a t)6s^2 d s \
  &=1/(2a)[2s^3]_(x-a t)^(x+a t) \
  &=1/(2a)[2(x+a t)^3-2(x-a t)^3] \
  &=1/(a)[(x^3+3x^2a t+3x a^2t^2+a^3t^3) - (x^3-3x^2a t+3x a^2t^2-a^3t^3)] \
  &=1/(a)(6x^2a t+2a^3t^3) \
  &=6x^2t+3a^2t^3
  $
  Combining both terms,
  $ u(x,t)=x^3+6x^2t+3a^2x t^2+2a^2t^3 $
  This gives the solution from d'Alembert's formula.
  
  We verify the initial condition $u(x,0)=x^3$.
  
  Substituting $t=0$,
  $ 
  u(x,0)&=x^3+6x^2(0)+3a^2x (0)^2+2a^2(0)^3 \
  &=x^3
  $
  Thus, the the condition $u(x,0)=x^3$ holds.

  Next, we verify the condition $u_t(x,0)=6x^2$.
  
  Differentiating $u(x,t)$ with respect to $t$,
  $
  u_(t)(x,t)=6x^2+6a^2x t+6a^2t^2
  $
  Substituting $t=0$,
  $
  u_(t)(x,0)&=6x^2+6a^2x (0)+6a^2(0)^2 \
  &= 6x^2
  $
  Thus, $u_t(x,0)=6x^2$.

  Both initial conditions are satisfied by the solution. #box(square(size: 0.5em, fill: black))

]

= Remixed Problem
== Based on Trench, Elementary Differential Equations with Boundary Value Problems, Section 12.2, Exercises 63 and 67
#question-box[
Consider a wave with an initial displacement given by the following piecewise function: 
$ f(x) = 
cases(
  (1-x^2)^3 #h(2em) text("for")-1<=x<=1, 
  0 #h(5.5em) text("otherwise")
)
$
The wave propagates according to the wave equation $ (partial^2 u)/(partial t^2)=a^2 (partial^2 u)/(partial x^2) $
Or equivalently, $ u_(t t)=a^2 u_(x x) $

Consider an initial velocity $ u_t (x,0)=-a f'(x) $
(a) Determine the piecewise function $g(x)$.

(b) Use d'Alembert's formula to obtain the solution $u(x,t)$.

(c) The solution can be expressed as $u(x,t)=f(x-a)$. Describe the behavior of the wave based on this. 
]
\
\
\
*Reference*

Trench, William F., "Elementary Differential Equations with Boundary Value Problems" (2013). Faculty Authored and Edited Books & CDs. 9.
https://digitalcommons.trinity.edu/mono/9 