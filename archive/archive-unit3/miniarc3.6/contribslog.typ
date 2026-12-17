// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true, first-line-indent: 2.0em)
#show title: set align(center)
#show title: set text(size: 48pt)

  // I really hate how this is not the default
#set math.mat(delim: "[")

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")

// IMPORTS
#import "../assets.typ": notes, definition, theorem, algorithm, example, note, section-subheading, section-emphasis

/// END STYLING PREAMBLE

// SECTION HEADER
#show: notes.with(
  title: [Miscellaneous],
)

#section-subheading("1", "Contribution Log", target: <toc-a3-6-contributions>)

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Contribution*],

  [Santos, Chloe Althaia], [Forward Time Central Space (FTCS)],
  [Sison, Russell Lawrence], [CFL Condition and Applications],
  [Tolentino, Sean Kenji], [Stability of Explicit Numerical Methods],
  [Zuñiga, Nathaniel Silas], [Discretization of PDEs],
)
\

#section-subheading("2", "References", target: <toc-a3-6-references>)
+ CS138 Slides
+ Burden and Faires. _Numerical Analysis_.
+ Heath. _Scientific Computing: An Introductory Survey_.