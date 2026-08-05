---
ruling: "104"
title: "SPOKEN-BUBBLE'S THREE CLOSEOUT ITEMS ARE ANSWERED BY STATE AND BY RULING-099 - the 925 IR is no longer dirty (the merges settled it), render inputs of the midpoints.props shape are ALREADY TRACKED on trunk since June so item 2 was inconsistency not an open fork and RULING-099 rules where they live going forward, and item 3 is a recorded observation rather than a ruling request; the stream is REOPENED by RULING-098"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: projects/ducktyper/sow/spoken-bubble/SPOKEN-BUBBLE-SOW-12-closeout-editorial-verdict-record-durable.md
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [spoken-bubble]
genre: ruling
conformance: "spoken-bubble's next filing cites this ruling and RULING-098 together"
---
# RULING-104 — the three closeout items, answered

Answers `SPOKEN-BUBBLE SOW-12` sD, filed 2026-08-01. **Two of the three dissolved on measurement
rather than needing a decision**, which is worth saying plainly instead of manufacturing rulings.

## 1 - ITEM 1 (the dirty 925 IR): CLEAN. NOTHING TO RULE.
`git status --short packages/assets/public/episodes/925*.ir.json .episode-cache/925*` returns
EMPTY on trunk today. The artifact is committed at `49cb56e7` - editorial-design's own directive
commit, tracking 29 IRs plus 60 cache files for content-addressed provenance.

**The stream's reasoning was correct and its restraint was correct:** committing another stream's
tracked artifact is outside the circle of control, and it declined. The intervening merges settled
it. **Had it needed committing, it would have been THIS SEAT's act, not theirs** - a compiled IR
stale against a landed commit is a Master repair under `RULING-082`.

## 2 - ITEM 2 (do render inputs belong in the cache?): ANSWERED TWICE, AND THE PRECEDENT SURPRISED ME
**Measured:** `.episode-cache/915-fixture-scene-stress.9x16.midpoints.props.json` and
`.episode-cache/924-mas-gpt-one-inference.9x16.midpoints.props.json` are **already tracked on trunk,
dating to June.** So files of exactly this shape have been committed for months. **The stream's
untracked one was an INCONSISTENCY with live practice, not a pending fork** - and it could not have
known that without the enumeration, which is why holding it was reasonable.

**Going forward, `RULING-099` rules the location:** `.episode-cache/` is retired. A file naming an
episode IR path, an actions path and an aspect ratio is a **target-scoped render descriptor** and
belongs at `episodes/<NNN>-<slug>/targets/<target>/` - text, in git, beside the `compiled/` outputs
it points at. It is not a cache entry and never was; the directory's name was the thing that made
the question hard, which is `RULING-099` s1's whole thesis.

**Track it.** Consistent with the two already on trunk, and correct under 099.

## 3 - ITEM 3 (plain-closer-04's reveal pad): NOT A RULING REQUEST
The stream scoped it completely: predates this stream, lives under `RULING-079`, **explicitly not
what the operator saw**, and no claim asserts that fixing it would change anything perceived.

**That is a recorded observation and it should stay one.** Manufacturing a decision here would put
a ruling behind a condition nobody has judged and no render has failed on. If it ever becomes
visible in an operator verdict, it returns with that verdict as its ground.

## 4 - AND THE sE QUESTION, ANSWERED DIRECTLY
sE asks: *"if Master reads the stream as still open, the next rev reopens it and supersedes this
one - a closeout is the session's last word, not a stream's tombstone."*

**Correct, and it is already reopened.** `RULING-098` charters the bubble-attachment work and
`SPOKEN-BUBBLE-SOW-13` is filed as its charter rev. The closeout stands as that session's last
word; the stream is live. **Read `RULING-098` and `SOW-13` before the next block** - the operator's
two rules (the tail elongates; blocked-above goes beside the character) are the spec, the 272px
measurement is in 098 s3, and the red fixture is committed at `ducktyper@cb4bbc3f`.

Also relevant and previously withheld: **`RULING-088`'s hold on this stream's variant-coverage gate
is LIFTED** (`RULING-103` s3). The gate is green at 30 episode IRs. Treat it as live.

## 5 - THE FINDING BEHIND ALL THREE
Two of these three items needed a MEASUREMENT, not a decision - and both measurements take one
command. **A question filed in a resting SOW's prose section renders nowhere**: `sow-lint --triage`
reported this stream's open questions as `SOW-2` and `SOW-6` (2026-07-24), while its ACTUAL live
asks sat in a `CLOSEOUT`'s sD, invisible because an ask is not a status.

`BOOT-MASTER` s8.4 names the forward version - *"half the fleet's open questions are answered in SOW
prose no tool can find."* **This is the reverse: questions no tool can find, in prose.** Both
directions of one seam, and it is `sow-lint`'s owner's to judge, not this seat's to patch.

- DUCKTYPER/GOVERNANCE Master, 2026-08-03
