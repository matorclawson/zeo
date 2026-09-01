---
genre: principal-disposition
project: zero-employee
scope: program:actor-liveness-watchdog; gap:G-D; orgchart presence projection
document_id: "28"
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
priority: P0
authority: "Principal exact incorporation of Sparring G-D into the already-declared Watchdog T0 packet."
incorporates: "msg_8e0d3b57-4a92-4c16-b7e3-1f68a2d5c904"
amends: "26-principal-orgchart-presence-and-watchdog-t0-amendment-2026-09-01.md sections 4 through 7 and 10"
correlation_id: corr_actor_liveness_watchdog
org_base: b7abadb5e237707a64bd776a427ba01b54874d68
predecessor_commit: 18ae6fb9e2ebbf4f1866788424bf49a98c3602c1
---

# Principal incorporation — G-D presence projection

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** `ACTIVE`

## 0. Disposition

Sparring gap G-D is accepted and folded into Watchdog T0. It is not a new system. It is one
deterministic view over the already-separated occupancy, heartbeat, StatusReceipt, inbox
cursor and durable-progress evidence.

File 26 already adopted the load-bearing rule: silence is never vacancy. This incorporation
adds G-D's compact public vocabulary, `last_inbox_read`, the explicit released-awaiting-
successor transition, generated-view contract and Console R0 compatibility flag.

## 1. Public summary state and underlying axes

The human presence board exposes five normal summary states:

```text
VACANT
OCCUPIED-ACTIVE
OCCUPIED-QUIET
OCCUPIED-UNRESPONSIVE
RELEASED-AWAITING-SUCCESSOR
```

These are deterministic presentation over file 26's independent occupancy, availability and
binding-health axes:

| Public state | Required underlying facts |
|---|---|
| `VACANT` | Defined seat; no current occupancy and no explicit release awaiting successor in the retained window. |
| `OCCUPIED-ACTIVE` | One current occupant; recent durable act or valid WORKING/READY_TO_DELIVER receipt; no overdue response. |
| `OCCUPIED-QUIET` | One current occupant; inside SLA or valid AVAILABLE/WAITING/BLOCKED/NO_MATERIAL_CHANGE state; quiet is healthy. |
| `OCCUPIED-UNRESPONSIVE` | One current occupant; R-HB5 recorded response failure. Occupancy remains in force. |
| `RELEASED-AWAITING-SUCCESSOR` | Latest controlled occupancy transition is ENDED/RELEASED and no successor claim follows it. |

`AMBIGUOUS` and `UNKNOWN` remain fail-closed projection outcomes outside the five normal
lifecycle summaries. They cannot be omitted merely to make a five-state UI exhaustive:

- `AMBIGUOUS` preserves multiple claimants on one exclusive seat and exits refusal;
- `UNKNOWN` preserves provider/authentication/insufficient-evidence uncertainty.

Neither state grants, vacates or selects an occupant.

An authoritative lease expiry may produce vacancy only when the accepted lease/journal
transition says it expired. T0 has no authoritative lease and therefore cannot manufacture
vacancy from elapsed time. An expired lease with unmerged work remains an escalation and
recovery record; it never becomes silent overwrite permission.

## 2. Activity and inbox fields

The compact board includes:

```text
last_durable_act_at
last_inbox_read_at
next_update_due_at
```

`last_durable_act_at` is the server-recorded time of the latest qualifying durable filing,
push/checkpoint or accepted StatusReceipt. It is the only fact the compact label may call
“last active.” A process heartbeat is not a durable act.

The details and JSON continue to expose the non-collapsible clocks from file 26:

```text
last_runtime_heartbeat_at
last_accountable_contact_at
last_material_progress_at
last_occupancy_change_at
last_inbox_read_at
last_durable_act_at
next_update_due_at
projection_cutoff
```

`last_inbox_read_at` comes from the poller's durable cursor. The cursor advances only after a
complete successful provider scan. Authentication/provider failure preserves the old cursor
and adds a finding; it cannot claim the inbox was read.

`next_update_due_at` comes from the accepted current StatusReceipt commitment. A missing or
malformed due time does not get guessed from prose.

## 3. Generated view contract

The deterministic modelless sweep writes disposable fixed-name views:

```text
.zeo/orgchart-presence.md
.zeo/orgchart-presence.json
```

Both derive from one typed result and the same cutoff/digest. Regeneration is silent health,
not a ping. Generated views are navigation, never evidence. They are not committed and cannot
be cited as authority; each row provides the journal/receipt references that are the ground.

The SESSION LIVENESS boot section links one canonical command that renders or reads these
views. Reading the presence view replaces asking the Operator whether anyone occupies a seat.
The command must still refuse ambiguity and provider failure with the Stage A exit contract.

## 4. Transition rules

Required state changes include:

```text
OCCUPIED-QUIET --R-HB5 failure--> OCCUPIED-UNRESPONSIVE
OCCUPIED-UNRESPONSIVE --late old-epoch receipt--> OCCUPIED-UNRESPONSIVE
OCCUPIED-* --accepted ENDED/RELEASED--> RELEASED-AWAITING-SUCCESSOR
RELEASED-AWAITING-SUCCESSOR --successor claim--> OCCUPIED-QUIET or OCCUPIED-ACTIVE
```

The successor transition requires no hand edit to the view. It does require a controlled
claim event and, under Stage B, accepted binding/lease authority. T0 renders legacy evidence
as `LEGACY_UNLEASED` and grants nothing.

## 5. Console compatibility flag

Console v0 capability 1 is Presence. R0 must carry one canonical `SeatPresence` projection
object derived from the same semantic fields rather than inventing a second availability or
vacancy model.

This is a compatibility requirement for the future R0 SOW, not authorization to add Console
implementation to T0. Runtime remains semantic owner; Console is a mandatory consumer. The
protocol object must preserve:

- the five public summary states plus `AMBIGUOUS` and `UNKNOWN` refusal outcomes;
- all detailed clocks and evidence references;
- cutoff, source digest and authority class;
- the rule that projection grants nothing;
- stale/unresponsive never implies vacant.

## 6. Acceptance additions

File 26 probes 36–47 remain binding. G-D explicitly sharpens probe 38 and adds:

48. An ENDED/RELEASED event with no successor renders
    `RELEASED-AWAITING-SUCCESSOR`; a later valid successor claim changes the generated view
    without a hand edit and preserves the predecessor history.
49. Successful inbox scan advances `last_inbox_read_at`; provider/auth failure does not
    advance it and cannot render healthy freshness.
50. Markdown, JSON and future R0 fixture derive identical public state and clocks from one
    typed input; changing any renderer independently fails compatibility evidence.

Probe 38 is the G-D P-a gate: a live claim plus recorded R-HB5 failure renders
`OCCUPIED-UNRESPONSIVE`, never `VACANT` and never `OCCUPIED-ACTIVE`.

Master's consolidated SOW therefore carries probes 1–50. Sparring's probes 3, 18 and 19 plus
G-D P-a/P-b are the minimum review floor, not a scope reduction.

## 7. Non-effects

This incorporation does not:

- replace the detailed three-clock model with one timestamp;
- infer vacancy from silence, staleness or unresponsiveness;
- make a generated board authoritative;
- authorize lease expiry or automatic takeover in T0;
- emit a transport event for every healthy sweep;
- add Console implementation to T0; or
- change the executing owner or sequencing declared in files 25 and 26.

G-D is incorporated. The next act remains Master's consolidated SOW and concrete org-only
lease, followed by Sparring preflight and Principal release.
