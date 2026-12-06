# definition-card

`kind: "definition-card"` — a term and its definition on a card.

## What it is
A card with an insight-coloured header strip carrying the term, and a body that
wipes in the definition beneath it. The "pause and define" beat.

## When to use
- Introducing a concept the rest of the episode builds on.
- When the definition is a full sentence. For just the word use `term-highlight`;
  for a list of concepts use `bullet-reveal`.

## Params
| field        | type            | default | notes |
|--------------|-----------------|---------|-------|
| `term`       | `string`        | —       | shown in the header strip, uppercased |
| `definition` | `string` (≤240) | —       | one or two sentences |
| `dwell`      | `number?` (ms)  | —       | advisory hold hint; the render window is authoritative |

Plus the shared overlay fields.

## Composes with
- `term-highlight` earlier in the moment, escalating to the full card.
- `bullet-reveal` after — define, then enumerate the parts.

## Example
```yaml
- kind: definition-card
  id: attention-def
  position: mid-center
  size: md
  term: "Attention"
  definition: "A weighted lookup: each query scores every key, then pulls the values."
```
