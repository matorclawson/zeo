---
sow: llmals-hud
project: ducktyper
rev: b
created: 2026-07-11
updated: 2026-07-11
supersedes: SOW-05 (LLMALS-HUD-SOW-05-routing-correction.md)   # SOW-06 supersedes SOW-05; this is rev-b (rev-a was PROGRESS, at sows 43762d8 — git preserves it)
status: SHIPPED           # the clean fix is committed + make verify green + pushed. Merge to main is Master's next step
lifecycle: HANDOVER       # genre (rev-b): hands the clean commit up to Master for merge
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-lintfix2   # the clean-fix worktree (off live origin/main d62f4a06); throwaway, removed post-merge alongside the poisoned lintfix worktree
branch: fix/lint-moments-clean   # fresh name (NOT the poisoned fix/lint-moments-test-script). Pushed to origin
last_host: riverar
last_head_sow_repo: 43762d8      # sows HEAD after SOW-06 rev-a; reconfirm at this rev's commit
last_head_work_repo: 531b28967eef4e26a4fe88d7c7199a32f91086de   # the CLEAN fix commit — PUSHED to origin/fix/lint-moments-clean (tripwire passes); base = live origin/main d62f4a06
issue_first: true
# rev-b: the clean single-concern fix is SHIPPED. Committed 531b2896 off live
# origin/main (d62f4a06), one-line echo-stub only (no ddf4a8ce passenger), make
# verify rc=0, pushed to origin/fix/lint-moments-clean. Handed to Master for merge
# to main; both streams rebase on his merge. 3dff0e0e stays local as corroboration
# until this merges, then the poisoned branch + both throwaway worktrees are removed.
ledger:
  - claim: "clean-lint-moments-fix — the no-op `test` echo-stub as a SINGLE-CONCERN commit off LIVE origin/main (d62f4a06) on fix/lint-moments-clean. One line (no ddf4a8ce passenger), current base, byte-identical stub to the corroborating 3dff0e0e (.bak hash 52ba4981). Sibling form (@sa/voice / @sa/render-remotion)."
    state: SHIPPED
    commit: sovereignagents-platform@531b28967eef4e26a4fe88d7c7199a32f91086de
    check: "make verify rc=0 on fix/lint-moments-clean @ 531b2896 (base d62f4a06); single-file diff (+1 line in @sa/lint-moments/package.json); pushed to origin/fix/lint-moments-clean"
    gate: "make verify"
---

# SOW — Phase LLMaLS-HUD · Rev B (SOW-06: clean fix SHIPPED — handover to Master for merge)

> **rev-b:** the clean single-concern fix is shipped. Committed `531b2896` off live
> `origin/main (d62f4a06)`, one line only, `make verify` rc=0, pushed to
> `origin/fix/lint-moments-clean`. Handed to Master for merge to `main`; both streams
> rebase on his merge. (rev-a recorded the routing + plan while cutting; preserved in
> git at sows `43762d8`.)

## A. Why neither existing fix merged (the collision's final shape)
When EDITORIAL-DESIGN went to cut `fix/lint-moments-test-script`, `git checkout -b` failed — **the branch already existed locally: mine, at `3dff0e0e` in the lintfix worktree.** Their origin-only preflight was blind to my local branch. My `3dff0e0e` was unmergeable as-structured: **bundled** (rode `ddf4a8ce`, DOCS-SORT's skill-sync passenger) and **off a stale base** (`36187fe0`). EDITORIAL-DESIGN correctly **stood down**. So both existing attempts were non-artifacts; Master routed me to re-cut clean.

## B. What shipped (rev-b)
Fresh worktree `lintfix2` cut off **live** `origin/main` (`git rev-parse origin/main` → `d62f4a06`, read live per §SHARED-MAIN, not the SHA from the message), on fresh branch `fix/lint-moments-clean`. Applied ONLY the one line (`"test": "echo '@sa/lint-moments: no tests'"`, between `lint:ci` and `typecheck`) via the sha-verified anchored script — diff is exactly `+1`, byte-identical stub to `3dff0e0e` (`.bak` hash `52ba4981`). `make verify` rc=0. Committed `531b2896`, pushed to `origin/fix/lint-moments-clean`. **Single concern, current base — both of `3dff0e0e`'s problems (passenger + stale base) structurally absent.**

## C. The handover (Master's next step)
**Merge `531b2896` (`origin/fix/lint-moments-clean`) to `main`.** One-line, convention-matching, `make verify`-green, single-concern, off the current tip — the mergeable artifact this time. On his merge, `main` gets the fixed `lint-moments` and both streams rebase onto the clean tip.

## D. `3dff0e0e` + cleanup disposition
`3dff0e0e` (poisoned `fix/lint-moments-test-script`, in the `lintfix` worktree) stays **local** as corroboration until `531b2896` merges. Post-merge: `git worktree remove` **both** throwaway worktrees (`lintfix`, `lintfix2`) and delete the local `fix/lint-moments-test-script` branch (mine, so I may). `531b2896` makes `3dff0e0e` moot once merged.

## E. Resume plan (post-merge — unchanged from SOW-03 §D)
On Master's confirmation that `531b2896` merged to `main`: (1) rebase `feat/llmals-hud` onto the clean tip; (2) re-baseline `make verify` green (attributable-clean); (3) remove both throwaway worktrees + the poisoned branch; (4) build `hudSuggestionProvider` per **SOW-03 §D** — injection (`{ videoSchema }`), one-call, walker jsonSchema (dep-free), `videoSchema.parse` validator, `video:`-block emit; three must-NOTs (no IR/JSON, no `avatarDataUri`, no hardcoded vocab); compose-from-prose-only system instruction; (5) dual-parse + sample render. EVAL holds on HUD gold pairs (Master carries).

## F. Chain & carried items
SOW-01 → 02 → 03 (build design, ready) → 04 (SUPERSEDED) → 05 (SUPERSEDED) → **06 rev-a (PROGRESS, re-cut plan) → rev-b (clean fix SHIPPED, handover)**. Master carries: HUD **gold pairs** (eval corpus) and the **two-mirror drift-map** (audio-base + strict-tweet/`avatarDataUri`). Meta (Master): two streams paying the identical base defect + the routing overhead is the corroborating case for the base-green-precheck §10 amendment (routed to DOCS-SORT).

LLMALS-HUD-SOW-06
