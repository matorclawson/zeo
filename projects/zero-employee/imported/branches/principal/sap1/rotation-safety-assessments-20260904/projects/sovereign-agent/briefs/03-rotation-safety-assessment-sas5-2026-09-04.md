---
genre: principal-evidence
project: sovereign-agent
scope: "fleet:seat-rotation; binding:sparring-sovereign-agent-sas5-20260903-1703"
created: 2026-09-04
updated: 2026-09-04
status: HOLD_UNSAFE
authority: "Principal sap1 read-only safety assessment. This artifact grants no actor contact, work freeze, handover preparation, successor provisioning, release, claim, cleanup, termination, merge, or provider effect."
correlation_id: corr_fleet_rotation_safety_preflight
request_message: msg_b3b4f8c1-ce93-40e8-8b19-b320b7ba3519
checklist_head: 5ab9b5e29f5f7745d89d39493c8147e6ec637950
checklist_original_request_head: 4edb7f44736dc606fb8963480d83500287c9082d
---

# Rotation safety assessment — Sovereign Agent Sparring sas5

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `HOLD_UNSAFE`

## Outcome

Binding `sparring-sovereign-agent-sas5-20260903-1703` is **not safe to advance
from preflight to handover preparation**. The current occupancy claim is exact,
the opposite peer is occupied and recently responsive, and a sas5 poller is
visible. Those observations do not bind sas5 to an admitted provider session,
prove a safe interruption boundary, resolve the open seat-memory record,
preserve and attribute all local state, prove the complete activity inventory,
prove successor provisioning, or acquire the fleet rotation token.

No message was sent to sam3 or sas5 and no actor, worktree, process, poller,
branch, PR, or registry state was changed by this assessment.

## Immutable assessment

```yaml
schema: zeo.rotation-safety-assessment/v1
assessment_id: rsa_sovereign_agent_sas5_20260904T105932Z
organization_id: rodriveracom/org-zeroemployeeorg
project_id: profrodai/sovereign-agent
seat_id: sovereign-agent/sparring
handle: sas5
binding_id: sparring-sovereign-agent-sas5-20260903-1703
binding_epoch: "legacy claim event at 2026-09-03T17:04:57Z; no machine lease epoch"
provider_session_id: null
occupancy_cutoff: 2026-09-04T10:57:00Z
observed_at: 2026-09-04T10:59:32Z
trigger_ref: msg_b3b4f8c1-ce93-40e8-8b19-b320b7ba3519
latest_relevant_message_record: "org issue #377 comment 5538810363 at 2026-09-04T09:57:21Z"
message_stream_cutoff: "GitHub server Date 2026-09-04T10:59:32Z"
checks:
  occupancy_exact: PASS
  endpoint_exact: UNKNOWN
  provider_idle_or_safe_boundary: UNKNOWN
  irreversible_effect_clear: UNKNOWN
  durable_work_complete: FAIL
  dirty_work_attributed: FAIL
  message_inbox_current: UNKNOWN
  instruction_stream_current: UNKNOWN
  supersession_fence_supported: FAIL
  peer_continuity_present: PASS
  successor_provisioning_proven: UNKNOWN
  binding_activity_inventory_complete: FAIL
  cleanup_capability_proven: UNKNOWN
  rotation_token_available: FAIL
result: HOLD_UNSAFE
refusal_codes:
  - ENDPOINT_UNBOUND
  - SAFE_BOUNDARY_UNPROVEN
  - OPEN_SEAT_MEMORY_PR
  - UNATTRIBUTED_LOCAL_BYTES
  - INBOX_COMPLETENESS_UNPROVEN
  - SUPERSESSION_FENCE_UNSUPPORTED
  - SUCCESSOR_LAUNCH_UNPROVEN
  - UNLEASED_POLLER_PRESENT
  - CLEANUP_OWNERSHIP_UNPROVEN
  - ROTATION_TOKEN_NOT_ACQUIRED
expires_at: 2026-09-04T11:29:32Z
```

## Evidence and adversarial findings

### Identity and endpoint

- The issue #182 resolver returned exactly one ACTIVE Sparring claim at cutoff
  `2026-09-04T10:57:00Z`: handle `sas5`, binding
  `sparring-sovereign-agent-sas5-20260903-1703`, provider `claude-code`,
  subject `profrod-ai/210677307`, authority class `LEGACY_UNLEASED`.
- `zeo relay status --json` returned no active Sovereign Agent Sparring
  endpoint. Its only active row was stale `sparring-ducktyper-1`, without a
  runtime address and last heartbeat `2026-08-24T11:44:50.405905Z`.
- `claude agents --json --all` exposed an idle `zeo-sparring` process in the
  Sovereign Agent cwd: PID `96330`, session
  `44d84d3a-acb8-45df-8b71-e6e36cbca0bd`, name `sovereign-agent-02`.
  Neither the registry claim nor an admitted registration receipt binds that
  provider session to sas5. Cwd, role process name, singleton count, PID and
  apparent idleness are explicitly inadmissible substitutes for that link.

The observation that would falsify `ENDPOINT_UNBOUND` is an admitted,
binding-and-epoch-specific registration receipt naming the exact provider
session. No such receipt was found.

### Interruption, messages, and supersession

- Both work repositories had zero open PRs at the observation cutoff, and
  Wave A’s final merge ritual is durably closed at Sovereign Agent main
  `d3bacba8b64314c7650ff63a0617ddc8fea86fdf` and profrod-site main
  `0feb6f7ec6026fdc14bc5c5158dd8564a7945b1d`.
- Those repository facts do not prove that the unbound provider session is at
  sas5’s safe boundary or that no not-yet-filed review effect exists.
- The mailbox instrument is not sufficient to prove a complete current inbox:
  its known boot-window, swallowed-error and `CC:` visibility defects are
  recorded at issue #182 comment `5529280166`. No complete scan and cursor
  receipt was available for this binding.
- Checklist amendment 64 requires an `InstructionEffectFence` immediately
  before a consequential effect. No implementation or positive receipt proves
  that sas5’s session can refuse a superseded instruction at the effect
  boundary. A provider status of `idle` does not prove instruction freshness.

### Durability

- Org PR #394 remains OPEN at exact head
  `1e13bff4d8c170a7ec8362f9c6ba34c24ce086f1`, `REVIEW_REQUIRED`, with both
  gates green. It is sas4’s Sovereign Agent seat-memory artifact. The current
  Sparring inherited that record, but remote preservation is not accepted
  integration or a current sas5 handover.
- Org PR #426 remains OPEN at exact head
  `0b80b7a29370d9f40e97d5f2b40ccfc2be7abfce`, `REVIEW_REQUIRED`, with both
  gates green. It is a project stream record, not silently assigned to sas5,
  but it is part of the project durability census a handover must carry.
- The current Sovereign Agent checkout is on branch
  `stream/sa-wave-a-ch07-fix-20260904` at
  `407a4306ab068c0b4795934a2e7e293df29faf06` and contains thirteen untracked
  files with no reachable commit across all refs. Their deterministic
  path-and-content manifest digest is
  `181929e9afcf542765368c7c45cc24636e609b21f0abec12358917c0a676acfc`.
  No evidence attributes them to sas5 or authorizes cleanup.
- The older profrod-site re-pin worktree
  `/Users/rodbot/code/profrodai/worktrees/profrod-site-repin-ch02` contains
  fourteen modified generated paths. Their deterministic manifest digest is
  `9ad391a09cd0849970a8119cbc97113402c2000354ede04e144bde3f4695611c`.
  No binding-specific ownership or quarantine receipt authorizes cleanup.

Unknown ownership is a direct cutover blocker. The assessment neither assigns
these bytes to sas5 nor treats their age as permission to delete them.

### Continuity, activity, successor, and token

- The issue #182 resolver returned one ACTIVE Master claim: sam3, binding
  `master-sovereign-agent-sam3-20260903`. sam3 filed closure evidence as
  recently as issue #377 comment `5539259402`; continuity is present at the
  read-only cutoff.
- PID `13376` runs
  `bash tools/seat-poll/seat-poll.sh --seat Sparring (sovereign-agent) --handle sas5 --interval 30`
  and has been alive since `2026-09-03T18:05:07` local process time. This is a
  positive sas5 activity observation, not a complete activity lease inventory.
  No lease ID, epoch, cleanup authority, or proof of absence for schedules,
  routes, sockets and other provider tasks was found.
- No admitted receipt proves exact fresh-session successor launch or exact
  binding-owned cleanup while preserving foreign resources.
- No host-wide rotation token was acquired. The binding remains QUEUED and no
  rotation authority exists.

## Required next action

First bounded cure: admit a registration receipt mapping
`sparring-sovereign-agent-sas5-20260903-1703` and its current epoch to one exact
provider session. Do not contact sas5 through this assessment. After that
mechanism exists, recompute the entire assessment from fresh ground; the open
record, dirty-state, activity-lease and supersession-fence findings remain
independent holds.

**OPERATOR ACTION: None.** No credential or provider checkpoint is requested.

