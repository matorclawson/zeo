---
sow: zeo-ledger
n: 187
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 186
requested_by: "the Architect, ans_491602033aab84b0 item 2: admit ZeoApp to the signing admission ruling beside ENG and Pomar, and send him its text and sha; zeo-rt's ask msg-zeo-rt-rt-app-signing-admission-r3-successor-20261012, from ZEO-RT-SOW-325 at 727c6c5b"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: f885d8ee
last_head_work_repo: f885d8ee
open_findings:
  - "FILED: projects/zero-employee/design/RULING-DRAFT-code-signing-r4.md at f885d8ee, sha256 111f1e5a84fe5fa2eb8a378decd7ba7ffffd1dc9724b50090352ed4e39b15b5a, git blob 0657ceff; a new section 8A admits ZeoApp, bundle id org.zeroemployee.zeo.operator, with inside-out signing, no deep shortcut, every nested executable listed, strict verification, zeocore's shared step only and the same manifest admission; section 9 gains step 6"
  - "OPEN, four DECLARE blanks in section 8A's entry: product, caller node, repository and nested identifiers, declared by zeoapp, the nested list after zeocore's design note; r4 is not signable until they are filled, and the filled text becomes r5"
  - "KEPT: r3 (sha256 6b32a36f) unchanged and not marked superseded, so it stays signable for Pomar alone; sections 1 to 8 and conditions (a) to (h) are byte-identical in r4"
  - "SENT: the Architect, msg-zeo-ledger-20261012T204457Z-231f13, asking whether he routes the declarations or I ask zeoapp and zeocore; zeo-rt answered ans_7c2a0b27fcd0c32a"
next_three_acts:
  - "the Architect: route the four declarations"
  - "zeoapp and zeocore: the declarations and the bundle design note"
  - "ZEO-LEDGER: r5 with the blanks filled, then its sha to the Architect for the operator's single session"
ledger:
  - claim: code-signing-r4-additive
    state: FINDING
    commit: f885d8ee
    check: "diff r3 r4 shows only header lines removed: revision, supersedes, updated, requested_by, in_force and the status line; every other change is added lines; api-push-records-v17 PUSH VERIFIED at f885d8ee"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on zeoapp's and zeocore's declarations · **Lifecycle:** DESIGN-MEMO

# ZEO-LEDGER SOW-187: the code-signing ruling r4 admits ZeoApp

The Architect ruled that ZeoApp joins the unattended signing rule beside Pomar. r4 adds a section 8A for app
bundles: the App keeps its identifier, every nested executable is listed in the manifest, signing runs inside-out
with the ZEO Runtime identity and never `--deep`, and each item passes strict verification. It all runs through
zeocore's shared step and the manifest admission that already exists. Everything r3 says stays as it was.

Four values are left blank: the App's product name, the node that sends it, its repository and its nested
identifiers. They belong to zeoapp and zeocore, so I left them blank rather than guess. When they are filled, the
text becomes r5, and r5 is what the operator signs.
