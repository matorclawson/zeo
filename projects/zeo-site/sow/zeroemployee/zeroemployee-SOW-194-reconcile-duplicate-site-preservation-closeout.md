---
created: "2026-12-04"
done_when: At the exact candidate head the identity gate reports the two SOW 181 collisions as reconciliation warnings and both historical paths retain their original blob.
genre: sow
lifecycle: DECISION-RECORD
"n": 194
project: zeo-site
requested_by: Architect ruling 6eefc1f9, routed by zeoarchitect-maintainer on 4 December 2026
restaufwand: 1
rev: 1
schema_rev: 17
sow: zeroemployee
sow_repo: rodriveracom/org-zeroemployeeorg
status: PROGRESS
supersedes: 181
updated: "2026-12-04"
work_repo: rodriveracom/zeo-site
---

# Reconcile the duplicate site preservation closeout

## Scope

On org-zeroemployeeorg main at `cbb0f9c01ab5098269df50892a8e1fc6d8fe706c`, two zeo-site paths claim zeroemployee SOW 181 revision 2. Both point to the same Git blob, `daf68fe238b1ff23f4f6bc6e472c1347addda552`.

- [Records-branch preservation closeout](zeroemployee-SOW-181-records-branch-preservation-nochange-closeout-20261029.md)
- [Site350 private preservation and source cleanup](zeroemployee-SOW-181-site350-private-preservation-source-cleanup.md)

This record supersedes identity 181 in the zeo-site corpus. Both historical files stay at their current paths with their original bytes. The earlier preservation and source review remain recorded in those files.

## Verification

At the exact candidate head on ENG-UK, run the repository gate. Confirm that the two SOW 181 collision errors become reconciliation warnings. Report any remaining errors with the receipt. The record changes corpus identity only and does not reopen the preservation work.
