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
  #text(weight: "bold")[I. Preliminaries]

  #toc-entry(<toc-a3-1-even-odd>)[Even and Odd Functions]
  #toc-entry(<toc-a3-1-orthogonal>)[Orthogonal Functions]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Fourier Series]
  #toc-entry(<toc-a3-1-generalized>)[Generalized Fourier Series]
  #toc-entry(<toc-a3-1-sine>)[Fourier Sine Series]
  #toc-entry(<toc-a3-1-cosine>)[Fourier Cosine Series]
  #toc-entry(<toc-a3-1-full>)[Full Fourier Series]
  
  // SECTION END
  #text(weight: "bold")[III. Miscellaneous]
  #toc-entry(<toc-a3-1-contributions>)[Contribution Log]
  #toc-entry(<toc-a3-1-references>)[References]


// END TITLE PAGE