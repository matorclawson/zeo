---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: none          # new numbered doc SOW-04; the infra sub-task from SOW-03 §A. SOW-01/02/03 stand
status: SUPERSEDED  # SUPERSEDED-BY SOW-05 (routing corrected: EDITORIAL-DESIGN owns the merged fix; 3dff0e0e is corroboration)
lifecycle: HANDOVER       # genre: hands the commit up to Master for merge
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-lintfix   # THROWAWAY fix worktree (isolated per §A routing); to be removed post-merge. My FEATURE work resumes on the llmals-hud worktree
branch: fix/lint-moments-test-script   # the isolated infra branch (NOT feat/llmals-hud — §A routing: fix stays off the feature branch)
last_host: riverar
last_head_sow_repo: 34bdda2            # sows HEAD after SOW-03; reconfirm at this rev's commit
last_head_work_repo: 3dff0e0e6b4e670a8c3438081c0586ad46b518b8   # the fix commit — LOCAL on fix/lint-moments-test-script, NOT pushed (durability note in §C)
issue_first: true
# The §A baseline blocker (SOW-03) is FIXED. One-line no-op test script added to
# @sa/lint-moments (mirrors @sa/voice / @sa/render-remotion siblings), on an
# isolated branch off current origin/main (ddf4a8ce), make verify green. Handed to
# Master for merge to main. On merge: rebase feat/llmals-hud, re-baseline, build.
ledger:
  - claim: "lint-moments-noop-test-script — add the no-op `test` script to @sa/lint-moments/package.json so the workspace-wide `npm test` (make verify) completes instead of dying on Missing script. Honest form: declares 'no tests' (true), not a false green. Matches the @sa/voice / @sa/render-remotion sibling pattern. One line, minimal diff (+1)."
    state: SHIPPED
    commit: sovereignagents-platform@3dff0e0e
    check: "make verify green on fix/lint-moments-test-script @ 3dff0e0e — rc 2→0, '✓ verify complete: pre-push gates pass'; the @sa/lint-moments test script now runs, no 'Missing script'. (Baseline on the untouched fork was rc=2 solely on this defect; TS=0, no-unsafe=0, lint green.)"
    gate: "make verify (the §6a mandated gate, run to completion)"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-04: baseline blocker FIXED — handover to Master for merge)

> The SOW-03 §A blocker is fixed. `@sa/lint-moments` was missing a `test` script,
> so `make verify`'s workspace-wide `npm test` died on it — blocking every stream's
> baseline. Master ruled Option 1 (no-op test, isolated infra commit off `main`).
> Done: commit `3dff0e0e`, `make verify` green. Handed up for merge to `main`.

## A. What shipped
One line added to `packages/lint-moments/package.json` scripts: `"test": "echo '@sa/lint-moments: no tests'"`, inserted between `lint:ci` and `typecheck` (em-dash in `typecheck` untouched — the edit anchored on the key only). Applied via a sandbox-proven, anchored, idempotent, JSON-validated script; minimal diff (`+1` line). `make verify` on `fix/lint-moments-test-script @ 3dff0e0e` runs to completion green (`✓ verify complete: pre-push gates pass`) — the exact gate that was `rc=2` on the untouched fork now passes, because the `@sa/lint-moments` test script runs instead of being missing.

## B. The handover (Master's next step)
Per the §A routing, the fix is an **isolated infra commit off current `origin/main` (`ddf4a8ce`)** on `fix/lint-moments-test-script` — **not** on `feat/llmals-hud` (kept one-concern). **Requesting: merge `3dff0e0e` to `main`.** It's a one-line, convention-matching, zero-risk unblock of a shared-infra gate that blocks every stream's attributable baseline.

## C. Durability question (Master's call)
The fix is committed **LOCAL** at `3dff0e0e` — **not pushed** (a code-branch push is gated on Master, §4). Given a console was lost mid-session, a local-only commit is a durability risk. **Shall I push `fix/lint-moments-test-script` to origin** (so it survives + you merge from origin), **or will you merge it locally?** I don't push a code branch without your clearance.

## D. Resume plan (post-merge — my feature stream)
On your merge of `3dff0e0e` to `main`: (1) rebase the `feat/llmals-hud` worktree onto the fixed `main` tip; (2) re-baseline `make verify` green (attributable-clean); (3) `git worktree remove` the throwaway `lintfix` worktree; (4) build `hudSuggestionProvider` per **SOW-03 §D** — injection (`{ videoSchema }`), one-call, walker jsonSchema (dep-free), `videoSchema.parse` validator, `video:`-block emit; the three must-NOTs (never emit IR/JSON, never emit `avatarDataUri`, never hardcode vocab); the compose-from-prose-only system instruction. EVAL still holds on HUD gold pairs (Master carries).

## E. Chain
SOW-01 (gate → Option A) → SOW-02 (design → one-call + bounded-composition, ruled) → SOW-03 (baseline blocker + build-recon resolved) → **SOW-04 (blocker fixed, handover)**. Two Master coordination items still carried: HUD gold pairs (eval corpus), the two-mirror drift-map (audio-base + strict-tweet/`avatarDataUri`).

LLMALS-HUD-SOW-04
