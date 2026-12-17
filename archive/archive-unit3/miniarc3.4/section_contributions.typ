// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true)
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


#let tt = $t t$
#let xx = $x x$
#let pm = $plus.minus$

// SECTION HEADER
#show: notes.with(
  target: <toc-a3-4-contributions>,
  title: [Contribution log], 
)

// SECTION SUBHEADER1

#section-subheading("1", "Class notes summary")
#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt,
  [*Name*], [*Contribution*],
  [Arceo, Jose Sebastian],
    [Hyperbolic PDE overview],
  [Elizarde, Samantha Coleen],
    [Diffusion-Advection equation discussion],
  [Manzano, John Anthony],
    [d'Alembert's solution],
  [Paraguya, Katrin Lara],
    [Proofreading, double-checking],
  [Torres, Aloysius Reve],
    [Wave equation discussion],
)
