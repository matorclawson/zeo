---
sow: zeo-ledger
n: 43
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "elders' note r11 §2.1 to §2.3 (rodriveracom/org-zeroemployeeorg issue 734 comment 5859060346); ZEO-RT's finding on GNU Make 3.81 (issue 734 comment 5858908370)"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 2505397d
last_head_work_repo: 2abcede8
open_findings:
  - "org-zeroemployeeorg PR 752 (the Make version guard) waits for the operator's merge; gmake verify on the new main follows it"
next_three_acts:
  - "operator: merge PR 752"
  - "ZEO-LEDGER: gmake verify on main after the merge, reported on issue 734"
  - "ZEO-LEDGER: every integration PR carries gmake verify from now on"
ledger:
  - claim: gates-requalified-and-rerun
    state: SHIPPED
    commit: 7d5b8df3
    check: "evidence ZEO-LEDGER-SOW-43/gmake-verify-7d5b8df3.txt and gmake-verify-2abcede8.txt: run-org-verify-v2.sh (gmake verify, GNU Make 4.4.1, clean checkout) exit 0 in 52 s on 7d5b8df3 and 48 s on 2abcede8; the earlier reports are requalified on issue 734 comment 5859077630"
    gate: "elders' note r11 §2.1 and §2.3"
  - claim: make-version-guard-pr
    state: SHIPPED
    commit: b74f44b9
    check: "org-zeroemployeeorg PR 752: 6 lines in Makefile; Apple make 3.81 stops at Makefile:10 with zeo.make_too_old; gmake-verify-b74f44b9.txt: gmake verify exit 0 in 49 s on the PR head; gh-ledger-v8 self-test with no credential reachable: 82 cases, 0 failed"
    gate: "elders' note r11 §2.2; R-41a"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the merge of PR 752 · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-43: my R-41 gates requalified, and re-run under GNU Make 4.4.1

- **Requalified** (issue 734 comment 5859077630). The earlier "exit 0" reports for `2c2f5833`, PR 750's head `2104abb9`, and `7d5b8df3` now read **"exit 0 observed; gate validity pending re-run under supported GNU Make"**. They ran under Apple's GNU Make 3.81, which ignores `.SHELLFLAGS`.
- **Re-run with `gmake` 4.4.1,** clean checkouts, `run-org-verify-v2.sh`:

  | Head | Exit | Duration |
  |---|---|---|
  | `7d5b8df3` (`main` after PR 750) | 0 | 52 s |
  | `2abcede8` (current `main`) | 0 | 48 s |

  **Both are now proven green.**
- **The guard:** org-zeroemployeeorg PR 752 (https://github.com/rodriveracom/org-zeroemployeeorg/pull/752) adds 6 lines to `Makefile`. Any GNU Make older than 3.82 stops with `zeo.make_too_old`, which is checked on Apple's 3.81. `gmake verify` on its head `b74f44b9`: exit 0, 49 s.
- **Tools:**
  - `gh-ledger-v8` and push `v16` add one org-repo branch pattern, `zeo-ledger/org-fix-<slug>`, for elder-directed shared-file fixes like this one. Self-test with no credential reachable: 82 cases, 0 failed.
  - Every integration PR from now on carries `gmake verify`.
