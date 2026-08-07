---
sow: contracts-typing
project: quackverse
rev: 1
n: 2
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: 0
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
binds: [contracts-typing]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/sovereignagents/quackverse
branch: TBD-at-spawn
last_host: rodbot
last_head_sow_repo: be96f0a3
last_head_work_repo: bb311152
done_when: |
  mypy -p quack_core 2>&1 | grep -c 'contracts/\|core/' -> 0 AND
  grep -rc 'contracts-typing' --include='*.py' quack-core/src | awk -F: '{s+=$2} END{print s+0}' -> 0 AND
  make verify -> exit 0
  # Lifted verbatim in substance from RULING-109 s3 / CHARTER-00's own ## DoD. One mechanical
  # fix made and recorded here, per RULING-109 s3's own instruction to verify before filing:
  # RULING-109's text used --include=*.py UNQUOTED. Under this host's zsh, an unquoted glob
  # with no local match triggers NOMATCH and aborts the whole pipeline before grep ever runs
  # -- yet a defensively-written 'print s+0' (present in the ruling's own text) still emits a
  # clean-looking 0 from an uninitialized s, indistinguishable on screen from a true zero.
  # Verified live this session, 2026-08-07, cd'd into work_worktree: the unquoted form printed
  # "0" via the broken pipe with grep never invoked (confirmed by a separate `no matches found`
  # zsh diagnostic on stderr); the quoted form used above ran grep for real over
  # quack-core/src and also returned 0 -- a TRUE measurement (no contracts-typing-scoped
  # ignores have landed yet, correct for a charter that hasn't spawned).
  #
  # The mypy clause could NOT be executed end-to-end this session and is UNVERIFIED as a
  # live check: `mypy` is not on PATH in work_worktree, and work_worktree carries no .venv
  # (the repo's own Makefile sets PYTHON := $(REPO_ROOT)/.venv/bin/python, which resolves to
  # a path that does not exist here). Provisioning that venv (make setup / uv sync) is
  # chartered-work environment setup, and this rev does not perform it: RULING-109 s4's spawn
  # predicate reads FALSE and this seat's scope is machine-mirror authorship only, not a
  # touch of the work repo beyond read-only path checks. What WAS confirmed live: the clause's
  # target paths are real (quack-core/src/quack_core/contracts/ and .../core/ both exist,
  # this session), so the clause is aimed at the right directories even though it has never
  # been run to a verdict. The first real run of the mypy clause is the spawning seat's job,
  # from a provisioned work_worktree, per RULING-109 s4.
genre: charter
---

# CHARTER — contracts-typing, rev 1 (machine-readable mirror; HELD)

**Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** HELD

**Status:** HELD (chosen wait on sequencing, RULING-109 s2) · **Lifecycle:** DESIGN-MEMO ·
**Authority:** Master (quackverse), ordered by RULING-109. A CHARTER assigns work; it binds
nothing (RULING-004's four-genre table). This rev adds no new decision — RULING-109 s3 is
explicit that `done_when` is lifted verbatim, not re-derived.

## What this rev is, and is not
RULING-109 measured CHARTER-00 well-formed in substance — a real scope, a real runnable DoD,
a real self-declared sequencing gate — with only the machine-readable FIELDS absent
(`done_when`, `binds`, `requested_by`). This rev supplies the missing mirror. It does not
redesign, re-scope, or re-date the charter, and it does not start the chartered work: no
`mypy` run against live code, no `contracts/` edit, no ignore removal, no RECON of the 29
sites. The seat filing this rev touched `work_worktree` read-only, to confirm paths exist and
to verify the `done_when` predicate's mechanics (see the frontmatter comments) — nothing more.

## Scope, Problem, DoD, Sequencing — by pointer, not copy
See `CONTRACTS-TYPING-CHARTER-00-spawn.md` in this same directory, `## The problem` (lines
31-39), `## Scope` (lines 49-54), `## DoD` (lines 56-59), `## Sequencing` (lines 61-64), read
in full this session. Not reproduced here — RULING-004's four-genre rule and CLAUDE.md §5
(cross-reference, never duplicate).

## The spawn gate, restated runnable (RULING-109 s4)
`contracts-typing` spawns when quackverse-repo-hygiene's mypy-A floor reaches 0. **As of this
filing that predicate is FALSE.** Re-confirmed live this session against the repo-hygiene
chain itself (not trusted from RULING-109's citation alone — §SHARED-MAIN: read the live
chain, don't trust a remembered or cited number): `zeo --locate quackverse-repo-hygiene`
reports 33 files, latest `n:34 rev:33 status:FINDING`; that latest rev's own ledger
(`quackverse-repo-hygiene-SOW-34-stale-open-rows-measured.md`) is itself a correction about
this chain's n/rev inversion and a count of 9 open rows — it does **not** re-measure the mypy
floor. The chain's true tail BY REV is rev 32
(`quackverse-repo-hygiene-SOW-11-push-scope-self-correction.md`, `status: HELD`), which reads:
mypy-A floor **314**, work repo `chore/repo-hygiene` @ `5c102f1b`, `MYPYPATH` correction
required or the measurement aborts on the missing `py.typed` marker. 314 stands as the last
real measurement. One-stream-until-green holds. No seat, this one included, self-authorizes a
spawn (CLAUDE.md §7) — the operator may override the gate at any time (CHARTER-00 line 62);
what the gate removes is a seat deciding it.

## The cause is still a hypothesis
CHARTER-00 line 37 already says so; restated here because RULING-109 s6 explicitly declines
to bless it either: *"the construction paths are looser than the contracts they build"* is
CHARTER-00's LEAN, not a finding. The executing stream falsifies it against live bytes before
building (CLAUDE.md §3, charter-cause-is-an-instrument). This rev does not attempt that
falsification — no RECON ran, the gate is closed.

## The 29-count is stale by construction, not just by age
`RH-RECON-68` measured 29 `arg-type` errors at `mypy=331`. The repo-hygiene floor has since
moved to 314 — a 17-error drop across the intervening grind, more than half the distance from
331 toward the eventual 0. The 29 is a 16-day-old count against a baseline that has itself
materially moved. It is not carried forward as a working number anywhere in this rev and must
be re-enumerated fresh, by a fresh `mypy -p quack_core` set, once the gate opens (CHARTER-00
scope item 1) — never inherited.

## `restaufwand`: refused, grounded — see field-level note
RULING-109 s3 asks for an integer, MEASURED against the 29-site enumeration, not guessed from
prose. This seat did not run that enumeration — the gate is closed and self-authorized RECON
behind a closed gate is exactly what CLAUDE.md §7 and RULING-109 s4 forbid. Filing an integer
here (whether 29, or some fraction of it, or 0) would be invented, not measured. `restaufwand`
is therefore OMITTED from this rev's frontmatter rather than populated with a placeholder.
`zeo`'s own `restaufwand()` analytic (RULING-202 s3; `sow_lint/core.py:1733`) reads an absent
declaration as `UNDECLARED` — "DISTANCE IS UNMEASURABLE and that is the honest headline, never
a silent zero" (the function's own docstring) — which is the intended reading of this rev, not
a defect in it. What WOULD produce a grounded integer: the fresh, clustered `mypy -p
quack_core` enumeration named in CHARTER-00 scope item 1, run once RULING-109 s4's predicate
reads TRUE — the same run that gives `done_when`'s mypy clause its first live verdict.

## `requested_by`: omitted, not guessed
RULING-109 s3's own words govern here: *"A charter Master-initiated from a companion ruling is
not 'requested by' anything, and the honest record of that is silence, not a guess."* This
chain's own inbox (`zeo --inbox contracts-typing`, run this session: 0 open, 0
answered-by-ruling, 0 resolved, 0 by-supersession) confirms no artifact in this stream ever
asked a question CHARTER-01 answers. RULING-109 is this rev's cited AUTHORITY and ORDER (s3),
not a request this document responds to — citing it as `requested_by` would be exactly the
"plausible path" RULING-204's ghost-gate exists to catch, since that gate tests for an ASKING
artifact, not an ORDERING one.

## `done_when`: run, not pasted
The predicate, the mechanical fix made to it, and the exact evidence for both the fix and the
one clause left unverified (the `mypy` clause — no provisioned `.venv` in `work_worktree`) are
recorded inline as comments on the `done_when:` field in this rev's frontmatter, not
summarized twice here.

## Reception
CHARTER-00 gains `superseded_by: CHARTER-01` and a bumped `updated:` in the same commit as
this file — no other byte of it moves (append-don't-revert, CLAUDE.md §5).
