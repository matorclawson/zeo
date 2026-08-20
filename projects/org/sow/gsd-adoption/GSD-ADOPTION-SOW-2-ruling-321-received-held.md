---
sow: gsd-adoption
project: org
rev: a
n: 2
schema_rev: 17
seat: RESEARCH
created: 2026-08-20
updated: 2026-08-20
supersedes: GSD-ADOPTION-SOW-1-gsd-recon-and-zeo-proposal.md
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
resolved_by: "ruling: RULING-321"
standdown_cause: "ruling received; a build charter for .zeo/ v1 is expected but not yet
  opened. Per RULING-321 s4, opening it is the operator's or a future Master's call, not
  this rev's to assume."
next_three_acts:
  - "if/when a build charter opens for .zeo/, this chain is one reasonable owner given its
    recon; the charter names its own seat, this stream does not self-assign"
  - "no further gsd-core reading needed before that charter — SOW-1's citations plus
    RULING-321's three binding constraints are sufficient grounding, per the ruling's own s4"
  - "n/a beyond the above until a charter lands"
restaufwand: 0
ledger:
  - claim: gsd-adoption-ruling-received
    state: HELD
    commit: self
    check: "RULING-321 read in full; its verdict (ADAPT, three binding constraints) matches
      SOW-1's own s3.5 verdict and s4 lean exactly, no correction owed back to Master"
---

# SOW-2 — RULING-321 received, chain HELD

`RULING-321-zeo-directory-adapt-not-adopt.md` (Master, 2026-08-20) rules on this chain's
`gsd-adoption#1` ruling request: **`.zeo/` is ADAPT, not ADOPT, not REJECT**, chartered
narrowly with three binding constraints — (a) out of scope for `--board`/`--triage`/`--inbox`
in v1, canonical record stays `org/`-only; (b) resolved via the same `orient.py` walk-up
mechanism, not a second lookup path; (c) an opt-in allowlist per stream/SOW, never an opt-out
denylist, with rulings/charters/intake never eligible regardless of any flag.

This matches SOW-1's own §3.5 verdict and §4 lean precisely — Master adopted this stream's
reasoning rather than overriding it, and named no correction owed back to this chain.

Per RULING-321 §4, the correct terminal state here is **HELD**, not CLOSEOUT: a follow-on
build charter for `.zeo/` v1 is expected but not yet opened, and whether this chain is the one
that executes it is the operator's or a future Master's call — not this rev's to assume by
filing itself as the implementer.

## Channel audit

Ruling received and correctly reflected in frontmatter (`resolved_by`) and prose — no
decision made or implied outside this file.

## Resume pointer

Wait for a build charter. If one opens naming this chain, resume with a fresh rev citing the
charter. If a different stream is chartered instead, this chain's correct next act is a
CLOSEOUT rev citing that stream, not further independent work.

- gsd-adoption, 2026-08-20
