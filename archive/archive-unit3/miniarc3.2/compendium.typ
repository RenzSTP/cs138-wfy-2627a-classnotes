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



// TITLE PAGE
#page(numbering: none)[
    // #line(length: 100%)

  // title proper
  #align(center)[
    #v(6em)
    #title[PROBLEM \ COMPENDIUM]
    #align(center)[
      #set text(size: 20pt) 
      #v(-1em)
      -* WFY *-
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Albano, Elliot Xander \
      Celestino, Leo \
      Pactolin, Renz Sergio \
      Padilla, Klex Felouise \
      Salting, Ambernie Green \
    ]
  /// authors end
  
  // filler content 
    #v(11em)
  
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
= MiniArc 3.2 Compendium Problems
#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Problems*],
  [Albano, Elliot Xander], [Trench, _Elementary Differential Equations with Boundary Value Problems_,
  Section 11.2, Exercise Set 11.2.3, Item 20(a, b), and Item 28],
  [Celestino, Leo], [Trench, _Elementary Differential Equations with Boundary Value Problems_, Exercise Set 11.3.2, Items 12 and 13],
  [Pactolin, Renz Sergio], [],
  [Padilla, Klex Felouise], [],
  [Salting, Ambernie Green], [Trench, _Elementary Differential Equations
  with Boundary Value Problems_, 
  Exercise Set 12.1, Item 13 AND Exercise Set 11.2, Item 3],
)

#pagebreak()

#include "Albano_CompendiumProblems.typ"

#pagebreak()

#include "Celestino_CompendiumProblems.typ"

#pagebreak()

#include "Pactolin_CompendiumProblems.typ"

#pagebreak()

#include "Padilla_CompendiumProblems.typ"

#pagebreak()

#include "Salting_CompendiumProblems.typ"