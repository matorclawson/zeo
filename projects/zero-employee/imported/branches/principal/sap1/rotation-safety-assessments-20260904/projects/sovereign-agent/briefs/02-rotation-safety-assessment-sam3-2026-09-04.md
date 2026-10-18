---
genre: principal-evidence
project: sovereign-agent
scope: "fleet:seat-rotation; binding:master-sovereign-agent-sam3-20260903"
created: 2026-09-04
updated: 2026-09-04
status: HOLD_UNSAFE
authority: "Principal sap1 read-only safety assessment. This artifact grants no actor contact, work freeze, handover preparation, successor provisioning, release, claim, cleanup, termination, merge, or provider effect."
correlation_id: corr_fleet_rotation_safety_preflight
request_message: msg_b3b4f8c1-ce93-40e8-8b19-b320b7ba3519
checklist_head: 5ab9b5e29f5f7745d89d39493c8147e6ec637950
checklist_original_request_head: 4edb7f44736dc606fb8963480d83500287c9082d
---

# Rotation safety assessment — Sovereign Agent Master sam3

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `HOLD_UNSAFE`

## Outcome

Binding `master-sovereign-agent-sam3-20260903` is **not safe to advance from
preflight to handover preparation**. The current occupancy claim is exact, and
the opposite peer is occupied and recently responsive. Those facts do not
identify the Master’s provider session, prove a safe interruption boundary,
preserve all local state, establish a complete activity inventory, prove
successor provisioning, or acquire the fleet rotation token.

No message was sent to sam3 or sas5 and no actor, worktree, process, poller,
branch, PR, or registry state was changed by this assessment.

## Immutable assessment

```yaml
schema: zeo.rotation-safety-assessment/v1
assessment_id: rsa_sovereign_agent_sam3_20260904T105932Z
organization_id: rodriveracom/org-zeroemployeeorg
project_id: profrodai/sovereign-agent
seat_id: sovereign-agent/master
handle: sam3
binding_id: master-sovereign-agent-sam3-20260903
binding_epoch: "legacy claim event at 2026-09-03T17:04:45Z; no machine lease epoch"
provider_session_id: null
occupancy_cutoff: 2026-09-04T10:57:00Z
observed_at: 2026-09-04T10:59:32Z
trigger_ref: msg_b3b4f8c1-ce93-40e8-8b19-b320b7ba3519
latest_relevant_message_record: "org issue #377 comment 5539259402 at 2026-09-04T10:39:14Z"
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
  binding_activity_inventory_complete: UNKNOWN
  cleanup_capability_proven: UNKNOWN
  rotation_token_available: FAIL
result: HOLD_UNSAFE
refusal_codes:
  - ENDPOINT_UNBOUND
  - SAFE_BOUNDARY_UNPROVEN
  - OPEN_PROJECT_RECORD_PR
  - UNATTRIBUTED_LOCAL_BYTES
  - INBOX_COMPLETENESS_UNPROVEN
  - SUPERSESSION_FENCE_UNSUPPORTED
  - SUCCESSOR_LAUNCH_UNPROVEN
  - ACTIVITY_INVENTORY_INCOMPLETE
  - CLEANUP_OWNERSHIP_UNPROVEN
  - ROTATION_TOKEN_NOT_ACQUIRED
expires_at: 2026-09-04T11:29:32Z
```

## Evidence and adversarial findings

### Identity and endpoint

- The issue #182 resolver returned exactly one ACTIVE Master claim at cutoff
  `2026-09-04T10:57:00Z`: handle `sam3`, binding
  `master-sovereign-agent-sam3-20260903`, provider `claude-code`, subject
  `matorclawson/261499607`, authority class `LEGACY_UNLEASED`.
- `zeo relay status --json` returned no active Sovereign Agent Master endpoint.
- `claude agents --json --all` exposed an idle `zeo-master` process in the
  Sovereign Agent cwd: PID `98127`, session
  `897c7fac-b47e-4075-8227-fa25baab7ee2`, name `sovereign-agent-37`.
  Neither the registry claim nor an admitted registration receipt binds that
  provider session to sam3. Cwd, role process name, singleton count, PID and
  apparent idleness are explicitly inadmissible substitutes for that link.

The observation that would falsify `ENDPOINT_UNBOUND` is an admitted,
binding-and-epoch-specific registration receipt naming the exact provider
session. No such receipt was found.

### Interruption, messages, and supersession

- Sovereign Agent issue #377 records Wave A’s last external work effect as
  closed: comment `5539259402` reports the second gate green at profrod-site
  main `0feb6f7ec6026fdc14bc5c5158dd8564a7945b1d`. Git refs independently
  returned that exact current main head. Sovereign Agent main independently
  resolved to `d3bacba8b64314c7650ff63a0617ddc8fea86fdf`.
- Both work repositories had zero open PRs at the observation cutoff.
- Those repository facts do not prove that the unbound provider session is at
  sam3’s safe boundary or that no not-yet-filed effect exists.
- The mailbox instrument is not sufficient to prove a complete current inbox:
  its known boot-window, swallowed-error and `CC:` visibility defects are
  recorded at issue #182 comment `5529280166`. No complete scan and cursor
  receipt was available for this binding.
- Checklist amendment 64 requires an `InstructionEffectFence` immediately
  before a consequential effect. No implementation or positive receipt proves
  that sam3’s session can refuse a superseded instruction at the effect
  boundary. A provider status of `idle` does not prove instruction freshness.

### Durability

- Org PR #426 remains OPEN at exact head
  `0b80b7a29370d9f40e97d5f2b40ccfc2be7abfce`, `REVIEW_REQUIRED`, with both
  gates green. It is the Sovereign Agent stream record for the PR #415 split;
  remote preservation is not trunk integration.
- Org PR #425 is deliberately excluded from sam3’s obligation here: the
  durable record routes that split-off file to zero-employee’s seats.
- The current Sovereign Agent checkout is on merged work branch
  `stream/sa-wave-a-ch07-fix-20260904` at
  `407a4306ab068c0b4795934a2e7e293df29faf06` and contains thirteen untracked
  files across `.book-onboarding/`, `.class-prep/`, `.comms-protocol/`,
  `.master-handover/`, `.unit10/`, `.unit11/`, `.unit12/`, `governance/`, and
  `sovereign.toml`. `git log --all -- <path>` found no reachable commit for any
  of those paths. Their deterministic path-and-content manifest digest is
  `181929e9afcf542765368c7c45cc24636e609b21f0abec12358917c0a676acfc`.
- The shared org checkout also contains an untracked Sovereign Agent SOW, but
  this one is positively preserved: its SHA-256
  `acf856f91d59d4ad43c1c841a5d879a05d4187434bc2c406b83f8896d2a17ff6`
  exactly matches the file at PR #426’s head. It is not counted as lost work.
- The older profrod-site re-pin worktree
  `/Users/rodbot/code/profrodai/worktrees/profrod-site-repin-ch02` contains
  fourteen modified generated paths. Their deterministic manifest digest is
  `9ad391a09cd0849970a8119cbc97113402c2000354ede04e144bde3f4695611c`.
  A clean successor re-pin worktree exists, but no binding-specific ownership
  or quarantine receipt authorizes cleanup of the older dirty tree.

The untracked Sovereign Agent bytes have neither reachable preservation nor
positive ownership. That is a direct durability failure, not merely an absent
confidence signal.

### Continuity, activity, successor, and token

- The issue #182 resolver returned one ACTIVE Sparring claim: sas5, binding
  `sparring-sovereign-agent-sas5-20260903-1703`. sas5 filed project review
  evidence as recently as issue #377 comment `5538810363`; continuity is
  therefore present at the read-only cutoff.
- Process PID `13376` is an active 30-second sas5 seat poller. It is directly
  named for sas5, but no complete binding-owned activity lease inventory was
  found for sam3, so activity completeness remains UNKNOWN.
- No admitted receipt proves exact fresh-session successor launch or exact
  binding-owned cleanup while preserving foreign resources.
- No host-wide rotation token was acquired. The binding remains QUEUED and no
  rotation authority exists.

## Required next action

First bounded cure: admit a registration receipt mapping
`master-sovereign-agent-sam3-20260903` and its current epoch to one exact
provider session. Do not contact sam3 through this assessment. After that
mechanism exists, recompute the entire assessment from fresh ground; the dirty
and unintegrated durability findings remain independent holds.

**OPERATOR ACTION: None.** No credential or provider checkpoint is requested.

