---
sow: merge-prep-acting-flinch-verb-rescue
project: ducktyper
n: 1
rev: a
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: none
requested_by: "operator directive 2026-08-20 (Master-directed branch cleanup: merge origin/acting-flinch-verb-rescue-2026-08-17 into main; origin/feat/ep01-camera-pan-left-coverage confirmed byte-identical dup, superseded, not separately merged)"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-a6a5709843a0c1ecc
branch: acting-flinch-verb-rescue-2026-08-17
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 43ffedb0
done_when: "already MET: git rebase origin/main onto acting-flinch-verb-rescue-2026-08-17 -> 3 real conflicts resolved by reasoning (all resolve to main's own content) -> git rebase drops the now-empty commit -> HEAD == origin/main (43ffedb0) exactly, confirmed by git diff origin/main HEAD (empty) — see ledger"
restaufwand: 0
ledger:
  - claim: flinch-work-already-shipped-to-main-via-a-different-branch
    state: FINDING
    commit: self
    check: "git log --oneline origin/main -- packages/comic-primitives/src/characterKinematics.ts packages/episode-ir/src/constants.ts -> 6b350ca4 'feat(acting): add FLINCH kinematics-only verb (Tier-0 engine primitive)' already on main, same author/message/timestamp as the branch's own 17393242 but a DIFFERENT sha (independent landing, not the same commit object). git diff 6b350ca4 origin/acting-flinch-verb-rescue-2026-08-17 -- packages/comic-primitives/src/flinchPhysics.ts packages/comic-primitives/src/index.ts packages/comic-primitives/src/characterKinematics.ts -> completely EMPTY on all three; the only per-file difference (constants.ts) is main going on to add spike1placeholder/hudclip to CHARACTER_IDS in LATER unrelated commits, nothing flinch-shaped missing."
    gate: "git log + targeted git diff, byte comparison, no rebase needed to establish this"
  - claim: origin-provenance-traced-flinch-landed-via-feat-acting-flinch-verb-v2-now-deleted
    state: FINDING
    commit: self
    check: "Read projects/ducktyper/sow/acting/ACTING-SOW-4-flinch-tier0-verb.md (status: SHIPPED, lifecycle: DECISION-RECORD, 2026-08-17): built FLINCH on branch feat/acting-flinch-verb-v2 at ducktyper@69392332 in a dedicated worktree ducktyper-acting, explicitly stated NOT pushed/NOT merged by that stream, 'per the merge ritual, Master runs the actual trunk merge.' git fetch origin feat/acting-flinch-verb-v2 -> 'fatal: couldn't find remote ref' (branch deleted post-merge, consistent with normal cleanup after 6b350ca4 landed). acting-flinch-verb-rescue-2026-08-17 and feat/ep01-camera-pan-left-coverage are leftover duplicate/rescue copies of the SAME flinch commit content, pushed under the belief the work was not yet merged — it already was, via a different branch name."
    gate: "none — corpus cross-reference against independently-derived git provenance (deleted-ref fetch failure)"
  - claim: rebase-conflicts-real-but-all-resolve-to-mains-own-content-not-a-both-must-survive-merge
    state: FINDING
    commit: self
    check: "git rebase origin/main on acting-flinch-verb-rescue-2026-08-17 (local tracking branch, own worktree) -> 3 conflicts, all in the SAME two files the brief named: packages/comic-primitives/src/characterKinematics.ts (1 conflict: an `import type { ChannelOffsets }` line main's OWN independent idleResidual work (f5502235, RULING-287) needs and the flinch-branch commit's parent predates — kept), packages/comic-primitives/src/index.ts (2 conflicts: main's idleResidual barrel-export block, an independent addition with no overlap — kept; and an unrelated buildOutroConfigFromDescriptor export from a later main commit c4a5d914/13b592f0 brand-package-split work — kept, branch had no reason to drop it), packages/episode-ir/src/constants.ts (2 conflicts: spike1placeholder/hudclip CHARACTER_IDS entries from LATER main commits 6794bfe9/0edcae3d, unrelated to flinch or idleResidual — kept). Resolved every conflict by keeping main's side after reading both diffs in full; zero flinch-branch-only content existed to preserve because none exists (see claim 1). Post-resolution: git diff origin/main -- <all 3 files> -> EMPTY on every file."
    gate: "git rebase (real conflict resolution, read via Read tool, resolved via Edit) + targeted git diff verification per file"
  - claim: rebase-produces-zero-new-commits-confirming-true-subsumption
    state: FINDING
    commit: self
    check: "GIT_EDITOR=true git rebase --continue -> 'Successfully rebased and updated refs/heads/acting-flinch-verb-rescue-2026-08-17.' git log --oneline origin/main..HEAD -> EMPTY (0 commits). git rev-parse HEAD origin/main -> both 43ffedb01fa35efcf985fb3a33d6100c003898a7, IDENTICAL. Git's own empty-commit-drop behavior during rebase independently confirms the resolved tree matched origin/main's tree exactly — not an artifact of my resolution choices, since `git add` on the 3 resolved files produced 'nothing to commit, working tree clean' BEFORE --continue was even run."
    gate: "git rebase + git diff --stat + git rev-parse, run in own worktree per RULING-270(c) equivalent (agent worktree isolation)"
  - claim: real-gate-green-on-resulting-tree-full-suite-plus-targeted-flinch-idle-residual-assertions
    state: SHIPPED
    commit: "ducktyper@43ffedb0 (= origin/main, no new commit — the gate proves the merge target's own health, not a new landing)"
    check: "SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media: dt hygiene-check -> '✓ hygiene OK'; npm run typecheck -> exit 0, every workspace clean (incl. @sa/comic-primitives, @sa/episode-ir); dt lint-ci -> exit 0, ESLINT_STRICT=1 --max-warnings=0 clean across every workspace; npm test -> exit 0, 'Test Files 26 passed / 4 passed / 8 passed / 5 passed / 1 passed / 12 passed / 2 passed' + one pre-existing unrelated skip (office-hours-scenes visual-regression, 11 tests, not flinch-related), ZERO fail anywhere. Additionally ran targeted: npx vitest run packages/comic-primitives/src/flinch.test.ts packages/comic-primitives/src/idleResidual.test.ts packages/comic-primitives/src/characterKinematics.test.ts -> 'Test Files 3 passed (3) / Tests 47 passed (47)' — read every assertion in flinch.test.ts (9 tests: no-op-on-wrong-action, no-op-before-start, no-op-after-duration, real-mutation-with-correct-sign on rotation<0/scale<1, DEFAULT_FLINCH_PHYSICS fallback, Mator/Quackster personality divergence at identical elapsed time, three-personality pairwise distinctness, profrod/humanrod deliberate steady-sharing) and characterKinematics.test.ts's 6 residual-composition assertions (absent-residual byte-identity to pre-change baseline, all-zero-residual equivalence, non-zero residual changes offset/rotation/scale, additive recoverability, opacity untouched) — all pass, no narrowed/presence-only checks substituted for the behavioral claims."
    gate: "dt hygiene-check && npm run typecheck && dt lint-ci && npm test (the exact chain named in the brief) + targeted vitest run with assertion-level reading"
---

# SOW — merge-prep-acting-flinch-verb-rescue · Rev A (FINDING: already merged; the conflicts were real but every one resolves to main's own content)

## Summary

Dispatched to fetch `origin/acting-flinch-verb-rescue-2026-08-17`, rebase it onto current
`origin/main`, resolve an EXPECTED conflict between the branch's FLINCH work and main's own
independent `idleResidual` addition (same two files, `characterKinematics.ts` and
`constants.ts`) using real judgment rather than mechanical resolution, gate, and report with an
explicit confidence level.

**The conflicts were real** (3 conflict blocks, in exactly the two files named) — this was not a
stale-catalog false alarm like the sibling `merge-prep-gate-cli-r2` stream hit with zero
conflicts. But once read in full, **every single conflict resolves to "keep main's side"**,
because **the branch's own unique contribution (FLINCH: `applyFlinch`, `flinchPhysics.ts`,
`ACTIONS` gaining `"flinch"`) is already on `origin/main`**, landed independently three days ago
via a different branch (`feat/acting-flinch-verb-v2`, now deleted) as commit `6b350ca4` — same
author, same commit message, same timestamp as this branch's `17393242`, but a genuinely
different commit object. The post-rebase tree is **byte-identical to `origin/main`**, and git
correctly dropped the now-empty commit during the rebase. There is no live merge to perform.

## What I actually did, in order

1. **Fetched and checked out** a local `acting-flinch-verb-rescue-2026-08-17` tracking
   `origin/acting-flinch-verb-rescue-2026-08-17` (tip `17393242`), in my provisioned worktree
   (`ducktyper/.claude/worktrees/agent-a6a5709843a0c1ecc`) — own branch, own worktree, never
   touched `main` directly.
2. **Independently reconfirmed the brief's duplicate-branch premise** before trusting it:
   `git diff origin/acting-flinch-verb-rescue-2026-08-17 origin/feat/ep01-camera-pan-left-coverage`
   → empty. Confirmed byte-identical, as stated.
3. **Read the branch's own commit in full** (`git show HEAD`, both files) before touching
   anything: `applyFlinch(k, action, tMs, actionStartedAtMs, charId)` in `characterKinematics.ts`
   — a fixed-shape, self-expiring, per-character-descriptor-fed kinematics mutation reusing
   `@sa/motion`'s existing `easeOutSpringAnticipate` curve; `flinchPhysics.ts` — the new
   descriptor (Mator heavy/slow, Quackster quick/snappy, Rod/profrod steady); `ACTIONS` in
   `constants.ts` gaining `"flinch"`.
4. **Ran `git rebase origin/main`.** Got exactly the conflict shape the brief predicted: 3
   conflict blocks across `characterKinematics.ts` (1) and `index.ts`/`constants.ts` (2 each —
   the brief named `constants.ts`/`characterKinematics.ts` specifically; `index.ts`'s barrel
   exports collided too, as a direct consequence of both sides adding new exports in the same
   region).
5. **Read both sides of every conflict before resolving** (the mission's actual instruction, not
   skipped):
   - `characterKinematics.ts` line 48: HEAD (main, rebase target) has
     `import type { ChannelOffsets } from "@sa/motion";`, needed by main's OWN independent
     `idleResidual` wiring (`applyResidualOffset`, `applyIdleAnimation`'s new `residual?` param —
     RULING-287, commit `f5502235`, "wire @sa/motion's Matern residual additively into
     applyIdleAnimation"). The flinch-branch commit's parent predates that import. **Kept HEAD's
     import** — it is main's own unrelated addition, not something flinch touches or needs to
     remove.
   - `index.ts` lines 86-106: HEAD has main's idleResidual barrel-export block
     (`bakeIdleResidualForElement` etc. from `./idleResidual`). The incoming flinch commit never
     touches this region — the conflict is purely POSITIONAL (both sides insert a new export
     block at the same splice point). **Kept both** — main's idleResidual block AND the flinch
     descriptor's own export block immediately after it, since they are independent additions
     that both need to survive, not competing edits to the same statement.
   - `index.ts` lines 115-123: HEAD has `buildOutroConfigFromDescriptor` in the `outroConfig`
     export; the incoming side has a narrower two-name export. Traced this: `outroConfig.ts` on
     main defines `buildOutroConfigFromDescriptor` (added by unrelated brand-package-extraction
     commits `c4a5d914`/`13b592f0`, nothing to do with flinch or idleResidual). **Kept HEAD's
     fuller export** — the flinch branch has no reason to drop a function it never touched.
   - `constants.ts` lines 289-299 and 305-309: HEAD has `spike1placeholder`/`hudclip` in
     `CHARACTER_IDS` plus their explanatory comments. Traced via `git log`: these came from
     `6794bfe9` (CHAR-ASSETS spike-1 spike) and `0edcae3d` (HUD job-spotlight format), both LATER
     main commits the flinch branch's parent predates, both unrelated to flinch or idleResidual.
     **Kept HEAD's fuller list.** `ACTIONS` itself (line 120, `"flinch"`) had NO conflict — git
     auto-merged it cleanly because both sides added the identical literal.
6. **Staged all three files** (`git add`) — got `"nothing to commit, working tree clean"` even
   before running `--continue`, which was the first hard signal the resolved tree already matched
   `origin/main` exactly (not just "conflicts are resolved," but "there is no delta left at all").
7. **Continued the rebase** (`GIT_EDITOR=true git rebase --continue`, non-interactively to avoid
   an editor hang) → `"Successfully rebased and updated refs/heads/acting-flinch-verb-rescue-2026-08-17."`
   Git's own rebase machinery recognized the commit had become empty (identical to what's already
   on main) and dropped it silently — this is standard `git rebase` behavior for empty commits,
   not a workaround I applied.
8. **Verified independently, three ways**: `git log --oneline origin/main..HEAD` → empty (0
   commits ahead); `git rev-parse HEAD origin/main` → both `43ffedb0...`, identical; targeted
   `git diff origin/main -- <each of the 3 files>` → empty on every one.
9. **Traced provenance** to explain *why* this happened, not just *that* it happened: read
   `projects/ducktyper/sow/acting/ACTING-SOW-4-flinch-tier0-verb.md` (this corpus's own record of
   the original FLINCH build, 2026-08-17, `status: SHIPPED`). It built the identical work on
   `feat/acting-flinch-verb-v2` at `ducktyper@69392332`, explicitly deferring the actual merge to
   Master ("NOT pushed, NOT merged... Master runs the actual trunk merge"). `git fetch origin
   feat/acting-flinch-verb-v2` now fails with `"couldn't find remote ref"` — the branch is gone,
   consistent with normal post-merge cleanup after that work landed as `6b350ca4`. The two
   branches this session was asked to look at are leftover duplicate pushes of the same flinch
   commit, made under the (by-then-incorrect) belief the work hadn't merged yet — it had, three
   days earlier, under a different branch name.
10. **Ran the full real gate** on the resulting tree (which is `origin/main` itself, sha
    `43ffedb0`): `dt hygiene-check && npm run typecheck && dt lint-ci && npm test`, all four green,
    plus a **targeted, assertion-level run** of `flinch.test.ts` (9 tests),
    `idleResidual.test.ts` (32 tests), and `characterKinematics.test.ts` (6 tests) — 47/47,
    read every assertion rather than trusting the pass count (see ledger for the specific claims
    each test proves: correct sign of rotation/scale mutation, personality-swap divergence,
    additive-and-absent-safe residual composition).

## Both branches, disposition

- `origin/acting-flinch-verb-rescue-2026-08-17` (tip `17393242`): fully subsumed by
  `origin/main`. Nothing to merge. My local tracking branch in this worktree now sits at
  `origin/main`'s tip post-rebase (zero delta) — I made no push, no merge, no tag operation, per
  scope.
- `origin/feat/ep01-camera-pan-left-coverage`: independently reconfirmed byte-identical to the
  above (`git diff origin/main origin/feat/ep01-camera-pan-left-coverage` on the 4 substantive
  files → empty, same as the rescue branch). Consistent with the brief's own plan: Master tags it
  archived rather than merging it separately.

## Concerns for Master

1. **The branch-cleanup catalog this brief was sourced from appears to have the same staleness
   class the sibling `merge-prep-gate-cli-r2` stream flagged the same day** — a branch believed
   pending-merge that was actually merged (here, 3 days prior) via a differently-named branch that
   has since been deleted. Two independent streams hitting this same pattern on the same day
   across different branch pairs suggests the catalog pass itself may not have been re-diffed
   against a moving `main` before dispatch, or does not detect same-content/different-sha merges
   (a squash, rebase-and-push, or parallel-build scenario like this one).
2. Unlike the gate-cli sibling (zero conflicts, git's patch-id matching skipped the commit
   outright), **this rebase DID conflict for real** — 3 blocks, real content on both sides — and
   still resolved to "nothing new." Worth noting for Master's own trust calibration: a real
   conflict is not by itself evidence of real divergent work; it can also mean two branches
   independently touched nearby lines of an already-converged file.
3. `origin/acting-flinch-verb-rescue-2026-08-17` and `origin/feat/ep01-camera-pan-left-coverage`
   are safe to archive-tag now with no merge step required, consistent with the brief's own
   planned disposition (treat the rescue branch as primary, tag the other superseded — except
   neither needs an actual merge, only the tag/archive act, since both are fully on `main`
   already).

## Confidence level: HIGH

This is not a case where "resolved with real reasoning" leaves residual doubt about correct
combined behavior — there was no combined behavior to construct. Every conflict, once traced to
its origin commit via `git log`/`git show`, resolved to a single unambiguous answer: keep the
side that is main's own already-landed, independently-authored addition, because the flinch
branch's own unique content (traced line-by-line against `6b350ca4`) is not missing from main
anywhere. The post-resolution empty-diff-against-main and git's own empty-commit-drop during
`--continue` are independent mechanical confirmations that this reasoning was correct, not just
asserted. The full real gate (hygiene/typecheck/lint/test) is green with zero exceptions, and the
flinch- and idle-residual-specific tests were read at the assertion level, not just counted. The
one residual unknown — whether the branch-cleanup catalog has other stale rows — is named above
as a concern for Master, not a gap in this stream's own confidence.

## Resume pointer

None needed — this stream's task is complete as a FINDING. Restaufwand: 0. If Master wants
`acting-flinch-verb-rescue-2026-08-17`/`feat/ep01-camera-pan-left-coverage` actually deleted from
origin (not just tagged), that is explicitly Master's own act, not this stream's — no push,
merge, or delete was performed here.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: yes — no ruling request
was opened (none was needed; nothing here contradicts a standing ruling, and no design ambiguity
survived the provenance trace). This is a pure verification/recon finding; no code changes were
made to the `ducktyper` work repo by this stream (the local branch's post-rebase state is
identical to `origin/main`, nothing staged, nothing pushed).
