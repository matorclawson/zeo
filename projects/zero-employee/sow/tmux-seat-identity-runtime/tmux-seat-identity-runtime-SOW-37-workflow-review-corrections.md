---
sow: tmux-seat-identity-runtime
n: 37
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: Both elder workflow defects and R1 through R8 dispositions implemented
  and behaviorally verified; exact head evidence and one-file review packet published
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continue Judge Dredd implementation without stopping
---

# Complete workflow review corrections

Created: 2026-09-08. Status: DESIGN. Continues SOW36 under explicit Operator
execution authority. Reviews 5589568475 and 5589579282 of runtime 75135463 are
preserved in review-packets/issue-602-workflow-corrections-v1. Earlier lifecycle
acceptance is not reopened. Owned runtime and org worktrees are clean; unrelated
active worktrees are preserved.

Confirmed in source: rebase argv carries no configuration overrides; assignedRebase
checks only head-name and orig-head, not saved update-ref operations. Body verification
discards checked bytes and passes the original path to gh. SHA pins are syntactic;
provider auth reports login without identity; operator zeo-runtime name is not built.

Decision: fence rebase configuration and generated execution flags; refuse unsafe
saved continuation metadata, preserving manual abort/recovery. Assert the entire ref
set across normal/conflict cases with local and worktree config. Retain committed body
bytes and supply them through owned stdin, including REST reviews, with a real paused
transport test proving later replacement cannot change submitted bytes. Review/merge
pins must be commit objects held locally at the explicitly fetched PR head; no local
object claim will be labeled proof of cognitive inspection or independent acceptance.
GitHub branch protection remains the merge approval authority.

Also correct the provider state to observed unspecified login, make operator runbook
commands executable from the built native path without masking Python zeo, add the
live-PID mismatched-birth test, record observed canary values and doctrine path/digest,
and attribute final full/launchd logs to exact clean source and executable. Distinguish
partial worktree allocation and document manual recovery, held stop reservations,
cooperative same-UID destructive stop reachability, compatibility reporting and
source revision observation limits. No new per-seat isolation claim is introduced.

Falsification: any unassigned ref moves, transport receives replacement body bytes,
unknown/unfetched SHA reaches review/merge, or the documented binary entry fails.
These are executable tests, not grep presence. Run the full gate, actual macOS smoke
and both profile canaries at the final clean committed head, then publish the complete
source/evidence file. No request for elders to finish implementation. Actual provider
login/model execution and authorized remote canary/admission evidence remain separate;
no production Principal or unknown actor is replaced during these repairs.
