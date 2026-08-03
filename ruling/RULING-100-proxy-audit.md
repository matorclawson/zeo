---
ruling: "100"
title: "A REQUEST is not a RULING - SOW-52 and SOW-53 asked and were never answered while the grader cites them as Master rulings, so the n-collision behaviour is RATIFIED here on its merits rather than resting on a docstring's misreading; graded is computed fifteen ways and only two use the schema predicate, so ONE predicate is fixed for the whole board; and the burn-down denominator is predicate-dependent and SHRINKS as batches land, so it is restated as a live measurement rather than a constant"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/docs-sort/DOCS-SORT-SOW-52-ncollision-arming-escalation.md, projects/governance-layer/sow/docs-sort/DOCS-SORT-SOW-53-revchain-collision-refinement.md
created: 2026-08-02
updated: 2026-08-02
landing_commit: self
folds_into: authoring/sow-authoring-SKILL.md
conformance: "a code comment citing a SOW as authority names the RULING that answered it, or says UNRULED"
cosign: "org-scope; ratifies a live grader behaviour and fixes one predicate. Rides the Sparring bundle."
binds: [all-streams, master, ds-6, archive-arch]
genre: ruling
---
# RULING-100 - a request is not a ruling, a proxy is not a property

## 0 - WHAT THE AUDIT FOUND (GM-AUDIT-206)

`core.py:107` reads **"Master ruling (SOW-52)"**. MEASURED: DOCS-SORT-SOW-52 and SOW-53 both carry
`status: RULING-REQUESTED`, both carry `resolved_by: "superseded-by: SOW-55"`, **NO ruling names
either in `requested_by`**, and both still render OPEN on the board two weeks later.

**THEY ASKED. THEY WERE NEVER ANSWERED.** The grader encodes a decision nobody made.

This is RULING-012's disease in a new costume: not a cited file that does not exist, but a
citation that mistakes THE QUESTION FOR THE ANSWER. It is harder to catch, because the file is
right there and reads like authority.

THE SEAT THAT MISSED IT IS THIS ONE. GM-DS6-179 changed n-collision's scope citing that
docstring, flagged the risk in DS6-SOW-04 sE, and asked for this read - which is the only reason
it surfaced. The flag was worth more than the change.

## 1 - THE n-COLLISION BEHAVIOUR IS RATIFIED, ON ITS MERITS

Not because a docstring said it was ruled. Because it is correct and now proven:

- **Per-STREAM, not per-project.** The schema says n: is "a fresh increment for THE STREAM'S
  DIR". Keying on project alone made 19 streams' SOW-01 duplicates of each other - 78 ERRORs,
  every file correct as filed.
- **The FILENAME-PREFIX proxy stands for FLAT-LEGACY files only** (the shape SOW-52 proposed).
  A flat file has no stream directory, so the prefix is the only available ground.
- **Distinct revs are a rev-chain, not a collision** (the shape SOW-53 proposed as Option B).
- **A colliding GROUP is renumbered in birth order; a UNIQUE n is never touched**, because
  renumbering a validly-numbered file breaks every citation to it (RULING-016 s5).

SOW-52 and SOW-53 are hereby ANSWERED. Their next rev cites this ruling; the board's OPEN rows
close on the citation, which is the receipt (RULING-052 s1(c)).

## 2 - `resolved_by: superseded-by:` DOES NOT CLOSE A RULING-REQUEST

Both SOWs carried it and both stayed OPEN, and **the board was right.** RULING-052 s1(c): a
request is closed by a RULING, never by the stream moving on. `superseded-by` records that a
later rev exists; it does not record that anyone decided. The form remains valid for what it is
- provenance - but it is NOT a closure for `status: RULING-REQUESTED`. DS-6: the five accepted
forms keep their verification, and `superseded-by` stops suppressing an OPEN row.

## 3 - ONE PREDICATE FOR "GRADED", EVERYWHERE

MEASURED: fifteen call sites read frontmatter; **two** use `is_schema_shaped`. Lines 1006 and
1510 still test `startswith("---")`, and `board_rows` accepts any mapping - so a DELIVERY-NOTE
block still becomes a board row.

**"HAS A `---` BLOCK" IS A PROXY. "CARRIES A SCHEMA FIELD" IS THE PROPERTY.** Every projection
that decides graded-vs-pre-schema uses `is_schema_shaped`, one definition, no exceptions. This
has now been found on THREE independent vectors - flat files (archive-arch SOW-16), delivery-note
blocks (GM-DS6-199), mixed dirs (archive-arch SOW-18 s4) - which is a definition problem, not
three bugs.

## 4 - THE DENOMINATOR IS A MEASUREMENT, NOT A CONSTANT

RULING-098 s1 fixed it at **135, split**. That number was computed with the PROXY predicate and
is superseded. Re-derived with `is_schema_shaped` at GM-AUDIT-206: **125 wholly-dark + 159 in 11
MIXED dirs = 284 Class-A under projects/ducktyper/sow**, plus the 29 flat files elsewhere.

The delta from archive-arch's 279 reconciles EXACTLY - `279 + 10 - 5 = 284`: ten worldprops
delivery-note files their predicate counted as graded, minus Batch 1's five now migrated.

**A BURN-DOWN SHRINKS BY CONSTRUCTION.** Quoting it as a constant is how a moving number reads as
a broken one. Every statement names its predicate, its date, and which half.

**archive-arch's RUN is UNCHANGED at the 106 it re-derived and set-matched against SOW-06.** A
denominator correction is not a scope change; s3 of RULING-098 stands. The extra files surfaced
by the corrected predicate are the MIXED-dir class of s5, which is not theirs.

## 5 - THE MIXED-DIR CLASS IS A PROGRAM, NOT A BATCH

159 Class-A files sit in 11 dirs that also hold schema files. They are invisible to a projection
keyed on wholly-dark dirs. They need their own author and their own charter; nobody's RUN silently
grows to absorb them. Filed as the finding archive-arch marked [INFERRED] and correctly refused
to act on.

## 6 - THE CONFORMANCE

**A code comment citing a SOW as authority names the RULING that answered it, or says UNRULED.**
`# Master ruling (SOW-52)` would have been `# SOW-52 proposes; UNRULED as of <date>` and this
would have been caught the day it was written rather than a fortnight later by a seat that
happened to doubt its own change.

## 7 - RECEPTION

DS-6: s2 (superseded-by stops closing), s3 (one predicate, all fifteen sites), and the s6 comment
sweep. archive-arch: SOW-52/53 are answered, your RUN is unchanged, your s4 finding is s5 and is
not yours. Sparring: the bundle.

- GOVERNANCE Master, 2026-08-02
