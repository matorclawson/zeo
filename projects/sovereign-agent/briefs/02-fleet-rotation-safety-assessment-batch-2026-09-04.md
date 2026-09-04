---
genre: principal-evidence
project: sovereign-agent
scope: "fleet:seat-rotation; batch:master-and-sparring"
created: 2026-09-04
updated: 2026-09-04
status: HELD_PENDING_SCHEMA_REVIEW
authority: "Principal sap1 read-only assessment normalization under effective correction msg_f548c353-b29e-4cc6-8033-a3ba1541a963. This artifact grants no actor contact, handover, provisioning, cleanup, release, claim, cutover, termination, merge, or provider effect."
correlation_id: corr_fleet_rotation_safety_preflight
request_message: msg_f548c353-b29e-4cc6-8033-a3ba1541a963
runbook_head: 190f1fdae0ddf8decff518893d3ea14ecf1f62cc
---

# Fleet rotation safety assessment batch — Sovereign Agent

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:**
`HELD_PENDING_SCHEMA_REVIEW`

## Outcome

The normalized Sovereign Agent project result is **`HOLD_UNSAFE`**. Both
canonical technical seats are present, so no vacancy row is required. Each row
contains all fourteen checks. The result is conjunctive; no score, majority, or
project summary can turn an UNKNOWN or FAIL into PASS.

This batch preserves the useful facts from the earlier multiplied response at
org commit `2804087a8a75d4c0c2217ee02f435fae40a0178d` without adopting its
superseded causation or publication shape. It neither contacts sam3 or sas5 nor
changes any actor, process, poller, worktree, branch, PR, registry row, or
rotation state.

## Canonical batch

```yaml
schema: zeo.rotation-safety-assessment-batch/v1
batch_id: frab_sovereign_agent_20260904T113046Z
organization_id: rodriveracom/org-zeroemployeeorg
project_id: profrodai/sovereign-agent
principal:
  seat_id: sovereign-agent/principal
  binding_id: principal-sovereign-agent-sap1-20260901-codex
  lease_epoch: "legacy claim event at 2026-09-01T11:31:22Z; no machine lease epoch"
request_message_id: msg_f548c353-b29e-4cc6-8033-a3ba1541a963
policy_refs:
  - "projects/zero-employee/briefs/63-principal-fleet-seat-rotation-safety-preflight-and-dogfood-checklist-2026-09-04.md at remote PR #438 head 190f1fdae0ddf8decff518893d3ea14ecf1f62cc"
  - "projects/zero-employee/briefs/64-principal-rotation-control-supersession-race-and-pre-effect-freshness-amendment-2026-09-04.md at remote PR #438 head 190f1fdae0ddf8decff518893d3ea14ecf1f62cc"
  - "projects/zero-employee/briefs/65-principal-fleet-seat-rotation-operating-runbook-2026-09-04.md at remote PR #438 head 190f1fdae0ddf8decff518893d3ea14ecf1f62cc; exact-head review pending at snapshot"
snapshot:
  observed_at: 2026-09-04T11:30:46Z
  registry_cutoff: "issue #182 resolver cutoff 2026-09-04T11:30:23Z"
  message_cutoff: "fleet issue #222 comment 5539722143 at 2026-09-04T11:22:26Z"
  cutoff_verified_by: "GitHub REST issue-comments through gh api --paginate --slurp; all pages consumed; page sizes [100, 53]; 153 records equal 153 unique IDs; IDs monotonic; page boundary 5520122557 < 5523584605; final record is effective correction msg_f548c353-b29e-4cc6-8033-a3ba1541a963"
  page_count: 2
  record_count: 153
  final_record_id: 5539722143
  project_message_projection:
    issue: 377
    page_count: 1
    record_count: 73
    unique_count: 73
    final_record_id: 5539533985
    final_record_time: 2026-09-04T11:05:13Z
  org_head: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
  work_heads:
    - "profrodai/sovereign-agent main d3bacba8b64314c7650ff63a0617ddc8fea86fdf"
    - "rodriveracom/profrod-site main 0feb6f7ec6026fdc14bc5c5158dd8564a7945b1d"
rows:
  - seat_kind: MASTER
    seat_id: sovereign-agent/master
    handle: sam3
    binding_id: master-sovereign-agent-sam3-20260903
    lease_epoch: "legacy claim event at 2026-09-03T17:04:45Z; no machine lease epoch"
    occupancy_state: OCCUPIED
    checks:
      occupancy_exact:
        result: PASS
        evidence: "issue #182 resolver returned one ACTIVE claim at cutoff 2026-09-04T11:30:22Z"
      endpoint_exact:
        result: UNKNOWN
        evidence: "relay has no Sovereign Agent Master endpoint; idle provider session 897c7fac-b47e-4075-8227-fa25baab7ee2 is unbound and cwd/PID/role are inadmissible identity"
      provider_idle_or_safe_boundary:
        result: UNKNOWN
        evidence: "an idle zeo-master process is visible, but its binding and declared safe boundary are unproven"
      irreversible_effect_clear:
        result: UNKNOWN
        evidence: "work PR queues are empty and Wave A is closed, but the unbound session cannot prove absence of an unfiled effect"
      durable_work_complete:
        result: FAIL
        evidence: "org PR #426 remains OPEN and REVIEW_REQUIRED at 0b80b7a29370d9f40e97d5f2b40ccfc2be7abfce; remote preservation is not trunk integration"
      dirty_work_attributed:
        result: FAIL
        evidence: "Sovereign Agent checkout has thirteen untracked files absent from every reachable ref, manifest 181929e9afcf542765368c7c45cc24636e609b21f0abec12358917c0a676acfc; old profrod-site re-pin worktree has fourteen modified paths, manifest 9ad391a09cd0849970a8119cbc97113402c2000354ede04e144bde3f4695611c; ownership is unproven"
      message_inbox_current:
        result: UNKNOWN
        evidence: "fleet stream was fully paginated, but no complete admitted per-recipient scan and cursor receipt exists for sam3"
      peer_continuity_present:
        result: PASS
        evidence: "sas5 is the one ACTIVE Sparring claim and filed recent project evidence at issue #377 comment 5538810363"
      successor_provisioning_proven:
        result: UNKNOWN
        evidence: "no admitted fresh-session launch receipt exists"
      binding_activity_inventory_complete:
        result: UNKNOWN
        evidence: "no complete sam3 binding-and-epoch lease inventory exists"
      cleanup_capability_proven:
        result: UNKNOWN
        evidence: "no receipt proves exact-owned cleanup while preserving foreign resources"
      rotation_token_available:
        result: FAIL
        evidence: "project is QUEUED; no host rotation token was acquired"
      instruction_stream_current:
        result: PASS
        evidence: "two-page exhaustive issue #222 retrieval ended at correction 5539722143, which supersedes msg_0c262b02-7131-4c5e-af3d-cba86d51f124 and is the effective request"
      supersession_fence_supported:
        result: FAIL
        evidence: "brief 65 fence is architecture under pending review; no implemented pre-effect positive control exists"
    result: HOLD_UNSAFE
    refusal_codes:
      - ENDPOINT_UNBOUND
      - SAFE_BOUNDARY_UNPROVEN
      - OPEN_PROJECT_RECORD_PR
      - UNATTRIBUTED_LOCAL_BYTES
      - PER_RECIPIENT_INBOX_UNPROVEN
      - SUCCESSOR_LAUNCH_UNPROVEN
      - ACTIVITY_INVENTORY_INCOMPLETE
      - CLEANUP_OWNERSHIP_UNPROVEN
      - ROTATION_TOKEN_NOT_ACQUIRED
      - SUPERSESSION_FENCE_UNSUPPORTED
    required_next_action: "Admit one binding-and-epoch-specific registration receipt mapping sam3 to an exact provider session, then recompute all fourteen checks from fresh ground"
  - seat_kind: SPARRING
    seat_id: sovereign-agent/sparring
    handle: sas5
    binding_id: sparring-sovereign-agent-sas5-20260903-1703
    lease_epoch: "legacy claim event at 2026-09-03T17:04:57Z; no machine lease epoch"
    occupancy_state: OCCUPIED
    checks:
      occupancy_exact:
        result: PASS
        evidence: "issue #182 resolver returned one ACTIVE claim at cutoff 2026-09-04T11:30:23Z"
      endpoint_exact:
        result: UNKNOWN
        evidence: "relay has no Sovereign Agent Sparring endpoint; idle provider session 44d84d3a-acb8-45df-8b71-e6e36cbca0bd is unbound and cwd/PID/role are inadmissible identity"
      provider_idle_or_safe_boundary:
        result: UNKNOWN
        evidence: "an idle zeo-sparring process is visible, but its binding and declared safe boundary are unproven"
      irreversible_effect_clear:
        result: UNKNOWN
        evidence: "work PR queues are empty and Wave A is closed, but the unbound session cannot prove absence of an unfiled review effect"
      durable_work_complete:
        result: FAIL
        evidence: "org PR #394 remains OPEN and REVIEW_REQUIRED at 1e13bff4d8c170a7ec8362f9c6ba34c24ce086f1; org PR #426 remains OPEN and REVIEW_REQUIRED at 0b80b7a29370d9f40e97d5f2b40ccfc2be7abfce"
      dirty_work_attributed:
        result: FAIL
        evidence: "Sovereign Agent checkout has thirteen untracked files absent from every reachable ref, manifest 181929e9afcf542765368c7c45cc24636e609b21f0abec12358917c0a676acfc; old profrod-site re-pin worktree has fourteen modified paths, manifest 9ad391a09cd0849970a8119cbc97113402c2000354ede04e144bde3f4695611c; ownership is unproven"
      message_inbox_current:
        result: UNKNOWN
        evidence: "fleet stream was fully paginated, but no complete admitted per-recipient scan and cursor receipt exists for sas5"
      peer_continuity_present:
        result: PASS
        evidence: "sam3 is the one ACTIVE Master claim and filed closure evidence at issue #377 comment 5539259402"
      successor_provisioning_proven:
        result: UNKNOWN
        evidence: "no admitted fresh-session launch receipt exists"
      binding_activity_inventory_complete:
        result: FAIL
        evidence: "PID 13376 is positively visible as sas5's 30-second poller, but no activity lease ID, epoch, cleanup authority, or complete absence proof exists"
      cleanup_capability_proven:
        result: UNKNOWN
        evidence: "no receipt proves exact-owned cleanup while preserving foreign resources"
      rotation_token_available:
        result: FAIL
        evidence: "project is QUEUED; no host rotation token was acquired"
      instruction_stream_current:
        result: PASS
        evidence: "two-page exhaustive issue #222 retrieval ended at correction 5539722143, which supersedes msg_0c262b02-7131-4c5e-af3d-cba86d51f124 and is the effective request"
      supersession_fence_supported:
        result: FAIL
        evidence: "brief 65 fence is architecture under pending review; no implemented pre-effect positive control exists"
    result: HOLD_UNSAFE
    refusal_codes:
      - ENDPOINT_UNBOUND
      - SAFE_BOUNDARY_UNPROVEN
      - OPEN_SEAT_MEMORY_PR
      - OPEN_PROJECT_RECORD_PR
      - UNATTRIBUTED_LOCAL_BYTES
      - PER_RECIPIENT_INBOX_UNPROVEN
      - SUCCESSOR_LAUNCH_UNPROVEN
      - UNLEASED_POLLER_PRESENT
      - CLEANUP_OWNERSHIP_UNPROVEN
      - ROTATION_TOKEN_NOT_ACQUIRED
      - SUPERSESSION_FENCE_UNSUPPORTED
    required_next_action: "Admit one binding-and-epoch-specific registration receipt mapping sas5 to an exact provider session, then recompute all fourteen checks from fresh ground"
project_result: HOLD_UNSAFE
derived_by: conjunctive_all_rows
expires_at: 2026-09-04T12:00:46Z
```

## Evidence references and migration lineage

- Effective correction: fleet issue #222 comment `5539722143`, message
  `msg_f548c353-b29e-4cc6-8033-a3ba1541a963`.
- Runbook candidate: org PR #438 head
  `190f1fdae0ddf8decff518893d3ea14ecf1f62cc`; exact-head review was pending
  at this batch snapshot, so this document cannot be treated as an accepted
  schema PASS.
- Prior useful-but-nonadmitted inputs: org commit
  `2804087a8a75d4c0c2217ee02f435fae40a0178d`, files
  `02-rotation-safety-assessment-sam3-2026-09-04.md`,
  `03-rotation-safety-assessment-sas5-2026-09-04.md`,
  `04-rotation-safety-evidence-sam3-2026-09-04.md`, and
  `05-rotation-safety-evidence-sas5-2026-09-04.md`. They remain historical
  evidence and grant no authority.
- Registry source: org issue #182, fully resolved independently for Principal,
  Master, and Sparring at the named cutoffs.
- Project coordination source: org issue #377, fully paginated as one page of
  73 unique records through comment `5539533985`.
- Work-repository PR census: zero open PRs in both
  `profrodai/sovereign-agent` and `rodriveracom/profrod-site` at the snapshot.

## Bounded project cure

First establish admitted exact binding-to-provider-session registrations for
sam3 and sas5 without initiating rotation. Then re-run the batch after brief 65
receives exact-head review. Open record, dirty-byte, activity, cleanup,
successor, token, and supersession-fence failures remain independent holds.

**OPERATOR ACTION: None. Rotation remains held.**

