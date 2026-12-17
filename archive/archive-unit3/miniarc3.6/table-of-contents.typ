#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt, font: "New Computer Modern", lang: "en")
#set par(justify: true)

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")


// STYLING

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

#let table_of_contents-subitem(title, page) = {
  grid(
    columns: (auto, 1fr, auto),
    column-gutter: 0.5em,

    [#h(1em) #title],
    box(
      width: 100%,
      clip: true,
      repeat[.]
    ),
    [#page],
  )
}

/// END STYLING

// TABLE OF CONTENTS
  #text(size: 16pt, weight: "bold")[
    #align(center)[Contents]
  ]
  #v(0.25em)

  // SECTION 1
  #text(weight: "bold")[I. Discretization of PDEs]
  #table_of_contents-subitem[Overview][3]
  #table_of_contents-subitem[Motivating Problem][4]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Forward Time Central Space (FTCS)]
  #table_of_contents-subitem[Introduction to FTCS][10]
  #table_of_contents-subitem[Heat equation and notation][10]
  #table_of_contents-subitem[Derivation of the FTCS recurrence][11]
  #table_of_contents-subitem[Initial and boundary conditions][12]
  #table_of_contents-subitem[Computational Procedure][14]
  #table_of_contents-subitem[Worked example: homogenous boundaries][14]
  #table_of_contents-subitem[Worked example: nonhomogenous boundaries][14]
  
  #v(0.5em)

 // SECTION 3
  #text(weight: "bold")[III. Stability of Explicit Numerical Methods]
  #table_of_contents-subitem[Introduction][6]
  #table_of_contents-subitem[Stability of the explicit FTCS scheme (heat equation)][6]
  #table_of_contents-subitem[Stability of the explicit wave equation scheme][7]
  #table_of_contents-subitem[Summary][8]
  


#v(0.5em)
  
  // SECTION END
  #text(weight: "bold")[IV. Miscellaneous]
  #table_of_contents-subitem[Contribution Log][24]
  #table_of_contents-subitem[References][25]


// END TITLE PAGE