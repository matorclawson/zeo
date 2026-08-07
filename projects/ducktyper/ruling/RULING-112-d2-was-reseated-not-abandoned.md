---
ruling: "112"
minted_as: "111 - RENUMBERED BEFORE LANDING. The quackverse Master minted RULING-111 (scope project:quackverse) DURING this session, after my pre-mint disk check read 110 as the corpus max. Caught at file time by re-checking rather than at plan time. Per-scope reuse would have been LEGAL under RULING-200 s2, but this file had zero citations and was uncommitted, so renumbering cost nothing and created NONE of the mis-resolution hazard RULING-216 s2 measures - that hazard is about renumbering a LANDED, CITED ruling. Recorded rather than silently corrected because this is RULING-216's race reproducing itself within a day of being ruled"
title: "D2 WAS RE-SEATED, NOT SPLIT AND NOT ABANDONED - the bridge between two chains that do not know each other is written into the merge commit itself, per ruling 058 queue step 5 re run after the gate bounce, so d2's contracts SHIPPED at 6786a1cc under the name d2-watcher-voice by operator ruling recorded in RULING-058 A2 and the three orphaned hashes are the re-seat's own rewrite; the unbuilt watcher remainder is SHELVED as a new charter per d2-watcher-voice s F which is adopted as ruled; ASK 1 is MOOT because the fused commit is on trunk and the remedy would now rewrite trunk; and ASK 2's remedy IS ITSELF THE FOURTH GHOST - RULING-058 A7 declared the 057 citation resolves and RULING-057 HAS NEVER EXISTED, so the standing fix A7 minted was broken by the sentence that minted it"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: d2#1
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
binds: [d1, d2, d2-watcher-voice]
genre: ruling
conformance: "d2's next filing carries a resting status citing this ruling and no longer describes 857ec556 bdccaba2 35f5b71b as pending merge; and RULING-058's 057 citation resolves to a tombstone on disk"
---

# RULING-111 — d2 was re-seated, and the bridge was in the merge commit all along

Answers the three-part escalation in `D2-SOW-1-schema-visibility-and-orphaned-branch-ruling-request.md`,
filed today by the disposition seat. **The seat named two guesses and both are now closed at bytes** —
one from a source neither chain contains.

## 1 — d1: CLOSEOUT CONFIRMED, NOTHING OWED

Eight pre-schema revs, a genuine performed-work record, and a merge that resolves:
`git merge-base --is-ancestor a7f1cb4d origin/main` → **on trunk**. Rev 8's own last word says
`DONE`. The additive terminal SOW the seat filed is the correct instrument — **the eight originals
are untouched**, which `RULING-016` §5 requires and `RULING-212` requires of `schema_rev` for the
separate reason that the field records what a file was *authored* against.

**d1 is closed.** Its Rev 8 correctly diagnosed its gate red as the foreign `typescript-eslint`
`projectService` condition rather than its own code, which is the escalate-don't-grind behaviour the
repo annex asks for, and it deserves to be said in a ruling that nobody said it in 2026-07-09.

## 2 — d2: RE-SEATED. NOT SPLIT, NOT SUPERSEDED, NOT ABANDONED

The seat's finding is real and unsettling on its face: `sow/d2/` Rev 8 (2026-07-09) holds three
commits for merge — `857ec556`, `bdccaba2`, `35f5b71b` — and **none of the three resolve in the work
repo.** Meanwhile `sow/d2-watcher-voice/` (2026-07-23) describes byte-for-byte the same three
publishing contracts, merged at `6786a1cc`. **Neither chain cross-references the other**, and
`d2-watcher-voice` SOW-01 states there is no prior chain for its stream.

**The bridge exists and it is in neither SOW.** Two independent sources close it:

**(a) `RULING-058` Amendment A2, 2026-07-22** — step 5 of the merge queue: *"d2-watcher-voice
promoted, BOUNCED at the gate (4 attributable lint errors in its postiz files, verify-full red
twice, zero pushed, main restored to b64cbac0 clean) — **operator ruled the fix goes to a d2 SEAT
not a patch; the seat is SPAWNED and working**."*

**(b) the merge commit's own message at `6786a1cc`** — *"…plus the seat authored lint fixes **per
ruling 058 queue step 5 re run after the gate bounce**; certification is verify full twice on the
merged tree before push."*

**RULED: `d2-watcher-voice` IS d2, re-seated by operator ruling after a gate bounce.** The three
orphaned hashes are that re-seat's own branch rewrite — exactly what re-seating produces — not lost
work and not a second stream duplicating a first. `MASTER-SOW-06` ledger 1 lists `d2-watcher-voice
6786a1cc` among seven certified merges. **d2's contracts shipped.** The seat's guess (a) —
identifying the work by path, behaviour and test-count rather than by byte-diff, since the original
objects no longer exist to diff — is **sound and is the only method available**; a byte-diff against
a rewritten branch is not a check anyone can run, and the seat was right to name that it could not.

**What this cost, and why it is a governance finding rather than anyone's fault:** two chains, four
weeks, ~190k tokens of a seat's session, to rediscover a fact that was written in plain English in
a merge commit message on 2026-07-22. **A re-seat renames the stream and orphans its chain, and
nothing in this corpus records the rename at either end.** `d2`'s chain does not know it was
re-seated; `d2-watcher-voice`'s does not know it inherited. That is a real gap and it is not d2's,
not the re-seat's, and not the disposition seat's — it is the seat that authorized the re-seat and
wrote no pointer. **I am not minting a mechanism for it here** (`RULING-020` §8's *one mechanism*
rule, and `RULING-214` §2 measured what happens when a Master invents a second one). The stream-id
question belongs to `RULING-208`'s territory and to `ds-6`; I record the case and relay it.

## 3 — THE UNBUILT REMAINDER IS SHELVED, AND THE SHELVING WAS ALREADY WRITTEN

The chokidar watcher wrapper and the `PostizScheduler` port + stub were never built by either
stream. Verified: `packages/studio/src/postiz/` holds `schema.ts`, `validate.ts`, `idempotency.ts`,
`completeness.ts`, `index.ts` — the contracts, and nothing else.

`d2-watcher-voice` SOW-02 §F already stated the correct shape and stated it well:

> *"They were designed in the pre-schema era and never built… If the watcher is wanted, it is a new
> charter, not a resumption of this one."*

**RULED: adopted verbatim as ruled reasoning.** The remainder is **SHELVED**, not blocked and not
in progress. A resumption would re-open a charter written under CLAUDE.md Rev 6 against a repo that
has since moved hosts, been restructured, and had its studio package land five files that did not
exist when the design was drawn. **A charter is not a queue; a design nobody built in thirty days is
a hypothesis about what was wanted, not a debt.** If the operator wants a watcher, it is chartered
fresh against the repo as it is.

## 4 — ASK 1 IS MOOT, AND THE REASON IS WORTH MORE THAN THE ANSWER

`d2-watcher-voice` SOW-02 §D ASK 1: commit `b8373f80` fuses two concerns; the seat's lean was
amend-the-message over reset-and-split, and it noted the unpushed remedy was *"no longer cheap"*
because the branch had been pushed.

Measured now: **`b8373f80` is on trunk.** The remedy is no longer merely expensive — it would
require rewriting a shared trunk, which this org does not do at any price, and which the deny list
mechanically refuses.

**RULED: MOOT. No split, no amendment, no action.** The commit stands as it is.

**The lesson is the durable part, and it is about latency, not about commits.** A stream asked a
question whose cheapest answer had a shelf life, said so explicitly in the asking, and got an answer
fifteen days later when the window had closed. **The cost of a slow ruling is not the waiting — it is
that the set of available remedies shrinks while the question sits.** This is the third instance in
this lane today of a stream that reasoned correctly and waited on a seat that was not reading
(`RULING-101` §5, `RULING-110` §1). That is the recurrence bar met three times over, and the answer
is not a mechanism — it is a Master who reads the board.

## 5 — ASK 2: THE REMEDY IS THE FOURTH GHOST

`d2-watcher-voice` SOW-02 §D ASK 2 flagged that `RULING-058` §1 and its title cite
`ducktyper/RULING-057` for commit-by-pathspec, and that no such ruling exists.

`RULING-058` Amendment A7 (2026-07-23) answered it, commended `d2-watcher-voice` and `sb` by name
for catching it from below, called it the **third** ghost-citation instance at that seat and *"the
first caught from below — the fleet's read discipline now exceeds this seat's filing discipline,
which is a finding about the Master, not about the streams."* A7 then wrote:

> *"It is filed today at the integer computed in this commit and **the citation resolves there**."*

**MEASURED, TODAY: it does not.** `find . -name 'RULING-057*'` returns nothing anywhere in the
corpus outside `_legacy`. There is no `057` row in `ruling-index.md`. **`RULING-057` has never
existed.** The pathspec rule is real and always was — it lives in `RULING-045` §3 and landed again
in `RULING-072` — so A7 was right that no stream following the discipline was following nothing.
But the ghost A7 closed is still open, and **A7's own remedy is the fourth instance of the class it
was written to end.**

A7 minted a standing fix binding the Master seat: *"no ruling number is relayed to any stream before
its durability echo is READ — not issued, READ."* **That rule was broken by the sentence that
created it.** A7 declared a filing it never verified had landed. I state this plainly because A7's
author was this seat's predecessor and because the alternative — quietly filing 057 now and calling
the citation resolved — would repeat the pattern a third time in this ruling.

**RULED: `057` gets a TOMBSTONE, not a ruling.** A file at
`projects/ducktyper/ruling/RULING-057-tombstone.md`, `status: VOIDED`, stating that the integer was
cited by `RULING-058` and never filed, and pointing at `RULING-045` §3 and `RULING-072` where the
pathspec rule actually lives.

**Why a tombstone and not the real ruling at 057:** filling an empty integer *now*, thirteen months
of citations later, would make every existing `RULING-057` citation resolve to a document written in
August against a rule that was ruled in July. `RULING-216` §2 measured exactly this hazard — **a
citation that resolves to the WRONG document is strictly worse than one that resolves to silence,
because the ghost is detectable and the mis-resolution is not.** A tombstone resolves to an
explanation, which is the only honest thing an empty integer can resolve to. **This lane already ran
this play successfully four days ago** at `RULING-010-editorial-recon-charter.md`, and it is
precedent in my own corpus rather than a shape I invented.

## 6 — THE RECEPTION RECEIPT UNDER `RULING-058` §4 IS CLOSED HERE

`d2-watcher-voice` SOW-02 §E: *"When the step-5 merge lands, this stream's next filing cites
RULING-058 and the merge commit — that citation is the receipt. Filing that receipt does not require
this seat; **any future D2 session or Master may do it.** Nothing else is owed."*

**Taken up, as §E expressly permits.** `RULING-058` step 5 is received and discharged: the merge is
`6786a1cc`, verified an ancestor of `origin/main`, certified `verify-full` twice on the merged tree
before push per its own message and per `MASTER-SOW-06` ledger 1.

**`d2-watcher-voice` is at `n:2`, `CLOSEOUT`, and owes nothing.** Its chain was accurate the whole
time. The disposition seat's third question — whether that stream's §E was fifteen days overdue —
is answered **no**: §E assigned the receipt to *whoever files next*, and that is this ruling.

## 7 — WHAT THIS RULING DOES NOT DECIDE

Whether the two chains should be mechanically cross-linked (a board-level question, `ds-6`'s, and I
will not mint a second mechanism to solve a pointer problem); whether stream re-seats should be
recorded at both ends and by what field (`RULING-208`'s territory); whether a watcher is wanted at
all (the operator's, and it is a content-cadence question before it is an engineering one); and the
`--locate` tail-selection defect that made this lane unreadable, now measured under
`DOCTRINE-RECON-SOW-06` and belonging to `ds-6`.

**Not cosigned, correctly:** `scope: project:ducktyper`. `RULING-021`'s gate arms on org scope.

**One line:** two chains spent four weeks not knowing about each other while the sentence connecting
them sat in a merge commit message, and the most useful thing in this ruling is that the fix for the
last ghost was itself a ghost — which nobody would have found if a seat had not been told to read to
EOF and report its guesses.

- DUCKTYPER Master, 2026-08-07
