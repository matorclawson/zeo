---
sow: asset-additions
project: ducktyper
rev: e
n: 5
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: d
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/ducktyper
branch: main
last_host: ENG-UK-0006
last_head_work_repo: f87d57f5
last_head_sow_repo: 8fe90f6
issue_first: true
ledger:
  - claim: the-partition-is-merged-to-main-and-the-variants-are-available
    state: SHIPPED
    commit: ducktyper@822712bb
    check: "merge --no-ff of origin/feat/asset-additions (8 commits, ort strategy, ZERO conflicts). git ls-tree -r --name-only origin/main -- packages/assets/src/assets/profrod | wc -l -> 65; grep -cE 'profrod-(act|face)-' -> 47; the superseded assets/rod/ -> 0. Renames detected by git throughout ({rod => humanrod}/bible.md, RodRegistry.ts => HumanRodRegistry.ts at 51%, 15 sprite renames at 100%). Merged NOT rebased, per RULING-092 s2.1 - the branch was live with 61 destructible entries."
  - claim: the-merge-did-not-worsen-the-902-gate-measured-before-and-after
    state: SHIPPED
    commit: ducktyper@822712bb
    check: "make verify-variant-coverage on main BEFORE the merge: 4 failures, 902 intro-rod-01 / observe-rod-02 -> missing recordings/rod/{intro,closing}.mp4. AFTER: byte-identical output. The 902 .ir.json was modified-but-uncommitted on the branch (part of the 61), so the merge never carried it. Same red, not a new one. The 902 disambiguation ruling remains owed."
  - claim: I-PUSHED-A-BROKEN-TRUNK-because-I-TRUNCATED-the-gate-output
    state: FINDING
    commit: ducktyper@822712bb
    check: "Pre-push gate was `npm run typecheck 2>&1 | grep -E 'error TS|Found [0-9]+ error|^> @sa' | tail -20`. comic-primitives DOES have a typecheck script and DID emit `error TS2307: Cannot find module '@sa/assets/characters/RodRegistry'` - but ~20 workspaces sort alphabetically AFTER it, and `tail -20` cut the error out of view. The gate ran, found the defect, and I truncated its output into a false green. Twelve worktrees branch from main."
  - claim: trunk-restored-green-and-verified-after-the-push
    state: SHIPPED
    commit: ducktyper@f87d57f5
    check: "assetRegistry.ts:11 repointed to HumanRodRegistry/HUMANROD_ASSETS. `npm run typecheck 2>&1 | grep -c 'error TS'` -> 0, run AFTER the push, not only before. Red-to-green ~15 minutes."
  - claim: the-video-map-KEY-is-deliberately-left-wrong-pending-the-902-ruling
    state: FINDING
    commit: ducktyper@f87d57f5
    check: "VIDEO_ASSETS still keys `rod: HUMANROD_ASSETS`. VideoOverlayDispatcher.tsx:184 calls resolveVideoAsset(state.characterId, ...) with an id read from the IR AT RUNTIME, and 902's IR keys the video-human unpartitioned. Renaming the key to `humanrod` before that IR is disambiguated would convert a LOUD compile error into a SILENT runtime miss (resolveVideoAsset returns '' on a lookup miss). Deliberate, not overlooked."
---

# SOW-5 — the partition merged to main, and the gate I truncated into a false green

> **Created:** 2026-08-01 · **Status: SHIPPED / SELF-CORRECTION** · supersedes rev-d. ASCII-only.

## A. WHAT SHIPPED
`feat/asset-additions` is merged to `main` (`822712bb`) and trunk is green (`f87d57f5`). Main carries
65 profrod SVGs including the 47 act/face variants; `assets/rod/` is gone; the humanrod char-def and
registry are in place. **SOW-4's branch-SHA vendor pin is now unnecessary** - the profrod-site seat
and episode authoring both read `main` directly.

## B. THE FAILURE, NAMED PRECISELY
**I pushed a broken trunk.** Not because a check was missing - because I truncated the check that
found the defect.

The pre-push gate piped `npm run typecheck` through `grep -E ... | tail -20`. `comic-primitives`
emitted `error TS2307` for an import the merge had just renamed away. Roughly twenty workspaces sort
alphabetically after it, each echoing its own `> @sa/... typecheck` line, and `tail -20` kept those
and discarded the error. **I read the survivors as the whole truth.**

CLAUDE.md s6 states this exactly: *full-log enumeration over marker filters - count every nonzero
exit from the WHOLE log; never grep only for the failure markers you expected.* I did worse than grep
for the expected markers: I grepped, then truncated, at the one moment a rename-heavy merge to a
twelve-consumer trunk made it consequential.

**A second, quieter miss compounded it.** The same block's step [2] printed the stale reference
(`import { ROD_ASSETS } from ".../RodRegistry"`) in plain view. It was in the output; I read past it
to the push. A grep that fires and is not read is the same defect as a grep that never ran.

## C. THE FIX THAT GENERALISES
**Count the errors before reading them.** `npm run typecheck 2>&1 | grep -c "error TS"` cannot be
truncated into a false green: a count is one line, and zero is unambiguous. Read the errors second,
in full, only if the count is non-zero. This is what I used for the repair and the post-push
verification, and it is the shape a pre-push gate should take everywhere.

The general form, worth a diary entry: **a gate whose output you truncate is not a gate.** `head`,
`tail` and a marker-grep are display conveniences; applying them to a verdict converts an instrument
into a decoration. If a command's job is to answer pass/fail, reduce it to a COUNT, never a window.

## D. WHY THE MERGE ITSELF WAS SOUND (the parts that worked)
The merge decision was measured, not assumed: main's `verify-variant-coverage` was red on 902 BEFORE
the merge and byte-identically red after, so trunk was not made worse. RULING-092 s2.1 was applied to
this seat's own act - `merge --no-ff`, never a rebase of a branch live with 61 destructible entries.
RULING-092 s2.2 insurance was taken on the main-holding worktree before the merge touched it (2
untracked compiled IR artifacts, backed up). The push-scope guard ran clean. **The process held
everywhere except the one place I substituted a convenience for a verdict.**

## E. CARRY-FORWARD
- `RemotionRod.tsx` survives beside `RemotionProfRod.tsx`; `render-remotion/src/index.ts` exports
  only the latter. Dead file, one concern per commit, not removed in a trunk-red fix.
- The `VIDEO_ASSETS` key (ledger claim 5) is wrong-but-deliberate pending the 902 disambiguation
  ruling this seat still owes.
- 61 modified files remain on `feat/asset-additions`, untriaged (SOW-3 sF).
- 3 stashes on the main-holding worktree belong to other streams' branches
  (editorial-design-density-matrix, dg-diagrams, wp-world-props); two are labelled held work. In
  `refs/stash`, invisible to `git status`, not this seat's to touch - recorded so they do not rot.

## F. RECEPTION
**profrod-site seat:** the variants are on `main` as of `f87d57f5`; SOW-4's branch pin is superseded.
**All ducktyper streams:** rebase or merge from `main` to pick up the partition. **This lane:** the
902 ruling, the 61-file triage, and the RemotionRod removal.

## CHANNEL AUDIT
All findings filed in the chain: yes. sB names a trunk-breaking error by the seat that spent this
session enforcing the rule it broke.
