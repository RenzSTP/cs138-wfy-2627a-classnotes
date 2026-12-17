#import "../assets.typ": qa,solution-box

#set par(justify: true)
#set table(stroke: 0.5pt + rgb("#999999"), inset: 4pt)
#set math.vec(delim: "[")
#set math.mat(delim: "[")


*Compendium Problems*
#qa(auth: "DOMONDON, GERON WARREN")[
  *Edwards & Penney Problem Set 9.7, item 17*
  
  The velocity potential function $u(r, theta)$ for steady ﬂow of
  an ideal ﬂuid around a cylinder of radius $r = a $ satisﬁes
  the boundary value problem 

  $
    r^2 u_(r r) + r u_r + u_(theta theta) = 0, (r > a) \
    u_r (a, theta) = 0 \
    u_r (a, theta) = u_r (a, -theta) \
    lim_(r -> oo) [u(r, theta) - U_0  r cos theta] = 0

  $

  *a)* By separation of variables, derive the conclusion 

   $
    u(r, 0) = U_0/r (r^2 + a^2) cos theta
   $
][
  First, we factor the PDE such that

  $
    u(r, theta) = R(r) Theta(theta) // goal
  $
  
  Starting from the given equation,
  
  $
    r^2 u_(r r) + r u_r + u_(theta theta) = 0 \
    => r^2 R'' Theta + r R' Theta + R Theta'' = 0 \
    (r^2 R'' + r R') Theta = -R Theta'' \
    Theta''/Theta = -(r^2 R'' + r R')/R = -lambda
  $
  
  Now, solve both ODEs. Let us start with $Theta$.
  
  $
    Theta'' = -lambda Theta \
    => Theta'' + lambda Theta = 0, quad Theta(theta + 2 pi) = Theta(theta), quad Theta(-theta) = Theta(theta)
  $
  
  Note that the BCs above were derived from the given. Periodicity comes from $u$ being single-valued, and evenness comes from $u(r, theta) = u(r, -theta) "(given)"$.
  
  Also note that we already know the general solution form for $Theta$:
  
  $
    lambda = n^2, quad Theta_n = A cos(n theta) + B sin(n theta), quad n = 0, 1, 2, dots
  $
  
  Imposing evenness,
  
  $
    Theta_n (-theta) = A cos(n theta) - B sin(n theta) \
    Theta_n (-theta) = Theta_n (theta) => 2 B sin(n theta) = 0 \
    => B = 0
  $
  
  Hence the eigenvalues and eigenfunctions are
  
  $
    lambda = n^2, quad Theta_n = cos(n theta), quad n = 0, 1, 2, dots
  $
  
  Now we consider $R(r)$. From $(r^2 R'' + r R')/R = lambda$ with $lambda = n^2$,
  
  $
    r^2 R'' + r R' = n^2 R \
    => r^2 R'' + r R' - n^2 R = 0
  $
  
  This has the form of a Cauchy-Euler equation, so we try the substitution $R = r^m$:
  
  $
    R' = m r^(m-1), quad R'' = m(m-1) r^(m-2) \
    => r^2 R'' = m(m-1) r^m, quad r R' = m r^m \
    => [m(m-1) + m - n^2] r^m = 0 \
    => (m^2 - n^2) r^m = 0 \
    => m^2 = n^2 \
    m = +n, -n
  $
  
  Case $n >= 1$:
  
  $
    R_n = A_n r^n + B_n r^(-n)
  $
  
  Case $n = 0$:
  
  $
    m = 0 "is a double root, so" r^0 = 1 "is only one solution" \
    "Try" R = ln r: quad R' = 1/r, quad R'' = -1/r^2 \
    => r^2 R'' + r R' = -1 + 1 = 0 \
    => R_0 = A_0 + B_0 ln r
  $
  
  Now, we superpose $R$ and $Theta$ to obtain the general solution:
  
  $
    u(r, theta) = A_0 + B_0 ln r + sum_(n=1)^(infinity) (A_n r^n + B_n r^(-n)) cos(n theta)
  $
  
  Note that the constants of $Theta_n$ were absorbed by $A_n$ and $B_n$. Imposing the condition at infinity, we form the difference
  
  $
    u - U_0 r cos theta = A_0 + B_0 ln r + (A_1 - U_0) r cos theta + B_1 r^(-1) cos theta \
    + sum_(n=2)^(infinity) (A_n r^n + B_n r^(-n)) cos(n theta)
  $
  
  Here the $n = 1$ terms have been grouped together. For this to vanish as $r -> infinity$ for every $theta$, each coefficient of $cos(m theta)$ must vanish separately (by orthogonality).
  
  $
    m = 0: quad A_0 + B_0 ln r -> 0 => B_0 = 0, quad A_0 = 0 \
    m = 1: quad (A_1 - U_0) r + B_1/r -> 0 => A_1 = U_0 \
    m >= 2: quad A_m r^m + B_m r^(-m) -> 0 => A_m = 0
  $
  
  The terms $B_m r^(-m)$ already decay, so they are not yet determined. This leaves
  
  $
    u(r, theta) = U_0 r cos theta + sum_(n=1)^(infinity) B_n r^(-n) cos(n theta)
  $
  
  Imposing $u_r (a, theta) = 0$,
  
  $
    u_r (a, theta) = U_0 cos theta - sum_(n=1)^(infinity) n B_n a^(-n-1) cos(n theta) = 0 \
    => (U_0 - B_1/a^2) cos theta - sum_(n=2)^(infinity) n B_n a^(-n-1) cos(n theta) = 0
  $
  
  Again by orthogonality, each coefficient must vanish separately.
  
  $
    m = 1: quad U_0 - B_1/a^2 = 0 => B_1 = U_0 a^2 \
    m >= 2: quad m B_m a^(-m-1) = 0 => B_m = 0
  $
  
  Only the $n = 1$ terms survive, so
  
  $
    u(r, theta) = U_0 r cos theta + (U_0 a^2)/r cos theta \
    = U_0 (r + a^2/r) cos theta
  $
  
  Solving this, we get
  
  $
    u(r, theta) = (U_0/r)(r^2 + a^2) cos theta
  $
]


#qa(auth: "DOMONDON, GERON WARREN")[
  *b)* Hence show that the velocity components of the ﬂow
  are

  $
    u_x = U_0/r^2 (r^2 - a^2 cos 2 theta) \
    "and" \
    u_y = -U_0/r^2 a^2 sin 2 theta
  $

  ][
  Starting from the solution of part (a),
  
  $
    u(r, theta) = U_0 (r + a^2/r) cos theta
  $
  
  Since $x = r cos theta$ and $r^2 = x^2 + y^2$, we can write $u$ in Cartesian form,
  
  $
    u = U_0 r cos theta + (U_0 a^2)/r^2 dot r cos theta \
    => u(x, y) = U_0 x + (U_0 a^2 x)/(x^2 + y^2)
  $
  
  Now we differentiate with respect to $x$
  
  $
    u_x = U_0 + U_0 a^2 ((x^2 + y^2) - x (2x))/(x^2 + y^2)^2 \
    = U_0 + U_0 a^2 (y^2 - x^2)/(x^2 + y^2)^2
  $
  
  Converting back to polar, $y^2 - x^2 = r^2 sin^2 theta - r^2 cos^2 theta = -r^2 cos(2 theta)$ and $(x^2 + y^2)^2 = r^4$, so
  
  $
    u_x = U_0 - U_0 a^2 (r^2 cos(2 theta))/r^4 \
    = U_0 - (U_0 a^2 cos(2 theta))/r^2 \
    = U_0/r^2 (r^2 - a^2 cos(2 theta))
  $
  
  Next we differentiate with respect to $y$. Only the denominator depends on $y$.
  
  $
    u_y = U_0 a^2 x dot (-2y)/(x^2 + y^2)^2 \
    = -(2 U_0 a^2 x y)/(x^2 + y^2)^2
  $
  
  Converting to polar, $x y = r^2 cos theta sin theta = (r^2/2) sin(2 theta)$, so
  
  $
    u_y = -(2 U_0 a^2)/r^4 dot (r^2/2) sin(2 theta) \
    = -(U_0 a^2 sin(2 theta))/r^2
  $
  
  Hence the velocity components are
  
  $
    u_x = U_0/r^2 (r^2 - a^2 cos(2 theta)), quad
    u_y = -U_0/r^2 a^2 sin(2 theta)
  $


]

*Remix Problem*
#qa(auth: "DOMONDON, GERON WARREN")[
  Let's go back to the first problem. Instead of having mixed boundary cons $u_r (a, theta) = 0$, consider the problem with a Dirichlet BC instead.

    $
    r^2 u_(r r) + r u_r + u_(theta theta) = 0, (r > a) \
    u (a, theta) = 0 \
    u_r (a, theta) = u_r (a, -theta) \
    lim_(r -> oo) [u(r, theta) - U_0  r cos theta] = 0

    $
][
    

Only the boundary condition changed, so we can still use the general solution obtained from a):

$
  u(r, theta) = A_0 + B_0 ln r + sum_(n=1)^(infinity) (A_n r^n + B_n r^(-n)) cos(n theta)
$

Imposing the condition at infinity, we form the difference

$
  u - U_0 r cos theta = A_0 + B_0 ln r + (A_1 - U_0) r cos theta + B_1 r^(-1) cos theta \
  + sum_(n=2)^(infinity) (A_n r^n + B_n r^(-n)) cos(n theta)
$

For this to vanish as $r -> infinity$ for every $theta$, each coefficient of $cos(m theta)$ must vanish separately (by orthogonality).

$
  m = 0: quad A_0 + B_0 ln r -> 0 => B_0 = 0, quad A_0 = 0 \
  m = 1: quad (A_1 - U_0) r + B_1/r -> 0 => A_1 = U_0 \
  m >= 2: quad A_m r^m + B_m r^(-m) -> 0 => A_m = 0
$

The terms $B_m r^(-m)$ already decay, so they are not yet determined. This leaves

$
  u(r, theta) = U_0 r cos theta + sum_(n=1)^(infinity) B_n r^(-n) cos(n theta)
$

Imposing $u(a, theta) = 0$,

$
  u(a, theta) = U_0 a cos theta + sum_(n=1)^(infinity) B_n a^(-n) cos(n theta) = 0 \
  => (U_0 a + B_1/a) cos theta + sum_(n=2)^(infinity) B_n a^(-n) cos(n theta) = 0
$

Again by orthogonality, each coefficient must vanish separately.

$
  m = 1: quad U_0 a + B_1/a = 0 => B_1 = -U_0 a^2 \
  m >= 2: quad B_m a^(-m) = 0 => B_m = 0
$

Only the $n = 1$ terms survive, so

$
  u(r, theta) = U_0 r cos theta - (U_0 a^2)/r cos theta \
  = U_0 (r - a^2/r) cos theta
$

Solving this, we get

$
  u(r, theta) = (U_0/r)(r^2 - a^2) cos theta
$
]