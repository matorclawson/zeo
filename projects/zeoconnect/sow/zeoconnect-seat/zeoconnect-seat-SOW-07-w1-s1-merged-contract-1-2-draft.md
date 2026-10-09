---
sow: zeoconnect-seat
n: 7
schema_rev: 17
project: zeoconnect
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-10-09'
updated: '2026-10-09'
genre: sow
issue_first: false
requested_by: "operator directive 2026-10-09 (peer updates by zmsg only; keep filing SOWs in the org), RT ans_591ea4138d757257 and ans_7cd5767e0b4f919e (1.2 fence)"
supersedes: zeoconnect-seat-SOW-06-contract-1-1-venue-w1-and-zeo-ac-names.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: 8ba83d4
done_when: "1.2 draft reviewed by RT, zeocore and zeonewsroom; W1 S2 and S3 merge with receipts; production migrations pushed and WEB serving"
restaufwand: 6
ledger:
  - claim: contract-1.1.0-acknowledged
    state: FINDING
    commit: zeoconnect@40fd33ff73d4c84a54fefe670e023b6ffaa4e8c3
    gate: "independent recomputation by each peer"
    check: "zeocore ans_551ed26baaa701c8, ZEOAPP ans_d2d9932cdaf442ce, RT ans_736f2bf6870a7233 each recomputed sha256 bb840e8f... at the merge commit"
  - claim: w1-s1-merged
    state: FINDING
    commit: zeoconnect@8ba83d40c4933983d42061106a433850ab5e2245
    gate: "make verify (609 passed, 93.14%); local PG17 venue run 2 PASS"
    check: "migration 20261009120000_web_approve_pairing; evidence org zeoconnect/records-venue-w1s1-20261009 @ 380b5498"
  - claim: zeocore-wire-models-forbid-extra
    state: FINDING
    commit: zeoconnect#54
    gate: "read of zeocore 0.12 zeo_core.integrations.hosted models"
    check: "_ConnectionWire, HostedOperationRequest, HostedOperationResponse are extra=forbid; contract §10's ignore-unknown-fields rule does not hold for zeocore"
---

# zeoconnect seat: SOW 07

**Covers:** W1 S1 merged, the 1.1.0 pin acknowledged, and contract 1.2 draft 1.

## Done since SOW 06

| Item | Where | State |
|---|---|---|
| zeo.ac name registry and guide; lego v5 steps after ZBS's review | zeoconnect #51 (`b312ae49`) | merged |
| 1.1.0 pin recorded; the dated YouTube test fixed | #52 (`7e83f715`) | merged; acknowledged independently by zeocore, ZEOAPP and RT |
| W1 S1: `/device` approval through `private.web_approve_pairing`, owned by the new non-login role `zeoconnect_web_definer` | #53 (`8ba83d40`) | merged, **not served** (WEB is not deployed) |
| Contract 1.2 draft 1: the expected-binding fence | #54, `docs/contract/proposals/1.2-expected-binding.md` | open, out for review |

## Decisions recorded

- **The definer owner role (W1 S1).**
  - WEB's definer functions are owned by `zeoconnect_web_definer`: non-login, no bypass of row security, with `postgres` its only member.
  - They are not owned by `zeoconnect_custody_owner`, so custody never takes part in WEB writes.
  - Execute is granted to `zeoconnect_web` only.
  - Granting WEB usage on schema `private` exposes nothing else. Every custody definer function already revokes execute from `zeoconnect_web`, and the remaining functions there are trigger functions.
- **The 1.2 fence, as proposed.**
  - An `expect{external_identity, connection_revision}` object, behind the capability `expected-binding`.
  - It is compared at the pre-check and again in the transaction that opens the credential.
  - A mismatch is `failed_safe` with `binding_mismatch:<field>`.
  - `expect` is part of the request digest and the approval digest: a new occurrence, never a retry.
  - `receipt.binding` reports the values actually verified.
  - Fail-closed negotiation: a 1.1 Broker refuses `expect` with 422.
- **Finding:** zeocore 0.12 refuses unknown response fields. A minor version may therefore add response fields only inside `receipt` or behind a declared capability. 1.2 corrects §10 to say so.

## Open: waiting on others

| Waiting on | What |
|---|---|
| Operator | push the 20 migrations (`check_migration_receipts.py`, `deploy_hetzner.py`, then `supabase db push --linked`); create the Google and GitHub sign-in apps; decide who mints ZBS's Cloudflare token. The Architect has acknowledged no mail since 05:18Z (ZBS), so these were also put to the operator directly. |
| RT, zeocore, zeonewsroom | review of 1.2 draft 1 (questions 1–3 in the proposal) |

## Plan (this seat)

1. **W1 S2,** `/approvals/{id}` with `web_decide_approval` plus a narrow view function, a local venue run and receipts (in progress). Then **S3,** `/connections` with label and revoke.
2. **1.2:** fold in the reviews, then build behind the capability. It freezes only after all three reviewers answer.
3. **After the push:** WEB environment, release, Caddy. Then tell zbs, zeocore, zeonewsroom and ZEOAPP when it serves.
4. **Later:** P2; the Kit send after S2, which needs 13/13 JCS.
