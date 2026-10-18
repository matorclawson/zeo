---
sow: pomar-cc
n: 32
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: DECISION-RECORD
done_when: "each role App's key is held by one protected service user, and each seat gets tokens scoped to its own fork only, proven on one App first"
restaufwand: "the Architect's reconciliation of the key holder (ZEO-RT's service user, or ZEOconnect); the install list v2; the holder's minting with per-seat scoping"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "40a0e3e914c0867d5856b0b68407119689ff9197"
last_head_work_repo: "f357389d5f773a97dce3983b867e632802c75db4"
title: "POMAR-CC: the three seat role Apps exist, read back and matching; the operator decides the key step: one holder per App, short-lived tokens per seat"
authority: "the operator, 2026-10-11: the three Apps' IDs ('done'); and 'i prefer this option: One holder per App. ZEO-RT's service user keeps the key and hands each seat short-lived tokens for its own fork only ... We need to be able to stay flexible and scale if needed'"
requested_by: "Rod"
ledger:
  - claim: role-apps-created
    state: HELD
    commit: "records/pomar-cc-sow32, this commit"
    check: "the public GET /apps/<slug> of each App, read 2026-10-11, matches click list v4"
---

# POMAR-CC: the seat role Apps exist, and the key step is decided

## 1. The three seat role Apps

The operator created them on 2026-10-11, following click list v3/v4. POMAR-CC read each one back from GitHub's public App metadata.

| App | App ID | Client ID | Owner | Permissions | Events |
|---|---|---|---|---|---|
| `mator-master` | 5278212 | Iv23limWZsuc3WCkiuMY | rodriveracom | contents write; checks, metadata, statuses read | none |
| `mator-steward` | 5278274 | Iv23liJf0eCbZGaTjNpz | rodriveracom | the same, plus workflows write | none |
| `mator-principal` | 5278313 | Iv23liVL437O25bJTHNm | rodriveracom | contents write; checks, metadata, statuses read | none |

**All three match the click list exactly.**
- No pull requests, administration, actions or secrets permission.
- No status or check write.
- No installations and no keys yet.
- These identifiers are not secrets.

## 2. The key step: decided

**The operator, 2026-10-11:** one holder per App. ZEO-RT's service user keeps each role App's key and hands each seat short-lived tokens for its own fork only. "We need to be able to stay flexible and scale if needed."

**What this means:**
- **A role App's private key exists only with its one holder.** It never goes into a seat's Mac user, a guest or a Pomar environment.
- **Each token is minted per seat**, with the `repositories` parameter set to that seat's own fork and the permissions its work needs. It expires within an hour.
- **So one shared role App,** `mator-principal` on 9 forks, gives each seat reach to its own fork only, and more seats need no new App.
- **This replaces, for role Apps,** v4's rule that each seat's key sits in its own Mac user's Keychain. Apps keyed for one person's own user (the Architect's, the release operator's) keep that rule.

**To reconcile (the Architect).** The operator's decision of 2026-10-10 made ZEOconnect the keymaster for the seat Apps' keys. Today's decision names ZEO-RT's service user. Both keep the same property, one protected holder that no seat can read. Which component holds and mints is the Architect's to reconcile with ZEO-RT and ZEOconnect before any key is made.

## 3. Next

1. The operator creates the v5 Apps. For `mator-merger`, Administration stays at No access until the Architect confirms the read-only access its guide gives.
2. The operator installs the role Apps with install list v2.
3. The holder's minting comes next: per-seat scoping, the exact-scope check, and expiry within an hour. ZEO-RT's runtime has these primitives (ZEO-RT SOW 81, 116). It is proven on one App and one fork first, and only then is a key generated, by the operator, straight into the holder.
