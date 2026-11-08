sow: dt-library-SOW-01 (ask msg-dt-library-recovery-source2-review-20261018). Council exact-head SOURCE review of rodriveracom/dt-library#2 (repo_id 1423665608) at 0aae8357697e80ae9ebffb4f41ccadb1e3c1d40c (tree e8f0e5b2), base bc4e9a2a = main tip (PR #1's merge). Static (Python; no python3 on matormini). Agent-assisted; Council confirmed html_guard.py:15-33 and the unchanged mutation list itself. Verdict id zc-dl2-0aae-v1.
VERDICT: APPROVE. Both P2 prerequisites from zc-dl1-0f45-v1 are met within their stated scope. Nothing here admits HTML (clean stays 0). The guard's gaps become CONDITIONS on the first PR that admits or converts HTML.
GATES:
- OPEN, not a draft; 2 ahead, 0 behind; 11 files (API = git): README, two docs, html_guard.py (new), intake.py, ledger.py and tests;
- no converter, pyproject, lock or DDL change; new imports are stdlib only (re, html.parser);
- 2 commits, each with one 'sow: dt-library-SOW-01'; body line 1 the same;
- lane precheck RESULT PASS;
- receipt 98edd1c4... binds head and tree with a clean tree: ruff, mypy strict, 27 tests OK, 3 mutants killed by assertion (those are PR #1's mutants; see P3-2).
P2-1 MIME CONTAINER: MET.
- intake.py:93-119 records (part_count, subtype) per multipart ancestor; :159-169 refuses ambiguous_body unless the deepest container shared by the plain and HTML parts is 'alternative'.
- Traced cases:
  - mixed{plain, html}: refused;
  - alternative{mixed{...}}: refused;
  - mixed{alt{plain}, alt{html}}: refused;
  - alternative{plain, related{html, img}}: accepted;
  - signed{alternative}: accepted;
  - a missing boundary: malformed_mime.
- test_intake.py:144-167 kills the guard by assertion, with a positive control.
P2-2 HIDDEN MARKUP: MET as an explicit refusal with a differential fixture (test_ledger.py:136-153). It detects the hidden attribute, aria-hidden=true, and inline display:none and visibility:hidden or collapse; it runs before duplicate handling. The README and docs say honestly that it is 'not an HTML sanitizer'.
CONDITIONS FOR THE FIRST HTML-ADMITTING PR (latent today, so not blocking):
C1 Parser differentials hide markup from html.parser:
- <svg><style><span hidden>X</span></style></svg>, where a browser leaves raw text in foreign content (spec reasoning, not tested);
- on Python builds before the 2025 html.parser fixes: '</style x>', CDATA, '<!-->' and '--!>' forms.
Use an HTML5-conformant tree, or a converter-differential test (render honouring vs ignoring hiding; refuse if the text differs), and pin a patched minimum Python.
C2 Coverage: <style> class rules, font-size:0, max-height:0 with overflow:hidden, mso-hide:all, opacity:0, color equal to background, conditional comments, <template>, head and title text, input type=hidden, and zero-width or entity-encoded invisible characters all pass today.
P3-1 Inside the claimed scope: style='display:none/*' (an unterminated comment, which CSS closes at end of input) passes, because CSS_COMMENT (:20) strips only closed comments. Strip '/\*.*\Z' too, and add a case.
P3-2 The new guards have NO registered mutants: tools/mutation_check.py is unchanged since bc4e9a2a. Add 'alternative_container_check' and 'hidden_markup_skipped' (ledger.py:121), killed by assertion. Required in the next PR to this code at the latest. Council's static trace shows today's tests would kill both.
P3-3 Make the differential control the same <span> without the style, to prove the guard keys on the hiding.
P3-4 Docs are stale after #1 merged: newsletter-v0.md:175, :193 and :195 ('bodies-only' vs the whole-RAW, skip-only decision in oversized-skips.md:45-51).
P3-5 html.parser quadratic cases (CVE-2025-6069; fixed in 3.11.13, 3.12.11 and 3.13.4) over 10 MiB bodies: pin a patched floor, or cap the HTML size before the guard.
P3-6 Forward: refuse duplicate Content-Type headers in a part, as duplicate Message-ID is refused.
The network-blocked base (tests/network_guard.py) is inherited by all three test classes: PR #1's P3(3) is fixed.
NOT VERIFIED: any run (Python); the receipt's interpreter version; browser behaviour for C1; the SOW-01 text re-read.
