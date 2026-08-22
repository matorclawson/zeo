---
ruling: "234"
title: "Intake 2026-08-16-close-the-remaining-repository-wide-validation-failures-after converted: its typecheck/restructure premise is stale (RULING-111's Option D already restored full mypy scope on main, config-only, no restructure) — the 842 live mypy errors are ordinary lint/mypy-backlog work, assigned as quackverse-lint-mypy-backlog's next round; the coverage gap (75.45% vs 90%) is a distinct root cause (test authorship, not lint/types) and charters a new stream, quackverse-coverage-90; repo-restructure stays named, unspawned debt exactly as RULING-111 s1 and RULING-232 (N999) already left it"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: intake/2026-08-16-close-the-remaining-repository-wide-validation-failures-after.md
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse-lint-mypy-backlog's next filed SOW cites RULING-234 and scopes a mypy-error round; quackverse-coverage-90's first filed SOW cites RULING-234 as requested_by and RULING-228 s6's spawn convention; neither stream's filing claims or attempts a quack-core directory rename"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter. Also names, without resolving, a pre-existing RULING-232 mint collision (two same-number files, both project:quackverse) flagged by ruling-index.md as needing a human look — not this ruling's decision to make, surfaced per s5."
---

# RULING-234 — the intake's diagnosis was half right and half stale; ruled on live bytes, not the intake's prose

## 0 — the intake, and what it got right vs wrong

`[BYTES-READ this session: intake/2026-08-16-close-the-remaining-repository-wide-validation-failures-after.md
in full; RULING-111 in full (the mypy gate-scope ruling, 2026-08-07); RULING-232
(n999-disposition-scoped-ignore-not-restructure.md) in full; RULING-232
(annotate-scrub-mode-rebase-executed...md) in full — the collision, both read to
resolve which one is the N999 ruling before citing either; RULING-228 in full (the
repo-hygiene split, names quackverse-lint-mypy-backlog as the lint/mypy backlog owner);
quackverse-lint-mypy-backlog SOW-22 (n:22, rev:18, latest) in full; ruling-index.md,
regenerated live this session via `zeo --ruling-index`; stream-index.md, confirming no
repo-restructure row exists anywhere in the corpus. LIVE WORK REPO, this session, at
/Users/rodbot/code/zeroemployeeorg/quackverse @ 98f50ed5 (HEAD of main): `make lint`
run to completion (All checks passed!, 0 findings); `make typecheck` run to completion
(842 errors in 141 files, checked 413 source files — NOT an abort); `make test` run to
completion (1209 passed, 4 skipped, 0 failed, coverage 75.45%, FAIL — required 90%);
Makefile:217-244's own `typecheck` target, read in full, including its inline
RULING-111/RULING-230 provenance comment.]`

The intake's problem 1 (coverage) is accurately diagnosed: `make test` fails purely on
the `--cov-fail-under=90` gate with 1209/0 failing tests — confirmed live, byte-for-byte
matching the intake's stated 75.45%.

**The intake's problem 2 is stale.** It states `make typecheck` "currently aborts
because of the pre-existing hyphenated quack-core directory/repository structure issue"
and instructs to "carry the routed repository restructure through to implementation."
Live measurement this session contradicts the abort claim: `make typecheck` **runs to
completion**, checking 413 source files, reporting 842 real type errors — not a
walk-up-and-abort failure. `Makefile:217-244`'s own comment block explains why: RULING-111
s1 authorized exactly one recon block to test `explicit_package_bases` (Option D) as a
config-only alternative to narrowing scope; **the falsifier did not fire**, D superseded
the interim Option A before A was even committed, and full three-target mypy scope
(`src`, `tests`, `examples/`) was restored via `MYPYPATH` + `--explicit-package-bases`,
zero restructure, zero renaming. This already happened, is already on `main`, and is
verified live in this ruling's own bytes-read line above. **The structural blocker the
intake describes does not currently exist.**

Separately, RULING-232 (the N999 lint-rule disposition — the OTHER file at that number,
see s5 below) ruled, also today, on the adjacent question (the hyphenated name tripping
ruff's `N999` module-name check): scoped per-file-ignore, **explicitly declining** to
rename `quack-core/` or charter a restructure. `quackverse-lint-mypy-backlog` SOW-22
already executed that disposition (commit `7e456674`, N999 95→0) hours before this
ruling. So both known symptoms of the hyphenated directory — the mypy walk-up abort and
the N999 lint finding — are **already dispositioned, on `main`, without a restructure**,
by rulings that predate this intake's filing.

## 1 — why "carry the restructure through to implementation" is not ruled here

RULING-111 s1 and RULING-232 (N999) both independently named `repo-restructure` as
**routed, not spawned** — a real structural fact (the directory name), correctly kept
out of a lint/mypy stream's scope, deliberately left uncharted pending its own decision
about renaming 482+ files, `pyproject.toml` package declarations, CI config, and every
downstream `from quack_core import` call-site. Nothing has changed since RULING-232
(filed the same day) to justify reopening that question — **the two symptoms it was
protecting scope from are now both closed by config, not by waiting on it.** A Master
ruling this intake today, with fresher and more complete information than either prior
ruling had, would be reopening a decision on WORSE grounds than the ones that closed it:
those rulings closed it via live measurement (D's falsifier tested and not fired; N999's
fire-proof confirmed a clean scoped-ignore); the intake closes it via a diagnosis that a
five-minute live run falsifies.

**Per CLAUDE.md s7 (SCOPE-REDUCTION PROHIBITION's mirror — a scope EXPANSION is equally
not a stream's or a stale intake's unilateral call) and per this seat's own duty to
falsify a charter's stated cause against live bytes (CLAUDE.md s3): the restructure is
NOT chartered by this ruling.** If a future session finds a NEW reason the directory must
be renamed — something neither RULING-111 nor RULING-232 anticipated — that is a fresh
question for a fresh ruling with its own bytes, not a carry-forward of this intake's
stale premise.

## 2 — the 842 mypy errors: ordinary backlog, not a structural blocker

842 errors across 141 files, on a gate that now RUNS (verified live), are exactly the
same shape of work `quackverse-lint-mypy-backlog` has been grinding in rounds since
SOW-01 (2026-08-0x) — ruff clusters, now mypy clusters. **RULED:** this is
`quackverse-lint-mypy-backlog`'s next chartered round, not a new stream and not this
ruling's restructure. The sampled errors this session (`union-attr` on
`ConfigProviderProtocol | None` typed test doubles, missing `var-annotated` hints,
`attr-defined` on mock `.assert_called` calls) look like ordinary strict-mypy backlog on
loosely-typed test fixtures — consistent with the stream's own prior rounds' shape — but
**this ruling does not pre-diagnose the 842**; the executing stream reads its own
clusters, same discipline RULING-228 s5 already binds it to.

## 3 — the coverage gap: a distinct root cause, gets its own stream

75.45% vs a 90% floor is a **test-authorship gap**, not a lint or type-error backlog —
different skill, different files touched (new/expanded test bodies, not signature or
import fixes), different failure mode if rushed (a shallow test that raises coverage
without asserting real behavior is worse than the gap it closes, per CLAUDE.md s6's
circular-test-check and "meaningful tests... rather than weakening... the coverage
requirement"). Per RULING-228 s2's own reasoning (split by root cause, not by who's
free, because a stream chartered on one coherent question can actually reason about its
whole scope) — coverage does not belong bolted onto the mypy-backlog stream's charter,
and it does not belong dumped back into `repo-hygiene` per RULING-228 s3's explicit
narrowing of that stream's future scope.

**RULED: a new stream, `quackverse-coverage-90`, chartered narrowly:** close the gap
from 75.45% to the required 90% via meaningful tests on currently under-covered
production behavior, preserving green `make lint` / `make test-fast` throughout, never
by lowering `COVERAGE_THRESHOLD`, adding `--cov-report` exclusions, marking files
`# pragma: no cover` to dodge coverage rather than to legitimately exclude
generated/vendored code, or narrowing `--cov=quack_core`'s target. The intake's own
acceptance criteria (no weakening gates, no silent redefinition) bind this stream
directly — restated here so the executing stream has it in its own charter, not just in
an intake it may never open.

The coverage report this session's `make test` run produced (per-file miss lines, full
table) is the stream's OWN first-recon input, re-measured fresh at spawn time rather
than inherited from this ruling's snapshot, per CLAUDE.md s3 (grep first, live bytes
win) — coverage percentages drift with every commit and this ruling's numbers are
already hours old the moment they're read.

## 4 — the fresh-clone acceptance criterion

The intake's acceptance criteria include validating final state on a fresh clone, not
only an existing worktree. This ruling does not waive that — it binds whichever stream
lands the LAST of the four gates (lint/test-fast already green; typecheck and coverage
are this ruling's two chartered streams) to run the fresh-clone validation before either
stream's chain reaches CLOSEOUT citing "all four gates green." Sequencing note: since
lint and test-fast are already green on `main`, the fresh-clone check's marginal cost is
low — it re-confirms two already-green gates alongside the two this ruling charters.

## 5 — the RULING-232 mint collision, named, not resolved here

`zeo --ruling-index` reports TWO files both claiming `ruling: "232"`, both
`scope: project:quackverse`: `RULING-232-n999-disposition-scoped-ignore-not-restructure.md`
and `RULING-232-annotate-scrub-mode-rebase-executed-branch-was-already-flat-with-main.md`,
flagged `multiple OWNERS, SAME scope - not the doctrine shape, needs a human look`. Both
were read to EOF this session (s0) to determine which one actually governs the N999
question this ruling depends on (the N999 one; the other is an unrelated rebase-execution
record and is NOT relied on anywhere in this ruling). **This ruling does not renumber
either file** — RULING-004's mutable-field rule does not include the NNN identity field,
and a correcting renumber (the RULING-112/114/115/116 tombstone pattern) is a distinct
act this ruling is not positioned to take cleanly for two ALREADY-LANDED same-day
rulings by (apparently) the same seat. **Flagged for the next Master session or the
operator to resolve** — one of the two needs a tombstone and a fresh number, chosen by
whoever can confirm which landed first by commit order, not by this ruling's guess.

## 6 — what this ruling does not do

- Does not charter `repo-restructure`. It remains named, unspawned debt, exactly as
  RULING-111 s1 and RULING-232 (N999) s2.4/s3 already left it. A THIRD ruling naming it
  as debt without spawning it is not drift — it is confirming twice-checked ground still
  holds, on a THIRD independent live measurement.
- Does not pre-diagnose any of the 842 mypy errors or which files need coverage.
- Does not touch N803 (RULING-233's own, separate disposition already shipped) or any
  other already-ruled lint class.
- Does not resolve the RULING-232 mint collision (s5).
- Does not waive or redefine the 90% coverage floor, the mypy strict mode, or any gate's
  semantics — the intake's own "do not weaken gates" criterion is adopted verbatim as
  binding on both chartered streams (s3).

## 7 — reception

`quackverse-lint-mypy-backlog`: your next SOW (n:23) cites this ruling, scopes a mypy
round against the live 842 (re-measure fresh at spawn, do not trust this ruling's
count), same increment discipline as every prior round (RULING-228 s4).

`quackverse-coverage-90` (NEW stream, chartered by this ruling per RULING-228 s6's spawn
convention — first SOW cites this ruling as `requested_by`, first act is `zeo --locate
quackverse-coverage-90 <sows>` and the "NO CHAIN DIR" response is the correct first-run
answer): close 75.45%→90% with meaningful tests, re-measuring the deficit by
package/module fresh rather than trusting this ruling's snapshot table.

Both streams: preserve `make lint` (0) and `make test-fast` (1209/4/0) throughout; do
not touch `quack-core`'s directory name, package declarations, or import paths; the
fresh-clone validation (s4) is owed once, by whichever stream lands last, before any
CLOSEOUT claims all four gates green.

- MASTER (quackverse), 2026-08-16
