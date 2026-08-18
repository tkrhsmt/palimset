#import "@preview/equate:0.3.3": equate
#import "../lib.typ": diff-content

#show: equate.with(breakable: true, sub-numbering: true)
#set math.equation(numbering: "(1.1)")

// Equate represents an inline equation label as raw Typst-code content. The
// marker must survive styling so that the following reference resolves.
#diff-content(
  [],
  [
    $
      integral sin x "d" x\
      &= -cos x + C #<equate-test>
    $

    @equate-test hello
  ],
)
