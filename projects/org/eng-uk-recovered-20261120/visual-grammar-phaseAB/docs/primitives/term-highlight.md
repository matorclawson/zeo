# term-highlight

`kind: "term-highlight"` — a single word manifests as a labelled callout.

## What it is
The term sits in an insight-coloured pill (Atomic Orange); an optional gloss
appears in a small note box beneath it. A focused, standalone callout for "this
word matters — here's what it means".

## When to use
- Naming a piece of jargon the moment depends on (`softmax`, `episodic`, `KV-cache`).
- One term at a time. For a term plus a full definition use `definition-card`;
  for several terms at once use `bullet-reveal`.

## Params
| field    | type                                  | default | notes |
|----------|---------------------------------------|---------|-------|
| `term`   | `string`                              | —       | the word, shown in the pill |
| `gloss`  | `string?`                             | —       | optional one-line meaning |
| `anchor` | `"rod" \| "mator" \| "quackster"`?    | —       | advisory: which character "owns" the term |

Plus the shared overlay fields.

## Phase D seam
The speech-synchronised form of term highlighting — a bound term flaring on the
exact TTS word timestamp — is Phase D. It arrives as an external `flare` prop
(0–1) passed by the future `OverlaysDispatcher`, NOT a schema change. This
primitive already accepts `flare` and renders a brass glow from it; in Phase B
`flare` is undefined and the callout is static.

## Composes with
- `definition-card` — escalate from a pill to a full card.
- `arrow-callout` — connect the term to whoever said it.

## Example
```yaml
- kind: term-highlight
  id: softmax-term
  position: mid-right
  size: md
  term: "softmax"
  gloss: "normalises scores into a probability distribution"
```
