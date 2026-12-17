#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt, font: "New Computer Modern", lang: "en")
#set par(justify: true)

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")


// STYLING

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 11pt)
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
  #text(weight: "bold")[I. Taylor Series]
  #toc-entry(<toc-a2-08-taylor-idea>)[Idea and Formulas]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. First Order Difference Formulas]
  #toc-entry(<toc-a2-08-first-order-idea>)[Idea and Formulas]
  
  #v(0.5em)

 // SECTION 3
  #text(weight: "bold")[III. The Central Difference Method]
  #toc-entry(<toc-a2-08-central-difference-idea>)[Idea and Derivation]
  #toc-entry(<toc-a2-08-central-difference-accuracy>)[Truncation Error and Accuracy]
  #toc-entry(<toc-a2-08-central-difference-example>, through: <toc-a2-08-central-difference-example-end>)[Example]


#v(0.5em)

// SECTION 4
  #text(weight: "bold")[IV. Stencils and Undetermined Coefficients]
  #toc-entry(<toc-a2-08-stencils>)[Stencils]
  #toc-entry(<toc-a2-08-undetermined-coefficients>)[Undetermined Coefficients]
  #toc-entry(<toc-a2-08-undetermined-coefficients-algorithm>)[Algorithm]
  #toc-entry(<toc-a2-08-stencil-examples>, through: <toc-a2-08-stencil-examples-end>)[Examples]


#v(0.5em)

// SECTION 5
  #text(weight: "bold")[V. Richardson Extrapolation]
  #toc-entry(<toc-a2-08-richardson-central-difference>)[Central Difference and Truncation Error]
  #toc-entry(<toc-a2-08-richardson-step-size>, through: <toc-a2-08-richardson-step-size-end>)[Effect of Step Size and Error Cancellation]
  #toc-entry(<toc-a2-08-generalized-richardson>)[Generalized Richardson Extrapolation]
  #toc-entry(<toc-a2-08-richardson-example>, through: <toc-a2-08-richardson-example-end>)[Example]


#v(0.5em)

// SECTION 6
  #text(weight: "bold")[VI. Finite Difference Method]
  #toc-entry(<toc-a2-08-finite-difference-form>)[General Form of the FDA]
  #toc-entry(<toc-a2-08-finite-difference-examples>, through: <toc-a2-08-finite-difference-examples-end>)[Examples]


#v(0.5em)

// SECTION 7
  #text(weight: "bold")[VII. Finite-Difference Approximation for Neumann Boundary Conditions]
  #toc-entry(<toc-a2-08-neumann-general-form>)[General FDA for Neumann Boundary Conditions]
  #toc-entry(<toc-a2-08-neumann-example>)[Example]


#v(0.5em)

// SECTION 8
  #text(weight: "bold")[VIII. Method of Fictitious Points]
  #toc-entry(<toc-a2-08-fictitious-points-general-form>, through: <toc-a2-08-fictitious-points-general-form-end>)[General Form of FDA Using Methods of Fictitious Points]
  #toc-entry(<toc-a2-08-fictitious-points-example>, through: <toc-a2-08-fictitious-points-example-end>)[Example]


#v(0.5em)
  
  // SECTION END
  #text(weight: "bold")[IX. Miscellaneous]
  #toc-entry(<toc-a2-08-contributions>)[Contribution Log]
  #toc-entry(<toc-a2-08-references>)[References]

// END TITLE PAGE
