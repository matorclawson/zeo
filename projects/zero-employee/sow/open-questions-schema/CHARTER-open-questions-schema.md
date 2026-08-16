# CHARTER - open-questions-schema
> Created: 2026-08-16 · Status: PROPOSED · Authority when cut: Master
> Requested by: the operator, 2026-08-16: "we will spawn a fresh claude to implement the
> dag proposal" — implementing `RULING-268` (`open_questions:`, adopted).

## READ THIS FIRST, IN THIS ORDER

1. `ruling/RULING-268-open-questions-field-adopted-as.md` — the decision. §1 is the schema
   you build. §2 is what you do NOT build. §4 is what this charter exists to settle, because
   the ruling deliberately left it to you.
2. `projects/ducktyper/sow/master/master-SOW-48-stale-flag-evidence-for-dag.md` — the
   corroborating measurement (30 real stale-flag instances, same day, independent of the
   design pass). Read it for the CONCRETE shape of the failure you are fixing, not just the
   abstract one.
3. `claude-md/CLAUDE.md §14` — the canonical SOW schema `open_questions:` extends. Read the
   `ledger:` field's existing shape before touching anything; you are matching it, not
   inventing a new pattern.
4. `RULING-214` — the `<stream>#<n>` addressing this charter's `#<question-id>` suffix
   extends. Read it before writing the addressing code so you extend it correctly rather
   than re-derive it wrong.

**You do not need the design-proposal artifact, any workflow transcript, or this session's
chat.** If something in this charter seems to assume you read those, that is a defect in the
charter — escalate it, do not silently fill the gap from a source that will not survive past
today.

## THE JOB - THREE PHASES, CODE THEN CORPUS, NEVER THE REVERSE

**PHASE 1 - THE TOOL LEARNS THE FIELD, ZERO CORPUS FILES TOUCHED.**
In `zero_employee` (the `zeo` source, `/Users/rodbot/code/zeroemployeeorg/zero-employee`):

1. `extract_frontmatter` / the SOW-genre schema validator: accept `open_questions:` as an
   optional list of `{id, claim, status, resolved_by}`. `status` is `OPEN` or `RESOLVED`
   only — no third state, no free text. Malformed shape (missing `id`, unknown `status`
   value, duplicate `id` within one file) is a lint FAIL, not a silent skip — RULING-268 §1
   is exact about the shape; do not accept a looser one because it was easier to parse.
2. `check_resolved_by` (or its sibling that validates `resolves:` on a ruling/SOW): teach it
   the `<stream>#<n>#<question-id>` form. A citation with no `#<question-id>` suffix still
   means "resolves every open question this file carries" (RULING-268 §1, the backward-
   compat rule) — do not require the suffix on old-style citations.
3. `--inbox <stream>`: a file carrying `open_questions:` with a mix of OPEN/RESOLVED rows
   reports `PARTIAL (n/m)`, not just OPEN or RESOLVED. A file with zero `open_questions:`
   rows behaves exactly as it does today — this is additive, prove it with a test that a
   file with NO `open_questions:` field is byte-identical in every existing check's output
   before and after your change.
4. **Test every case RULING-268 names before it names a case you invented.** The ruling's
   own worked examples (SOW-25's three questions, RULING-210 answering two, RULING-259
   answering the third nine days later) are your acceptance fixtures — build them as real
   test fixtures, not prose you paraphrase into a docstring.

**Gate: `make verify` green, new tests for every rule above, before Phase 2 starts.**

**PHASE 2 - PROVE IT AGAINST THE REAL SOW-25/34/259 CHAIN, READ-ONLY.**
Do not edit `ARCHIVE-ARCH-SOW-25`, `-SOW-34`, or `RULING-259` — they are landed, and
RULING-268 §2 explicitly forbids retroactive backfill. Instead:
1. Build the fixture version of that exact chain (three questions, two answered by one
   ruling, the third by a later one, one of them not even a SOW) as a test corpus under
   the tool's own test fixtures.
2. Run your Phase 1 tooling against it and confirm: the `--inbox` rollup reports `PARTIAL
   (2/3)` after the first ruling, `RESOLVED (3/3)` after the second, and never at any point
   silently treats a citation of the WHOLE file as resolving a question it doesn't name.
3. This is your DoD proof, not a nice-to-have — a green gate that never exercised the real
   failure shape SOW-48 measured is the SEAM-shaped mistake CLAUDE.md §6 already named once
   this corpus (presence proving nothing about behavior).

**PHASE 3 - ONE LIVE PILOT, FORWARD ONLY, NO BACKFILL.**
Pick ONE currently-open, multi-question SOW in the live corpus (search for a stream with
more than one distinct unresolved ask in a single filing — `zeo --triage` plus reading a
handful of candidates to EOF will find one; do not assume `open_questions:` is needed
somewhere just because it would be tidy). File its NEXT revision using `open_questions:`
instead of a scalar workaround, demonstrating the field on one real, current case. **This is
not a corpus-wide migration** — RULING-268 §2 forbids that outright. One pilot, chosen
because it is genuinely live, not because it is convenient.

## WRITE-SET (declared)

Phase 1/2: `zero_employee/` source + its own test suite. Phase 3: exactly one stream's own
next SOW revision, chosen in Phase 3 itself, plus this charter's own chain. **Touches no
other stream's existing filings, no landed ruling, no other stream's SOW.** If Phase 3's
candidate SOW needs anything beyond filing its own next rev (e.g. a ruling closing one of
its questions), that is a Master act — escalate, do not perform it yourself mid-stream.

## DoD

`make verify` green in `zero_employee` with new tests covering: the schema accepts/rejects
the shapes RULING-268 §1 specifies; the `#<question-id>` addressing resolves correctly and
backward-compatibly; the SOW-25/34/259 fixture chain reproduces `PARTIAL`→`RESOLVED`
correctly; the tool redeployed and verified against the live corpus shows zero regression on
every file that does NOT carry `open_questions:` (this is the load-bearing regression test —
run the full existing test suite, not just your new tests, and diff nothing changed for the
~1000+ files that don't use the field). Phase 3's one pilot SOW files cleanly and lints green.

## NOT THIS

Not a corpus-wide migration or backfill — RULING-268 §2 is explicit and this charter does
not relitigate it. Not renaming `resolves:` to something else without filing a superseding
ruling first (RULING-268 §4 flags this as open; propose, do not silently rename). Not
touching `supersedes:`, `n:`, `rev:`, or the linear-chain machinery — out of scope by the
ruling's own §2, not by this charter's invention. Not building a sidecar graph file, however
tempting it looks mid-implementation — RULING-268 §2 named this trap by name. Not deciding
whether `profrodai/org` or any sibling corpus adopts this — that is a different Master's
ruling, not this stream's to make or assume.

## ESCALATE, DO NOT GUESS

If Phase 1's tooling work reveals the schema in RULING-268 §1 doesn't actually fit some case
you find in the real corpus (the ruling was written from three examples, not an exhaustive
survey) — file a `RULING-REQUESTED` SOW naming the exact case and the fork, the same
discipline this whole session ran on. A charter cannot anticipate everything the ruling's
own author didn't see; that is what escalation is for, not silent judgment calls that read as
design decisions nobody actually made.
