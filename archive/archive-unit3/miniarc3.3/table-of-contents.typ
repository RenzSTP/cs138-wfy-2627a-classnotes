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
  #text(weight: "bold")[I. Introduction to Partial Derivative Equations]
  #toc-entry(<toc-a3-3-pde-motivation>)[Motivation and Definition]
  #toc-entry(<toc-a3-3-pde-classification>)[Classification of Second-Order Linear PDEs]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Heat Equation]
  #toc-entry(<toc-a3-3-heat-motivation>)[Motivation and Physical Intuition]
  #toc-entry(<toc-a3-3-heat-derivation>)[Derivation]
  #toc-entry(<toc-a3-3-heat-worked-example>)[Worked Example: Cooling Rod with Sine Initial Profile]
  #toc-entry(<toc-a3-3-heat-examples>)[More Examples]
  
  // SECTION END
  #text(weight: "bold")[IV. Miscellaneous]
  #toc-entry(<toc-a3-3-contributions>)[Contribution Log]
  #toc-entry(<toc-a3-3-references>)[References]

// END TITLE PAGE