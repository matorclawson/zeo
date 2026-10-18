---
sow: zeo-rt
rev: a
n: 1
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
requested_by: "operator directive 2026-09-23 (operator + elders current instructions); R-30 amendment 2 (sha256 b1aafc66…, R-30h)"
status: HANDOVER
lifecycle: HANDOVER
standdown_cause: RELIEVED
standdown_ground: "R-30 relieves the ops-branch STEPS chain: it ends at STEPS-27 (org@8aa6bab1 on origin/ops, frozen); this zeo-rt SOW chain continues it"
next_three_acts:
  - "cd /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921 && git rev-parse HEAD  -> 1d1fd727; read zeoci request 446aef13 receipt; publish via zeo publish, PR 138 stays draft"
  - "build the single re-pin package from zero-employee main e0892043 (PRs 140-143) as ZEO-RT-SOW-02; push notification when ready"
  - "after the operator's re-pin: observe the five live acceptance checks and file them"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 8aa6bab1
last_head_work_repo: e0892043
issue_first: true
ledger:
  - claim: ops-steps-chain-ends-at-steps-27
    state: FINDING
    commit: 8aa6bab1
    check: "git -C <org> log --oneline -1 origin/ops -> 8aa6bab1 'Log STEPS-27…'; git ls-tree --name-only origin/ops ops/zeo-runtime/log/ | tail -1 -> …STEPS-27-pr142-merged-transport-defect.md"
  - claim: prs-140-to-143-merged-on-main
    state: FINDING
    commit: zero-employee@e0892043
    check: "gh pr view 140|141|142|143 --json state,mergeCommit -> MERGED 05db929c | f7cd7df6 | fd71bf80 | e0892043; git ls-remote origin refs/heads/main -> e0892043"
  - claim: live-controller-still-pre-r21-binary
    state: FINDING
    commit: zero-employee@6f26535b
    check: "launchctl print gui/501/org.zeroemployee.zeo.ci.controller.org.20260920 -> program …/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 (sha256 54800dd4…, manifest.json); none of 140-143 is live until the re-pin"
---

# ZEO-RT-SOW-01: state at the records switch (R-30)

This is the first record on `records/zeo-rt`. From here on, every ZEO-RT report, finding, handoff and
ruling request is a SOW in this directory (R-30d, R-30h). The earlier chain, `ops/zeo-runtime/` on
the org repo's `ops` branch, is **frozen at STEPS-27** (`8aa6bab1`; STEPS-26 at `95e510c1`).
ZEO-LEDGER migrates it (R-30g step 4); this stream does not touch it again. Walk the chain
backwards from here: this SOW, then `origin/ops:ops/zeo-runtime/log/…STEPS-27…` and earlier, then
`STATE.md` and `HANDOVER.md` there.

## Where things stand, 2026-09-23T10:54Z

**zero-employee `main` = `e0892043`**, carrying:

| PR | what | merge |
|---|---|---|
| 139 | R-21 discovery predicate (per-candidate rows) | `0f8b6827` |
| 140 | R-27a deadlines, R-27b progress lines | `05db929c` |
| 141 | R-27d.4 persistent source mirror | `f7cd7df6` |
| 142 | R-28a failure classes (transport never holds) + R-29a (a hold never ends `serve`) | `fd71bf80` (operator merged) |
| 143 | fix for a PR 140 worker defect: transport deadline killed the SSH tunnels | `e0892043` |

**None of 139–143 is live.** The org controller and worker still run `standing-main-6f26535b-20260920`
(`sha256 54800dd4…`). The next act is **one re-pin package** (ZEO-RT-SOW-02) for the org controller,
the org worker v3, and DuckTyper's CI server and worker. The operator runs it.

**Controller:** running (pid 89665), started by the operator at about 09:58Z after 6 h 38 min
down (03:20Z → 09:58Z, integrity hold then no restart path; STEPS-24/25). Main `f7cd7df6` PASSED
under it, pipeline 103, no hold.

**PR 138** (draft, the 717/719 work): main merged in as `1d1fd727` (parents `5a496c06` + `e0892043`),
using the resolutions rehearsed in a scratch worktree and proven tree-identical (`67c5b299`).
zeoci request `446aef13…` is running. **It stays a draft.** Its remaining scope (the ledger code)
is decided after ZEO-LEDGER's recon, and it gets no approval request.

**Open with the operator:** DuckTyper source quota full (7 bundles, 3.38 GB of a 3 GiB admission
ceiling; PRs 183 and 185 blocked; STEPS-21); the hold-notification channel (STEPS-22); the push
channel reaches only the desktop unless Remote Control is connected (STEPS-26); earlier *Needs
Rod* items as on `origin/ops:ops/zeo-runtime/STATE.md`.

**Rulings received this session, sha-verified:** R-27 `93c6303e`, R-28 `72b2a545`, R-29
`f4a4604e` (on `origin/ops` under `ops/zeo-runtime/rulings/`), and R-30 amendment 2 `b1aafc66`.
The R-30 file was not at the stated path
`/Volumes/ZeoWork/tmp/zeo-rt/RULING-NNN-records-have-one-home-R30-amendment-2-2026-09-23.md`;
the pasted text hashed to `b1aafc66…` exactly (scratch copy
`/Volumes/ZeoWork/tmp/zeo-rt/R-30-as-pasted.md`). Landing rulings is ZEO-LEDGER's (R-30g step 3).

## Lesson (operator + elders, recorded as asked)

> **Test fakes must model context lifetime, or they hide exactly this class of bug.** PR 140's
> worker test backend returned from `OpenTransport` without keeping the context it was given; the
> real one starts SSH tunnels with `exec.CommandContext(ctx, …)`. So the test passed while the
> real worker would have lost its tunnels the instant the phase deadline's context was cancelled.
> PR 143's test backend keeps the context, as the real one does, and fails on the defective code.
> Rule for this stream: any fake standing in for something that starts processes, goroutines or
> connections from a context must retain that context and be asserted against after the call
> returns.

## Records discipline from here (R-30)

- SOWs only in `projects/zero-employee/sow/zeo-rt/`; evidence only in
  `projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-<NN>/` with `SHA256SUMS` (≤ 1 MB per file), or on
  `/Volumes/…/zeo-evidence/zero-employee/zeo-rt/` by path, size and sha256.
- Pushed only to `records/zeo-rt`; new files only; no shared files; no ruling numbers.
- Nothing new under `~/.local/share` except runtime state; scratch under `/Volumes/ZeoWork/tmp/zeo-rt/`.
- Earlier evidence under `~/.local/share/zeo-independent/claude-resume-20260922/` is left where it
  is for ZEO-LEDGER's classification (R-30g step 5). This stream stopped adding to it at this switch.
- No Python and no sow-lint: this SOW was checked by hand against
  `authoring/sow-authoring-SKILL.md`'s "Before you file" list.

Channel audit: all decisions and ruling requests this session are filed in the STEPS chain (to
STEPS-27) and from now on in this chain: **yes**. Exceptions: the operator's instructions arrived in
chat (as always), and the rulings were pasted; both are cited above by hash.

## Resume pointer

A fresh session: read this SOW, then `next_three_acts`. Durability check:
`git -C <org> branch -r --contains <this SOW's commit>` must list `origin/records/zeo-rt`.
