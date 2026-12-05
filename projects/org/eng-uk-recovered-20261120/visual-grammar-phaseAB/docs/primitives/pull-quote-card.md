# pull-quote-card

`kind: "pull-quote-card"` — the closing "This Week's Pattern" card.

## What it is
The payoff card. A heavy-bordered card with an insight-coloured "This Week's
Pattern" kicker, the pattern line set large, and an episode/date footer. It
lands with a stamp entrance (a scale punch that settles) and is designed to be
screenshot-shareable on its own.

## When to use
- The final beat of an episode — the one-line takeaway the audience keeps.
- One per episode. For inline emphasis mid-episode use `quote-pull` instead.

## Params
| field     | type            | default | notes |
|-----------|-----------------|---------|-------|
| `pattern` | `string` (≤160) | —       | the takeaway line |
| `episode` | `string?`       | —       | e.g. "Ep. 001" |
| `date`    | `string?`       | —       | e.g. "2026-05" |

Plus the shared overlay fields.

## Composes with
- Sits naturally in a `cta-*` moment over a `gradient-atmosphere` background.
- Follows `value-counter` or `comparison` — evidence, then the pattern.

## Example
```yaml
- kind: pull-quote-card
  id: weekly-pattern
  position: mid-center
  size: lg
  pattern: "Add the second memory layer before you scale the first."
  episode: "Ep. 001"
  date: "2026-05"
```
