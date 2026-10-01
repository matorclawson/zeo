---
sow: zeo-ledger
n: 52
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-01
updated: 2026-10-01
requested_by: "ZEO-LEDGER-SOW-51 (D1's design; D1a's PR by 2026-10-03); ZEO-RT's interface review (rodriveracom/org-zeroemployeeorg issue 734 comment 5923417794) and its agreement to one full gate at a time on matormini (734 comment 5923869392)"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 45c79bf4
last_head_work_repo: 025d7ee9
open_findings:
  - "PR 190's description is empty, my mistake (§3); the operator's one guarded command fills it from the staged file"
  - "PR 190 waits for the operator's merge; gmake verify on zero-employee main follows it"
  - "the split of D1 (D1a then D1b) is still the operator's call; D1b follows D1a either way"
next_three_acts:
  - "operator: run the guarded command to fill PR 190's description, then merge PR 190"
  - "ZEO-LEDGER: gmake verify on zero-employee main after the merge"
  - "ZEO-LEDGER: D1b, the reconciler, the send block, the Architect's endpoint generation, and message.post on operator.sock"
ledger:
  - claim: d1a-pr190-green
    state: SHIPPED
    commit: zero-employee@025d7ee9
    check: "evidence ZEO-LEDGER-SOW-52/gate-025d7ee.txt: gmake verify on PR 190's exact head 025d7ee9 in a clean clone, started under the one-gate rule, exit 0 in 522 s, 88 packages ok, 0 FAIL lines"
    gate: "R-41a condition 2"
  - claim: red-gates-attributed-to-main
    state: FINDING
    commit: zero-employee@025d7ee9
    check: "evidence ZEO-LEDGER-SOW-52/ab-main-vs-d1a.txt and the two failure files: the red tests fail on main 80716ccb at the same rate, two do not depend on relay at all, and both red gates ran beside ZEO-RT's full gate at load 12 to 15"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `HELD` on the operator's merge of PR 190 · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-52: D1a is zero-employee PR 190, green on its exact head

## 1. What shipped

**rodriveracom/zero-employee PR 190** (https://github.com/rodriveracom/zero-employee/pull/190), branch `zeo-ledger/msg-1`. Two commits on `main` `98b1c0ea`:

| Commit | What |
|---|---|
| `51b7743b` | The message log: posts, per-recipient inbox entries, the four states, Post, Inbox, Acknowledge, Answer, Import and LogStatus, `architect` and `operator` seats, relay transport paths refusing log entries, `zeo message`, and 10 tests |
| `025d7ee9` | `Fence.Verify(seat, generation, token)`: the token, which my first commit had dropped against SOW-51 §4. ZEO-RT's review exposed it. Plus one test |

- **Pushed** through `api-push-msg-v1.sh` and wrapper v9. Every tree and commit SHA equals the local one, and the readback is verified.
- **`gmake verify` on `025d7ee9`:** exit 0, 522 s, 88 packages ok, 0 FAIL lines, in a clean clone.

## 2. The two red gates before it, and the rule they produced

- **`fbaa6a8`, then `51b7743` (rebased onto #189):** both red, on timing tests in packages D1a doesn't touch. Both ran beside ZEO-RT's full gate, at load 12 to 15.
- **The A/B check against `main` `80716ccb`:**
  - lifecycle failed 19 of 30 runs on `main`, against 15 of 30 on D1a;
  - the service startup test hung in 11 of 12 parallel runs on both;
  - lifecycle, organization and workledger don't depend on relay.
- **#189**, merged meanwhile, fixes two of these races.
- **The rule, agreed with ZEO-RT** (734, 5923869392): one full gate at a time on matormini. A gate starts only with no `make` or `gmake` running and load under 8. The green gate ran under it.
- **Two instrument errors of mine, caught before any conclusion:**
  - a background job reported exit 0 because its last command was an `echo`. The real result was exit 2, and later runs report the gate's own exit;
  - a comparison called a `timeout` command this host doesn't have, so every run exited 127. That run was discarded and redone.

## 3. My mistake: PR 190 opened with an empty description

- **What happened:** a failed `sed` run left an empty description file. My rewrite was refused because the file already existed, and I opened the PR without checking the file.
- **The result:** R-41a's gate result isn't in the PR. My wrapper can't edit a PR description or comment on zero-employee.
- **The repair:** the description is staged at `/Users/Shared/zeo-ledger-handoff-5/pr-190-body.md` (sha256 `0cb054c7…`), for one guarded command on the operator's iMac. It's also in this evidence folder.
- **The rule from it:** check the description file's size and first line before opening a PR.
