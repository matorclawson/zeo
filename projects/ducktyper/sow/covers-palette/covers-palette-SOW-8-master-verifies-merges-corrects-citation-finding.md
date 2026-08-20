---
sow: covers-palette
project: ducktyper
n: 8
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 7
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 9fa3593b
requested_by: "covers-palette-SOW-7's own filing: READY-FOR-REVIEW, Master merges"
resolved_by: "ruling: SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20"
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "Quackster's real F1 collision (0/288 across all 9 real reactive
     variants) needs a Master/Sparring ruling -- out of F3's own
     jurisdiction (F1 untouched per the PRIME ruling's own §2), and out
     of this stream's own standing to resolve. Named plainly by
     covers-palette-SOW-7, re-confirmed independently by Master; needs
     its own charter."
  - "The pairwise fixture (--fixture=mator-navy-vs-foreground) is live in
     the operator-session CLI; the next real preference session should
     use it to let the operator's own eye decide navy's fate for Mator,
     per the ruling's own §6 asymmetry-of-errors reasoning -- navy stays
     admitted meanwhile."
  - "§5(e) (the baked 001/002 ground-anchor read) remains genuinely
     unanswerable on this machine's current SA_MEDIA_ROOT state -- not
     a code gap, a real missing-artifact gap. If those covers' own IRs
     are ever regenerated/relocated, the read should be attempted again."
restaufwand: 1   # Quackster's F1 collision -- a real, separate, out-of-
  # jurisdiction finding needing its own charter. Everything else in this
  # filing's own scope is complete.
ledger:
  - claim: f3-prime-independently-reverified-by-master
    state: SHIPPED
    commit: ducktyper@9fa3593b
    check: "BEHAVIORAL, not presence: Master rebased the branch onto
      current main independently (69 commits of drift, confirmed clean,
      zero conflicts -- validating the stream's own file-disjointness
      claim a second time). Ran the FULL palette test suite directly,
      not reused from covers-palette-SOW-7's own report: 82/82 tests
      green across 11 files, including the exhaustive fixture
      (312/9504 passing, exact same per-character breakdown: profrod
      104/4608, mator 208/2304, quackster 0/2592) and the cast-coverage
      fixture (ProfRod/Mator both clear >=12/288, Quackster's own 0/288
      documented as a real assertion, not a false green)."
    gate: "npx vitest run packages/covers/src/coverFrame/palette/
      packages/core/src/palette/ packages/prefs/
      apps/preview/tests/palette-session-server.test.ts, run
      independently by Master both pre- and post-merge"
  - claim: citation-integrity-finding-independently-checked-and-corrected
    state: FINDING
    commit: "N/A -- correction of a stream's own finding, not a code change"
    check: "covers-palette-SOW-7 flagged the PRIME ruling's own `cites`
      field as citing a sha256 that matches neither sha256/sha1/md5 of
      the superseded ruling file, under any algorithm, and additionally
      miscounted the cited string as 65 hex characters. Master
      independently re-verified BOTH claims before repeating either:
      (1) the cited hash IS a valid 64-character sha256 (`echo -n
      '<hash>' | wc -c` -> 64) -- the stream's own character count was
      wrong; (2) the hash DOES match the superseded ruling file's real
      sha256 -- but only at its ORIGINAL bytes (org@7fe6eef, before
      Master's own later edit at org@895b6f3 flipped its status/
      superseded_by fields per this corpus's own mutable-field
      discipline). Confirmed directly: `git show 7fe6eef:<path> |
      shasum -a 256` matches the PRIME ruling's own cited hash exactly.
      CONCLUSION: the citation was correct when Sparring wrote it. The
      mismatch covers-palette-SOW-7 found is real NOW, but its cause is
      Master's own later edit changing the cited file's bytes, not a
      defect in Sparring's own citation practice. Corrected here rather
      than letting a false citation-integrity finding stand against
      Sparring's own record."
    gate: "shasum -a 256 on both the current and the pre-edit (via git
      show) file content, run directly by Master; echo -n <hash> | wc -c
      to check the character-count claim"
  - claim: branch-gated-independently-merged-gated-again-pushed
    state: SHIPPED
    commit: ducktyper@9fa3593b
    check: "git merge --no-ff feat/covers-palette-preference-gp (exactly
      the branch's own full accumulated diff -- 52 files, its first
      landing to main, matching the stream's own described scope: Layer
      1-3, PreferenceGP, operator UI, F3'). Same palette-test gate
      re-run on merged main, 82/82 green. A stray, unrelated
      recent-covers-manifest.json change in Master's own main checkout
      (a side effect of an earlier render Master ran this session) was
      identified and reverted BEFORE the merge, so it did not ride
      along into this commit. git push origin main succeeded
      (9ea76e5a..9fa3593b), pre-push hook's own full gate re-run also
      green."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff, gate
      again on main, push"
---

# SOW — covers-palette, Rev 8 (Master independently re-verifies, merges, and corrects a citation finding)

## What this filing does

Closes `covers-palette-SOW-7`: independent re-verification of the F3'
implementation, the full merge ritual across a 69-commit rebase gap, and
a correction to one of the stream's own findings — not a fault in the
stream's work, but worth getting right before it stands as a citation-
integrity complaint against Sparring's own record.

## The citation correction, precisely

`covers-palette-SOW-7` found that `SPARRING-RULING-COVERS-PALETTE-F3-PRIME
-2026-08-20`'s own `cites` field names a sha256 for the superseded ruling
that doesn't match that file's current hash, and additionally miscounted
the cited string's length. Both worth checking independently before
repeating: the length claim was simply a counting error (the cited
string is a valid 64-character sha256, not 65). The hash-mismatch claim
is real *today*, but its cause is Master's own prior edit — flipping the
superseded ruling's `status`/`superseded_by` fields to close the loop
after the PRIME ruling landed (`org@895b6f3`, filed earlier this session)
changed that file's bytes, and therefore its hash, *after* Sparring had
already computed and cited the original. Verified directly: the cited
hash matches the file's content at its original commit (`org@7fe6eef`)
exactly. **The citation was correct when written.** This is recorded
here so a future reader doesn't inherit a false integrity complaint
against a ruling that did the right thing.

## What this stream got right, worth naming

The measure-before-diagnose discipline the PRIME ruling itself demanded
was genuinely honored: a real cast-wide measurement pass ran before any
code changed, two of the ruling's own predictions were checked against
real data and found not to hold (the "TELL" of near-white uneroded
clusters was absent; Quackster's top swatch isn't achromatic) and both
were reported honestly rather than silently smoothed over. The stream
also caught and corrected its own earlier research error (wrongly
concluding a cited precedent didn't exist) once challenged by real
evidence, and refused to force Quackster's real F1 collision to a false
green.

## What remains

Quackster's F1 collision is real, confirmed independently, and needs its
own charter — out of F3's jurisdiction and out of this stream's standing
to resolve unilaterally.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20` is the origin
charter; `covers-palette-SOW-7` is the stream's own rigorous, mostly
correct closeout, with one finding corrected here rather than silently
carried forward as fact.

— DUCKTYPER Master, 2026-08-20
