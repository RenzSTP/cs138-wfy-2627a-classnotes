#import "../assets.typ": *

#set page(
  header: numbered-header[CS 138 / Numerical methods for PDEs],
  numbering: "1",
)

#set par(justify: true, first-line-indent: 0pt)

// results table: header row + rows of strings
#let results-table(header, rows) = align(center, table(
  columns: header.len(),
  align: center + horizon,
  table.header(..header.map(h => [*#h*])),
  ..rows.flatten(),
))

#qa(auth: "Sison, Russell Lawrence")[
  #set par(first-line-indent: 0pt)
  *Compendium Problem 1.* _Source:_ Burden and Faires, _Numerical Analysis_, 9th ed., Exercise Set 12.3, \#3.

  The wave equation $u_(t t) - u_(x x) = 0$ on $0 < x < pi$ with $u(0, t) = u(pi, t) = 0$, $u(x, 0) = sin x$, $u_t (x, 0) = 0$ is solved by the explicit Finite-Difference Algorithm 12.4. Find the largest allowable time step for $h = pi slash 10$ and for $h = pi slash 20$, and decide whether the book's three runs ($h = pi slash 10$, $k = 0.05$; $h = pi slash 20$, $k = 0.1$; $h = pi slash 20$, $k = 0.05$) satisfy it.
][
  #set par(first-line-indent: 0pt)
  *Step 1: data.*
  $ u_(t t) = c u_(x x), quad c = 1, quad sqrt(c) = 1, quad u = cos t sin x. $

  *Step 2: CFL.*
  $ nu = (sqrt(c) k) / h <= 1 quad ==> quad k <= h. $

  *Step 3: limits.*
  $ h = pi / 10 quad ==> quad k_max = pi / 10 = 0.3142, quad quad h = pi / 20 quad ==> quad k_max = pi / 20 = 0.1571. $

  *Step 4: Courant number of each run.*
  $ nu_1 = 0.05 / (pi slash 10) = 0.159, quad nu_2 = 0.1 / (pi slash 20) = 0.637, quad nu_3 = 0.05 / (pi slash 20) = 0.318, quad "all" <= 1. space checkmark $

  *Step 5: results at $t = 0.5$, $x = pi slash 2$ (exact $cos(0.5) = 0.8775826$).*
  #align(center)[
    #table(
      columns: 5,
      align: center,
      [$h$], [$k$], [steps], [$w$], [$|w - u|$],
      [$pi slash 10$], [$0.05$], [$10$], [$0.8785407$], [$9.58 times 10^(-4)$],
      [$pi slash 20$], [$0.1$], [$5$], [$0.8777292$], [$1.47 times 10^(-4)$],
      [$pi slash 20$], [$0.05$], [$10$], [$0.8778039$], [$2.21 times 10^(-4)$],
    )
  ]
  The first two $w$ values match the book's answers.

  *Step 6: fewest equal steps to $t = 0.5$ at the limit* ($N >= 0.5 slash k_max$, rounded up).
  $ h = pi / 10: quad 0.5 / 0.3142 = 1.59 quad ==> quad N = 2, quad k = 0.25, quad nu = 0.796, $
  $ h = pi / 20: quad 0.5 / 0.1571 = 3.18 quad ==> quad N = 4, quad k = 0.125, quad nu = 0.796. $
]

#qa(auth: "Sison, Russell Lawrence")[
  #set par(first-line-indent: 0pt)
  *Compendium Problem 2* _Source:_ Burden and Faires, _Numerical Analysis_, 9th ed., Exercise Set 12.2, \#5(a).

  Use the Forward-Difference method for $u_t - u_(x x) = 0$ on $0 < x < 2$, $u(0, t) = u(2, t) = 0$, $u(x, 0) = sin(2 pi x)$, with $h = 0.4$. Compare the results at $t = 0.5$ for $k = 0.1$ and $k = 0.05$ with the exact solution $u = e^(-4 pi^2 t) sin(2 pi x)$.
][
  #set par(first-line-indent: 0pt)
  *Step 1: mesh.*
  $ m = 2 / 0.4 = 5, quad x_i = 0.4 i, quad i = 1, dots, 4. $

  *Step 2: initial data.*
  $ w_i^0 = sin(0.8 pi i) quad ==> quad bold(w)^((0)) = (0.5878, -0.9511, 0.9511, -0.5878)^T. $

  *Step 3: mesh ratio $r = k slash h^2$.*
  $ k = 0.1: quad r = 0.1 / 0.16 = 0.625 > 1/2, quad quad k = 0.05: quad r = 0.05 / 0.16 = 0.3125 <= 1/2. $

  *Step 4: one step by hand ($k = 0.1$).*
  $ w_1^1 = (1 - 2r) w_1^0 + r (w_2^0 + w_0^0) = (-0.25)(0.5878) + 0.625(-0.9511) = -0.7414. $

  *Step 5: eigen-mode.*
  $ sin(0.8 pi i) = sin((4 pi i) / 5) quad ==> quad j = 4 = m - 1 quad ==> quad bold(w)^((n)) = mu^n bold(w)^((0)), $
  $ mu = 1 - 4 r sin^2 ((4 pi) / 10) = 1 - 3.618 r. $

  *Step 6: multipliers.*
  $ r = 0.625: quad mu = -1.2613, quad quad r = 0.3125: quad mu = -0.1306. $
  Check against Step 4: $-1.2613 times 0.5878 = -0.7414$. ✓

  *Step 7: number of steps to $t = 0.5$.*
  $ n = 0.5 / 0.1 = 5, quad quad n = 0.5 / 0.05 = 10. $

  *Step 8: values at $t = 0.5$.*
  #align(center)[
    #table(
      columns: 5,
      align: center,
      [$k$], [$r$], [$mu^n$], [$w_(2, n)$ ($x = 0.8$)], [$w_(4, n)$ ($x = 1.6$)],
      [$0.1$], [$0.625$], [$(-1.2613)^5 = -3.192$], [$3.0356$], [$1.8761$],
      [$0.05$], [$0.3125$], [$(-0.1306)^10 = 1.45 times 10^(-9)$], [$-1.38 times 10^(-9)$], [$-8.5 times 10^(-10)$],
    )
  ]
  These match the book's answers ($3.035630$, $-3.035630$, $1.876122$ for $k = 0.1$).

  *Step 9: exact solution.*
  $ u(x, 0.5) = e^(-2 pi^2) sin(2 pi x) approx 2.67 times 10^(-9) sin(2 pi x) approx 0. $

  *Step 10: errors.*
  $ k = 0.1: quad |w - u| approx 3, quad quad k = 0.05: quad |w - u| approx 10^(-9). $

  *Step 11: threshold on this mesh.*
  $ r^*(5) = 1 / (2 cos^2 (pi slash 10)) = 0.553 < 0.625 = r_(k = 0.1). $

  *Step 12: conclusion.*
  $ |mu| = 1.26 > 1 "(unstable)" quad "vs" quad |mu| = 0.13 < 1 "(stable)". $
]

#qa(auth: "Sison, Russell Lawrence")[
  #set par(first-line-indent: 0pt)
  *Remixed Problem.*

  Take the wave problem of Solved Problem \#1 ($u_(t t) = u_(x x)$ on $0 < x < pi$, $u(x, 0) = sin x$, $u_t (x, 0) = 0$), but tie the time step to the mesh by $k = 1.01 h$, which is $1%$ above the CFL limit. Decide whether the explicit scheme is stable for $h = pi slash 10$ ($m = 10$) and for $h = pi slash 40$ ($m = 40$). For the unstable one, predict the step at which the round-off-seeded error first exceeds $2$ (the exact solution never exceeds $1$), and compare with an actual run.
][
  #set par(first-line-indent: 0pt)
  *Step 1: mode equation.*
  $ u_i^(k+1) = 2 u_i^k - u_i^(k-1) + nu^2 (u_(i+1)^k - 2 u_i^k + u_(i-1)^k), quad u_i^k = G^k sin((j pi i) / m) $
  $ ==> quad G^2 - 2 b G + 1 = 0, quad b = 1 - 2 nu^2 sin^2 ((j pi) / (2m)). $

  *Step 2: growth factor.*
  $ |b| <= 1 quad ==> quad |G| = 1 "(stable)", quad quad |b| > 1 quad ==> quad |G| = |b| + sqrt(b^2 - 1) > 1 "(unstable)". $

  *Step 3: worst mode.*
  $ j = m - 1: quad sin((m - 1) pi / (2m)) = cos(pi / (2m)) quad ==> quad nu <= nu^*(m) = 1 / cos(pi slash (2m)). $

  *Step 4: thresholds.*
  $ nu^*(10) = 1 / cos(pi slash 20) = 1.0125, quad quad nu^*(40) = 1 / cos(pi slash 80) = 1.0008. $

  *Step 5: $nu = 1.01$, $m = 10$.*
  $ 1.01 <= 1.0125, quad b = 1 - 2(1.0201) cos^2 (pi slash 20) = -0.990, quad |G| = 1 quad "(stable)". $

  *Step 6: $nu = 1.01$, $m = 40$.*
  $ 1.01 > 1.0008, quad b = 1 - 2(1.0201) cos^2 (pi slash 80) = -1.037, \ quad |G| = 1.037 + sqrt(1.037^2 - 1) = 1.312 quad "(unstable)". $

  *Step 7: seed.* $sin x$ is the lowest mode, so the zigzag is seeded only by round-off: $epsilon approx 10^(-16)$ to $10^(-17)$.

  *Step 8: prediction.*
  $ epsilon |G|^n = 2 quad ==> quad n = (ln(2 slash epsilon)) / (ln |G|) = 37.5 / 0.272 approx 138 quad (epsilon = 10^(-16)), quad 147 quad (epsilon = 10^(-17)). $

  *Step 9: run ($k = 1.01 h$).*
  #align(center)[
    #table(
      columns: 6,
      align: center,
      [step], [$80$], [$120$], [$140$], [$150$], [$160$],
      [$max|w|$, $m = 40$], [$0.998$], [$1.00$], [$2.1$], [$31$], [$453$],
    )
  ]
  For $m = 10$: $max|w| = 1.000$ for all $300$ steps.

  *Step 10: compare.*
  $ n_"pred" = 138 "to" 147, quad n_"obs" = 140. space checkmark $

  *Step 11: corollary.*
  $ nu^*(m) -> 1 quad (m -> oo) quad ==> quad "only" nu <= 1 "is safe for every mesh." $
]