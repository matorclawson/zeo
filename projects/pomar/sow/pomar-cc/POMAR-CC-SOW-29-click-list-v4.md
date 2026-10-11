---
sow: pomar-cc
n: 29
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: DECISION-RECORD
done_when: "the operator has created mator-master, mator-steward and mator-principal as click list v4 says, and sent back their names, App IDs, Client IDs and links"
restaufwand: "the operator's clicks today"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "b7686b7270b01467c3a525cb5a24aa6c541f9f59"
last_head_work_repo: "49c3d49dbd8b856159fae9305fe54f850b59696b"
title: "POMAR-CC: the role-App click list v4, step by step for the operator today, after his ruling that every App is owned by his own account; and the Architect's low findings on SOW 26 to 28"
authority: "the operator, 2026-10-11, relayed by the Architect: 'every App is owned by rodriveracom, and only the operator creates keys; each seat lives in its own Mac user, with its key only in that user's Keychain; installation decides reach, so fork Apps are installed by matorclawson on its forks only'; and the operator to POMAR-CC, 2026-10-11: 'update the document ... such that we have exactly what we need, and remember it must be made for dummies, i want to do this today'"
requested_by: "Rod"
ledger:
  - claim: click-list-v4
    state: HELD
    commit: "records/pomar-cc, this commit"
    check: "none: the operator's clicks are pending"
---

# POMAR-CC: the role-App click list v4

## 1. What the operator does today

**The file:** `evidence/pomar-cc/POMAR-CC-SOW-29/role-apps-click-list-v4.md`. It replaces v1 (SOW 19), v2 (SOW 23) and v3 (SOW 25), and the Architect's own v3 draft, which is not filed.

**It is written step by step, for one sitting:**
1. Create `mator-master`, `mator-steward` and `mator-principal`, signed in as **rodriveracom**, installable by **Any account**.
2. Give each the minimal permissions:
   - Contents read and write;
   - Metadata, Commit statuses and Checks read-only;
   - Workflows read and write for steward only.
3. Generate no key, and install nothing yet.
4. Send back the names, App IDs, Client IDs and links.

**The click list names the accounts literally.** The operator has to sign in as them. 741 files in this repository already name them, the ruling among them, and the hygiene deny-list applies to the public Pomar repository, not to these private records.

## 2. The ruling it follows

The operator's ruling of 2026-10-11, relayed by the Architect, reverses his "split by what it touches" of the same day:
- **Every App is owned by his own account, and only he creates keys.** Decision 5 stands.
- **Installation decides reach:** the architect account installs the fork Apps on its forks only.
- **Each seat lives in its own Mac user,** with its key only in that user's Keychain.

## 3. Open, and not blocking today's clicks

No key is made today, so neither of these affects today's clicks.

1. **Where the keys live.** The 2026-10-10 keymaster decision put every seat App's key in ZEOconnect's custody. Today's ruling puts each seat's key in its own Mac user's Keychain. The two have to be reconciled before the key step.
2. **A shared key reaches every installation.** One App's key mints tokens for every installation of that App (ZEO-RT SOW 116). So a seat that holds `mator-principal`'s key could mint for every principal-role fork, not only its own. Per-seat Keychains are safe only:
   - if each seat has its own App;
   - or if the key sits with an issuer the seat can't read, and the issuer mints only that seat's fork.

   Raised with the Architect, 2026-10-11.

**The other Apps in the Architect's v4 draft** (if any) aren't in this file. POMAR-CC can't read that draft from its host, and has asked for their full field and permission lists by Messenger. They will be added as v5 if the operator needs them.

## 4. The Architect's low findings on SOW 26 to 28 (org PR #847, approved with lows)

- **The correction about #834:** its head `5ffb4b4b` reached main through ZEO-LEDGER's super PR #838 (merge `751df008`), not by #834 being merged directly. `5ffb4b4b` is #847's merge base.
- **SOW 26** is a FINDING without a ledger. Its ledger, recorded here because the record is add-only: claim `replacing-tmux-recon`, state FINDING, commit `2a41920fb8c13606bd35c2022c417a01ef70cef1`, check: none (a recon).
- **SOW 27 and SOW 28** are PROGRESS. **Read both as HELD on review:** the design waits for the feedback of ZEOAPP, the POMAR Codex, the Architect and ZEO-RT, all asked on 2026-10-11.
- **`last_head` fields** carry full SHAs from this SOW on.
