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
  #text(weight: "bold")[I. Nonlinear FDA: Detour]
  #toc-entry(<toc-a2-10-overview>)[Overview]
  #toc-entry(<toc-a2-10-jacobian>)[Jacobian]
  #toc-entry(<toc-a2-10-linearization>)[Newton Linearization]
  #toc-entry(<toc-a2-10-newton-systems>)[Newton's Method for Systems of Nonlinear Equations]


  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Nonlinear FDA: The Solution]
  #toc-entry(<toc-a2-10-algorithm>)[The Algorithm]
  #toc-entry(<toc-a2-10-examples>)[Worked Examples]
  
  #v(0.5em)


#v(0.5em)
  
  // SECTION END
  #text(weight: "bold")[III. Miscellaneous]
  #toc-entry(<toc-a2-10-contributions>)[Contribution Log]
  #toc-entry(<toc-a2-10-references>)[References]


// END TITLE PAGE