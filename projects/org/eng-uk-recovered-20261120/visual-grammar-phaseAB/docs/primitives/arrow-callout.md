# arrow-callout

`kind: "arrow-callout"` — a labelled arrow drawn between two anchors.

## What it is
A full-bleed overlay: a label box at the `from` anchor and an arrow that draws
itself toward the `to` anchor, landing an arrowhead once it arrives. Unlike the
other primitives it spans the whole canvas, so its endpoints can sit anywhere.

## When to use
- Connecting a piece of text to a character, or one overlay to another.
- Directing attention across the frame ("this — points to — that").

## Params
| field   | type                                      | default | notes |
|---------|-------------------------------------------|---------|-------|
| `label` | `string`                                  | —       | sits in a box at `from` |
| `from`  | 9-zone anchor *or* a character id         | —       | arrow origin / label position |
| `to`    | 9-zone anchor *or* a character id         | —       | arrow target |

9-zone anchors: `top-left … bottom-right`. A character id (`rod`/`mator`/
`quackster`) resolves to a fixed zone in Phase B; the compiler will resolve the
live character rect in a later phase.

Plus the shared overlay fields. `position`/`size` size the label box; the arrow
geometry comes from `from`/`to`.

## Composes with
- Any boxed primitive — point at a `bullet-reveal` item or a `code-snippet` line.
- Characters — connect a `term-highlight` to whoever spoke.

## Example
```yaml
- kind: arrow-callout
  id: term-to-rod
  size: sm
  label: "this layer"
  from: top-left
  to: rod
```
