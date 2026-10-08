---
sow: zeo-ledger
n: 74
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
requested_by: projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-73-migration-on-pr788-and-the-linter-pr.md
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/merge-all-20261008/wt-symfix
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4bf3885b
last_head_work_repo: 70d13bb8
open_findings:
  - "HELD for the operator's merge of org PR 790, which unblocks every push from main"
  - "still open from SOW-72: zero-employee PR 232 and a new zeo pin; branch deletions; DuckTyper's relocation; zeoconnect's add-only revisions file, ready on its seat's branch"
next_three_acts:
  - "operator: merge org PR 790, then zero-employee PR 232"
  - "zeoconnect: push zeoconnect/records-add-only-20261008 once main is clean; ZEO-LEDGER integrates it"
  - "ZEO-LEDGER: gate main after 790; the branch deletions once the route is settled"
ledger:
  - claim: pr788-merged-main-green
    state: FINDING
    commit: 5796df98
    check: "run-gate-v6.sh org on main 5796df98 under dt-host-lock@3dee9416: exit 0 in 49 s, 12 ok, 0 FAIL"
  - claim: symlink-fix-pr790
    state: FINDING
    commit: 70d13bb8
    check: "the installed hook binary zeo-org-governance --preflight-only refuses main 5796df98 with symlink input is not admitted and passes 70d13bb8; run-gate-v6.sh org on 70d13bb8: exit 0 in 51 s"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for the operator · **Lifecycle:** SELF-CORRECTION · **Rev:** a

# ZEO-LEDGER-SOW-74: PR 788 is merged, and my import blocked every push; PR 790 fixes it

- **The operator merged org PR 788 as `5796df98`.** The R-41 gate on that `main` is green.
- **My failure:** the profrodai import kept file modes byte-identical. So profrodai's root `AGENTS.md` and `CLAUDE.md`, which were symlinks, landed as mode 120000 at `projects/profrodai/corpus-root/AGENTS.md.txt` and `CLAUDE.md.txt`. Both dangle, because the import renamed their targets. **The org pre-push preflight admits only the four root compatibility links, so it blocked every branch cut from `main`.** The zeoconnect seat reported it, and didn't bypass the hook.
- **Why my checks missed it:** `gmake verify` doesn't run the pre-push preflight, and I never ran that binary on the candidate. From now on, every integration head also runs `zeo-org-governance --preflight-only` before its PR.
- **The fix, org PR 790** (`zeo-ledger/org-fix-profrodai-symlinks` @ `70d13bb8`): two mode changes, 120000 to 100644, with the **same blobs**. Each file now holds exactly its old target path, so no byte is lost. The preflight refuses `main` and passes the fix, and the gate is green. It was pushed with `api-push-modefix-v1.sh`, which accepts only mode changes with unchanged blobs.
- **zeoconnect:** #785 merged its in-place edit before my request arrived. The seat has prepared an add-only `zeoconnect-production-01-server-20261008-revisions.md`, indexing all four states of the record by commit, blob and sha256. That's the right shape, and it's to be pushed once `main` is clean.
