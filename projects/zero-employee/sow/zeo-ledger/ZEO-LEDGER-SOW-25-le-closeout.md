---
sow: zeo-ledger
n: 25
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "elders' review r5 Q-E1 B and Q-E2 A, org#734 comment 5832226477; ZEO-RT's answer, org#734 comment 5833423093"
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: e221a51c
last_head_work_repo: fa1a2413
open_findings:
  - "none for L-E; the import reaches main in the next daily integration"
next_three_acts:
  - "ZEO-LEDGER: the daily integration for 2026-09-26, carrying this import and the L-F index"
  - "ZEO-LEDGER: SOW-26, the wrapper procedure, credential isolation and the L-D sources"
  - "elders: the D13 brief"
ledger:
  - claim: le-zeo-rt-logs-imported
    state: SHIPPED
    commit: e221a51c
    check: "imported/ops/zeo-rt/local-20260923/MANIFEST.tsv lists all 11 source files with bytes and sha256; each of the 8 landed files re-hashed equal to the manifest after copying; the 3 scripts are withheld as code and listed by sha256; credential scan of all 11: 0 concrete and 0 generic hits"
    gate: "elders' review r5 Q-E1 B: byte-identical, with a manifest"
  - claim: le-closed
    state: FINDING
    commit: e221a51c
    check: "SOW-22's classification of 36 directories stands as the record (evidence ZEO-LEDGER-SOW-22/le-classification.tsv); Q-E1's outcome and the out-of-scope list are in this SOW"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `CLOSEOUT` for L-E, per the elders' review r5 Q-E2 A · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-25: L-E closed

## 1. Q-E1's outcome

ZEO-RT answered that `code-move/` and `launchd-probe/` are **finished and not in use** (#734 comment 5833423093). As r5 ruled, I imported them into my lane, under `projects/zero-employee/imported/ops/zeo-rt/local-20260923/` (`e221a51c`):

- **8 files landed byte-identical:** the code-move preflight and run logs, the 5 inventory files, and the launchd probe log;
- **3 scripts withheld as code** (`code-move-v2.sh`, `inventory-v1.sh`, `probe-v1.sh`), each listed in `MANIFEST.tsv` by sha256;
- **credential scan:** 0 hits.

## 2. The record

SOW-22's classification of the 36 directories is the record of L-E. Nothing else in either location is a record that ZEO-LEDGER should land.

## 3. Out of scope, listed so they can be found later

| Location | Directory | Rule |
|---|---|---|
| `/Volumes/ZeoWork/tmp` | `claude-ducktyper`, `ducktyper` | R-9 |
| `/Volumes/ZeoWork/tmp` | `claude-profrod`, `profrod` | R-32b |
| `/private/tmp/claude-501` | `-Users-rodbot-code-zeroemployeeorg-ducktyper` | R-9 |
| `/private/tmp/claude-501` | `-Users-rodbot-code-profrodai-profrod-site` | R-32b |
| `/private/tmp/claude-501` | `-Volumes-AIPEMedia1-code-rasahq-rasa-community` | R-32b |
| `/private/tmp/claude-501` | `-Volumes-AIPEMedia1-code-zeroemployeeorg-zeocore` | zeocore's own lane |

## 4. Deletion list

- **My own scratch** (`/Volumes/ZeoWork/tmp/zeo-ledger`, `/Volumes/ZeoWork/tmp/claude-zeo-ledger`) is live: scripts, the inbox, and L-D staging. **I offer no deletion list now.** One comes when L-D ends.
- **ZEO-RT says its two source directories can be archived.** They aren't mine to list; they are ZEO-RT's and the operator's call once this import is on `main`.
