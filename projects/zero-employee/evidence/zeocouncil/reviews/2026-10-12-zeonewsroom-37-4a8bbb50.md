# Interim zeocouncil review: rodriveracom/zeonewsroom#37 at 4a8bbb506b37fa1df39fc34da3ed9be482a4ff9b (delta over 47289201)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 1 low) · **SENSITIVE** (the PR; this delta changes
only gate.py and its tests, with a stdlib `bisect` import)
**Request:** ans_17f8230e0cc14129 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session checked the tokenizer reasoning (HTML5 "before attribute name": `<` starts
an attribute name as a parse error) and agrees. **This is not an elder's advice.** Nothing was run. The live head was
checked unmerged before sending.

## Closed
- **M1 within a paragraph:** a broken start is text only if the span up to `>`, or to the paragraph end, has no `=`,
  `/`, on* or style. Every active attribute needs `=`. `pre` and `textarea` are dangerous tags.
- **M2:** whitespace before the destination is unbounded and linear, and the three cases are tested.
- **The LOW** (escapes are stripped before the `[` test), and the 200-character name bounds, all tested.

## Findings
1. **MEDIUM (a new class, present since 47289201):** a tag left open at a blank line runs on, in the browser, into the
   next raw HTML block.
   - **The premise is wrong.** The refinement assumes a blank line ends the tag. It ends the CommonMark block, not the
     browser's tag.
   - **Payload:** `<details` (a type-6 HTML block start), then a blank line, then `<!-- open ontoggle=alert(1) -->`
     (a type-2 block, passed through raw).
   - **Gate:** `broken()` sees an empty segment up to the paragraph end, calls it text, and never judges comment
     bodies.
   - **Renderer and browser:** micromark emits both blocks raw. The browser's tokenizer is still inside `<details`,
     so `<!--` becomes an attribute name, and `open ontoggle=alert(1)` follows. `<details open ontoggle>` fires on
     parse.
   - **Variants:** `<div` then `<?tabindex=1 autofocus onfocus=…?>`, and `<!X style=… onmouseover=…>`.
   - **Fix, failing closed and simplest first:**
     - (a) a tag start with a real element name that has no `>` before its paragraph end is P0. That closes the
       class whatever follows; TeX like `z_{<t}` isn't affected, because `t}` isn't a tag start;
     - and/or (b) judge the bodies of comments, PIs, declarations and CDATA for `=`, on* and style.
     - Test the payload and its variants.
2. **LOW:** a lone `\r` is a CommonMark line ending. `_DESTINATION` allows only `\r?\n`, so
   `[a](\rjavascript:…)` and `[r]:\rjavascript:…` read as empty, well-formed targets. Use `(?:\r\n?|\n)`.
