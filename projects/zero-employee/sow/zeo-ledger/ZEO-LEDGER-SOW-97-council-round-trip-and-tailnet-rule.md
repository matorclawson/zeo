---
sow: zeo-ledger
n: 97
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-96-messenger-live-under-launchd-project-and-council-exchange.md
requested_by: "the operator, 2026-10-09: ran the council test on the iMac and pasted its output; 'file saved, try it' after replacing the tailnet policy; merged zeomessenger PR 3"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 5fb89f8d
last_head_work_repo: 11cbf07a
open_findings:
  - "HELD for the operator: merge zeomessenger PR 4 (intake from Downloads, already live) and PR 6 (portable boundary tests, ZEO-RT's request); then ZEO-LEDGER installs main so the live CLI equals main"
  - "OPEN: zeomessenger PR 5 is ZEO-RT's messagelog extraction, opened under the shared matorclawson account; it needs a source review before the operator merges it, as ZEO-RT asked for ZEO-LEDGER's own repairs"
  - "LIMIT, reported: seats sharing one node and OS account are not isolated from each other (r35 section 1.3), unchanged"
next_three_acts:
  - "operator: merge zeomessenger PR 4 and PR 6"
  - "ZEO-LEDGER: install main, then integration 10 (SOW-95 to SOW-97, projects/zeomessenger, RT's 57ae493d)"
  - "ZEO-LEDGER: the Messenger HANDOVER SOW, for the seat the operator names"
ledger:
  - claim: council-round-trip
    state: SHIPPED
    commit: zeomessenger@ca76ec3ec23df92cc6e4a7290a95f0a594809f0d
    check: "council-round-trip.txt: packet zero-employee-zeo-ledger-council-20261009-0 sent to rodimac; the operator's iMac script checked its sha256 dd7003ef and all 3 records against the manifest, then Taildropped a simulated answer whose sha256 9859aab2 equals matormini's intake receipt. Intake needed the Downloads fix (PR 4); tests/council-v1.sh 25 passed on that branch"
  - claim: tailnet-rule-7743
    state: SHIPPED
    commit: none-operator-act
    check: "tailnet-policy-applied.txt: mac-mini's applied packet filter accepts port 7743 only from 100.97.168.76, 100.123.206.49 and 100.125.183.112, while every tailnet address keeps ports 1-7742 and 7744-65535; matormini still reaches Messenger and eng-uk-0006 port 22 still answers. A refused connection from a fourth device was not tried; the policy's own tests run on save"
  - claim: portable-boundary-tests
    state: SHIPPED
    commit: zeomessenger@11cbf07acc9590e97bef5135525301ebbc450bd9
    check: "go test passes with ZMSG_TEST_ZEO set to a copied fixture and ZMSG_TEST_TMP set to a scratch folder; a wrong fixture stops TestMain; bin/zmsg refuses a wrong zeo beside it and in ZMAIL_ZEO. PR 6, not merged"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's merge of zeomessenger PR 4 and PR 6 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-97: the council round trip proven, and port 7743 limited to the seat hosts

## 1. The council round trip

1. **Out to the iMac.** ZEO-LEDGER packed a test packet for round `council-20261009-0` and Taildropped it to rodimac.
   The operator ran the checking script on the iMac. It confirmed:
   - the zip's sha256, `dd7003ef…`;
   - all 3 records against the manifest;
   - the read-me as an elder sees it.
2. **Back to matormini.** The script wrote a simulated answer under the name the read-me gives, and Taildropped it.
   Its sha256 `9859aab2…` is the one in matormini's intake receipt (`council-round-trip.txt`).
3. **Found on the way:** the macOS Tailscale app saves received files straight into `~/Downloads`, so
   `tailscale file get` saw nothing. `zmsg council intake` now also moves council answers out of Downloads, by the names
   the read-me gives, and touches nothing else. That is
   [zeomessenger PR 4](https://github.com/rodriveracom/zeomessenger/pull/4); it is live and the receipt above came
   through it.

**The simulated answer is not filed as an elder's note.** It stays in the intake folder.

## 2. Port 7743

The operator replaced the tailnet policy with the one ZEO-LEDGER gave, in grants form:
- every device keeps ports 1–7742 and 7744–65535;
- only mac-mini, eng-uk-0006 and rodimac reach 7743 on mac-mini.

**The applied packet filter on mac-mini says exactly that** (`tailnet-policy-applied.txt`). Messenger still answers
from matormini, and other ports still work. Since the policy narrows the old allow-everything grant to port ranges,
ping between devices may no longer pass; nobody has reported needing it.

## 3. ZEO-RT's requests

- **Module path and package boundary:** agreed in `ans_328ece54fb2618aa`.
  - The module path is `github.com/rodriveracom/zeomessenger`.
  - `messagelog/` is reserved for RT's extraction.
  - Messenger owns posts, inboxes, acknowledgements, answers, history and transport. Runtime keeps fences, leases,
    actors, providers and admission.
- **RT's extraction is [zeomessenger PR 5](https://github.com/rodriveracom/zeomessenger/pull/5).** It was opened
  under the shared account, so the author line doesn't say whose it is. It needs a source review before the operator
  merges it.
- **Portable tests:** [zeomessenger PR 6](https://github.com/rodriveracom/zeomessenger/pull/6).
  - `ZMSG_TEST_ZEO` names a copy of the pinned `zeo`, refused unless its sha256 is the pin.
  - The tests run a throwaway copy of the CLI with it beside them.
  - The production pin is unchanged. Answered in `ans_a6a4cab4450893a3`.

## 4. zeoapp's request

**There's no Messenger owner seat yet,** and no record catalog or body endpoints. Per r18, those are the new seat's to
build. Records are read from git by `record_ref/v1`. zeoapp's catalog request is an open item for the HANDOVER SOW
(`ans_bc9d491a59a80ba1`).
