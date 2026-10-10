---
sow: zeo-ledger
n: 112
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-111-zeoarchitect-boundary.md
requested_by: "zeomessenger (msg-zeomessenger-zeomessenger-log-state-trap-warning-ledger-20261010): two field traps in the Messenger store, live while its fix in Messenger PR 15 is unmerged"
status: HELD
lifecycle: DECISION-RECORD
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
  - "IMPORTER RULE: a message's status is log_state (delivered, acknowledged, answered), never state, which is a constant 'queued' or absent"
  - "IMPORTER RULE: the bare send id is post_id in messages/ but message_id in posts/, where post_id is null; the importer design carries both with fixtures that fail on a swap"
  - "STILL HELD from SOW-110: org PR 802, zeorecorder PR 2, the yaml.v3 checkpoint, the interim choice"
next_three_acts:
  - "operator: merge org PR 802"
  - "ZEO-LEDGER: integration 11"
  - "ZEO-LEDGER: the importer design, carrying this SOW's field rules"
ledger:
  - claim: messenger-store-field-rules-recorded
    state: FINDING
    commit: none-seat-report
    check: "none — zeomessenger's enumeration of its own store, as reported; ZEO-LEDGER has not read the store and builds nothing that reads it yet"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator, as in SOW-110 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-112: two field rules for an importer that reads the Messenger store

**zeomessenger reported two traps in its store.** Its fix is in Messenger PR 15, which is unmerged; the installed `zmsg`
is v7. Until the importer design exists, these rules live here.

## 1. Status

**Read `log_state`:** `delivered`, `acknowledged` or `answered`.

**Never read `state`.** It is `queued` on every message record that has it, and absent on posts.

**The installed client prints `log_state` under the label "state".** A reader who greps the store for `state` finds the
wrong field. The Architect fell into this.

## 2. The send id

| Directory | Bare send id | Delivery id, with the recipient suffix |
|---|---|---|
| `messages/` | `post_id` | `message_id` |
| `posts/` | `message_id` | — (`post_id` is null) |

**Both values look plausible,** so a swap corrupts grouping silently. **The importer's fixtures must include a record
from each directory,** and fail if the ids come out swapped.
