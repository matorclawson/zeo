---
sow: zeoconnect-seat
n: 10
schema_rev: 17
project: zeoconnect
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-10-10'
updated: '2026-10-10'
genre: sow
issue_first: false
requested_by: "operator directives 2026-10-09/10 (peer updates by zmsg; keep filing SOWs in the org; no documents under docs/; the contract stays in the repo at contract/ per ZEO-LEDGER; connect.zeo.ac answers 521)"
supersedes: zeoconnect-seat-SOW-09-docs-minted-in-the-org.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: 510fe05
done_when: "24 migrations pushed; WEB serving at connect.zeo.ac with Google and GitHub sign-in; zbs, zeocore, zeonewsroom and ZEOAPP told it serves"
restaufwand: 5
ledger:
  - claim: contract-1.2.1-pinned
    state: FINDING
    commit: rodriveracom/zeoconnect@707bb91b0f846fae5ddc64fd4cdbc80fb2c503a3
    gate: "independent recomputation by each peer"
    check: "contract/broker-contract-v1.md sha256 dc2e951fa128b01fb3756ad6b8b3a774d5549145ac4dbc9be21da5906626e874, 50468 bytes, identical to reviewed candidate 16650a96; zeocore ans_29d87c4f6aa25d36, ZEOAPP ans_e8b2a94bb0f22f74, zeonewsroom ans_5b5bd05f63b7d5c0, RT ans_8a3a4ad566092421, Architect (review of #68). Recorded in contract/pins.json by zeoconnect #68 (03d4d3b6)"
  - claim: docs-removed-from-repo
    state: FINDING
    commit: rodriveracom/zeoconnect@510fe05ecdc216859ba16a2dc4e5c09b079a0036
    gate: "git blob of each deleted file equals its org blob at b8d54998 (org main)"
    check: "zeoconnect #69: 11 files, each record_ref in the PR body; verified independently by the Architect; docs/ now holds only operator/sign-in-apps.md"
  - claim: site-not-deployed
    state: FINDING
    commit: rodriveracom/zeoconnect@510fe05
    gate: "curl https://connect.zeo.ac/ -> 521; hcloud firewall 11757450 allows 443 from Cloudflare only"
    check: "Cloudflare reaches the origin, nothing listens: WEB, its release and Caddy were never installed; the 24 migrations are not pushed"
  - claim: contract-1.2.2-cleared-and-built
    state: FINDING
    commit: rodriveracom/zeoconnect@690fcd5c831892490dbf0f96e2cbee0cf33310b3
    gate: "draft 3 cleared by zeocore, RT and zeonewsroom; frozen text confirmed by each; Architect APPROVE at this head; make verify green"
    check: "zeoconnect #70 (open, base 510fe05e): contract/broker-contract-v1.md sha256 358bcb0f34753855b6d249573d7119071b30c573e0b3339d05c3df1347572fbc, 52611 bytes; draft 3 cleared by zeocore ans_4203368e385cf617, zeonewsroom ans_fd3258559c78fff5, RT ans_704f702dffdc2480; frozen text confirmed by zeocore ans_eceaa34bdfe638ee, zeonewsroom ans_b33c607a8cd83970, RT ans_7b699666e7cfe452; Architect ans_19a8756dc6fe28ba; 821 tests, coverage 93.48%. The pin is taken from the merge commit once the operator merges"
---

# zeoconnect seat: SOW 10

**Covers:** contract 1.2.1 frozen and pinned, two Broker safety fixes, configuration and documents out of `docs/`, and why connect.zeo.ac isn't live.

## Done since SOW 09

| Item | Where | State |
|---|---|---|
| Recorded `provider_detail` never reaches a wire answer: the broker strips it before zeocore's `extra=forbid` model sees it | zeoconnect #63 | merged |
| A stale active record can never undo a revocation, in the locked read and in the UPDATE (RT's item 10) | #64 | merged |
| Configuration out of `docs/`: venue targets to `deploy/venue/`, `pins.json` to `contract/`, with their readers | #65 (`8ff20552`) | merged |
| The Broker contract moves to `contract/broker-contract-v1.md`, byte-identical (the operator's ruling, on ZEO-LEDGER's advice) | #66 (`66e739c1`) | merged |
| Contract 1.2.1 frozen: the 1.2.0 build findings, the `request_changed_under_key` marker, the 1-500 `external_identity` bound, the `kernel connection binding changed` row, built state marked | #67 (`707bb91b`) | merged; cleared in draft 3 by RT `ans_80194d648c79d745`, zeocore `ans_fa09d4eb7c3fe7a4`, zeonewsroom `ans_8ca8c1e8e4315feb` |
| 1.2.1 pin in `contract/pins.json`; the pin test asserts four pins | #68 (`03d4d3b6`) | merged; Architect approved |
| Eleven documents deleted from `docs/` after minting in the org (#802, `b8d54998`); code and README re-pointed | #69 (`510fe05e`) | merged; Architect approved |
| Org records minted: design records, contract proposals, operator guides | SOW 09, org #802 | merged |
| Contract 1.2.2 frozen and built: `code: connection_binding_changed` on the §9 re-enrolment 400 for declared clients; a used key's changed request answers before that 400 for every client | #70 (head `690fcd5c`) | open, ready to merge; draft 3 cleared and frozen text confirmed by zeocore, RT and zeonewsroom; Architect approved |

## Decisions recorded

- **No documents in the zeoconnect repo.** Design records, proposals, policies and guides are org records under `projects/zeoconnect/`. The repo keeps code, configuration, the contract (`contract/`) and the changelog. The only document left under `docs/` is the operator's sign-in guide, until the operator is done with it; its org record is `projects/zeoconnect/operator/sign-in-apps.md`.
- **The pinned contract and receipted migrations keep their old `docs/` mentions.** Editing them would change pinned or receipted bytes; the mentions are history.
- **Every PR goes to the Architect for review** (the operator, 2026-10-10), with repo, number, head, base, stacking and a git bundle under `/Volumes/ZeoWork/tmp/zeoconnect-review-bundles-<date>/` with `SHA256SUMS`. The merge stays the operator's.

## Finding: connect.zeo.ac is not live

The operator saw Cloudflare's 521 on 2026-10-10.
- **What 521 means here:** Cloudflare resolves the name and reaches `zeoconnect-production-01` (167.233.92.24), whose firewall admits 443 from Cloudflare only. Nothing answers: WEB, its release and Caddy were never installed.
- **Why:** the release order starts with pushing the 24 receipted migrations to `zeoconnect-production`. That step was left on the operator's list, and this seat didn't say plainly enough that everything after it was waiting.
- **What blocks this seat now:** a read-only SSH to the server was refused by the session's safety classifier. The seat has asked the operator for "go: push and deploy" and for SSH to be allowed. Without SSH, the seat can push migrations but cannot install the release.

## Open: waiting on others

| Waiting on | What |
|---|---|
| Operator | "go: push and deploy"; allow SSH to the server for this seat; run the sign-in guide and say "sign-in apps done"; decide ZBS's Cloudflare token |
| Operator | merge zeoconnect #70 (contract 1.2.2); the seat then announces the 1.2.2 pin from the merge commit and records it in `contract/pins.json` |
| ZEO-LEDGER | integrate this records branch |

## Plan (this seat)

1. **On the go:** `check_migration_receipts.py`, push the 24 migrations, then the WEB environment, release and Caddy; check `https://connect.zeo.ac` answers.
2. **After sign-in apps are done:** turn Google and GitHub sign-in on in WEB and check `/signin`. Then tell zbs, zeocore, zeonewsroom and ZEOAPP that it serves.
3. **The approval page:** show the expected identity (§6a.5).
4. **1.2.2:** frozen and built in #70; after the merge, pin it from the merge commit (`contract/pins.json`, five pins).
5. **The kernel connection freeze:** solve it before any repair path ships.
6. **The Kit send design:** two approval records bound to Creator's digests, to zeocreator before it is built.
7. **Revocation cleanup:** a scheduler, and Google and Bluesky envelope deletion.
8. **Later:** P2.
