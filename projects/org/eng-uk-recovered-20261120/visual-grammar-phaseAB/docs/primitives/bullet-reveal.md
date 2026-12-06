# bullet-reveal

`kind: "bullet-reveal"` — a list whose items cascade in one after another.

## What it is
A bordered card holding 1–8 short list items. Items enter on a stagger driven by
`phase.reveal`, each rising and fading in behind a coloured marker. The default
overlay for any "Rod is enumerating things" beat.

## When to use
- Three layers, four steps, a handful of named things.
- NOT for prose — keep each item to a few words. Long items break the cascade
  rhythm. For one emphasised sentence use `quote-pull`; for a term + its meaning
  use `definition-card`.

## Params
| field   | type                                              | default   | notes |
|---------|---------------------------------------------------|-----------|-------|
| `items` | `string[]` (1–8)                                  | —         | each item is one line |
| `pace`  | `"slow" \| "medium" \| "fast"`                    | `"medium"`| cascade speed; `fast` overlaps items |
| `style` | `"numbered" \| "dotted" \| "dashed" \| "iconed"`  | `"dotted"`| marker glyph; `iconed` = atomic ◆ |

Plus the shared overlay fields: `id`, `position`, `size`, `opacity`,
`cameraBehavior`.

## Composes with
- `term-highlight` — point at one item to gloss it.
- `arrow-callout` — draw from a bullet to a character.
- Follows a `definition-card` well: define, then enumerate.

## Example
```yaml
- kind: bullet-reveal
  id: memory-layers
  position: mid-center
  size: md
  items: ["Working memory", "Episodic memory", "Semantic memory"]
  pace: medium
  style: numbered
```
