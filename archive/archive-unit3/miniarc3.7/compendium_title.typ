// 3.7 - Implicit Numerical Methods for PDEs - COMPENDIUM


// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true, first-line-indent: 2.0em)
#show title: set align(center)
#show title: set text(size: 48pt)

// Matrix delimiters
#set math.mat(delim: "[")

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")

// IMPORTS
#import "../assets.typ": notes, definition, theorem, algorithm, example, note, section-subheading, section-emphasis, notes-hairline, notes-tint

/// END STYLING PREAMBLE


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
      *-Implicit Numerical Methods for PDEs-* // topic subtitle
    ]
  /// title end

  // authors
    #v(-0.5em)
    #align(center)[
      #set text(size: 12pt)  
      Esquilona, Liana Estelle \
      Felix, Raphael Anton \
      Lim, Gabrielle Kyros \
      Tomista, Fatima Shine \
    ]
  /// authors end

  

  // filler content 
    #v(13em)
    
    #align(center)[Presented to  \ *UNIVERSITY OF THE PHILIPPINES\
    DEPARTMENT OF COMPUTER SCIENCE*
    ]
    
    #v(18em)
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