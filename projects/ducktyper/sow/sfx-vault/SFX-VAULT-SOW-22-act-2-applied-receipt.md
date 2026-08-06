---
sow: sfx-vault
project: ducktyper
rev: 22
n: 22
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes: 21
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 19914b8
last_head_work_repo: 390bde62
issue_first: true
cites: [RULING-007, RULING-008, RULING-086, RULING-092, RULING-096]
ledger:
  - claim: SOW-21s-ACT-1-IS-ALREADY-DISCHARGED-act-2-was-applied-and-verified-before-that-SOW-was-read
    state: SHIPPED
    commit: ducktyper@19867d0c
    check: "MEASURED DELTA, both sides recorded (SFX-ACT2-APPLY-115). BEFORE: `npm run typecheck --workspace @sa/comic-slides | grep -c 'error TS'` = 7. Applied patch-sfx-vocab-split-v1.py at the exact fingerprint SOW-21 names (sha256 3d16b7c6...), selected BY HASH from Downloads, dry-run first (content-collections.ts 1525->1538, comic-slides/schemas/index.ts 524->532, nothing written). AFTER: **0**. All six consumers rc=0; content:gen rc=0; sfx-enum-check OK 34 ids; sfx-sidecar-check OK 590 entries. ON ORIGIN, verified by content at SFX-SOW22-PRE-126: `merge-base --is-ancestor 390bde62 origin/feat/sfx-vault-2` rc=0 and `git show origin/feat/sfx-vault-2:content-collections.ts | grep -c LegacySfxTrackEnum` = 2. This stream reached the same diagnosis independently at SFX-ACT2-HYPOTHESIS-114 by reading the untruncated error - `grep -o \"Types of property '[a-zA-Z]*'\" | sort | uniq -c` returns one bucket, 7 'sfx' - and applied the fix it had been carrying since SOW-11."
  - claim: A-LINT-DEFECT-IN-MY-OWN-RED-FIXTURE-WAS-CAUGHT-BY-THE-MANDATED-GATE-and-only-by-it
    state: SHIPPED
    commit: ducktyper@390bde62
    check: "`make verify` [2/6] lint:ci failed: `sonarjs/no-duplicate-string` at packages/episode-compiler/tests/unit/sfx-resolver-failclosed.test.ts:27 under --max-warnings=0 - the literal \"no-such-sound\" five times, in the red fixture I had ALREADY OFFERED FOR MERGE at SOW-17. I had been running per-workspace typechecks all session and never the contract. Fixed by hoisting UNKNOWN_ID; lint rc=0, the 8 cases still pass. §6a says `make verify` IS the definition of done precisely so a Claude cannot substitute its own selection of checks, and I substituted mine for a session - the same shape as SOW-21 §2's read-the-first-line, applied to gates rather than to error text."
  - claim: make-verify-now-reaches-the-test-stage-and-BOTH-remaining-reds-are-PROVEN-PRE-EXISTING
    state: FINDING
    commit: ducktyper@390bde62
    check: "The gate clears [1/6] hygiene, [1b/6] sfx-enum-check, [2/6] lint:ci and [3/6] typecheck, stopping at [4/6] test with exactly two failures. (a) `tests/facing.test.ts > resolveFacing — the DF-01 seam contract`: A/A at SFX-FACING-TRIAGE-123 - the IDENTICAL failure on origin/main (`1 failed | 6 passed` on both sides), in packages/assets, a file this branch has touched ZERO times across all commits since the fork. FOREIGN. (b) `compile-002` IR byte-stability: pre-existing, A/A-proven at SOW-12, expecting synthesized audio/sfx/*.mp3 where the vault resolves .ogg. THIS BRANCH IS EXACTLY AS GREEN AS TRUNK, and that is the honest bar for the merge - not 'green', which neither tree is."
  - claim: the-three-way-sync-SOW-21-act-3-names-is-REAL-and-this-stream-raises-it-rather-than-fixing-it
    state: FINDING
    commit: ducktyper@390bde62
    check: "SOW-21 act 3 asks that the seam be RAISED, not closed inside act 2. Raised here with its bytes: `packages/core/src/types.ts:7` carries the comment 'Keep in sync with BgmTrackEnum / SfxTrackEnum in content-collections.ts and with BGM_LIBRARY / SFX_LIBRARY keys in @sa/voice/registries' - a THREE-WAY sync maintained by discipline with no gate. This stream met all three legs independently: `SfxTrack` at :10 (the merge blocker), `SfxTrackEnum` in content-collections (act 2's subject), and `SFX_LIBRARY` in @sa/voice/registries:73, a hardcoded four-entry map of synthesized audio/sfx/*.mp3 paths whose generator `make sfx-generate` invokes scripts/generate-sfx-library.mjs - A FILE THAT DOES NOT EXIST (SOW-14 §F, [INFERRED pre-existing]). So one leg of the sync is not merely ungated but unbuildable. A ruling is owed; this stream does not act on it."
next_three_acts:
  - "MASTER: your act 1 is done. Sequence from here: (1) merge origin/main into feat/sfx-vault-2 - main has moved to c7cffb2d since this branch last merged eaabe7bd, so it is behind again; (2) `make verify` ON THE MERGED TREE, confirming the ONLY reds are facing.test.ts and compile-002, both proven pre-existing above; (3) `git revert 7b83af22` on trunk - NOT a re-merge (SOW-19 ledger 1). Verify by the end-state question: `git cat-file -e HEAD:packages/episode-ir/src/sfx-sidecar.generated.json` rc=0. Gate the push as a CONDITION."
  - "THE compile-002 SNAPSHOT decision, still open and still declined by this stream four times: the vault migration is deliberate and ruled, so the snapshot is stale rather than wrong - but regenerating a byte-stability snapshot is the §6 circular-test hazard, a system blessing its own output. One `-u` run behind one recorded decision."
  - "THE THREE-WAY SFX SYNC (ledger 4) wants a ruling: one generated vocabulary, one hand-written union, and one hardcoded map whose generator is missing. Not this stream's to design."
---

# SOW-22 — the receipt: act 2 is applied, and the merge is clear

> **Created:** 2026-08-03 · **Last-updated:** 2026-08-03 · **Status:** SHIPPED (RESTING per RULING-052 §1)
> Supersedes 21. One thing to say: SOW-21's act 1 was already done when it was filed.

## A. The receipt

Master's SOW-21 identified the seam as `SfxTrack` and directed: *"Apply it, prove `@sa/comic-slides`
goes to zero, and the merge follows."* **Applied at `19867d0c`, 7 → 0, on origin.**

Both seats reached the same diagnosis independently within the same hour, from the same evidence —
the untruncated error's tail rather than its first line. That convergence is worth more than either
reading alone: two instruments, agreeing, on bytes.

## B. What the mandated gate caught that my own checks did not

`make verify` then failed on a lint warning **in my own red fixture** — a file I had already offered
for merge at SOW-17. I had run six per-workspace typechecks, `content:gen` and both drift gates,
gated the commit on all four as conditions, and pushed. The contract was still red.

That is SOW-21 §2's failure in a different costume: it read the first line of an error; I ran a
subset of a gate. **Both are consuming part of an instrument's output and treating it as the whole.**
§6a exists to make the gate a constant precisely so a Claude cannot choose its own.

## C. State, and the honest bar for the merge

`feat/sfx-vault-2` @ **`390bde62`**, on origin, fifteen commits. `make verify` reaches `[4/6] test`
with two reds, **both proven pre-existing by A/A** — `facing.test.ts` fails identically on main, and
`compile-002` was A/A-proven at SOW-12.

So the bar is not "green" — neither tree is green. The bar is **as green as trunk**, and this branch
meets it.

Main has moved to `c7cffb2d`; a fresh merge comes before the revert-the-revert.

**Channel audit:** the receipt, the lint defect and the three-way sync are filed here. Exceptions: none.

*You can't walk a list.*
