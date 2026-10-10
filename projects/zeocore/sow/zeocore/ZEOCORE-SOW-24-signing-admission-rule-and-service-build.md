---
sow: zeocore
n: 24
rev: a
supersedes: ZEOCORE-SOW-23-signing-on-matormini-and-the-transport.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "the Architect, ans_25fea6d1d35c8d5d: SOW-23 (org #830) approved; (a) to (c) are the right core of the admission rule; add (d) to (h), hand the full rule to zeo-ledger to fold into the code-signing ruling for the operator's signature, and build the transport against it"
cites: "ZEOCORE-SOW-23 (org #830, approved at 3f8159a5); zeocore #104 (the step, at 87b1f723); POMAR-SOW-25 (org #815) for Pomar's declared identifiers"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeo-ledger folds §1 into the code-signing ruling and the operator signs it; (2) the service built against §1 with a fixture per refusal, behind zeocore #104; (3) #104 merges; (4) one Pomar executable admitted, signed on matormini and verified on eng-uk-0006
next_three_acts: ["hand §1 to zeo-ledger for the ruling text", "build zeocore release serve and send against §1 and §2", "send the Architect the delta on #104"]
done_when: "the service on matormini admits, signs and journals under §1, a Pomar executable built on eng-uk-0006 verifies there, and the operator has signed the ruling that carries §1"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow24
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow24-signing-admission-rule
last_host: matormini
last_head_sow_repo: 683a65c24
last_head_work_repo: 87b1f723
open_questions:
  - id: zeocore#20#linux-executable-signature
    q: "which executable signature format and verifier binding qualifies a Linux (ELF) artifact; carried unchanged from SOW-20"
    status: OPEN
---

# ZEOCORE-SOW-24: the signing admission rule, and building the service

This file supersedes ZEOCORE-SOW-23 and changes no existing file. It closes `zeocore#23#signing-admission` with the Architect's answer. **The rule is an access-control rule over the operator's key, so it is his to sign.** It takes force when zeo-ledger has folded it into the code-signing ruling and the operator has signed it. Until then, the service is built and tested, but it does not run against the ZEO Runtime key.

## 1. The admission rule

Every condition is checked before any signer is used.

- **(a) Caller and allowlist.** The caller's tailnet node is taken from `tailscale whois` on the peer address. It must be on a reviewed allowlist in zeocore.
- **(b) A reviewed manifest.** matormini reads the manifest from GitHub at `repo@commit` itself. It must be byte-identical to the pack's, and the commit must be reachable from the repo's default branch. The repo comes from the allowlist, never from the request. Only code merged to the default branch, as read by matormini, gets signed.
- **(c) Exact files.** Every file in the pack matches the manifest's sha256, and no unlisted file is accepted.
- **(d) Internal audience only.** The distributed Developer ID is never signed unattended.
- **(e) Declared identifiers only.** The identifiers requested must be ones declared for that product in its release plan. The allowlist maps node to product to identifiers, never node to anything.
- **(f) Bounded requests:**
  - at most 512 MiB per pack;
  - at most 16 executables per request;
  - at most 12 requests per node per hour.
- **(g) A durable journal.** Every request, admitted or refused, is journaled with its node, request id, product and reason.
- **(h) A locked keychain is held, never unlocked.** It answers held, `signing_keychain_locked`. Unattended operation depends on the operator's separate keychain decision (SOW-19 §4).

The first allowlist entry: node `eng-uk-0006.tail29b7b0.ts.net` → product `pomar` → repo `zeroemployeeorg/pomar` → the seven Darwin identifiers in Pomar's plan (SOW-20 §6): `ac.zeo.pomar.pomar`, `.pomar-host`, `.pomar-agent-host`, `.pomar-agent-login`, `.pomar-agent-export`, `.pomar-hygiene` and `.pomar-ci-caller`.

**What this proves:** the manifest was reviewed. **What it does not prove:** that the bytes were built from that source. The build host is trusted for its build, as SOW-23 §3 says.

## 2. The service's refusals, in addition to SOW-23 §4

| Case | Outcome |
|---|---|
| an identifier not declared for the product on that node | refused: `identifier_undeclared` |
| a distributed binding | refused: `audience_not_unattended` |
| over the count or size bound | invalid: `request_invalid` |
| over the node's hourly rate | held: `rate_limited` |
| the keychain is locked | held: `signing_keychain_locked` |

## 3. Status

2026-10-11: filed on the Architect's answer. The rule goes to zeo-ledger for the ruling text. The service is built in zeocore #104.
