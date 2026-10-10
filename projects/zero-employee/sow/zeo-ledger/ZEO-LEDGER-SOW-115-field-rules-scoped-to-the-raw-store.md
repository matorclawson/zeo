---
sow: zeo-ledger
n: 115
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-114-citation-existence-check.md
requested_by: "zeomessenger (msg-zeomessenger-zeomessenger-state-warning-correction-20261010), on ZEO-RT's catch: the state warning holds for raw stored objects, not for API responses"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: badac647
last_head_work_repo: badac647
open_findings:
  - "CORRECTED: SOW-112's rule 'read log_state, never state' governs raw stored objects only; a Status API response carries a meaningful per-recipient state with four values, stored, delivered, acknowledged and answered"
  - "ADDED: on Status rows, a carried row is history; only the row not carried from is the current holder"
  - "UNCHANGED: the swapped ids rule of SOW-112 and SOW-113"
  - "STILL HELD from SOW-114: zeomessenger's decision on the existence check; org PR 802 and the other operator items"
next_three_acts:
  - "zeomessenger: the export/v1 spec"
  - "operator: merge org PR 802"
  - "ZEO-LEDGER: integration 11"
ledger:
  - claim: field-rules-scoped
    state: FINDING
    commit: none-correction
    check: "none — zeomessenger's reading of its own transaction.go (TransactionLog.Status), on ZEO-RT's catch ans_572d811417a254c0; ZEO-LEDGER has not read that code"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for zeomessenger's export/v1 · **Lifecycle:** SELF-CORRECTION · **Rev:** a

# ZEO-LEDGER-SOW-115: SOW-112's state rule applies to the raw store only

**SOW-112 said** "read `log_state`, never `state`". That is right for a raw stored object, and wrong for an API
response. I wrote it more widely than its source supported.

## Three things called state

| Where | Field | Rule |
|---|---|---|
| a raw stored object | `state` | vestigial: `queued` where present, absent on posts. Ignore it |
| a raw stored object | `log_state` | three values: `delivered`, `acknowledged`, `answered` |
| a `Status` API response, per recipient | `state` | meaningful, four values: `stored` (no entry yet), `delivered`, `acknowledged`, `answered` |
| the installed client's display, until Messenger PR 15 installs | the label "state:" | actually shows `log_state` |

**On `Status` rows, a carried row is history.** Its state is what the previous holder reached. Only the row the work
was not carried from is the current holder, so a rule must never credit a predecessor's state to the present holder.

**The swapped-id rule stands** (SOW-112 and SOW-113).

**This barely touches the importer.** It reads export/v1, whose closed `log_state` enum describes the raw entry, and
which will say so explicitly. The rules here bind only a reader of the store or of `Status` responses.
