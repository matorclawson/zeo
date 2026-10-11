---
sow: zeo-rt
rev: a
n: 169
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-168-runtime-binary-identifiers-and-shared-signing-plan.md
requested_by: "operator directive 2026-10-11: improve heartbeat and revive the live org chart; Architect ans_096c1d1ae65d7919 and ans_c3711864be12d261 supply the written requirements and defaults."
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: false
restaufwand: 4
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Publish this design and return its immutable record_ref to the Architect; obtain Messenger's bounded cross-seat metadata contract."
  - "Extend org-tools registry with a typed, read-only chart and bounded owner-configured local metadata observations; qualify one exact source head."
  - "Add the ENG-UK observer contract, then persist and test the offline escalation decisions before preparing an Operator installation packet."
done_when: "Through the admitted shared host wrapper, make verify plus focused liveness tests -> PASS at the final exact source head; metadata-only two-host chart and durable decision fixtures satisfy every must-NOT; installation remains separately recorded."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-navigation-descriptor-20261010
last_host: matormini
last_head_sow_repo: 471e03e89eada7bd824c0a49f709d7a912a8170d
last_head_work_repo: 62e01efd5037ad76b0952965d03b1d1f843d0f5e
ledger:
  - claim: Existing registry and watchdog preserve the original org-chart implementation but do not supply the requested live observer
    state: FINDING
    commit: zero-employee@62e01efd5037ad76b0952965d03b1d1f843d0f5e
    check: "Source review of internal/orgseatregistry/presence.go and command.go, internal/orgwatchdog/watchdog.go and command.go, and docs/migration/org-seat-registry-watchdog-go-parity-20260912-v1.md: eight clocks survive; orgchart consumes claim-journal data; live registry render lacks fixture clocks; watchdog sweep/plist are dry-run only. This is a source finding, not a live gate or installation claim."
  - claim: Existing recovery separates responsive observation from canonical progress and fences detection by the current supervisor
    state: FINDING
    commit: zero-employee@62e01efd5037ad76b0952965d03b1d1f843d0f5e
    check: "Source review of internal/standingrecovery/detection.go, canonical.go and internal/service/standing_recovery.go: Heartbeat does not advance material progress; committed canonical checkpoints do; Detect records suspicion using the current supervisor token. No new observer or escalation was executed."
---

# ZEO-RT-SOW-169: observed liveness and the live org chart

**Created:** 2026-10-11. **Status:** DESIGN, before implementation.

The Operator wants to see which actors are working, waiting or unobserved, without mistaking unread mail for productive work. The Architect supplied the ordered requirements through ans_096c1d1ae65d7919 and the exact defaults through ans_c3711864be12d261, backed by its local written requirements v1. This SOW records the implementation plan before building. RT owns observation, lifecycle fencing and the projection; Messenger owns mail delivery, wake routes, cross-seat mail metadata and its unread escalation API. Neither seat gains authority to resume an actor from a STALE label.

## Existing work recovered

The original charter is watchdog-t0-orgchart-stage-a-SOW-01-consolidated-charter-lease-and-fifty-probe-ledger.md (created 2026-09-01), with its later SOW02-05 in that stream. The surviving roles/ORG-CHART.md describes the August31 replacement of conflicting hand-maintained tables with claim-journal-derived views. It was reviewed September12. That journal records occupancy claims, not live execution. It is historical evidence; this work does not restore GitHub as the inter-seat communication channel.

Commit 195f97e4e740401a3829141c7b4918626b69d7f9 preserved the Go registry/watchdog migration. The current source retains the registry's eight clocks: runtime heartbeat, accountable contact, material progress, occupancy change, inbox read, durable act, next update due and projection cutoff. Its presence reducer distinguishes uncertainty from vacancy. The current orgchart renderer does not consume live clocks; the live render path fills evidence only for fixture input. The watchdog is explicitly a fixture model: dry-run sweep/plist, no native observer, no installed scheduler, and no live actor control. Its migration report records that receipt-SLA expiry and the pending-probe fresh-busy guard were not completed. Historical prose suggesting otherwise is not behavioural proof.

The recovery store already separates receiver-clock heartbeat from material progress, records suspicion without granting a restart, and fences operations by the current supervisor/execution incarnation. Canonical checkpoint progress advances only after a validated committed effect. These primitives remain the implementation starting point. SOW159 and SOW160 are design predecessors, not installed attention ladders.

Source62e01efd and mergedmain0d402d723854ff19e87a30fe6d58c6a5d41511b4 have the same tree9318b5363af7e02ca73004aaac673de026673071. Existing qualification belongs to62e; this finding is source review, not a fresh merge-head gate. Records471e and SOW168 are included in main9554e7766f7712a4c69a3d10b9e7c3232d521837 through the merged super PR832/constituent809. No original receipt is rewritten.

The Architect reports an old live daemon without recovery-proposals, registration timestamps masquerading as heartbeats, and absent ENG-UK wake coverage. Those are attributed owner reports from its recon, not independently reverified current RT observations. The chart must not turn those reports into current WORKING rows.

## Operator-facing output

Extend the existing org-tools registry CLI, retaining its historical commands. Generate JSON and Markdown from one immutable snapshot, refreshed every300seconds after installation, targeting /Users/Shared/ZEO-ORGCHART.md and /Users/Shared/ZEO-ORGCHART.json. Both outputs carry the same snapshot ID, observation cutoff, policy version and explicit navigation-only qualification. Readers detect a mismatched pair; a partial write never qualifies a mixed generation as current. Refused input leaves the prior snapshot with its original timestamp, so an old chart cannot look freshly observed merely because it was rewritten.

| Column | Meaning and evidence |
| --- | --- |
| Seat | Bound seat identifier; registration is not an execution lease |
| Host / user / cwd | Owner-declared non-secret location, bound to the observed session; unknown values stay UNKNOWN |
| Runtime / thread | Codex or Claude and the bound session/thread identifier, never inferred from the provider account |
| State / since | WORKING, IDLE, WAITING-ON-MAIL, STALE, UNREACHABLE or UNKNOWN with its evidence time |
| Focus / until | Separate modifier with the effective capped end; does not hide the row |
| Last activity | Observed transcript mtime or sanitised turn-event timestamp; activity is not proof of useful output |
| Last material progress | Validated canonical checkpoint or separately identified durable work receipt; absent is UNKNOWN |
| SOW / task | Bounded documentary assignment from the SOW board or declared task; a declaration cannot make a row WORKING |
| Unread p0 / p1 / oldest | Bounded authorised Messenger summary at its own cutoff, measured from delivery; absent coverage is UNKNOWN, not zero |
| Wake route | YES / NO / UNKNOWN, plus route coverage/last observed outcome; a configured route alone is not proof a wake succeeded |
| Observation | Freshness, host/source coverage and uncertainty; a failure is visible without revealing private content |

Escape Markdown fields and reject unexpected fields/control characters. Only explicitly permitted public metadata reaches the shared view; raw transcript names, content, tokens, arguments, environment values, private SOW bodies and provider payloads do not. Exact cwd/thread fields require owner-designated safe values, not a recursive search of private homes.

## Evidence and access per host

| Host | Observer identity and source | Current boundary |
| --- | --- | --- |
| matormini | RT runs as rodbot UID501. A bounded owner-configured local observer stats exact admitted regular transcript/rollout paths and reads only separately sanitised event metadata exports. Runtime committed checkpoints and Messenger acknowledgement times remain distinct sources. | No arbitrary transcript parsing, content reads or home scan. A transcript mtime establishes activity, not whether a turn is running. Without an authenticated event-state export the turn state is UNKNOWN. |
| ENG-UK-0006 | Proposed observer runs as the actual actor owner, rodbot UID503 where that ownership is confirmed, emitting the same bounded metadata schema. RT's existing verification venue is zeobuild UID504; it does not acquire rodbot's private-file rights. DuckTyper, Pomar and Pomar-CC locations are owner reports pending exact session bindings. | First use owner-supplied sanitised snapshots via the existing authenticated host transport. Installing an observer or changing access is an Operator step. RT does not sudo into another user's home, mount a private transcript store, or assume tailnet node identity proves seat identity. Until that export exists, ENG-UK rows say UNKNOWN/UNREACHABLE with the precise missing source. |

A timestamp-only stat never opens transcript contents. A task_complete/turn event must arrive through a producer that exports only its allowed type, time and current incarnation; RT must not scan raw JSONL payloads to obtain it. An event timestamp supplied by the seat itself is untrusted until bound to an admitted observer. Sender clocks are not compared across machines for ordering: use receiver cutoff, per-observer strictly increasing sequence and incarnation, report sequence gaps and clock uncertainty. Old-host observations cannot overwrite a reseated current incarnation. Missing coverage does not become a dead actor or a vacated lease.

An acknowledgement establishes accountable contact only. Transcript writes and turns establish operational activity only. Repeated FYI replies cannot certify material progress. The Architect's no-write/no-turn WORKING timer is explicitly an inactivity timer; the chart also displays the stronger material-progress clock so those concepts cannot be conflated.

## One policy file: exact Architect defaults

These are the Architect's supplied defaults, changeable by the Operator; they are configuration, not compiled constants or an installation grant.

| Condition | One nudge | One STALE alert |
| --- | --- | --- |
| Unread p0 | 5min after delivery | 15min after delivery |
| Unread p1 | 30min after delivery | 60min after delivery |
| p2 | Never | Never |
| WORKING with no transcript write or turn activity | 20min since last observed activity | 45min since last observed activity |

Chart refresh is5min. WORKING requires an observed running turn and evidence newer than5min. IDLE requires an observed completed turn and no uncovered/overdue p0/p1 ask. WAITING-ON-MAIL is an observed idle seat with unread asks past bound1. STALE needs a positively observed bound2 violation; UNKNOWN never becomes active. Transport failure or no usable observation mechanism is UNREACHABLE, while incomplete evidence under an available mechanism is UNKNOWN. An old running-turn observation ages to UNKNOWN while the separately armed inactivity clock may later produce STALE; it is not displayed as WORKING for45minutes.

Focus holds p1 only within a declared, session-bound block, capped at90minutes from its original start. p0 always breaks through; p2 never escalates. At the effective focus end, original delivery-based p1 deadlines apply; expired focus does not reset delivery time, renew itself or create a perpetual exemption. If both bounds have elapsed, the offline decision records the overdue stages explicitly; live effects must still be fenced and deduplicated. Completed tasks, withdrawn/resolved asks and a changed session are rechecked immediately before any effect. A new ask may arm a new occurrence; rewriting an old declaration or repeated sweeps does not re-arm it.

Deduplication binds seat, current incarnation, ask identity/revision, policy revision and stage. Persist one nudge and one STALE observation across sweeps and store reopening. Preserve original delivery/first-observation times. Reserved or uncertain delivery is reconciled as the original attempt, never reset to unattempted; this is not a general retry mechanism for provider operations. Any wake-route absence is reported as a delivery coverage problem, not a provider failure or licence to resume it.

## Messenger dependency and ownership

The Architect reports zmsgd70310fb7, clienta121106a and attention/v1 (v10), with wake routes in deploy/codex-seats.json in Messenger's PR31 lane. These abbreviated owner-reported pins are leads, not complete verified artifact bindings. RT has already asked Messenger in msg-zeo-rt-rt-live-seat-observation-inputs-20261011-v1 for the current exact specification and bounded authorised cross-seat summary: seat/session binding, counts, oldest delivery, ask IDs/revisions, focus, wake coverage/outcome, cutoff/sequence and unavailable states, without bodies.

Current zmsg export is caller-owned mail only. RT will not impersonate seats to assemble the chart, read Messenger storage directly, copy message bodies, or implement a second mailbox/wake router. Until Messenger publishes that contract, offline typed fixtures and unavailable summary fields are permitted, but no org-wide live unread count or alert is claimed. Messenger SOW20 revE is a design input about network observation coverage; it is not proof the required exporter is deployed.

## Installation and proof boundary

Order is the Architect's: this SOW, a read-only matormini chart, ENG-UK observation, then a tested persistent ladder behind an Operator install. One source PR at a time; own records continue add-only through the existing integration lane. No observer, five-minute service, output in /Users/Shared, daemon change, nudge or STALE message was installed by this design.

The current actual entry point is zeo daemon run with --recovery-proposals ABSOLUTE_PRIVATE_FILE and --recovery-proposals-sha256 FULL_SHA256, not bare daemon --recovery-proposals. These flags are refused for daemon install/start/stop/status and load reviewed proposals; they do not admit them. Enabling them on an existing daemon without preserving its other admitted settings would be unsafe. The eventual Operator command must be the checksum-pinned attended installation/run packet for the qualified new artifact, exact existing runtime root, complete retained arguments, separately adopted liveness policy, observer identities and rollback. Those bindings do not exist yet, so no executable-looking guessed command is given as ready to run. RT prepares the concrete command after exact-head qualification and review; the Operator installs it.

## Tests and remaining work

Each must-NOT has a falsifiable control: STALE yields zero restart/resume actions; transcript observation opens zero transcript content descriptors; injected secret/unknown fields never enter output; task self-report, registration time, stale observation and missing turn state never produce WORKING; both formats explicitly state navigation is not authority. Additional controls cover both threshold boundaries, delivery versus creation, p0 during focus, focus expiry without resetting age, p2 without alerts, one-stage dedupe and reopen timestamp retention, ask withdrawal/revision and predecessor fencing, unreachable sources, per-host sequence/clock gaps and identical host-independent reducer results. No provider nudge is enabled before bound/dedupe/fence tests pass.

First build the bounded typed projection in the existing registry package and retain the historical commands. Then connect only admitted metadata sources; a lack of observer/export is visible, not fabricated. Use existing standingrecovery state/fences for the future ladder and existing service scheduling rather than a new supervisor. Heavy verification remains behind the verified shared host wrapper, with focused, full and signed exact-head receipts recorded separately from source review. The previous receipts remain historical. No runtime admission, protected operation or install is implied by source merge.

Resume with the two Architect messages, this SOW and Messenger's pending contract answer. Release signing remains a separate carry-forward from SOW168 and Core's shared release component; it does not displace the current liveness task. All decisions and requests in this batch are filed in the SOW chain: yes.
