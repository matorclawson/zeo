---
ruling: "095"
title: "The conformance predicate - the operator's read/unread mailbox delivered WITHOUT an acknowledgment field, because a fleet ruling may declare a machine-checkable condition on a stream's NEXT FILING that is true exactly when that stream has COMPLIED, giving three receipt classes (citation for direct mail, predicate for fleet mail, and honest none for doctrine that has no checkable surface), with the field written by the Master at filing time, never gating a commit, and folded into the ruling-authoring skill in this same commit"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: ruling/RULING-078-stream-inbox.md
created: 2026-08-01
updated: 2026-08-01
landing_commit: self
conformance: "a ruling filed with scope org|program and binds naming all-streams carries either a conformance: predicate or an explicit conformance: none - <reason>"
cosign: "org-scope, adds a frontmatter field to the ruling genre and changes what the board displays. Rides the Sparring bundle. Operator-directed: the read/unread mailbox is their proposal, delivered by derivation rather than by an ack field."
binds: [all-streams, master, ds-6]
genre: ruling
---
# RULING-095 - an ack says you read it; a predicate says you did it

## 0 - THE PROPOSAL, AND THE HALF OF IT THAT ALREADY EXISTS
The operator asked for mailbox semantics: unread and read, so the board highlights WHICH
STREAM HAS NOT YET READ AND ACTED UPON a ruling. For DIRECT mail this already exists and is
already ruled - RULING-078 s3: a ruling addressed to your stream is UNREAD while uncited and
READ once your next SOW cites it. That is a mailbox, derived from an act that already happens.
What was missing is the FLEET half, and this ruling supplies it - but not with the field the
proposal resembles.

## 1 - `acked_by:` IS STILL REFUSED, AND THE OPERATOR'S OWN WORDS ARE WHY
An acknowledgment field measures CLAIMING TO HAVE READ. It is a separate act from the work, so
nobody does it and it rots (SOW-22's diagnosis; RULING-078 s3's refusal; the standing rule
carried in every boot doc). But the request was not "read" - it was **READ AND ACTED UPON**, and
those are different measurements. AN ACK LETS A STREAM MARK ITSELF READ WITHOUT ACTING. A
condition on the stream's own next filing CANNOT BE SATISFIED WITHOUT ACTING. The stronger form
of the operator's proposal is therefore not a mailbox flag but a COMPLIANCE TEST, and it costs
no new act from anyone.

## 2 - `conformance:` - A NEW OPTIONAL FIELD ON THE RULING GENRE
A ruling MAY declare, in frontmatter, a machine-checkable condition on a stream's next filing
that is true exactly when that stream has complied:
```
conformance: "the chain's last SOW at a committed pause carries a RESTING status"
```
WORKED, from rulings already in force:
- **RULING-052** (terminal state) -> `conformance: "the stream's latest SOW carries a RESTING
  status (CLOSEOUT|HANDOVER|HELD|BLOCKED|FINDING|SHIPPED|SUPERSEDED|VOIDED|STALE)"`
- **RULING-075** (stand-down) -> `conformance: "any HANDOVER or unrelieved CLOSEOUT carries
  standdown_cause, standdown_ground and next_three_acts"`
- **RULING-059** (the seat field) -> `conformance: "a multi-seat stream's SOWs carry seat:"`
WHO WRITES IT: the Master filing the ruling, AT FILING TIME, when they know what compliance
looks like. Not a later pass, and never a stream's own.
WHEN IT MUST BE PRESENT: a ruling with `scope: org` or `program:*` whose `binds:` names
all-streams carries EITHER a predicate OR the explicit form `conformance: none - <reason>`.
The explicit none is a first-class answer, not a failure - see s4.

## 3 - THE THREE RECEIPT CLASSES (this is the whole mailbox)
- **DIRECT** - requested_by names your SOW, or binds names your stream. RECEIPT = CITATION.
  Unread while uncited, regardless of age. Unchanged from RULING-078 s3.
- **FLEET WITH A PREDICATE** - binds all-streams, conformance declared. RECEIPT = THE PREDICATE
  PASSING on that stream's latest filing. This is the operator's read/unread for org-wide law,
  derived from the work, and it cannot be marked read by a stream that has not complied.
- **FLEET WITHOUT A PREDICATE** - `conformance: none`. NO RECEIPT EXISTS. It appears once in the
  since-last-filing window (RULING-078 A1's FLEET bound) and AGES OUT. It never accumulates and
  never shows a false unread.

## 4 - `conformance: none` IS HONEST, AND A FAKE PREDICATE IS THE FAILURE MODE
Not every ruling has a checkable surface. A ruling that reframes a priority, records a
disposition, or teaches a distinction changes what a Claude THINKS, and nothing in a later file
proves it landed. FORCING A PREDICATE ONTO SUCH A RULING WOULD PRODUCE ONE THAT PASSES WITHOUT
COMPLIANCE - a green light for an unread rule, which is worse than an honest blank. So
`conformance: none - <reason>` is a correct filing and the reason is stated. This is
RULING-024's uncertainty-is-a-verdict lineage: an abstention that names itself beats a
confident answer that is wrong.
AND THE PREDICATE IS A DISPLAY CONCERN, NEVER A GATE. It colours a board cell and an inbox line.
It does not fail a lint, block a commit, or hold a filing - a stream that has genuinely not
complied is shown, not stopped, because the mechanism cannot tell non-compliance from a stream
that has not yet had occasion to file.

## 5 - WHAT THE BOARD AND THE INBOX SHOW
RULING-078 A1's MAIL column counts UNREAD = addressed-to-you with no receipt under s3. A stream
whose predicate passes drops out of the count; a stream that has not complied stays in it and is
exactly the "who has not yet read and acted upon" the operator asked to see. `--inbox <stream>`
shows the split - which are direct-uncited, which are fleet-unconformed, and which fleet rulings
carry no predicate at all and are therefore informational.

## 6 - THE SKILL FOLD, IN THIS COMMIT (RULING-059 s0)
`authoring/ruling-authoring-SKILL.md` gains `conformance:` in its frontmatter example and a
before-you-file line: an org/program-scope ruling binding all-streams carries a predicate or an
explicit none. A schema-touching clause that does not reach the skill in the same commit is not
canon - this seat's own rule, and it has been broken once already (RULING-075's five fields,
paid at RULING-077 s6).

## 7 - RECEPTION
DS-6: s3 and s5 fold into queue item 2 beside RULING-078 - one computation, three surfaces; the
predicate is evaluated per stream against its latest SOW. All Masters: a fleet-binding ruling you
file from now on carries the field or the explicit none, and writing it is a useful discipline in
itself - if you cannot say what compliance looks like, the ruling may not be binding anything
checkable, and that is worth knowing at filing time rather than at audit. All streams: nothing
new is asked of you. The receipt is the work.

- GOVERNANCE Master, 2026-08-01
---
## AMENDMENT A1 (2026-08-01, operator-directed): s4's `conformance: none` IS WITHDRAWN.
ACKNOWLEDGED is the universal floor, and EVERY fleet-binding ruling carries a predicate.
THE OPERATOR'S ARGUMENT, AND WHY IT BEATS THIS SEAT'S: s4 held that a ruling with no checkable
surface must file an honest blank. That was INCONSISTENT WITH THIS CORPUS'S OWN DOCTRINE, in this
ruling's own s3: RULING-078 s3 already accepts THE CITATION as the receipt for DIRECT mail. If a
citation proves receipt when a ruling answers your question, it proves receipt when a ruling binds
the fleet. The objection s4 actually rested on was TIMING - that a stream might have no natural
occasion to cite a fleet ruling for weeks - and RULING-078 A1's FLEET bound already answers it:
only rulings landed SINCE THAT STREAM'S LAST FILING are in scope, so the set a stream absorbs at
any filing is small. Measured in this amendment's landing block: 4 fleet-binding rulings
landed in the trailing two days, against 48 in the corpus. The floor is not a tax.
TWO TIERS, and every fleet ruling sits in one:
- **`conformance: acknowledged`** - THE FLOOR, universal. RECEIPT = the stream's next filed SOW
  CITES this ruling. Machine-checkable by grep, self-emptying, and identical in kind to the receipt
  the corpus has used since SOW-22.
- **`conformance: "<behavioral condition>"`** - THE STRONG FORM, where a checkable condition on a
  stream's next filing exists. RECEIPT = that condition passing. PREFERRED: a Master who CAN state
  a behavioral condition MUST, because it proves compliance where citation proves only receipt.
NO RULING FILED FROM NOW ON CARRIES `none`. s4's warning survives in narrowed form: a FAKE
BEHAVIORAL predicate - one that passes without compliance - is still worse than the honest floor.
When in doubt, file `acknowledged` rather than invent a condition.
NO BACKFILL IS REQUIRED, and this is the elegant part of the operator's shape: AN ABSENT
`conformance:` FIELD DEFAULTS TO `acknowledged`. The 48 fleet-binding rulings already
landed need no pass; they are acknowledged-class by construction.
WHAT THE CITING SOW OWES, normative and not machine-checked: one line stating WHAT THE RULING
CHANGES FOR THAT STREAM - the operator's "absorbing this information". Same standing as
RULING-013's [BYTES-READ] convention: the machine checks that the citation exists, the doctrine
asks for the sentence, and a reviewer can tell the difference between absorption and ritual.
ON THIS AMENDMENT'S OWN FORM, flagged for Sparring rather than assumed: it REPLACES a clause,
which the ruling-authoring skill would ordinarily route to a SUPERSEDE. It is filed as an
amendment because this corpus's live practice does exactly that - RULING-046 A1 revised its own
sequence, A4 discharged A2's prerequisite, A5 tightened A4 - and because s1, s2, s3, s5, s6 and s7
stand verbatim. The body is unedited, so a reader sees both the original clause and its
withdrawal. If Sparring holds that a clause change requires a new integer, this amendment is the
thing to overturn.
