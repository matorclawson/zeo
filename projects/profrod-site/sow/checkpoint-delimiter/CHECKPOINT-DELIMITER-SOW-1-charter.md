---
sow: checkpoint-delimiter
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-26
updated: 2026-08-26
supersedes:
status: HELD
lifecycle: DESIGN-MEMO
requested_by: "RULING-216, preserving RULING-215 sections 1-3"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: stream/checkpoint-delimiter
issue_first: true
done_when: "make verify passes; every authored checkpoint uses the pipe-delimited options contract; a Checkpoint test contains an option with an internal comma; and a named human sample confirms each recorded answer is correct"
restaufwand: 12
---

# CHARTER SOW-1 — Repair the checkpoint delimiter as one coupled migration

RULING-216 preserves the measured finding in RULING-215: comma-splitting corrupts authored option
boundaries and shifts positional answers. This stream owns the three coupled sites: the Checkpoint
renderer, the directive linter, and every authored checkpoint block. It must not ship a one-site
patch.

The target contract is pipe-delimited options with a transitional read path only where needed for a
verified migration. The linter must reject legacy comma-delimited blocks after migration. Before
claiming completion, verify every answer index against author intent and have an operator inspect a
named on-screen sample; parsing success alone does not establish correct teaching.

RULING-216 is the governing decision. The next SOW cites it, records before/after block counts,
and names the concrete behavioral tests and render sample.

**Held state:** this charter is a resting assignment, not an active execution claim. It remains
HELD until the project Master provisions and assigns the stream.

— PROFROD Master, 2026-08-26.
