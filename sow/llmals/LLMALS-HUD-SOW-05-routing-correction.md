---
sow: llmals-hud
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: SOW-04 (LLMALS-HUD-SOW-04-blocker-fixed.md)   # cross-doc supersede, Master-directed: SOW-04's merge-my-commit routing is corrected here. SOW-04 stays (append-don't-revert), marked SUPERSEDED
status: HELD              # chosen sequencing wait on EDITORIAL-DESIGN's fix merging to main (healthy — not an external obstruction). Build resumes on that merge
lifecycle: DECISION-RECORD # genre: records Master's race-resolution ruling + the corrected routing
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud   # my FEATURE worktree (resumes here post-merge). The throwaway lintfix worktree gets removed post-merge
branch: feat/llmals-hud   # my stream resumes here. fix/lint-moments-test-script (3dff0e0e) stays LOCAL as corroboration — NOT pushed (collision with EDITORIAL-DESIGN's same-named branch)
last_host: riverar
last_head_sow_repo: b2d9770   # sows HEAD after SOW-04; reconfirm at this rev's commit
last_head_work_repo: 36187fe0345415b80a9a56a711a811b0024a7bbd   # feat/llmals-hud tip = fork base; changes to the rebased-onto-EDITORIAL-DESIGN's-fix tip post-merge
issue_first: true
# Correction: SOW-04 requested merge of my lint-moments fix 3dff0e0e. Master corrected
# the routing — EDITORIAL-DESIGN independently cut the IDENTICAL fix and reached the
# terminal first, so THEIR commit merges to main, not mine. Mine stands as corroboration
# (two streams, byte-identical fix, same green = high confidence the base is right). I do
# NOT push my branch (name-collision). I rebase feat/llmals-hud onto their merged fix.
ledger:
  - claim: "lint-moments-noop-test-script (CORROBORATION — not the merged artifact). I independently cut, applied, and verified the identical one-line no-op `test` fix; it is byte-identical to EDITORIAL-DESIGN's and green under the same gate. Per Master's race-resolution (terminal-first owns the branch), EDITORIAL-DESIGN reached it first → THEIR commit merges to main; mine is independent-reconstruction corroboration that the defect is real/repo-wide and the fix correct (second-instance confirmation)."
    state: SHIPPED
    commit: sovereignagents-platform@3dff0e0e   # LOCAL on fix/lint-moments-test-script — deliberately NOT pushed (branch-name collision with EDITORIAL-DESIGN's; Master's durability ruling). Corroboration record only
    check: "make verify green on fix/lint-moments-test-script @ 3dff0e0e (rc 2→0; ✓ verify complete: pre-push gates pass) — identical outcome to EDITORIAL-DESIGN's independent fix"
    gate: "make verify"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-05: routing correction — supersedes SOW-04)

> SOW-04 requested Master merge my lint-moments fix `3dff0e0e`. **Master corrected
> the routing:** EDITORIAL-DESIGN independently cut the *identical* fix and reached
> the terminal first, so **their** commit merges to `main`, not mine. Mine stands
> as corroboration. SOW-04 was honest when filed (I didn't know about the race), so
> it stays (append-don't-revert), marked SUPERSEDED-BY this rev.

## A. The race, and how it resolved
Two streams independently hit the same `@sa/lint-moments` missing-`test`-script defect on their own provisioning, cause-split it identically, and were both ruled Option-1 (the echo-stub). The bound coordination rule: **whoever reaches the terminal first cuts it; don't both cut it.** EDITORIAL-DESIGN was first — their preflight confirmed the branch wasn't yet cut, they cut `fix/lint-moments-test-script`, verified `make verify` green, and filed before I filed SOW-04. So **their commit is the one that merges to `main`; my `3dff0e0e` is a correct-but-redundant duplicate.**

## B. Corroboration, not waste
Two streams independently producing the **byte-identical** one-line fix with the **same green gate** is strong second-instance confirmation: the defect is real and repo-wide, and the fix is correct by independent reconstruction. My `3dff0e0e` corroborates EDITORIAL-DESIGN's commit; it is kept as that record, not merged.

## C. The corrected routing (Master's ruling — binding)
1. **Do NOT push `fix/lint-moments-test-script`.** Both streams named the branch identically; mine is local, theirs is heading to origin. Pushing mine creates a remote branch-name collision (two SHAs racing one ref). It stays **local** as corroboration.
2. **Master merges EDITORIAL-DESIGN's branch to `main`**, not `3dff0e0e`.
3. **On that merge:** I rebase `feat/llmals-hud` onto the fixed `main` tip (their fix), re-baseline green, remove the throwaway `lintfix` worktree, and build.
4. The push-my-branch durability question (SOW-04 §C) is **resolved: don't push** (collision-avoidance beats durability here; the artifact that survives is theirs).

## D. Resume plan (post-merge — UNCHANGED from SOW-04 §D)
On Master's confirmation that EDITORIAL-DESIGN's fix merged to `main`: (1) rebase `feat/llmals-hud` onto the fixed tip; (2) re-baseline `make verify` green (attributable-clean); (3) `git worktree remove` the `lintfix` worktree; (4) build `hudSuggestionProvider` per **SOW-03 §D** — injection (`{ videoSchema }`, keeps narrative-author pure, no bad arrow), one-call, walker jsonSchema (dep-free, absorbs 8b/8c), `videoSchema.parse` validator, `video:`-block emit; the three must-NOTs (no IR/JSON, no `avatarDataUri`, no hardcoded vocab); compose-from-prose-only system instruction. EVAL holds on HUD gold pairs (Master carries).

## E. Chain & carried items
SOW-01 (gate → Option A) → 02 (design → ruled) → 03 (blocker + build-recon resolved) → 04 (my fix, SHIPPED, **SUPERSEDED** by this) → **05 (routing corrected: EDITORIAL-DESIGN owns the merge; I rebase + build)**. Master carries: HUD **gold pairs** (eval corpus) and the **two-mirror drift-map** (audio-base + strict-tweet/`avatarDataUri`).

LLMALS-HUD-SOW-05
