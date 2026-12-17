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
  #text(weight: "bold")[I. Eigenvalue BVPs]
  #toc-entry(<toc-a2-06-eigenvalue-bvps>)[Eigenvalue BVPs]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. The Cauchy-Euler Equation]
  #toc-entry(<toc-a2-06-cauchy-euler>)[Cauchy-Euler Substitution]

  
  #v(0.5em)

 // SECTION 3
  #text(weight: "bold")[III. Generalized Eigenvalue Problems]
  #toc-entry(<toc-a2-06-definition>)[Definition and General Form]
  #toc-entry(<toc-a2-06-boundary-conditions>)[Boundary Conditions]
  #toc-entry(<toc-a2-06-procedure>)[General Solution Procedure]

   #v(0.5em)

 // SECTION 4
  #text(weight: "bold")[IV. Sturm–Liouville Problems]
  #toc-entry(<toc-a2-06-sturm-liouville-equation>)[The Sturm-Liouville Equation]
  #toc-entry(<toc-a2-06-sturm-liouville-theorem>)[The Sturm-Liouville Theorem]

   #v(0.5em)
   
  // SECTION 5
  #text(weight: "bold")[V. Sturm-Liouville Applications]
  #toc-entry(<toc-a2-06-special-second-order-equations>)[Special Second Order Differential Equations]

  #v(0.5em)
   
  // SECTION 5
  #text(weight: "bold")[VI. Power Series]
  #toc-entry(<toc-a2-06-taylor-maclaurin>)[Taylor and Maclaurin Series]
  #toc-entry(<toc-a2-06-power-series-solution>)[Solving an ODE by Power Series]
  
  #v(0.5em)
  
  // SECTION END
  #text(weight: "bold")[VII. Miscellaneous]
  #toc-entry(<toc-a2-06-contributions>)[Contribution Log]
  #toc-entry(<toc-a2-06-references>)[References]


// END TITLE PAGE