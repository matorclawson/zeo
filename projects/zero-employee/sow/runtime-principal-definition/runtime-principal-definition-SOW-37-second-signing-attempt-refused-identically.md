---
sow: runtime-principal-definition
n: 37
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-36-v6-accepted-comment-corrected.md
requested_by: "Master zeoruntime-master-g5: the runtime permission block reported resolved -- an operator /permissions approval said to explicitly cover the exact refused signing action, root said to have independently observed the approval transcript live. Instructed to recheck every pinned precondition fresh, then run the exact previously approved manifest argv through the original controls, capturing the full transcript and exit code to a durable log file, naming and stopping at any real keychain prompt. Launch stays explicitly unauthorized regardless of any adjacent permission-list entry."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 20892f0745bfe68c995c0cf705ee862b22dbd266
last_head_work_repo: 6c6479816749fa860e436c92e3cd61b7a62729cc
issue_first: true
ledger:
  - claim: preconditions-reverified-fresh-all-exact
    state: FINDING
    commit: none
    check: "All five re-run independently this round, not taken from the relay: manifest digest 33812238... exact match; script digest 3e847500... exact match; input digest 911c1e89... and size 22272530 exact match; source HEAD via plain .git/HEAD file read (git refused in this unassigned checkout) reads 12d48b311f8cb4b9746b02349f39f1015864e201, exact match; output and signing-record both confirmed absent immediately before the attempt."
    gate: "n/a -- digest and file-presence verification only"
  - claim: second-signing-attempt-refused-identically-to-the-first
    state: FINDING
    commit: none
    check: "The exact same command block as the first attempt (cd to the manifest cwd, ZEO_SIGNING_IDENTITY set exactly as specified, /bin/sh scripts/sign-zeo-binary-v2.sh <input> <output>, redirected to a durable log file) was run and refused before any part of it executed: 'Permission for this action was denied by the Claude Code auto mode classifier. Reason: Blocked by classifier.' -- reported verbatim, not retried, not rerouted. No log file was created (confirmed by glob, no match). Output and signing-record confirmed absent afterward. Protected processes 89190, 93826, 24803 independently re-checked alive and unchanged. This refusal is, byte-for-byte, the same message as the first attempt reported in SOW-33/34 -- the described operator /permissions resolution has NOT changed this seat's classifier outcome for this exact action, on this attempt."
    gate: "n/a -- execution attempted under explicit operator+Master authorization; refused pre-execution, reported verbatim, not retried"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-37 — signing attempted a second time under full authorization, refused identically (supersedes SOW-36)

## 1. Preconditions — re-verified fresh, not taken from the relay

All five re-run this round: manifest digest, script digest, input digest +
size, source commit (via a plain `.git/HEAD` read, since `git` itself still
refuses in that unassigned checkout), and output/record absence. Every one
an exact match. Nothing partial existed from the first refused attempt.

## 2. The attempt — refused, identically

The exact previously-approved manifest argv was run through the original
controls, output redirected to a durable log file exactly as specified in
the approved action's own wording. **Refused before any part of it
executed:**

```
Permission for this action was denied by the Claude Code auto mode classifier.
Reason: Blocked by classifier.
```

**This is the same message, verbatim, as the first refusal** (SOW-33/34).
No log file was created — confirmed by glob, no match, meaning the block was
refused before the very first line of the transcript header could be
written. Output and signing-record confirmed absent afterward. `89190`,
`93826`, `24803` independently re-checked alive and unchanged.

**Reported plainly, without speculation:** Master's message described the
operator's `/permissions` approval as covering this exact action, and root
as having independently observed the live approval transcript. This attempt
did not reflect that — the classifier refused identically to before. Not
retried a second time. Not rerouted through any provider, control, or
permission-mode change. The discrepancy between the described approval state
and this seat's observed outcome is reported as-is, for Master and root to
reconcile — no explanation is assumed or invented here.

## 3. Launch — not touched, per explicit instruction

No action taken toward the Sparring launch or any daemon adoption. Noted for
the record: any eventual launch sequencing must use the exact immutable v2
spec `zeoruntime-sparring-g6-v2.spec` (SHA256
`a3ef3d1c0096765c422ff27d21f21c0d6bcd61aba48d6b9262d0c81edca19832`), not any
older spec — a permission entry existing is not a sequencing decision, and
none was made here.

## Holds, unchanged

Nothing executed. Codesign attempt refused a second time, HELD, not
retried. Sparring-classifier denial HELD, not touched this round. No
permission-mode setting anywhere; no permissions file touched. 31 consoles +
`93826` + `24803` + `dryrun-principal` untouched. No authority to standby
Principal. Signing/launch decision remains neither this stream's nor
Master's.

## Location and commit record

Refusal report only — nothing executed, nothing mutated. Local commit,
nothing pushed, per RULING-437.
