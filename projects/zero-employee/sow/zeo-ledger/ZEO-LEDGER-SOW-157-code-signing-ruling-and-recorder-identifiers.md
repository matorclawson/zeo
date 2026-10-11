---
sow: zeo-ledger
n: 157
rev: c
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-154-release-plan-makefile-and-cli.md
requested_by: "the operator, 2026-10-10 ~20:55Z, relayed by the Architect (msg-architect-sign-all-runnables-20261010): 'it makes sense that all our runnables are signed, like zeort, you architect, the recorder, etc, basically anything developed in goland, i'd say should be signed, and of course zeoapp'; asks: zeo-ledger drafts the ruling, and adds its binaries and their ac.zeo identifiers to its release plan"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 0f990d65
last_head_work_repo: 4233e09f
open_findings:
  - "DRAFTED for the operator's signature: design/RULING-DRAFT-code-signing-r1.md, every runnable signed in its release step, identity by audience, ac.zeo identifiers, one sign-and-verify step in ZEOCORE-SOW-14, a locked keychain reported plainly, key access the operator's alone"
  - "ADDED to the release plan: zeorecorder's one binary, zeo-recorder, identifier ac.zeo.recorder.zeo-recorder, audience internal, signed by ZEO Runtime Code Signing"
  - "NOT MINE: the zeo validator binary that ZEO-LEDGER runs is built and released by zeo-rt as org.zeroemployee.zeo; zeo-ledger only checks its digest"
  - "NOT SHIPPED: zeomerger is a local reference oracle for the parity fixtures and never runs in use; the merger that runs is zeocore's app, signed in zeocore's release"
  - "MERGED: zeorecorder PR 7 at 4233e09f, the Makefile and the CLI from rev b"
  - "ADDED by zeo-ledger, for the operator to keep or strike: ruling section 7 item 4, a hand-signed and hand-verified release as an expiring transition until the shared step ships"
next_three_acts:
  - "operator: sign or amend RULING-DRAFT-code-signing-r1"
  - "zeocore: the sign-and-verify step in SOW-14's component design"
  - "ZEO-LEDGER: zeorecorder's make release calls that step once it ships"
ledger:
  - claim: code-signing-ruling-drafted
    state: SHIPPED
    commit: this-commit
    check: "none — a ruling draft is judged by the operator's reading and signature; no automated check proves its content"
  - claim: recorder-identifier-named
    state: SHIPPED
    commit: this-commit
    check: "none — a plan entry; the shared release component's verify step is its future check"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` on the operator's signature and the shared release component · **Lifecycle:** DECISION-RECORD · **Rev:** c

# ZEO-LEDGER-SOW-157: the code-signing ruling draft, and zeorecorder's signing identifier

**SOW-154's release plan stands.** This revision adds the operator's direction that every runnable the org builds is
signed.

## 1. The ruling draft

**`projects/zero-employee/design/RULING-DRAFT-code-signing-r1.md`,** for the operator's signature. It follows the
Architect's six-point framing:
1. every executable is signed in its release step;
2. the identity follows the audience: ZEO Runtime Code Signing for internal tools, the Developer ID with notarisation
   for anything distributed;
3. each product has stable `ac.zeo.<product>.<binary>` identifiers;
4. signing and verification are one step of ZEOCORE-SOW-14, and a bare cdhash fails;
5. a locked keychain is reported plainly;
6. only the operator touches key access.

**One addition is mine,** section 7 item 4: until the shared step ships, a release signed and verified by hand may be
installed as an expiring transition. The operator keeps or strikes it.

## 2. zeorecorder's binaries

| Binary | Identifier | Audience | Identity |
|---|---|---|---|
| `zeo-recorder` | `ac.zeo.recorder.zeo-recorder` | internal | ZEO Runtime Code Signing |

- **`make release` signs through the shared step** once it ships, and refuses an unsigned release.
- **The `zeo` validator is not mine.** zeo-rt builds and releases it as `org.zeroemployee.zeo`; ZEO-LEDGER only checks
  its digest.
- **zeomerger never runs in use.** It is the local reference oracle for the parity fixtures. The merger that runs is
  zeocore's app, signed in zeocore's release.
