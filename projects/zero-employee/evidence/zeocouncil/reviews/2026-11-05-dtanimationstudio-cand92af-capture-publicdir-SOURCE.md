# dt-animationstudio candidate 92afc467 (local, unpublished): comic capture public dir follows the renderer (written 03:58Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-27 (draft)
Ask: msg-zeo-ledger-zl-relay-dt92af-capture-source-council-20261105 (finite source opinion; whole code and records reads after the
terminal PASS and the PR).
Candidate 92afc467, tree 5d4e1eef, base 2739c03e (= main). Diff copy work/dt92af/candidate.diff (sha 2d9bdd54), SOURCE.json 46c0cad4.
- comicMediaPlan.ts: defaultComicMediaPaths.publicDir becomes a getter returning renderPublicDir(REPO_ROOT), the same function the
  renderer capture uses.
  - With an output root, that is <output>/.ducktyper/public/<sha256(realpath repo)>.
  - Otherwise it is packages/assets/public via assertOutputPathAllowed.
  - Before this change, the plan read fonts from packages/assets/public while capture used the output-owned dir; that was the bug.
- Snapshot: loadComicMediaSelection does fixedPaths = {...paths} (the spread evaluates the getter once), and the ComicMediaSelection
  constructor spreads again. this.#paths.publicDir, read later in plan (line 513), is therefore a frozen string, so a later
  SA_OUTPUT_ROOT change cannot move the selection.
- Dependency: @sa/render-cli is already a dependency of @sa/image. No new module.
- Explicit-override paths, pins and missing/tampered refusals are unchanged; only the default changed.
- Tests: it.each valid/missing/tampered against the output-owned dir, with a later env change; FONT_URL constant.
  Regression r1: baseline exit 1 (valid and tampered fail, 2 of 17); candidate exit 0 (17/17).
Notes (non-blocking):
- N1. "missing" passes on the baseline too (the old dir also lacks the file), so it does not discriminate; valid and tampered do.
- N2. The tests pass an evaluated publicDir string, not the getter-bearing defaultComicMediaPaths object. The production default
  argument path is covered by the spread reasoning above, not by a test.
- N3. renderPublicDir can now throw at selection time (assertOutputPathAllowed, realpathSync). This fails closed, the same as capture.
Disposition: FINITE SOURCE AGREE. Whole code and records reads follow after the full ENG PASS and publication.
- 04:00Z: zeoreviewer FINITE SOURCE+CONTROL AGREE, findings [] (record e0032c04). Both readers agree.
- 04:03Z: candidate.diff was refreshed to 4840 B / 86d4824a. It differs from my snapshot (4838 B, 2d9bdd54, now kept as candidate-trimmed-historical.diff) only by the restored trailing blank context line. No source change; my agreement stands.
