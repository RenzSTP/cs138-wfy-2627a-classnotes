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
  #text(weight: "bold")[Hyperbolic PDEs]
  #table_of_contents-subitem[Overview][
    #context locate(<hyperbolic-overview>).page()
  ]
  #v(0.5em)
  
  #text(weight: "bold")[Wave equation]
  #table_of_contents-subitem[Problem][
    #context locate(<wave-problem>).page()
  ]
  #table_of_contents-subitem[Solution][
    #context locate(<wave-solution>).page()
  ]
  #table_of_contents-subitem[Spatial ODE][
    #context locate(<wave-spatial>).page()
  ]
  #table_of_contents-subitem[Temporal ODE][
    #context locate(<wave-temporal>).page()
  ]
  #table_of_contents-subitem[General solution][
    #context locate(<wave-general>).page()
  ]
  #v(0.5em)

  #text(weight: "bold")[Diffusion-Advection equation]
  #table_of_contents-subitem[Problem][
    #context locate(<diffusion-advection-problem>).page()
  ]
  #table_of_contents-subitem[Solution][
    #context locate(<diffusion-advection-solution>).page()
  ]
  #v(0.5em)
  
  #text(weight: "bold")[d'Alembert's solution]
  #table_of_contents-subitem[Overview][
    #context locate(<dalembert-introduction>).page()
  ]
  #table_of_contents-subitem[Derivation][
    #context locate(<dalembert-derivation>).page()
  ]
  #v(0.5em)
  

