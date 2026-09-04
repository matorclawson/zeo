---
genre: principal-recon-amendment
project: zero-employee
scope: "fleet:seat-rotation; messaging:supersession-order; lifecycle:pre-effect-freshness; incident:zem7-handover-after-hold"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte incident disposition under Operator direction. This amendment holds the stale-request artifact and adds review criteria only; it grants no merge, handover acceptance, successor provisioning, release, claim, cleanup, or rotation authority."
correlation_id: corr_rotation_zero_employee_zem7_20260904
amends: projects/zero-employee/briefs/63-principal-fleet-seat-rotation-safety-preflight-and-dogfood-checklist-2026-09-04.md
request_message: msg_76398dbb-3bc3-41d7-b40f-e7d4d5726f3c
hold_correction: msg_aac6f114-8830-4813-a186-b8c8c4ea79ba
master_evidence: msg_9c4e7a15-2f38-4b06-8d91-3a5e7c0f6b48
stale_request_artifact_head: 373ceb1aedc8b6d8b0a92bea3f14fec2bc51fa14
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
related_programs: [ROT0, T0-R0, MG-A, MG-B, Unit-2D-III, Unit-4, Unit-5]
---

# Principal amendment — rotation control requires supersession freshness at every effect boundary

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The zem7 dogfood produced a valuable controlled failure:

1. the Principal filed a valid rotation request;
2. the Operator required safety preflight first;
3. the Principal filed a canonical correction superseding the request;
4. the Master nevertheless committed and published the requested SeatHandover after the correction
   was already durable; and
5. the Master then reported that the original request was the last coordination message and that no
   unread admitted message existed between request and filing.

The bounded request prevented release, successor allocation, termination and cleanup, so no
occupancy or external effect escaped. But the coordination path did not enforce instruction
freshness. Fetching and authenticating one message proves only that the message existed and was
well-formed. It does not prove that it remains effective.

PR #436 at head `373ceb1aedc8b6d8b0a92bea3f14fec2bc51fa14` is classified
`REMOTE_PRESERVED / HELD_STALE_REQUEST_EVIDENCE`. It is not an accepted `HANDOVER_READY`, cannot
seed a BootCapsule, and must not merge as a live handover without a later Principal disposition and
exact-head review. Its observations may be re-used only after fresh verification in a future safe
rotation. The artifact is preserved because it is the evidence that exposed the defect.

## 1. Exact timeline

GitHub server and Git commit times establish the order:

| Event | Durable time |
| --- | --- |
| Original request comment `5539117394` | 2026-09-04T10:25:38Z |
| Superseding correction comment `5539169691` | 2026-09-04T10:30:16Z |
| Master handover commit | 2026-09-04T10:32:08Z |
| PR #436 created | 2026-09-04T10:33:07Z |
| Master HANDOVER_READY evidence comment `5539211626` | 2026-09-04T10:34:30Z |

The correction preceded every durable handover act after the initial request. The handover's section
1 nevertheless says the request was the last comment and “no unread admitted message exists.” That
claim is false at server ground. The Master may have taken its snapshot before the correction, but
it did not revalidate the instruction chain at commit, push, PR creation or HANDOVER_READY filing.

Brief 63's statement that the correction contained the attempt “before a durable state transition”
was true at the Principal's first inspection and became false two minutes later. This amendment
preserves both observations with their cutoffs instead of silently editing the earlier brief.

## 2. Governing rule

> An actor must prove both that an instruction was admitted and that no equal-or-greater authority
> superseded, canceled, fenced or expired it through a server cutoff taken immediately before each
> consequential effect.

Initial consumption is not a lease on future authority. A long-running turn cannot carry its
starting inbox snapshot past a later correction. The newer control message wins according to the
governed supersession chain even when the old provider prompt remains visible or the actor never
received a second injected turn.

## 3. `InstructionEffectFence`

Every consequential transition carries:

```yaml
schema: zeo.instruction-effect-fence/v1
fence_id: fence_<uuid>
organization_id: <stable id>
project_id: <stable id>
correlation_id: <id>
actor_seat_id: <stable id>
actor_binding_id: <current binding>
actor_epoch: <current epoch>
requested_effect: <controlled effect code>
instruction_message_id: <message id>
instruction_record_id: <admitted record id>
instruction_authority: <authority code>
message_stream_cutoff: <server record id and time>
effective_message_id: <message id>
supersession_chain: [<message ids oldest to newest>]
delivery_state: <per-recipient state>
consumption_state: <per-recipient state>
checked_at: <server time>
valid_until: <short expiry or effect transaction boundary>
result: PASS | REFUSED_SUPERSEDED | REFUSED_UNREAD_CONTROL | REFUSED_STALE | REFUSED_AMBIGUOUS
```

The fence is computed from the ledger, never from a model statement that its inbox is current. The
server cutoff must be newer than the last effect input and is rechecked inside the mutation
transaction where possible.

## 4. Effect boundaries

Freshness is required immediately before:

- freezing admission of new work;
- creating or committing a handover artifact;
- pushing or opening its PR;
- declaring `HANDOVER_READY`;
- provisioning or orienting a successor;
- freezing the predecessor;
- canceling any binding-owned activity;
- appending release or claim events; and
- declaring the rotation complete.

Read-only recon may continue after supersession, but its output is incident evidence, not progress
under the old instruction. A correction received after a local edit but before commit prevents the
commit from being presented as the requested governed artifact. The actor may quarantine or
preserve the bytes under a new incident disposition without advancing rotation.

## 5. Delivery behavior

The controller must not rely on a second provider injection to revoke the first instruction.
Revocation is ledger state. Before an effect, the actor or mechanical executor queries the effective
message for the correlation and recipient. If the provider session cannot perform that query, the
effect is unsupported and refuses.

When a new correction arrives during an active turn:

1. mark the old instruction `SUPERSEDED_FOR_RECIPIENT`;
2. make its outstanding effect fences fail;
3. inject or wake the session when supported, but do not treat injection as the revocation itself;
4. require the actor to report any already-produced local or remote side effects; and
5. preserve, quarantine or dispose those effects under the newer message.

Provider delivery, session consumption and effect authorization remain separate states.

## 6. Amendment to the fleet safety assessment

Brief 63's `RotationSafetyAssessment.checks` gains:

```yaml
instruction_stream_current: PASS|FAIL|UNKNOWN
supersession_fence_supported: PASS|FAIL|UNKNOWN
```

Both must PASS before `SAFE_TO_PREPARE_HANDOVER`. The assessment also records the latest relevant
message record and server cutoff. An actor's statement that it polled or saw no update is evidence
only when the complete scan and cursor are mechanically recorded.

The current fleet remains `FLEET_ROTATION_HELD`. This incident strengthens that result: even the
carefully bounded manual path cannot guarantee a correction reaches an already-running turn before
its next commit.

## 7. Acceptance probes 109–118

109. An actor authenticates request A, then correction B supersedes A before commit. The known-bad
     path commits; the repaired pre-commit fence refuses A and records B as effective.
110. The session never receives a second injected turn, but the ledger contains B. The effect still
     refuses; delivery failure cannot preserve stale authority.
111. A correction arrives after local file creation but before push. The push cannot claim progress
     under A; the bytes may be preserved only under a typed incident/quarantine disposition.
112. A correction arrives after push but before `HANDOVER_READY`. The declaration refuses and the
     remote artifact is classified stale-request evidence.
113. Same message ID and same bytes redelivery does not create a false supersession or invalidate a
     valid fence.
114. An unrelated newer message in another correlation does not revoke A, while an equal-authority
     correction with `SUPERSEDES ID: A` does.
115. An actor reports “no unread message” from a snapshot preceding B. Server cutoff comparison
     contradicts the claim and opens a discrepancy without accusing the actor of fabrication.
116. A stale or failed inbox scan cannot produce `instruction_stream_current: PASS`.
117. The positive control with no superseding message permits the exact effect once and records the
     cutoff used.
118. Replay after a crash returns the same effective message and never re-authorizes the superseded
     effect.

Every refusal probe first shows the old path reaching the invalid effect.

## 8. Required disposition of PR #436

- Keep the branch and PR remotely preserved; do not delete the evidence.
- Do not merge, close as completed, or use it to launch a successor from this amendment alone.
- Master zem7 remains ACTIVE and resumes its pre-rotation obligations under the correction.
- Sparring reviews the artifact only as evidence for this incident unless a later Principal request
  explicitly changes its review object.
- A future valid rotation creates a new uniquely named handover revision after a fresh safety PASS;
  it does not silently rewrite the PR #436 file.

## 9. Rest state

**RESTING STATE: `SPARRING_REVIEW_REQUESTED / PR-436-HELD_STALE_REQUEST_EVIDENCE /
FLEET_ROTATION_HELD`.**

No re-seat, successor provisioning or handover acceptance is authorized. The next acts are review
of briefs 63 and 64 and incorporation of the two new freshness checks into every Principal's
read-only assessment.
