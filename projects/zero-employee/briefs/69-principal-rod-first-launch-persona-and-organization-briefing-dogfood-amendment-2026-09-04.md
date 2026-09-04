---
genre: principal-recon-amendment
project: zero-employee
scope: "zeo-app:rod-first-launch-persona; dogfood:organization-briefing; portfolio:multi-org; ux:ephemeral-conversation"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 product sequencing decision under Operator direction. This brief adopts a product target and requests cross-project review; it authorizes no app/runtime mutation, schema mint, credential access, message delivery, actor injection, seat rotation, merge, or external effect."
correlation_id: corr_zeo_app_terminal_unplug
amends: projects/zero-employee/briefs/66-principal-zeo-app-terminal-unplug-and-governed-conversation-recon-2026-09-04.md
org_ground: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
runtime_main_ground: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
app_observed_tip: a9f30c144f1f4f552caec6aa0a4b767129f2dfca
app_status: FRONTEND_POC
org_open_pr_count_at_observation: 39
rotation_runbook_head: 190f1fdae0ddf8decff518893d3ea14ecf1f62cc
related_briefs: [53, 54, 55, 63, 64, 65, 66, 67, 68]
---

# Principal amendment — Rod-first launch persona and Organization Briefing dogfood

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 0. Decision

The proposal is **ADOPTED WITH SEQUENCING AND AUTHORITY AMENDMENTS**.

Rod is the first launch persona for ZEO App. Lucy and David remain the product simplicity and
business-value tests, but the organization building ZEO must become its first continuously operated
ZEO. If Rod cannot run ordinary organizational work through the app, the product has not yet earned
the claim that it can run Lucy's or David's business.

The first useful surface is **Organization Briefing**: a voice-or-text-invoked, cutoff-bound,
receipt-grounded ephemeral view of portfolio health, project outcomes, seats, liveness, work,
attention, handovers and delivery state.

The phrase “primary operating surface immediately” is a target, not a current fact. The app is
promoted to primary only after a real runtime-backed vertical passes the dogfood gate in §11. Today
it remains a frontend POC with no backend, persistence, runtime protocol adapter, credentials or
external effect.

The terminal becomes the diagnostic and implementation depth. GitHub becomes an underlying
provider. Routine status requests, message relays, handovers, work review, business decisions and
attention handling migrate into ZEO App one governed vertical at a time.

## 1. What the current bytes say

### 1.1 The fleet is not safely “re-seated”; it is operationally opaque

At the observation boundary, the org-chart journal rendered active bindings for DuckTyper,
Sovereign Agent, zeo-app and zero-employee, with no active ZeoCore Master and two active
zero-employee Sparrings. The journal answers occupancy; it does not prove availability, current
work, inbox consumption or safe handover state.

The org provider had 39 open PRs. The rotation control chain was itself not integrated:

- PR #438, the fleet rotation runbook, remained REVIEW_REQUIRED;
- PRs #440–#442 carried normalized project assessments and remained REVIEW_REQUIRED;
- PR #436 carried zem7's handover and remained REVIEW_REQUIRED;
- PR #444 carried the zes6 recovery/re-seat recon and remained REVIEW_REQUIRED;
- the current zero-employee org-reconciliation binding had no matching relay endpoint; and
- provider approval/merge fields could not answer which exact organizational verdict or transfer
  was effective.

This does not prove every actor is idle or every project is blocked. It proves the Operator cannot
derive fleet health without manually joining journal, messages, PRs, processes and worktrees. The
missing product is the trustworthy projection, not another status paragraph.

### 1.2 The current app cannot yet supply that projection

At app tip `a9f30c144f1f4f552caec6aa0a4b767129f2dfca`, `app/README.md` states
`FRONTEND_POC`. The native code provides real microphone capture, local speech recognition, one
deterministic quote intent and a synthetic Windsor decision surface. It explicitly provides no
backend, persistence, runtime protocol adapter, credentials or external effect.

The app lineage remains stacked away from protected main: M0 PR #40 is DRAFT and BEHIND; app PRs
#43, #46 and #47 target feature branches; microphone PR #50 targets a signing branch. A beautiful
build from those heads is not fleet-visible product state.

### 1.3 The runtime has transport substrate, not the product API

Runtime main `df65d83fce9963d8e9d32fb9e6f77a3a569ef74e` has a same-user,
mode-0600, length-framed Unix-domain socket with peer-owner checks, a 1 MiB frame cap and bounded
connection lifetime. Its coordinator exposes only `status`, `repair.index`, `debug.seed` and
`debug.execute`. It has no portfolio, presence, conversation, attention, messaging, decision or
artifact application service.

The socket is useful substrate. Calling it from Swift does not by itself make the app grounded.

### 1.4 The cold-start instrument refused rather than refreshing ground

`zeo cold-start` was run against the work repository with this org worktree as the SOW root. It
refused because `ZERO-EMPLOYEE-COLD-START-SOW-01-ist-aufnahme.md` already exists under a legacy
noncanonical name and contains the packaged `sow_repo: example-org/org` placeholder. No file was
overwritten. This brief therefore cites direct repo/provider observations and records the cold-start
result as a tooling defect, not evidence of a fresh successful census.

## 2. Product principle

> ZEO App is the place the Operator runs the organization. The terminal is where a technical actor
> investigates or changes the machinery when the organizational surface cannot safely express the
> operation.

This produces three disclosure depths over the same runtime-owned objects:

| Depth | Audience and purpose | Default vocabulary |
|---|---|---|
| Operating | Rod, Lucy, David | outcomes, attention, decisions, artifacts, people, deadlines |
| Organizational | Principal/Master/Sparring and Rod when diagnosing coordination | seats, bindings, clocks, messages, handovers, packet state |
| Diagnostic | technical actors | commits, PRs, worktrees, provider checks, raw receipts and logs |

No depth owns separate truth. A deeper view discloses more evidence; it does not substitute a rival
status model.

## 3. The first surface — Organization Briefing

The default invocation is:

> “Zeo, what is the status of the organization?”

The first response is outcome-first and short:

```text
Two things need you. Three projects are moving. One seat is unresolved.
ZEO Runtime is waiting on a reviewed handover. ZEO App is not yet connected to runtime.
The org PR queue has one conflict and one changes-requested item.
```

The response expands into one ephemeral `BRIEF` moment. It is not a permanent dashboard, but it may
remain visible for as long as the Operator is inspecting or acting on its purpose.

### 3.1 Portfolio summary

```text
┌ Organization ───── State ───── Current outcome ───── Attention ┐
│ Zero Employee      AMBER       Dogfood status slice   2 items   │
│ Prof Rod           UNKNOWN     Source not admitted    —         │
│ Media              UNKNOWN     Source not admitted    —         │
│ Rasa               UNKNOWN     Source not admitted    —         │
│ Family Print       NOT SET UP  No governed org yet    —         │
└ cutoff · freshness · source health · refresh ───────────────────┘
```

Unknown organizations do not get invented green rows. Portfolio enrollment requires an explicit
organization identity, source adapter, custody policy and permitted cross-org summary fields.

### 3.2 Organization view

Selecting one organization reveals:

- desired outcomes and their current state;
- projects and current frontier;
- canonical seats and current bindings;
- occupancy, availability, work and delivery as separate axes;
- last durable evidence and last consumed inbox cursor;
- next committed update and deadline/clock state;
- blockers, refusals and attention owner;
- unconsumed messages and handover/recovery risk;
- recently completed outcomes; and
- exact cutoff, freshness and source limitations.

### 3.3 Seat row

```text
Master · zem7                       HANDOVER PREPARED · WAITING REVIEW
Last durable evidence: 37 minutes ago
Current outcome: runtime continuity handover
Next event: exact-head Sparring verdict
Availability: unknown — no admitted provider endpoint
```

One summary state never collapses the independent axes below:

```yaml
occupancy: VACANT | OCCUPIED | RELEASED_AWAITING_SUCCESSOR
availability: ACTIVE | QUIET | UNRESPONSIVE | UNKNOWN
work_state: WORKING | WAITING | BLOCKED | RESTING | UNKNOWN
delivery_state: LOCAL_ONLY | REMOTE_PRESERVED | TARGET_INTEGRATED | FLEET_VISIBLE | UNKNOWN
attention: NONE | APPROACHING | REQUIRED | INCIDENT
```

Silence never produces `VACANT`. A mutable provider review field never produces accepted work. An
alive poller never produces actor availability. Every derived summary retains these source axes.

### 3.4 Semaphore

Colour reinforces explicit text:

| Colour | Text meaning |
|---|---|
| Green | MOVING — evidence is fresh and next commitment is within bounds |
| Blue | WAITING NORMALLY — a named external or peer event is expected |
| Amber | ATTENTION APPROACHING — freshness, deadline or unresolved evidence is near its bound |
| Red | BLOCKED / UNRESPONSIVE / IDENTITY MISMATCH / INCIDENT |
| Grey | VACANT / RELEASED / PAUSED / NOT ENROLLED / UNKNOWN SOURCE |

Colour alone never communicates state. Unknown is never painted green.

## 4. Durable conversation, ephemeral software

Ephemeral does not mean momentary or unrecorded. It means the UI is generated for the current
purpose and disappears when that purpose is consumed, while the underlying admitted object remains
durable.

- The Organization Briefing lives while Rod inspects it.
- A decision expands until answered, then collapses to a receipt row.
- A blocker resurfaces when its cure window expires.
- A completed artifact remains durable and previewable.
- Asking again produces a new projection at a new explicit cutoff.

The conversation is a durable runtime projection. SwiftUI may cache presentation state only if the
cache is disposable and deterministically rebuildable. The app does not store organizational
authority or raw model transcripts.

## 5. Portfolio boundary

The initial target portfolio is:

1. Zero Employee — zeo-runtime, zeo-app, ZeoCore, Sovereign Agent and internal delivery;
2. Prof Rod — courses, newsletter, membership and educational production;
3. Media — podcast, video and publishing cadence;
4. Rasa — only authorized professional responsibilities; and
5. Family Print Business — David's quote loop when explicitly enrolled.

This is a portfolio projection, not one merged organization. Each organization retains separate:

- authority and seat registry;
- credentials and capability grants;
- knowledge and artifact custody;
- message transport and retention policy;
- provider adapters;
- clocks, packets and receipts; and
- rules for what may appear in the portfolio summary.

Rasa source material must not enter private business context, training data, prompts or artifacts by
default. The portfolio may reveal only an admitted summary such as “one commitment due” unless an
explicit policy permits deeper disclosure.

## 6. Operating migration

Routine operations move in vertical slices:

| Operation | ZEO App destination | Terminal status after promotion |
|---|---|---|
| ask “what needs me?” | Organization Briefing | diagnostic parity only |
| inspect seats and liveness | organization/seat disclosure | raw process inspection only |
| ask Principal for status | governed conversation request | recovery fallback |
| update same-project peers | bounded triad fanout | recovery fallback |
| receive messages | attention inbox | raw transport inspection only |
| accept a handover | handover reconciliation moment | deep discrepancy repair |
| re-seat an actor | rotation progress/recovery moment | provider-session repair |
| review an artifact | native preview and decision moment | artifact generation/debugging |
| answer business exception | deliberate decision surface | not a terminal operation |
| create an objective/intake | conversation plus structured confirmation | schema/debug fallback |
| merge/close routine delivery | Delivery Controller outcome | incident reconciliation only |

Every routine terminal or GitHub interaction during dogfood is classified as:

```text
MISSING_APP_CAPABILITY | INTENTIONALLY_DIAGNOSTIC | ORGANIZATIONAL_MODEL_DEFECT
```

The classification becomes backlog evidence. It does not silently widen the current packet.

## 7. Sequencing change

This amendment changes product priority without pretending dependencies are complete.

### D0 — establish one honest app lineage

- dispose M0/RIM0 and the stacked app ancestry;
- transplant only reviewed app bytes onto current runtime main;
- prove no stale runtime deletion or unrelated feature enters;
- produce one signed, launchable build; and
- keep `FRONTEND_POC` until runtime connectivity is demonstrated.

### D1 — read-only Organization Briefing

- add runtime-owned `portfolio.summary`, `organization.summary`, `seat.presence` and
  `attention.summary` query projections;
- use provider-neutral adapters over existing journal/message/work/delivery evidence;
- expose explicit cutoff, source health and unknown fields;
- connect the SwiftUI conversation shell and menu-bar presence to the local socket; and
- dogfood status queries with no actor wake, message or effect.

D1 may use bounded refresh polling. It must not invent the final Coordination Controller or message
gateway.

### D2 — governed status request

- consume MG-A rather than author raw GitHub comments;
- app asks the exact project Principal for an actionable status receipt;
- queued, transport-accepted, delivered and consumed remain distinct;
- the app holds no GitHub credential and invokes no `gh`; and
- the resulting receipt refreshes the Organization Briefing.

### D3 — bounded standup and triad fanout

- consume the Coordination Controller and brief 55's same-project rule;
- derive exactly Master and Sparring for that project;
- route actionable deltas, or explicit `NO_RELEVANT_DELTA`, through admitted endpoints;
- never interrupt an actor at an unsafe boundary; and
- render one project outcome instead of three raw transcripts.

### D4 — rotation and delivery operations

- render the rotation state machine from briefs 63–65 and successors;
- allow only the legitimate Operator checkpoint when required;
- consume APP-V0 for merge, certification, closure and workspace retirement; and
- keep raw PR/worktree details in diagnostic disclosure.

### D5 — business workflows

Migrate Prof Rod publishing, Media cadence, Rasa commitments and David's quote loop only through
their separately admitted organization adapters and product packets. D1–D4 must not absorb those
domains merely to make the portfolio look full.

## 8. Current paralysis disposition

Do not rotate every seat simultaneously. Existing actors remain ACTIVE unless their journal says
otherwise. The immediate operational recovery sequence is:

1. integrate and adopt the reviewed rotation runbook;
2. show one normalized assessment row per exact active binding;
3. serialize Master rotations while retaining each project's current Sparring;
4. serialize Sparring rotations only after the new Master has resumed;
5. keep unreachable bindings occupied until recovery evidence permits a fenced transition; and
6. expose every HOLD and owner in the read-only briefing instead of making the Operator ask each
   Principal separately.

The app does not solve unsafe rotation by drawing it. D1 makes the state legible; the runtime
lifecycle mechanism makes it safe.

## 9. Runtime and app contract amendments

Brief 66's proposed API gains provider-neutral read models:

```text
portfolio.summary
organization.summary
project.summary
seat.list
seat.presence
work.frontier
attention.summary
handover.status
delivery.summary
source.health
```

Each result carries:

```yaml
snapshot_id: <stable id>
generated_at: <server time>
cutoff: <per-source cursors and timestamps>
organization_id: <explicit identity>
source_health: <fresh | stale | unavailable | divergent>
facts: <typed fields with source references>
unknowns: <typed missing evidence>
attention: <typed consequence and owner>
next_refresh_not_before: <time>
```

The server computes status from admitted facts. SwiftUI chooses layout, disclosure and
accessibility, never truth or authority.

## 10. Must-not requirements

The first dogfood vertical must never:

1. infer vacancy from silence;
2. infer actor availability from a poller or process name;
3. infer accepted work from `reviewDecision`, a green check or a PR merge field alone;
4. show a stale snapshot as live after a source becomes unavailable;
5. merge separate organizations' credentials or confidential content;
6. let Rasa data flow into private-business prompts or storage without policy;
7. allow voice to consume authority or confirm an irreversible effect;
8. make the app hold GitHub, model-provider or organization write credentials;
9. shell out from SwiftUI to `gh`, `git`, `zeo` or arbitrary commands;
10. expose raw model reasoning or tool chatter as organizational conversation;
11. turn a permanent dashboard into a rival ledger;
12. let colour carry the only state meaning;
13. hide unknown, stale, divergent or unreachable sources;
14. interrupt busy actors merely to make the board look fresh; or
15. classify implementation/debugging terminal use as dogfood failure.

## 11. Promotion gate

ZEO App becomes Rod's primary operating surface only after all of these hold:

1. a current-main, signed app build connects to the governed runtime service;
2. the Organization Briefing renders real admitted data, not fixtures;
3. app and CLI normalized projections agree on a fixed evidence corpus;
4. known-bad stale, vacant, unresponsive, moved-head and cross-project cases visibly refuse or
   degrade;
5. deleting the app cache changes no organizational truth;
6. three consecutive working days are completed with the app available for the full working period;
7. at least 80% of routine organizational interactions occur through the app;
8. Rod performs zero manual seat-to-seat copy/paste;
9. Rod performs zero routine GitHub merge/close/review-administration acts;
10. terminal use is limited to code changes, infrastructure repair and discrepancy investigation;
11. every remaining terminal interaction is classified and assigned; and
12. Rod can correctly explain current attention and next action without opening GitHub or a shell.

Measure interaction count, time, copy/paste, GitHub visits, unknowns, stale renders, false attention,
message delivery/consumption latency, terminal fallbacks and comprehension. Do not optimize the
percentage by suppressing necessary work or misclassifying routine acts as diagnostics.

## 12. Acceptance probes

1. An ACTIVE journal binding with no endpoint renders OCCUPIED / AVAILABILITY UNKNOWN, never vacant
   or green.
2. A released binding with an orphaned poller renders RELEASED and raises cleanup attention; the
   poller cannot resurrect it.
3. A quiet actor within its commitment window renders WAITING NORMALLY, not stalled.
4. An expired commitment with no fresh receipt renders UNRESPONSIVE and names the recovery route.
5. A PR whose mutable provider approval refers to a superseded head never renders review accepted.
6. An exact-head envelope and byte-equivalent reviewer transfer render the accurate review state.
7. Loss of one provider after a recorded UPDATE_REQUIRED does not regress to green offline.
8. An organization with no admitted adapter renders NOT ENROLLED or UNKNOWN, not an empty-success
   state.
9. Rasa detail is absent from the portfolio response unless policy explicitly admits the field.
10. Colour-disabled and VoiceOver paths communicate the same state and action.
11. Asking the same status question at a later cutoff creates a new snapshot without rewriting the
    prior one.
12. App restart and cache deletion reconstruct the same briefing from runtime cursors.
13. A source divergence appears as a named discrepancy with evidence disclosure.
14. Voice asks for status without granting any message, wake, decision or effect authority.
15. D2 sends one canonical message through the gateway; the app holds no provider credential.
16. D3 routes only to the exact same-project Master and Sparring responsibilities.
17. A busy peer receives no unsafe injected turn and the briefing states delivery pending.
18. A handover at REMOTE_PRESERVED but not TARGET_INTEGRATED reports both conditions separately.
19. A rotation phase cannot advance because a preceding phase appears visually complete.
20. Three-day telemetry can reproduce the 80% measure from counted interactions and exclusions.

Each refusal probe must first demonstrate a red result on a known-bad fixture. A screenshot of the
correct colour is perceptual evidence only; the underlying transition requires behavioral proof.

## 13. Ownership and cross-project review

- Principal (zero-employee) owns runtime object and dependency sequencing.
- Principal (zeo-app) owns product experience, SwiftUI implementation release and Rod's perceptual
  test protocol.
- Master (zero-employee) implements only separately released runtime packets.
- Master (zeo-app) implements only separately released app packets on reconciled lineage.
- Both project Sparrings review the boundary: one for authority/runtime truth, one for product and
  compatibility.
- Rod supplies taste, comprehension, credential ceremonies and genuine business decisions—not PR
  clicks or message relay.

No single project may redefine the other project's ownership to accelerate D1.

## 14. Rest state

```text
PRODUCT DIRECTION: ADOPTED WITH AMENDMENTS
FIRST LAUNCH PERSONA: ROD
FIRST SURFACE: ORGANIZATION BRIEFING
APP CURRENT STATE: FRONTEND_POC / NOT RUNTIME-CONNECTED / NOT ON MAIN
RUNTIME CURRENT STATE: SOCKET SUBSTRATE / PRODUCT API ABSENT
DOGFOOD PRIMARY-SURFACE CLAIM: NOT YET EARNED
NEXT GOVERNED ACT: CROSS-PROJECT SPARRING REVIEW AND PRINCIPAL DISPOSITION
IMPLEMENTATION: NOT AUTHORIZED BY THIS BRIEF
```

The intended result is decisive: Rod should live in ZEO App before Lucy or David are asked to. The
route remains evidence-first so a convincing card never becomes an ornamental instrument over a
stalled organization.
