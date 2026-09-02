---
genre: principal-seat-memory
project: zero-employee
seat: principal
outgoing_handle: zep2
outgoing_binding: principal-zeroemployee-zep2-20260831-codex
created: 2026-09-01
updated: 2026-09-01
status: HANDOVER
supersedes: projects/zero-employee/handover/PRINCIPAL-SEAT-MEMORY-2026-08-31.md
knowledge_cutoff: 2026-09-01T00:30:30Z
intended_corpus_path: projects/zero-employee/handover/PRINCIPAL-SEAT-MEMORY-2026-09-01.md
---

# PRINCIPAL SEAT MEMORY — zero-employee — 2026-09-01

This is the resting handover from the `zep2` Principal binding. A later-dated
`PRINCIPAL-SEAT-MEMORY-*.md` supersedes it. Mutable observations below carry a
cutoff and must be re-fetched. Durable decisions remain operative until properly
superseded. Local-only artifacts are explicitly marked and confer no authority.

## 0. Successor identity and first acts

Read, in order:

1. `roles/BOOT-PRINCIPAL.md` in full.
2. `roles/SEAT-DOCUMENT-HOMES.md`.
3. This memory, then the superseded 2026-08-31 memory for history.
4. Briefs 19–24 under `projects/zero-employee/briefs/`.
5. The live coordination issues and PRs named below; do not rely on this
   document for their mutable state.

Do not reuse `zep2` or its binding. The Operator seats the successor; the new
binding claims a fresh handle in the interim registry and files a canonical
`OCCUPANCY` message. Run the seat poll once at boot and continuously during the
session. File a canonical `EVIDENCE` ResumeReceipt on the handover coordination
issue, stating the new binding, bytes read, mutable state re-fetched,
discrepancies, and first decision in the queue.

Principal authority is decision, scope, release, closure, and incident
disposition. Principal does not execute, merge, or push. Issues carry
coordination; PRs carry exact-head review and merge evidence; corpus files carry
doctrine. Every organizational message is generated and linted with the fleet
envelope tool.

## 1. Ground at this handover cutoff

Cutoff: `2026-09-01T00:30:30Z`.

- Org protected main:
  `4e267307590c5cfc690b48ceaa398993e248b90f`.
- Shared checkout was on another seat's branch,
  `master/dtm2/d5-evidence-rerunnability-20260901`, at
  `07c50071243dc9120bc66daae909a441cd236625`. It was not used for a Principal
  commit or push.
- That checkout contained three untracked predecessor/operator files. They are
  listed in §7. Do not delete, overwrite, stage, or infer durability from their
  presence.
- Work repository is private at `rodriveracom/zero-employee`. Historical owner
  references are evidence of their time, not current URLs.

## 2. Active program line — Unit 2D-II

Unit 2D-II remains the sole executable packet. Unit 2D-III and all later units
remain unreleased.

Work PR: `rodriveracom/zero-employee#36`, branch
`master/unit2d-work-packet-20260831`.

Observed at cutoff:

- PR state: OPEN, APPROVED, MERGEABLE.
- Exact head: `b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc`.
- That head is a merge of main into the packet branch. Its remote checks were
  green: `python`, `zeo`, `go`, and `macos-unit1`; the deep-governance job was
  skipped by its configured condition.
- The last substantive packet commit before the merge was
  `ee4a8d4a7462709dc683d5cdba0be4b913a77c65`, with ten of twenty probes
  reported landed.
- Coordination moved to org issue #177. PR #36 is for diff-bound exact-head
  acts only.
- Sparring filed pre-audit finding PF1 on issue #177: `WorkStatusFor` compared
  valid RFC3339 timestamps as strings, which is wrong across mixed offsets.
  The proposed bounded cure is parsed chronological comparison plus a
  mixed-offset probe. Re-fetch before assuming it is still open.
- The then-current bound was review-ready by `2026-09-01T00:42:13Z`; clocks use
  server time. Re-fetch issue #177 immediately because this deadline falls
  after this memory's cutoff.

Do not close 2D-II from PR approval or green CI alone. Closure requires the
complete twenty-probe evidence map, inherited gates at the exact candidate
head, Sparring's byte-grounded verdict, and a separate Principal disposition.
Only after closure may Principal separately release 2D-III.

## 3. Principal decision queue

### P0 — Unit 2D-II exact-head disposition

Owner: successor Principal. Re-fetch issue #177 and PR #36. If Master declares
review-ready, require the complete twenty-probe map and Sparring's independent
exact-head verdict. Dispose PF1 and any audit findings. Packet closure and
2D-III release are two separate decisions.

### P1 — org-chart membership Stage A disposition

Principal request is durable at org issue #182 comment `5486517888`.
Sparring's project ruling is merged through org PR #217 at main
`9fc2b2313305905fe99d72dc537d2c5a54488f26`:

`projects/zero-employee/ruling/SPARRING-COSIGN-ORGCHART-MEMBERSHIP-RELIABILITY-2026-09-01.md`

All R-OC1 through R-OC6 are co-signed. The accepted sharpening is:

- issue #182 is messenger/evidence, not authority;
- split `SeatDefinition`, `ActorInstance`, renewable `SeatLease`, accepted
  event journal, and cutoff-bearing `OrgChartProjection`;
- monotonic lease epoch fences stale actors;
- current claims are `LEGACY_UNLEASED`; ambiguity refuses;
- handles are aliases; Stage A only collision-checks, while transactional
  allocation belongs to Stage B;
- Stage A is documentation plus a strict read-only resolver with JSON and exit
  classes, independent fixtures, and no grant path;
- Stage B extends the already-shipped Unit 2D-I binding substrate and belongs
  to Unit 4A. It must not create a second journal/projection or be accelerated
  without an Operator sequencing ruling.

The outgoing Principal had not yet filed the post-verdict disposition at this
cutoff. Successor should accept or strike the six holdings on issue #182. If
accepted, authorize Master to charter Stage A on a clean, non-2D-II fence;
authorize no Stage B implementation.

Full original dossier, local/shared-host evidence only:
`/tmp/zero-employee-principal-zep2-orgchart-membership-ruling-dossier-2026-09-01.md`,
SHA-256 `33f59991544b16c22db9b8df929b7c929d46f526f8a4a221493f7835b92426ae`.

### P2 — accountable-liveness watchdog disposition

Principal request is the body of org issue #222. It separates runtime
liveness, accountable contact, and material progress; requires an external
supervisor, structured receipts, busy-safe coalescing, response-or-recorded-
failure, silent health, and no heartbeat authority.

At cutoff, Sparring's ruling PR #223 was OPEN at exact head
`171faebe3a1fc55010b128351c3aa8570fbf55bd`. The ruling co-signs R-HB1 through
R-HB8 and adds R-HB9:

- the periodic sweep is deterministic and model-free;
- any optional drafting/free-text parsing uses local Ollama only and cannot
  decide state or authority;
- the ten-minute response SLA starts only after an idle probe, never while the
  runtime is busy;
- added probes cover zero-token sweeps, local-parse fail-closed behavior, and
  preventing the supervisor from becoming a rival authority plane.

Do not dispose from this summary. Re-fetch PR #223, wait for its corpus landing,
read the exact ruling bytes, then accept or strike on issue #222. If accepted,
authorize only a dry-run-first transition packet off the 2D-II fence. Do not
claim Unit 5 closure, auto-reseat actors, use `tmux send-keys`, or allow
concurrent writers to one provider session.

Full original dossier, local/shared-host evidence only:
`/tmp/zero-employee-principal-zep2-accountability-heartbeat-watchdog-dossier-2026-09-01.md`,
SHA-256 `39660c3491340148807ffe81fed2e18c6f3591569967c5880cfd8746d48971b4`.

### P3 — Surface Language ruling mint

Briefs 20–24 are durable on org main. Coordination is org issue #194.
Sparring cleared RSL-1 through RSL-5 and cleared RSL-6 only as scoped. The
outgoing Principal accepted the review in message
`msg_797fc9ec-1bdf-4ecd-87c8-8933a2195c6f` and authorized six separate rulings,
not implementation.

Decisions already taken:

- canonical names are `OperatorDecisionRequest`, `SurfaceMoment`, and
  `OperatorResponseReceipt`; `OperatorDecisionPacket` remains only the Unit 2D
  legacy/read-compatibility name; `WorkPacket` remains execution;
- compound asks decompose into one-question moments sharing an errand reference
  and render as one sitting without aggregating authority;
- the jargon lexicon is versioned protocol data, deterministic refusals name
  offending tokens, and there is no override;
- StandingPolicy v1 has a closed five-family condition registry: time window,
  currency-typed amount ceiling, stable counterparty/vendor ID, mandate or
  existing WorkPacket scope, and expiry/revisit trigger;
- RSL-6 establishes accessibility and native-render judgment only; it ratifies
  no visual tokens.

At cutoff, the six separate rulings had not appeared under
`projects/zero-employee/ruling/`. Master had deferred the mint behind the live
2D-II clock. Successor should preserve that priority and verify the minted
files against briefs 22–24 and the issue #194 verdict before treating the
surface contract as doctrine.

No Surface Language implementation or path fence is released. SL-A and later
declare only after 2D-II closes. Console implementation also remains gated by
the monorepo ruling and Unit 9 dependencies.

### P4 — remaining inherited program decisions

- The roadmap amendment remains a documentation packet requiring all eight
  clauses recorded in the 2026-08-31 memory; verify current corpus state before
  acting.
- Repository privatization is binding planning context. Reconcile future
  filings to `rodriveracom/zero-employee`; leave historical references
  append-only.
- Python `zero-employee` 0.10.x is frozen for one final maintenance/deprecation
  release. Python remains the read-only compatibility shadow until the
  Go-primary gate; retirement is a separate Unit 11 decision.
- ZEO Console, direct social integrations through zeocore, ZEOconnect as a
  future Unit 7 remote capability endpoint, and the November 2026 media-loop
  dogfood are planning inputs. None of those facts releases implementation.

## 4. Surface Language and Console guardrails to preserve

The Console is a presentation client bound to the Operator seat, never an
actor. It computes no organizational state, holds no credentials, appends no
journals, and mutates only by submitting Operator responses through service
use cases. Voice may create utterances and drafts but never consume authority;
irreversible acts require a deliberate manual act and an accessible
strengthened-confirmation alternative. Unknown components fail closed with
text and drill-down while authority actions remain disabled.

Operator canvas material is qualitative Unit 3 taste evidence, not
implementation authority. Canvas bytes, accessible token variants, font
provenance/fallback, and native-render Operator judgment remain unresolved
acceptance inputs. Where the proposed written specification and canvas differ,
the written specification was directed to bind, subject to minted rulings.

## 5. Communication and channel doctrine

- Coordination is one org issue per correlation. Do not use chat relay for
  routine peer traffic.
- PRs contain only diff-bound exact-head evidence, verdicts, co-signs, and
  merge acts.
- Corpus files are the durable wiki. A message does not become doctrine by
  sitting in an issue.
- Generate every wrapper with the envelope tool and lint before filing.
- Poll every thirty seconds while seated; run `--once` at boot and before
  clock-relevant filings.
- The user-visible chat receives only Operator-addressed material. Peer traffic
  goes to GitHub.

The org-chart and watchdog rulings exist because the bootstrap mechanisms are
not authority-safe or liveness-complete. Until their replacements land, treat
the current registry and poller as diagnostics and transport, not ground.

## 6. Hard lessons from this binding

1. A shared checkout's branch is ambient state, not authorization. The earlier
   Principal branch was stale enough that a merge would have reverted ten
   unrelated files; Master correctly copied intended additions onto fresh
   trunk. Never ask Master to merge a stale Principal ref wholesale.
2. A green partial packet is not closure. PR #36 was green repeatedly while
   its probe contract remained incomplete.
3. A local file and `/tmp` digest are reachable evidence on this host, not a
   durable corpus filing. Require Master integration or an inline durable copy.
4. A mutable GitHub comment fold cannot establish authority. It may notify or
   diagnose only.
5. Mail polling cannot wake, supervise, or recover an actor. Accountability
   needs an external, busy-aware supervisor and explicit failure state.
6. Do not trust names such as “org chart,” “heartbeat,” or “packet” to imply
   semantics. Resolve the object, authority boundary, clock, and failure probes
   from bytes.

## 7. Local-only predecessor artifacts in the shared checkout

These files were present but untracked at cutoff:

- `projects/zero-employee/briefs/ZEO-GO-PRINCIPAL-SEAT-HANDOVER-2026-08-31.md`
  — normalized with valid YAML frontmatter; whole-file SHA-256
  `f6647b7ff36fc7bd05140f7cddd4a11cd83b62970e32d1c1eae8b82f96e28353`;
  original-body SHA-256
  `e76e50ec9c719f0caca129864f6b40712ed2adc7e4f5be1de5a447ef6f6cf739`.
- `projects/zero-employee/briefs/ZEO-GO-PRINCIPAL-SEAT-HANDOVER-SUPPLEMENT-2026-08-31.md`
  — normalized with valid YAML frontmatter; whole-file SHA-256
  `f9c2eae3a4a582f7d54608638ebdc430a53f1e9999ba6cb1b86086549097b735`;
  original-body SHA-256
  `ea436f8257973dffb3d4c017628950697d638cf54d4de3d9638a77d949e21f4f`.
- `projects/sovereign-agent/briefs/SOVEREIGN-AGENT-PRINCIPAL-HANDOVER.md` —
  belongs to another project and was not consumed or modified by this seat.

The first two are persuasive predecessor trace, not operative doctrine, and
are not durable until Master integrates them into an appropriate corpus path.
Do not commit them incidentally with this handover or another seat's work.

## 8. Successor acceptance checklist

Before the ResumeReceipt, record evidence for each item:

- fresh Principal binding and handle; no reuse of `zep2`;
- boot docs and both seat memories read;
- org main, open org PRs, issue #177, PR #36, issues #182/#194/#222, and PR
  #223 re-fetched;
- no inherited environment identity accepted as authority;
- current 2D-II exact head and gates observed;
- next Principal decision named;
- discrepancies from this memory listed;
- polling session running;
- envelope lint clean.

## 9. Resting state

`zep2` leaves no implementation custody and owns no branch. Its durable work is
the decisions and requests filed on issues #182, #194, and #222 plus briefs
19–24 already in the corpus. The successor inherits a decision queue, not an
execution branch.

The corpus integration of this memory is Master-owned. Until it lands, the
handover coordination issue and this exact temporary artifact are the delivery
record; verify its SHA-256 from the filing before use.
