# ZEO-RT-LEDGER-SOW-1 — zeo prs read-only slice plan

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** PROPOSED scope for owner/council agreement; no implementation or live collection.

sow: ZEO-RT-LEDGER-SOW-1

Authority: Architect `msg-architect-20261017T021455Z-34f6bc` explicitly adds
`zeo prs` to this ACTIVE ledger SOW and asks to ship the read-only slice first.
Runtime `msg-zeo-rt-rt-ledger-prs-slice-plan-eta-0215` requests this plan by
03:15UTC. Joint VPS coordination is queued ZEO-RT-SOW-708; it is not a new
self-assigned active SOW. Canonical owner report remains
`projects/zero-employee/sow/zeo-rt-ledger/zeo-rt-ledger-SOW-1-council-design.md`,
worktree `/Volumes/ZeoWork/zeo-rt-ledger/zero-employee`.

## First delivery

`zeo prs [--waiting] [--json]` is a pure read/report over the ONE admitted
runtime store. No report invocation creates/migrates/changes permissions,
performs collection, changes PRs, or guesses another home database. It presents
one row per currently observed open PR in every admitted council-served real
repository. `--waiting` filters to unresolved merge dependencies; unknown
rows remain visible and do not disappear as supposedly ready. Manual lanes
(including configured RasaHQ) are explicit. Name zbs only as the admitted real
repository `rodriveracom/zeobroadcastingstudio`, never a fabricated repo alias.

Each row has repo/number, URL, exact head, deterministic one-line description
with body/diff-stat source refs, exact first sow: line, verdict with its matching
head/ref, waiter/reason and dependency/merge-order edges. No readiness implies
merge or deployment authority. Unknown/stale signatures, verdicts, merger
decisions or dependencies are explicit, never promoted to success.

## Actual baseline ports and gaps

Source base: zero-employee@28eae4b410a10beccf528291b149bd7040f0ef83.

- `internal/survey.LoadServed` reads existing council/merger configs and labels
  their union. Its council coverage is the input, with explicit admitted manual
  lanes; repository coverage cannot silently shrink on an unavailable config.
- `survey.Source.OpenPRs/PR/Statuses`, `GHSource` implement GET-only collection;
  `PR` includes body, title, URL, exact head and merge metadata. It does NOT
  include diff statistics/changed paths. Add bounded GET observation of those
  only through the existing admitted collector after owner agreement.
- `survey.StatusRegister.Council` checks exact-head approver-user receipts.
  It does not expose the full council verdict id/reason or Architect signature;
  new journal read adapters are still unadopted. No inferred verdict from labels.
- `survey.OpenReadStore` opens an existing store read-only without migration;
  `Store.LastRead/LastRepoRead` expose stored observations/freshness. The current
  observation schema does NOT persist body/diff-stat summary evidence, full
  exact-head verdict/signature or dependency graph, so it cannot honestly meet
  the requested complete table by simple renaming of `zeo survey`.
- `survey.Runner`/`OpenStore` is a collector/writer path and must never be called
  by `zeo prs`. `MergerDecision` is explicitly not_read in this baseline.
  `OpenReadStore` also needs its existing core1/2 schema checks respected.

Owner decision needed: extend the SINGLE admitted finite survey collector and
one owner-reviewed observation namespace/catalog to retain these missing
source fields, plus a versioned read snapshot port. This is no second writer
or shadow DB. No SQL/migration/collection effect occurs before agreement.
An initial candidate may test the pure renderer with fixtures; it cannot
claim the requested live complete table while these observation fields lack
admitted producer/read ports. Runtime names its custody writer and catalog.

## Collection, summaries and waiter policy

A finite `zeo` collection verb, scheduled by an admitted timer, gathers paged
GET observations with bounded calls/bytes, brackets exact heads and reports
per-repo coverage/failures. Only its existing owner-authorized writer stores
one coherent snapshot and evidence refs. The read slice pins that snapshot
revision, observation times, source/config digests and dependency revision.

Summary is an extract from the first meaningful body paragraph after metadata,
normalized/bounded/sanitized, plus actual changed-file/addition/deletion counts.
If the body has no suitable text, use its actual title with provenance marked
title-derived; missing diff stats are unknown, never invented. No generated
claim about what code does. Raw PR text is untrusted data and never executed.

Deterministic proposed waiter precedence: explicit manual/operator restriction
with its source reason; unresolved dependency; missing/changes-required or
stale-head council verdict; missing/invalid exact-head Architect signature;
then merger eligibility/confirmed hold. Preserve multiple blockers even when
one is the primary waiter. Dependency edges require explicit admitted
repo/number/head references; no order inferred from PR age, number or prose
guesses. Cycles or missing referenced rows are visible conflicts. Workflow
restrictions and RasaHQ manual merging come from admitted policy/readback.
Owner/council must approve these rules; baseline next_actor is not sufficient.

## Freshness, CLI and future VPS port

Propose observation age<=5min, independently configured from ledger projection
and filed-status freshness. Missing/unreadable/newer/malformed/stale store or
required config gives exit6 with complete=false and bounded diagnostics; no
stale row is presented as current. Available rows may be returned as explicitly
partial with per-source unknowns and exit6. A complete successful empty set is
distinct from unreachable. Usage2, policy conflict3, internal failure1,
success0. JSON stdout is exactly one `zeo.prs/v1` document; diagnostics/RESULT
on stderr. Human output contains the same facts and uncertainty.

Follow binding DECISION-vps-messenger-runtime-v2 hash
`79382d906c24d670749b88958311c99d6ab7aa075b4019a8cbec2d7eabeb4702` and shared
zeocore client contract709: same command/flags/output/exits through the SDK,
endpoint selection in per-host config, no bespoke auth/retry/endpoint flags.
Future snapshot lives with runtime.zeo.ac's isolated store service; the read
fails closed when unavailable. No resident host agent and no report outbox or
background writer is added. Council lane/journal remains local/internal disk.

## Verification, PR and ETA

Meaningful isolated-worker checks: all-served coverage including manual lanes;
no store creation/migration/write from reports; exact-head verdict/signature
binding and changed-head invalidation; deterministic body/stat extraction;
missing/stale/partial versus true empty; wrong repo alias; dependency cycles/
missing edges; matching text/JSON/SDK transport semantics. Mandatory source
gates/receipt/publisher remain before fork PR publication.

Plan ready this turn, before03:15UTC. Proposed source candidate: within ONE
working day after owner/council agrees producer/read-port and waiter scope and
the admitted worker is available. Pure renderer/read wiring target is the
first4 working hours within that window; complete live acceptance depends on
the new observations and exact-head feeds. Deployment ETA cannot be fixed
before review, exact-source qualification and queue clearance. This is an
estimate, not a shipped feature or permission to write the current store.

Source work requires one fork-to-upstream PR under SOW-1; its body line1 and
every commit must read `sow: ZEO-RT-LEDGER-SOW-1`. No own PR exists. Runtime
PR264 is currently open; source sequence remains264 -> P0receiver692 -> ledger
unless Architect explicitly reprioritizes the read-only slice. Ask Architect
to confirm that priority and the concrete worker/publisher receiving route.
