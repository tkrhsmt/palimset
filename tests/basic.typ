#import "../lib.typ": diff-content
#import "../diff-function.typ": diff-string-array

#let (chunks, states) = diff-string-array("x", "y", "[^A-Za-z0-9]")
#assert.eq(chunks, ("x", "y"))
#assert.eq(states, (-1, 1))

#let (chunks, states) = diff-string-array("", "added", "[^A-Za-z0-9]")
#assert.eq(chunks, ("added",))
#assert.eq(states, (1,))

// Compilation exercises recursive reconstruction of headings, equations,
// figures, table headers/cells, inserted rows, and empty sequences.
#diff-content(
  [
    = Old heading
    The formula is $x^2 + a$.
    #figure(rect(width: 1cm, height: 5mm), caption: [Old caption])<sample>
    #table(columns: 2, table.header([Name], [Value]), [A], [1])
  ],
  [
    = New heading
    The formula is $x^3 + b$.
    #figure(circle(radius: 3mm), caption: [New caption])<sample>
    See @sample.
    #table(
      columns: 2,
      table.header([Name], [Value]),
      [A], [2],
      [B], [3],
    )
  ],
)

#diff-content([], [#figure(line(length: 1cm), caption: [Added])])

// Math structures such as large operators and attachments must use the same
// visible removal/addition styling as text.
#diff-content(
  [$ S = sum_(k=1)^N k^2 $],
  [$ S = integral sin k^2 "d" k $],
)

// Template packages often generate align/place nodes internally. Their
// alignment field is positional and needs constructor-specific rebuilding.
#diff-content(
  [#place(top)[#align(center)[Old affiliation]]],
  [#place(top)[#align(center)[New affiliation]]],
)

// Opaque contextual content is preserved from the new document rather than
// being reconstructed with synthetic introspection fields.
#diff-content(context [Old contextual content], context [New contextual content])

// Link destinations are positional. IEEE-like mailto links must remain valid
// when both their destination and visible email address change.
#diff-content(
  [#link("mailto:old@example.edu", text("old@example.edu"))],
  [#link("mailto:new@example.edu.jp", text("new@example.edu.jp"))],
)

// Changing a label must keep the new target resolvable without retaining an
// unresolved reference to the removed target.
#diff-content(
  [#figure(rect(width: 5mm, height: 3mm), caption: [Old])<old-label>
  See @old-label.],
  [#figure(rect(width: 5mm, height: 3mm), caption: [Old])<new-label>
  See @new-label.],
)
