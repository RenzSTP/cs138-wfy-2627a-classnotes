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
  #text(weight: "bold")[I. Implicit Numerical Methods for PDEs]
  #table_of_contents-subitem[Overview][3]
  #table_of_contents-subitem[Backward-Time, Centered Space (BTCS) Scheme][3]
  #table_of_contents-subitem[Crank–Nicolson Scheme][3]
  #table_of_contents-subitem[Summary and Convergence][3]
  #table_of_contents-subitem[Examples][3]
  #table_of_contents-subitem[#h(1em) Worked Example: BTCS Stencil on a Space–Time Grid][3]
  #table_of_contents-subitem[#h(1em) Worked Example: Crank–Nicolson Stencil on a Space–Time Grid][5]

  #v(0.5em)

  // SECTION END
  #text(weight: "bold")[II. Miscellaneous]
  #table_of_contents-subitem[Contribution Log][7]
  #table_of_contents-subitem[References][7]

// END TABLE OF CONTENTS
