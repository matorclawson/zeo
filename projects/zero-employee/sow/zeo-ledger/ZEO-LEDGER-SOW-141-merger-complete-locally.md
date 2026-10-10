---
sow: zeo-ledger
n: 141
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-140-migration-staged-twelve-repos.md
requested_by: "the operator: build the merger (via the Architect, msg-architect-merge-queue-v1-announce); and his question on ZEOconnect as the GitHub gateway (msg-architect-gh-gateway-q-zeo-ledger)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4e2dccd3
last_head_work_repo: 8862a17
open_findings:
  - "BUILT locally, complete for qualification: zeomerger at 8862a17, the GitHub client, the single-repository token source, and the plan and run commands over a strict config"
  - "ANSWERED the gateway question: ZEOconnect as custodian of GitHub App keys is the right target, not as the decision layer; the merger stays a separate service with a pluggable token source; r11 changes in one sentence when a Broker connector exists; Broker custody of merge- or push-capable keys waits on per-principal identity"
  - "OPENED: zeorecorder PR 6, import-write"
  - "HELD for the operator: create rodriveracom/zeomerger and the merger App; until then nothing is pushed and nothing holds a key"
next_three_acts:
  - "operator: the zeomerger repository and App; the art- and tools- repositories; the email-address decision"
  - "ZEO-LEDGER: push zeomerger as its first PR once the repository exists, and the twelve staged repositories once theirs do"
  - "ZEO-RT: the merger's user, key custody and launch"
ledger:
  - claim: merger-complete-locally
    state: SHIPPED
    commit: zeomerger@8862a17
    gate: make verify
    check: "make verify in zeomerger: six packages ok under -race; the client's merge outcomes (merged, 409, 405, 502, an answer without merged, a dropped connection), paged files, a missing veto list holding; the token source's signature, cache, wider-grant and multi-repository refusals and its 0600 key check; the config's strict loading"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's repository and App · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-141: the merger, complete locally

**zeomerger is built to amendment 3 r11 and QUEUE-SPEC-v2,** in six packages:
- the register reader;
- the decision core;
- the journal;
- the GitHub client;
- the token source;
- the command.

**`plan` only reports. `run` merges only when the config is live,** which is set at the recorded cutover. Today every
PR would be held, because every commit is `matorclawson`'s.

**On the operator's gateway question:**
- **The ZEOconnect Broker is the right future home for GitHub App keys,** as custodian and token signer.
- **It is not the place merges are decided.** The merger stays separate, with a pluggable token source.
- **Moving keys there waits on per-principal identity.** Every caller is `rodbot`, so a Broker grant can't tell seats
  apart.

**Waiting on the operator:**
- the `zeomerger` repository and the merger App;
- the art- and tools- repositories for the staged migration (SOW-140).
