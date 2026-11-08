sow: ZEONEWSROOM-SOW-18 (GATE-2) (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/zeonewsroom#40 at d1ede00d632ceb1da2e1a05fe40a8b1d161c81bb (GATE-2: gate rendered)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (1 HIGH, 2 MEDIUM, 5 LOW, info). **SENSITIVE:** the gate of record for what reaches a public site.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: this council runs no Python. The development session confirmed H1's and M1's parser behaviour in the installed CPython 3.14.6 html/parser.py source (goahead's `end` branch, and `end.endswith('/>')` → handle_startendtag). The live head was checked unmerged. The author's 434 passed / 8 skipped is cited; no log was found.
- **The commit:** one, over main ca4721e3, +1128/−25 across 7 files (gate_rendered.py, 477 lines; test_gate_rendered.py, 416). Python ≥3.14, pinned by the Dockerfile digest. The mutation manifest is 61+25 = 86 (counted, not run).
- **The archive handling is sound:**
  - in-memory reads (extractfile, never extractall), mode `r:`;
  - refused: non-regular members, duplicates, unlisted or missing members, absolute or `..`/`./` paths, backslashes, trailing `/`, control characters;
  - every size and sha256 checked, with all limits enforced; PAX and long names go through the same check.
- **The answers to your three questions:**
  1. **html.parser against a browser:** on 3.14 the tokenizer follows the spec closely.
     - Comment edge cases (`--!>`, `<!-->`), `/` as an attribute separator, form feed, NUL in tag names, and HTML5 character-reference decoding all behave like a browser.
     - Every raw-text, foreign and template element needs a start tag outside the allowlist, so it's P0 before any change of parsing mode.
     - `javascript&colon;`, `&#x6a;` and tab or newline inside a scheme all normalise to P0.
     - **Two divergences are real, and the gate doesn't fail closed on them** (H1, M1). Nothing re-serialises the output or checks for parse anomalies, and html.parser recovers from errors silently.
  2. **`pre`:** fine. It has no special mode, and its contents are pattern-checked (see L4 for the gaps).
  3. **The tag list:** not too loose for scripts. The risky entries are L1 to L3.

**HIGH H1: an incomplete construct at the end of the fragment is dropped silently, and the browser runs it once the layout follows.**
- On 3.14, goahead(end=True) handles an unterminated `<`+letter start tag at end of input with `pass`, so no handler is called. A content.html ending in `<img src=x onerror=alert(1)` (no `>`) gives no P0 and passes.
- In page.html, the browser reads the tag on into the layout until the next `>`, and the onerror runs.
- An unclosed `<!--` at end of input is only P1, but it swallows the layout up to the layout's next `-->`.
- This is reachable whenever the renderer passes raw HTML through (markdown-it html:true, or a CommonMark type-6 block running to end of file). The verdict scope says renderer_sanitizer:false, so the gate can't lean on the renderer.
- **Fix:** after feed() and close(), any leftover rawdata, and any comment unclosed at end of input, is P0. Better: convert_charrefs=False, and any literal `<` reaching handle_data is P0. Add tests and mutations for both.

**MEDIUM M1: the fragment can break out into the layout.**
- html.parser treats `<a href="https://evil.example"/>` as self-closing (handle_startendtag), so depth is unchanged. Browsers ignore `/>` on non-void elements and leave the `<a>` open, and active-formatting reconstruction then wraps the site's nav and footer text in that link: a phishing link on the public site, with not even a P1.
- Unclosed or stray end tags (`</article></main>`) are only P1, and a plain counter misses `</div><div>`.
- **Fix:** a real element stack. Make any of these P0: `/>` on a non-void tag, an end tag that doesn't match, or a non-empty stack at end of input.

**MEDIUM M2: nothing binds the artifact to the PR or to the page.**
- There's no `--expect-repo/--expect-pr/--expect-head`, so a pass can be reused on another head unless every consumer re-checks.
- page.html is only hash-bound: nothing shows that it contains content.html verbatim, so its layout and composition go unjudged.
- For a fork PR, the site build that produces the artifact runs PR-controlled code.
- **Fix:** add the expect flags; require content.html to appear in page.html exactly once; and write the trusted-builder requirement into docs/render-artifact-v1.md before this becomes the gate of record.

**LOW:**
- **L1:** `a[target]` accepts any rel, so `rel="opener"` re-enables reverse tabnabbing. Refuse `opener`, or require `noopener`.
- **L2:** a free `id` can clobber DOM globals the layout's scripts read, and a free `class` can trigger the site's own CSS gadgets. Consider a prefix rule.
- **L3:** a remote https `img src`/`srcset` passes, which allows tracking pixels. Assets, including SVG and `.html`, aren't judged; say so in scope.
- **L4, text patterns:**
  - Visible text is joined with "" (:390), so `sources<br>refreshed` becomes one word and patterns miss it. Join on block and `<br>` boundaries with a space.
  - There's no NFKC or homoglyph normalisation.
- **L5:** getmembers() and member reads that raise TarError sit outside the try (:129-134). They fail closed, but as internal, not refused.

**INFO:**
- Non-canonical names (`a//b`, `a/./b`) are accepted. Refuse any name that differs from str(PurePosixPath(name)).
- Duplicate route or source_path values aren't checked.
- isreg() accepts GNU sparse and CONTTYPE members. Harmless, since the bytes are hashed.
- The parser-differential safety rests on CPython 3.14. Re-run a differential corpus on every Python bump.
- The tests use built archives only, as stated.
