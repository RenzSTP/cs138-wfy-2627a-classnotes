#set page("a4", margin: 1.7cm, numbering: "1", number-align: top + right)
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: false)
#set list(marker: [-], indent: 1em, body-indent: 0.6em, spacing: 0.35em)

// Compiled from the archived contribution logs, compendium credits, and named submissions.
// Each member has three lists, ordered by arc. An empty list means no work was recorded.
#let members = (
  (
    [ALBANO, ELLIOT XANDER],
    (
      [Mini-Arc 2 notes. Initiated task assignments for the mini-arcs and miscellaneous work.
        Started the Mini-Arc 2 document. Added the motivating problem, the full sections on LDU
        decomposition and permutations, and proofs on eigenvalues of positive definite matrices.
        Added the sandwich analogy.],
      [Mini-Arc 2 compendium. LDLᵀ factorization and POTW 0 Item 13 on numerical integration, with
        remixes of both.],
    ),
    (
      [Mini-Arc 7 notes. Wrote the motivating problem and the basis of the proof, drafted the
        linear shooting method, and helped delegate work.],
      [Mini-Arc 7 compendium. Burden and Faires, Exercise Set 11.1, Item 9, and Kiusalaas, Problem
        Set 8.1, Item 1.],
    ),
    (
      [Mini-Arc 3.2 notes. Section 2, Section 3.],
      [Mini-Arc 3.2 compendium. Trench, Elementary Differential Equations with Boundary Value
        Problems, Section 11.2, Exercise Set 11.2.3, Item 20(a, b), and Item 28.],
    ),
  ),
  (
    [ARANAS, JOHN RAY],
    (
      [Mini-Arc 4 notes. Part 7, QR Factorization.],
      [Mini-Arc 4 compendium. Gram-Schmidt QR factorization, block partitioning, and a remix
        combining both.],
    ),
    (
      [Mini-Arc 6 notes. Eigenvalue BVPs and Examples.],
      [Mini-Arc 6 compendium. William Trench. Elementary Differential Equations with BVPs (Items 16
        & 27, 13.2 Exercises).],
    ),
    (
      [Mini-Arc 3.3 notes. Heat Equation & Worked Example.],
      [Mini-Arc 3.3 compendium. William Trench, Elementary Differential Equations with Boundary
        Value Problems (Exercise Set 12.1.35 & 12.1.50).],
    ),
  ),
  (
    [ARCEO, JOSE SEBASTIAN],
    (
      [Mini-Arc 3 notes. 3.2 Notes on Convergence.],
      [Mini-Arc 3 compendium. Gauss-Seidel iteration, POTW 3 exercises on Euler iteration and
        iterative refinement, and a Gauss-Seidel refinement remix.],
    ),
    (
      [Mini-Arc 9 notes. Collocation Method - Monomial basis, Radial basis functions.],
      [Mini-Arc 9 compendium. LE 2 reviewer Item 5(a) and (b), comparing monomial and Gaussian
        collocation bases, plus a remix.],
    ),
    (
      [Mini-Arc 3.4 notes. Hyperbolic PDE overview.],
      [Mini-Arc 3.4 compendium. Lecture Assignment from November 25, 2026 & Burden and Faires,
        Numerical Analysis, Exercise Set 12.3, Problem 1 (p.762).],
    ),
  ),
  (
    [CELESTINO, LEO],
    (
      [Mini-Arc 2 notes. Minor proofreading.],
      [Mini-Arc 2 compendium. Proof draft on leading principal submatrices and Gaussian elimination
        without row interchanges.],
    ),
    (
      [Mini-Arc 7 notes. Worked Example for Linear Shooting Method using RK4.],
      [Mini-Arc 7 compendium. Burden and Faires, Exercise Set 11.1, Item 4(a), and Heath, Exercise
        10.3.],
    ),
    (
      [Mini-Arc 3.2 notes. Section 1.],
      [Mini-Arc 3.2 compendium. Trench, Elementary Differential Equations with Boundary Value
        Problems, Exercise Set 11.3.2, Items 12 and 13.],
    ),
  ),
  (
    [CRUZ, KIM GEOFFREY],
    (
      [Mini-Arc 1 notes. Lecture 0, Systems of Algebraic Linear Equations.],
      [Mini-Arc 1 compendium. Lecture 0, Systems of Algebraic Linear Equations.],
    ),
    (
      [Mini-Arc 10 notes. Nonlinear FDA - Detour.],
      [Mini-Arc 10 compendium. Nonlinear boundary-value finite-difference problems, including a
        remix.],
    ),
    (
      [Mini-Arc 3.1 notes. Fourier Sine and Cosine Series.],
      [Mini-Arc 3.1 compendium. Elementary Differential Equations and Boundary Value Problems
        (Section 11.3, Problem 24), Numerical Analysis (Section 12.2, Exercise Set 12.2, Exercise
        14).],
    ),
  ),
  (
    [CRUZ, LOZANO JR.],
    (
      [Mini-Arc 1 notes. Lecture 0, Matrix Conditioning and Error Analysis.],
      [Mini-Arc 1 compendium. Lecture 0, Matrix Conditioning and Error Analysis.],
    ),
    (
      [Mini-Arc 10 notes. Nonlinear FDA - Solution.],
      [Mini-Arc 10 compendium. Nonlinear finite-difference problems from Burden and Faires,
        including a rephrased problem.],
    ),
    (
      [Mini-Arc 3.1 notes. Preliminaries.],
      [Mini-Arc 3.1 compendium. Inside Interesting Integrals (Section 1.5), Chebyshev polynomials
        (Inner Product Section).],
    ),
  ),
  (
    [DIZON, MIKAELA],
    (
      [Mini-Arc 4 notes. Part 7, QR Factorization.],
      [Mini-Arc 4 compendium. Tridiagonal structure preservation, shifted QR iteration for
        eigenvalues, and a remix on orthogonal similarity.],
    ),
    (
      [Mini-Arc 6 notes. Eigenvalue BVPs and Examples.],
      [Mini-Arc 6 compendium. William Trench. Elementary Differential Equations with BVPs (Items 1
        & 23, 11.1 Exercises).],
    ),
    (
      [Mini-Arc 3.3 notes. Introduction to Partial Derivative Equations.],
      [Mini-Arc 3.3 compendium. William Trench, Elementary Differential Equations with Boundary
        Value Problems (Exercise Set 12.1.36 & 12.1.43).],
    ),
  ),
  (
    [DOMINGO, ADRIAN CHRISTIAN],
    (
      [Mini-Arc 4 notes. Part 6, Rayleigh's Equation.],
      [Mini-Arc 4 compendium. Rayleigh quotients and eigenvalue approximation, with a remix using a
        unitary similarity transformation.],
    ),
    (
      [Mini-Arc 6 notes. Cauchy-Euler Equation and Examples.],
      [Mini-Arc 6 compendium. William Trench. Elementary Differential Equations with BVPs (Item
        24(a), 13.1.6) & Russel Herman. Math 420: Differential Equations (Item 50, 5.7.1).],
    ),
    (
      [Mini-Arc 3.3 notes. Classification of Second-Order Linear PDEs.],
      [Mini-Arc 3.3 compendium. Burden & Faires. Numerical Analysis (Exercise Set 12.2.1) & William
        Trench. Elementary Differential Equations with Boundary Value Problems. (Exercise 12.2.2).],
    ),
  ),
  (
    [DOMONDON, GERON WARREN],
    (
      [Mini-Arc 2 notes. Cholesky Decomposition. Derivation from LDU Matrix.],
      [Mini-Arc 2 compendium. Diagonal dominance and positive definiteness, Crout factorization
        operation counts, and a Cholesky operation-count remix.],
    ),
    (
      [Mini-Arc 7 notes. Provided derivation of Newton iteration scheme for the Nonlinear Shooting
        Method.],
      [Mini-Arc 7 compendium. LE 2 reviewer, Items 3(a) and 3(b).],
    ),
    (
      [Mini-Arc 3.5 notes. Example 1.],
      [Mini-Arc 3.5 compendium. Edwards and Penney, Problem Set 9.7, Item 17, on flow around a
        cylinder, with a Dirichlet-boundary remix.],
    ),
  ),
  (
    [ELIZARDE, SAMANTHA COLEEN],
    (
      [Mini-Arc 3 notes. 3.1 Iterative Refinement.],
      [Mini-Arc 3 compendium. Spectral radii and Jacobi convergence, with a remix on choosing a
        convergent initial guess.],
    ),
    (
      [Mini-Arc 9 notes. Linear Collocation - Solution.],
      [Mini-Arc 9 compendium. Collocation lecture example, POTW 8, and a remixed problem.],
    ),
    (
      [Mini-Arc 3.4 notes. Diffusion-Advection equation discussion.],
      [Mini-Arc 3.4 compendium. Trench, Elementary Differential Equations with Boundary Value
        Problems, Section 12.2, Exercise 63.a and 67.],
    ),
  ),
  (
    [ESMA, GEORIZA],
    (
      [Mini-Arc 2 notes. Brief description and examples for Doolittle and Crout. "In-place"
        algorithm part. Format to blend with other miniarcs.],
      [Mini-Arc 2 compendium. A proof involving Crout factorization of diagonally dominant
        tridiagonal matrices, a transpose commutativity proof, and remixes of both.],
    ),
    (
      [Mini-Arc 7 notes. Wrote set-up example for nonliner shooting method using newton's method.],
      [Mini-Arc 7 compendium. Burden and Faires, Exercise Set 11.2, Item 2.],
    ),
    (
      [Mini-Arc 3.5 notes. Setup, Overview, Laplace Equation in a rectangle.],
      [Mini-Arc 3.5 compendium. Laplace equation with Neumann boundaries, based on Trench, Exercise
        Set 12.3.1, Item 5, with a remix.],
    ),
  ),
  (
    [ESQUILONA, LIANA ESTELLE],
    (
      [Mini-Arc 3 notes. 2.3 Gauss-Seidel Method.],
      [Mini-Arc 3 compendium. Gauss-Seidel convergence and stopping tolerance, with a remix on
        residuals and correction vectors.],
    ),
    (
      [Mini-Arc 8 notes. Method of Fictitious Points (General Equation and Boundary Conditions,
        Left and Right Boundary Derivation, Worked Example).],
      [Mini-Arc 8 compendium. Gerald & Wheatly, Applied Numerical Analysis, Chapter 6, Example 6.7
        and Exercises Section 6.7, Item 65.],
    ),
    (
      [Mini-Arc 3.7 notes. Overview, Time-Independent PDEs, Worked Examples (Laplace Equation).],
      [Mini-Arc 3.7 compendium. Problems 3 and 4 from Iyengar and Jain and Glyn James, plus a
        heat-equation remix.],
    ),
  ),
  (
    [FELIX, RAPHAEL ANTON],
    (
      [Mini-Arc 3 notes. Worked Examples for Lecture 4.],
      [Mini-Arc 3 compendium. Successive overrelaxation, the equivalent matrix relaxation scheme,
        and a remix comparing the two forms.],
    ),
    (
      [Mini-Arc 8 notes. Richardson Extrapolation (Central Difference and Truncation Error, Effect
        of Step Size and Error Cancellation, Generalized Richardson Extrapolation, Worked Example).],
      [Mini-Arc 8 compendium. Burden & Faires, Numerical Analysis, 9th ed., Exercise Set 4.2, Items
        1(a) and 8, p. 191.],
    ),
    (
      [Mini-Arc 3.7 notes. BTCS derivation, boundary treatment, matrix formulation, accuracy,
        stability, and convergence.],
      [Mini-Arc 3.7 compendium. Problems 7 and 8 based on Burden and Faires, Section 12.2, plus a
        BTCS remix.],
    ),
  ),
  (
    [LEI, LANCE TYLER],
    (),
    (),
    (),
  ),
  (
    [LIM, GABRIELLE KYROS],
    (
      [Mini-Arc 3 notes. 2.4 Successive Overrelaxation.],
      [Mini-Arc 3 compendium. Successive overrelaxation with an optimal parameter and a bound for
        the Jacobi iteration matrix of a strictly diagonally dominant system.],
    ),
    (
      [Mini-Arc 8 notes. General FDA for Neumann Boundary Conditions, Example (One-Sided
        Approximation), Note on Error.],
      [Mini-Arc 8 compendium. Finite-difference approximation of Neumann boundary conditions, using
        modified first and last entries.],
    ),
    (
      [Mini-Arc 3.7 notes. Crank-Nicolson derivation, boundary treatment, matrix formulation.],
      [Mini-Arc 3.7 compendium. Problems 5 and 6 from NTNU and MMT-007 on implicit methods for
        PDEs, plus a remix.],
    ),
  ),
  (
    [MANZANO, JOHN ANTHONY],
    (
      [Mini-Arc 3 notes. 3.2 Notes on Convergence.],
      [Mini-Arc 3 compendium. Gauss-Seidel convergence, Kahan’s SOR theorem, and a remix comparing
        Gauss-Seidel and SOR.],
    ),
    (
      [Mini-Arc 9 notes. Radial basis functions for the collocation method and choice of points
        for linear collocation.],
      [Mini-Arc 9 compendium. Burden and Faires, Exercise Set 11.5, Problem 3(d), and Heath,
        Chapter 10 computer exercises, plus a remix.],
    ),
    (
      [Mini-Arc 3.4 notes. D'Alembert's solution.],
      [Mini-Arc 3.4 compendium. Trench, Elementary Differential Equations with Boundary Value
        Problems, Section 12.2, Exercise 32 & Edwards and Penney, Differential Equations and
        Boundary Value Problems: Computing and Modeling, Section 9.6, Problem 17.],
    ),
  ),
  (
    [MATIAS, GABRIEL IAN CARL],
    (
      [Mini-Arc 4 notes. Part 2, Normalized Power Method.],
      [Mini-Arc 4 compendium. Gershgorin bounds and normalized power iteration for a population
        model, with a QR factorization remix.],
    ),
    (
      [Mini-Arc 8 notes. First Order Difference Formulas (Idea, Forward and Background Difference).],
      [Mini-Arc 8 compendium. Burden and Faires, Numerical Analysis, 10th Edition, Chapter 9,
        Exercise Set 9.5, Items 8(a) and 8(b).],
    ),
    (
      [Mini-Arc 3.8 notes. Fourier Transform, Theories & Properties.],
      [Mini-Arc 3.8 compendium. Fourier transform problems 1 and 2 from Chen, plus a remix.],
    ),
  ),
  (
    [OGNITA, DANIEL DEAN],
    (
      [Mini-Arc 4 notes. Part 1, Power Method.],
      [Mini-Arc 4 compendium. Rayleigh quotient iteration and the shifted inverse power method for
        a population model.],
    ),
    (
      [Mini-Arc 8 notes. Stencils and Undetermined Coefficients (From Taylor Series to Other
        Methods, Stencils, Undetermined Coefficients, Examples, Stencil Generalization).],
      [Mini-Arc 8 compendium. Burden, Faires, and Burden, Numerical Analysis, 10th ed., Ch 4.1,
        Exercise 24-25, p. 183, and the Numerical Analysis Instructor's Solutions Manual for the 9th
        edition, Exercise Set 4.1, Exercise 22-23, pp. 76-77.],
    ),
    (
      [Mini-Arc 3.8 notes. Fourier Transform Solution of Special PDEs (1D Wave Equation).],
      [Mini-Arc 3.8 compendium. Fourier-transform remix of a Cauchy wave problem, based on Burden
        and Faires, Exercise Set 12.3, Problem 1.],
    ),
  ),
  (
    [PACTOLIN, RENZ SERGIO],
    (
      [Mini-Arc 2 notes. Typeset title pages and Table of Contents. Polished proof details on
        Section I: Motivation. Polished tables on Section II: LU Decomposition.],
      [Mini-Arc 2 compendium. LU factorization with a permutation matrix, transpose commutativity,
        and a permutation-matrix counterexample remix.],
    ),
    (
      [Mini-Arc 7 notes. Setup the styling format + styling demo for section WFY.],
      [Mini-Arc 7 compendium. Burden and Faires, Exercise Set 11.1, Items 5 and 7.],
    ),
    (
      [Mini-Arc 3.2 notes. Section 6, minor polishing.],
      [Mini-Arc 3.2 compendium. Two Fourier-series problems from Trench and a frequency-modulated
        rectangular-pulse remix.],
    ),
  ),
  (
    [PADILLA, KLEX FELOUISE],
    (
      [Mini-Arc 2 notes. Cholesky Decomposition, Algorithm + Worked Example. Assist on "Breakdown
        of Doolittle Decomposition". Minor typesetting/formatting polish. Proofreading.],
      [Mini-Arc 2 compendium. Cholesky factorization identities and a remix on diagonal entries.],
    ),
    (
      [Mini-Arc 7 notes. Step-by-step Process for Linear Shooting Method. Worked Example for Linear
        Shooting Method using Euler's Method. Assist in final compilation.],
      [Mini-Arc 7 compendium. Burden and Faires, Exercise Set 11.1, Item 3(a).],
    ),
    (
      [Mini-Arc 3.2 notes. Section 4, some revisions in Section 2 and Section 3.],
      [Mini-Arc 3.2 compendium. Two Fourier-series problems from Trench and a remix on non-integer
        frequency modulation.],
    ),
  ),
  (
    [PAGATPATAN, TRANCE KEVIN],
    (
      [Mini-Arc 1 notes. Lecture 0, Matrix Norms.],
      [Mini-Arc 1 compendium. Lecture 0, Matrix Norms.],
    ),
    (
      [Mini-Arc 10 notes. Nonlinear FDA - Detour.],
      [Mini-Arc 10 compendium. Two finite-difference boundary-value problems from Burden and Faires
        and a remix.],
    ),
    (
      [Mini-Arc 3.1 notes. Generalized and Full Fourier Series.],
      [Mini-Arc 3.1 compendium. Differential Equations and Boundary Value Problems Edwards 5th
        Edition, Section 9.2, Items 13 and 22.],
    ),
  ),
  (
    [PARAGUYA, KATRIN LARA],
    (
      [Mini-Arc 3 notes. 3.1 Example Problem 9.],
    ),
    (
      [Mini-Arc 9 notes. Collocation Method - Examples 1, 3, 5.],
      [Mini-Arc 9 compendium. Heath, Scientific Computing, Example 10.8, and a remix.],
    ),
    (
      [Mini-Arc 3.4 notes. Proofreading, double-checking.],
      [Mini-Arc 3.4 compendium. HELM Workbook 25.3 pp. 28-31 & Burden and Faires, Numerical
        Analysis, Exercise Set 12.3, Problem 5.],
    ),
  ),
  (
    [REYES, SAMANTHA MIKAYLAH],
    (
      [Mini-Arc 4 notes. Part 3, Inverse Power Method.],
      [Mini-Arc 4 compendium. Power and inverse power iterations, with a remix that uses a
        power-method estimate as the shift.],
    ),
    (
      [Mini-Arc 8 notes. Central Difference (Idea, Derivation, Truncation Error and Accuracy,
        Effect of Step Size, Example, Algorithm, and When does it fail).],
      [Mini-Arc 8 compendium. Kiusalaas. Numerical Methods in Engineering with Python. Cambridge
        University Press, 2013. Example 5.1.],
    ),
    (
      [Mini-Arc 3.8 notes. Convolution Theorem for Fourier Transform (Definition and Properties of
        Convolution).],
      [Mini-Arc 3.8 compendium. Chen’s Chapter 6, Problem 16 and Example 6.3.1, plus a convolution
        remix.],
    ),
  ),
  (
    [SALTING, AMBERNIE GREEN],
    (
      [Mini-Arc 2 notes. Minor Proofreading. Fixed page numbering.],
      [Mini-Arc 2 compendium. Solving a system by LU factorization and testing whether matrix
        operations preserve strict diagonal dominance.],
    ),
    (
      [Mini-Arc 7 notes. Proofread and fixed the formatting for the Linear Shooting Method Section,
        setup title content contrib ref.],
      [Mini-Arc 7 compendium. Burden and Faires, Section 11.1, Items 3(c) and 10.],
    ),
    (
      [Mini-Arc 3.2 notes. Worked Example: Generalized Fourier Series.],
      [Mini-Arc 3.2 compendium. Trench, Elementary Differential Equations with Boundary Value
        Problems, Exercise Set 12.1, Item 13 AND Exercise Set 11.2, Item 3.],
    ),
  ),
  (
    [SANTOS, CHLOE ALTHAIA],
    (
      [Mini-Arc 1 notes. Lecture 1, Pivoting Techniques.],
      [Mini-Arc 1 compendium. Lecture 1, Pivoting Techniques.],
    ),
    (
      [Mini-Arc 6 notes. Sturm-Liouville Problems.],
      [Mini-Arc 6 compendium. Burden and Faires, Numerical Analysis, 9th ed., (Exercises 8.2.14 &
        9.5.13).],
    ),
    (
      [Mini-Arc 3.6 notes. Forward Time Central Space (FTCS).],
      [Mini-Arc 3.6 compendium. Burden & Faires. Numerical Analysis (Exercise Set 12.2.17 and
        Exercise Set 12.2.5b).],
    ),
  ),
  (
    [SARMIENTO, LUIS ANTONIO],
    (
      [Mini-Arc 4 notes. Part 4, Shifted Inverse Power Method.],
      [Mini-Arc 4 compendium. Shifted inverse power iteration and the reciprocal shifted eigenvalue
        identity, with a Rayleigh-shift remix.],
    ),
    (
      [Mini-Arc 8 notes. Taylor Series (Idea, Truncation Error).],
      [Mini-Arc 8 compendium. Sauer, Numerical Analysis (2nd ed.), Exercise Set 5.1, Item 6a, and
        Iyengar and Jain, Numerical Methods, Exercise Set 3.1, Item 8.],
    ),
    (
      [Mini-Arc 3.8 notes. Fourier Transform Solution of Special PDEs (1D Heat Equation).],
      [Mini-Arc 3.8 compendium. Lebl, Exercise 4.6.101, and Ivrii, Problem 5, Items 1 and 6, plus a
        Fourier-transform heat-equation remix.],
    ),
  ),
  (
    [SISON, RUSSELL LAWRENCE],
    (
      [Mini-Arc 1 notes. Lecture 1, Gauss-Jordan Elimination.],
      [Mini-Arc 1 compendium. Lecture 1, Gauss-Jordan Elimination.],
    ),
    (
      [Mini-Arc 6 notes. Power Series.],
      [Mini-Arc 6 compendium. CS 138 Lecture Slides - Eigenvalue BVPs (Power Series Example 1),
        Burden and Faires, Numerical Analysis, 9th ed., (Exercise Set 11.3, 3(c)).],
    ),
    (
      [Mini-Arc 3.6 notes. CFL Condition and Applications.],
      [Mini-Arc 3.6 compendium. Burden & Faires. Numerical Analysis (Exercise Set 12.3.3 and
        Exercise Set 12.2.5a).],
    ),
  ),
  (
    [TIBAY, JOHN MICHAEL],
    (
      [Mini-Arc 2 notes. Added alternative recursive expressions for Doolittle, Crout, LDU, LDLᵀ,
        Cholesky factorization, and added handwritten example of using the Doolittle expression.
        Also added a little note saying when the LU decomposition exists.],
      [Mini-Arc 2 compendium. Trefethen Exercises 20.3(a) and 21.1(c), plus a remix on Gaussian
        elimination pivots and leading principal submatrices.],
      [Listed for the cheat sheet in the Arc 1 assignment log.],
    ),
    (
      [Mini-Arc 7 notes. Wrote sections 1 and 2 of Nonlinear shooting method.],
      [Mini-Arc 7 compendium. Burden and Faires, Exercise Set 11.2, Item 3(a) and (b).],
    ),
    (
      [Mini-Arc 3.5 notes. Separation of Variables.],
      [Mini-Arc 3.5 compendium. Choksi, Exercise 8.10, and Trench, Exercise Set 12.3.1, Item 1.],
    ),
  ),
  (
    [TINGIN, HANNA CHARISSE],
    (
      [Mini-Arc 4 notes. Part 5, Gershgorin Circle Theorem.],
      [Mini-Arc 4 compendium. Gershgorin eigenvalue and spectral-radius bounds, nonsingularity, and
        a parameterized-matrix remix.],
    ),
    (
      [Mini-Arc 6 notes. Cauchy-Euler Equation and Examples.],
      [Mini-Arc 6 compendium. Russel Herman. Math 420: Differential Equations (Items 1 & 51,
        5.7.1).],
    ),
    (
      [Mini-Arc 3.3 notes. Examples for Heat Equation.],
      [Mini-Arc 3.3 compendium. William Trench, Elementary Differential Equations with Boundary
        Value Problems (Exercise Set 12.1.8 & 12.2.3).],
    ),
  ),
  (
    [TOLENTINO, SEAN KENJI],
    (
      [Mini-Arc 1 notes. Lecture 1, Gaussian Elimination.],
      [Mini-Arc 1 compendium. Lecture 1, Gaussian Elimination.],
    ),
    (
      [Mini-Arc 6 notes. Sturm-Liouville Applications.],
      [Mini-Arc 6 compendium. C. H. Edwards, D. E. Penney, D. T. Calvis, Differential Equations and
        Boundary Value Problems: Computing and Modeling 5th Edition (10.1 Problems, Item 2 and 16).],
    ),
    (
      [Mini-Arc 3.6 notes. Stability of Explicit Numerical Methods.],
    ),
  ),
  (
    [TOMISTA, FATIMA SHINE],
    (
      [Mini-Arc 3 notes. 2.2 Jacobi Method.],
      [Mini-Arc 3 compendium. Jacobi iterations, error bounds, and a remix comparing iteration
        counts at different tolerances.],
    ),
    (
      [Mini-Arc 8 notes. Generalized FDA (General Form Derivation, Finite Difference Stencil,
        Worked Example, Accuracy Comparison).],
      [Mini-Arc 8 compendium. Burden and Faires, 9th ed, Exercise 11.3 Item 3a and 3c.],
    ),
    (
      [Mini-Arc 3.7 notes. Worked Examples (BTCS and CN Stencil Walkthrough).],
      [Mini-Arc 3.7 compendium. Problems 1 and 2 on the backward-difference and Crank-Nicolson
        methods, from Burden and Faires, Section 12.2, plus a remix.],
    ),
  ),
  (
    [TORRES, ALOYSIUS REVE],
    (
      [Mini-Arc 3 notes. 3.2 Notes on Convergence, Cheatsheet.],
      [Mini-Arc 3 compendium. Gauss-Seidel with relaxation and Jacobi iteration, with remixes on
        optimal relaxation and iterative refinement.],
    ),
    (
      [Mini-Arc 9 notes. Collocation Method - Introduction, Monomial basis.],
      [Mini-Arc 9 compendium. Adapted LE 2 problem and Heath, Computer Problem 10.2, with a remix.],
    ),
    (
      [Mini-Arc 3.4 notes. Wave equation discussion.],
      [Mini-Arc 3.4 compendium. POTW 10 Item 1 & OpenStax University Physics Vol. 3, Section 7.4.],
    ),
  ),
  (
    [ZABALA, ROHAN MIGUEL],
    (
      [Mini-Arc 2 compendium. LU factorization, Crout factorization for a tridiagonal system, and a
        Gram-Schmidt QR remix based on POTW 2.],
    ),
    (
      [Mini-Arc 7 notes. Proofread and added many corrections to both sections 1 and 2 of this arc,
        added existence theorem to section 1.],
      [Mini-Arc 7 compendium. Burden and Faires, Exercise Set 11.1, Item 2(a), Exercise Set 11.2,
        Item 1, and an Exercise Set 11.1, Item 1 remix.],
    ),
    (
      [Mini-Arc 3.5 notes. Section 1: Overview, Section 2: Laplace Equation, Example 2.],
      [Mini-Arc 3.5 compendium. Trench, Exercises 12.3.2 and 12.3.3 on Laplace’s equation, with a
        remix based on Exercise 12.3.4.],
    ),
  ),
  (
    [ZUÑIGA, NATHANIEL SILAS],
    (
      [Mini-Arc 1 notes. Lecture 1, Pivoting Techniques.],
      [Mini-Arc 1 compendium. Lecture 1, Pivoting Techniques.],
    ),
    (
      [Mini-Arc 6 notes. Generalized Eigenvalue Problems.],
      [Mini-Arc 6 compendium. CS 138 Lecture Slides - Eigenvalue BVPs (Homework, Eigenvalue
        Problems).],
    ),
    (
      [Mini-Arc 3.6 notes. Discretization of PDEs.],
      [Mini-Arc 3.6 compendium. Heath. Scientific Computing: An Introductory Survey (2nd ed.)
        (Computer Problem 11.3, Exercise 11.2).],
    ),
  ),
)

#let arc-group(number, items) = block(above: 0.6em, below: 0pt)[
  *Arc #number*
  #if items.len() > 0 {
    list(..items)
  } else {
    list([_No contribution recorded._])
  }
]

= Contribution Compilation

#table(
  columns: (27%, 1fr),
  align: top + left,
  inset: 9pt,
  stroke: 0.5pt + black,
  ..members.map(((name, arc1, arc2, arc3)) => (
    table.cell(breakable: false, strong(name)),
    table.cell(breakable: false)[
      #arc-group(1, arc1)
      #arc-group(2, arc2)
      #arc-group(3, arc3)
    ],
  )).flatten(),
)
