---
ruling: 443
title: "VOIDED reservation - this id was reserved by a slow mint that completed after RULING-442 had already been filed by hand with the same subject; no ruling was ever authored here"
authority: master
scope: org
status: VOIDED
supersedes:
requested_by: "operator-runtime-recovery corr_runtime-recovery-20260910 mint-verb reservation artifact, no asking stream"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: []
genre: ruling
conformance: "This id carries no rule. It is retained as a tombstone so the integer is never re-minted and no reader mistakes the reservation for a lost or suppressed ruling; the substantive contract lives at RULING-442."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** VOIDED

# RULING-443 — VOIDED reservation, retained as a tombstone

**THIS ID CARRIES NO RULE. The contract it would have held is RULING-442,
`receiver structured result submission contract`, which was filed first.**

## What happened

`zeo mint ruling --words "receiver structured result submission contract"` was
invoked by Master and did not return. The cause was measured rather than guessed:
`next_ruling_id` computes in 0.23s over 388 files in 6 ruling homes, while
`scan_ref_ruling_claims` — documented in-source as an **advisory** widening of the
mint's field of view — runs `git fetch --all` and then walks **every**
`refs/remotes/*` ref with a per-ref subprocess. It exceeded 120s, then 20 minutes,
and eventually returned roughly forty minutes later.

By then Master had filed **RULING-442** by hand, using the id that
`next_ruling_id` itself had computed, and had recorded the tooling defect in that
ruling's §4. **The reservation then behaved CORRECTLY: it re-scanned, saw 442
taken, and claimed the next free integer — 443 — with the same slug.** No
collision occurred; the exclusive-create and re-scan worked exactly as designed.

## Why this file exists rather than being deleted

**Deleting a reserved id leaves a hole that looks identical to a suppressed
ruling.** Append-don't-revert applies to identifiers as much as to decisions: a
future reader finding 442 and 444 with nothing between them cannot tell whether
443 was never used, was withdrawn, or was removed. **The tombstone answers that
question permanently and costs one file.**

## The tooling finding, recorded once more where a mint-user will meet it

**The mint verb is effectively unusable in this corpus, and it blocks every seat
that must file a new ruling — not only Master.** The advisory ref-scan should be
**bounded or skippable**, since by its own docstring it is an advisory widening
and not a hard dependency. Until it is, a seat that needs an id can read it from
`next_ruling_id` and must then record — as RULING-442 §4 does — that the id did
not come from the verb.
