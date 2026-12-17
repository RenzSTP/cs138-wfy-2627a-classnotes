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

#section-subheading("1", "Contribution Log", target: <toc-a3-2-contributions>)

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Contribution*],
  [Albano, Elliot Xander], [Section 2, Section 3],
  [Celestino, Leo], [Section 1],
  [Pactolin, Renz Sergio], [Section 6, minor polishing],
  [Padilla, Klex Felouise], [Section 4, some revisions in Section 2 and Section 3],
  [Salting, Ambernie Green], [Worked Example: Generalized Fourier Series],
)
\

#section-subheading("2", "References", target: <toc-a3-2-references>)
+ CS138 Slides
+ Burden and Faires. _Numerical Analysis_.
+ Trench _Elementary Differential Equations with Boundary Value Problems_
+ Handout given in Uvle (POTW Topic: Generalized Fourier Series)