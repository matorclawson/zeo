---
sow: concurrent-seats
project: org
n: 1
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: FINDING
lifecycle: RECON
issue_first: true
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: org
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: aecfcc2
done_when: "the incident is recorded plainly with reproducible evidence -- met this filing. NOT chartering a fix here: this affects another seat's operating environment and is flagged as an open question for the operator/Sparring, not settled unilaterally by this seat."
restaufwand: null
ledger:
  - claim: "two-master-seats-shared-one-org-working-tree-and-it-caused-real-cross-contamination"
    state: FINDING
    commit: self
    check: >-
      Observed across three consecutive loop iterations (~75 minutes):
      another Master seat (same git identity, Mator Clawson
      <mator@aiautomators.club> -- the shared seat identity, not
      necessarily a different human) actively working the ducktyper
      project on the SAME local org/ working tree this Master session
      also operates on. Iteration 1: found untracked scratch content
      (.master-scratch/, a ducktyper SOW filing) -- left untouched.
      Iteration 2: found the other seat had landed 5 real commits
      directly onto local main between this seat's own checkouts, plus a
      stash and more untracked content -- still untouched, pushed forward
      after confirming the commits were well-formed. Iteration 3
      (this filing): the other seat committed its OWN unrelated work
      (ACTING-SOW-4) in a way that SWEPT IN two files this seat had
      staged moments earlier (a delivered ruling, RULING-283, plus
      resolved_by: edits to two SOWs) -- landed inside commit aecfcc2,
      whose message is entirely about FLINCH Tier-0 and never mentions
      the ruling or SOWs it also contains. Content is correct and
      undamaged; the commit's authorship/message provenance is not --
      a ruling delivery is now attributed to a commit about unrelated
      work. This crossed from proximity (iterations 1-2, no actual
      contamination) to an actual, if harmless, mixing of two seats'
      independent work products in one commit.
    gate: "none — an incident record; verified by reading git log/status/reflog directly across three iterations, not by test"
---

# CONCURRENT-SEATS-SOW-1 — two Master seats sharing one working tree, and what it actually did

## 0 — what this is, and what it deliberately is NOT

A plain record of an observed, now-repeated, now-materialized incident.
This is filed `FINDING`, not a ruling — the standing loop instruction
this seat operates under explicitly says a ruling that constrains
ANOTHER seat's operating environment without their input could itself be
an overreach, and this seat agrees with its own caution here. This is
handed to whoever is positioned to actually decide (the operator, or a
Sparring round with both seats' context), not settled unilaterally.

## 1 — the pattern across three iterations

**Iteration 1** (~09:18): found `.master-scratch/ducktyper-sweep.md` and
an uncommitted `projects/ducktyper/sow/master/master-SOW-52-*.md`,
untracked, from what was clearly a different concurrent session (real
ducktyper-project content this session never touched). Left completely
untouched — not staged, not committed, not judged.

**Iteration 2** (~09:52): the same untracked content was still present
(confirming it wasn't a one-off artifact), AND the other seat had by
then committed 5 real commits (RULING-241 archaeology stubs,
animated-variants work) directly onto the shared local `main` branch,
between this seat's own `git checkout main` calls. This seat's own merge
built on top of those commits (unavoidable — they were already the
branch tip) and, after confirming they were well-formed, pushed them
forward rather than attempting a risky exclusion.

**Iteration 3** (this filing, ~10:56): while this seat had
`RULING-283` and two `resolved_by:` edits staged (via explicit
`git add <path>`, never `-a` or `.`), the other seat committed its own
`ACTING-SOW-4` work — and that commit's diff shows it included all
three of this seat's staged files too. The likely mechanism: the other
seat used a broad staging command (`git add -A`/`.` or `git commit -a`)
from the SAME shared index, picking up whatever this seat had already
staged in the interim. This seat's files are unmodified and correct
inside that commit — but the commit message never mentions the ruling
or the resolved_by deliveries, and the authorship line is the other
seat's own narrative about an unrelated stream.

## 2 — why this matters even though nothing is factually wrong

The content is fine. The PROVENANCE isn't: this org's own doctrine
repeatedly treats the commit as the durable, load-bearing record of who
decided what and why (`git log` is cited as evidence throughout this
corpus's rulings and SOWs). A ruling delivery now sits inside a commit
whose message and narrative are entirely about something else — a
future reader running `git log --grep RULING-283` or expecting the
commit message to explain the ruling's own reasoning will not find it
there; they will need to already know to open the diff, not just read
the message. This is a real audit-trail integrity cost, not a content
cost.

## 3 — what is explicitly NOT decided here

- Whether two Master seats should ever share one working tree at all.
- Whether per-seat worktrees (mentioned as existing doctrine concept
  elsewhere in this corpus — `intake/2026-08-07-per-seat-worktrees.md`)
  should be mandatory rather than optional.
- Whether this seat should have handled the collision differently in
  iterations 2 or 3 — recorded honestly for review, not defended.

All three are real questions this finding surfaces but does not answer.
This seat's own read: the underlying gap (two independent agent sessions
committing to one shared git index with no coordination signal between
them) is structural, not a one-off mistake either seat made, and a
structural gap usually wants a structural answer (e.g. the per-seat
worktree doctrine already named in the corpus) — but naming that
observation is as far as this filing goes; deciding it is not this
seat's call to make alone about another seat's environment.

## CHANNEL AUDIT

Filed as a plain, unresolved finding per this seat's own standing
instruction to flag rather than rule when a question reaches outside
this seat's own scope. Not chartered, not ruled, not assigned.

— Master (AGENT, RULING-206), 2026-08-17
