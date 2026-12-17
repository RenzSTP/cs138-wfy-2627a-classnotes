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
  #text(weight: "bold")[I. Collocation method]
  #toc-entry(<toc-a2-09-overview>)[Overview]
  #toc-entry(<toc-a2-09-basis-functions>)[Basis Functions]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Linear Collocation]
  #toc-entry(<toc-a2-09-solution>)[Solution]
  #toc-entry(<toc-a2-09-points>)[Choice of Points]
  #toc-entry(<toc-a2-09-examples>)[Examples]
  
  #v(0.5em)

    // SECTION 2
  #text(weight: "bold")[III. Miscellaneous]
  #toc-entry(<toc-a2-09-contributions>)[Contribution Log]
  #toc-entry(<toc-a2-09-references>)[References]
  
  #v(0.5em)

// END TITLE PAGE