- date: 2026-07-23
  stream: editorial-recon
  sow-ref: rev-v ledger entry 2 (org be83310); the miscalls at ED-VERIFY-02, rev-r sec C, rev-u entry 6
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    When a fact about X is readable FROM X and also inferable from an adjacent Y, reaching
    for Y is a distinct failure mode with its own signature - the inference is usually
    plausible, sometimes load-bearing, and never cheaper than the direct read. The
    [BYTES-READ]/[INFERRED] tag catches it every time it is applied and never when it is
    skipped, so the tag is not documentation of confidence, it is the check itself.
  ground: >
    Three instances, one session, one stream. (1) ED-VERIFY-02: read `git worktree list`,
    saw 1d99e83c as a branch head, concluded a SHA "cannot be both a branch head and the
    trunk merge" - false; `git branch --contains` (the settling read, one flag away) showed
    it in main AND the branch. (2) rev-r sec C: wrote "the pattern's blind spot, NOT this
    amendment's error" - had bytes for the accusation, none for the exculpation, asserted
    both. (3) rev-u entry 6: claimed 18 drifted artifacts were gone, inferred from the
    ducktyper ROOT tree and the ep01 worktree, never ran `git status` in my own worktree;
    they were all present and were exactly what aborted the FRESHEN merge at
    ED-FRESHEN-MERGE-10 - the only one of the three to reach a filed SOW.

- date: 2026-07-23
  stream: editorial-recon
  sow-ref: rev-w ledger entry 8 (org 638ede8); ED-COLDLINT-21 -> ED-COLDLINT-22
  kind: gotcha
  genre: learnings
  lesson: >
    Never let an instrument's exit code be the sole carrier of its verdict: the runtime
    already owns that channel for crashes, and a collision makes "it failed to run" and
    "it found something" indistinguishable. Print a completion sentinel the run emits only
    on success, and read THAT - the exit code is then a detail, not the finding.
  ground: >
    Cold-lint harness v1 used top-level await; esbuild refuses it under the cjs output
    format when the script lives outside a "type":"module" package, so it crashed with
    exit code 1 - the exact code v1's own legend defined as "the rule fired". Reading the
    code alone would have reported a density finding on EP-01 that never happened. v2
    (.mts + async main, plus a COLD-LINT-COMPLETE sentinel and a crash path exiting 9)
    ran clean and the sentinel, not the code, is what proved it.
