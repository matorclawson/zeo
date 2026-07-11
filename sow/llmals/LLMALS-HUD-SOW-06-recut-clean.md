---
sow: llmals-hud
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: SOW-05 (LLMALS-HUD-SOW-05-routing-correction.md)   # SOW-05's "EDITORIAL-DESIGN owns the merge" routing is itself superseded here. SOW-05 stays (append-don't-revert), marked SUPERSEDED
status: PROGRESS          # actively re-cutting the clean single-concern fix. Becomes SHIPPED (rev-b) once committed + make verify green
lifecycle: DECISION-RECORD # genre: records the final race resolution + Master's re-cut-clean routing
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: "TO BE CUT: a FRESH worktree off LIVE origin/main for the clean fix (branch fix/lint-moments-clean). My FEATURE worktree (sovereignagents-llmals-hud) resumes post-merge; the throwaway lintfix worktree + poisoned branch get removed after the clean fix merges"
branch: fix/lint-moments-clean   # FRESH name — NOT fix/lint-moments-test-script (poisoned: exists locally on the stale bundled base)
last_host: riverar
last_head_sow_repo: 9b9e66d      # sows HEAD after the SOW-04-marking commit; reconfirm at this rev's commit
last_head_work_repo: "LIVE origin/main at cut — read via `git fetch && git rev-parse origin/main` at branch time; NOT the d62f4a06 quoted in Master's message (trunk is busy; content-address over memory, §SHARED-MAIN)"
issue_first: true
# Routing moved AGAIN. Neither existing lint-moments fix merges: mine (3dff0e0e) is
# bundled (rides ddf4a8ce, DOCS-SORT skill-sync) + off a stale base (36187fe0); and
# EDITORIAL-DESIGN stood down (dropped their uncommitted fix; their origin-only
# preflight was blind to my LOCAL branch). Master routed ME to re-cut a clean,
# single-concern one-line fix off LIVE origin/main on a fresh branch. I own it this time.
ledger:
  - claim: "clean-lint-moments-fix — re-cut the no-op `test` echo-stub as a SINGLE-CONCERN commit off LIVE origin/main on a fresh branch (fix/lint-moments-clean), replacing the bundled+stale 3dff0e0e. One line only (no ddf4a8ce passenger), current base. Same echo-stub as the @sa/voice / @sa/render-remotion siblings."
    state: PROGRESS
    commit: none
    check: "none yet — WILL BE (rev-b, SHIPPED): make verify green on fix/lint-moments-clean @ <clean sha> (rc 0, pre-push gates pass), single-file diff (+1 line in @sa/lint-moments/package.json), base = live origin/main"
    gate: "make verify"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-06: re-cut clean — supersedes SOW-05, PROGRESS)

> The routing moved again. SOW-05 said "EDITORIAL-DESIGN owns the merge, I rebase
> onto theirs." **Neither existing fix merges** — mine is bundled+stale, theirs was
> dropped. Master routed **me** to re-cut a clean single-concern fix off **live**
> `origin/main`. This rev records that resolution and the plan; a rev-b marks it
> SHIPPED once the clean commit is verified green.

## A. Why neither existing fix merges (the collision's final shape)
When EDITORIAL-DESIGN went to cut `fix/lint-moments-test-script`, `git checkout -b` failed — **the branch already existed locally: mine, at `3dff0e0e` in the lintfix worktree.** Their origin-only preflight was blind to my local branch. Investigating, they found my `3dff0e0e` unmergeable as-structured:
1. **Bundled** — my branch is `36187fe0 → ddf4a8ce → 3dff0e0e`; `ddf4a8ce` is DOCS-SORT's skill-sync doctrine commit, an unrelated passenger that shouldn't ride a lint-moments fix branch (Master's F1 ruling wanted one concern).
2. **Stale base** — off `36187fe0`; `origin/main` has since advanced.
EDITORIAL-DESIGN correctly **stood down** (dropped their uncommitted fix, touched nothing of my branch). So both existing attempts are non-artifacts: theirs reverted, mine committed-but-unmergeable.

## B. The clean re-cut (Master's ruling — what I'm doing)
1. **Fresh branch off LIVE `origin/main`** — read the live ref at branch time (`git fetch && git rev-parse origin/main`), do NOT branch off the `d62f4a06` SHA quoted in the message (the trunk is busy; **content-address over memory**, §SHARED-MAIN — the discipline this whole session keeps paying for).
2. **Fresh branch name** `fix/lint-moments-clean` — NOT `fix/lint-moments-test-script` (poisoned: exists locally on the stale bundled base).
3. **Only the one line** — the echo-stub `"test": "echo '@sa/lint-moments: no tests'"` (sibling form), single concern, no passenger.
4. **Verify `make verify` green** on the fresh branch, push, bring the commit to Master. He merges once; both streams rebase onto the clean tip.

## C. `3dff0e0e` disposition
Stays **local** as corroboration until the clean fix merges (reference for the exact stub form, and the second-instance confirmation the defect is real). Once the clean commit is on `main`: `git worktree remove` the throwaway `lintfix` worktree and delete the local `fix/lint-moments-test-script` branch (mine, so I may — unlike EDITORIAL-DESIGN, who correctly wouldn't). Not before — keep it referenceable until the clean one lands.

## D. Why me, not EDITORIAL-DESIGN
They already stood down and dropped their fix; re-routing them would re-open the race. I have the working stub committed (just bundled/stale), so re-cutting it clean off live main is the smallest move — extract the one line onto a fresh branch. One stream cuts one clean commit; I'm it.

## E. Resume plan (post-merge — unchanged from SOW-03 §D / SOW-05 §D)
On Master's confirmation that the clean fix merged to `main`: (1) rebase `feat/llmals-hud` onto the clean tip; (2) re-baseline `make verify` green (attributable-clean); (3) `git worktree remove` the `lintfix` worktree + delete the poisoned local branch; (4) build `hudSuggestionProvider` per **SOW-03 §D** — injection (`{ videoSchema }`), one-call, walker jsonSchema (dep-free), `videoSchema.parse` validator, `video:`-block emit; three must-NOTs (no IR/JSON, no `avatarDataUri`, no hardcoded vocab); compose-from-prose-only system instruction; (5) dual-parse + sample render. EVAL holds on HUD gold pairs (Master carries).

## F. Chain & carried items
SOW-01 → 02 → 03 (build design, ready) → 04 (my fix, SUPERSEDED) → 05 (EDITORIAL-DESIGN-owns-merge, **SUPERSEDED** by this) → **06 (re-cut clean off live main; I own the clean commit)**. Master carries: HUD **gold pairs** (eval corpus) and the **two-mirror drift-map** (audio-base + strict-tweet/`avatarDataUri`). Meta banked (Master): two streams paying the identical base defect + the routing overhead is the corroborating case for the base-green-precheck §10 amendment (routed to DOCS-SORT) — a provision-time precheck would have turned two fix-cycles-plus-a-race into one escalation.

LLMALS-HUD-SOW-06
