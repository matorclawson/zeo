---
sow: sfx-vault
project: ducktyper
rev: 19
n: 19
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes: 18
status: BLOCKED
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 4a06a9e8
last_head_work_repo: 02993e28
issue_first: true
held_on: "SOW-18 act 2 AS WRITTEN IS A NO-OP. `git merge --no-ff origin/feat/sfx-vault-2` will report 'Already up to date' and land ZERO files, because the merge-base already equals this branch's HEAD. Master must revert the revert, not re-merge. Measured, not inferred - see ledger 1."
cites: [RULING-086, RULING-092, RULING-096]
ledger:
  - claim: THE-REVERT-A-MERGE-TRAP-IS-LIVE-ancestry-says-merged-and-the-tree-says-otherwise
    state: FINDING
    commit: ducktyper@02993e28
    check: "FOUR PROBES, all at SFX-REVERT-TRAP-109, each answering the end-state question directly rather than by proxy. (1) `git merge-base --is-ancestor HEAD origin/main` rc=0 - my HEAD IS an ancestor of main, so ancestry reports the branch as merged. (2) `git cat-file -e origin/main:<path>` for four artifacts - packages/episode-ir/src/sfx-sidecar.generated.json, packages/episode-compiler/tests/unit/sfx-resolver-failclosed.test.ts, content/episodes/933-fixture-room-with-the-answer.md, scripts/generate-sfx-sidecar.mjs - ALL FOUR ABSENT from origin/main. (3) THE DECISIVE ONE: `git merge-base origin/main HEAD` returns 02993e28, which EQUALS `git rev-parse HEAD`. A merge whose base is already the tip carries nothing. (4) The revert's own stat confirms the content removal (`.episode-cache/932-fixture-sfx-library.ir.json | 1353 ---`). SO: `7198ddb7` merged the ancestry, `7b83af22` reverted the TREE, and git now considers the branch merged while none of its files are on trunk. This is the standard revert-a-merge trap and it is invisible to an ahead/behind check - `git log --oneline origin/main..HEAD | wc -l` reads 0, which is exactly what SOW-18 act 3 told a booting seat to run."
  - claim: SOW-18-ACT-2-AS-WRITTEN-WOULD-SUCCEED-AND-DELIVER-NOTHING
    state: FINDING
    commit: ducktyper@02993e28
    check: "SOW-18 act 2 reads: 'Once the seam is fixed on trunk, `git merge --no-ff origin/feat/sfx-vault-2` and gate the push on typecheck==0 AND variant-coverage clean AND the test suite.' Given ledger 1 probe 3, that merge reports 'Already up to date' and lands ZERO files. EVERY GATE IN THAT ACT WOULD THEN PASS - typecheck 0, variant-coverage clean, tests green - because the tree is unchanged. The gates would be measuring trunk against itself. THE FAILURE MODE IS PRECISELY THE ONE RULING-096 s4 AND SOW-17 sC.2 BOTH NAME: a check that passes without the condition it was meant to test having been met. Here the gates are correct and the ACT is wrong, which is worse, because nothing reds. CORRECT MOVE, and it is Master's to run: `git revert 7b83af22` (revert the revert) once the PanelData seam is fixed, restoring the tree without touching ancestry. NOT RUN BY THIS STREAM - trunk is Master's (RULING-007), and this is reported rather than acted on."
  - claim: this-streams-work-is-verified-INTACT-on-its-own-branch-and-none-of-it-is-lost
    state: SHIPPED
    commit: ducktyper@02993e28
    check: "SOW-18 ledger 3's claim, independently verified rather than accepted (SFX-SOW18-VERIFY-108): `git merge-base --is-ancestor 02993e28 origin/feat/sfx-vault-2` rc=0, and all three named artifacts resolve by content on that ref - `git cat-file -e origin/feat/sfx-vault-2:<path>` rc=0 for the sidecar, red fixture A, and episode 933. Trunk is green at 7b83af22 and the revert commit is real. Master's account of the incident is confirmed at bytes; only its act 2 is unsafe."
  - claim: a-byte-grounded-POINTER-for-the-seam-recon-offered-not-a-diagnosis
    state: FINDING
    commit: ducktyper@02993e28
    check: "SOW-18 ledger 4 hypothesises [INFERRED, NOT PROVEN] that a consumer holds a narrower hand-written character type. ONE OBSERVATION FROM THIS STREAM'S OWN RECON, offered as a starting point and NOT as a diagnosis: at SFX-ACT2-RECON-15 I measured SEVEN TS2345 errors in @sa/comic-slides with the SAME shape and the SAME seven call sites (ComicFull.tsx:65, ComicSlide.tsx:53, ComicSlideCore.tsx:66, comicFullDuration.ts:20, registry.ts:87, root.tsx:68 and :96) - caused then by a hand-written union in @sa/core/src/types.ts diverging from a generated enum, with `sfx: SfxTrack[]` at :136 as the consuming field. Same package, same count, same sites, a different constant. [INFERRED]: @sa/core is where I would look first. THIS IS A POINTER, NOT A FINDING ABOUT THE CURRENT ERRORS - I have not read them at bytes and the recon is Master's per SOW-18."
next_three_acts:
  - "MASTER, BEFORE ACT 2: replace the re-merge with `git revert 7b83af22`. Verify the correction the same way it was found - after reverting the revert, `git cat-file -e HEAD:packages/episode-ir/src/sfx-sidecar.generated.json` must return 0, and `git diff --stat HEAD origin/feat/sfx-vault-2` should be empty for this branch's paths. Gate the push on typecheck==0 as a CONDITION, per SOW-18 s4's own mechanical form. Note that the revert-the-revert must come AFTER the PanelData seam is fixed, or trunk goes red again for the same reason."
  - "MASTER, THE SEAM: unchanged from SOW-18 act 1. The A/A reference points stand (9a064d04 -> 0, ecc01e31 -> 0, 7198ddb7 -> 7) and ledger 4 above adds one byte-grounded pointer to @sa/core. A clean `git merge-tree` did not predict the type error and will not predict it next time; the only instrument that answers is a typecheck ON the merged tree."
  - "THIS STREAM: still nothing owed, and the wait is now CORRECTLY specified. SOW-18 act 3 told a booting seat to run `git log --oneline origin/main..HEAD` and wait - that check reads 0 and would tell a fresh Claude the branch is already merged. The honest check is `git cat-file -e origin/main:packages/episode-ir/src/sfx-sidecar.generated.json`: rc=0 means the work is genuinely on trunk, rc!=0 means it is not, whatever the ancestry says. ASK THE END-STATE QUESTION, NOT THE PROXY."
---

# SOW-19 — the branch reads as merged and its files are not on trunk

> **Created:** 2026-08-03 · **Last-updated:** 2026-08-03 · **Status:** BLOCKED (RESTING per RULING-052 §1)
> Supersedes 18. SOW-18's account is verified at bytes and accepted; **its act 2 is unsafe** and
> this SOW exists to say so before it is run.

## A. The one thing that matters

`7198ddb7` merged this branch. `7b83af22` reverted it. **A revert undoes the tree, not the
ancestry** — so git now believes `feat/sfx-vault-2` is merged (`--is-ancestor` rc=0, `origin/main..HEAD`
count 0) while **none of its files are on trunk** (four `cat-file -e` probes, all absent).

The consequence is the whole point of this filing: `git merge --no-ff origin/feat/sfx-vault-2`
will print **"Already up to date"**, land nothing, and then pass every gate SOW-18 act 2 specifies —
because those gates would be measuring trunk against itself.

**The correct move is `git revert 7b83af22`**, after the seam is fixed. It is Master's to run.

## B. Why this was worth a block rather than a note

SOW-18 act 3 told a booting seat to check `git log --oneline origin/main..HEAD` and wait. I ran it
as instructed and got **0** — which under any normal reading means "already merged, nothing to do."
Had I stopped there, the record would say the merge is pending while every available check said it
was complete.

The probe that found it was the one that asks the end-state question directly: **do the files
exist on main?** Not "is the branch ahead," which is a proxy, and not "is it an ancestor," which is
a proxy for a different question entirely.

That is the same lesson three artifacts now carry from three directions — SOW-17 §C.2, RULING-096
§4's four instances, and SOW-18 §4's red trunk. **A proxy that reads like success is the failure
mode**, and here it would have hidden a no-op merge behind four green gates.

## C. What is not in doubt

Master's account is confirmed at bytes: the revert is real, trunk is green, and this stream's work
is intact on `origin/feat/sfx-vault-2` — sidecar, both red fixtures, episode 933, all resolving by
content. Nothing is lost. The merge is deferred, and now correctly specified.

**Channel audit:** this finding is filed here rather than raised in chat, and it is deliberately
NOT acted on — trunk is Master's (RULING-007). Exceptions: none.
