---
intake: 2026-08-07-branch-lifecycle-and-parallel-seats
project: org
genre: intake
created: 2026-08-07
status: OPEN
resolved_by: "ruling: DRAFT-RULING-NNN-branch-lifecycle-and-parallel-seats.md (draft; a Master numbers and lands it, and this field takes the real NNN at that act)"
---
WHAT: a branch lifecycle policy with hard gates, and a policy for multiple subagent
seats working the same repo in parallel. Operator, verbatim: "our management of git
branches and how to reconciliate existing work is not good, we end up with so many
branches and we don't know which ones are active, which ones are archived, etc, and we
don't have a reliable policy of when to merge and dealing with multiple subagent claudes
spawning and working in parallel on the same repo. I feel this is something that must be
addressed on multiple layers, on the skills, on the roles, but also on zeo and pre-commit
to have hard gates."

WHY: a Master round already paid for it - a branch went four rounds without rebasing, sat
one merge behind main, and re-discovered a bug a landed ruling had already fixed. Half a
ghost escalation, caught only because that Master checked merge-base by hand before
ruling. Prose reminders have now failed twice in one session on git hazards; the second
failure is the recurrence bar.

DONE WHEN: (a) `git branch -r` on every repo resolves to a named state - LIVE,
STALE-BASE, ORPHANED, MERGED or RESCUE - printed by a tool, not judged by a human;
(b) a commit to a corpus repo on a non-trunk branch is mechanically impossible;
(c) a work-repo round cannot start from a stale base without failing loudly;
(d) an escalation carries its merge-base so whoever rules gets the staleness signal free.

NOT THIS: not a rewrite of anyone's landed history. Not deleting another seat's branch -
`rescue/*` especially, which belongs to its owner until read. Not new CLAUDE.md prose:
every item above is a GATE or a FIELD, and section 12 says mechanize rather than add
paragraphs. And not a blanket merge-cadence rule - merging too eagerly has its own cost.
