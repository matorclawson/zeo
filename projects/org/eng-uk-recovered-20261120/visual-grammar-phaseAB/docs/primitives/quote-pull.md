# quote-pull

`kind: "quote-pull"` — one line set large, for emphasis.

## What it is
A warm-surface card with a heavy insight-coloured left rule and an oversized
brass quote mark. The one sentence in a moment that should land hard. An
optional attribution arrives a beat after the quote settles.

## When to use
- A memorable line, a thesis statement, a reframe.
- NOT the closing payoff card — that is `pull-quote-card`, which is a distinct,
  shareable format. `quote-pull` is an inline emphasis overlay.

## Params
| field         | type            | default | notes |
|---------------|-----------------|---------|-------|
| `text`        | `string` (≤220) | —       | the line |
| `attribution` | `string?`       | —       | e.g. "Prof Rod" |

Plus the shared overlay fields.

## Composes with
- `value-counter` before it — figure, then takeaway.
- `term-highlight` — if the quote turns on one word.

## Example
```yaml
- kind: quote-pull
  id: memory-thesis
  position: mid-center
  size: lg
  text: "Memory is what turns a chatbot into an agent."
  attribution: "Prof Rod"
```
