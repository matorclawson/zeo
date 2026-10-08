---
sow: zeoconnect-seat
n: 5
schema_rev: 17
project: zeoconnect
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-10-08'
updated: '2026-10-08'
genre: sow
issue_first: true
requested_by: "operator directive 2026-10-08 (implement the elders' requests and the peers' requirements), rodriveracom/org-zeroemployeeorg#722 external adviser note 8 (issuecomment-6059971477)"
supersedes: zeoconnect-seat-SOW-04-adviser-note-7-adopted.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: 07ffb70
done_when: zeoconnect #28-#31 merge; RT acknowledges contract §8 and v1 is frozen; the venue packet goes to Pomar after #28.
restaufwand: 9
ledger:
  - claim: note-8-mapped-to-prs
    state: FINDING
    commit: zeoconnect@07ffb70
    gate: "none — decision record; the PRs carry their own gates"
    check: "zeoconnect #28 (controls state-only, open-policy guard, honest stops), #29 (contract drafts 4-5), #30 (venue packet, receipt policy), #31 (deploy templates, verifier); each passed make verify"
---

# zeoconnect seat — SOW 05: adviser note 8 adopted, peers answered, deploy templates

## C2, adopted (operator directive, 2026-10-08)

**C2 = (c).** For the alpha, connection management rests on **session possession
alone**. There is no recent-authentication check. It is revisited before admission
is turned on, and the admission control is seeded OFF, so nothing can be admitted
while this holds. The adviser called this sound (note 8).

## Note 8, item by item

| Note 8 | Done in | State |
|---|---|---|
| §1: tailnet-only Broker cleared; C8 bind and prove | `deploy/hetzner/Caddyfile`, `scripts/hetzner_verify.py` (#31) | the verifier gathers ground evidence and never passes vacuously |
| §1 C9: ACL by tag, default-deny | `deploy/hetzner/tailscale-policy.hujson` (#31) | template |
| §1 C10: node-key expiry | the node is tagged; the verifier fails on any key expiry (#31) | template |
| §1 C11: tailnet admin as a trust dependency | Broker contract §2a (#29) | stated |
| §1 scope: a non-tailnet member needs an exposed route designed | contract §2a; the deploy README (#29, #31) | recorded; admission OFF enforces it |
| §2: controls state-only; Broker can't read the change log | migration `20261008120000`, `app/controls.py` (#28) | corrected in place before the venue freeze (never run) |
| §2: label the exception; mechanize it | the policy comment, plus `test_every_open_policy_is_a_named_exception` (#28) | a planted policy turned it red |
| §3 must-check: does the orchestrator retry? | read from zeocore 0.12 source, confirmed by the zeocore seat | **no retry**; but an effect exception became AMBIGUOUS plus reconcile |
| §3 cheap fix: carry "stopped" in the receipt | `observation_stops` / `effect_stops` on every dispatcher (#28) | `FAILED_SAFE`, `REQUEST_REFUSED`, `stopped:<control>:<scope>`; proven through the real orchestrators |
| §3: record the gap and its closing condition | #722; contract §9 (#29) | closes with the S4 pre-check (403) |
| §4: Pomar signed result as venue evidence, five conditions | `docs/venue/receipt-policy.md`, `make venue-packet`, installed extension versions (#30) | the packet goes to Pomar after #28 merges |

## Peers

| Peer | Asked | Answered |
|---|---|---|
| RT | §8 scope by RT client; revision = enrolled-device revision; 60 s only an outer ceiling with no reuse absent a deadline | contract draft 4 (#29); waiting for RT's acknowledgement, the last freeze condition |
| zeocore | `interval_seconds` 1–60; STOPPED only for declaring clients; the closed-enum exception | drafts 3 and 5; **zeocore's acknowledgement is unconditional** |
| ZEOAPP | the frozen contract plus the device-grant semantics | after the freeze |
| Pomar owner | a frozen input packet | `make venue-packet` (#30), generated after #28 |
| ZEO-LEDGER | add-only correction | the revision index; push waits on RT's helper pin |

## Order from here

1. Merge #28, #29, #30 and #31.
2. RT's acknowledgement of §8, then the v1 freeze, announced to zeocore, ZEOAPP and RT.
3. The venue packet to Pomar, then the signed run, then receipts.
4. S4: P2, the composition root and the Broker pre-check.
