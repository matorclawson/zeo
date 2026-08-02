---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: none          # new concern; chains from SOW-06 (fix handed off). SOW-06 rev-b stands
status: SUPERSEDED           # external obstruction: the merged fix is not on origin/main; I cannot rebase onto a defective base
lifecycle: ESCALATION     # genre: reports the merge-drift to Master for action (channel discipline — filed, not chat prose)
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_sow_repo: d275757   # sows HEAD after the SOW-06 rev-b sync push; reconfirm at this rev's commit
last_head_work_repo: 36187fe0345415b80a9a56a711a811b0024a7bbd   # feat/llmals-hud STILL at fork base — I did NOT rebase (base is defective)
issue_first: true
# DURABILITY TRIPWIRE FIRED (§15 / SOW-13 class). Master confirmed 531b2896 merged
# to main, but the bytes disagree: origin/main == local main == d62f4a06, no test
# script, 531b2896 not an ancestor (rc=1). The fix branch is intact on origin
# (origin/fix/lint-moments-clean == 531b2896). The merge did not reach the shared
# remote (likely merged on the other desktop's local main + not pushed, or not run).
# I hold the rebase/build — rebasing onto d62f4a06 re-introduces the defect.
ledger:
  - claim: "build-hudSuggestionProvider — the build is fully designed (SOW-03 §D) and ready, but BLOCKED: the merged base is not on origin/main, so a rebase would land feat/llmals-hud back on the defective d62f4a06 and re-baseline would RED on the exact lint-moments defect just fixed."
    state: DESIGN
    commit: none
    check: "none yet — build not started"
    gate: "BLOCKED-on-531b2896-reaching-origin/main (verify: git merge-base --is-ancestor 531b2896 origin/main → rc 0)"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-07: merge-drift — 531b2896 not on origin/main; rebase held)

> Master's last message confirmed `531b2896` merged to `main`. **The repo bytes
> disagree** — it hasn't reached `origin/main`, or this machine's local `main`. Per
> doctrine the repo wins over any summary (including a merge-confirmation), so I
> surface the drift and hold the rebase rather than build on a base that still has
> the defect. The fix source is intact; this is a delivery gap, not a lost commit.

## A. The drift (byte-grounded, BUILD-42 + BUILD-43)
- `origin/main` = **`d62f4a06`** (unchanged; `git fetch` found nothing new).
- local `main` = **`d62f4a06`** (this machine's main-holding worktree — the merge isn't here either).
- `git show origin/main:packages/lint-moments/package.json | grep '"test"'` → **empty** (no test script on main).
- `git merge-base --is-ancestor 531b2896 origin/main` → **rc=1** (not merged); same against local `main` → **rc=1**.
- `origin/fix/lint-moments-clean` = **`531b2896`** — **the fix branch is intact on origin** (source present, ready to merge).
- `origin/main` log: only the two skill-sync docs commits (`d62f4a06`, `ddf4a8ce`); `531b2896` absent.

## B. What's needed (Master's action)
`531b2896` must land on **`origin/main`** (the shared truth every stream rebases onto). From origin's vantage it is not merged. Likely one of: (a) merged on the *other* desktop's local `main` and not pushed — then **push `main` to origin**; or (b) the merge didn't execute — then **merge `531b2896` (`origin/fix/lint-moments-clean`) → `main` and push**. Either way the source (`origin/fix/lint-moments-clean = 531b2896`) is intact. This SOW's `gate:` clears when `git merge-base --is-ancestor 531b2896 origin/main` returns rc 0.

## C. Why I hold (not a refusal — a base-safety hold)
Rebasing `feat/llmals-hud` onto `d62f4a06` now would put it back on the base that still has the lint-moments defect; the re-baseline `make verify` would RED on the exact thing `531b2896` fixes — an unattributable red masking a base problem. Building on that base violates base-verify (§1). This is the durability tripwire doing its job (§15): a resuming stream's first check is whether `origin/<branch>` contains the head the work depends on — here it does not, so the work never reached the base. I read the bytes over the confirmation, exactly as the doctrine's reversed-rulings pattern intends.

## D. Resume plan (unchanged; unblocks the moment the fix is on origin/main)
Once `531b2896` is confirmed an ancestor of `origin/main` (I re-verify the bytes, not a confirmation): rebase `feat/llmals-hud` onto the clean tip → (npm ci only if the lockfile moved — it hasn't at d62f4a06) → re-run producers → re-baseline `make verify` green (attributable-clean) → `git worktree remove` both throwaway worktrees (`lintfix`, `lintfix2`) + delete the poisoned local branch → read the two deferred build-recon files (`labelsSchema`, `makeModelValidator`) → build `hudSuggestionProvider` per **SOW-03 §D** (injection, one-call, walker jsonSchema, `videoSchema.parse` validator, `video:`-block emit, three must-NOTs, compose-from-prose-only) → dual-parse + sample render → file SOW-08 recording the build.

## E. Chain & carried items
SOW-01 → 02 → 03 (build design, ready) → 04 (SUPERSEDED) → 05 (SUPERSEDED) → 06 rev-b (clean fix SHIPPED at `531b2896`, on `origin/fix/lint-moments-clean`) → **07 (merge-drift: fix not on origin/main; rebase held)**. Master carries: HUD **gold pairs** (eval corpus) and the **two-mirror drift-map**.

LLMALS-HUD-SOW-07
