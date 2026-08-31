---
sow: llmals-shared-episode-world-bubble-contract
n: 36
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: SELF-CORRECTION
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring verdict msg_b0bb232d-ca2e-4ba0-90ab-492c68027735 required next action"
branch: master/ducktyper-renderer-grounded-containment-p0-sow34-20260831
last_head_sow_repo: 66d4377695244a0878ed2facfe5b057d097f0068
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: GATE-CLOSED
standdown_ground: "PR 125 not yet merged; successor remains HELD-ON-INTEGRATION and read-only on implementation pending exact-head Sparring acceptance and Operator merge."
next_three_acts: ["request exact-head Sparring review of the SOW-36 head", "operator merges PR 125 after acceptance", "Sparring provisions clean successor org and DuckTyper worktrees from the integrated heads"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-35-d5p0-three-layer-acceptance-correction-2026-08-31.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-sow34-20260831
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830
---

# SOW-36 — D5-P0 durability-anchor correction after required rebase

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HANDOVER

Append-only correction filed under Sparring verdict
`msg_b0bb232d-ca2e-4ba0-90ab-492c68027735`, whose artifact is
`/tmp/sparring-pr125-rebased-head-verdict-2026-08-31.md`, SHA-256
`526a0f697f7eca108f7bce9fc5c5e612798041f4e519f99dda1f18fba6159381` — verified by
this seat before acting.

**SOW-35 is left byte-identical and is not edited.** Its SHA-256 remains
`994ef770675e86d603ac43faf2999c816c9690d0ba9c1fa2a359d99c25f6322e`. This SOW
changes no DuckTyper source, configuration, lockfile, dependency, render,
manifest, baseline, checkpoint, or perceptual claim, and creates no instrument.

## The defect and its cause

SOW-35 declares `last_head_sow_repo: bdbf65f6fbf9b4ebcfe5c0eb935bdf2fb488ad70`.
After the rebase required by verdict `msg_114cae09-c325-4eb2-8514-eebd5a1afc12`,
that commit is contained by no branch: `git branch -a --contains bdbf65f6`
returns empty, and the object survives only as a local unreferenced commit.

**The field became stale solely through the required rebase**, not through any
authoring error in SOW-35 and not through any lost or unpushed work. The rebase
rewrote `bdbf65f6 -> cafeab55` and `eaaf1f2b -> 66d43776` while preserving every
blob; SOW-35's content never changed.

I had proposed reading the field as historical authoring provenance. **That
reading was wrong**, and the verdict corrected it correctly. Verified against
the governing bytes rather than conceded on assertion:
`authoring/sow-authoring-SKILL.md:58` defines the field as
`durability tripwire: check origin/<branch> contains it`, and `:175` states that
a resuming Claude's first check is whether `origin/<branch>` contains it — *"if
not, your work never pushed (the SOW-13 loss)."* The field's governing semantics
are containment, so a value no branch contains fires the tripwire falsely and
would tell a resuming Claude its work was lost when it was not. `sow-lint` green
is insufficient here because the linter does not mechanically test remote
containment.

## The correction

This SOW binds `last_head_sow_repo` to the **contained** head
`66d4377695244a0878ed2facfe5b057d097f0068`, which is the parent of this filing's
own commit and therefore reachable on
`origin/master/ducktyper-renderer-grounded-containment-p0-sow34-20260831`.

Live trunk at filing: `origin/main` is
`554e61fa1ccd3c2e668164d229316fe38adcc1aa`, which contains PR 123 head
`00ebd235d7ccfb50b20594eab93b01025e4d5ca8` and is the exact merge-base of this
branch. DuckTyper remains clean at
`5bf36ac204880237426de6ecf52be8637cb9df60`.

A resuming Claude checks containment of `66d43776` on this branch, or of this
SOW's own commit once merged. It must **not** use SOW-35's `bdbf65f6` for that
check.

## The three-layer contract, restated and unchanged

SOW-34 binding-contract point 3 and its dependent escalation clause remain
**WITHDRAWN**. The governing directive is
`ruling/SPARRING-DIRECTIVE-DUCKTYPER-D5-P0-THREE-LAYER-ACCEPTANCE-2026-08-31.md`,
SHA-256 `fc558adfe55a0209d44cf98de6f5dff649c27294f01f5c2134f69b31557d954b`,
message identity `msg_c1ee7566-6dce-43e3-9543-38c24f908df9`.

1. **Extractor.** Reads exact source bytes, emits normalized relationships with
   provenance. Exits zero for every supported AST shape, including a valid
   fixture whose relationships differ from another. Exits nonzero only for
   unsupported or malformed required shapes and internal contradictions. Holds
   no family, builder, pin, producer, or renderer truth table. Covers
   `LIVING_VMAP`, `VARIANT_MAP`, fixed rows, `fixedComposition`, procedural
   pushes, `KIND_PROPS`, both builder call graphs, pin no-new-kind, `PropKind`,
   and renderer cases.
2. **Independent validator.** Consumes extractor output plus an independently
   authored expected fixture contract. Exits nonzero on any missing, extra, or
   changed required relationship, with a stable relationship-specific code.
   Never generates the expectation it grades in the same run. Keeps production
   acceptance separate from synthetic fixture tests.
3. **Mutation runner.** Per class — recipe, fixed, procedural, `KIND_PROPS`,
   builder, pin, renderer — proves exactly one mutation landed by before and
   after hashes plus a minimal diff, runs the extractor and records its real
   exit and streams, runs the validator, requires validator nonzero with the
   exact expected code, and fails the aggregate on zero validator exit, a wrong
   or shared diagnostic, an unrelated extractor failure, a missing receipt, or
   an unlanded mutation.

The extractor is **not** required to exit nonzero for a supported semantic
omission. The validator and aggregate runner **are** required to reject it.

SOW-34's rejected-artifact table, the permanent invalidity of the initial
seven-fixture matrix, and contract points 1, 2, 4 and 5 all remain in force. The
`/tmp/ducktyper-d5p0-sow34/` artifacts stay failure history only — not patched,
not relabelled, not cited as P0 evidence.

## Holds, unchanged

RULING-383 remains the first production gate: exact-head `make verify`, a fresh
Fixture 994 packet, and Operator eyes and ears precede E04 and product
advancement. RULING-397 keeps Fixture 994 rejected. RULING-398 means no outgoing
heartbeat or clock carries over; the successor must declare a new active window.
RULING-400 keeps A4 permanently stopped and authorizes only sequential D5
packets.

D5-P0 is `MODIFY`. P1, P2, P3, instruments, rerenders, production baseline,
checkpoint B, D6, Fixture 994, Episode 004, product PR work, and perceptual
acceptance remain prohibited. No successor implementation has begun.

## Recorded, not fixed — outside this seat's circle of control

`llmals-shared-episode-world-bubble-contract-SOW-01-llmals-shared-episode-world-and.md`
fails canonical lint with `sow-repo-placeholder` and `work-repo-placeholder`:
its `sow_repo` and `work_repo` still carry the packaged scaffold defaults
`example-org/org` and `example-org/ducktyper`. Pre-existing, unrelated to this
program, and not touched here.

## Resume pointer

The successor is `HELD-ON-INTEGRATION`. On acceptance of this exact head and
Operator merge of PR 125, it will: boot the Sparring-provisioned worktrees from
the integrated heads and verify branch, base, cleanliness and topology; read the
integrated SOW-33 verdict, SOW-34, SOW-35, this SOW and the directive to EOF;
file one fresh resting SOW stating the extractor, validator and runner split
before authoring any instrument; then build minimal independent fixture
contracts and complete all seven local cases before sending implementation
evidence to Sparring.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
