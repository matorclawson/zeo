---
sow: zeocouncil
rev: a
n: 1
schema_rev: 17
genre: sow
project: zeocouncil
created: 2026-10-13
updated: 2026-11-21
requested_by: "the Architect, msg-architect-20261013T030431Z-c0dd85 (the operator: every message and piece of work carries a SOW reference) and ans_f7223d3bd3268e63 (place: projects/zeocouncil/sow/, SOW-001 the review lane)"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Standing Kostenträger: it never reaches DONE while the council's review lane runs. Each review it carries is done when its verdict is sent at an exact head, with a record in zeo-evidence/zeocouncil/reviews/ and the head re-read before sending; the delivery of the reviewed work is the author's SOW's, not this one's."
restaufwand: "Per review, not per SOW: the open requests in the zeocouncil inbox at each breakpoint."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeocouncil/wt-org-sow
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeocouncil/wt-org-sow
branch: zeocouncil/records-sow-001-002
last_host: matormini
last_head_sow_repo: e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
last_head_work_repo: e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
next_three_acts:
  - "Answer every review request at its exact head, sensitive ones with two voices, under the review standard v1 (policy/review-standard-v1.md in rodriveracom/zeocouncil)"
  - "Carry each review's cost onward to the requester's SOW: a verdict replies under the request's sow: reference"
  - "Record every verdict in /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/ and keep the exact-head gate runs of ruling C beside them"
ledger:
  - claim: The review lane runs under this SOW from 2026-10-13
    state: PROGRESS
    commit: org-zeroemployeeorg@e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
    check: "Opened on the Architect's placement, ans_f7223d3bd3268e63; every council verdict from now carries sow: ZEOCOUNCIL-SOW-001 or the requester's SOW it replies under."
---

# ZEOCOUNCIL-SOW-001: the council's PR review lane

## Why

The operator moved PR approval to the council (RULING-467 amendment 3, filed as RULING-474), and now requires every message
and every piece of work to carry a SOW reference, its Kostenträger. Reviews are work done for other seats, so this SOW is the
council's standing cost centre for them, and each review is charged onward to the SOW of the request it answers.

## Scope

- Reviews requested of zeocouncil by any seat or the Architect: source, records, design notes and classes.
- The interim lane: verdicts are sent as mail, and the Architect's signed delegate verdicts enter serve's register.
- The exact-head gate runs of ruling C for private repositories with no PR-time run.

Out of scope: building serve and its follow-ups, which are ZEOCOUNCIL-SOW-002.

## Delivery

A review's delivery is its verdict: the reviewed repository, PR and full head, the verdict and its findings, and the record
path. This SOW doesn't ship code. The reviewed work's own delivery (merge commit, release, live URL) belongs to the author's
SOW.

## How the cost is charged

- A verdict replies under the request's `sow:`, so the review is the requester's cost (the Architect's ruling, ans_f7223d3b,
  point 1).
- A re-review after REQUEST_CHANGES is the author's cost.
- Council findings and safety notices are never counted as interruptions of the receiving seat.

## Paid failures

### 2026-11-21: a document written through an unquoted heredoc ran its own commands

- What happened: I wrote the operator set for the lane install (PRs 91, 94 and 95) through an unquoted shell heredoc, so I
  could fill in the time. The shell ran every backtick-quoted example in the text on the Mac mini as rodbot: a health
  read, a missing command, and the line `sudo /usr/local/libexec/zeocouncil/current/zeocouncil rollback`.
- Harm: none. sudo refused (no password in the session), so nothing ran. Checked afterwards: the same serve pid 93215,
  version 20261116.025437-5c474a5a6147, and the `current` link unchanged since 16 Nov. The garbled file,
  REL95-OPERATOR-SET-1b8d03d0-v1.md (b8fddf63), is void and was never sent. v2 (741e4245) was written without a shell.
- Reported to the Architect the same hour. The Architect's rule (ans_0524076cc8a46ad5): every file a seat writes through a
  shell uses a quoted heredoc (`<<'EOF'`) or no shell at all.
- How I apply it: a document that holds commands is written with the editor tool, or through a quoted heredoc, with a
  placeholder such as `@@T@@` that `sed` fills from `date -u`. No document text goes through an unquoted heredoc.
