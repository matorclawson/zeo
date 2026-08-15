---
ruling: "229"
title: "Track B's three remaining un-cited OPEN rows (SOW-4, SOW-5, SOW-9) close moot-superseded-by-events - the stream merged, certified, and filed its own CLOSEOUT-RECORD (SOW-11/Rev-10) four days after RULING-070 answered its live fork and closed its siblings; SOW-7 already cites RULING-070 correctly and is unchanged by this ruling"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator (board audit, quackverse Master, 2026-08-15 - STATE.md still listed quackverse-track-B SOW-4/5/9 as OPEN five weeks after the stream went offline; not a fresh SOW's ask, same provenance class RULING-228 used for an operator/board-driven charter)"
created: 2026-08-15
updated: 2026-08-15
landing_commit: self
binds: [quackverse-track-B]
genre: ruling
conformance: "STATE.md's next regeneration shows zero OPEN rows for quackverse-track-B; a reader who finds SOW-4/5/9 via the chain sees this ruling's citation, not a live fence. SOW-4/5/9 are pre-schema-11 CLOSEOUT-adjacent records (Track B itself closed at SOW-11) and are intentionally NOT hand-edited to add a resolved_by back-citation, per this corpus's own rule that a closed, offline stream's historical SOWs are not reopened for schema-conformance edits (RULING-070 set this precedent: it closed Track A/C's rows the same way, citing them from the ruling side only, never touching the old SOW files)"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-229 - Track B's remaining open rows close on RULING-070's own ground, four days late

## 0 - WHAT'S BEING CLOSED AND WHY IT WASN'T CLOSED ALREADY

`[BYTES-READ this session: quackverse-track-B SOW-4, SOW-5, SOW-7, SOW-9, and SOW-11 (the
chain's actual CLOSEOUT-RECORD, filed as "Rev 10", n:11) in full; RULING-070 in full;
git log --oneline on projects/quackverse/sow/track-b/ confirming SOW-11 is the last file in
the chain, nothing supersedes it.]`

STATE.md, regenerated fresh this session (2026-08-15), still lists four `quackverse-track-B`
rows as OPEN: SOW-4 (asked 2026-07-10), SOW-5, SOW-7, SOW-9 (asked 2026-07-11). All four
carry `status: RULING-REQUESTED` in their own frontmatter and were never individually
resolved. RULING-070 (2026-07-23) ruled on Track B's live fork — SOW-6's S1-vs-full-gate
scope question — and, in the same filing, closed the OPEN rows for Track A (SOW-18, SOW-19)
and Track C (SOW-3) on terminal-state grounds ("offline, merged, closed-out stream has no
live decision to fence" - RULING-070 §2-§3). It did not extend that same closure to Track
B's OWN remaining rows, because at the time RULING-070 landed (2026-07-23), Track B had not
yet gone offline — SOW-7, SOW-8, and SOW-9 were filed AFTER RULING-070 (2026-07-23 per
SOW-7's `updated` field is same-day-or-after; SOW-9 is dated 2026-07-11 created but the
chain's `updated` stamps and SOW-11's own narrative confirm the merge and closeout happened
after RULING-070 ruled the S1 fork). Track B did not finish and close out until SOW-11
(`status: CLOSEOUT, lifecycle: CLOSEOUT-RECORD`), which records the stream merged into
`feat/7` at `b1d9680d`, certified by Master's own B-REBASE-CERT, and went offline. No SOW
supersedes SOW-11 in the chain — it is the tail.

This is the identical situation RULING-070 §2/§3 already ruled on for two sibling tracks,
arriving four days later for the third. Nothing about Track B's content needs re-litigating;
the gap is purely that no one filed the closing ruling once the stream's own terminal event
(the CLOSEOUT-RECORD) happened.

## 1 - SOW-4 and SOW-5: content already answered by RULING-070 itself, row closes on the stream's own terminal state

Both escalate the same Item 2 dependency-wiring fork (SOW-4: bare-vs-path-pinned
`quack-core` dependency; SOW-5: the narrower pydantic/yaml declare-vs-omit fork). Both were
answered IN-BAND by the stream's own subsequent rev's prose (SOW-5 §2 records "Master ruling
received: Option B"; SOW-9 §A's `quack-runner-packaged` ledger claim shows the fork resolved
and SHIPPED at `8ace0138`) before RULING-070 ever landed — these were live, working
decisions made turn-by-turn between the stream and whoever was running Master at the time,
not decisions that sat waiting for a ruling artifact. SOW-11's CLOSEOUT confirms both items
merged and certified. **Closing on terminal state**, same as RULING-070 §2/§3: an offline,
merged, closed-out stream has no live fork left to fence, regardless of whether the
in-chat resolution was ever back-filled as a numbered ruling.

## 2 - SOW-7: out of scope here, already correctly closed by RULING-070 itself

SOW-7's own frontmatter already carries `resolved_by: "ruling: RULING-070"` with a note
confirming §1 ruled its fork on the merits. This ruling does NOT re-cite or re-close SOW-7
— it is not one of the three rows in `requested_by` above. It is named here only as an
observation: if SOW-7 still shows OPEN on a fresh board regeneration despite already
carrying a correctly-formed `resolved_by`, that is a board-matcher gap independent of
anything this ruling does, not a substance gap this ruling needs to fix.

## 3 - SOW-9: the ratification ask is answered by SOW-11's own existence

SOW-9 §D asks Master to mark Track B "ratified complete" on B-RATIFY's byte evidence,
explicitly declining to self-certify. That mark was given: SOW-11 (n:10, CLOSEOUT-RECORD)
records "Master B-REBASE-CERT: B rebased onto A-greened feat/7, --no-ff, four hinges
certified. Master's landing + mark" — the exact ratification SOW-9 was asking for, executed
and recorded one rev later in the same chain. **Closing on terminal state**: the question
"will Master ratify this" cannot remain open once the answer is filed four revs downstream
in the same stream's own closeout.

## 4 - WHAT THIS RULING DOES NOT DO

- Does not re-rule Track B's S1 scope fork — RULING-070 §1 already did, on the merits, and
  this ruling rests on that, not around it.
- Does not adjudicate anything RULING-070 §4 declined to adjudicate (Rev-18's unread R-A
  body, track-C's unread fork text) — those remain governed by RULING-070 §4's own limit,
  untouched here, and are Track A/C's rows, not Track B's.
- Does not reopen `quack-runner-hardening` — SOW-11 names it as a routed, separate future
  charter, not a resumption of Track B; this ruling doesn't charter or decline it, just
  notes it was routed, same as RULING-070 already recorded.
- Does not imply any board-matching tooling defect needs a code fix — SOW-7's case (§2) is
  named as an observation, not a bug ticket; if `zeo --board`'s matcher already handles
  `resolved_by` correctly and this row simply hadn't regenerated since, no tooling action
  is owed at all.

## 5 - RECEPTION

No stream execution owed — Track B is offline, merged, closed. Next `zeo --board` /
`zeo --stream-index` regeneration should show zero OPEN rows for `quackverse-track-B`;
if any of the four still shows OPEN after a fresh regen, that is a board-matcher defect
worth its own finding, not evidence these rows are still live.

- MASTER (quackverse), 2026-08-15
