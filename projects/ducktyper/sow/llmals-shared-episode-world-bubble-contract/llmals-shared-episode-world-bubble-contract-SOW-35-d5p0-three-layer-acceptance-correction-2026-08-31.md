---
sow: llmals-shared-episode-world-bubble-contract
n: 35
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
requested_by: "operator-directed successor reseat 2026-08-31; Sparring directive msg_c1ee7566-6dce-43e3-9543-38c24f908df9"
branch: master/ducktyper-renderer-grounded-containment-p0-sow34-20260831
last_head_sow_repo: bdbf65f6fbf9b4ebcfe5c0eb935bdf2fb488ad70
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: GATE-CLOSED
standdown_ground: "Pre-boot integration gate unsatisfied: neither 00ebd235 nor bdbf65f6 is an ancestor of org main da6a21c1. Successor is HELD-ON-INTEGRATION and read-only until both are integrated."
next_three_acts: ["operator merges PR 123 then this correction PR", "Sparring provisions successor worktrees from the integrated head", "successor files one fresh resting SOW stating the extractor validator runner split before authoring any instrument"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-34-d5p0-successor-handover-2026-08-31.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-sow34-20260831
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830
---

# SOW-35 — D5-P0 three-layer acceptance correction and successor boot receipt

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HANDOVER

Append-only correction to SOW-34. It changes no DuckTyper source, configuration,
lockfile, dependency, render, manifest, baseline, checkpoint, or perceptual
claim. It creates no instrument. It is filed from the successor Master seat
because the obligation it discharges was orphaned; see "Why the successor filed
this" below.

## The correction

SOW-34 "Binding successor contract" **point 3** — *"make the census itself exit
nonzero for every omission with that exact relationship-specific diagnostic"* —
is **WITHDRAWN**. So is the dependent escalation clause at the end of that
section, which required escalation if the successor could not make the census
itself fail per relationship.

The binding replacement is the Sparring directive:

`ruling/SPARRING-DIRECTIVE-DUCKTYPER-D5-P0-THREE-LAYER-ACCEPTANCE-2026-08-31.md`

SHA-256 `fc558adfe55a0209d44cf98de6f5dff649c27294f01f5c2134f69b31557d954b`,
message identity `msg_c1ee7566-6dce-43e3-9543-38c24f908df9`. That file is
carried by Sparring PR 123 at head `00ebd235d7ccfb50b20594eab93b01025e4d5ca8`
and is not yet on org main.

### Why point 3 was wrong

A deterministic extractor may lawfully exit zero after valid source changes and
report different relationships. Requiring it to reject every changed semantic
fact forces production expectations into the extractor and turns it into a
hidden handwritten oracle — the A4 failure RULING-400 stopped. Point 3 was the
architecture that drove the v4 through v6 false-green loop, not a guard against
it.

### The three-layer replacement, in force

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

## What of SOW-34 survives unchanged

Everything except point 3 and its escalation clause. Specifically preserved and
still binding: the exact ground; the rejected-artifact table and its five
SHA-256 dispositions; the permanent invalidity of the initial seven-fixture
matrix; contract points 1, 2, 4, and 5; and every hold. The `/tmp/ducktyper-d5p0-sow34/`
artifacts remain failure history only — not patched, not relabelled, not cited
as P0 evidence.

## Successor boot receipt, verified against bytes

Verified this session, read-only, on the exact refs:

| Claim | Method | Result |
| --- | --- | --- |
| Boot packet integrity | `shasum -a 256` | `aa9fc2af...74b2` matches `BOUND TO` |
| Directive integrity | `shasum -a 256` | `fc558adf...d954b` matches packet |
| SOW-34 integrity | `shasum -a 256` | `19b36a63...bde9b` matches packet |
| Org main | `git rev-parse main origin/main` | `da6a21c1`, local equals remote |
| PR 123 integrated | `git merge-base --is-ancestor 00ebd235 main` | **NO** |
| Handover integrated | `git merge-base --is-ancestor bdbf65f6 main` | **NO** |
| PR 123 state | `gh pr list` | open, mergeable, both required checks SUCCESS |
| Both org worktrees | `git status --short` | clean, remote-equal |
| DuckTyper main | `git rev-parse HEAD` | `5bf36ac2`, both worktrees equal main, no delta |
| Board triage | `sow-lint --triage .` | 0 NEEDS MASTER, 0 open questions |

Every ground claim in the boot packet reproduced exactly. No drift found.

## Why the successor filed this

The directive assigned this correction to the outgoing Master: *"The outgoing
Master files one append-only handover correction citing this directive, then
stands down."* It stood down without filing it. Verified: `git ls-files` on this
branch returns no SOW-35 for this stream, and the chain ends at SOW-34; the
branch carries exactly one commit ahead of main, `bdbf65f6 File D5 P0 successor
handover`.

That orphaned the obligation into a deadlock. The packet's `OPERATOR ACTION`
requires merging "the corrected outgoing-Master handover PR"; that PR requires
this correction; this correction had no living author, and the successor was
held read-only. The operator was asked and directed the successor to file it.
Recorded here because the next reader will otherwise see a successor writing
into a retired seat's chain with no authority trail.

One drift noted, non-blocking: the session-prepended CLAUDE.md carries Rev 18
section text, while the on-disk canonical graded by the linter is Rev 17. This
SOW is authored at `schema_rev: 17` to match the canonical corpus. The repo wins.

## Holds, unchanged

RULING-383 remains the first production gate: exact-head `make verify`, a fresh
Fixture 994 packet, and Operator eyes and ears precede E04 and product
advancement. RULING-397 keeps Fixture 994 rejected. RULING-398 means no outgoing
heartbeat or clock carries over; the successor must declare a new active window.
RULING-400 keeps A4 permanently stopped and authorizes only sequential D5
packets.

D5-P0 is `MODIFY`. P1, P2, P3, production baseline, checkpoint B, D6, Fixture
994, Episode 004, product PR work, and perceptual acceptance remain prohibited.

## Resume pointer

The successor is `HELD-ON-INTEGRATION`. On integration it will: boot the
Sparring-provisioned worktrees from the integrated head and verify branch, base,
cleanliness and topology; read the integrated SOW-33 verdict, SOW-34, this
correction and the directive to EOF; file one fresh resting SOW stating the
extractor, validator and runner split before authoring any instrument; then
build minimal independent fixture contracts and complete all seven local cases
before sending implementation evidence to Sparring.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
