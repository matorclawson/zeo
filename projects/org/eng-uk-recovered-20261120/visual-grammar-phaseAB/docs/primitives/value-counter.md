# value-counter

`kind: "value-counter"` — a number ticks up to its final value.

## What it is
A card showing one large brass number that counts from `from` to `to` across
the moment's hold window, with an optional label beneath. The count is eased
(cubic-in-out) so it reads as measured, not mechanical.

## When to use
- A benchmark result, a cost, a percentage, a count — any single figure worth
  dwelling on.
- One number per card. For two figures side by side use `comparison`.

## Params
| field    | type                                              | default     | notes |
|----------|---------------------------------------------------|-------------|-------|
| `from`   | `number`                                          | —           | usually 0 |
| `to`     | `number`                                          | —           | the figure that matters |
| `format` | `"integer" \| "decimal" \| "percent" \| "dollar"` | `"integer"` | display formatting |
| `label`  | `string?`                                         | —           | small caption under the digits |

Plus the shared overlay fields. Note: the count's *duration* is the overlay's
render window — there is no `duration` param.

## Composes with
- `comparison` — show the baseline figure, then the improved one.
- `quote-pull` — land the number, then the takeaway line.

## Example
```yaml
- kind: value-counter
  id: accuracy-counter
  position: mid-center
  size: md
  from: 0
  to: 94
  format: percent
  label: "accuracy"
```
