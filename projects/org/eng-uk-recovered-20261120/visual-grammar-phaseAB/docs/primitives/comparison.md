# comparison

`kind: "comparison"` — two figures, A vs B, with growing bars.

## What it is
A card split into two sides. Each side shows a label, a value, and a bar that
grows to its share of the larger figure. A brass "VS" sits on the divide. The
left bar is teal, the right bar is insight orange.

## When to use
- Baseline vs improved, before vs after, option A vs option B.
- Exactly two sides. For one figure use `value-counter`; for 3+ items use
  `bullet-reveal`.

## Params
| field   | type                              | default | notes |
|---------|-----------------------------------|---------|-------|
| `left`  | `{ label: string, value: number }`| —       | the teal side |
| `right` | `{ label: string, value: number }`| —       | the orange side |
| `axis`  | `string?`                         | —       | unit shown after both values, e.g. "F1" |

Plus the shared overlay fields. Bars are scaled to the larger of the two
absolute values, so the bigger side always fills its track.

## Composes with
- `value-counter` to dwell on one side's figure first.
- `arrow-callout` pointing at the winning side.

## Example
```yaml
- kind: comparison
  id: f1-comparison
  position: mid-center
  size: md
  left:  { label: "Baseline", value: 41 }
  right: { label: "Ours",     value: 88 }
  axis: "F1"
```
