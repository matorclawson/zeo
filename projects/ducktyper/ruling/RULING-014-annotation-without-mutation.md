---
ruling: 014
title: "Landed rulings are annotated by APPEND and POINTER, never by edit - DS-65 ruled backfill-by-pointer; the read-to-EOF rule; the mutable status field is the top-of-file amendment flag"
authority: master
scope: org
status: ACTIVE-AMENDED-SEE-EOF
supersedes:
requested_by: sow/docs-sort/DOCS-SORT-SOW-65-v2-lint-design.md and sow/editorial-recon rev-r section C
created: 2026-07-16
updated: 2026-07-17
landing_commit: aca5a2e
binds: [all-streams, master, sparring]
genre: ruling
cosign: requested from Sparring - this ruling APPLIES the RULING-004 mutable-field spec, it does not change it; Sparring may veto or amend
---

# RULING-014 — annotation without mutation

**1 — DS-65 RULED: BACKFILL-BY-POINTER (fork 1, the stream's lean).** genre classification for
landed RULING-001/002/003 lives in a POINTER artifact, never in an edit to the landed files —
the same shape Sparring already ruled for arch-sep's ledger promotion. The pointer's home is
designed by DOCS-SORT inside migration-design (a manifest or index in ruling/, or lint-side
data — DS proposes, Master confirms; one deliverable, not a new charter). Until it exists the
discriminator's filename-shape classification stands, correct and sufficient — the three grade
clean today. Fork 2 (carve-out) REJECTED: no holes in a one-day-old spec. Fork 4 (supersede)
REJECTED as disproportionate.

**2 — THE WARN FIX IS RATIFIED (DS-65 §E).** A linter must never instruct a spec violation.
check_ruling's message re-words to point at the pointer mechanism, or drops until the pointer
home exists. DS was right to file this rather than quietly fix it: a gate advising its own
violation is a class, not a typo, and this ruling is the class's disposal.

**3 — THE READING RULE (standing, org-wide).** A ruling file is read TO EOF before acting on
it; amendments append, so THE LATEST APPENDED ACT GOVERNS where earlier body text conflicts.
A stream that acts on a ruling's title or early body without reading its amendments has acted
on a stale instrument. Corollary for authors: the frontmatter `status:` field IS in the mutable
four — it is the legal top-of-file signal. A ruling whose body has been materially amended
updates `status:` to carry an AMENDED marker (e.g. `ACTIVE-AMENDED-SEE-EOF`) so a top-down
reader is warned at line 2, not line 54. This disposes EDITORIAL-DESIGN rev-r §C's valid_to
request the legal way: the retired lines get their dated valid_to via an APPENDED amendment
(RULING-010 Amendment 2, filed this turn), and the status flag does the title's warning job.
The title itself is not in the mutable four and stays as filed — history, not instruction.

**4 — SCOPE NOTE.** ED §C called this "the amendment pattern's blind spot, not this
amendment's error." Half-accepted: the pattern had the blind spot, AND the amendment had an
error — its author (Master, this session) appended to a ruling whose body he had never read,
reversing a standing instruction while describing it as filling a gap. The evidence-class
discipline (RULING-013 §2) applies to the RULING LAYER's own citations: an amendment that
characterizes the ruling it amends has made a causal claim about bytes, and it carries
BYTES-READ or it does not file. That sentence binds Master first.

---
## AMENDMENT A1 (2026-07-17, Master) - this ruling's own requested_by names a file that never existed
[BYTES-READ: this ruling read to EOF this session; ducktyper/sow/docs-sort/ listed on disk
this turn - both DOCS-SORT-SOW-63-v2-lint-design.md and
DOCS-SORT-SOW-65-q5-mutable-field-collision.md exist; the named
DOCS-SORT-SOW-65-v2-lint-design.md does not and never did.]
The actual requester is DOCS-SORT-SOW-65-q5-mutable-field-collision.md (the q5 escalation this
ruling's section 1 answers); the filed field fused SOW-65's number with SOW-63's slug.
requested_by is not in the mutable four, so the field stands as history; the CORRECTION lives
here as the governing appended act (section 3 of this very ruling) and in the closure-mapping
pointer chartered by RULING-016 A1. Filed by the Master the section-4 sentence binds first.
