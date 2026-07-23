---
ruling: "076"
title: "The state-location law - no MAINTAINED state outside git, every fact the fleet relies on is either a committed file or a computation over committed files, a sqlite database is REJECTED as a store for the session-and-counters proposal on the ground that it does not solve session detection at all while breaking derived-never-maintained on a two-desktop seven-actor trunk, a rebuildable cache is permitted under four conditions, an append-only committed JSONL log is the form for facts git cannot derive when one actually arises, and enforcement is named as the hook's job and not a store's"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator question 2026-07-23 (would a small sqlite db give sow-lint a sense of session, or a way to enforce things?)
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "org-scope architecture decision constraining every future tool this org builds. Rides the Sparring bundle. The operator ASKED rather than directed; this ruling is the seat's reasoned answer and the operator overrides freely - s6 says how."
binds: [all-streams, master, ds-6]
genre: ruling
---
# RULING-076 - the bytes are the state; everything else is a projection

## 0 - THE QUESTION, STEELMANNED BEFORE IT IS ANSWERED
A store would plausibly buy: a session concept sow-lint lacks, per-incarnation counters,
and a place to accumulate history an enforcement check could read. Those are real wants -
RULING-075 s3 admits the session gap as an honest limit in its own mechanism. The answer
below is NO, and the first reason is not architectural taste: it is that a database does
not deliver the thing it was proposed for.

## 1 - THE RULING: NO MAINTAINED STATE OUTSIDE GIT
Every fact this fleet relies on is EITHER (a) bytes in a committed file, OR (b) a
computation over committed files. There is no third category. STATE.md is the pattern -
DERIVED, regenerated whole on every run, so a hand-edit self-heals and drift is
structurally impossible. A maintained store would be the first artifact in this corpus
able to silently disagree with the bytes and not repair itself.
THE THREE CONCRETE COSTS, in THIS org rather than in general:
- **MACHINE-LOCAL.** Two desktops, one-active-location (s10). A database on the other
  laptop is a second truth with no reconciliation path, and the durability audit
  (RULING-007) cannot check it - it asks whether origin/main CONTAINS your commits.
- **BINARY ON A SEVEN-ACTOR TRUNK.** Concurrent writes to a sqlite file do not merge;
  they conflict unmergeably. This trunk moves between a single Claude's own blocks.
- **OUTSIDE EVERY EXISTING GATE.** The hook, the lint, the board, the audit all read
  files and git. A store would be enforcement state that no enforcement mechanism checks.

## 2 - IT DOES NOT SOLVE SESSION DETECTION - the load-bearing objection
A database does not know a new Claude started. A CLI invocation is identical whether it
is a session's tenth call or a fresh incarnation's first; there is no signal in the
process, the filesystem, or the clock that distinguishes them. SOMETHING MUST DECLARE
THE INCARNATION - and once something declares it, the id can live in frontmatter (in
git, diffable, auditable, inside every existing gate) or in a db row (outside all of
them). The store adds a LOCATION, not a CAPABILITY. RULING-075 s3's honest limit -
"self-declared, with mechanical checks on its claims" - is unchanged by any storage
choice, and pretending otherwise would buy the appearance of rigour at the price of the
real thing.
AND THE COUNTERS ARE ALREADY EXACT WITHOUT IT: commits per incarnation is
`git log --oneline <since> -- <path> | wc -l`; SOW advance is the n: field; claim-bearing
work is a frontmatter scan. Content-addressed, staleness-proof, and cheap at this corpus's
scale (553 SOWs; the derivation is milliseconds). A store would CACHE a cheap computation
and inherit a divergence vector to do it.

## 3 - THE CACHE EXCEPTION (four conditions, all required)
A derived cache - sqlite or otherwise - is PERMITTED when, and only when, ALL hold:
(a) it is REBUILDABLE from git in one documented command; (b) it is DELETABLE at any
moment with zero information loss; (c) it is GITIGNORED - never committed, never pushed;
(d) where it disagrees with git, GIT WINS and the cache is rebuilt, never reconciled.
Under those four it is an accelerator with no authority, which is exactly the standing
STATE.md holds. Any store failing one of the four is a second source of truth and is
banned by s1. THE TRIGGER for building one is MEASURED SLOWNESS - a derivation that
demonstrably costs the operator turns - never anticipated slowness.

## 4 - THE FORM FOR FACTS GIT CANNOT DERIVE (not created today)
Some facts are genuinely outside git: operator wall-clock per block, pastes that mangled,
turns spent before first output, `resume_cost` where a successor measures it. TODAY the
one such field in force lives in frontmatter (RULING-075 s4) and needs nothing further.
IF a fact arises that frontmatter cannot carry, its form is an APPEND-ONLY JSONL EVENT
LOG, COMMITTED TO GIT - one JSON object per line, append-only (matching append-don't-
revert), text (so it merges line-by-line on a shared trunk instead of conflicting), and
inside every existing gate. A cache over that log is then permitted under s3. This
section specifies a shape; it does NOT authorize building one, and no stream creates an
event log without a ruling naming the fact it carries.

## 5 - ENFORCEMENT IS THE HOOK'S JOB, AND THE HOOK ALREADY EXISTS
The operator's second question - "or a way to enforce things" - is a separate problem
from storage and it is already solved in shape. The pre-commit hook (RULING-029,
versioned, fail-closed, core.hooksPath) fires at THE ONLY MOMENT ENFORCEMENT MATTERS:
the write. What is missing is not a store but CHECKS: DS-6 adds to the hook, behind the
mandated queue - a HANDOVER or unrelieved-CLOSEOUT without `standdown_cause` FAILS; a
CONTEXT-DEGRADED with a zero computed delta FAILS (RULING-075 s2); an untracked
SOW-shaped file WARNs (register (i)); a WORKING status as a chain tail WARNs (OPEN-TAIL,
RULING-052 s4). Every one of those reads files and git log. NO DATABASE APPEARS IN THAT
PATH, and if a proposed check seems to need one, that is the signal the check is asking
for state the corpus deliberately does not keep.

## 6 - RECEPTION, AND HOW TO OVERRIDE THIS
DS-6: s5's check list, cited on the hook build; s3's four conditions bind any cache it
ever ships. All streams: no tool in this org keeps state outside git without amending
this ruling. THE OPERATOR OVERRIDES FREELY - this was an asked question, not a directive,
and if a store is wanted anyway the honest path is an amendment here naming WHICH FACT
git cannot derive, because that single question is what separates a legitimate store
from a cached convenience that will drift.

- GOVERNANCE Master, 2026-07-23
