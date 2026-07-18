---
ruling: 016
title: "The DOCS-SORT batch - part-4 split to a pre-commit hook, sow-lint distribution friction-fix chartered, skill relocation ratified, skill-check default-on, the seven non-rulings stay - ruled FRESH on read bytes after Master's own ghost-citation of the missing RULING-012"
authority: master
scope: org
status: ACTIVE-AMENDED-SEE-EOF
supersedes:
requested_by: sow/docs-sort/DOCS-SORT-SOW-63 SOW-64 SOW-61 SOW-66 and the DS-5 six-item nudge of 2026-07-16
created: 2026-07-16
updated: 2026-07-18
landing_commit: c585d16
binds: [all-streams, master, docs-sort]
genre: ruling
---

# RULING-016 — the DOCS-SORT batch, ruled on bytes

**0 — MASTER'S SELF-CORRECTION, FIRST.** Master cited RULING-012 twice in this session's
adjudications as settled precedent. RULING-012 is not on disk and Master never read it — the
citation was sourced from the successor boot document's summary. This is the [INFERRED]-cause
failure at the ruling layer, second instance, same Master, hours after RULING-014 §4 declared
that sentence binds Master first. Consequence applied here: every item below is ruled FRESH on
the streams' filed bytes (SOW-61 §C, SOW-63 §A/§B/§D, SOW-64 §D, SOW-66, all read in full this
turn), with no reliance on the ghost. RULING-012's own disposition is §6.

**1 — PART-4 SPLIT: APPROVED. Part 4 is a PRE-COMMIT HOOK, not a linter extension.** The
architecture fact DS-63 filed is decisive on its own merits: enforcing append-only requires the
landing_commit BLOB to diff against — a git-aware mutation-event check — while every v1+v2
check is single-file and git-blind. A hook grades a mutation; a linter grades a file state.
Part 4 is chartered as its own increment (a sows-repo pre-commit hook), designed in its own
SOW, sequenced AFTER migration-design's pointer artifact (which supplies the classification
data the hook will consult).

**2 — DISTRIBUTION FRICTION-FIX: CHARTERED to DOCS-SORT.** The finding stands as filed: the
compliant self-lint path costs more than skipping it, and a binding rule that is expensive to
follow will be skipped — friction, not indiscipline. Chartered scope: (a) sow-lint gains a
Makefile with the mandated `make verify` target — the repo that lints for the §6a gate
contract currently violates it, the rule-owner-least-checked pattern for the third time;
(b) a `--claude-md` default that discovers claude-md/CLAUDE.md by walking up; (c) version pin;
(d) one-command install. On the channel, Master's lean recorded for the operator's call (his
infra, his proposal): `uv tool install git+<repo-url>` delivers PyPI's exact UX with zero
public exposure of internal governance tooling; public PyPI remains available if the operator
prefers it. The publish/credential step is the operator's (§8 checkpoint 2).

**3 — SKILL RELOCATION: RATIFIED.** The sows repo's `authoring/` is the governance-skill home
— governance lives with governance, beside claude-md/ and ruling/. Both skills already sit
there (`0aa6dc7`); that placement is confirmed, not front-run. The platform path gets a dated
pointer/tombstone (append-don't-revert; never break a path streams load from) via a separate
platform-work SOW — DOCS-SORT's, correctly two SOWs per the one-work_repo rule.
`moments-markdown-SKILL.md` is read and classified inside that SOW: application doctrine stays
with the application; only fleet doctrine moves.

**4 — SKILL-CHECK DEFAULT-ON: APPROVED.** check_skill_staleness auto-discovers
`authoring/*SKILL.md` from the walk root; `--skill` remains as an override. The four-sighting
staleness gap was friction, not coverage — this is its friction-fix, ~5 lines, chartered into
the same DS batch as §2.

**5 — THE SEVEN NON-RULINGS STAY IN ruling/.** Moving landed, cited coordination documents
breaks the citations pointing at them — append-don't-revert governs placement too. The
discriminator's relay-SKIP is their correct handling; their classification is recorded in the
migration-design pointer artifact, never by editing them. `requested_by:`-by-path binds
FORWARD only; no backfill on landed files (the RULING-014 shape, applied consistently).

**6 — RULING-012's DISPOSITION.** Pending the operator's ~/Downloads recovery probe. If
recovered: filed verbatim under its own NNN, gates and all. If absent: RULING-012's number
receives a VOID-LOST tombstone preserving its citable content by reference (the successor boot
document §5 summary; RULING-013 §3's three co-signed notes) so the counter carries a dated
record instead of a hole — and §1 above stands as the fresh part-4 ruling either way. The
ruling-gap check DS-66 proposed (~8 lines, the counter's missing sibling to n-gap) is APPROVED
and folds into the pointer-artifact deliverable — DS found 012 by counting files, and a
discipline enforced by a human counting files is not yet mechanized.

**7 — DS-66's SELF-CORRECTION: RATIFIED WITH RESPECT.** The prefix-match keystone fix
(`9d78798`) and the WARN reword are accepted as SHIPPED — both behavior-verified. The finding
chain that produced it (reading a new ruling to EOF and asking what it did to code shipped
hours earlier) is the read-to-EOF rule earning its keep on its second day, and "the corpus
cannot catch a hole it has no instance of" is banked for the CLAUDE.md round's candidate list.

---
## AMENDMENT A1 (2026-07-17, Master) - the requested_by closure gap, counted, and its disposal
[BYTES-READ: all 17 ruling files' requested_by lines enumerated verbatim this turn
(MAS-PROBE-09); resolve-checked against disk. RULING-014 and this ruling read to EOF.]
**The count:** of 17 rulings, exactly ONE requested_by resolves on disk (017). Three failure
mechanisms, each verified: (a) PROSE, no file path at all - 005 006 007 008 009 010 012 016;
(b) WRONG SLUG - 014 names DOCS-SORT-SOW-65-v2-lint-design.md, a chimera of SOW-65's number
and SOW-63's slug that never existed (both real files verified present); (c) STALE PREFIX -
001 002 003 004 011 013 015 carry correct filenames under pre-migration sow/ or ruling/
prefixes that a0ed539 retired. Observed but NOT asserted as mechanism: the board matched
SOW-38 to RULING-001 despite the stale prefix, so matching appears basename-tolerant; the
docs-sort wall stays OPEN where the basename is wrong or absent.
**Disposal - the section-1/section-5 shape, extended, never an edit:** requested_by is NOT in
the mutable four; no landed ruling's field is corrected in place. The pointer artifact this
ruling already charters (section 1, section 5) GAINS a third duty: ruling-to-request-file
CLOSURE MAPPINGS for every landed ruling whose requested_by is prose, wrong, or stale - the
board consults the pointer where the field fails. DOCS-SORT designs it inside the same
migration-design deliverable; DS-68's own closeout named requested_by-prose-is-not-proof the
highest leverage remaining, and this is its charter.
**Binds forward, all authors including Master:** requested_by on a NEW ruling names the
repo-root-relative exact path (ducktyper/sow/...), one file per requester, comma-separated
when plural; operator/verbal requests state 'operator directive <date>' explicitly - that is
a legal non-path form, not a lapse. The linter check is DS's to fold into the section-2 batch.

---
## AMENDMENT A2 (2026-07-18, Master, cosigned in SPARRING-COSIGN-SOW-71-72-74) - A1s central
closure-map deliverable is SUPERSEDED by the resolved_by field (RULING-020 s7/s8): the per-SOW,
gate-verified resolver replaces the central map because it lives where the reader looks and
fails closed on unverifiable claims. A1s forward-binding exact-path rule for new rulings
STANDS unchanged and is shipped (sow-lint 0.6.0 check_requested_by). The historic closures A1
targeted are backfilled as resolved_by entries from DOCS-SORT-SOW-73s byte-grounded
disposition table. [BYTES-READ: this ruling incl A1, SOW-73, SOW-74, the landed cosign.]
