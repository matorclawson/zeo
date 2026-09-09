---
sow: runtime-outage-recovery
n: 3
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: operator directive 2026-09-07
supersedes: 2
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `SHIPPED`

# SOW-03: Recovered work merged and local reconciliation finished

## Resolution of SOW-02

The required reviews arrived from Operator account rodriveracom, on the exact submitted heads.
All required hosted checks passed. Both recovery PRs are merged without a policy bypass:

| Repository | PR | Reviewed head | Verified merge |
|---|---|---|---|
| org | [599](https://github.com/rodriveracom/org-zeroemployeeorg/pull/599) | 7ac0025012a519ed1d177eb94f3f36815b4106ce | c70808534828749b14ec9000212b935b4b20b523 |
| zero-employee | [84](https://github.com/rodriveracom/zero-employee/pull/84) | 6629beba73df999cd35fa23591d50e41c2376dc5 | 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7 |

`evidence/merged-pr-receipts.json` records API-observed merge objects, approval commits and check
conclusions. Runtime #84 was merged at 2026-09-07T11:49:17Z; org #599 at 11:55:43Z.
The original four recovered org tips and the seven-commit runtime tip e0949632 are verified
ancestors of their respective remote mains. Both main checkouts and the Principal checkouts
were fast-forwarded to these merges. Runtime's merge tree equals its tested reviewed tree.
This final receipt is the only new Principal-branch filing after those merges; it is committed
and published on the same continuing Principal branch, without creating another worktree.

## Final disposition

The SOW-02 counts and preservation guarantees stand: 181 old local branches removed, 74 old
extant worktrees removed after backup, and 136 missing worktree records pruned. Git connectivity
checks pass in both repositories. A final metadata pass removed 176 leftover tracking sections
for the exact retired branch names, after refusing any still-existing local ref; the enumerated
record is `evidence/retired-branch-config-cleanup.json`. Full pre-cleanup Git configurations remain
in the original local recovery archives.

The product repository has only main and the Principal recovery branch/worktree. Org also retains
the newly active DuckTyper dtp3 branch/worktree; its work was not touched. All original Git heads
are remotely preserved. The deletion patch is committed, and ignored release/model/vendor bytes
are backed up under `/Users/rodbot/code/zeroemployeeorg/recovery/20260907-runtime-outage/`.
Previously closed/superseded code and the unintegrated historical findings listed in SOW-01 remain
remotely archived, not resurrected or falsely classified as merged. Bytes that vanished unstaged
before boot remain outside what any current Git inventory can prove preserved.

## Recovered product frontier

The predecessor's Emdash source remains clean at a5a8379518017f5ddf5a79a7c74ca6b4f1203baa.
A bounded source spot-check confirmed the recovered SOW-07 observations: deterministic session
naming in `packages/core/src/services/pty/api/tmux.ts`, worktree adoption/relinking/observation in
`packages/core/src/runtimes/workspace-registry/node/scan/{scanner,observe-git}.ts`, and archive
teardown in `apps/emdash-desktop/src/core/features/tasks/node/operations/archiveTask.ts`.
This did not repeat cold-start execution or run Emdash-owned commands.

The next work starts from the recovered dogfood SOW-07, zep5 handover, terminal-identity charter,
and TMUX-ID-A SOW-06. Terminal observation and adoption planning are now on runtime main; app
console interaction, seat credential activation and the native meeting-to-effect proof remain
separate work. The temporary-worktree loss, unpushed commits, newly appearing actor and archived
nested repositories are concrete input for the proposed runtime-owned workspace inventory.

Verification remains the full local gates and exact-head hosted checks recorded in SOW-02 and
the attached merge receipts. The test-only umask 022 requirement and unchanged launchd fixture's
failure under 077 remain explicit. No source change or additional product acceptance is implied.

All decisions and ruling requests this session are filed in the SOW chain: yes.
