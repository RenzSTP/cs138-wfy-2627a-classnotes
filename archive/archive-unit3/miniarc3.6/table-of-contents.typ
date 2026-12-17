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
  #text(weight: "bold")[I. Discretization of PDEs]
  #toc-entry(<toc-a3-6-explicit-introduction>)[Introduction to Explicit Methods]
  #toc-entry(<toc-a3-6-computational-grid>)[Computational Grid]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Forward Time Central Space (FTCS)]
  #toc-entry(<toc-a3-6-ftcs-introduction>)[Introduction to FTCS]
  #toc-entry(<toc-a3-6-heat-notation>)[Heat equation and notation]
  #toc-entry(<toc-a3-6-ftcs-recurrence>)[Derivation of the FTCS recurrence]
  #toc-entry(<toc-a3-6-initial-boundary>)[Initial and boundary conditions]
  #toc-entry(<toc-a3-6-computational-procedure>)[Computational Procedure]
  #toc-entry(<toc-a3-6-homogeneous>)[Worked example: homogeneous boundaries]
  #toc-entry(<toc-a3-6-nonhomogeneous>)[Worked example: nonhomogeneous boundaries]
  
  #v(0.5em)

 // SECTION 3
  #text(weight: "bold")[III. Stability of Explicit Numerical Methods]
  #toc-entry(<toc-a3-6-stability-introduction>)[Introduction]
  #toc-entry(<toc-a3-6-stability-ftcs>)[Stability of the explicit FTCS scheme (heat equation)]
  #toc-entry(<toc-a3-6-stability-wave>)[Stability of the explicit wave equation scheme]
  #toc-entry(<toc-a3-6-stability-summary>)[Summary]
  


#v(0.5em)
  
  // SECTION END
  #toc-entry(<toc-a3-6-cfl>, indent: 0pt)[*IV. CFL Condition and Applications*]
  #v(0.5em)
  #text(weight: "bold")[V. Miscellaneous]
  #toc-entry(<toc-a3-6-contributions>)[Contribution Log]
  #toc-entry(<toc-a3-6-references>)[References]


// END TITLE PAGE