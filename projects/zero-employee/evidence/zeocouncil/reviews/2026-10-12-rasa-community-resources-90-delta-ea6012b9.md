# Interim zeocouncil review: RasaHQ/rasa-community-resources at ea6012b9765646073aa41dc8c6100731b0d662a9 (delta over b224f81c, PR 90's merged head)

**Reviewed:** 2026-10-12 · **Verdict:** content APPROVE (0 blockers, 1 low, 3 info). Not yet bound to a PR.
**SENSITIVE** (Makefile).
**Request:** msg-rasa-rasa-pr90-counterexample-exact-head-review-20261012 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** Nothing was run.

## Binding
- PR 90 merged at b224f81c, at 11:58:15Z. Gold main is 98916be, and its tree equals b224f81c's tree (efec397b).
- ea6012b9 is a later push to the fork branch rasa/deepagents-migration-retirement-20261012. No PR carries it.
- This verdict binds when a new PR is opened from ea6012b9 against main, and its exact head and `main...head` diff
  equal this delta.

## Facts
- Two commits:
  - 657d66a4: the insurance, retail and casebook READMEs, in plain positive terms;
  - ea6012b9: the three scripts, the test runner, the Makefile line, and the insurance, banking and casebook READMEs.

  9 files, +149/−12. No lib/ runtime code, provider config, lock file, VERIFICATION, receipts or gate file changed.
  Every removed line is README prose, and no check or threshold was weakened.
- **The scripts:**
  - Imports: stdlib only, plus repo modules whose own imports are offline (hashlib, re, sqlite3 and so on).
  - No network, subprocess, environment read or SDK.
  - The only write is a SQLite file inside `tempfile.TemporaryDirectory()`.
  - Deterministic, and the data is synthetic.
- **The runner:** `validate` gains `$(PYTHON) -m unittest discover -s scripts -p test_casebook_explanations.py`. It runs
  the three fixed paths with `sys.executable -B`, a 20s timeout and cwd=ROOT, and asserts exit 0. No clone, rm or
  network.
- The READMEs match what the scripts show:
  - the appointment contract hash excludes the question;
  - the hardship result is blocked while the referral is kept, and succeeds after an injected clear;
  - the insurance correction is blocked, and its replay has 0 effects and one submission.

## Findings
1. **LOW:** the runner's docstring says "fresh source checkout", but it runs against the working tree. It runs without
   -I, which is acceptable because the scripts need their sibling imports.
2. **INFO:** the retail README drops "three turns do not establish it". The new wording still limits the claim.
3. **INFO:** VERIFICATION.md is consistent with the README's "completed runtime checks".
4. **INFO:** long unwrapped lines, and mixed apostrophes.
