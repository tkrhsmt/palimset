#import "../lib.typ": diff-content

#set page(width: 18cm, height: auto, margin: 1cm)

#let old = [
  = Results

  The fitted relation is $y = a x^2 + b$.

  #figure(
    rect(width: 28mm, height: 12mm, fill: rgb("dbeafe")),
    caption: [Baseline diagram],
  )<a>

  @a

  #table(
    columns: 2,
    table.header([Method], [Score]),
    [Baseline], [0.82],
    [Proposed], [0.91],
  )

]

#let new = [
  = Updated results

  The fitted relation is $y = a x^3 + c$.

  #figure(
    circle(radius: 8mm, fill: rgb("dcfce7")),
    caption: [Revised diagram],
  )<a>

  @a

  #table(
    columns: 2,
    table.header([Method], [Score]),
    [Baseline], [0.84],
    [Proposed], [0.94],
    [Ablation], [0.76],
  )

  #lorem(10)

  == Additional Results

  - aa
  - bb
  - cc
]

#diff-content(old, new)
