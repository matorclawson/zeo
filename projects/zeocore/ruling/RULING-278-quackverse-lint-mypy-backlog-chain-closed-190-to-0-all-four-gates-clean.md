---
ruling: "278"
title: "quackverse-lint-mypy-backlog chain CLOSED: mypy-strict driven from 190 to 0 errors across a 29-round history (this session: rounds 27-29, a five-plus-two stream parallel fan-out, 190 to 9 mechanically, then examples/toolkit_usage.py rewritten against the current Doctrine-v3 tools API to close the final 9 by design decision rather than carve-out). All four gates independently re-verified by Master fresh, from a clean anchor on origin/main (aba5f78b), after every merge: make lint 0 errors, make typecheck 0 errors across 442 source files ('Success: no issues found'), make test-fast/make test 1995 passed / 4 skipped / 0 failed, coverage 90.24 percent against a 90 percent floor. Zero file collisions across the entire parallel fan-out (seven file-disjoint clusters landed sequentially, each rebased and re-gated independently before merge). This ruling closes the lint-mypy-backlog chain's own standing charter -- there is no more backlog to charter -- and records the operating pattern (partition by file, spawn in parallel, gate and merge sequentially, verify independently before trusting any citation) as the one to reach for again if new mypy-strict debt accrues"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator directive, 2026-08-17: drive quackverse to 0 errors in typecheck, linter, and tests, and be aggressive about parallelizing stream work to get there"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse origin/main HEAD resolves to a descendant of aba5f78b; make lint, make typecheck, make test-fast, and make test all pass with 0 non-floor errors when run fresh from that HEAD; any future regression against this state is a new defect to diagnose, not evidence this ruling's own verification was wrong"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-278 — quackverse-lint-mypy-backlog chain closed: 190 → 0, all four gates clean

## 0 — what this ruling closes

This session opened with `quackverse` main at 190 mypy-strict errors (round 26's own
closeout state, SOW-60) and an explicit operator directive: drive typecheck, lint, and
tests to zero, and be aggressive about parallelizing to get there. This ruling records
that the directive is met, in full, independently verified — not a stream's own citation,
not an assumption from arithmetic, but four gates run fresh by Master on a clean-anchored
`origin/main` after every single merge this session performed.

## 1 — the operating shift: serial rounds to file-disjoint parallel fan-out

Rounds 1–26 (prior sessions) worked this backlog one stream at a time, each round
chartered narrowly by a preceding ruling. This session changed that shape on direct
operator instruction ("you need to be more aggressive with the number of little claudes
you are spawning"): Master partitioned the ~190-error surface by **file**, not by mypy
error-code alone (error-code-only partitioning risks two streams editing the same file
under different codes and colliding at merge time; file-disjoint partitioning makes
collision structurally impossible regardless of how many streams run at once), verified
the partition was exhaustive and non-overlapping by diffing it against the live
`make typecheck` file list before spawning anything, then spawned every cluster's stream
concurrently rather than waiting for each to finish before starting the next.

Nine streams ran this session, across three waves:

**Wave 1 (round 27, single stream, exploratory)**: a 1B live trial-and-revert plus a
fresh recon — spawned first per the chain's own prior closeout (SOW-60 §5), before the
scale of what could be parallelized was clear.

**Wave 2 (round 28, five streams, concurrent)**: `core-adapters`, `github`,
`google-drive`, `llms`, `pandoc-misc` — each a file-disjoint cluster of the 190-error
surface, sized 26–45 findings, spawned in a single batch once Master's own file partition
was verified exhaustive.

**Wave 3 (round 29, two streams, concurrent)**: `google-mail` (the one cluster wave 2 had
reserved-but-not-actually-covered, discovered when round 27's own 1B trial turned out to
live in `google/drive/` not `google/mail/`) and `authorized-bugs` (executing four fix
shapes Master had already adjudicated in RULING-277, no further diagnosis needed).

**Final act (unnumbered, this ruling's own trigger)**: a standalone rewrite of
`examples/toolkit_usage.py` against the current Doctrine-v3 `quack_core.tools` API, closing
the one file RULING-277 §4 had correctly scoped out of the mechanical chain as needing a
design decision rather than a mypy patch — decided here as "rewrite, not remove," since the
operator's own directive was unconditional zero, not zero-with-a-documented-exception.

## 2 — landing discipline held throughout: gate, merge, gate again, push, only then next

Every one of the eight landed branches (round27's own 1B trial was archived unmerged,
superseded by round28-drive's independent duplicate fix) went through the same sequence,
run personally by Master, never delegated and never taken on a stream's own citation:

1. Anchor into the branch worktree, confirm `git status --short` clean.
2. Fetch `origin/main`, rebase the branch onto it if `main` had moved since the branch was
   cut (true for every branch after the first in each wave, since merges were sequential).
3. Run all four gates fresh on the rebased branch: `make lint`, `make typecheck`,
   `make test-fast`, `make test` (coverage). Record exact numbers.
4. Return to the main worktree, re-fetch to confirm no drift, `git merge --no-ff`.
5. Run all four gates again, post-merge, on `main` itself — confirming byte-identical
   numbers to step 3, not merely trusting the merge was clean because it applied without
   conflict.
6. Re-fetch once more immediately before `git push origin main`, to catch any drift in the
   window between steps 4 and 6.
7. Archive the landed branch (`git tag archive/integrated/...`, pushed), remove its
   worktree, delete its local ref only after independently confirming
   `git merge-base --is-ancestor <branch> main` — never trusting `git branch -d`'s own
   heuristic alone, which is known to warn falsely after a rebase moves the local branch
   ahead of its stale remote-tracking ref (observed and worked around this session for
   three branches).

Every one of these merges was clean — zero conflicts, confirming the file-partition was
genuinely disjoint every time, across all seven round-28/29 clusters plus the final
rewrite. Typecheck deltas stacked exactly as arithmetic predicted at every step (190→176→
140→114→72→29→14→9→0), which is itself independent confirmation that no two streams
silently touched the same finding.

## 3 — final verified state

Run fresh, this ruling's own filing, from `origin/main` at `aba5f78b`, clean tree,
`git rev-parse HEAD` and `origin/main` both resolving identically before measuring:

| gate | result |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | **0 errors — "Success: no issues found in 442 source files"** |
| `make test-fast` | 1995 passed / 4 skipped / 0 failed |
| `make test` (coverage) | 90.24%, floor 90% (up from 90.08% at session start — every fix this session was either coverage-neutral by construction or added a targeted regression test for a newly-guarded branch, never a coverage regression) |

Zero errors, zero failures, floor cleared with margin. This is the operator's own directive,
met exactly as stated.

## 4 — what this ruling does not claim

- Does not claim mypy-strict debt can never recur — new code merged in the future can
  reintroduce findings. This ruling records a point-in-time state, verified at that point,
  not a permanent guarantee.
- Does not retroactively re-litigate any individual round's own fix idiom choices — those
  are each already recorded in their own SOW and, where relevant, RULING-277's own
  adjudication. This ruling is a closeout record, not a re-review.
- Does not claim `examples/toolkit_usage.py`'s rewrite is the only possible correct design
  — it is A correct, behaviorally-verified (the stream that wrote it actually ran the
  rewritten example against a real fixture, and Master independently re-ran it before
  merging) design that preserves the original example's teaching intent as closely as the
  current API allows, per RULING-277 §4's own instruction once Master decided rewrite over
  removal.
- Does not close `quackverse-lint-mypy-backlog` as a stream *name* permanently — if new
  mypy-strict debt accrues, a future session may reopen this exact chain. What closes here
  is the specific 190-error backlog this session inherited.

## 5 — reception, and the pattern to reuse

1. No further round of `quackverse-lint-mypy-backlog` is owed — the backlog this chain
   existed to clear is cleared.
2. If new mypy-strict findings accrue in the future (a dependency upgrade tightening
   inference, new code merged without local typecheck, etc.), the operating pattern this
   ruling records (§1/§2 — file-disjoint partition, verify exhaustiveness before spawning,
   parallel fan-out, sequential gate-merge-gate-push per branch, archive don't delete) is
   the one to reach for again, not a return to one-stream-per-round serial rounds.
3. `examples/toolkit_usage.py`'s design (§3 of RULING-277's own citation, now superseded in
   fact by the landed rewrite) should be treated as the current reference pattern for any
   future Doctrine-v3 tool-authoring example in this repo.

— MASTER (quackverse), 2026-08-17
