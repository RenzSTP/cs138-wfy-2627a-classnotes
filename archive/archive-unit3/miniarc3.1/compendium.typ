#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt, font: "New Computer Modern", lang: "en")
#set par(justify: true)


// STYLING
#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")


/// END STYLING

// TITLE PAGE
#page(numbering: none)[
    // #line(length: 100%)

  // title proper
  #align(center)[
    #v(6em)
    #title[COMPENDIUM]
    #align(center)[
      #set text(size: 20pt) 
      #v(-1em)
      *- Preliminaries and Fourier Series -* // topic subtitle
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Kim Geoffrey Cruz \
      Lozano Jr. Cruz  \ 
      Trance Kevin Pagatpatan
    ]
  /// authors end

  
  // filler content 
    #v(13em)
  
    #align(center)[Presented to  \ *UNIVERSITY OF THE PHILIPPINES\
    DEPARTMENT OF COMPUTER SCIENCE*
    ]
    
    #v(13.5em)
    #align(center)[
      In partial fulfillment of the course \
      *Elementary Numerical Computing II* \

    ] #v(-0.5em)

     #text(size: 10pt)[
       #datetime.today().display("[month repr:long] [day], [year]")
     ]
    
  /// end filler content
    // #line(length: 100%)
  ]
]
// END TITLE PAGE

#pagebreak()
= MiniArc 3.6 Compendium Problems
#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Problems*],

  [Cruz, Kim Geoffrey], [Elementary Differential Equations and Boundary Value Problems (Section 11.3, Problem 24), Numerical Analysis (Section 12.2, Exercise Set 12.2, Exercise 14)],
  [Cruz, Lozano Jr.], [Inside Interesting Integrals (Section 1.5), Chebyshev polynomials (Inner Product Section), ],
  [Pagatpatan, Trance Kevin], [ Differential Equations and Boundary Value Problems Edwards 5th Edition, Section 9.2, Items 13 and 22],
)
\

#pagebreak()

#include "CruzK_CompendiumProblems.typ"

#include "CruzL_CompendiumProblems.typ"

// #include ".typ"

#include "Pagatpatan_CompendiumProblems.typ"