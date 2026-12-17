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

#section-subheading("1", "Contribution Log", target: <toc-a3-3-contributions>)

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Contribution*],

  [Aranas, John Ray], [Heat Equation & Worked Example],
  [Dizon, Mikaela], [Introduction to Partial Derivative Equations],
  [Domingo, Adrian Christian], [Classification of Second-Order Linear PDEs],
  [Tingin, Hanna Charisse], [Examples for Heat Equation],
)
\

#section-subheading("2", "References", target: <toc-a3-3-references>)
+ CS138 Slides
+ Burden and Faires. _Numerical Analysis_.