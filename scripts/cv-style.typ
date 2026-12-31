// Static look of the PDF CV. Edit freely; this is plain Typst.
#set par(justify: false, leading: 0.55em, spacing: 0.6em)
#set list(indent: 0.9em, body-indent: 0.5em, spacing: 0.35em)

// One CV entry: bold title on the left, date on the right.
#let cv-entry(title, date) = block(sticky: true, above: 1.15em, below: 0.2em, width: 100%)[
  #grid(columns: (1fr, auto), column-gutter: 1em, title, align(right, date))
]

// Section headings: small caps with a rule underneath.
#show heading.where(level: 2): it => block(sticky: true, above: 1.5em, below: 0.6em, width: 100%)[
  #set text(size: 1.08em, weight: "bold")
  #smallcaps(it.body)
  #v(-0.5em)
  #line(length: 100%, stroke: 0.6pt + luma(70))
]
