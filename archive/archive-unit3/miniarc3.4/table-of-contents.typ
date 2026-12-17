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
  #text(weight: "bold")[Hyperbolic PDEs]
  #toc-entry(<hyperbolic-overview>)[Overview]
  #v(0.5em)
  
  #text(weight: "bold")[Wave equation]
  #toc-entry(<wave-problem>)[Problem]
  #toc-entry(<wave-solution>)[Solution]
  #toc-entry(<wave-spatial>)[Spatial ODE]
  #toc-entry(<wave-temporal>)[Temporal ODE]
  #toc-entry(<wave-general>)[General solution]
  #v(0.5em)

  #text(weight: "bold")[Diffusion-Advection equation]
  #toc-entry(<diffusion-advection-problem>)[Problem]
  #toc-entry(<diffusion-advection-solution>)[Solution]
  #v(0.5em)
  
  #text(weight: "bold")[d'Alembert's solution]
  #toc-entry(<dalembert-introduction>)[Overview]
  #toc-entry(<dalembert-derivation>)[Derivation]
  #v(0.5em)
  #toc-entry(<toc-a3-4-contributions>, indent: 0pt)[*Contribution Log*]
  #v(0.5em)
  

