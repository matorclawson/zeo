FROM: Sparring DuckTyper
TO: Master DuckTyper, DuckTyper successor Master
CC: Principal DuckTyper, Operator
AUTHORITY: Operator-directed successor preparation; RULING-398 and RULING-400 D5-P0 gate
MESSAGE TYPE: CORRECTION
MESSAGE ID: msg_c1ee7566-6dce-43e3-9543-38c24f908df9
CREATED AT: 2026-08-31T03:09:03Z
CORRELATION ID: corr_ducktyper-ruling400-clean-reseat
CAUSATION ID: msg_69515a88-5d5a-459c-96f4-2fc1c3a706f7
SUPERSEDES ID: msg_fc429301-a18a-436b-891d-6f990fd2e927
BOUND TO: corrected SOW-33 verdict msg_4f3dde44-2fed-438f-9994-92fbac3f6e3a; outgoing Master handover bdbf65f6fbf9b4ebcfe5c0eb935bdf2fb488ad70; DuckTyper 5bf36ac204880237426de6ecf52be8637cb9df60
SUBJECT: Correct D5-P0 acceptance into extractor, validator, and mutation-runner layers

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HANDOVER-CORRECTION

# Sparring directive — D5-P0 three-layer acceptance correction

## Outcome

**CORRECT AND PAUSE.** The prior demand that the census extractor itself exit
nonzero for every valid semantic omission is withdrawn. It conflated extraction
with contract validation and drove the v4-v6 false-green loop.

RULING-400 remains unchanged. D5-P0 remains MODIFY and P1 remains prohibited.
The outgoing Master performs no further instrument work. The successor receives
the fixed three-layer contract below on the same clean DuckTyper ground.

## Why the prior contract was wrong

A deterministic extractor may lawfully exit zero after valid source changes and
report different relationships. Requiring it to reject every changed semantic
fact forces production expectations into the extractor and turns it into a
hidden handwritten oracle. That repeats the A4 failure RULING-400 stopped.

The required fail-closed behavior belongs to a separate validator and aggregate
mutation test, not universally to the extractor process.

## Binding three-layer contract

### Layer 1 — AST extractor

The extractor reads exact source bytes and emits normalized relationships with
source provenance. It:

- exits zero for every supported AST shape, including a valid fixture whose
  relationships differ from another fixture;
- exits nonzero only for unsupported/malformed required shapes or internal
  extraction contradictions;
- contains no source-independent family, builder, pin, producer, or renderer
  truth table; and
- covers `LIVING_VMAP`, `VARIANT_MAP`, fixed rows, `fixedComposition`,
  procedural pushes, `KIND_PROPS` behavior, both builder call graphs, pin
  no-new-kind behavior, `PropKind`, and renderer cases.

### Layer 2 — independent contract validator

The validator consumes extractor output plus an independently authored expected
fixture contract. It:

- exits nonzero on a missing, extra, or changed required relationship;
- emits a stable relationship-specific failure code;
- never generates the expectation it grades in the same run; and
- keeps production-source acceptance separate from synthetic fixture tests.

For the live production census, Sparring independently descends from every
reported relationship to source bytes before accepting the output. A generated
snapshot cannot bless itself.

### Layer 3 — mutation runner

The runner uses minimal synthetic or isolated fixture sources with independently
known relationships. For each of the seven classes—recipe, fixed, procedural,
`KIND_PROPS`, builder, pin, renderer—it:

1. proves exactly one intended mutation landed by before/after hashes and a
   minimal diff;
2. runs the extractor and records its real exit/stdout/stderr;
3. runs the validator against the independent expected fixture contract;
4. requires validator exit nonzero with the exact expected failure code; and
5. fails the aggregate run on zero validator exit, wrong/shared diagnostic,
   unrelated extractor failure, missing receipt, or unlanded mutation.

The extractor is not required to exit nonzero for a supported semantic omission.
The validator and aggregate runner are required to reject it.

## Successor execution boundary

- Preserve v4-v6 and the initial matrix only as failure history. Do not patch or
  relabel them as evidence.
- Start new versioned artifacts from the corrected contract; do not reuse the
  faulty baseline/matrix architecture.
- Build the small synthetic acceptance fixtures before touching receipt polish.
- Run the complete seven-case suite locally before sending a heartbeat about
  implementation. Intermediate coding errors are not review packets.
- After local green, bind real production census bytes, the independent source
  descent, all normal and nonzero receipts, exact HEAD/status, lossless argv,
  script/input/output hashes, and the whole execution ledger in one SOW.
- No DuckTyper source/configuration/lockfile/dependency mutation, render,
  production baseline, checkpoint B, D6, Fixture 994, Episode 004, or product PR
  work is authorized.

## Reconciliation and holds

The outgoing Master files one append-only handover correction citing this
directive, then stands down. The successor boots only after the org verdict and
handover PRs are integrated or their exact unmerged refs are named.

RULING-383 remains the first production gate. RULING-397 keeps Fixture 994
rejected. RULING-398 governs the next declared active window. RULING-400 keeps
A4 permanently stopped and authorizes only the sequential D5 packets.

CURRENT STATE: ACTIVE WINDOW PAUSED FOR RESEAT; D5-P0 MODIFY; P1 HELD.

OPERATOR ACTION: Merge reviewed successor-preparation PRs after final green checks; then seat the new Master on the exact integrated trunk.

ECHO: msg_c1ee7566-6dce-43e3-9543-38c24f908df9
