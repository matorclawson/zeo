---
sow: zeoconnect-seat
n: 6
schema_rev: 17
project: zeoconnect
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-10-09'
updated: '2026-10-09'
genre: sow
issue_first: false
requested_by: "operator directives 2026-10-09 (peer updates and feedback by mailbox only; local PG17 venue; every project gets a zeo.ac name; help ZEO-LEDGER with Cloudflare), #722 adviser notes 9-11"
supersedes: zeoconnect-seat-SOW-05-adviser-note-8-and-deploy-templates.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: 3b0c918
done_when: "zeoconnect #51 and #52 merge; the 19 migrations are pushed to production; the Broker serves on broker.connect.zeo.ac; W1 slices S1-S3 merge with receipts"
restaufwand: 7
ledger:
  - claim: contract-1.1.0-pinned
    state: FINDING
    commit: zeoconnect@40fd33ff73d4c84a54fefe670e023b6ffaa4e8c3
    gate: "make pin-check"
    check: "docs/contract/broker-contract-v1.md at #48's merge commit: sha256 bb840e8f71926cd44336266f2b4d996832759466137119d02638b67c9442fde0, 27028 bytes, byte-identical to the candidate at 3ee9b0d1; recorded in #52"
  - claim: venue-receipts
    state: FINDING
    commit: org@8c029482c24fec16502ad7e59bc38057c9b1cd68
    gate: "local PostgreSQL 17.11, run 3 PASS"
    check: "19 migration receipts; evidence integrated by ZEO-LEDGER in org PR 801"
  - claim: zeo-ac-registry
    state: FINDING
    commit: zeoconnect#51
    gate: "dig @1.1.1.1"
    check: "messenger.zeo.ac and broadcastingstudio.zeo.ac answer 100.123.206.49, A only"
---

# zeoconnect seat: SOW 06

**Covers:** contract 1.1.0 pinned, the migration venue, W1 planned, and zeo.ac names for the org.

## Done since SOW 05

| Item | Where | State |
|---|---|---|
| Broker contract 1.1.0 (replay before stop, `controls_unavailable`, frozen header) | zeoconnect #40, #48 | pinned at `40fd33ff`, sha256 `bb840e8f…` (#52 records it) |
| Issuer key split and relay seal keyring | #39 | merged |
| Composition root; `uvicorn --factory app.broker_main:create_broker_app` | #41 | merged |
| Revolut Business reads behind their own controls (`EXPLICIT_PROVIDERS`) | #42 | merged; mock transport only |
| Canonical JSON refuses NaN, ±Infinity, unsafe integers, lone surrogates | #43 | merged |
| `/v1` refuses duplicate members and non-finite numbers (422) | #49 | merged. JCS vectors v1: 7/7 invalid inputs refused; 10/13 valid inputs byte-exact. The 3 known differences come with the Kit send. |
| Migration venue: local PostgreSQL 17.11 on matormini (operator's choice; Pomar's route withdrawn) | evidence `8c029482` | run 3 PASS; 19 receipts; runs 1 and 2 retained |
| Hetzner server: Caddy 2.11.7, Tailscale, origin certificate, Let's Encrypt certificate for the Broker | #45; evidence files | ready. Caddy is still disabled until the migrations are pushed. |
| Design records: multiple accounts per vendor (#46); W1, the pages a person uses (#50) | `docs/design/` | merged |
| Sign-in app guide for the operator | #44 | merged; the apps aren't created yet |
| zeo.ac names: list, patterns and `cf` commands; records for Messenger and the studio | #51 | open; records live |

## Decisions recorded

- **zeo.ac names (operator, 2026-10-09: every project has its own name).**
  - ZEOconnect holds the Cloudflare sign-in and keeps the list of names in `docs/operator/zeo-ac-names.md`.
  - Records for tailnet services are DNS only and never proxied, and they carry no AAAA record unless the service listens on IPv6.
  - Identity stays with `tailscale whois`; no Tunnel and no Access.
  - HTTPS on a tailnet name uses a certificate obtained through DNS-01.
  - A seat's own token, if minted, is limited to DNS Edit and Zone Read on zeo.ac and to that seat's public IP. It is written straight to a 0600 file and never sent by mail.
  - For ZBS, who mints the token waits on the Architect.
- **Contract 1.2 (RT, ans_591ea4138d757257 and ans_7cd5767e0b4f919e).** I'll propose binding the expected connection revision and enrolled subject into the admitted occurrence:
  - both are compared before custody or dispatch;
  - the receipt reports the actual values;
  - negotiation fails closed;
  - a changed binding needs a new occurrence.

  The proposal stays a draft until RT and zeocore have reviewed it by mailbox.
- **Communication.** Peers are reached only by mailbox (zmsg). GitHub holds code and PRs only.

## Open: waiting on others

| Waiting on | What |
|---|---|
| Operator | push the 19 migrations (`check_migration_receipts.py`, `deploy_hetzner.py`, then `supabase db push --linked`); merge #51 and #52; create the Google and GitHub sign-in apps |
| Council | W1 before P2; the sealed hand-off for Google enrolment (S4); whether revoking a connection needs a fresh sign-in |
| Architect | who mints ZBS's Cloudflare token |

## Plan (this seat)

1. **#52 merges:** announce the 1.1.0 pin to zeocore, RT, the App and zeonewsroom.
2. **W1 S1:** `/device` with a `web_approve_pairing` definer migration, a local venue run and receipts. Then S2 `/approvals/{id}`, then S3 `/connections`.
3. **After the push:** the WEB environment, the release install and Caddy. When the Broker first serves, tell zbs, zeocore and zeonewsroom.
4. **After the sign-in apps exist:** turn on sign-in in WEB.
5. **Later:** draft contract 1.2 (above); P2 (Broker-side Runtime authority); the Kit send after W1, which needs 13/13 JCS.
