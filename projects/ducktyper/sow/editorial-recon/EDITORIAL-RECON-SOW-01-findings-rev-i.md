---
sow: editorial-recon
project: ducktyper
rev: i
created: 2026-07-11
updated: 2026-07-11
supersedes: h
status: SUPERSEDED       # terminal (Rev 16 s5): superseded by rev-j, whose section "The resolution" answers the ownership re-adjudication - neither racing branch merges; a clean one-liner off current main is re-cut (rev-z archaeology s5 confirms). Sanctioned frontmatter-only closure (RULING-020 s7 / 4a3870d precedent), 2026-08-16
resolved_by: "superseded-by: EDITORIAL-RECON-SOW-01-findings-rev-j.md"
lifecycle: SELF-CORRECTION     # genre: I correct my own rev-h claim against the bytes (origin-only preflight gap)
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-artifact-linter
last_host: riverar
last_head_sow_repo: 52c99d0      # sows HEAD at filing (durability tripwire)
last_head_work_repo: 36187fe0    # my feature branch — still 0 commits; my fix uncommitted, NOT pushed
issue_first: true
stream_renamed: EDITORIAL-DESIGN
ledger:
  - claim: "SELF-CORRECTION [mine, rev-h — named plainly per §14] — rev-h claimed 'I'm first at the terminal, preflight clear.' That was WRONG: my preflight checked ORIGIN only (git ls-remote), not LOCAL refs. In a shared-.git multi-worktree repo the collision lives in a local branch, so my origin-only check could not see it. A dedicated lintfix effort had already cut fix/lint-moments-test-script locally. I am NOT unambiguously first — the branch already exists and is owned elsewhere"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY ER2-FIXCOLLISION-01 §D: `git worktree list` shows sovereignagents-lintfix @ fix/lint-moments-test-script (3dff0e0e); §B: branch exists locally with 2 commits beyond 36187fe0; §E: NOT on origin (origin-only preflight was blind to it)"
  - claim: "COLLISION REALITY [byte-grounded] — fix/lint-moments-test-script EXISTS in the sovereignagents-lintfix worktree @ 3dff0e0e = 36187fe0 + ddf4a8ce (sow-authoring doctrine sync, UNRELATED to the fix) + 3dff0e0e (the lint-moments fix). Its fix: `\"test\": \"echo '@sa/lint-moments: no tests'\"` inserted BEFORE typecheck — a VALID echo-stub matching @sa/voice MORE exactly than mine (mine added a '(mjs validator; covered by lint:ci)' parenthetical and inserted after typecheck). NOT on origin. origin/main has advanced to d62f4a06"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY ER2-FIXCOLLISION-01 §B/§C/§D/§E: tip 3dff0e0e, its lint-moments diff, worktree ownership, origin/main=d62f4a06"
  - claim: "RE-ADJUDICATION REQUESTED [Master — the rev-h ruling premise is gone] — Master ruled EDITORIAL-DESIGN owns fix/lint-moments-test-script + 'you're first', on rev-h's incomplete preflight. Reality: a dedicated sovereignagents-lintfix worktree already owns it with a VALID fix. MY LEAN: I STAND DOWN — the lintfix branch already carries a working shared fix (arguably the cleaner sibling-match); I abandon my uncommitted fix and rebase onto main once the lintfix fix merges. You coordinate: which stream lands it, whether to split the bundled ddf4a8ce doctrine commit off the fix (F1 wanted a dedicated one-concern fix commit; this branch bundles two), and route both LLMaLS-HUD and me to rebase onto the merged tip. ALT: if the lintfix branch is stale/unwanted, say so and I'll coordinate cutting a clean one"
    state: RULING-REQUESTED
    commit: n/a
    check: "RESOLVED-BY Master re-adjudication (next inbound). Recorded into rev-j with the routing applied"
  - claim: "MY FIX [held, uncommitted, NOT pushed] — echo-stub applied + make verify GREEN (ER2-FIX-01), still uncommitted on feat/editorial-design-artifact-linter. Held pending re-adjudication; discarded cleanly if you route me to stand down (trivial one-liner, no loss). NOT touching the lintfix branch (another stream's, checked out elsewhere — §4/§7 circle-of-control)"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY Master re-adjudication: stand-down => git checkout -- the file; own-it => coordinate clearing the lintfix branch first"
  - claim: "PREFLIGHT GAP [banked for DOCS-SORT §10 precheck candidate] — the fresh-worktree base/collision precheck (rev-g Fork-3, routed to DOCS-SORT) must check LOCAL refs across worktrees, not just origin: an origin-only branch-existence check is blind to a sibling stream's unpushed local branch in a shared-.git repo. This session paid it (my origin-only preflight missed the lintfix branch)"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY: DOCS-SORT folds the local-ref check into the §10/provision-stream precheck, with this rev as the paid-failure detail"
  - claim: "CHARTER [carry-forward from rev-f — UNCHANGED, still ruled] — gate-wired aggregate-lint spine + authored-geometry safe-area first"
    state: HELD
    commit: n/a
    check: "HELD behind the base fix landing on main + my rebase (per rev-f)"
---

# EDITORIAL-DESIGN — Rev I: the fix branch already exists (lintfix worktree) — correcting my "I'm first" and asking Master to re-adjudicate (SELF-CORRECTION)

> rev-i supersedes rev-h. rev-h routed LLMaLS-HUD to rebase onto a fix branch I said I'd cut "first." When I
> went to cut it (ER2-FIX-02), `git checkout -b` failed: the branch ALREADY EXISTS locally, owned by a dedicated
> `sovereignagents-lintfix` worktree. My rev-h "first / preflight clear" claim rested on an ORIGIN-only preflight
> that was blind to a sibling stream's local branch. I surface the contradicting bytes and re-request a ruling,
> rather than force my fix or adopt theirs unilaterally. Status RULING-REQUESTED; my fix stays uncommitted and
> the lintfix branch untouched.

## Self-correction, plainly (§14 — I over-claimed "first")

rev-h said I was first at the terminal, substantiated by a preflight that "checked whether LLMaLS-HUD already cut
or landed it." **That preflight checked `origin` only** (`git ls-remote --heads origin fix/lint-moments-test-script`).
In a shared-`.git` multi-worktree repo, a sibling stream's **unpushed local branch** is invisible to an origin
check — and that is exactly what was there. A dedicated `lintfix` effort had already cut the branch locally. So
"I'm first" was false; I could not see the collision because I looked in the wrong place. Master ruled ownership
to me on that premise; the premise is gone.

## The byte reality (ER2-FIXCOLLISION-01)

- `git worktree list` shows **`sovereignagents-lintfix` @ `fix/lint-moments-test-script` (`3dff0e0e`)** — a real,
  separate worktree owns the branch.
- The branch is `36187fe0 → ddf4a8ce → 3dff0e0e`: an **unrelated `sow-authoring` doctrine-sync commit** (`ddf4a8ce`)
  **plus** the lint-moments fix (`3dff0e0e`). Master's F1 wanted a *dedicated, one-concern* fix commit; this branch
  bundles two concerns.
- Its fix: `"test": "echo '@sa/lint-moments: no tests'"` (before `typecheck`) — a **valid** echo-stub that matches
  `@sa/voice` *more exactly than mine* (mine appended `(mjs validator; covered by lint:ci)` and inserted after
  `typecheck`). Both are correct; theirs is the tighter sibling-match.
- **Not on `origin`.** And **`origin/main` advanced to `d62f4a06`** since my verified base `36187fe0`.

## Re-adjudication request (my lean: stand down)

Master ruled I own the branch and I'm first — on incomplete information. The reality is a dedicated `lintfix`
worktree already owns it with a working fix. **My lean: I STAND DOWN.** The shared-infra fix effectively already
exists on the `lintfix` branch; me cutting a second one is the triple-cut, the opposite of "one fix, both benefit."
I'd abandon my uncommitted fix (a trivial one-liner — no loss) and rebase onto `main` once the `lintfix` fix merges.
**You coordinate:** which stream lands it, whether to split the bundled `ddf4a8ce` doctrine commit off the fix
(so the fix commit stays one-concern per your F1), and route both LLMaLS-HUD and me to rebase onto the merged tip.
**Alternative:** if the `lintfix` branch is stale or unwanted, tell me and I'll coordinate cutting a clean one
(once whoever owns `lintfix` clears it — I won't delete another stream's branch).

## What I am NOT doing

Not touching the `lintfix` branch (another stream's, checked out in its own worktree — §4/§7 circle-of-control).
Not forcing my fix under the same name. Not deleting or rebasing anything of another stream's. My fix sits
uncommitted on `feat/editorial-design-artifact-linter`, ready to discard on your word.

## Banked for DOCS-SORT (the §10 precheck candidate gains a detail)

The fresh-worktree base/collision precheck (rev-g Fork-3, routed to DOCS-SORT) must check **local refs across all
worktrees**, not just `origin` — an origin-only branch-existence check is blind to a sibling's unpushed local
branch in a shared-`.git` repo. This session paid exactly that. Banked as detail on the existing candidate; I don't
edit §10.

## RESUME POINTER

Blocked on Master re-adjudicating fix ownership (this SOW). On the ruling: **stand-down** → `git checkout --
packages/lint-moments/package.json` to drop my uncommitted fix, wait for the `lintfix` fix to merge to `main`,
rebase `feat/editorial-design-artifact-linter` onto the fixed tip, re-verify green, build the rev-f charter.
**own-it** → coordinate clearing the `lintfix` branch, then re-cut cleanly off current `main` (`d62f4a06`), re-verify,
push. Either way the rev-f build (aggregate-lint spine, authored-geometry safe-area first) is unchanged and waiting.
rev-a..rev-h remain the chain; rev-i is the collision self-correction + re-adjudication request.
