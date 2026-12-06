# code-snippet

`kind: "code-snippet"` — syntax-highlighted code on a warm-dark panel.

## What it is
A code panel with line numbers and a small dependency-free syntax highlighter.
In `line-by-line` mode the code types itself in one line at a time with a
cursor; in `all` mode it appears whole and fades in. Specified lines can be
tinted to draw the eye.

## When to use
- Showing the shape of an API, a config block, a short function.
- Keep snippets short — 4–10 lines reads best at overlay scale. This is an
  illustration, not a file viewer.

## Params
| field            | type                                              | default          | notes |
|------------------|---------------------------------------------------|------------------|-------|
| `language`       | `"ts" \| "js" \| "python" \| "bash" \| "plain"`   | `"ts"`           | drives keyword highlighting |
| `code`           | `string`                                          | —                | use `\n` for line breaks |
| `highlightLines` | `number[]?`                                       | —                | 1-based line numbers to tint |
| `revealMode`     | `"all" \| "line-by-line"`                         | `"line-by-line"` | typing vs. whole-panel |

Plus the shared overlay fields.

## Composes with
- `arrow-callout` pointing at a highlighted line.
- `term-highlight` to gloss an identifier from the snippet.

## Example
```yaml
- kind: code-snippet
  id: attention-fn
  position: mid-center
  size: md
  language: python
  code: "def attention(q, k, v):\n    scores = q @ k.T\n    w = softmax(scores)\n    return w @ v"
  highlightLines: [3]
  revealMode: line-by-line
```
