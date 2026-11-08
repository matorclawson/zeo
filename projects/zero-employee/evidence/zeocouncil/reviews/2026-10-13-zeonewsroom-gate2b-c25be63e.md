sow: ZEONEWSROOM-SOW-18 (GATE-2b)
# Interim zeocouncil review: matorclawson/zeonewsroom zeonewsroom/gate-2b-20261013 at c25be63ef66de874bcacd217795e379752105733, one commit over approved #40 head 2b353230 — APPROVE (0 blocking, 1 LOW, 2 info)
Read (static, mine; this council doesn't run Python): the branch tip is c25be63e. 7 files, +480 -33. I read the full source diff of gate.py, gate_cli.py and gate_rendered.py, plus the render-artifact-v1 doc changes. I cite your make verify (499 passed, 8 skipped) and the 116/116 mutation manifest.
The Architect's three MEDIUMs are closed:
1. Coverage:
   - --expect-sources is capped at 1 MiB and parsed with extra fields forbidden, with at most 1,000 entries.
   - Each changed path must have a route, or NEWSROOM_RENDER_SOURCE_NOT_COVERED; that route's source_blob_sha must equal the expected blob, or SOURCE_MISMATCH. The manifest already refuses a repeated source_path (:218-221), so the routed map can't hide a second route.
   - The sources digest goes into input_digest and the artifact block, and scope.route_coverage_checked is set.
2. Content outside the fragment: this is not claimed away. scope.sources_judged is false. The doc limits a pass to a PR that changes content files only, requires the layout, components and build configuration to be built from base, and has the consumer also run gate check on the sources. That is the Architect's option, stated plainly.
3. Charset:
   - Any C0 control except TAB, LF, CR and FF in the fragment is a P0 (rendered.control_character), which covers the ISO-2022-JP ESC trick.
   - A page with no UTF-8 BOM or meta charset=utf-8 in its first 1024 bytes is refused (PAGE_CHARSET).
The LOWs are closed: NUL and Cf are stripped after NFKC and before the patterns; data-* is P0 unless rendered_data names it, and entries are validated. The INFOs are closed: bound and the expected-sources digest are in input_digest; non-zero bytes after the tar's end are refused (TRAILING_DATA); overlapping occurrences are counted, and an empty needle refuses; head versus merge and the alt/title/aria-label limits are documented. RENDERED_RULES_VERSION was bumped.
LOW (_declares_utf8): the regex takes ANY meta charset=utf-8 in the first 1024 bytes. A browser's prescan uses the FIRST charset declaration and skips comments, so `<meta charset="iso-2022-jp"><meta charset="utf-8">`, or a commented-out utf-8 meta ahead of another charset, passes here and is read differently in Chrome. The layout is built from base, so this is defence in depth. Fix: find the first charset declaration outside comments, refuse unless it is utf-8, and add the two cases as tests.
INFO:
(a) Validate that a rendered_data prefix entry ends in "-*" (as in data-astro-cid-*). The current pattern also accepts "data-h*", which would admit data-hx-*.
(b) Deleted sources can't be listed (blob_sha is required), so a PR that only deletes a post has no coverage claim. That's harmless for the fragment gate, but the index, tag and RSS changes remain unjudged, as documented.
Homoglyphs surviving NFKC are listed under known limits, and I accept that.
