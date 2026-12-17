#import "../assets.typ": *

#set page(
  header: numbered-header[CS 138 / Numerical methods for PDEs],
  numbering: "1",
)

#show: notes.with(
  title: [FTCS Problem Compendium],
)

#set par(justify: true, first-line-indent: 0pt)

// results table: header row + rows of strings
#let results-table(header, rows) = align(center, table(
  columns: header.len(),
  align: center + horizon,
  table.header(..header.map(h => [*#h*])),
  ..rows.flatten(),
))

// ════════════════════════════════════════════════════════════════════
// PROBLEM 1
// ════════════════════════════════════════════════════════════════════
#qa[
  *Problem 1. Forward difference for a heat equation*

  _Burden and Faires, Exercise Set 12.2, 5(b), p. 736._

  Approximate $u_t = u_(x x)$ for $0 < x < pi$, with $u(0, t) = u(pi, t) = 0$ and $u(x, 0) = sin x$. Use $h = pi slash 10$, $k = 0.05$ and compare at $T = 0.5$ with $u(x, t) = e^(-t) sin x$.
][
  *Solution.* There are $m = 10$ spatial intervals and $N = 10$ time steps. The diffusion number is

  $ r = (0.05)/((pi slash 10)^2) = 5/pi^2 approx 0.506606. $

  The FTCS recurrence, with $x_i = i h$ and $t_j = j k$, is

  $ w_i^(j+1) = r w_(i-1)^j + (1 - 2r) w_i^j + r w_(i+1)^j, quad w_i^0 = sin(i pi slash 10). $

  For example, $w_1^1 = (1 - 2r) sin(pi slash 10) + r sin(2 pi slash 10)$. Using the sine addition identity, each step multiplies this sine mode by

  $ q = 1 - 4 r sin^2(pi slash 20) = 0.950409883. $

  Thus $w_i^10 = q^10 sin(i pi slash 10)$, with $q^10 = 0.601325246$.

  #results-table(
    ($x_i$, [FTCS], [Exact], [Absolute error]),
    (
      ("0.000000", "0.00000000", "0.00000000", "0.00000000"),
      ("0.314159", "0.18581972", "0.18742828", "0.00160856"),
      ("0.628319", "0.35345011", "0.35650978", "0.00305967"),
      ("0.942478", "0.48648234", "0.49069361", "0.00421127"),
      ("1.256637", "0.57189429", "0.57684494", "0.00495064"),
      ("1.570796", "0.60132525", "0.60653066", "0.00520541"),
      ("1.884956", "0.57189429", "0.57684494", "0.00495064"),
      ("2.199115", "0.48648234", "0.49069361", "0.00421127"),
      ("2.513274", "0.35345011", "0.35650978", "0.00305967"),
      ("2.827433", "0.18581972", "0.18742828", "0.00160856"),
      ("3.141593", "0.00000000", "0.00000000", "0.00000000"),
    ),
  )

  $ max_i abs(w_i^10 - u(x_i, 0.5)) approx 0.00520541. $

  Although $r$ exceeds the usual sufficient bound $1/2$, the highest-frequency eigenvalue on this particular finite Dirichlet grid is $1 - 4r cos^2(pi slash 20) approx -0.977$, so every discrete mode remains bounded on this grid. The prescribed steps are retained.
]

// ════════════════════════════════════════════════════════════════════
// PROBLEM 2
// ════════════════════════════════════════════════════════════════════
#qa[
  *Problem 2. Time-dependent boundary values*

  _Burden and Faires, Exercise Set 12.2, 17, p. 738._

  For $u_t = u_(x x)$ on $0 < x < 1$, let

  $ u(0, t) = 0, quad u(1, t) = 1 + 2t, quad u(x, 0) = x^2. $

  Derive the FTCS boundary contribution and approximate the solution at $t = 0.05$ using $h = 0.25$, $k = 0.025$.
][
  *Solution.* The initial data agree with the boundary values at $t = 0$. There are four spatial intervals and two time steps, with

  $ r = (0.025)/(0.25^2) = 0.4. $

  For an interior node, the recurrence is

  $ w_i^(j+1) = 0.4 w_(i-1)^j + 0.2 w_i^j + 0.4 w_(i+1)^j. $

  Let $bold(w)^j = (w_1^j, w_2^j, w_3^j)^upright(T)$. Substituting the boundary values into the first and last interior equations gives

  $
    bold(w)^(j+1) = mat(0.2, 0.4, 0; 0.4, 0.2, 0.4; 0, 0.4, 0.2) bold(w)^j
    + vec(0, 0, 0.4(1 + 2 t_j)).
  $

  The initial vector is $bold(w)^0 = (0.0625, 0.25, 0.5625)^upright(T)$. At $t_0 = 0$, the right boundary is $1$, so

  $
    w_1^1 &= 0.2(0.0625) + 0.4(0.25) = 0.1125, \
    w_2^1 &= 0.4(0.0625) + 0.2(0.25) + 0.4(0.5625) = 0.30, \
    w_3^1 &= 0.4(0.25) + 0.2(0.5625) + 0.4(1) = 0.6125.
  $

  At $t_1 = 0.025$, use the updated right boundary $1.05$:

  $
    w_1^2 &= 0.2(0.1125) + 0.4(0.30) = 0.1425, \
    w_2^2 &= 0.4(0.1125) + 0.2(0.30) + 0.4(0.6125) = 0.35, \
    w_3^2 &= 0.4(0.30) + 0.2(0.6125) + 0.4(1.05) = 0.6625.
  $

  #results-table(
    ([t\\x], [0], [0.25], [0.50], [0.75], [1]),
    (
      ("0", "0", "0.0625", "0.2500", "0.5625", "1.00"),
      ("0.025", "0", "0.1125", "0.3000", "0.6125", "1.05"),
      ("0.050", "0", "0.1425", "0.3500", "0.6625", "1.10"),
    ),
  )

  $ bold(w)^2 = (0.1425, 0.35, 0.6625)^upright(T). $

]

// ════════════════════════════════════════════════════════════════════
// PROBLEM 3
// ════════════════════════════════════════════════════════════════════
#qa[
  *Problem 3. Original remix: diffusion with heated endpoints*

  A rod of unit length satisfies $u_t = u_(x x)$, with time-dependent boundary values and initial temperature

  $ u(0, t) = 2t, quad u(1, t) = 1 + 2t, quad u(x, 0) = x^2 + sin(pi x). $

  Using $h = 0.25$, $k = 0.025$, approximate the temperature at $t = 0.05$ by transforming the PDE to one with homogeneous boundaries. Compare with the exact solution and determine the maximum absolute error.
][
  *Solution.* Construct the time-dependent profile $s(x, t) = x^2 + 2t$. It satisfies both boundary conditions and the heat equation since $s_t = s_(x x) = 2$. Define $v = u - s$. Then

  $ v_t = v_(x x), quad v(0, t) = v(1, t) = 0, quad v(x, 0) = sin(pi x). $

  The exact solution is therefore

  $ u(x, t) = x^2 + 2t + e^(-pi^2 t) sin(pi x). $

  With $r = 0.4$, apply FTCS to $v$:

  $ v_i^(j+1) = 0.4 v_(i-1)^j + 0.2 v_i^j + 0.4 v_(i+1)^j. $

  The initial vector is $(0, sqrt(2)/2, 1, sqrt(2)/2, 0)$. The sine-mode factor from Problem 1 becomes

  $ q = 1 - 4(0.4) sin^2(pi slash 8) = 0.765685425. $

  After two steps, $v_i^2 = q^2 sin(i pi slash 4)$, where $q^2 = 0.586274170$. Restore the physical temperature by adding the time-dependent profile:

  $ w_i^2 = x_i^2 + 0.1 + q^2 sin(i pi slash 4). $

  For example, at $x = 0.5$, $w_2^2 = 0.25 + 0.1 + 0.586274170 = 0.936274170$.

  #results-table(
    ($x_i$, [FTCS], [Exact], [Absolute error]),
    (
      ("0.00", "0.10000000", "0.10000000", "0.00000000"),
      ("0.25", "0.57705844", "0.59418729", "0.01712885"),
      ("0.50", "0.93627417", "0.96049803", "0.02422386"),
      ("0.75", "1.07705844", "1.09418729", "0.01712885"),
      ("1.00", "1.10000000", "1.10000000", "0.00000000"),
    ),
  )

  $ max_i abs(w_i^2 - u(x_i, 0.05)) approx 0.02422386. $
]

