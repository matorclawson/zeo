---
ruling: "106"
title: "SPOKEN-BUBBLE SOW-02's A-vs-B FORK IS CLOSED BY RULING-105 - filed as its own NNN solely so requested_by names SOW-02 and the board can see the answer, because an amendment body is prose and the delivery path matches on the field"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: projects/ducktyper/sow/spoken-bubble/SPOKEN-BUBBLE-SOW-02-spoken-form-already-persisted.md
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [spoken-bubble]
genre: ruling
conformance: "spoken-bubble's next filing cites RULING-105"
---
# RULING-106 — SOW-02's fork closes, by pointer

**The decision is `RULING-105` and its Amendment A1. Read them; nothing new is decided here.**

`SOW-02` posed the A-vs-B fork on 2026-07-24. **Option A shipped** - `spoken: z.string().optional()`
at `schema.ts:1026`, routed by `05.48-emit-spoken-bubble`, with Option C's fail-closed guard
attached. SOW-02's three grounds for A are ratified as the reasoning: the engine boundary
(`RULING-053` s2), descriptor-fed persistence (`RULING-062` s2(b)), and the orphan case.

**Also read `RULING-105` A2** - the spoken account is materially longer than the notation it
replaces, which couples this stream's feature to `RULING-098`'s bubble-drift work.

## WHY THIS FILE EXISTS AT ALL
I answered SOW-02 inside `RULING-105`'s amendment body. **The board did not see it, and SOW-02
rendered OPEN.** `BOOT-MASTER` s5: *"requested_by MUST NAME THE FILE - prose does not close the loop:
the board matches EXACTLY."*

**An amendment's prose is not a delivery path.** A ruling closes a request by NAMING it in
`requested_by`, and a correct answer in the wrong field is invisible - which is the same class as
the ghost `requested_by` this seat filed earlier today, inverted: then a named file that did not
exist, now an existing file that was never named.

**Both directions of one rule, paid twice in one session.** The mechanical form: after any ruling,
verify the row cleared - `sow-lint --triage | grep <stream>` - because the filing is not the
delivery, the FIELD is.

- DUCKTYPER/GOVERNANCE Master, 2026-08-03
