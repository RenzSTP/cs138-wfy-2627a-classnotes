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
  #text(weight: "bold")[I. Preliminaries]
  #table_of_contents-subitem[Periodic Functions][67]
  #table_of_contents-subitem[Even and Odd Functions][67]
  #table_of_contents-subitem[Orthogonal Functions][67]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Fourier Series]
  #table_of_contents-subitem[Generalized Fourier Series][67]
  #table_of_contents-subitem[Fourier Sine Series][67]
  #table_of_contents-subitem[Fourier Cosine Series][67]
  #table_of_contents-subitem[Full Fourier Series][67]
  
  // SECTION END
  #text(weight: "bold")[III. Miscellaneous]
  #table_of_contents-subitem[Contribution Log][69]
  #table_of_contents-subitem[References][69]


// END TITLE PAGE