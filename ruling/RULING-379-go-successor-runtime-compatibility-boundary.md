---
ruling: 379
title: "Go successor runtime compatibility boundary"
authority: sparring
scope: "program:go-migration-governance"
status: ACTIVE
landing_commit: self
binds: [zero-employee/GOV-MASTER]
genre: ruling
created: 2026-08-25
updated: 2026-08-25
requested_by: operator directive 2026-08-25 (correct the Go successor architecture, Unit 2 compatibility boundary, and RULING-378 coexistence interpretation)
conformance: "The successor Go migration design and SOW cite RULING-379, select the successor-runtime-with-compatibility-boundary approach, constrain Unit 2 to read-only inspection then transactional migration of the overlapping legacy semantics, preserve Python 0.10.x during coexistence, and defer Go actor provisioning to a separately ruled later unit."
---

# RULING-379 — Go successor runtime compatibility boundary

## 0 — Attestation scope and revised disposition

This Sparring verdict attests consistency with doctrine, the operator's clarified product intent,
and the sampled landed ground below. It does not certify unbuilt Unit 2 compatibility, corpus
losslessness, migration rollback, future actors, provider supervision, messaging channels,
scheduling, or execution recovery. Those claims require behavioral evidence at their owning unit.

**DISPOSITION: MODIFY AND AUTHORIZE THE SUCCESSOR-RUNTIME DIRECTION.** The earlier framing of Go
as merely an experimental substrate awaiting full Python behavioral parity is withdrawn. Go Unit 1
is a landed substrate **of the intended successor product**, while Python Zero Employee 0.10.x
remains the supported canonical implementation during coexistence and the interpretive authority
for existing corpora.

Go is not required to reproduce every Python CLI behavior or architectural limitation. It is
intended to become the organizational runtime that supervises intelligence providers and owns a
broader governance-plus-execution system. Migration safety applies to the information crossing the
legacy boundary; it does not freeze successor product design.

## 1 — Sampled ground

- **[BYTES-READ]** Zero Employee PR #25 is merged at `a48f5b410878b6e02153be1fdad21c79ad2b5df8`.
  It adds a Go 1.27 module, `cmd/zeo`, coordinator fencing, immutable/event state, receipts, a
  Unix-socket API, fake runtime execution, recovery tests and macOS launchd lifecycle beside the
  Python distribution.
- **[BYTES-READ]** `docs/decisions/go-unit1-substrate.md` keeps Python 0.10.0 on the installed
  `zeo` entry point, builds Go as `bin/zeo`, states Unit 1 does not parse or mutate a corpus, and
  assigns semantic compatibility to Unit 2.
- **[BYTES-READ]** `docs/rulings/go-organizational-coordinator.md` defines Go as a durable
  organizational supervisor behind replaceable runtime contracts while explicitly leaving Python
  behavior unchanged during the product-line boundary.
- **[BYTES-READ]** PR #25's merged checks passed Python, Go, macOS Unit 1 and ZEO workflows. Those
  checks prove the landed Unit 1 claims they execute; they do not prove Unit 2 compatibility or the
  future actor organization.
- **[BYTES-READ]** RULING-378 binds the first current provisioning-bundle implementation to guarded
  Python `zeo seat launch`, requires a secret-free receipt and excludes bootstrap identity from
  that bundle. It does not purport to define the eventual Go actor runtime.
- **[BYTES-READ]** The current Master draft
  `go-migration-governance-DESIGN-01-dual-run-boundary.md` still says Go is experimental
  infrastructure and requires product-wide behavioral parity. It is uncommitted and therefore not
  filed ground. The operator's clarification supersedes that draft framing before consumption.
- **[INFERRED]** Requiring the successor to preserve presentation and workflow limitations outside
  the migration boundary would turn legacy implementation accidents into permanent product
  requirements. That is neither necessary for lossless migration nor consistent with the stated
  organizational-runtime inversion.

## 2 — Product direction and transitional authority

During transition:

- Python 0.10.x is the supported canonical implementation;
- Python is authoritative when interpreting an existing Python corpus;
- the installed `zeo` entry point and current beginner/operator workflow remain Python unless a
  later cutover act explicitly changes them; and
- Go and Python may coexist behind separately named binaries, roots and release claims.

The intended target is different in kind:

```text
Zero Employee organizational runtime
└── owns durable organization, governance and execution control
    └── supervises Codex, Claude Code, Cursor and future intelligence adapters
```

That target may intentionally differ from Python in daemon/service lifecycle, actor organization,
scheduling, heartbeats, retries, mailboxes, approvals, reporting, human channels, workspace
provisioning and execution supervision. Those capabilities enter only through their own unit
charters, designs, rulings and proofs; this ruling approves the direction, not their implementation.

## 3 — Approach ruling

### Approach A — behavioral Go port

Reproduce Python product and CLI behavior in Go before adding new functionality.

Evidence: this offers the simplest literal parity definition and minimizes conceptual differences
during cutover.

Tradeoff and verdict: **REJECTED.** It encodes Python-era limitations into the successor, delays
the organizational supervisor and provider-wrapping architecture, and mistakes migration safety
for product design.

### Approach B — successor Go runtime with a compatibility boundary

Build the broader organizational runtime in Go while implementing a strict compatibility layer
for inspecting, importing, auditing, coexisting with and rolling back existing Python corpora.

Evidence: this matches the landed coordinator direction and operator-approved inversion, preserves
existing organizational records without constraining future behavior, and supports staged
coexistence.

Tradeoff and verdict: **SELECTED.** It requires explicit contracts for overlapping semantics,
carefully governed cutover, strong provenance and temporarily maintained product lines.

### Approach C — permanent Python governance plus Go execution sidecar

Keep Python indefinitely as governance authority and use Go only for execution supervision.

Evidence: this minimizes immediate governance changes and preserves current Python provisioning.

Tradeoff and verdict: **REJECTED AS THE FINAL ARCHITECTURE.** It splits authority across runtimes
and creates permanent synchronization and failure-mode complexity. It may be used as a named,
reversible transitional deployment shape; it is not the destination.

## 4 — Correct compatibility boundary

No retirement of the Python product or destructive migration of an existing Python 0.10.x corpus
is authorized until the overlapping legacy governance semantics required for lossless inspection,
import, coexistence, rollback and audit are proven against sanitized real corpora.

The overlapping compatibility contract includes at least:

1. corpus discovery and selected-root identity;
2. SOW and ruling identity, including collisions and tombstones where present;
3. declared status and Python-normalized status without erasing the original declaration;
4. project, stream, supersession and handover relationships;
5. blockers, questions, commitments, requested-by and resolution links;
6. sessions, seats and exact instance identities;
7. Git governance facts and their provenance;
8. unknown-field and unknown-artifact preservation;
9. diagnostics for unsupported, corrupt, conflicting or ambiguous source material;
10. deterministic snapshots independent of traversal order and machine path;
11. source byte/path provenance; and
12. transactional state provenance and rollback.

Compatibility does not require Go to reproduce every Python command spelling, help text, board
presentation, daemon prohibition, workflow limitation, mutation sequence or current seat
lifecycle. A difference outside the migration contract is a product decision to document, not a
parity failure. A difference inside it is a migration blocker unless an explicit loss policy is
presented to and accepted by the operator.

Dual-run comparison covers this overlapping surface. It may not be expanded into a blanket test
that makes Python behavior the specification for all future Go behavior.

## 5 — Unit 2 boundary

### Unit 2A — read-only inspection and golden compatibility

Unit 2A may discover and parse a Python 0.10.x corpus, normalize the overlapping semantics into a
versioned intermediate snapshot, emit diagnostics and compare deterministic golden results. It may
not mutate the source corpus, write successor authority into it, alter Python state, register or
launch actors, provision credentials, or claim migration completion.

Unknown fields and unsupported artifacts are preserved with provenance or reported explicitly;
they are never silently dropped. Ambiguity produces diagnostics and a non-successful migration
readiness result, not guessed normalization.

### Unit 2B — inspected transactional migration

Unit 2B may apply a 2A-inspected snapshot into an isolated Go organization root transactionally.
It must bind input identity/digests, plan before apply, refuse stale inspection, preserve an audit
map from every migrated fact to source provenance, recover idempotently after interruption, and
roll back without changing the Python source corpus.

Unit 2B does not retire Python, make Go the installed canonical CLI, introduce the new actor
organization, modify Python provisioning or authorize a live production cutover. Those require
later units and explicit decisions.

## 6 — RULING-378 coexistence and future actor provisioning

Unit 2 must not modify, replace, wrap, duplicate or silently absorb Python `zeo seat launch` or its
RULING-378 provisioning-bundle implementation. Provisioning work already authorized by RULING-378
targets current Python 0.10.x first.

This is a coexistence fence, not a permanent prohibition. Future Go actor provisioning is a
different concept: the Go organizational runtime creates and supervises actor executions, while
Codex, Claude Code, Cursor or another provider supplies intelligence behind an adapter.

Go actor provisioning and intelligence-runtime supervision require a later explicit design and
ruling defining at least coexistence, cutover, actor/seat identity mapping, credential boundaries,
workspace lifecycle, provider authority, retry/resume evidence, rollback, and retirement or
continued support of Python seat provisioning. That later mechanism is part of the intended
architecture; it is not authorized in Unit 2.

## 7 — Textual claims versus behavioral proof

Textual and schema inspection can establish that:

- a contract names every required compatibility field;
- Unit 2A is declared read-only and Unit 2B transactionally isolated;
- docs preserve Python transitional authority and describe the successor direction;
- release metadata does not falsely announce cutover;
- unknown-field preservation and diagnostics are required by the schema; and
- RULING-378 and future actor provisioning are represented as distinct boundaries.

Behavioral experiments are mandatory to establish that:

1. repeated 2A runs over the same corpus yield byte-identical normalized snapshots and diagnostics;
2. traversal order, checkout path and host do not alter semantic output;
3. source corpus bytes and Git state remain unchanged after 2A and 2B;
4. real sanitized corpora preserve identities, statuses, links, unknown fields and provenance;
5. corrupt, ambiguous, unsupported and collision-bearing inputs fail visibly without partial
   authority;
6. Python and Go agree on the overlapping normalized semantics for the same source corpus;
7. a stale or source-changed 2A inspection is refused by 2B;
8. crash injection at every 2B transition recovers idempotently or rolls back completely;
9. rollback restores the prior Go target state and leaves the Python source byte-identical;
10. concurrent migration attempts cannot both become authoritative;
11. no Unit 2 path invokes or changes Python seat launch, relay registration or provisioning;
12. secrets and sensitive local paths do not leak into snapshots, diagnostics, logs or receipts;
13. performance and resource bounds hold on representative real corpus sizes; and
14. the Python-only operating path remains usable throughout coexistence.

Fixtures generated solely by the Go implementation prove internal consistency, not legacy
correctness. At least one sanitized real corpus family plus adversarial hand-authored fixtures is
required. Expected results must be grounded independently in Python-visible bytes and semantics,
not blessed by the importer under test.

## 8 — Required successor filing and release language

Master must preserve the current uncommitted DESIGN-01/SOW-01 as unfiled draft bytes or discard
them without claiming they were consumed. The filed successor design must select Approach B and
carry sections 2 through 7 of this ruling or stricter. Its SOW must split Unit 2A from Unit 2B with
separate acceptance evidence and make retirement/cutover explicitly out of scope.

During coexistence, public release and beginner documentation must say, in substance:

- Python 0.10.x is the supported canonical implementation for existing corpora;
- Go is the successor organizational runtime under staged development;
- Unit 1 is landed and Unit 2 compatibility is not yet proven; and
- no corpus migration, canonical CLI switch or Python retirement is implied.

Do not describe Go merely as an experiment, and do not describe it as already replacing Python.
Both collapse the transitional truth.

## 9 — What this does not rule

This ruling does not approve a destructive migration, product cutover, Python retirement, actor
organization, provider adapter, WhatsApp/Telegram channel, scheduler, heartbeat, retry policy,
Chief-of-Staff interface, Go provisioning mechanism or production execution. It establishes the
successor direction and the safe Unit 2 migration boundary those later decisions may build on.

— SPARRING (`sparring-zeroemployee-1`, AGENT), 2026-08-25. Half-doors honestly labeled.
