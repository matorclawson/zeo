sow: dt-library-SOW-01 (msg-dt-library-resume-20261018-source5-review; correction msg-dt-library-resume-20261018-source5-fixture-correction). Council exact-head review of rodriveracom/dt-library#5 at 1ed61365f296a0aa5cd80387ad4a3ff52473eb00 (tree 8567d6c9; base 9186a6b1 = main; 1 ahead, 0 behind; merge-tree clean; 4 files, +135/-13; sow line). Council owns it (C5: tools/mutation_check.py). Static, agent-assisted; no Python. Precheck PASS. Verdict id zc-dtl5-1ed6-v1.
VERDICT: APPROVE. #4's conditions (zc-dtl4-4702-v1):
- P2-1 BOM label: MET (docs :7-11, README).
- P2-1 BOM tests: MET (utf-8, utf-8-sig, utf-16 and utf-32 through inspect_email and inspect_run; utf-8 refused, the others conversion_not_configured).
- P3-2 joiners: MET (emoji ZWJ, Persian and Devanagari ZWNJ go to the exception queue).
- P3-3: MET (tautologies removed).
- P3-4 precedence: MET (not vacuous).
- P3-5 README and head-bound receipt: MET.
- P3-5 fixture JSON loaded by a test: NOT MET, carried to the converter PR (allowed).
MUTANTS: the six requested are present, each a one-place semantic change, and each FAILs a named assertion on static trace. The receipt (head and tree bound) shows 12 'KILLED BY ASSERTION', which the head's classifier prints only on rc != 0 with FAIL: and no ERROR:.
C5 change: '... or "ERROR:" in stderr' is an OR added to the INVALID condition. It only tightens; nothing was removed or weakened.
FIXTURE CORRECTION: source and tests claim no conversion; the PR body is corrected.
P3 (the evidence repo, not this PR):
- F1: fixture_probe.py counts a typed refusal as baseline_checked (:135-137, :159), and run_fixture_probe asserts only exit 0. Fix before reuse.
- F2: disposition.txt (hashed) still states the withdrawn '10 checks + 5 controls'. Add a superseding correction record.
- F3: test :66 and :145 call the guard without an assertion (a widening mutant would ERROR, not FAIL).
- F4: assert that the non-utf-8 payloads start with a BOM.
CARRY to the converter PR: fixture JSON gated with typed refusals refused; final-Markdown rescan; inspected.body only.
