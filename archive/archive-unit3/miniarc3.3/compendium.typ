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
      *- Intro to Partial Derivative Equationss -* // topic subtitle
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Aranas, John Ray, \
      Dizon, Mikaela, \
      Domingo, Adrian Christian,  \ 
      Tingin, Hanna Charisse \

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
= MiniArc 3.3 Compendium Problems
#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Problems*],

  [Aranas, John Ray], [William Trench, _Elementary Differential Equations with Boundary Value Problems_ (Exercise Set 12.1.35 & 12.1.50)],
  [Dizon, Mikaela], [William Trench, _Elementary Differential Equations with Boundary Value Problems_ (Exercise Set 12.1.36 & 12.1.43)],
  [Domingo, Adrian Christian], [Burden & Faires. _Numerical Analysis_ (Exercise Set 12.2.1) & William Trench. _Elementary Differential Equations with Boundary Value Problems_. (Exercise 12.2.2)],
  [Tingin, Hanna Charisse], [ William Trench, _Elementary Differential Equations with Boundary Value Problems_ (Exercise Set 12.1.8 & 12.2.3)],
)
\

#pagebreak()

#include "AranasJohnRay_Compendium.typ"

#include "DizonMikaela_Compendium.typ"

#include "DomingoIan_Compendium.typ"

#include "TinginReese_Compendium.typ"