---
sow: pomar-cc
n: 33
rev: 1
created: 2026-10-12
updated: 2026-10-12
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: DECISION-RECORD
supersedes: "POMAR-CC SOW 32 §2, the key step's wording ('hands each seat short-lived tokens')"
done_when: "the services App exists (v6) and every App is installed by install list v3; the holder's minting is proven in the agreed order before any real key"
restaufwand: "the operator's v6 click and his installs; the holder's proof (a GitHub double, then a throwaway App, then the real key)"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "b0811b49d (records/pomar-cc-sow32 merged with main 1f729558)"
last_head_work_repo: "1eab48c9f774 (main, with #122 merged)"
title: "POMAR-CC: results, not tokens. SOW 32's key step corrected (ZEO-RT is the seat's one front door to GitHub); the eight Apps exist and match; click list v6 and install list v3"
authority: "the operator, 2026-10-11, relayed by the Architect: 'Results, not tokens' (decision 3 kept), and 'it makes sense that zeort works as the proxy, we need to minimize the number of options and systems for a seat and avoid ambiguity'; the Architect's approvals of #847 and #122 and its answers (ans_f593d2e1a38316cb, ans_d6b377651ecd6da8, ans_1925488aedbb7a3f); ZEOconnect's services-App rows (a5c5790c, rev b eefe6b18)"
requested_by: "the operator, through the Architect"
ledger:
  - claim: all-apps-created
    state: HELD
    commit: "this commit"
    check: "the public GET /apps/<slug> of each App, read 2026-10-12, matches click lists v4 and v5"
---

# POMAR-CC: results, not tokens

## 1. SOW 32's key step, corrected

**SOW 32 §2 said** each seat gets short-lived tokens for its own fork. **That was wrong.** The operator kept decision 3 (2026-10-10): **no token ever leaves the holder.**

**What holds now:**
1. **ZEO-RT is the seat's one front door to GitHub.**
   - A seat asks its `zeo` command to publish to its fork, or to open its pull request, and gets the result back.
   - It never calls ZEOconnect directly, never sees a token, and never chooses between routes: one verb, one answer.
2. **The holder is ZEO-RT's service user,** the protected service principal that contract 1.4 draft 10 §8 requires the Broker to run as.
   - ZEOconnect's released Broker code runs as that user and alone uses the keys.
   - So decision 1 (ZEOconnect is the keymaster) and "one holder per role App" both hold.
3. **Tokens are made per call inside the holder,** each scoped to one repository with minimal permissions, and never returned.
4. **The proof order:**
   1. against a recording GitHub double, with no key;
   2. then a throwaway test App on one test fork;
   3. only then the real key, generated straight into the holder.

   No real key is made before 1.4 §8 is in place.

**For Pomar:** a seat in a Pomar guest reaches GitHub only through `zeo`, ZEO-RT's front door. Pomar's guest carries no GitHub credential and no helper that holds one. That matches SOW 24's withdrawal of the guest credential helper.

## 2. The eight Apps exist, and match

All eight were read back from GitHub's public App metadata on 2026-10-12. All are owned by rodriveracom, with no webhook events, no installations and no keys.

| App | App ID | Client ID | Permissions |
|---|---|---|---|
| `mator-master` | 5278212 | Iv23limWZsuc3WCkiuMY | contents write; checks, metadata, statuses read |
| `mator-steward` | 5278274 | Iv23liJf0eCbZGaTjNpz | the same, plus workflows write |
| `mator-principal` | 5278313 | Iv23liVL437O25bJTHNm | contents write; checks, metadata, statuses read |
| `mator-architect` | 5279151 | Iv23lidCUWPYjw7V2G2l | contents write; checks, metadata, statuses read |
| `zeo-architect` | 5279257 | Iv23liJDbvRroP8nsseV | actions, checks, contents, metadata, statuses read; issues and pull requests write |
| `zeo-architect-board` | 5279293 | Iv23liJNUQd4g0WYcVpn | contents write; metadata read |
| `zeo-release` | 5279316 | Iv23linzGmNtx2gnCHHO | contents write; metadata read |
| `mator-merger` | 5279341 | Iv23lidjZBXtFd9z2wav | administration, checks, metadata, pull requests, statuses read; contents write |

**`mator-merger`'s Administration Read-only is right.** The Architect confirmed that its guide's section A2 is correct and that its own summary was wrong. The merger reads the branch rules before it merges, and never writes them. No other App has any Administration access.

## 3. Click list v6 and install list v3

**Click list v6** (`evidence/pomar-cc/POMAR-CC-SOW-33/role-apps-click-list-v6.md`) adds the one remaining App, ZEOconnect's read-only services App, `zeo-services-read`.
- Its permissions are contents, metadata, pull requests, checks and commit statuses, all read-only, as ZEOconnect's rows give them.
- Its key goes only into the holder.

**Install list v3** (`evidence/pomar-cc/POMAR-CC-SOW-33/role-apps-install-list-v3.md`) replaces v2.
- `mator-principal` also goes on the architect account's forks of `zeo-site` (the zeroemployee seat) and `sovereign-agent`, once those forks exist.
- The services App is installed, signed in as rodriveracom, on `rodriveracom/profrod-site` only.
- RasaHQ's `rasa-community` waits for its owner's agreement.
- `ducktyper-assets` waits for DuckTyper's installation to be decided.

## 4. Pomar: what is merged, and what is next

- **#122 is merged** (`1eab48c9`): the session host, slice 1 of Pomar sessions, at the head the Architect approved.
- **Slice 2,** Pomar's own terminal model, opens as the next Pomar PR, with the Architect's open lows for the wiring:
  - `Terminate` waits on the exit itself, not on the journal;
  - an explicit minimal environment;
  - the resnapshot test fails on its timeout;
  - `make verify` runs `-race`;
  - a committed pre-push hook runs `make verify` with `pipefail`, so the gate is in the repository rather than a promise.
