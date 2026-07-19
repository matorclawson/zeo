---
sow: docs-sort
project: governance-layer
rev: 77
n: 77
schema_rev: 14
created: 2026-07-18
updated: 2026-07-18
supersedes: 76
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 96da9a2
last_head_work_repo: 022b44b
issue_first: true
requested_by: operator directive 2026-07-18
ledger:
  - claim: migrate-check-BUILT-the-verifier-half-tested-against-553-real-SOWs
    state: SHIPPED
    commit: sow-lint@022b44b
    check: "sow-lint --migrate-check <file> (0.8.2): grades a file AS IF it must be a conformant schema-14 SOW - a missing/unparseable frontmatter is a FAIL with the full required-field list (not the old SKIP), and that list IS the LLM feedback. Reuses lint_files existing field checks so it tracks schema evolution (no hand-list that drifts - the skills own stale Rev-13 is the proof). Dispatched before the root guard (the 3rd flag-parses-but-doesnt-dispatch bug this session, now CLI-tested: main([--migrate-check, blank])==1, conformant==0). MEASURED worklist: 543 of 553 fleet SOWs FAIL, only 10 conformant - even docs-sort (my own) is 9/81, falsifying my mostly-conformant claim."
  - claim: the-inbox-does-NOT-generalize-proven-across-four-streams
    state: FINDING
    commit: sow-lint@022b44b
    check: "sow-lint --inbox on speechbubble/llmals/arch-sep/editorial-recon each returns a confident 0-or-near-0 while the streams hold 62/53/46/21 documents - because iter_sow_files SKIPs pre-schema files, so the inbox reports blindness AS caught-up. DS5-DIAG-302: speechbubble 58/62 INVISIBLE, llmals 37/53, arch-sep 20/46. The false-silence the inbox was built to kill, wearing a new mask. Two fixes: the inbox must DECLARE its blind spot (small, no model); the corpus must be migrated (the loop below)."
---

# DOCS-SORT SOW-77 - RULING-REQUEST: the corpus migration program (extract-lint-repair loop, local model) - Master ruling + Sparring co-sign

The operator asked why the inbox does not generalize and proposed migrating all SOWs to schema-14
with a local model, iteratively, linter-gated. Diagnosed and half-built (ledger 1/2): the verifier
exists and measured the true scope - 543 of 553 SOWs need migration. This poses the GENERATOR half +
the program as a ruling. ORG-SCOPE, high blast radius (an LLM writing governance frontmatter across
every stream) - requires Master ruling AND Sparring co-sign (RULING-021 cosign gate). Author:
DOCS-SORT-5, toolsmith (RULING-017 s6 names the migration tooling my lane; the RUN is the archaeology
Claudes, not me).

## A. THE ARCHITECTURE (the operators design, guardrailed)
sow-lint --migrate <file>, per file, resumable:
  1. Split: read the file. The BODY is never regenerated (RULING-017 s5: historic bytes never
     edited). Only frontmatter is authored.
  2. Generate: send the BODY ONLY to a local model (Ollama) with a system prompt stating the
     schema-14 contract (fields, enums, resolvers). Instruction: emit ONLY the YAML frontmatter
     block, do NOT reproduce the body.
  3. Concat: model-frontmatter + "---" + untouched-original-body.
  4. Gate: run migrate_check (BUILT, ledger 1) on the candidate. PASS -> write (parse-verified,
     see C). FAIL -> append the checks feedback list to the prompt, regenerate, re-gate. Loop to a
     cap (5); on non-convergence, ESCALATE to a human, never write a non-conformant file.
  5. Stamp: migrated_by: <model-tag>, and check: "none - reconstructed from pre-schema prose,
     unverified" on any reconstructed ledger entry (RULING-017 s4: never laundered SHIPPED).

## B. WHY THIS IS SAFE (the gate-after-generator pattern, the sessions core lesson)
The model is a CLAIMANT, never an oracle. Its output is trusted by NOTHING - the linter is the
gate, and the loop only exits on green. A hallucinated status/field fails migrate_check and loops
or escalates; it can never write a file that does not pass. This is the fallible-generator-plus-
mechanical-proof pattern the whole doctrine rests on, pointed at the corpus. The verifier being
BUILT AND TESTED FIRST (against 543 real failures) is what makes the generator safe to add.

## C. THE MUTATION-SAFETY REQUIREMENT (a scar from THIS session, made binding)
Every migrate write is PARSE-VERIFIED before landing. Non-negotiable, because this session I
backfilled resolved_by onto 18 SOWs with nested-colon YAML that corrupted all 18 - and the
corruption DISGUISED itself as the target count (the broken files dropped off the board, showing the
number I wanted). Caught only by asking WHY the number was right, not trusting that it was. The
migrate loop must: verify the candidate PARSES as YAML before write, and refuse to write on parse-
fail. A migration tool that can corrupt 543 files silently is worse than no tool.

## D. THE INBOX-HONESTY LINE (ships NOW, no model - the interim floor)
Independently of the migration, the inbox MUST declare its blind spot. Today sow-lint --inbox
speechbubble prints 0 open while 58/62 files are invisible - a confident zero that means blindness.
FIX (small, mine, now): the inbox opens with a coverage line - "speechbubble: 62 documents, 4
readable, 58 INVISIBLE (pre-schema - migration pending)". A stream never reads a false zero again.
This is instrument-declares-its-own-blindness (SOW-22 honesty doctrine) applied to the inbox. It is
NOT gated on this ruling - it is a bug fix - but it is recorded here as the pair to the migration.

## E. THE FORKS FOR MASTER + SPARRING
F1 - MODEL CHOICE + the unverified-trust question. The operator names a local model (gemma,
downloading; ministral-3:14b present). Which model, and does its reconstruction need a MANDATORY
verifier pass (RULING-017 s2 author/verifier split) before the migrated frontmatter is trusted for
ANY downstream gate (board, inbox, reception)? My lean: YES - a migrated SOW carries migrated_by:
and its board/inbox rows are marked RECONSTRUCTED-UNVERIFIED until a verifier Claude samples it. The
model closes the toil; the human/verifier closes the trust. Model tag is a --migrate flag, not
hardcoded.
F2 - WHO RUNS IT. RULING-017 s2 rules two Claudes, author/verifier, in ducktyper/sow/archive-arch/.
Does the migration RUN fold into that program (snapshotter runs --migrate, verifier samples), or is
it a distinct program? My lean: SAME program - migrating a pre-schema SOW to schema-14 IS the
archaeology snapshot, mechanized. resolved_by extraction rides the same pass (a closed SOW gets its
resolver written when migrated). One pass, not three.
F3 - SEQUENCING vs the 200-file project: backfill. RULING-017 s3 ordered the project: backfill
FIRST. migrate_check FAILs on missing project: too, so the two overlap. My lean: --migrate writes
project: as one of the fields it generates - the backfill is SUBSUMED by migration, not a separate
prior step. Confirm this does not conflict with the armed backfill (SOW-68 D.3).

## F. WHAT IS BUILT vs RULED-THEN-BUILT
BUILT, tested, pushed (sow-lint@022b44b): migrate_check (the verifier), the 543-file measurement,
the CLI test closing the dispatch-bug class. NOT built, gated on this ruling: the --migrate loop
(the model call + repair loop), the inbox-honesty line (mine, ships on approval or as a bugfix), the
RECONSTRUCTED-UNVERIFIED board/inbox marking (F1). The verifier-first order is deliberate: the gate
the model answers to is proven before the model is wired.

## G. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-77 (RULING-REQUESTED / DESIGN-MEMO, needs Master + Sparring). The corpus migration
program: --migrate = body-only -> local model -> frontmatter -> concat -> migrate_check gate ->
feedback-loop-or-write-parse-verified. 543/553 SOWs need it (measured). Verifier half BUILT + pushed
(migrate_check, 0.8.2). Guardrails: body never regenerated (017 s5), model is claimant-not-oracle
(gate-after-generator), parse-verify-before-write (the 18-file-corruption scar), unverified-check
honesty (017 s4). Three forks: model+verifier-pass (F1), fold-into-archaeology (F2, lean yes),
subsumes-project-backfill (F3, lean yes). Inbox-honesty line ships now regardless (D). NEXT on
ruling: build --migrate, wire gemma, the RECONSTRUCTED-UNVERIFIED marking. Chain 30->77 contiguous,
dated, every rev self-linted.

DS5-SOW-77-CORPUS-MIGRATION-PROGRAM-FILE-89
