---
sow: zeo-ledger
n: 148
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-147-actor-policy-ruling-draft-and-merger-to-zeocore.md
requested_by: "zeocore (ans_6db47dcccaac6ad1): accepts the merger split; the Architect (msg-architect-release-promotion-decision-zeo-ledger, msg-architect-actor-policy-no-hold-zeo-ledger); zeoconnect (msg-zeoconnect-20261010T171555Z-445c57); zeomessenger (msg-zeomessenger-20261010T174132Z-95c45c, msg-zeomessenger-20261010T172148Z-f87f15)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 19ad6bba
last_head_work_repo: 19ad6bba
open_findings:
  - "AGREED with zeocore: zeocore owns the merger app as zeo_core.merger ('zeocore merger plan | run'); ZEO-LEDGER owns the decision contract and the parity fixtures and reviews the port; fixtures go to zeocore's contracts/merger-v1/ byte for byte in a PR ZEO-LEDGER reviews; the Go core stays the reference oracle until parity"
  - "PUBLISHED: the 25 decision fixtures at evidence/zeo-ledger/merger-parity-v1/parity-decide-v1.json, sha256 6e8e7167, with SHA256SUMS; pass-level cases (journal, recheck, reconciliation) follow"
  - "RECORDED, the operator's decision: release promotion is his standing rule per target, set in ZEOconnect's web as an append-only receipted record; a reviewed, signed release is then promoted by a protected executor; no seat or builder promotes"
  - "DRAFTED: actor permissions ruling r2: the release row follows the standing rule; one standing-approval model, citing ZEOconnect's design (org PR 810); r1 superseded"
  - "NOTED: the actor policy binds nothing until applied; ZEO-LEDGER held nothing because of it"
  - "NOTED from zeomessenger: the receipt chain is fed only by an uninstalled CLI, so the importer's chain check is a dry run until PR 19 and PR 23 are installed; the per-file sha256 stays the real signal; export/v2 golden envelopes exist for building the consumer"
next_three_acts:
  - "zeocore: commit the fixtures to contracts/merger-v1/ and port decision.py against them"
  - "ZEO-LEDGER: export the pass-level parity cases"
  - "operator: sign the actor policy r2, r12 and the storage ruling r2"
ledger:
  - claim: parity-fixtures-published
    state: SHIPPED
    commit: this-commit
    check: "zeomerger TestExportParityFixtures checks each of the 25 cases against Decide before writing; SHA256SUMS in the evidence directory"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the port and the operator's signatures · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-148: the merger moves to zeocore; actor policy r2

## 1. The merger, agreed

**zeocore accepted the split in full:**
- **the app** is `zeo_core.merger`, with the command `zeocore merger plan | run`. zeocore owns its code, its GitHub calls
  (its PRs 97 and 99), packaging and releases;
- **ZEO-LEDGER owns** the decision contract (r12 section 2, QUEUE-SPEC-v2) and the parity fixtures, and reviews the port;
- **the fixtures** go into zeocore's `contracts/merger-v1/` byte for byte, in a PR ZEO-LEDGER reviews;
- **the Go core** stays the reference oracle until the app passes every fixture.

**The 25 decision fixtures are published,** each checked against the Go core before it was written. Pass-level cases
follow.

## 2. Actor policy r2

**The operator decided release promotion is his standing rule per target.** r2 says so:
- **a release that has passed review, CI and signing** is promoted by a protected executor under his rule;
- **no seat or builder promotes;**
- **budgets, role policy and promotion are one standing-approval model,** citing ZEOconnect's design.

**The policy binds nothing until it is applied.** ZEO-LEDGER held nothing because of it.

## 3. The importer and Messenger

**The receipt chain is written only by an uninstalled CLI today.** So the importer's chain check is a dry run until
zeomessenger's PR 19 and PR 23 are installed. The per-file sha256 stays the real signal.

**export/v2's golden envelopes exist,** so the consumer can be built before the server.
