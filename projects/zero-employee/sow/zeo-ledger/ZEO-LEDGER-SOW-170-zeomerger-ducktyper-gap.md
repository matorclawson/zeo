---
sow: zeo-ledger
n: 170
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect, msg-architect-20261012T063313Z-ebe7b3: record that zeomerger holds every DuckTyper PR, since DuckTyper is outside the fork transition under R-9"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 75c342a6
last_head_work_repo: 75c342a6
open_findings:
  - "RECORDED, not fixed: DuckTyper repositories are outside the fork transition (R-9; the Architect's withdrawal of 03:11). Their PRs come from their own branches, so zeomerger's interim fork-prefix rule never matches, and with no role-App provenance yet the merger holds every DuckTyper PR. DuckTyper repositories merge by their own R-9 process until the operator decides otherwise. DuckTyper is not added to the interim seats"
  - "DEFERRED: the note in zeomerger's README and in amendment 3's limits. r16 is approved for signature at aa1028fb and zeomerger PR 1 at 8b2ddcac is the operator's pinned hand merge; changing either voids its approval and the setup section's hashes"
next_three_acts:
  - "Architect: choose between reopening r16 and PR 1 now, with re-review and setup section v9, or folding this note in after the session"
  - "ZEO-LEDGER: after the session, add the note to zeomerger's README by PR, and to amendment 3 by the next amendment, if the Architect so rules"
  - "operator, if ever: decide how DuckTyper repositories merge after R-9"
ledger:
  - claim: ducktyper-gap-recorded
    state: FINDING
    commit: this-commit
    check: "none — a recorded gap; zeomerger's provenance code in internal/merger/merger.go accepts role-App commits or the interim fork prefix only, and a PR from a branch on the golden repository itself matches neither"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's choice of when to write it into the pinned texts · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-170: zeomerger and DuckTyper repositories

**The gap.** DuckTyper is outside the fork transition, under R-9. Its PRs come from branches on its own repositories,
not from a seat prefix on a `matorclawson` fork. zeomerger accepts only two kinds of provenance:
- every commit attributed to a seat's role App;
- under the interim, a head branch under a listed seat prefix on the fork.

A DuckTyper PR matches neither, so the merger holds it. That is fail-closed and safe, but no DuckTyper PR merges
through zeomerger. **DuckTyper repositories merge by their own R-9 process until the operator decides otherwise.**
DuckTyper is not added to the interim seats.

**Where it is written.** It is written here. The Architect also asked for it in zeomerger's README and in amendment 3's
limits, but both are pinned for the operator's session:
- r16 is approved at `aa1028fb`;
- zeomerger PR 1 is approved at `8b2ddcac`.

Editing either voids its approval and the setup section's hashes. The Architect chooses whether to reopen them now, or
to fold this note in afterwards.
