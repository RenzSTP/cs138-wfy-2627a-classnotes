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

#section-subheading("1", "Contribution Log")

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.5pt + midgray,
  align: horizon + left,
  [*Name*], [*Contribution*],
  [Matias, Gabriel Ian Carl], [Fourier Transform, Theories & Properties],
  [Ognita, Daniel Dean], [Fourier Transform Solution of Special PDEs (1D Wave Equation)],
  [Reyes, Samantha Mikaylah], [Convolution Theorem for Fourier Transform (Definition and Properties of Convolution)],
  [Sarmiento, Luis Antonio], [Fourier Transform Solution of Special PDEs (1D Heat Equation)],
)
\

#section-subheading("2", "References")
+ Chen, W. W. L. (2013). Chapter 6: Introduction to Fourier transforms. _Fourier series and transforms_.  Retrieved from: https://uvle.upd.edu.ph/mod/url/view.php?id=103217
+ Herman, R. (2024). _Introduction to partial differential equations_. Mathematics LibreTexts. https://math.libretexts.org/Bookshelves/Differential_Equations/Introduction_to_Partial_Differential_Equations_(Herman)