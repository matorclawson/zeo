---
sow: asset-additions
project: ducktyper
rev: g
n: 7
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes: 6
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/worktrees/assets
branch: feat/asset-additions
last_host: ENG-UK-0006
last_head_sow_repo: 9f3c95a
last_head_work_repo: 1d17af62
issue_first: true
cites: [RULING-082, RULING-086, RULING-090, RULING-091, RULING-092, RULING-093, RULING-094]
ledger:
  - claim: THE-C2PA-STRIP-IS-NOW-A-MAKE-TARGET-a-required-script-that-had-none
    state: SHIPPED
    commit: ducktyper@6926a9db
    check: "`scripts/strip-c2pa.mjs` existed and was wired to NOTHING - the only `strip` in the Makefile was an unrelated `$(strip)` function, which is why it was easy to forget and why twelve new sprites arrived carrying `<c2pa:manifest>` namespaced XML that SVGR cannot parse. Now `make strip-c2pa`. BEHAVIOUR, not presence: `grep -rlE '<[a-z][a-z0-9]*:' packages/assets/src/assets --include='*.svg'` -> 12 BEFORE, 0 AFTER; the run reported '12 files touched, 96 already clean'; and the three sampled SVGs keep an intact `<svg xmlns=...>` root, so the regex ate metadata and not content (sizes moved 2775KB -> 2753KB, consistent with metadata only)."
  - claim: TWELVE-PROFROD-ACT-POSES-ARE-WIRED-and-tsc-IS-THE-PROOF-not-a-line-count
    state: SHIPPED
    commit: ducktyper@3a8941ad
    check: "`PROFROD_ASSETS` and `PROFROD_ALT_TEXTS` are STRICT MAPPED TYPES (`{[K in ProfRodVariant]: string}` at ProfRodRegistry.ts:80 and :143), so `npm run typecheck` -> 0 IS the completeness proof: a missing key in any of the three places cannot compile. 48 insertions, ZERO deletions (`git diff --cached | grep -cE '^-[^-]'` = 0). I attempted a three-way line-count assertion first and got 60/57/58 against a green tsc - the counts were wrong three times because `ProfRodVariant = ProfRodPose | ProfRodDirectionalKey`, not the pose array I kept counting. The mapped type was the authoritative instrument the whole time."
  - claim: THE-BLIND-ROD-SWEEP-DAMAGED-FOUR-DISTINCT-CATEGORIES-and-only-reading-each-diff-separated-them
    state: SHIPPED
    commit: ducktyper@ee4b035e
    check: "58 modified files triaged by READING each diff (DT-DAMAGE-SURVEY-332), not by pattern. FOUR dispositions: (a) CORRECT sprite renames - `rod-pointing-right.svg` -> `profrod-` is the cartoon's art, kept (06f52866). (b) WRONG - 18 video-human references restored to `humanrod`: `speaker: \"profrod\"` on video beats, `recordings/profrod` paths, `resolveVideoAsset(\"profrod\")`, and a runbook that contradicted ITSELF (one line `HUMANROD_ASSETS -> recordings/humanrod/`, another `recordings/profrod/`). (c) REVERTED - three REAL EMAIL ADDRESSES rewritten in user-facing text: `rod@profrod.ai` in a submission error, `rod@dreamhuggers.com` in a mailto, `rod@notifications.profrod.ai` in supabase config. (d) REVERTED - unrelated teaching examples: `user:rod` is a memory-graph entity id in a course lesson, and the sweep left `{\"name\": \"Rod\"}` beside it, making the example self-inconsistent. Verified after: 29 test files, 191 tests green; prose 'Rod' preserved (20 occurrences in one runbook alone)."
  - claim: FIVE-ORPHANED-CACHE-SLUGS-REMOVED-and-the-902-gate-IS-GREEN-for-the-first-time
    state: SHIPPED
    commit: ducktyper@f653ef81
    check: "`make verify-variant-coverage` -> '30 episode IR(s), 2 clip(s) verified ... ✓ Variant coverage complete', with two non-blocking registry-seeding warnings. It had been RED for months. Cause measured at DT-ORPHAN-FAMILY-289: the gate walks the WHOLE `.episode-cache` dir (verify-variant-coverage.mjs:76-77) and `e9600b56 renamed fixtures to avoid collisions` prefixed the SOURCES while leaving five pre-rename cache slugs behind - fixture-attention-video-overlay, fixture-e2-paper-anchor, fixture-spoken-form-notation, mas-gpt-one-inference, memory-architecture - each with NO `content/episodes/<slug>.md`, therefore unrecompilable and permanently stale. Every one has a prefixed twin (902/903/925/924/001) compiled from the surviving source, so RULING-082's paid ASR/synthesis data is preserved; the removal is superseded derived artifacts, taken with insurance and a per-file source-existence safety check."
  - claim: THE-COFFEE-MUG-TYPO-IS-RENAMED-with-git-recording-a-100-percent-rename
    state: SHIPPED
    commit: ducktyper@1d17af62
    check: "`profrod-act-coffee-mug-purple.svg` -> `profrod-act-coffee-mug.svg` (`-purple` was a filename typo, not a description). All FOUR references updated with each edit asserting its anchor appears EXACTLY ONCE before writing: the import, the assets-map key, the alt-text (which also drops 'purple', since a description contradicting its key is worse than either alone), and the pose union. `git status` recorded `R ...coffee-mug-purple.svg -> ...coffee-mug.svg (100%)`, `grep -c 'coffee-mug-purple'` -> 0, typecheck 0. The downstream relay naming the old key was corrected the same hour (profrodai@44853fe)."
  - claim: BOTH-MERGES-TO-TRUNK-LANDED-GREEN-and-the-gate-was-run-as-a-CONDITION-the-second-time
    state: SHIPPED
    commit: ducktyper@ecc01e31
    check: "`feat/asset-additions` merged --no-ff at ecc01e31: 77 profrod SVGs on trunk, `make strip-c2pa` present, `CHARACTER_IDS` carrying `humanrod`, typecheck 0, variant-coverage complete. Conflict surface measured empty and `git merge-tree` clean BEFORE the merge; one real conflict resolved (the VIDEO_ASSETS key, branch side correct) by replacing an exact five-line marker block asserted verbatim, never by a side-guessing regex. NOTE FOR THE READER: a LATER merge on this trunk (sfx-vault, 7198ddb7) went red and was reverted - that incident is SFX-VAULT SOW-18/21 and is NOT this branch's; ecc01e31 measured 0 typecheck errors before and after."
---

# SOW-7 — the strip target, twelve poses, and a four-way sweep triage

> **Created:** 2026-08-03 · **Status: SHIPPED / CLOSEOUT-RECORD** · supersedes 6. ASCII-only.

## A. WHAT SHIPPED
Twelve new ProfRod act sprites (the operator's drop), C2PA-stripped, wired into a strict mapped
type with authored alt-texts, and landed on trunk with the coffee-mug typo corrected. Plus two
repairs the drop surfaced rather than caused: **a required script with no make target**, and
**five orphaned cache slugs that had held the 902 variant-coverage gate red for months.**

## B. THE FOUR-WAY TRIAGE, WHICH IS THE REAL FINDING
A `rod -> profrod` sweep had touched 58 files, and the categories only separate by READING:

| category | verdict | example |
|---|---|---|
| sprite filenames | **correct** | `rod-pointing-right.svg` -> `profrod-` (the cartoon's art) |
| video-human refs | **wrong** | `recordings/profrod/intro.mp4` - an mp4 OF THE HUMAN under the cartoon's dir |
| unrelated examples | **revert** | `user:rod`, a memory-graph entity in a course lesson |
| real contact details | **revert** | three live email addresses, one in user-facing error text |

**The last row is why a sweep can never be bulk-accepted.** `rod@profrod.ai` became
`profrod@profrod.ai` in the message a person sees when a form submission fails. No gate catches
that; no test covers it; only a human reading the diff does.

## C. THE DISCIPLINE LEDGER
1. **I filed a false claim in SOW-5.** Its ledger said the `VIDEO_ASSETS` key was "deliberately
   left wrong pending the 902 ruling." The diff shows one change - `rod: ROD_ASSETS` ->
   `profrod: HUMANROD_ASSETS` - so my own perl rewrote symbol AND key, and I wrote the narrative
   from intent rather than from the diff. Corrected in SOW-6 ledger 3; the key now reads `humanrod`.
2. **I counted three ways and got three wrong answers** against a green `tsc`, because
   `ProfRodVariant` is poses UNION directional keys and I kept counting the pose array. The mapped
   type was authoritative the entire time (ledger 2).
3. **I discarded my own correct work** with `git checkout -- .episode-cache`, aimed at the orphans,
   which also reverted a freshly-compiled 902 IR. Found by the gate still reporting `intro-rod-01`
   after the fix; recompiled.
4. **`git diff A...B` (three dots) is merge-base-relative** and answers "what did B change since
   diverging", NOT "what does main lack". It produced a false alarm about seven files of lost
   `ls-notation` work (all present on main, verified per-file with `git cat-file -e`). Third
   occurrence of that misreading in one session.

## D. WHAT THIS BRANCH DID NOT CAUSE
The `SfxTrack` seam (`@sa/core/src/types.ts:10`, a hand-written four-name union) that reddened
trunk on a LATER merge is pre-existing and unrelated: `git show main:packages/core/src/types.ts`
carries the identical union today, and `ecc01e31` measured 0 typecheck errors. See
**SFX-VAULT SOW-21**. Recorded here so a future reader tracing the red trunk does not land on this
branch by proximity.

## E. RESUME POINTER
Branch `feat/asset-additions` @ `1d17af62`, merged to trunk at `ecc01e31`, clean but for two
guide-sweep scratch scripts belonging to that stream. 77 profrod SVGs, `make strip-c2pa` wired,
variant-coverage green. The profrod-site seat has the inventory relay at
`profrodai@projects/profrod-site/sow/build/BUILD-SOW-13`, corrected for the coffee-mug rename.

**Channel audit:** all decisions, the four-way triage, and my own false ledger claim are filed in
this chain. Exceptions: none.
