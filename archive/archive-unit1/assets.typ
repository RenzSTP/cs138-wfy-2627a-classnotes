// assets.typ — importable document formats.
//
//   #import "assets.typ": qa, notes, definition, theorem, algorithm, example, note

//   #qa(auth: "Dean")[question][answer].

#let qa-question-fill = rgb("#ececec")
#let qa-question-rule = 2.5pt + black
#let qa-answer-stroke = 0.8pt + black
#let qa-padding = 9pt
#let qa-gap = 5pt
#let qa-outer-gap = 0.85em

#let qa-attribution(body, auth) = if auth == none {
  body
} else {
  grid(columns: 1fr, row-gutter: 6pt, body, align(right, text(weight: "bold", auth)))
}

#let question-box(body, auth: none) = block(
  width: 100%,
  fill: qa-question-fill,
  stroke: (left: qa-question-rule),
  inset: qa-padding,
  above: 0pt,
  below: 0pt,
  radius: (right: 2pt),
  text(fill: black, qa-attribution(body, auth)),
)

#let answer-box(body, auth: none) = block(
  width: 100%,
  stroke: qa-answer-stroke,
  radius: 2pt,
  inset: qa-padding,
  above: 0pt,
  below: 0pt,
  qa-attribution(body, auth),
)

#let qa(question, answer, auth: none) = block(
  width: 100%,
  above: qa-outer-gap,
  below: qa-outer-gap,
  stack(dir: ttb, spacing: qa-gap, question-box(question), answer-box(answer, auth: auth)),
)

#let solution-box(body) = align(center)[
  #box(stroke: 1pt, inset: 5pt)[#body]
]

#let compendium(body) = {
  set page("a4", numbering: "1", number-align: top + right)
  set text(size: 12pt, font: "New Computer Modern", lang: "en")
  set par(justify: true)
  body
}

#let compendium-cover() = page(paper: "a4", numbering: none)[
  #set text(size: 12pt, font: "New Computer Modern", lang: "en")
  #set par(justify: true)
  #show title: set align(center)
  #show title: set text(size: 48pt)
  #align(center)[
    #v(6em)
    #title[PROBLEM \ COMPENDIUM]

    #v(13em)
    #align(center)[Presented to \ *UNIVERSITY OF THE PHILIPPINES\
      DEPARTMENT OF COMPUTER SCIENCE*
    ]

    #v(18em)
    #align(center)[
      In partial fulfillment of the course \
      *Elementary Numerical Computing II* \

    ] #v(-0.5em)

    \
    #text(size: 10pt)[

      #datetime.today().display("[month repr:long] [day], [year]")
    ]
  ]
]

// ── Lesson notes 
//   #show: notes.with(title: [Power Method], subtitle: [Linear Algebra · Lesson 1])
//   = Section   == Subsection   === Run-in
//   #definition(name: [...])[body]  #theorem[body]  #algorithm[body]
//   #example[body]  #note[body]

#let notes-fill = rgb("#f0f0f0")
#let notes-tint = rgb("#f7f7f7")
#let notes-hairline = 0.5pt + rgb("#8c8c8c")
#let notes-muted = rgb("#555555")

#let notes-tag(label, name) = text(
  weight: "bold",
  if name == none { label } else { [#label : #name] },
)

#let notes-lede(name, body) = if name == none {
  body
} else {
  stack(dir: ttb, spacing: 0.35em, name, body)
}

#let notes-box(body, name: none, fill: none, stroke: none) = block(
  width: 100%,
  inset: 9pt,
  radius: 2pt,
  fill: fill,
  stroke: stroke,
  above: 0.6em,
  below: 0.6em,
  notes-lede(name, body),
)


#let definition(body, name: none) = notes-box(
  body,
  name: notes-tag("Definition", name),
  fill: notes-fill,
  stroke: (left: 2pt + black),
)

#let theorem(body, name: none) = notes-box(
  body,
  name: notes-tag("Theorem", name),
  stroke: 0.8pt + black,
)

#let algorithm(body, name: none) = notes-box(
  body,
  name: notes-tag("Algorithm", name),
  fill: notes-tint,
  stroke: 0.8pt + black,
)

#let example(body, name: none) = notes-box(
  body,
  name: notes-tag("Example", name),
  stroke: (left: notes-hairline),
)

#let note(body, name: none) = notes-box(body, name: notes-tag("Note", name))

// Resolve each contents entry against the current layout, including PDF link targets.
#let toc-entry(target, title, through: none, indent: 1em) = context {
  let destination = locate(target)
  let first = counter(page).at(destination).first()
  let last = if through == none { first } else { counter(page).at(through).first() }
  let pages = if first == last { str(first) } else { str(first) + "-" + str(last) }
  grid(
    columns: (auto, 1fr, auto),
    column-gutter: 0.5em,
    [#h(indent)#link(destination, title)],
    box(width: 100%, clip: true, repeat[.]),
    link(destination, pages),
  )
}

#let toc-anchor(target) = if target != none [#metadata(none)#target]

#let notes(body, title: none, subtitle: none, target: none) = {
  if title != none {
    block(
      width: 100%,
      stroke: (bottom: 2pt + black),
      inset: (bottom: 7pt),
      text(size: 1.7em, weight: "bold")[#toc-anchor(target)#title],
    )
    if subtitle != none {
      block(above: 3pt, text(size: 0.95em, fill: notes-muted, subtitle))
    }
    v(0.6em)
  }
  set math.equation(numbering: "(1)")
  set table(inset: 5pt, stroke: notes-hairline)
  set figure(gap: 0.7em)
  show heading.where(level: 1): it => block(
    width: 100%,
    above: 1.1em,
    below: 0.5em,
    stroke: (bottom: 1.5pt + black),
    inset: (bottom: 4pt),
    text(size: 1.2em, weight: "bold", box(it.body)),
  )
  show heading.where(level: 2): it => block(
    width: 100%,
    above: 1em,
    below: 0.45em,
    stroke: (bottom: notes-hairline),
    inset: (bottom: 3pt),
    text(size: 1.05em, weight: "bold", box(it.body)),
  )
  show heading.where(level: 3): it => block(
    above: 0.8em,
    below: 0.3em,
    text(weight: "bold", style: "italic", box(it.body)),
  )
  body
}
