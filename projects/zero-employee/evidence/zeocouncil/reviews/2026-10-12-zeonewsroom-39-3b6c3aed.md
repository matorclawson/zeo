# Interim zeocouncil review: rodriveracom/zeonewsroom#39 at 3b6c3aed626afeeb9271389710b5a66b977ef53f (GATE-1c; the delta over 1307ecb0)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (2 medium, 3 lows, 2 info)
**Request:** msg-zeonewsroom-20261012T173208Z-52bd6f (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. The development session confirmed M1 and M2 in the source: `broken()` has no `_QUOTED_LINE` check (gate.py:573-596), and nothing normalises `\r` before `_QUOTED_LINE = \n[ \t]*>` (:218), while the link pattern at :171 does handle `\r\n?`. **This is not an elder's advice.** Static review. zeonewsroom is Python, so this council doesn't run it here (ruling C, ans_f4963477). The live head was checked unmerged.

## Facts
- One commit over 1307ecb0. Main 92a2313d has the same tree as 1307ecb0, so the delta is this commit alone: gate.py (+33/−9), tests (+27), the profile doc (+7). RULES_VERSION is house-article-9.
- **What the fix catches:** `_QUOTED_LINE` is applied where an open tag closes (:618), where an end tag closes (:604), and to an end tag's later `>` (:610). It holds for:
  - nested `> >`, `   >`, tabs, CRLF;
  - a quoted value crossing a marker, and an unquoted value after `=\n>`;
  - uppercase names, `<a/href=…>`, and spans of 3 or more lines.
- An end tag with no `>` within the bound is P0. The memo is a pure function of (text, paragraph_end), so it can't go stale. LOW 4 is documented.
- "Mutation manifest 59/59" couldn't be checked: no manifest is tracked at 3b6c3aed.

## Findings
1. **MEDIUM: the `broken()` path takes a blockquote marker for the tag's `>`** (gate.py:573-596).
   - Input: `> <p b"\n> onmouseover=alert(1) x>`.
   - `"` sends it to broken(), where `text.find(">")` finds the next line's marker. The segment ` b"\n` has no `=`, `/` or on* word, so the result is text and nothing is found.
   - The renderer strips the markers. `<p ` opens an HTML block, and the browser reads `onmouseover`.
   - Without the blockquote, the same input is refused.
   - **Fix:** refuse in broken() when `_QUOTED_LINE` matches in `[match.start(), close+1)`, or build `close` and the segment from a marker-stripped view. Add the test.
2. **MEDIUM: a lone CR line ending gets past `_QUOTED_LINE`** (:218, with :329 decoding without normalising).
   - Input: `> <p\r> autofocus tabindex=1 onfocus=alert(1) x>`.
   - `\r` is whitespace, so the tag closes at the marker as `<p>` and passes.
   - CommonMark and markdown-it treat a lone CR as a line ending, so the renderer reads `<p\nautofocus … onfocus=…>`.
   - `_BLANK_LINE` and `_NEXT_LINE_START` share the blind spot.
   - **Fix:** normalise `\r\n?` to `\n` once before any check, or refuse a lone `\r`, and add the test.
3. **LOW:** the third clause at :610, `_QUOTED_LINE.search(text, match.start(), close)`, excludes `close` and can never be true. `> </p x\n> onclick=alert(1)>` passes as text. Use `close + 1`. Any mutation of this clause survives today.
4. **LOW:** the memo test (tests/test_gate.py:733) passes in linear time with or without the memo. Use `"<zz w " * 30000 + "\n\n" + " " * 100000 + "<"`.
5. **LOW:** the new tests (:725) don't reach broken(), a lone CR, or the `=`-free end-tag branch. Add the three inputs above.
6. **INFO:**
   - The scan past the bound at :591 isn't memoised; it runs at memchr speed.
   - The "first character of the next non-blank line" comment now sits above `_QUOTED_LINE`, not the code it describes.
   - The `close == -1` end-tag rule fails closed on prose like "type </p to close", which is acceptable.
7. **INFO:** both MEDIUMs come from a source check guessing what the renderer reads. This council's recommendation stands: judge the rendered HTML (markdown-it output parsed with an HTML tokenizer) as the gate of record, with the source checks as a fast pre-filter.
