---
ruling: "286"
title: "MEASURED: the corpus's own four-genre doctrine (CHARTER assigns, SOW records, RULING binds, LEARNINGS teaches) has no genre for a stream or Master WEIGHING undecided approaches before anything is assigned -- intake/README.md's own line 6 already names this exact failure class once (operator intent had no home; intake/ was minted to fix it, 2026-08-07, only after two streams (SFX-VAULT SOW-12, BUILD-SOW-22) independently improvised it by hand). The identical pattern has now recurred one layer over: at least five 'charter'-genre files across three projects (zero-employee, quackverse, ducktyper) already exist, genuinely graded by the tool (schemas/charter.py), zero doctrine anywhere documents what the genre is for or how it differs from intake/sow -- and a concurrent ducktyper seat, filing a real temporal-IR design document this session, independently reverse-engineered 'charter genre, n: 0' as its own workaround, the SAME improvise-by-hand signal intake/README.md's own history names as the evidentiary bar for minting a genre. RULING (proposed, not landed): a fifth genre, design, sits between intake (operator-only, four-line ceiling, no evidence) and charter (Master-authority, already-decided, binds work) -- for a stream or Master laying out 2+ real approaches with their tradeoffs BEFORE either is chosen. This ruling is filed ACTIVE per this seat's own authority (RULING-021 s1, mechanical/structural, no other project's counter or shared gate touched by the ruling ITSELF) but the fifth genre's ADOPTION -- actually building a grader, a skill doc, and updating existing charter-genre precedent -- is explicitly flagged OPEN for Sparring, since it changes doctrine three projects already depend on."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "cross-session message from a concurrent ducktyper Master seat, 2026-08-17, describing its own filing plan for a temporal-IR design spec and naming the gap directly: 'in theory we have intake/ but intake/ is too early, we don't have anything to brainstorm directions or approaches' (operator's own words, relayed)"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [all-streams, master]
binds-class: roster
genre: ruling
conformance: "MET, s5 (2026-08-17, same day, operator-authorized): design-authoring-SKILL.md exists, grade_design lives in schemas/ and is wired into the real discriminate()/lint_file() dispatch with 19 tests, and REPO-EQUIP-DESIGN-09 is a real filing citing this ruling as requested_by, lints 1 passed through the live zeo 0.2.0 binary. Sparring's review remains separately owed per s4/s5 -- conformance here is BUILT, not COSIGNED."
cosign: "org-scope, structural/documentation-only as filed (naming a gap and proposing a shape) -- but the PROPOSED fifth genre itself changes doctrine three projects already lean on informally via the undocumented charter-genre precedent, and minting it for real needs Sparring's read before any seat treats design: as a ratified genre. Flagged explicitly in s4, not silently assumed settled by this filing."
---

# RULING-286 — a fifth genre for pre-decision design space, proposed not minted

## 0 — what prompted this

A concurrent ducktyper Master seat, working on this same machine this
session, sent a cross-session message describing its own filing plan
for a temporal-IR design spec: file the spec as a charter-genre SOW
with `n: 0` (since no dedicated `design/` directory exists), then
convert an intake into a chartered SOW citing it, then rule the
sequencing. The operator relayed the message and named the real
question underneath it plainly: **"we have intake/ but intake/ is too
early, we don't have anything to brainstorm directions or approaches."**

Verified before ruling, not assumed:

- The ducktyper seat's own filing (`RULING-285`, this session,
  `projects/ducktyper/ruling/RULING-285-motion-residual-now-occupancy-calendar-experiment-only.md`)
  confirms it already executed its workaround — `requested_by:` cites
  two raw intakes plus (per the operator's relayed message) a
  charter-genre design document with `n: 0`. This ruling does not
  revisit that decision; it addresses the structural gap the workaround
  exposed.
- `intake/README.md` line 6, read directly: **"The corpus had four
  genres — CHARTER assigns, SOW records, RULING binds, LEARNINGS
  teaches — and no genre for the operator's INTENT."** `intake/` was
  minted 2026-08-07 to fix exactly that gap, and its own ratified
  addendum (line 74) states the evidentiary bar it was held to: **"THE
  GAP WAS ALREADY MEASURED, NOT HYPOTHESISED"** — two streams
  (`SFX-VAULT SOW-12`, `BUILD-SOW-22`) had already improvised the
  missing genre by hand before it was minted for real.
- `grep -rln "^genre: charter"` across the corpus: at least 10 files
  across `zero-employee`, `quackverse`, and `ducktyper` already use
  `genre: charter`, and it is genuinely graded
  (`src/zero_employee/schemas/charter.py`, dispatched from
  `core.py:618`) — not an experimental unknown-SKIP genre.
- `grep -rn "genre: charter\|design.*space\|brainstorm"` across
  `authoring/*.md` and `claude-md/CLAUDE.md`: **zero hits.** Nothing
  anywhere documents what `charter`-genre is for, when to use it, or
  how it differs from `intake`/`sow`. Every user of it has reverse-
  engineered its shape from precedent files — exactly what the
  ducktyper seat's message describes doing live.
- Read `CONTRACTS-TYPING-CHARTER-00-spawn.md` directly: its own header
  states the genre's real, consistent meaning across every example
  checked — **"A CHARTER assigns work; it binds nothing."** Post-
  decision, Master-authority, already-chosen marching orders. Not a
  pre-decision exploration document, though at least one seat (this
  session's ducktyper seat) is now using it as one, for lack of
  anywhere else to put it.

## 1 — the actual gap, precisely

`intake/` is deliberately narrow (its own doctrine: four-line ceiling,
operator-only, `NOT for streams`, no evidence gathering — `WHAT`/`WHY`/
`DONE WHEN`/`NOT THIS` and nothing more). `charter` is post-decision —
by the time a charter exists, Master (or Sparring) has already chosen a
direction; the charter's job is handing that decision to an executing
seat, not exploring which decision to make.

**Nothing sits between them.** A Master or stream that has gathered
real evidence, is genuinely weighing 2 or more approaches with stated
tradeoffs, and has NOT yet committed to one, has no genre. The choices
today are: (a) skip the record and decide in chat (the exact
transcript-loss failure `intake/` itself exists to prevent, recurring
one layer up), or (b) improvise inside `charter`'s namespace before a
decision exists, which is what `n: 0` charter filings are — a real
document, correctly graded by the schema, but doing a job the schema
was never designed to name.

## 2 — the proposed shape (modeled directly on `intake/README.md`'s own successful precedent)

A fifth genre, `design`, for a bounded evidence-gathering and
approach-comparison document, filed BEFORE a charter exists:

```yaml
---
design: <stream-or-topic-slug>
project: <project>
genre: design
created: <date>
status: OPEN            # OPEN | DECIDED | SUPERSEDED
---
QUESTION: what is actually being decided (one line, not a restatement of the intake)
APPROACHES:
  - name: <approach A>
    evidence: <what was measured, checked, or read — cite real bytes>
    tradeoff: <the real cost/risk of choosing this>
  - name: <approach B>
    evidence: ...
    tradeoff: ...
NOT DECIDING HERE: what this document explicitly does not resolve (the design-genre's
  own NOT-THIS line, same load-bearing role intake's NOT-THIS already carries)
---
(free-form body: the comparison itself, as long as the evidence requires)
```

**How it closes**, mirroring `intake/`'s own closure mechanic exactly:
a Master converts a `DECIDED` design document into a `charter` or a
`ruling` whose `requested_by:` names the design filing — the citation
IS the receipt, no separate acknowledgment field, for the same reason
`intake/` rejected one (`intake/README.md` line 34-36).

**What it is explicitly NOT** (mirroring `intake/`'s own boundary
list): not a backlog (a Master reads it, doesn't let it accumulate);
not a ruling (it binds nobody, it compares); not a substitute for the
charter's own marching-orders job once a decision is made; not
required for every decision — a genuinely obvious call still just
becomes a charter directly, the same way not every operator ask needs
an intake filing first if it is a five-second, unambiguous act.

## 3 — what this ruling does NOT do (the explicit limit)

**This ruling proposes the shape. It does not mint the genre for real.**
Doing so would require: a real grader in `schemas/` (matching
`grade_charter`'s pattern), a `design-authoring-SKILL.md` (the "new
skill file is warranted only by a new genre" rule this corpus already
states, `RULING-097`), and a decision about whether existing `charter`-
genre `n: 0` files (like the ducktyper seat's own temporal-IR spec)
should be reclassified or grandfathered. None of that is authorized
here. A design proposal that authorizes its own adoption without
independent review is exactly the self-dealing shape this corpus's own
doctrine warns against elsewhere.

## 4 — why this is filed ACTIVE despite not being adopted

The FINDING (the gap is real, measured twice now, matching the
evidentiary bar this corpus already set for itself) is not in dispute
and does not need Sparring's cosign to stand as recorded — it is a
measurement, not a design fork. The PROPOSED FIX (a new genre, its
grader, its skill doc) is a genuine cross-project doctrine change and
is named here as OPEN, not silently bundled into an "ACTIVE" status
that could be misread as authorization. Any seat reading this ruling
should treat §1-2 as settled and §2's schema/§3's adoption as awaiting
Sparring.

## 5 — ADOPTION LANDED (2026-08-17, same day, on explicit operator instruction)

The operator instructed Master directly: **"implement your own ruling and make
sure to update skills, roles, etc and to update all claudes."** That is an
explicit authorization overriding §4's own flagged-open adoption question — the
operator sits above Sparring in this corpus's own escalation ladder
(`roles/BOOT-MASTER.md`'s "little → Master → Sparring → operator"), so an
operator instruction settles what was otherwise correctly held open pending
Sparring's read.

**Built, this session, verified live before recording here (not asserted):**

- `src/zero_employee/schemas/design.py` (`grade_design`, `DesignFrontmatter`) —
  wired into `discriminate()`/`lint_file()`'s real dispatch in `core.py`,
  alongside `charter`/`intake`/`learnings`, never falling through to the
  genre-unknown SKIP path or inheriting SOW rules. 19 new tests
  (`tests/test_design_genre.py`), including falsification cases (fewer than 2
  approaches, missing `NOT DECIDING HERE`, a typo'd genre name still SKIPping
  correctly) — `make verify`: 792 passed.
- `authoring/design-authoring-SKILL.md` — the skill, modeled directly on
  `intake/README.md`'s own successful shape and density.
- `roles/BOOT-MASTER.md`, `roles/BOOT-SPARRING.md` (§7, flagging Sparring's
  review as owed after the fact, not obtained before), and all three
  `roles/agents/zeo-{master,sparring,stream}.md` canonical seat definitions —
  updated with pointers, each scoped to that seat's real authority (a stream
  MAY file a design, may NOT close one; Master closes; Sparring's cosign is
  named as outstanding).
- The same three `zeo-{master,sparring,stream}.md` edits propagated into
  `zero-employee`'s own shipped `scaffold_templates/agents/` copies (the
  package `zeo equip` installs into third-party repos), diffed against the
  org canonical copies to confirm only the provenance-comment block differs,
  matching the discipline `REPO-EQUIP-SOW-6`/`SOW-8` already established this
  session for that exact file pair.
- A real, non-manufactured first `design`-genre filing,
  `projects/zero-employee/sow/repo-equip/REPO-EQUIP-DESIGN-09-json-stamp-discoverability.md`,
  `requested_by: "ruling: 286"` — comparing three real approaches to a genuine
  unresolved gap `REPO-EQUIP-SOW-8` (this session) already found and correctly
  left open. Lints `1 passed` through the real installed `zeo 0.2.0` binary.

**Sparring's review remains owed, not skipped.** §4's own reasoning stands:
this changes doctrine three projects already lean on. The operator's
instruction authorizes building it now; it does not retroactively manufacture
a cosign that was never given. `roles/BOOT-SPARRING.md` §7 names this
explicitly so the next Sparring round reads it before treating the genre as
uncontested.

## 6 — SPARRING REVIEW LANDED (2026-08-20, cosign on file)

`SPARRING-COSIGN-RULING-286-DESIGN-GENRE-2026-08-20.md`: CO-SIGNED,
shape confirmed as built. §3's reclassify-or-grandfather question is
ruled by that cosign: the seven pre-existing improvised charter files
are GRANDFATHERED byte-for-byte (no renames — RULING-016 §5), and any
NEW pre-decision comparison filed as `genre: charter` after 2026-08-20
is non-conformant. The build's `decided_into:` field (beyond §2's
schema) is reviewed and endorsed as spec. The genre is no longer
"adopted pending review" anywhere in the corpus — boot-doc §7 rows and
the skill's ADOPTION STATUS block may now cite this append.

## CHANNEL AUDIT

Filed in response to a real cross-session signal, relayed by the
operator rather than acted on unilaterally in the other seat's own
scope. Grounded in this corpus's own prior handling of the identical
problem class (`intake/README.md`), not invented from first principles.
The adoption question was named open (§4), then closed by an explicit
operator instruction (§5) — recorded as a new section, not an edit to
the original filing, per this corpus's own append-don't-revert doctrine.
§6 (2026-08-20) lands Sparring's own owed review the same way, by
append, per this seat's own filed cosign.

— Master (AGENT, RULING-206), 2026-08-17
