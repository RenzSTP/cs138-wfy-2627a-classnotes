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
      *- Explicit Numerical Methods for PDEs (FTCS, discretization, stability, CFL) -* // topic subtitle
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Santos, Chloe Althaia\      
      Sison, Russell Lawrence \
      Tolentino, Sean Kenji \
      Zuñiga, Nathaniel Silas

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

  [Santos, Chloe Althaia], [Burden & Faires. _Numerical Analysis_ (Exercise Set 12.2.17 and Exercise Set 12.2.5b)],
  [Sison, Russell Lawrence], [Burden & Faires. _Numerical Analysis_ (Exercise Set 12.3.3 and Exercise Set 12.2.5a)],
  [Tolentino, Sean Kenji], [],
  [Zuñiga, Nathaniel Silas], [Heath. _Scientific Computing: An Introductory Survey_ (2nd ed.) (Computer Problem 11.3, Exercise 11.2)],
)
\

#pagebreak()

#include "Zuñiga_Compendium.typ"

#include "Santos_Compendium.typ"

// #include ".typ"

#include "Sison_Compendium.typ"