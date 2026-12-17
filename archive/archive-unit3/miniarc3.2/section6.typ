// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true, first-line-indent: 2.0em)
#show title: set align(center)
#show title: set text(size: 48pt)

  // I really hate how this is not the default
#set math.mat(delim: "[")

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")

// IMPORTS
#import "../assets.typ": notes, definition, theorem, algorithm, example, note, section-subheading, section-emphasis

/// END STYLING PREAMBLE

// SECTION HEADER
#show: notes.with(
  target: <toc-a3-2-connection-to-pdes>,
  title: [Section 6: Connection to PDEs],
)


#section-subheading("1", "How is it useful?")

#h(2em)
Generalized Fourier series are particularly useful in solving partial differential equations (PDEs), especially those involving boundary conditions. One common technique is *separation of variables*, where a solution to a PDE is assumed to be expressible as a product of functions, each depending on only one independent variable.

For example, consider a solution of the form

$ u(x,t) = X(x) T(t), $

#h(2em)
where $X(x)$ depends only on the spatial variable and $T(t)$ depends only on time. Substituting this expression into a PDE and separating the variables often produces ordinary differential equations (ODEs), one of which can be written as a Sturm-Liouville eigenvalue problem.

The boundary conditions of the original PDE determine the corresponding Sturm-Liouville system, including its eigenvalues and eigenfunctions. These eigenfunctions form an orthogonal family that can be used to represent the initial or boundary conditions through a generalized Fourier series.

Consequently, the solution to the PDE can be constructed as an infinite series involving the eigenfunctions of the corresponding Sturm-Liouville problem. This allows generalized Fourier series to serve as a fundamental tool in solving problems involving heat conduction, wave propagation, and other physical phenomena.

#v(2em)

#section-subheading("2", "Example: Heat Conduction in a Metal Rod")

#h(2em)
Consider a metal rod of length $L$ with both ends maintained at a constant temperature of zero. Given an initial temperature distribution $f(x)$, we want to determine the temperature distribution $u(x,t)$ throughout the rod over time.

This problem is governed by the one-dimensional heat equation:

$ (partial u)/(partial t) = alpha^2 (partial^2 u)/(partial x^2) $

#h(2em)
Subject to the boundary conditions:

$ u(0,t) = 0, quad u(L,t) = 0 $

#h(2em)
And the initial condition:

$ u(x,0) = f(x). $

Using separation of variables, we assume a solution of the form:

$ u(x,t) = X(x) T(t). $

Substituting this expression into the heat equation and separating the variables gives the following ordinary differential equations:

$ X'' + lambda X = 0 $

$ T' + alpha^2 lambda T = 0 $

The spatial equation, together with the boundary conditions, forms a Sturm-Liouville eigenvalue problem. Its eigenvalues and corresponding eigenfunctions are:

$ lambda_n = (n pi / L)^2 $

$ X_n(x) = sin(n pi x / L), quad n = 1, 2, 3, dots $

The time-dependent solutions are:

$ T_n(t) = e^(-alpha^2 lambda_n t) $

Combining the spatial and time-dependent solutions, we obtain:

$ u(x,t) = sum_(n=1)^infinity c_n e^(-alpha^2 (n pi / L)^2 t) sin(n pi x / L) $

The coefficients $c_n$ are determined using the initial temperature distribution through the generalized Fourier coefficient formula:

$ c_n = 2/L integral_0^L f(x) sin(n pi x / L) dif x $

#h(2em)
This example illustrates how generalized Fourier series can be used to solve PDEs by expressing an initial temperature distribution as a sum of orthogonal eigenfunctions. Each eigenfunction evolves independently over time, and their sum gives the temperature distribution throughout the rod.

Furthermore, higher-frequency terms decay faster due to the exponential factor containing $n^2$. As time passes, the temperature distribution becomes progressively smoother until the rod approaches thermal equilibrium.
