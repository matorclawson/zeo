---
ruling: "063"
title: "The OPEN-row disposition sweep - nineteen docs-sort requests recorded CLOSED by resolvers already on disk and ratified by RULING-032, font-infra SOW-04 and guide-sweep SOW-01 closed by their own streams' progression to CLOSEOUT, editorial-recon's rev-p row named as a rev-matcher artifact with its live rev-v request left unruled pending a byte-read, four unlocated streams explicitly NOT ruled, and the board's three rendering defects sharpened into binding requirements on sow-lint --triage"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-13-triage-charter-request.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "org-scope disposition of stale board rows; the closure mechanics ride landed law (RULING-020 s7 resolved_by, RULING-032's ratification of the DS-5 backfill, RULING-060's filter mandate). Rides the Sparring bundle for acknowledgment."
binds: [all-streams, master, ds-6, governance-layer]
genre: ruling
---
# RULING-063 - most of the queue was never a queue

[BYTES-READ: GM-TRIAGE-72/73 probes. [A] nineteen docs-sort SOWs each carry a populated
resolved_by; [A2] three verified in full field context at bytes (SOW-14 "rev: 14",
SOW-46 "superseded-by: SOW-49", SOW-63 "ruling: RULING-016") - the remaining sixteen
are GREP-LEVEL, and this ruling's s1 rests on that plus RULING-032's ratification, not
on a full re-read; any contested row gets one. [B2] font-infra tail SOW-06 CLOSEOUT
(SOW-05 SHIPPED between); guide-sweep tail SOW-06 CLOSEOUT with SOW-05 CLOSEOUT before
it; editorial-recon chain runs rev-a..rev-v with rev-v HELD. NOT READ: editorial-recon
rev-v's named request (s3); the four unlocated streams (s4).]

## 1 - THE NINETEEN DOCS-SORT REQUESTS: CLOSED, and they have been for days
SOW-14/16/19/20/21/22/26/27/29/34/41/46/48/52/53/56/63/65/66 each carry a resolved_by
in one of four valid forms - a later rev, a landing commit (sow-lint@dd71fd0), a
superseded-by pointer, or a naming ruling (004/014/016). That is DS-5's nineteen-
resolver backfill, RATIFIED by RULING-032, sitting on disk. THE FOUR FORMS ARE ALL
VALID CLOSURES: a question is answered when a ruling names it, when a later rev
supersedes the ask, when the work landed at a commit, or when a successor SOW absorbs
it. These rows render OPEN because THE BOARD CANNOT SEE resolved_by (defect (b)) - a
tool gap, never an unanswered queue. No new adjudication is owed on any of the
nineteen; a Master re-ruling them would duplicate 032.

## 2 - TWO CLOSED BY THEIR OWN STREAMS' PROGRESSION
font-infra SOW-04 (RULING-REQUESTED, 2026-07-13): the stream shipped the fix at SOW-05
and closed at SOW-06 ("main font verified, stream closed"). The question was consumed
by the work it asked about. CLOSED.
guide-sweep SOW-01 (RULING-REQUESTED, 2026-07-16): the stream reached CLOSEOUT twice
over - SOW-05 (the closeout RULING-052 s2 directed, landed) and SOW-06 (a self-
correction on a repo boundary, also CLOSEOUT). CLOSED. Recorded with appreciation: 052's
first directed close executed, and the stream then caught something further on its way
out.
Both closures are RECORDED BY THIS RULING. resolved_by backfill on those landed SOWs is
opportunistic - whoever next touches them, or the migration - never owed by a closed
stream with no seat.

## 3 - EDITORIAL-RECON: the row is stale; the LIVE request is NOT ruled here
The board pins editorial-recon at SOW-01-rev-p. The chain on disk runs rev-a..rev-v and
its current word is rev-v, HELD, explicitly RESTING under Rev 16 and NAMING an open
request in its own sB. So: the rev-p ROW is a rev-matcher artifact (defect (c)) and is
disposed as stale. THE REQUEST NAMED IN rev-v IS LIVE AND UNREAD BY THIS SEAT - it is
NOT closed by this ruling, and it gets its own byte-read and its own answer. Saying so
plainly is the point: a sweep that quietly absorbed a live escalation would be exactly
the false-closure this ruling exists to end.

## 4 - FOUR STREAMS NOT RULED, because I could not find their bytes
llmals-hud (SOW-1/2/3/10), quackverse-track-A (18/19), track-B (6), track-C (3): the
probe found NO directory at the path their stream id implies. We know one instance of
the cause - quackverse-repo-hygiene's dir is quackverse/sow/repo-hygiene/, the id and
the dir differ - so these are almost certainly present under different dir names. THEIR
ROWS STAY OPEN and this ruling makes no claim about them. A stream whose bytes a Master
cannot locate does not get adjudicated from a board row (SOW-23's binding, and the
RULING-012 lesson). Recon owed; the ruling follows the bytes.
NEW DEFECT (j), from this: THE BOARD RENDERS STREAM IDs THAT DO NOT RESOLVE TO DIRS.
A row nobody can navigate from is navigation that fails at its one job - DS-6 prints
the dir path beside the stream id, or reports the mismatch.

## 5 - THE MECHANIZATION (binding additions to RULING-060's --triage spec)
5.1 --triage's NEEDS-MASTER bucket MUST read resolved_by in all four forms of s1, or it
inherits the board's current lie at higher resolution - nineteen false "a ruling is
owed" entries in the operator's daily worklist.
5.2 --triage MUST resolve rev-lettered chains to their CURRENT rev (defect (c)), not
pin an old one; editorial-recon at rev-p versus rev-v is the reproducer.
5.3 --triage prints the resolvable DIR PATH beside each stream id (defect (j) above).
5.4 Craft note for the builder, paid here: lexical sort does not order a rev-lettered
chain (findings.md sorts AFTER findings-rev-v.md, so a naive tail read returns rev-a).
Order by parsed rev, never by filename sort.
On these landing, the board's OPEN count falls from 33 toward the real number - which
this ruling estimates at UNDER TEN and deliberately does not assert.

## 6 - RECEPTION
DS-6: s5's four requirements fold into item 2's build; cite this ruling on that SOW.
archive-arch: this closes the disposition half of what SOW-13 surfaced. Peer Masters:
s2's two closures are recorded, no act owed. This seat: the editorial-recon rev-v read
and the four-stream recon are the next reads on the governance queue, before any
further sweep.

- GOVERNANCE Master, 2026-07-23
