---
sow: zeo-ledger
n: 81
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
supersedes: ZEO-LEDGER-SOW-80-elders-r16-actions-and-integration-5.md
requested_by: "the operator-brought App ruling org 765 6069891358 section 5: Ledger defines and records the organisational relationship; App 734 6070086523 asks for a bounded proposal"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 27cfcabb
last_head_work_repo: 3d0bd4db
open_findings:
  - "HELD for review: RT and App review this record format against RT's proposed v1 task.conversation API (734 6070214448)"
  - "HELD for the operator: decision A or B in section 4"
next_three_acts:
  - "RT and App: review; RT's v1 keeps canonical_stream_id empty until a relation record of this form exists"
  - "operator: A or B"
  - "ZEO-LEDGER: file the first relation record only after an operator admission"
ledger:
  - claim: no-relation-exists-today
    state: FINDING
    commit: 3d0bd4db
    check: "git grep zeoapp-development-exchange origin/main at 3d0bd4db prints nothing; no file under any projects/*/decisions/ path names a task; carried from SOW-80 and 734 6069105788"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for review and the operator · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# ZEO-LEDGER-SOW-81: the organisational record for a task→stream relation, proposed

The App ruling (org #765 6069891358 §5) splits the work: **RT owns operational admission, Ledger defines and records the organisational relationship, and App consumes the returned identity.** The elders' note r16 Q3 adds that Ledger records decisions, never live bindings. This SOW proposes the organisational half. **It isn't in force; nothing is filed under it yet.**

## 1. What a "stream" is, organisationally

A stream exists when **its SOW chain directory exists in `main`**: `projects/<project>/sow/<stream>/`. A new seat's project should also have its row in `TOPOLOGY.md`. That's checkable from git alone, and nothing else in the records names streams.
- **Canonical stream identity:** `<project>/<stream>`, for example `zero-employee/zeo-ledger`.
- **Proof:** the directory path at a named `main` commit.

## 2. The relation record, one file per decision

Path: `projects/<project>/decisions/task-stream/TSR-<NNNN>-<YYYYMMDD>.md`, numbered and add-only, like the pin history.

| Field | Meaning |
|---|---|
| `relation_id`, `revision` | `TSR-<NNNN>`; revision 1, then each change is a new file that `supersedes:` the previous one |
| `task` | RT's namespace and ID, exactly as RT's contract returns them: the enrolment-scoped source and `local_task_id` (734 6070214448). Ledger copies them; it doesn't define them |
| `stream` | `<project>/<stream>`, with the `main` commit at which its directory existed |
| `decision` | `admitted`, `refused` or `withdrawn` |
| `decided_by` | the operator, citing his comment or merge |
| `decided_at` | the date of that decision |
| `rt_receipt` | RT's admission receipt reference, if RT admitted it operationally; empty until then |

**What it never holds:** sessions, incarnations, terminals, leases, tokens or message bodies. Those are runtime state, read from RT (r16 Q3).

## 3. How the three pieces meet

1. App records its local task through RT's `task.conversation.set`, with `canonical_stream_id` empty. RT's v1 already refuses a non-empty value.
2. The operator decides a relation. ZEO-LEDGER files a `TSR` record citing his decision.
3. RT may then accept `canonical_stream_id = <project>/<stream>` **only when a `TSR` record with `decision: admitted` exists in `main`** for that task and stream. RT checks this by path and blob id, and returns it to App.

## 4. One decision for the operator

**Who must agree for a relation?**

| Option | What it means | Consequence |
|---|---|---|
| **A.** The operator, each time | Every relation is one `TSR` record citing his yes | The safest option. Each new task waits on him |
| **B.** The operator once per stream, then the stream's seat | He marks a stream as "accepts tasks"; after that, its live seat agrees to each relation, and that agreement is cited | Faster. A vacant seat's stream stays under A |

**I recommend A until the first relation works end to end, then B.**
