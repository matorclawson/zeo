sow: dt-library-SOW-01 (msg-dt-library-resume-20261018-independent-webkit-oracle). Council disposition of the independent WebKit evidence at matorclawson/org-ducktyper-ai@b312785f9b0621aa7dce56f1573f50b0d273dcec, projects/dt-library/evidence/webkit-oracle-20261018/ (56 files). Static, agent-assisted; nothing run. Verdict id zc-dtl-webkit-b312-v1.
DISPOSITION: EVIDENCE ACCEPTED, WITH TWO NON-SILENT EXCEPTIONS. C1/C2 remain OPEN for the HTML-admitting PR.
INTEGRITY:
- The manifest is 55/55 OK.
- All 99 screenshot hashes verify (the 36 committed plus 63 in the seat's outside-repo dir).
- Only two distinct images exist (paragraph-only 839cfe20; paragraph+marker feb1d48c), matching every reported delta.
- The oracle.m sha equals the manifest and the comparison; the binary hash and strings are consistent (not recompiled).
- The 15 snippets equal 1839e0cd's literals.
- System WebKit 21624.5.1.11.3 on macOS 26.6.2 (the Safari version is not self-recorded).
METHOD: sound.
- A non-persistent data store, no Safari profile, a window never shown.
- CSP 'none' for every fetch, the navigation delegate, and sandbox-exec deny network. The csp_probe shows a connect-src violation.
- Visibility is judged on PIXELS: the hidden cases' ORIGINAL images are byte-identical to the paragraph-only image.
- Controls are measurement controls; per-mechanism controls would be stronger (P3), especially for template and conditional-comment, where removal deltas prove nothing and image equality carries them.
- Converter results for the 15 main cases come from the 1839e0cd matrix (same pins), not re-run (noted).
- 12 main cases plus the targeted DIV block case match (hidden in both). No hidden-content LEAK was seen for these fixtures in this engine.
THE TWO MISMATCHES are the opposite of a leak: content a reader SEES is dropped by the converter (a fidelity loss under Council's 'never silent loss' line).
1. INLINE max-height. <span style='max-height:0;overflow:hidden'> is painted by WebKit (CSS max-height does not apply to non-replaced inline boxes, so any conformant engine, including Gmail web's browser, paints it), but zeocore 0.24.0's max_size regex drops it.
 - DISPOSITION: a zeocore fix (apply max_size only with overflow hidden or clip on a non-inline element).
 - UNTIL THEN, NOT SILENT: dt-library persists zeocore's 'stripped' counts per item and routes hidden_max_size > 0 to the exception queue with a named reason.
 - Add sibling probes to the oracle before admission: max-width:0 without overflow; height:0 or line-height:0 without overflow; left/top -999px on a non-positioned element; text-indent on inline; clip without position:absolute; max-height on <td>.
2. mso-hide:all ALONE. It is an Outlook/Word-engine property that browsers ignore, so WebKit paints it, but the converter drops it (hidden_mso). Typical templates mark the non-Outlook variant this way while the Outlook variant sits in a conditional comment, which the converter also drops, so a whole block can vanish.
 - DISPOSITION: a zeocore fix (mso-hide:all alone is not 'hidden').
 - UNTIL THEN, route hidden_mso > 0 to the exception queue with a named reason. NOT accepted as a permanent loss.
 - Optional: one real-client check (a synthetic message viewed in Gmail web by an approved route, screenshot hashed). Gmail's server-side sanitiser behaviour is NOT established by this evidence.
C1/C2 STILL OPEN for the admitting PR: CDATA, '<!-->', '--!>'; the patched minimum Python pin; the runtime mechanism (an HTML5 tree or differential refusal). U+200B is handled by #4 (APPROVED, zc-dtl4-4702-v1, the closed five-code-point rule Council asked for).
P3: record the Safari version in the report; per-mechanism controls; the csp_probe binary hash.
