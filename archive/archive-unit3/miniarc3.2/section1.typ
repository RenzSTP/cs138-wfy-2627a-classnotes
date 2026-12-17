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
  title: [Section 1: Motivating Problem],
)

// SECTION SUBHEADER1

#section-subheading("1", "Overview", target: <toc-a3-2-overview>)
#h(2em) // fix indent for 1st paragraph
// idk some bullshit here 
// we know sine fourier, and cosine fourier, and the fourier from combining the two, but fourier series can be created from other orthogonal basis functions as well
The Fourier sine and cosine series represent periodic functions as linear combinations of sine and cosine functions over some interval. However, some functions are less easily represented by the trigonometric functions for many reasons, including some that are not included in the scope of these notes (convergence points, etc.). Fortunately, a Fourier series can be created using other basis functions as well, provided that those functions are mutually orthogonal. 

// revisit the definition of orthogonal functions here to point out why we can use eigenfunctions as basis for a fourier series
Recall the definition of orthogonal functions (also seen in the previous part): 

#definition(name: "Orthogonal functions")[Two functions $f(x)$ and $g(x)$ defined on the interval $[a,b]$ are considered orthogonal with regards to a weight function $w(x)$ if both $f$ and $g$ are nonzero, $f eq.not g$ and:
$ integral_a^b f(x)g(x)w(x)dif x = 0 $
This integral can also be referred to as their _weighted inner product_, $chevron f, g chevron.r_w$ on $[a,b]$. Note that the weight function can also be represented as $r(x)$, so the product can also be written as $chevron f, g chevron.r_r$. 
]

#h(2em) A set of functions can be called orthogonal if every pair of distinct functions in the set is orthogonal to each other. 

// in this section we'll look at SL theory and how it can be used to form generalized fourier series on regular SL problems 
As will be explored in more detail later, mutual orthogonality is a property of the set of eigenfunctions used to represent a non-trivial solution to an SODE in Sturm-Liouville form. In this part of the arc, we will look at Sturm-Liouville problems and explore using their associated eigenfunctions as bases for a more generalized Fourier series. 
\ \

// SECTION SUBHEADER2
#section-subheading("2", "Motivating Problem", target: <toc-a3-2-motivating-problem>)
#h(2em) // fix indent for 1st paragraph
// maybe we can use the cauchy-euler bvp here again since it's in the herman reference and we can still use the SL theory for this? 
We have seen in class that a Cauchy-Euler equation of the form: 
$ a x^2 y'' + b x y' + c y = 0 $
for some $y(x)$ with $a,b,c in RR$ is an eigenvalue problem, and with boundary conditions can be written as a Sturm-Liouville problem. A worked example will be done on one such equation later. Fourier series can also be derived for other regular Sturm-Liouville problems on the same principles. 

#h(2em) Additionally, due to the fact that partial differential equations can be expressed as eigenvalue problems, Fourier series can also be used to solve PDEs such as the heat equation. 
