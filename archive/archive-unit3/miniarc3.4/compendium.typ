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
      *- Wave & Advection Equations, D'Alembert -* // topic subtitle
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Jose Sebastian Arceo,
      Samantha Coleen Elizarde,
      \
      John Anthony Manzano, 
      Katrin Lara Paraguya,
      Aloysius Reve Torres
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
= MiniArc 3.4 Compendium Problems
#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Problems*],

  [Arceo, Jose Sebastian],
    [Lecture Assignment from November 25, 2026 & Burden and Faires, Numerical Analysis, Exercise Set 12.3, Problem 1 (p.762)],
  [Elizarde, Samantha Coleen],
    [Trench, Elementary Differential Equations with Boundary Value Problems, Section 12.2, Exercise 63.a and 67],
  [Manzano, John Anthony],
    [Trench, Elementary Differential Equations with Boundary Value Problems, Section 12.2, Exercise 32 & Edwards and Penney, Differential Equations and Boundary Value Problems: Computing and Modeling, Section 9.6, Problem 17],
  [Paraguya, Katrin Lara],
    [HELM Workbook 25.3 pp. 28-31 & Burden and Faires, Numerical Analysis, Exercise Set 12.3, Problem 5],
  [Torres, Aloysius Reve],
    [POTW 10 Item 1 & OpenStax University Physics Vol. 3, Section 7.4],
)
\

#pagebreak()

#include "Arceo_Compendium.typ"

#include "Elizarde_Compendium.typ"

#include "Manzano_Compendium.typ"

#include "Paraguya_Compendium.typ"

#include "Torres_Compendium.typ"