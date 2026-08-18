# palimset

This is a library for displaying document differences in Typst.
“Palimset” is a coined word combining the terms ‘palimpsest’ and ‘set’.

## Usage

### diff-string

Compares two strings and highlights the differences.

```typst
#import "@local/palimset:0.2.0": *

#let a = "hello, workd. こんばんは"
#let b = "hello, world. こんにちは"

#diff-string(a, b)
```

The output will look like this:

<img src="./figure/diff-string.png">

### diff-content

Compares two Typst content trees and highlights the differences while
preserving styles and document structure. Text is compared word by word;
headings, equations, figures, tables, and other content nodes are compared
recursively. Added or removed structural nodes are underlined in blue or red
by default. Labels are kept only on the new version of a changed node, so
cross-references remain unique and resolve to the current content. Removed
references whose old target no longer exists are displayed as styled literal
reference names instead of being resolved.

Package templates can expose internal content whose introspected fields are not
valid constructor arguments. Palimset handles known layout nodes such as
`align` and `place`, as well as URL and `mailto:` links, explicitly. Unknown template internals are preserved from
the new document as an opaque node, preventing diff rendering from turning a
valid source document into an evaluation error.

Equation labels written inside math with the Equate package, such as
`#<equation-label>`, are preserved as control markers rather than styled as
visible code. References to added Equate equations therefore remain resolvable.

```typst
#import "@local/palimset:0.2.0": *

#diff-content(
  include "diff-a.typ",
  include "diff-b.typ"
)
```

<img src="./figure/diff-content.png">

## Functions

### `diff-string(a, b, format-plus, format-minus, split-regex)`

- `a`, `b`: The two strings to compare.
- `format-plus`: A function to format added text. (Default: `x => text(x, fill: blue, weight: "bold")`)
- `format-minus`: A function to format removed text. (Default: `x => strike(text(x, fill: red, size: 0.75em))`)
- `split-regex`: A regular expression string to split the strings for comparison. (Default: `"[^A-Za-z0-9]"`)

### `diff-content(a, b, format-plus, format-minus, format-structure-plus, format-structure-minus, split-regex)`

- `a`, `b`: The two Typst contents to compare.
- `format-plus`: A function to format added text. (Default: `x => text(x, fill: blue, weight: "bold")`)
- `format-minus`: A function to format removed text. (Default: `x => strike(text(x, fill: red, size: 0.75em))`)
- `format-structure-plus`: A function to format added Typst content. The
  default adds a blue underline without converting the content to text.
- `format-structure-minus`: A function to format removed Typst content. The
  default adds a red underline without converting the content to text.
- `split-regex`: A regular expression string to split the contents for comparison. (Default: `"[^A-Za-z0-9]"`)

For a compact example containing equation, figure, and table changes, see
[`example/diff-structure.typ`](example/diff-structure.typ).

## License

This project is licensed under the MIT License.
