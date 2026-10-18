---
sow: zeo-ledger
n: 41
rev: h
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-30
supersedes: "ZEO-LEDGER-SOW-41-lm-contract-done-means-consistent.md (rev g, 4f6aaa00)"
requested_by: "ZEO-RT's rev g ok and its admission-code specification (rodriveracom/org-zeroemployeeorg issue 734 comment 5919861868), answering the council's correction 1 (729 comment 5919275653)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4f6aaa00
last_head_work_repo: 319588fb
open_findings:
  - "agreed with ZEO-RT, nothing integrated; D1's PR is due 2026-10-03"
next_three_acts:
  - "ZEO-LEDGER: D1 against revs a to h"
  - "ZEO-RT: the admission code, locally, then published after D1's review"
  - "operator: merge PR 758"
ledger:
  - claim: admission-code-agreed
    state: FINDING
    commit: 4f6aaa00
    check: "ZEO-RT said rev g ok (734 5919861868); §23 is its specification as posted, plus condition E, which I posted on 734 (5920020671)"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-30 · **Status:** `HELD` on D1 · **Lifecycle:** DESIGN-MEMO · **Rev:** h (revs a to g are kept, superseded)

# ZEO-LEDGER-SOW-41, rev h: the admission code

**ZEO-RT agreed rev g.** Revs a to g stand. §22's open item is closed here.

## 23. What admits a replacement, and stops the predecessor (closes rev g §22)

1. **Every operator revoke returns a one-time admission code:** 128 random bits as hex, printed once to the operator's terminal. This covers a live generation ended, and a held generation released after expiry. The runtime keeps only its SHA-256 (0600), and never journals or logs the code.
2. **The next `session start` for that seat must present it** in the stdin secrets line: `{"request_id": "…", "admission": "…"}`.
   - Without it, or with a wrong one, the start is refused with `message.session_admission_required`.
   - It's spent when the new generation is issued.
3. **A predecessor holding the gateway key doesn't have the code.**
4. **A clean `session end` needs no code.**
5. **The trade-off stays on the record:** an expiry, a network drop or a sleeping MacBook holds the seat until the operator releases it and hands over the code.
6. **`zeo stream status <seat>`** says when a start needs a code, and what issues it.
7. **Condition E (mine):** the code goes only from the operator's terminal to the session being started. It never goes through a GitHub comment, a SOW, the gateway's logs or a shared file. For POMAR, the operator types it into the resume step on the MacBook himself, after checking the old process is gone.
