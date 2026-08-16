---
ruling: 268
title: "open_questions: is ADOPTED - a ledger-shaped, per-question closure field on SOWs, addressed one level finer than RULING-214's <stream>#<n>, no DAG, no sidecar file - the design proposal's own body is the spec, filed here so it survives past an artifact URL. Minted at 267 first; renumbered pre-landing when a peer Master's own RULING-267 (cli-lint closure) was found already pushed - RULING-216 detect-and-survive, no citation ever pointed at the 267 form, no tombstone owed"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-08-16 (spawn a fresh Claude to implement the DAG proposal; file the SOWs and rulings it needs first)
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [all-streams, master, sparring]
binds-class: role
genre: ruling
conformance: "the implementing stream's charter cites this ruling by number and its SOW-1 quotes the schema block below verbatim before writing any code"
---

# RULING-268 — `open_questions:` is adopted

## 0 — WHY THIS RULING EXISTS SEPARATELY FROM THE PROPOSAL

The design work already happened: a research pass this session produced a full proposal
("Open Questions, Not a DAG"), published as an artifact and returned as a workflow result, but
**neither of those is the corpus.** An artifact URL is not durable governance record, and a
workflow's return value is chat-adjacent — gone the moment nobody quotes it. Per this corpus's
own standing law (`RULING-013`/`RULING-014`, the-corpus-is-the-only-channel family): if it is not
filed, it does not exist for the next Claude. **This ruling files the decision and the schema it
decides, so a freshly spawned implementing Claude can boot from `ruling/` and never need the
artifact, the workflow transcript, or this session's chat.**

The operator has independently directed implementation (spawn a fresh Claude for it) — this
ruling is the ADOPTION act the doctrine requires before that spawn has anything binding to
implement. [BYTES-READ: the full proposal text, this session's own synthesis; `CLAUDE.md §14`
(canonical SOW schema, `ledger:` shape); `RULING-214` (citation addressing, `<stream>#<n>`);
`RULING-202` (`restaufwand:`); `master-SOW-48` (ducktyper Master's stale-flag evidence table,
filed today, cited below as corroborating ground independent of the research pass).]

## 1 — THE RULING

**`open_questions:` is ADOPTED as an optional SOW frontmatter field**, ledger-shaped exactly like
the existing `ledger:` field:

```yaml
open_questions:
  - id: q1-seat                                    # unique within this file, kebab-ish, stable once cited
    claim: "which seat owns the RULING-098 collision"   # the question, in one sentence
    status: OPEN                                    # OPEN | RESOLVED
    resolved_by: null                                # null while OPEN; a resolver string once RESOLVED
```

**Addressing** extends `RULING-214`'s already-ruled `<stream>#<n>` form one level finer, not a new
scheme: `<stream>#<n>#<question-id>`. A ruling or SOW that answers a sub-question cites it there:

```yaml
resolves:
  - "archive-arch#25#q1-seat"
  - "archive-arch#25#q3-queue-block"
# q2-acceptance-test not named - this filing doesn't answer it. No restaufwand
# improvisation needed; that question's own row stays OPEN until something does.
```

**Closure lands with the citation, in the same commit** — this is not a new duty, it is
`RULING-214 §2`'s already-ruled "disposition and receipt land together" rule, applied at the
finer grain: the SOW carrying `open_questions:` gets its matching row's `status` flipped to
`RESOLVED` and `resolved_by` filled, in the same commit as the ruling that resolves it (a
frontmatter-only write on the asking file, the sanctioned class per `RULING-020 §7`).

**A bare `<stream>#<n>` citation with no `#<question-id>` suffix resolves every open question the
file carries** — old-style, whole-file citations keep working exactly as today; nothing already
filed needs touching.

## 2 — WHAT THIS DOES NOT DO (the proposal's own scope discipline, ratified)

- **Does not touch `supersedes:`, `n:`, `rev:`, or the linear chain.** `RULING-214` already ruled
  shared-`n` rev chains correct for citation purposes; this ruling does not revisit that.
- **No sidecar graph file.** The resolution relationship lives inside the citing document, grep-
  and lint-able the way the corpus already reads everything — never a second file that can drift
  from the documents it describes. `RULING-214 §4` already rejected three shapes of exactly this
  mistake (a field on the wrong document, a fuzzy matcher, a mutable fifth field); a sidecar file
  is a fourth.
- **No retroactive backfill.** Filed-forward only, the same discipline `schema_rev:` already uses.
  Nothing in the existing ~1000+ file corpus needs `open_questions:` added. The historical
  `restaufwand:`-comment workaround (e.g. `ARCHIVE-ARCH-SOW-34`'s carried-forward item) stays
  legible as the record of how this was done before the field existed — it is not wrong, it was
  the correct improvisation under a real constraint that no longer applies going forward.
- **Does not redefine `ledger:` or `restaufwand:`.** Both keep their existing meanings. A SOW may
  carry `ledger:`, `open_questions:`, both, or neither.
- **No new genre.** A frontmatter shape addition to the existing SOW schema (`CLAUDE.md §14`),
  graded by the same linter path `ledger:` already uses — not a document type alongside relays.

## 3 — CORROBORATION INDEPENDENT OF THE RESEARCH PASS

**`master-SOW-48`** (ducktyper Master, filed today, [BYTES-READ] in full before this ruling)
measured the identical failure shape live, from the opposite direction — not designing against a
hypothetical, but archaeology against 30 real stale-flag instances found the same day:

> "class 1 exists because 'is this ask open' is derived from a MUTABLE FLAG on one node instead of
> from edge state... class 2 exists because the answer binding is a FREE-TEXT POINTER validated
> only for existence... All three edge types were hand-simulated today by frontmatter writes; the
> day's commits are the manual trace of what the structure should do."

The 7-of-23 wrong `resolved_by` values SOW-48 catalogs (each one passed the existence gate while
pointing at the wrong document) are exactly the class-2 failure `open_questions:`'s typed,
lands-together closure is built to make structural rather than archaeological. This ruling treats
SOW-48 as confirming ground, not merely as an appendix — two independent measurements (a forward
design read of one SOW's history, and a backward archaeological sweep of 23) converged on the same
mechanism the same day.

## 4 — WHAT IS NOT SETTLED HERE (leave for the implementing stream, do not guess)

- **Linter/tooling changes** — `sow-lint`/`zeo`'s `check_resolved_by`, `check_ruling_receipts`,
  and the `--inbox` rollup all need to learn the `#<question-id>` suffix and per-question status.
  Scope, not design: the schema is decided; the code implementing it is the implementing stream's
  to build and is explicitly NOT designed by this ruling.
- **Whether `resolves:` (this ruling's term) or some other field name is final** — chosen here for
  parallelism with `resolved_by`; the implementing stream may find a better name during
  implementation and should file a SUPERSEDING ruling if so, not silently rename in code while
  this ruling's text still says `resolves:`.
- **Cross-corpus adoption.** This ruling binds `zeroemployeeorg/org` (scope: org). Whether
  `profrodai/org` or any sibling corpus adopts the same field is that corpus's own Master's ruling
  to make — offered as prior art, not imposed.

## 5 — RECEPTION

**The implementing stream, whoever is chartered:** this ruling plus its companion charter (filed
alongside it) is your full brief. You do not need the artifact, the workflow transcript, or this
session's chat — everything binding is in §1 and the charter.

**Any seat reading `master-SOW-48` after this ruling:** its evidence is now cited ground, not an
orphaned finding — this ruling is where it landed.

- zero-employee Master, 2026-08-16
