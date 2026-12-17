#set document(title: [CS 138 Class Notes and Contributions])
#set page(numbering: "1", number-align: top + right)

#let start-arc() = [
  #pagebreak(weak: true)
  #counter(math.equation).update(0)
  #counter(figure.where(kind: image)).update(0)
  #counter(figure.where(kind: table)).update(0)
]

#include "archive-unit1/main.typ"

#start-arc()
#include "archive-unit2/compiled.typ"

#start-arc()
#include "archive-unit3/compiled.typ"

#pagebreak(weak: true)
#include "compiled_references.typ"

#pagebreak(weak: true)
#include "contribution_compilation.typ"
