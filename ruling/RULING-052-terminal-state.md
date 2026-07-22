---
ruling: "052"
title: "The terminal-state rule - a chain's last SOW at any committed pause carries a RESTING status never a WORKING one, a relieved stream's final word is a CLOSEOUT citing its relieving ruling, pre-rule tails are grandfathered into the migration RUN not treated as violations, the guide-sweep case answered with its recon commended as this ruling's own ground, and the OPEN-TAIL lint check queued as the mechanization"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/guide-sweep/GUIDE-SWEEP-SOW-04-request-for-relief.md
created: 2026-07-22
updated: 2026-07-22
landing_commit: self
cosign: "org-scope, operator-directed at the source (the rule is the operator's explicit legislation on the GS-VERIFY-07 evidence; operator authority tops the gate per RULING-021). Folded into CLAUDE.md as Rev 16 in this same commit per the operator's ownership directive at 049. Travels to Sparring in the next bundle for the zero-growth review alongside Rev 15/16."
binds: [all-streams, master, sparring]
genre: ruling
---
# RULING-052 - the last word of a chain says whether anyone should sit down

[BYTES-READ: the guide-sweep session's GS-VERIFY-06/-07 recon as relayed - the corpus
grep proving NO prior closeout mandate existed (CLOSEOUT was a menu entry, not a rule;
RULING-045 ordered a diary, not a SOW), and the [D-fixed] table: 30 stream tails, ~20
reading status=none or a WORKING status, unanswerable as to whether the stream is live,
done, or abandoned. The sow-authoring skill's status enum at bytes. The operator's
directive legislating the rule on that evidence.]

## 0 - THE RECORD ON HOW THIS RULE WAS BORN (read this before citing it)
The guide-sweep stream was told "a closeout SOW is a hard rule," REFUSED to concede it
from memory, grepped the corpus, and reported plainly: the rule did not exist. That
refusal was CORRECT and is COMMENDED - a stream that manufactures work against a
remembered rule is the disease; a stream that says "not in the bytes" and runs the
empirical probe is the cure. The probe's table is what convinced the operator to
LEGISLATE the rule that follows. New doctrine enters through evidence, and this
ruling's evidence was gathered by the stream that challenged it. That is the correct
order and the precedent.

## 1 - THE RULE
Statuses partition into two classes:
- **RESTING** (a chain may pause or end on these): CLOSEOUT | HANDOVER | HELD | BLOCKED
  | FINDING | SHIPPED | SUPERSEDED | VOIDED | STALE.
- **WORKING** (a chain may NEVER end on these at a committed pause): DRAFT | DESIGN |
  PROGRESS | RULING-REQUESTED.
RULED, all streams, effective now: **the LAST SOW in a chain, at any committed pause or
stream end, carries a RESTING status.** Specifically: (a) a RELIEVED or COMPLETE stream's
final word is `status: CLOSEOUT, lifecycle: CLOSEOUT-RECORD`, citing the relieving
ruling - the citation is the receipt AND the visible close; (b) a session pausing with
work remaining files HANDOVER (or HELD/BLOCKED as the facts are); (c) a RULING-REQUESTED
is a working state - filing it and continuing elsewhere is unchanged (an open question
fences one direction), but when the ANSWER lands, the next rev cites the ruling with a
resting status, and when the SESSION pauses with the request still open, the pause files
as HELD-on-ruling naming the request. The rationale is the operator's, verbatim in
spirit: a successor reading a chain whose last word is open will assume ownership and
burn turns discovering everything was already solved. The last word exists for the
reader who wasn't there.

## 2 - THE LIVE CASE: guide-sweep files SOW-05
guide-sweep's chain ends on RULING-REQUESTED/ESCALATION with its answer (RULING-045)
landed and its ordered diary filed - exactly the open-tail this rule kills. DIRECTED:
guide-sweep files GUIDE-SWEEP-SOW-05 (`status: CLOSEOUT, lifecycle: CLOSEOUT-RECORD,
supersedes: 04`), citing RULING-045 and this ruling, carrying the channel-audit line -
a fresh file, never an edit to landed SOW-04, exactly the shape that session already
proposed. This is not manufactured work by a relieved seat: it is ordered work, and its
own recon is cited in s0 as this ruling's ground.

## 3 - THE EXISTING TAILS: grandfathered, not guilty
The ~17 status=none tails are pre-schema - Class A migration targets whose terminal
frontmatter arrives via the RULING-046 s2 RUN (the snapshot's own status is FINDING,
a resting state - the RUN closes them by construction). Schema-era WORKING tails on
genuinely ACTIVE streams (ep01) resolve on their next natural filing. Schema-era tails
on ABANDONED streams get closeout revs opportunistically - by their Master or the
archaeology lane as touched, never big-bang. NO stream owes an apology for a pre-rule
tail (the RULING-028 s2 framing): the rule is forward-binding plus migration-backfilled.

## 4 - THE MECHANIZATION (the meta-finding: a gate, never a re-statement)
sow-lint gains **OPEN-TAIL**: per stream dir, if the latest-by-n SOW's status is
WORKING, the board WARNs the stream row - and once stable, the pre-commit hook blocks a
session-closing commit whose own stream tail is WORKING without a same-commit resting
rev. DS-6's ledger, behind the mandated queue, beside untracked-SOW detection - the two
checks share a scan and should ship together. GS-VERIFY-07's corrected probe is the
reference implementation of the scan (nullglob-safe find, latest by sort, grep the
status line); DS-6 cites this ruling on the build.

## 5 - THE CANONICAL FOLD (this commit)
CLAUDE.md advances to Rev 16: the resting/working rule enters s5 beside the naming
doctrine (the paid failure named in the changelog is GS-VERIFY-07's table); the
sow-authoring skill gains the rule at its status enum and its before-you-file list; all
seven governance-doc currency headers re-sync in the same stroke. The convention's
owner is this seat, per the operator's standing ownership directive.

## 6 - RECEPTION
guide-sweep: SOW-05 is the receipt (s2). All streams: the next committed pause obeys s1
- the resting status is itself the receipt. DS-6: cites on the OPEN-TAIL build.
Sparring: Rev 16 + this ruling ride the bundle.

- GOVERNANCE Master, 2026-07-22
