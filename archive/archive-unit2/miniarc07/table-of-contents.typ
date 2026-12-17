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
  #text(weight: "bold")[I. Linear Shooting Method]
  #toc-entry(<toc-a2-07-linear-problem>)[Problem]
  #toc-entry(<toc-a2-07-definition>)[Definition]
  #toc-entry(<toc-a2-07-existence-and-uniqueness>)[Theorem: Existence and Uniqueness of the Linear BVP]
  #toc-entry(<toc-a2-07-linear-proof>)[Linear Shooting Method Proof]
  #toc-entry(<toc-a2-07-linear-steps>)[Step by Step Process]
  #toc-entry(<toc-a2-07-euler-example>)[Worked Example: Using Euler's Method]
  #toc-entry(<toc-a2-07-rk4-example>)[Worked Example: Using RK4]
  
  #v(0.5em)

  // SECTION 2
  #text(weight: "bold")[II. Nonlinear Shooting Method]
  #toc-entry(<toc-a2-07-nonlinear-idea>)[Gist of the Method]
  #toc-entry(<toc-a2-07-nonlinear-derivation>)[Derivation and Explanation]
  #toc-entry(<toc-a2-07-newton>)[Using Newton's Method]
  #toc-entry(<toc-a2-07-newton-example>)[Worked Example: Setup Using Newton's Method]

#v(0.5em)
  
  // SECTION END
  #text(weight: "bold")[III. Miscellaneous]
  #toc-entry(<toc-a2-07-contributions>)[Contribution Log]
  #toc-entry(<toc-a2-07-references>)[References]


// END TITLE PAGE