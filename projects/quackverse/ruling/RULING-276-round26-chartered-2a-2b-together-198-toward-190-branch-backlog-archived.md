---
ruling: "276"
title: "quackverse-lint-mypy-backlog round 26 chartered: 2A (MockRequest cast, 5 findings / 1 file, test-only) and 2B (Protocol covariant R, 3 findings / 3 files, production) together, per RULING-274 s2's own stated preference that these two genuinely-new-but-small idioms be reviewed together, isolated from the assert-based round 25. Both sites independently re-verified against live source before chartering, matching SOW-56/RULING-274's account exactly. Expected delta 198 to ~190. 1B (join_path coercion) remains explicitly NOT chartered -- still needs a live trial-and-revert first, per RULING-274 s2 and SOW-56 s7, unchanged by this ruling. Separately records this session's branch-backlog cleanup, executed directly by Master as a trunk-adjacent operation (not stream work): four fully-merged local branches (round22/23/24/25-strict) archived by pushed tag (archive/integrated/...), their worktrees removed, and their now-redundant local branch refs deleted after independently confirming each was a true ancestor of main via merge-base -- no remote branch deleted, no force-push used, nothing irreversible"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator directive, in-session 2026-08-16: drive quackverse mypy-strict to 0 errors, and safely merge/archive branches not in use"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "the round26 stream's SOW cites RULING-276; typecheck on the round26 branch shows a verified count (expect ~190, report the actual number rather than assume it) before any incidental-finding adjustment; test-fast and coverage gates re-run and reported; the branch lands on main per RULING-275's now-standing condition (manual four-gate verification pre- and post-merge, since no automated push-time gate exists in this repo), and the closeout SOW records archive-not-delete for the landed branch"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-276 — round 26 chartered: 2A + 2B together (198 → ~190); branch backlog archived and cleaned up

## 0 — gates re-verified live before chartering, and the branch backlog audited before touching anything

Per this chain's own standing discipline, before chartering: re-ran `make typecheck` fresh on
`quackverse` `main` (HEAD `5ab37264`, the round-25 merge landed this session): **198 errors / 73
files**, matching RULING-275/SOW-58's own post-landing citation exactly.

**Branch backlog, per the operator's own directive this session** ("safely merge your branches
and archive those that you aren't using" — `main`, `round22-strict`, `round23-strict`,
`round24-strict`, `round25-strict` all listed as live local branches/worktrees): audited each
before touching anything.

`[BYTES-READ: git merge-base --is-ancestor <branch> main, run individually for all four —
round22-strict (14e44d21), round23-strict (68443ce0), round24-strict (3afae545), and
round25-strict's local tip (f2b8af93, post-rebase, distinct from the pushed remote ref at
8c0444e2 but independently confirmed merged the same way) — all four returned true: fully merged,
safe to archive.]`

**Action taken** (a Master-level trunk-adjacent operation — tagging and worktree/branch cleanup,
not code execution — performed directly, not delegated):

- Tagged each at its branch tip: `archive/integrated/quackverse-lint-mypy-backlog-round22-strict`
  through `-round25-strict` (round25's tag already existed from this session's own earlier
  landing). Pushed all tags to `origin` — confirmed via push output (`* [new tag]` for each).
- Removed all four branch worktrees (`.claude/worktrees/lint-mypy-round22/23/24-strict`,
  `round25-strict` already removed earlier this session) — `git worktree list` now shows only the
  `main` worktree.
- Deleted the four now-redundant **local** branch refs via `git branch -d`/`-D` (only after
  independently confirming each via `merge-base --is-ancestor`, not merely trusting `-d`'s own
  remote-tracking heuristic, which refused `round25-strict` on a stale remote-tracking comparison
  even though the local tip was genuinely merged — verified directly before overriding with `-D`).
- **What was NOT done, deliberately**: no remote branch was deleted (`git push origin --delete`
  or `:refspec` — still hook-denied outright, and archive-before-delete doctrine reserves that for
  the operator regardless). No force-push. No tag deleted or overwritten. The four `origin/
  quackverse-lint-mypy-backlog/round*-strict` remote refs and their now-attached archive tags
  remain exactly as pushed — fully recoverable, nothing irreversible.

Local `quackverse` now carries exactly one branch, `main`, matching `origin/main`.

## 1 — round 26 chartered: 2A + 2B together

Per RULING-274 §2's own stated preference — these two clusters were held out of round 25
specifically so they could be "reviewed together, in isolation from the assert-based round" — and
independently re-verified against live source before chartering (not re-derived from SOW-56's
account alone):

**2A — `MockRequest`-vs-`Request[State]` cast (5 findings / 1 file, test-only)**

`quack-core/tests/test_http/test_auth.py:27,41,57,73,89` — confirmed live: five structurally
identical `class MockRequest: def __init__(self): self.headers: dict[str, str] = {}` local mock
classes, one per test function (`test_require_bearer_no_auth_configured` and four siblings).
`require_bearer(request: Request, cfg: HttpAdapterConfig) -> None` (`adapters/http/auth.py`)
accesses only `request.headers.get("Authorization")`. Fix: `cast("Request[Any]", request)` at
each of the 5 call sites, or `# type: ignore[arg-type]` — either uniform, zero production touch,
coverage-neutral.

**2B — Protocol invariant-`R` variance (3 findings / 3 files, production)**

`mail/protocols.py` (`GmailRequest`), `drive/protocols.py` (`DriveRequest`),
`mail/utils/api.py` (`APIRequest`) — confirmed live: all three declare `class XRequest(Protocol
[R])` with exactly one method, `def execute(self) -> R: ...`, `R` used only in return position.
Fix: add `covariant=True` to each file's own `R = TypeVar("R")` declaration — zero runtime effect,
production-only, coverage-neutral (Protocol definitions aren't directly covered).

**Fix idioms**: two distinct, both new to this chain, neither an assert — a `cast`/`type: ignore`
at 2A's five call sites, a `covariant=True` flag at 2B's three `TypeVar` declarations. Both
independently confirmed uniform and safe by SOW-56's own site-by-site trace (§3/§4 of that SOW),
re-confirmed here by direct read of the current source above. Expected delta: **198 → ~190** (8
findings cleared — 5 + 3, no incidental clearances assumed; **the executing stream must re-check
each site for an adjacent-finding surprise before finalizing scope**, per this chain's own
25-round standing practice, and report the actual delta).

## 2 — 1B remains NOT chartered

The `join_path` duck-typed-ternary coercion pair (`drive/operations/download.py:48`,
`drive/service.py:281` — 2 findings / 2 files, production) is unchanged from RULING-274 §2: traced
and reasoned as lower-risk than an assert, but not yet live trial-tested, per SOW-54's own bar for
a new idiom shape. Not folded into round 26 — a future round should run the trial-and-revert
first, per RULING-274 §2's own instruction, before chartering it.

## 3 — the manual-gate condition (RULING-275) carries forward unchanged

Per RULING-275 §3/§4 (in force, corroborated independently by a `zero-employee` Master relay this
session): `quackverse` has no automated push-time or CI gate. Trunk merge/push is permitted for
this seat, conditioned on running all four gates manually — on the round-26 branch pre-merge and
on `main` again post-merge — before pushing. This condition does not relax as the error count
drops; it stays in force until this repo has an equivalent automated net.

## 4 — sibling-seat isolation, held throughout

`ps aux`/`git status --short` checked in both `org` and `quackverse` before any action, consistent
with every ruling in this chain this session.

## 5 — what this ruling does not do

- Does not execute round 26 — chartering grants scope; a `zeo-stream` spawn, scoped to this
  ruling's §1 site list, is the next act.
- Does not charter 1B — still needs a live trial-and-revert first, per §2.
- Does not delete any remote branch — archive-before-delete doctrine and the hook's own standing
  deny both reserve that for the operator.
- Does not set a new target beyond RULING-234's own "typecheck runs clean" (0 errors) — round 26
  is one more step toward it, not the last one; 1B and whatever surfaces after round 26 remain.

## 6 — reception, and the next act

1. Spawn `quackverse-lint-mypy-backlog` round 26 as a `zeo-stream`, scoped to this ruling's §1
   site list (2A + 2B), with explicit instruction to re-check for adjacent-finding surprises and
   report the actual post-fix delta.
2. Round 26 gates on its own branch, rebases onto current `origin/main`, gates again, merges
   `--no-ff` from the main-holding tree, **gates a third time on `main` manually** (§3 — no
   automated net exists), then pushes. Archive-not-delete its branch on landing, per this
   session's own established convention.
3. A follow-up ruling or closeout SOW records the merge and re-measures all four gates fresh.
4. 1B remains available once trial-tested. Whatever remains in the 190-ish range after round 26
   needs its own fresh recon — this chain does not assume the remaining surface's shape without
   re-deriving it, same discipline as every prior round.

— MASTER (quackverse), 2026-08-16
