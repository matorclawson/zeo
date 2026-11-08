# SOW schema Rev 18: proposal v3

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** DRAFT, awaiting the operator's approval (Decide 329)

**Changed from v2** (SOW-SCHEMA-REV18-PROPOSAL-v2-2026-11-07.md, kept unchanged, and v1 before it): this revision absorbs the external review in REVIEW-external-sow-rev18-on-v1-2026-11-08.md, received through the operator at about 02:40Z on 8 Nov. The reviewer read v1, not v2. Its points about interfaces were checked against v2 §3.9 before they were absorbed.

The review approved the direction and asked for six things before implementation:
1. ownership and authority;
2. revision, retirement and evidence-reuse rules;
3. a legacy baseline policy;
4. validation stages and transition rules;
5. structured evidence and dependency semantics;
6. a conformance corpus.

All six are added: §2, §6 to §10, §12 and §15. v3 also takes over the rule from service-contracts SOW-1 (8 Nov): no service needs another's implementation; contract packages live in zeocontracts `specs/<service>/`.

**The main changes:**
- `kind` replaces `lifecycle`, and work state moves to the registry.
- Every revision gets an immutable `revision_id`, and references carry it.
- Reducing an obligation needs an authority.
- One validator runs in four stages; the terminal-state rule applies only at a declared pause.
- A legacy baseline replaces the claim that all 4,792 SOWs "stay valid".
- Structured verification methods and evidence records replace the free-text `check`.
- Interfaces answer capabilities, and mocks never complete anything.
- Dependency roles and structured blockers are added.
- The base schema is simplified, and unknown keys are now an ERROR.
- The lint IDs are mapped from v2 in §14.

- **Author:** the Architect, under the operator's direction (DIRECTION-operator-sow-rev18-2026-11-07.md) and the review above.
- **Built on:**
  - SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md: v17 as the code enforces it;
  - SOW-CORPUS-SURVEY-2026-11-07.md: 4,792 SOW files on canonical main;
  - the external council's R7 return (zeoruntime candidate 26a08806, not yet reviewed), which built candidate Rev 18 schemas against v2.
- **Implemented by:** zeoruntime, through the external council. The rule release is published by zeocontracts (§2).
- **Approved by:** the operator.

## 0. Why Rev 18

Unchanged from v2 §0, in short:
- the doctrine and the code disagree;
- there are two meanings of "valid" (2,629 SOWs pass doctor, 4,289 pass CI);
- identity is a filename, and numbers collide (106 duplicate groups, 7 SOW and 4 ruling collisions fail `make verify`);
- nothing separates what was wanted from what was promised;
- tasks have no identity;
- Rev 18 is half-declared in CLAUDE.md.

The review adds a seventh reason. A format that cannot say who may reduce scope, or what proves completion, still lets work disappear politely.

## 1. How the review was absorbed

| # | Review point | Decision | What v3 does, and why |
|---|---|---|---|
| 1 | Separate document type from work state | **Accepted, adjusted** | `kind` replaces `lifecycle` (§3). Work state lives in the registry. Until the registry is live, a document may carry a `status` snapshot (§3.3); otherwise unfinished work could not be recorded at all before the registry ships. HELD and BLOCKED stay distinct work states: the org's doctrine separates a chosen wait from an external obstruction. Handover and closeout reference a `revision_id` (§5.7, §5.10). |
| 2 | zeocontracts publishes, zeoruntime enforces | **Accepted** | The ownership table is §2. A rule release is schemas, semantic rules, fixtures and a version identifier, in zeocontracts `specs/sow-format/`. Doctrine is checked against the release. Generating doctrine from it comes later, when there is a generator. |
| 3 | One validator, distinct stages | **Accepted** | Four stages (§8). Identical findings for the same input, rule release and stage. Unavailable checks report NOT_CHECKED. The terminal-state rule moves to the pause stage (§8.3). |
| 4 | Legacy policy before the corpus | **Accepted** | v2 §1.3's "the 4,792 existing SOWs stay valid" was wrong as written: 2,163 fail doctor today. v3 replaces it with a baseline and three legacy states (§9), reconciled with the council's Part A era grading. |
| 5 | Identity across revisions | **Accepted** | `revision_id`; `supersedes` by ID; stable entity IDs; explicit replace or retire; references of the form `ID@revision`; expected-revision publication; evidence re-decided when a criterion changes; registry allocation of numbers, with provisional offline IDs (§6). |
| 6 | Authorise rejecting or deferring | **Accepted** | Every reducing disposition names an authority and an approval record. Closeout needs each MUST requirement to be satisfied, or waived by an authority. A deferred requirement never counts as delivered (§7). |
| 7 | Structured verification and evidence | **Accepted** | Four methods, evidence records in the registry, documents holding references (§10). Implemented, verified, accepted and deployed are separate milestones. Manual review is a method, not `none:`. |
| 8 | Interfaces as capabilities | **Accepted** | A Lastenheft states a `capability`; the Pflichtenheft selects or proposes the contract. Per-interface fields come from the zeocontracts package. Formats are used selectively, and an unchanged interface is referenced, not re-specified (§11). Arazzo is pinned to the version the qualified runner implements, not to the newest. |
| 9 | Mocks are not delivery proof | **Accepted** | The interface ladder runs proposed, mocked, consumer-verified, provider-verified, integrated (§11.3). A mock run never completes anything. A failure-scenario list is added. |
| 10 | Unavailable dependencies in the schema | **Accepted** | Dependency roles, `on_unavailable` behaviour and a structured blocker record (§12). Error categories are distinct. |
| 11 | Small, recoverable registry | **Accepted** | Failure behaviour, stale marking, operation keys, payload conflicts and tested backup and restore (§13). The registry holds evidence records; documents hold references. |
| 12 | Simpler base schema | **Accepted** | `requested_by` split into actor, sources and approval; `restaufwand` moved to the registry, with an optional original `estimate: {value, unit}`; stable repository identity; unknown keys an ERROR, with an `extensions` namespace; paths as packaging rules; English canonical text with original quotations kept (§4). |
| Q1–Q4 | The reviewer's answers | **Recorded as recommendations** | §17. They remain the operator's Decide 329. |

**Declined:** nothing in substance. Three points are adjusted, as the table says:
- the transitional `status` snapshot;
- HELD kept distinct from BLOCKED;
- doctrine checked against the rule release instead of generated from it, for now.

## 2. Principles, ownership and authority

| Owner | Responsibility |
|---|---|
| **Operator**, or an authority he names in writing | Approves the format, policy and material changes, and waives or rejects agreed obligations he requested |
| **Architect** | Writes and maintains the specification and explains its intended meaning; rules on ambiguities; approves dispositions within delegated scope |
| **zeocontracts** | Publishes immutable **rule releases** at `specs/sow-format/rev<N>/`: JSON Schemas, normative semantic rules (each with a rule ID), valid and invalid fixtures, and a version identifier with its digest. A release becomes binding only through council approval and the operator's merge. |
| **zeoruntime** | The one implementation: validation in all stages, registry operations, transition enforcement. It pins the rule release it implements in a lockfile and embeds its digest in the binary. |
| **Authoring tools and skills** (`zeo sow new`, `zeo sow set`, the authoring skill) | Generate compliant documents and explain findings. They call the same validator; they never carry rules of their own. |
| **ZeoApp, Agenda and seats** | Display, plan and request changes through the registry's API. None keeps its own copy of state, and none has its own validator. |

**The principles:**
1. **One rule release, one implementation.**
   - The rule release in zeocontracts is the truth.
   - zeoruntime is the only validator. `zeo doctor`, `zeo --commit-check`, `zeo --commit-check-corpus`, `zeo sow new` and `zeo sow set` all call it.
   - CLAUDE.md §14 and the skill point to the release, and a test checks that every field and rule they name exists in it.
2. **No implementation dependencies** (service-contracts SOW-1). zeoruntime builds and validates using the pinned zeocontracts release and its fixtures only.
3. **The document owns the specification; the registry owns the state.**
   - Documents never carry assignment, attempts, remaining effort, acceptance decisions or evidence records. They carry references to them.
   - The registry never rewrites a document.
4. **Modules.** A SOW declares the modules it carries, and only those its job needs.
5. **Legacy is graded honestly.** History is never relabelled as validated to make a migration green (§9).

## 3. Document kind, specification revision, work state, acceptance

### 3.1 Four concepts, four homes

| Concept | Meaning | Home |
|---|---|---|
| **Document kind** | What the document is | The document: `kind` |
| **Specification revision** | The exact requirements and commitments agreed at a point in time | The document revision, with its `revision_id` |
| **Work state** | Where the work is | The registry |
| **Acceptance decision** | Who accepted which result, against which revision | The registry, with evidence references |

### 3.2 `kind` (replaces `lifecycle` for Rev 18)

| `kind` | Was (v17 `lifecycle`) | Is |
|---|---|---|
| `request` | (new in v2) | A standalone Lastenheft |
| `specification` | DESIGN-MEMO | A Pflichtenheft, with or without an inline Lastenheft |
| `investigation` | RECON | Findings, not changes |
| `decision` | DECISION-RECORD | A recorded decision |
| `escalation` | ESCALATION | A ruling request |
| `handover` | HANDOVER | Passes work on; references a specification revision |
| `closeout` | CLOSEOUT-RECORD | Closes a specification revision's coverage |
| `self-correction` | SELF-CORRECTION | A seat naming its own overclaim |

v17 files keep `lifecycle` and are graded by Rev 17 rules (§9).

### 3.3 Work state

- **Registry work states:** `proposed`, `ready`, `running`, `held` (a chosen wait), `blocked` (an external obstruction, with a blocker record, §12), `completed` and `cancelled`.
- **Document states:** `draft`, `published`, `superseded` and `withdrawn`. They belong to the revision itself and are kept in `doc_state`.
- **Transition while the registry is not yet live:** a Rev 18 document may carry `status` with the v17 enum, as a declared snapshot. Once the registry is live:
  - only `zeo sow set` writes it, copied from the registry;
  - R18-STATE-SNAPSHOT flags a mismatch;
  - the registry wins.

## 4. The base block

| Field | Rule |
|---|---|
| `schema_rev` | `18` |
| `rule_release` | The zeocontracts rule release it was written against, e.g. `sow-format@18.0.0`. Validation reports the release it used. |
| `kind` | §3.2 |
| `doc_state` | `draft` or `published`. `superseded` and `withdrawn` are set by the registry on the old revision's record, not by editing the old file. |
| `sow_id` | Immutable `sow_…`, the same for all revisions. It is provisional (`draft_…`) until registration (§6.4). |
| `revision_id` | Immutable `rev_…` for this revision; provisional until registration. |
| `rev` | An integer readable alias, starting at 1 |
| `supersedes` | Required when `rev` > 1: the previous revision's `revision_id`. Before the registry, it is `{rev: <k>, sha256: <digest of that file>}`. |
| `alias` | The readable `<STREAM>-SOW-<n>`, allocated at registration (§6.4) |
| `project`, `sow` (stream) | As in v17. They are **packaging rules** (R18-PACKAGING), not identity. |
| `created`, `updated` | `YYYY-MM-DD`, with `updated` ≥ `created` |
| `requested_by` | `{actor: <operator or seat:<name>>, sources: [<DIRECTION record, page item, sow_id@revision, RULING-n>], approved_by: <authority or null>}`. `unknown`, writer defaults and empty `sources` are ERRORs. |
| `repos` | `{sow: {id: <GitHub numeric repository ID>, locator: <owner/repo>}, work: {...} or same-as-sow}`. The ID survives renames; the locator is for reading. |
| `seat` | The seat that wrote this revision. The accountable seat is registry state. |
| `modules` | Required: a list from §5. It may be empty only for `self-correction`. |
| `estimate` | Optional: the original estimate, `{value, unit}`, with the unit explicit (`hours` or `acts`). Remaining effort is registry state. |
| `extensions` | Optional: `{<owner>: {...}}` for deliberate additions. Any other unknown key is an ERROR (R18-UNKNOWN-KEY). |
| `language` | Optional; the default is English. Canonical requirement and commitment text is English. `source_quote` fields keep the original words in their original language. |
| `sow_worktree`, `work_worktree`, `branch`, `last_host`, `last_head_*` | Optional history. They decide nothing. |

## 5. The modules

IDs inside a module are local (R1, C1, A1, T1, I1, D1, F1, Q1) and stable across revisions (§6.2). They are referenced as `ID@revision_id`, or as `ID` alone for the current revision. The registry attaches registry IDs (`req_`, `com_`, `acc_`, `tsk_`, …).

### 5.1 `lastenheft`: what is needed and why

```yaml
lastenheft:
  context: "one paragraph: why"
  requirements:
    - {id: R1, kind: functional, priority: MUST, text: "...", source: "DIRECTION-...md", source_quote: "the operator's words, original language"}
    - {id: R2, kind: capability, priority: MUST, text: "A worker submits a result, retries safely after a timeout, and later learns whether it was accepted."}
    - {id: R3, kind: must-not,   priority: MUST, text: "never store raw provider tokens in a guest image"}
```

- `kind` is one of `functional`, `capability`, `quality`, `constraint` or `must-not`. `capability` replaces v2's `interface` (§11.1).
- `priority` is `MUST`, `SHOULD` or `MAY`.
- **A requester who requires a specific contract** says so: `requires_contract: <service>/<contract>@<major>`. Otherwise the contract is the Pflichtenheft's choice.
- **Standalone or inline:** a Lastenheft is inline by default; it is a `kind: request` document when several specifications answer it. Others reference it with `lastenheft_ref: <sow_id>@<revision_id>`.

### 5.2 `pflichtenheft`: what is committed

```yaml
pflichtenheft:
  answers: R                        # this document's lastenheft, or lastenheft_ref
  commitments:
    - id: C1
      text: "..."
      covers: [R1, R2]
      acceptance:
        - {id: A1, criterion: "...", verification: {method: automated-test, procedure: "go test ./internal/x -run TestY", procedure_version: "<commit>"}}
        - {id: A2, criterion: "...", verification: {method: manual-review, reviewer_role: operator, rubric: "the render matches the brand sheet"}}
  dispositions: []                  # §7: every requirement not covered by a commitment
  out_of_scope: ["..."]
  abweichung: []                    # v17 enum: SCOPE-CHANGED | ESTIMATE-WRONG | BLOCKED-EXTERNAL | DISCOVERED-WORK, each {id, kind, against: [R..|C..], reason}
```

`done_when` is replaced by the completion stage (§8.4). `restaufwand` moves to the registry.

### 5.3 `tasks`: how a commitment is executed

This is v2 §3.3 unchanged, with references that can carry a revision:

```yaml
tasks:
  - {id: T1, title: "...", implements: [C1], acceptance: [A1], depends_on: []}
```

No `status`, `assignee`, `seat`, `attempt`, `restaufwand` or `blocker` keys appear here. Those are registry state.

### 5.4 `interfaces`: the contracts a commitment selects (§11)

### 5.5 `dependencies`: what the work needs, and when (§12)

### 5.6 `evidence`: references, not records (§10)

```yaml
evidence:
  - {for: A1@rev_01J…, ref: evd_01J…}           # a registry evidence record
  - {for: F1, ref: "investigation record path#sha256"}   # before the registry: a durable path and digest
```

The v17 `ledger` is accepted as a **legacy evidence form** (§10.4).

### 5.7 `handover`

v2 §3.7, plus a required `spec: <sow_id>@<revision_id>` (the specification revision the work continues):

```yaml
handover:
  spec: sow_01J…@rev_01J…
  resume_pointer: "..."
  standdown_cause: RELIEVED     # RULING-075 enum: RELIEVED | DOD-MET | GATE-CLOSED | BLOCKED-EXTERNAL | CONTEXT-DEGRADED
  next_three_acts: ["...", "...", "..."]
  issue_first: true
```

### 5.8 `recon`, `questions` and `ruling_request`

These are unchanged from v2 §3.5, §3.6 and §3.8:
- `recon` holds findings `{id, claim, evidence}`;
- `questions` holds `{open, resolves}`, per RULING-268;
- `ruling_request` holds `{asked_of, fork, options (two or more), lean, blocks}`.

### 5.9 Which kind needs which modules

| `kind` | Required | Allowed besides |
|---|---|---|
| `specification` | `pflichtenheft`, plus `lastenheft` or `lastenheft_ref`; `interfaces` when a `capability` requirement is covered; `dependencies` when any exists | `tasks`, `evidence`, `questions` |
| `request` | `lastenheft` | `questions`, `interfaces` (as `proposed`, the requester's sketch) |
| `investigation` | `recon`, `evidence` | `questions` |
| `decision` | `evidence` | `lastenheft`, `pflichtenheft` |
| `escalation` | `ruling_request` | `evidence`, `questions` |
| `handover` | `handover` | `evidence`, `questions` |
| `closeout` | `closeout` (§5.10), `evidence` | `handover` |
| `self-correction` | none | `evidence` |

### 5.10 `closeout`

```yaml
closeout:
  spec: sow_01J…@rev_01J…            # the exact specification revision whose coverage this closes
  requirements:
    R1: {outcome: satisfied, by: [A1, A2]}
    R3: {outcome: waived, disposition: D2}
```

Every MUST requirement of `spec` is listed, either `satisfied` or `waived` by an authorised disposition (§7).

## 6. Identity across revisions

### 6.1 Revisions

- Each published revision has an immutable `revision_id`. A published revision's file is never edited. A change is a new revision (R7's candidate already enforces this for registered SOWs).
- `supersedes` names the previous `revision_id`.
- **Publication names the revision it expects to supersede.** If another revision was published first, publication is refused CONFLICT, and the author rebases onto the published revision. Two branches cannot both publish rev 3.

### 6.2 Entities

- R, C, A, T, I and D IDs stay the same while the obligation they name stays the same. Rewording without a change of meaning keeps the ID.
- **A material change of meaning** takes a new ID, and the old one gets `replaced_by`, or is retired with a disposition (§7).
- **An ID may not vanish.** An entity in revision k that is absent from revision k+1, without `replaced_by` or a retirement, is an ERROR (R18-ENTITY-RETIRE). Omission is not removal.
- A retired or replaced ID is never reused.

### 6.3 Evidence across revisions

- Evidence binds to `criterion@revision_id` (§10).
- **When a criterion changes,** earlier evidence does not carry over automatically. The new revision records one decision for each changed criterion: `evidence_carry: {A1: reapply | invalidated, decided_by: <authority>}`. Without that decision, the evidence is stale (R18-EVIDENCE-STALE).

### 6.4 Numbers and aliases

- **Readable numbers (`<STREAM>-SOW-<n>`) are allocated by the registry at registration,** in one transaction with an operation ID.
- **Offline drafts** get a provisional `draft_…` ID, and a filename without a final number (`<STREAM>-SOW-draft-<slug>.md`); the number and final name come at registration. The packaging rule accepts the draft form only with `doc_state: draft`.
- **Fetching and scanning remote refs before allocating only reduces collisions; it does not prevent them.** It stays as the fallback until the registry is live. Colliding numbers then fail at the PR (R18-REV-CHAIN), and the second author re-registers. R7 says the same of its own fallback.
- The existing duplicates and collisions are never renamed or merged by a tool (§9).

## 7. Dispositions: reducing an obligation needs authority

```yaml
dispositions:
  - id: D1
    requirement: R3@rev_01J…
    disposition: deferred            # rejected | deferred | waived | withdrawn | replaced
    reason: "..."
    authorized_by: operator          # the requester, or an authority named for it
    approval_ref: "DIRECTION-...md | page Decide nnn | RULING-n | acc_…"
    follow_up: "sow_…, or a date"    # required for deferred and replaced
```

- **Every requirement of the answered Lastenheft** is either covered by a commitment or has a disposition (R18-PH-COVERAGE).
- **A disposition that reduces an agreed obligation** (rejected, deferred, waived or withdrawn) needs `authorized_by` and `approval_ref` (R18-PH-DISPOSITION-AUTHORITY):
  - The implementer alone is never the authority for its own reduction.
  - Before the registry, `approval_ref` names a durable record.
  - Once the registry is live, it names an acceptance decision.
- **Accounting is not fulfilment.** At closeout:
  - each MUST requirement is satisfied, or waived by an authority;
  - deferred or rejected MUSTs make the closeout incomplete;
  - SHOULD and MAY requirements need a disposition, and do not count as delivered.

## 8. Validation stages

One validator, four stages. **The same input, rule release and stage give identical findings,** whichever entry point runs it. Each finding carries a rule ID, the stage, the severity and the rule release.

| Stage | Checks | Run by |
|---|---|---|
| **document** | Fields, types, enums, declared modules, unknown keys, packaging | every write, every commit, CI |
| **reference** | Referenced requirements, revisions, contracts, operations and digests exist | CI, and registration |
| **readiness** | Prerequisites for starting work: dependencies available or declared, contract pinned, nothing blocking | the registry, on `ready` and `running` |
| **completion** | Evidence of the required method for every criterion, dispositions authorised, closeout coverage, no stale or mock-only evidence | the registry, on `completed`, and for `closeout` documents |

### 8.1 Unavailable checks

A check that needs an unavailable service, file or credential reports **NOT_CHECKED**, with its reason category (§12.2). It never reports PASS.
- A document or reference stage with NOT_CHECKED findings may still be committed. The findings stay visible.
- A completion stage with any NOT_CHECKED finding does not pass.

### 8.2 Saving unfinished work

An ordinary commit of a `draft`, or of `published` work that is still running, needs only the document stage. Unfinished work can always be saved and resumed.

### 8.3 The terminal-state rule, at a declared pause

The doctrine's terminal-state rule (CLAUDE.md §5, Rev 16: "a chain's last SOW at any committed pause carries a RESTING status") is enforced at a **declared pause**:
- `zeo sow pause`;
- a `handover` document;
- the registry's end of an attempt or session.

It is not enforced on every commit. At a declared pause, the work state must be resting: held, blocked with a blocker record, completed or cancelled. Or the pause is a handover that names its successor (R18-PAUSE-RESTING). This replaces v2's R18-TERMINAL-STATE, which would have refused ordinary unfinished commits.

### 8.4 Transitions (registry)

| From → to | Needs |
|---|---|
| proposed → ready | readiness stage passes |
| ready → running | an assignment record |
| running → held or blocked | a reason; for blocked, a blocker record |
| running → completed | the completion stage passes, plus an acceptance decision by the accepting authority |
| any → cancelled | an authorised disposition for the commitments it ends |

## 9. Legacy baseline

- **History is never edited by a tool.** v17 files keep their bytes.
- **The baseline:** before Rev 18 goes live, the validator grades every existing file under the rule release of its own `schema_rev` (Rev 17 for the corpus). This is the council's Part A era grading. The result is a baseline: per file, its path, sha256 and findings. The baseline is a record in the org at `projects/org/sow/sow-schema-rev18/baseline/`, with its digest and the rule release used.
- **Every existing file gets one of three states:**
  - `validated`: no findings under its era's rules.
  - `legacy-accepted`: findings recorded in the baseline. It stays usable as history and is never shown as validated.
  - `needs-reconciliation`: identity problems that stay visible until their owner settles them. These are the 25 non-chain duplicate groups, the 7 SOW and 4 ruling collisions, and the second claimant of RULING-472.
- **The ratchet:**
  - A new file must pass its own era's rules; new files are Rev 18 once the code ships.
  - An existing file that is edited may not gain findings beyond its baseline (R18-LEGACY-RATCHET).
  - Nobody must repair unrelated historical findings.
- **Reconciling with Part A:**
  - Part A's fixes may newly flag existing files, for example the writer filler or `requested_by: unknown`. Such files enter the baseline as `legacy-accepted`; they are not failures.
  - `make verify` fails only on findings not in the baseline, and on `needs-reconciliation` entries without an owner.
- **Counts are reported honestly.** At baseline time the survey's numbers are expected to reappear: 2,629 pass doctor, and lint gives 4,289 pass, 134 fail, 369 skip. Any difference is explained file by file.

## 10. Verification and evidence

### 10.1 Methods

| Method | Required evidence |
|---|---|
| `automated-test` | Test identity, execution result, tested artifact digest, report location |
| `contract-verification` | Contract package and digest, provider and consumer versions, verification report |
| `manual-review` | Reviewer, rubric, reviewed artifact digest, decision |
| `operational-observation` | Deployment identity, observation window, measured result |

A manual review is a full method. v17's `check: "none: <reason>"` maps to `manual-review` in Rev 18, with a reviewer and a rubric.

### 10.2 The evidence record (registry, `evd_…`)

Each record holds:
- `criterion`: `A1@rev_…`;
- `artifact`: a commit and the digest of the built or reviewed artifact;
- `procedure` and `procedure_version`;
- `result`, and `report`: a durable location and its digest;
- `producer`, a seat or a person, and `at`, a timestamp;
- `environment`: `mock`, `real` or `deployed`.

Documents hold references to evidence records, or generated snapshots of them, never the authoritative record (§5.6).

### 10.3 Milestones

**Implemented, verified, accepted and deployed are four separate milestones** in the registry, each with its own evidence or decision:
- **implemented:** the change is committed;
- **verified:** the criterion's method passed in the required environment;
- **accepted:** the accepting authority decided, against the revision;
- **deployed:** an operational observation shows it running.

No single label implies all four. Rev 18 documents do not use `SHIPPED` as a claim of all four.

### 10.4 The v17 ledger as legacy evidence

v17's keystone rule (a commit and a non-presence check) stays the minimum for the **implemented** milestone. A v17 ledger row can be imported as an evidence record with `method` inferred only when it is unambiguous; otherwise it is `legacy-unclassified`. It never counts as verified or accepted.

## 11. Interfaces

### 11.1 Capability first

- The Lastenheft states the **capability** needed (§5.1).
- The Pflichtenheft's `interfaces` module **selects or proposes the contract** that provides it.
- An endpoint is a requirement only when the requester says so, with `requires_contract`.

### 11.2 The `interfaces` entry

```yaml
interfaces:
  - id: I1
    answers: [R2]
    role: consumes                       # provides | consumes
    provider: zeomessenger               # the provider service, as named in zeocontracts
    owner: zeomessenger                  # the seat or team that owns the contract
    capability: messenger.delivery
    contract: zeocontracts:specs/zeomessenger/delivery@1   # package and major version
    contract_digest: "<sha256 of the pinned package release>"
    operations: [submitMessage, getDeliveryStatus]
    status: proposed                     # §11.3
```

- **The behavioural fields come from the package, not from prose.** These are authentication, timeout and retry, idempotency and duplicate handling, failure and recovery, and compatibility. They live in the zeocontracts package manifest and its behavioural rules (service-contracts SOW-1 §3). The SOW pins the package by digest.
- **A field the package lacks** is a defect in the package, and is fixed in zeocontracts, not in the SOW.
- **Formats are used selectively:** OpenAPI 3.1 for HTTP; AsyncAPI 3.0 for messages and events; JSON Schema 2020-12 for files and payloads; Arazzo for workflows across operations.
  - The Arazzo version is the one the qualified runner implements: 1.0, or 1.1 if the runner supports it. It is pinned, never "latest".
  - No SOW must produce all four formats.
- **An unchanged interface is referenced, not re-specified.**

### 11.3 The interface ladder

| `status` | Means | Evidence |
|---|---|---|
| `proposed` | The package exists and passes zeocontracts' publication checks | contract release |
| `mocked` | Consumers build and run against a mock generated from the package | consumer tests, environment `mock` |
| `consumer-verified` | The consumer behaves correctly against the contract, including its failure scenarios | `contract-verification` |
| `provider-verified` | The real provider satisfies the same contract | `contract-verification`, environment `real` |
| `integrated` | Selected workflows achieve the intended outcome with real authentication, transport and persistence | `automated-test` or `operational-observation`, environment `real` or `deployed` |

- **A mock run never satisfies a completion criterion** (R18-IF-NO-MOCK-COMPLETION).
- **Contract verification does not replace** functional, performance or resilience tests where the criterion needs them.

### 11.4 Failure scenarios

A package's fixtures include these where they apply, and a consumer's tests exercise them:
- the request succeeded but the response was lost;
- a message was delivered twice;
- the provider restarted between accepting and completing the work;
- credentials are missing or expired;
- the provider runs an incompatible version.

A breaking change to a pinned contract needs a new SOW revision with an `abweichung` row (R18-IF-BREAKING).

## 12. Dependencies and blockers

### 12.1 `dependencies`

```yaml
dependencies:
  - id: D1
    capability: messenger.delivery
    provider: zeomessenger
    role: execution               # development | integration-verification | execution | notification
    needed_by: [T3]
    on_unavailable: block         # use-verified-cache | continue-unverified | block | queue | skip
```

| `role` | Example | Allowed `on_unavailable` |
|---|---|---|
| `development` | A contract package | `use-verified-cache`: a copy whose digest matches the pin |
| `integration-verification` | A running provider | `continue-unverified`: implementation goes on, and the integration stays unverified (NOT_CHECKED) |
| `execution` | A credentialed operation | `block`: the dependent tasks are blocked, with a blocker record |
| `notification` | A progress announcement | `queue` or `skip`, as the package's policy says |

A `development` dependency may never be another service's implementation or source (service-contracts SOW-1 §2).

### 12.2 The blocker record (registry)

A blocker record holds:
- `capability` and `provider`;
- `category`: `unavailable`, `access-denied`, `credentials-missing`, `contract-unsupported` or `incompatible-version`. Each needs a different remedy;
- `affected_tasks`;
- `resolution_owner`;
- `retry_condition`.

Independent work continues. The registry reports exactly what remains unproven.

## 13. The registry

v2 §6 stays: single-writer SQLite behind one zeoruntime service; typed opaque IDs; entities; no second scheduler; attempts attached to `internal/organization` and `internal/workledger`; a read-only import. The added rules:
- **During an outage:**
  - local authoring and the document stage continue;
  - cached registry state is marked stale, with its age;
  - assignment, completion and acceptance changes need the registry's authoritative acknowledgement.
- **Operations:**
  - every write carries a stable operation ID, and retrying it is safe;
  - reusing an operation ID with a different payload is an error;
  - an update names the revision it expects.
- **Backup and restore are tested** before go-live, and again on a schedule. The tested restore is the evidence.
- **What documents cannot rebuild:** specifications can be rebuilt from documents, but assignment history, attempts, acceptance decisions and evidence records cannot. That is why the registry's backup is a go-live condition.
- **The evidence boundary:** the registry holds the authoritative evidence records and decisions; documents hold references or generated snapshots (§10.2).
- **Import:** v17 files enter with their baseline state (§9). Tasks are created only from an explicit Rev 18 `tasks` module.

## 14. Lint rules

Each rule has a stable ID and a stage (doc = document, ref = reference, rdy = readiness, cmp = completion, pau = pause). Every rule is in the rule release with valid and invalid fixtures.

### 14.1 v3 rules

| ID | Stage | Rule |
|---|---|---|
| R18-BASE-REQUIRED | doc | A base field (§4) is missing |
| R18-KIND | doc | `kind` is not in §3.2, or `lifecycle` appears on a Rev 18 document |
| R18-REQUESTED-BY | doc | `requested_by` is not `{actor, sources, approved_by}`, or holds `unknown`, a writer default or empty sources |
| R18-REPO-IDENTITY | doc, ref | The repository has no stable ID, or the locator does not match the ID |
| R18-REV-CHAIN | ref | `supersedes` does not name the previous revision; or the expected revision is stale; or a number collides at the PR |
| R18-MODULES-FOR-KIND | doc | §5.9 is not satisfied |
| R18-UNKNOWN-KEY | doc | An unknown top-level key outside `extensions`: ERROR |
| R18-PACKAGING | doc | The folder or filename convention is broken; the draft form is used without `doc_state: draft` |
| R18-ESTIMATE-UNIT | doc | `estimate` is not `{value, unit}` with an allowed unit |
| R18-STATE-SNAPSHOT | ref | A document's `status` snapshot disagrees with the registry |
| R18-LH-IDS | doc | R IDs are not unique, or a field is unset |
| R18-LH-ENUMS | doc | The kind or priority enums are broken; `requires_contract` is malformed |
| R18-PH-COVERAGE | doc | A requirement has neither a commitment nor a disposition |
| R18-PH-DISPOSITION-AUTHORITY | ref | A reducing disposition lacks `authorized_by` or `approval_ref`, the record does not exist, or the implementer authorised its own reduction |
| R18-PH-VERIFICATION | doc | A criterion has no structured `verification`, or uses the filler text |
| R18-PH-ABWEICHUNG | doc | The v17 enum is broken, or `against` names an ID that does not exist |
| R18-ENTITY-RETIRE | ref | An ID disappears without `replaced_by` or a retirement; a retired ID is reused |
| R18-IF-REQUIRED | doc | A `capability` requirement has neither an interface nor a disposition |
| R18-IF-CONTRACT-PINNED | ref | The contract package or digest does not resolve in zeocontracts |
| R18-IF-OPERATIONS | ref | A listed operation, channel or workflow is not in the pinned package |
| R18-IF-STATUS-EVIDENCE | cmp | An interface status lacks the evidence that §11.3 requires |
| R18-IF-NO-MOCK-COMPLETION | cmp | Completion rests on `environment: mock` evidence |
| R18-IF-BREAKING | ref | The pinned contract changed incompatibly without a new revision and an `abweichung` row |
| R18-IF-HOME | ref | The contract does not live in zeocontracts `specs/<service>/` |
| R18-DEP-ROLE | doc | A dependency's role or `on_unavailable` value is not allowed (§12.1), or a development dependency is an implementation |
| R18-BLOCKER-SHAPE | rdy | A blocked task has no complete blocker record |
| R18-STAGE-NOT-CHECKED | all | Reports NOT_CHECKED with its category; at the cmp stage it fails |
| R18-TASK-LINKS | ref | `implements` or `acceptance` names IDs that do not exist |
| R18-TASK-DAG | doc | `depends_on` has a cycle |
| R18-TASK-NO-STATE | doc | State keys appear in the document (§5.3) |
| R18-EVIDENCE-SHAPE | ref | An evidence reference does not resolve, or a record lacks a §10.2 field |
| R18-EVIDENCE-BINDS | ref | Evidence is not bound to `criterion@revision` |
| R18-EVIDENCE-STALE | cmp | A changed criterion has no `evidence_carry` decision |
| R18-CLOSEOUT-COMPLETE | cmp | A closeout lacks `spec`, a MUST is neither satisfied nor waived, or a deferred item is counted as delivered |
| R18-SPEC-REF | ref | A handover or closeout `spec` does not resolve to a revision |
| R18-PAUSE-RESTING | pau | At a declared pause the work is not resting and no successor is named (§8.3) |
| R18-LEGACY-RATCHET | doc | An edited legacy file gained findings beyond its baseline |
| R18-RECON-EVIDENCE | doc | A finding has no evidence |
| R18-QUESTIONS-SHAPE | doc | v17 (RULING-268) |
| R18-HANDOVER-ENUM | doc | The RULING-075 enum is broken |
| R18-RR-OPTIONS | doc | There are fewer than two options, or the lean is not one of them |
| R18-GENERATED | ref | `predecessor`, `corpus` or `legacy_name` is wrong (RULING-093) |

### 14.2 v2 to v3 mapping

| v2 rule | v3 | What changed |
|---|---|---|
| R18-BASE-REQUIRED | kept | The base block changed (§4) |
| R18-REQUESTED-BY-SHAPE | R18-REQUESTED-BY | Actor, sources and approval are now separate fields |
| R18-REPO-CANONICAL | R18-REPO-IDENTITY | A stable ID plus a locator, instead of a spelling check |
| R18-REV-CHAIN | kept, changed | By `revision_id` and expected revision; collisions at the PR |
| R18-MODULES-FOR-LIFECYCLE | R18-MODULES-FOR-KIND | `kind` replaces `lifecycle` |
| R18-UNKNOWN-KEY | kept, changed | WARN became ERROR, with `extensions` allowed |
| R18-TERMINAL-STATE | R18-PAUSE-RESTING | Pause stage only; ordinary unfinished commits allowed |
| R18-LH-IDS, R18-LH-ENUMS | kept | Enums: `capability` replaces `interface`; `requires_contract` added |
| R18-PH-COVERAGE | kept, changed | Plus the new R18-PH-DISPOSITION-AUTHORITY |
| R18-PH-ACCEPTANCE | R18-PH-VERIFICATION | Structured methods instead of a free-text `check` |
| R18-PH-ABWEICHUNG | kept | — |
| R18-IF-REQUIRED | kept, changed | Answers `capability` requirements |
| R18-IF-SPEC-VALID | R18-IF-CONTRACT-PINNED | Spec validation moves to zeocontracts' publication; the SOW checks the pin and digest |
| R18-IF-OPERATIONS | kept | Against the pinned package |
| R18-IF-STATUS-EVIDENCE | kept, changed | The five-step ladder (§11.3) |
| R18-IF-BREAKING | kept | — |
| R18-IF-HOME | kept | — |
| R18-TASK-LINKS, R18-TASK-DAG | kept | References may carry `@revision` |
| R18-TASK-NO-STATE | kept, changed | `restaufwand` and `blocker` added to the banned keys |
| R18-LEDGER-KEYSTONE | R18-EVIDENCE-SHAPE | The keystone becomes the minimum for the implemented milestone only (§10.4) |
| R18-LEDGER-PROVES | R18-EVIDENCE-BINDS | Binds to `criterion@revision` |
| R18-CLOSEOUT-COMPLETE | kept, changed | Names `spec`; MUSTs satisfied or waived; deferred never counts |
| R18-RECON-EVIDENCE, R18-QUESTIONS-SHAPE, R18-RR-OPTIONS, R18-GENERATED | kept | — |
| R18-HANDOVER-ENUM | kept | Plus R18-SPEC-REF for the required `spec` |
| (new) | R18-KIND, R18-PACKAGING, R18-ESTIMATE-UNIT, R18-STATE-SNAPSHOT, R18-ENTITY-RETIRE, R18-IF-NO-MOCK-COMPLETION, R18-DEP-ROLE, R18-BLOCKER-SHAPE, R18-STAGE-NOT-CHECKED, R18-EVIDENCE-STALE, R18-SPEC-REF, R18-LEGACY-RATCHET | From review points 1, 3 to 7, 9, 10 and 12 |

No v2 rule is retired without a successor.

## 15. Conformance corpus and pilot

### 15.1 The corpus

The corpus lives in the rule release, at `specs/sow-format/rev18/fixtures/`. Each invalid fixture names the rule ID and the stage it must trigger.

**Valid:**
1. one `specification` with an inline Lastenheft;
2. one `request` with a `specification` referencing it;
3. one `investigation`;
4. one `decision`;
5. one `escalation`;
6. one `handover` naming its spec revision;
7. one `closeout` with a waived MUST and a proper disposition;
8. one `self-correction`;
9. a `draft` with work still running, committed without any pause or completion finding (§8.2);
10. a revision that keeps IDs through rewording;
11. a revision that replaces one ID and retires another, both authorised;
12. a legacy v17 file in the baseline, edited without new findings.

**Invalid, each with its expected rule:**
1. A requirement deferred by the implementer alone (R18-PH-DISPOSITION-AUTHORITY).
2. A requirement dropped by omission (R18-ENTITY-RETIRE).
3. A changed criterion whose evidence is carried over without a decision (R18-EVIDENCE-STALE).
4. Two revisions published against the same expected revision (R18-REV-CHAIN, CONFLICT).
5. An unavailable provider reported as PASS: the fixture must produce NOT_CHECKED instead (R18-STAGE-NOT-CHECKED).
6. A completion resting only on mock evidence (R18-IF-NO-MOCK-COMPLETION).
7. A closeout counting a deferred MUST as delivered (R18-CLOSEOUT-COMPLETE).
8. A closeout and a handover without `spec` (R18-SPEC-REF).
9. A typo key (R18-UNKNOWN-KEY).
10. Task state in a document (R18-TASK-NO-STATE).
11. Running work at a declared pause with no successor (R18-PAUSE-RESTING).
12. A legacy file edited with a new finding (R18-LEGACY-RATCHET).
13. An interface digest mismatch (R18-IF-CONTRACT-PINNED).
14. A development dependency on another service's implementation (R18-DEP-ROLE).
15. `requested_by: unknown` (R18-REQUESTED-BY).
16. The writer filler as a criterion (R18-PH-VERIFICATION).

### 15.2 The pilot

The pilot is five real cases, written as Rev 18 against the candidate validator, before any doctrine bump:
1. **a small change:** one specification, one task, one automated test;
2. **a cross-service integration:** Runtime and Messenger, from service-contracts SOW-1, through the full interface ladder;
3. **an investigation;**
4. **a handover;**
5. **a closeout.**

### 15.3 The approval criterion: demonstrated behaviour

Implementation is approved when the candidate, on the corpus and the pilot, catches each of these with the right rule ID and stage:
- an unauthorised scope reduction;
- stale evidence;
- concurrent publication of one revision;
- an unavailable dependency;
- a mock-only completion claim.

It must also let ordinary unfinished work be saved and resumed with no false finding. Results are reported per fixture, not as one green line.

## 16. Doctrine changes, landing with the code

This is unchanged from v2 §7, with one addition: CLAUDE.md §14 and §15 and the skill point to the zeocontracts rule release, and a test checks that they agree with it.

**Order:**
1. The rule release is published in zeocontracts.
2. zeoruntime's validator implements it, still grading Rev 17 by its own rules, and the baseline is recorded.
3. The pilot passes the approval criterion.
4. The doctrine is bumped.
5. New SOWs are written as Rev 18.

Doctrine never runs ahead of the code.

A ruling still settles RULING-093 against RULING-214 and RULING-268, in favour of shared numbers across revisions (v2 §5.1). §6 above is that rule made exact.

## 17. Open questions for the operator (Decide 329)

The reviewer's answers are recommendations. The decisions stay the operator's.

1. **Lastenheft standalone or inline.**
   - v2's proposal: inline by default; standalone when several specifications answer one request.
   - The reviewer agrees.
2. **The unit of effort.**
   - v2's proposal: per stream, declared in the stream's first SOW.
   - The reviewer: explicit `{value, unit}` on every value, and remaining effort in the registry. v3 is written that way (§4); the operator decides.
3. **English.**
   - v2's proposal: English only.
   - The reviewer: English canonical text, with the original source quotations kept in their language. v3 is written that way (§4, §5.1).
4. **Which interfaces get contracts.**
   - v2's proposal: new and changed ones from Rev 18 on; existing ones as their contracts are next touched.
   - The reviewer: no SOW must produce all formats, and an unchanged interface is referenced. These are consistent.

There is also one new question. **Who may authorise a disposition (§7)** when the requester is a seat rather than the operator? **Proposal:** the requesting seat, for SHOULD and MAY; the Architect, for a seat's MUST; the operator, for anything he requested.

## 18. Tools: candidates only

This is unchanged from v2 §9: every tool needs the dependency checkpoint first, and Go comes first. Two notes:
- Spec validation runs in zeocontracts' publication gate, and in zeoruntime only for the pinned digest.
- The Arazzo runner's supported version decides the Arazzo version pinned (§11.2).
