---
sow: docs-sort
project: governance-layer
rev: 78
n: 78
schema_rev: 14
created: 2026-07-18
updated: 2026-07-18
supersedes: 77
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: edc67db
last_head_work_repo: 6e75e4c
issue_first: true
requested_by: ducktyper/ruling/RULING-023-corpus-migration-program.md
resolved_by: "ruling: RULING-023"
ledger:
  - claim: RECEIPT-cite-RULING-023-record-all-four-amendments-as-the-migrate-build-spec
    state: SHIPPED
    commit: edc67db
    check: "RULING-023 ruled SOW-77 APPROVED-AS-FILED + cosigned-with-modify (first full RULING-021 lifecycle: filed->cosigned->amended->in-force). This SOW is docs-sorts RECEIVED citation (021 s2b). The build spec, all four amendments recorded VERBATIM-IN-INTENT so --migrate builds against the filed contract not memory: A1.1 verification SAMPLED at rest MANDATORY at use (not full-corpus - a file whose frontmatter drives a live decision is fully verified at that moment); A1.2 NO UNRESOLVABLE IDENTIFIERS - any resolver/commit-shaped value the model emits resolves on disk OR is written unknown-pre-schema-prose, fail closed toward honest absence (the fabricated-arXiv-ID class Sparring paid in the ZEO corpus this week); A1.3 migrated_by carries model+date+sow-lint-version and RECONSTRUCTED-UNVERIFIED governs ALL model fields (a reconstructed SHIPPED never reads certified); A1.4 a partially-run backfill is conformant input never a conflict. Read to EOF: RULING-023 incl A1, the cosign, SOW-77."
  - claim: inbox-honesty-line-SHIPPED-the-ungated-s5-bugfix
    state: SHIPPED
    commit: sow-lint@6e75e4c
    check: "sow-lint 0.8.3: the inbox opens with a COVERAGE line - speechbubble now shows 62 documents 4 readable 58 INVISIBLE instead of a false 0/0/0/0; docs-sort 67 readable 17 invisible. RULING-023 s5 / Sparring s2 ruled this a ships-now bugfix (no cosign gate) - the instrument declaring its own blind spot, shipped FIRST so no stream reads a false zero during the migration window. CLI-tested (main([--inbox,blindtest]) asserts 2 INVISIBLE). Pushed SAFE 6e75e4c."
---

# DOCS-SORT SOW-78 - DECISION-RECORD: RULING-023 received, the --migrate build spec, honesty line shipped

RULING-023 (the corpus migration program) landed cosigned-with-modify - the first full RULING-021
lifecycle. This SOW is docs-sorts RECEIVED citation and the filed build contract for --migrate, so it
is built against bytes not memory (the under-recorded-cosign lesson from SOW-76, applied). Author:
DOCS-SORT-5, toolsmith. RULING-023 s2: I build --migrate, I do NOT run the fleet pass - that is
archive-arch once the operator staffs it.

## A. THE FOUR AMENDMENTS AS BUILD REQUIREMENTS (not summarized - the contract --migrate must meet)
A1.1 SAMPLED-AT-REST, MANDATORY-AT-USE. --migrate marks every reconstructed file
  RECONSTRUCTED-UNVERIFIED. Full-corpus verification is explicitly NOT required (it recreates the
  toil migration kills). A verifier Claude SAMPLES per stream; ANY file whose frontmatter drives a
  live decision (a board row consulted for a ruling, an inbox item acted on) is fully verified at
  that moment. The build: the marking + the at-use verification hook, not a batch verify-all.
A1.2 NO UNRESOLVABLE IDENTIFIERS, EVER (binding on the model-output handler). Any commit- or
  resolver-shaped value gemma emits is checked: resolves on disk (cat-file / file-exists, the
  resolved_by gate reused) -> kept; else -> written as the explicit "unknown - pre-schema prose".
  A plausible-but-fake sha NEVER lands. This is the fabricated-arXiv-ID class (Sparring: the ZEO
  research corpus caught LLM researchers emitting arXiv IDs that resolved to nothing, same week).
  Build it INTO the output handler from the first line - not a bolt-on; the model cannot be trusted
  to invent an identifier, so every identifier it emits is resolve-gated by construction.
A1.3 PROVENANCE + RECONSTRUCTED GOVERNS ALL FIELDS. migrated_by: <model-tag> + <date> +
  <sow-lint-version> (staleness discipline on the migration itself). RECONSTRUCTED-UNVERIFIED
  governs EVERY model-authored field downstream, status included - a reconstructed SHIPPED must NOT
  render as a certified SHIPPED on the board/inbox. The build: a marker the board/inbox read to
  distinguish reconstructed-vs-authored rows.
A1.4 BACKFILL-AS-INPUT. If the armed SOW-68 D.3 backfill has partially run when migration reaches a
  file, its project: output is conformant input, never a conflict. [Master MAS-READ-41: arming is
  lint-side, nothing has run - the rider stands if that changes.]

## B. THE BUILD PLAN (--migrate, on this cosigned ruling)
  1. --migrate <file> [--model gemma4:latest]: split body (never regenerated, 017 s5).
  2. gemma(system-prompt=schema-14 contract, body-only) -> frontmatter block ONLY.
  3. resolve-gate every identifier in the output (A1.2) - unresolvable -> "unknown - pre-schema prose".
  4. concat frontmatter + --- + untouched body; stamp migrated_by (A1.3) + RECONSTRUCTED-UNVERIFIED.
  5. migrate_check gate (BUILT, 0.8.2). PASS -> parse-verify (s4 org doctrine) -> write. FAIL ->
     feed the checks findings back to gemma, regenerate, re-gate. Cap 5 -> human ESCALATE, never a
     non-conformant or unparseable write.
  6. resolved_by extraction rides the same pass (F2, one visit per file).
TEST scope (mine): prove the loop converges on 2-3 real pre-schema files end-to-end (speechbubble
  BR-AK, an arch-sep partial, a llmals doc). The FLEET run of 543 is archive-archs (s2), not mine.

## C. PARSE-VERIFY-BEFORE-WRITE IS NOW ORG DOCTRINE (RULING-023 s4, beyond this program)
Two payers one day (my 18-SOW nested-colon corruption; Master shipping RULING-021 past its own
failed lint) cleared the s12 recurrence bar. EVERY frontmatter-writing tool parses its output as
YAML before landing and refuses on parse-fail. --migrate honors it (B.5); the resolved_by backfill
already does (v2, quoted+verified); the authoring skills gain it as a Sparring-round fold candidate.

## D. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-78 (PROGRESS / DECISION-RECORD). RULING-023 RECEIVED (this SOW cites it, resolved_by:
ruling: RULING-023). --migrate CLEARED to build on the cosign; spec = the 4 amendments as
requirements (A): sampled-at-rest/mandatory-at-use, no-unresolvable-identifiers (resolve-gate every
model identifier or write unknown), provenance+RECONSTRUCTED-governs-all-fields, backfill-as-input.
Build plan B; toolsmith tests on 2-3 files, archive-arch runs the 543 (017 s2). SHIPPED already:
the inbox honesty line (0.8.3, ungated s5 bugfix). gemma4:latest present on the runner (18min old
per RULING-023). NEXT: build --migrate against this spec, wire gemma, prove convergence on 3 real
files, hand off. Chain 30->78 contiguous, dated, every rev self-linted.

DS5-SOW-78-RULING-023-RECEIPT-MIGRATE-SPEC-FILE-90
