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

#import "../assets.typ": toc-entry

/// END STYLING

// TABLE OF CONTENTS
  #text(size: 16pt, weight: "bold")[
    #align(center)[Contents]
  ]
  #v(0.25em)

  // SECTION 1
  #text(weight: "bold")[I. Implicit Numerical Methods for PDEs]
  #toc-entry(<toc-a3-7-overview>)[Overview]
  #toc-entry(<toc-a3-7-btcs>)[Backward-Time, Centered Space (BTCS) Scheme]
  #toc-entry(<toc-a3-7-crank-nicolson>)[Crank–Nicolson Scheme]
  #toc-entry(<toc-a3-7-time-independent>)[Time-Independent PDEs]
  #toc-entry(<toc-a3-7-worked-examples>)[Examples]
  #toc-entry(<toc-a3-7-btcs-example>)[#h(1em) Worked Example: BTCS Stencil on a Space–Time Grid]
  #toc-entry(<toc-a3-7-crank-nicolson-example>)[#h(1em) Worked Example: Crank–Nicolson Stencil on a Space–Time Grid]

  #v(0.5em)

  // SECTION END
  #text(weight: "bold")[II. Miscellaneous]
  #toc-entry(<toc-a3-7-contributions>)[Contribution Log]
  #toc-entry(<toc-a3-7-references>)[References]

// END TABLE OF CONTENTS
