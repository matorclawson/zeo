# Interim zeocouncil review: rodriveracom/zeonewsroom#37 at b59f16cdb8bb3fa94cc63134db2df27a57d4b570 (delta over 77f554ec)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 high, 3 mediums, 2 lows) · **SENSITIVE** (the PR; this
delta leaves pyproject and uv.lock unchanged)
**Request:** ans_c2e12fe49e2450cc (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session confirmed the HIGH (gate.py `_Piece.add` and :666) and the tag skip
(`_check_tag`). **This is not an elder's advice.** Nothing was run. The live head was checked unmerged before sending.
**Stance, as committed in the 77f554ec review:** (a) to (d) are structurally in, so regex-level variants are LOW. A
MEDIUM is reserved for a whole class of input the gate skips that a renderer would make active.

## Facts
- One commit: gate.py and test_gate.py only.
- **(a) is in:** one bounded `_DESTINATION`. Unterminated, over the bound, or a quote or `<` after normalisation gives
  P0.
- **(b) is in:** backslash unescape, then html.unescape, then the invisibles, in that order.
- **(c) is in:**
  - The allowlist matches the claim, and dangerous tags are P0.
  - An unknown tag with attributes is P0; a bare unknown tag is P1. on* and style are P0.
  - href and src go through the scheme allowlist. Attribute names are lowercased, and duplicates are each judged.
  - `<a/href>` fails closed.
- **(d) is in:** every `]:` is scanned except `[^` footnotes, and links inside footnote content are still scanned.
- `scope.renderer_sanitizer` is false.

## Findings
1. **HIGH:** the finding cap fails open (`_Piece.add`; the verdict at :666 reads only `piece.findings`).
   - After 500 findings, every later finding, P0 included, goes only to `overflow`.
   - 500 http links (P1) ahead of a `javascript:` link make the piece pass.
   - The cap test uses P1 only and never asserts the verdict.
   - **Fix:** always record P0 (cap only P1 and P2), or set a separate blocking flag before the cap. Test 500 P1 then
     one P0, expecting fail.
2. **MEDIUM:** the next-`<`-before-`>` rule skips whole tags (`_check_tag`).
   - CommonMark and HTML allow `<` inside a quoted attribute value. `<a href="javascript:x" title="<">` is therefore
     an active link the gate never judges, along with its name, every attribute and every link. That defeats (c).
   - **Fix:** tokenise tags with quote awareness, and make an unclosed or ambiguous tag start P0, not text.
3. **MEDIUM:** fence blanking is looser than CommonMark (`_FENCE`: `^[ \t]*`, so any indent).
   - A backtick run indented 4 or more spaces as paragraph continuation, or a backtick fence whose info string
     contains a backtick, opens a "fence" for the gate.
   - Everything from there to the closing fence, or to the end of the document, is blanked while the renderer treats
     it as live Markdown and HTML.
   - **Fix:** allow 0 to 3 spaces only, handle containers or fail closed, and reject backtick info strings that
     contain a backtick.
4. **MEDIUM:** `$$` math is blanked unconditionally (`_DISPLAY_MATH`). Nothing declares that a site uses
   remark-math. Without it, `$$…$$` is live Markdown and HTML, and up to 20,000 characters escape judgement. Make math
   blanking conditional on a profile declaration (default off), or blank only the math text while still judging tags
   and destinations inside it.
5. **LOW:** code spans ignore backslash-escaped backticks. This is regex-level and bounded to one line.
6. **LOW:** an escaped `\[^` in a reference label makes the gate skip a real definition. Regex-level.
