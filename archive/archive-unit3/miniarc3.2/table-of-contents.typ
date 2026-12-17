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
  #text(weight: "bold")[I. Introduction / Section 1]
  #toc-entry(<toc-a3-2-overview>)[Overview]
  #toc-entry(<toc-a3-2-motivating-problem>)[Motivating Problem]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Sturm-Liouville Prerequisites]
  #toc-entry(<toc-a3-2-prerequisites-form>)[Sturm-Liouville Form]
  #toc-entry(<toc-a3-2-achieving-form>)[Achieving Sturm-Liouville Form]
  #toc-entry(<toc-a3-2-form-properties>)[Sturm-Liouville Properties]
  
  #v(0.5em)

 // SECTION 3
  #text(weight: "bold")[III. Generalized Fourier Series]
  #toc-entry(<toc-a3-2-generalized-form>)[Sturm-Liouville Form]
  #toc-entry(<toc-a3-2-smoothness>)[Piecewise Smoothness Assumptions]
  #toc-entry(<toc-a3-2-coefficients>)[Derivation of Generalized Fourier Coefficients]
  #toc-entry(<toc-a3-2-sine-cosine>)[Relation to Sin and Cosine Series]


#v(0.5em)

 // SECTION 4
  #text(weight: "bold")[IV. Step-by-Step Procedure for Constructing a Generalized Fourier Series]
  #toc-entry(<toc-a3-2-eigenvalues>)[Determine the Eigenvalues and Eigenfunctions]
  #toc-entry(<toc-a3-2-inner-products>)[Compute the Weighted Inner Products]
  #toc-entry(<toc-a3-2-fourier-coefficients>)[Compute the Generalized Fourier Coefficients]
  #toc-entry(<toc-a3-2-construction>)[Construct the Generalized Fourier Series]


#v(0.5em)
  
  // SECTION END
  #toc-entry(<toc-a3-2-worked-series>, indent: 0pt)[*V. Worked Example*]
  #v(0.5em)
  #toc-entry(<toc-a3-2-connection-to-pdes>, indent: 0pt)[*VI. Connection to PDEs*]
  #v(0.5em)
  #text(weight: "bold")[VII. Miscellaneous]
  #toc-entry(<toc-a3-2-contributions>)[Contribution Log]
  #toc-entry(<toc-a3-2-references>)[References]


// END TITLE PAGE