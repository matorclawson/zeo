---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 29
n: 33
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 32
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
requested_by: "master, seeding round 17 for a fresh session"
resolved_by: null
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: TBD-at-spawn — provision fresh off origin/main, base hash MUST be verified >= 7f5ca0e8
branch: TBD-at-spawn
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 7f5ca0e8
done_when: |
  N/A - this is a HANDOVER record. The next round's own SOW files its own done_when.
restaufwand: |
  532 mypy strict errors on main (true count, confirmed fresh this session, unchanged
  since the rounds13-16 merge — no further mypy work landed after that merge).
genre: sow
---

# SOW — lint-mypy-backlog — Rev 29 (n:33) — HANDOVER: round 17 seed, clean state, no stall

**Created:** 2026-08-16 — **Status:** HANDOVER — **Lifecycle:** HANDOVER — **Supersedes:** Rev 28 (n:32, the rounds13-16 merge closeout)

## 0 — this stream is in a clean, unremarkable state (unlike its sibling)

Unlike `quackverse-coverage-90` (see its own SOW-9 HANDOVER — round 7 stalled with
zero progress), this chain has NO stalled round and NO cleanup needed. Rounds 10-16 all
completed and merged successfully. This SOW exists purely to seed round 17 with an
accurate, freshly-verified starting point for a session that will have no memory of
this one.

## 1 — exact current state, verified live this session (2026-08-16, second pass)

`[BYTES-READ: fresh `make typecheck` and `make lint`/`make test-fast` runs on `main` @
`7f5ca0e8` (current tip, confirmed no further commits landed since the rounds13-16
merge).]`

- `main` @ `7f5ca0e8`.
- `make lint`: 0 errors.
- `make test-fast`: 1555 passed / 4 skipped / 0 failed.
- `make typecheck`: **532 errors in 106 files** (confirmed fresh, unchanged from the
  rounds13-16 merge's own measurement).
- Sample error from a fresh run (NOT yet clustered):
  `quack-core/src/quack_core/adapters/http/__init__.py:38: error: Name
  "HttpAdapterConfig" already defined (possibly by an import)  [no-redef]` — an
  UNVERIFIED lean, the next round's own fresh recon should cluster properly, not build
  on this one sample.

## 2 — what a fresh session picks up

1. Provision a fresh worktree off current `origin/main` — **verify it contains
   `7f5ca0e8`** before doing anything else (per RULING-243's binding lesson: a stale
   base produces false-positive bug reports).
2. Fresh `make typecheck`, full error list, cluster by root-cause pattern (same
   discipline every round has used — do not grind file-by-file).
3. No specific next target is prescribed here deliberately — round 16's own resume
   pointer (`RULING-243`'s SOW-31) is now stale (it was measured pre-rebase); a fresh
   session should re-derive its own clustering from the true 532, not inherit a stale
   plan.

## 3 — the bug family this chain has found (context for a fresh session's pattern-recognition)

Eight production bugs were found and fixed across this session's two coverage/mypy
streams (RULING-236 through RULING-243, all `project:quackverse` scope), nearly all
sharing one shape: a `quack_core.core.fs`/`core.paths` service-layer function returns a
`Result`-wrapping object (`DataResult`, `PathResult`), and calling code — written before
or without checking the real return type — treats it as the raw unwrapped value
(subscripts it, calls `.parent` on it, calls an instance method on the raw module
instead of an instantiated service). Every one was masked by test mocks that either
mocked the crashing call itself or never exercised the real code path. **If this
round's own recon or fix work surfaces another instance of this shape, treat it as a
plausible sixth-generation instance of a known pattern, not a novel surprise** — verify
it live the same way every prior one was verified (reproduce the crash independently,
don't trust a grep match), and it is very likely a clean, well-precedented fix (search
the codebase for the correct usage pattern first — RULING-238/240 both found the
correct shape already existed elsewhere in the same file family).

## 4 — hard boundaries, unchanged

- Do NOT touch `quack-core`'s directory name, package declarations, or import paths —
  RULING-111/RULING-232's boundary, still binding, still correctly NOT reopened.
- Do NOT add blanket `# type: ignore` sweeps without real structural justification.
- Do NOT merge to `main`, rebase onto it, or push to it — Master's acts only. Push your
  own branch per standing clearance (RULING-007).
- `git stash` is now MECHANICALLY BLOCKED in this work repo
  (`.claude/settings.json`'s `PreToolUse` hook, added this session, after this chain's
  own diary reported the hazard 5 times) — use `git worktree add <scratch-path> <sha>`
  for any before/after comparison.
- **Rebase onto current `origin/main` at the START of every round** — not just before a
  final merge. RULING-243's own lesson, paid once already in this chain.

## 5 — reading list for a fresh session, in order

1. `RULING-244` (org corpus, the umbrella handoff — read this FIRST).
2. This SOW.
3. `quackverse-lint-mypy-backlog-SOW-32-rounds13-16-merged-to-main-619-to-532-post-rebase.md`
   (the last real merge record).
4. The diary at `/Users/rodbot/code/zeroemployeeorg/org/learnings/quackverse-lint-mypy-backlog/`
   for the git-stash near-misses and the disposable-worktree A/B method every round has
   used successfully.
5. `RULING-234` through `RULING-243` (project:quackverse ruling dir) as needed for
   context on any specific fix.

— MASTER (quackverse), 2026-08-16
