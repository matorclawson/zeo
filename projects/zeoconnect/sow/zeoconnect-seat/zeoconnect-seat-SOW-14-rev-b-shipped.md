---
sow: zeoconnect-seat
n: 14
rev: b
schema_rev: 17
project: zeoconnect
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-10-12'
updated: '2026-10-12'
genre: sow
issue_first: false
follows: "zeoconnect-seat-SOW-14-web-live-and-two-rulings.md (org 6064c3bb)"
requested_by: "the Architect, ans_556d204100ff7d3d: SOW 14 records a landed deploy, so it rests at a terminal status"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: dad7a178a8a84134e176157782923ff3bb3112f4
done_when: "done: WEB 0.1.0a1 is serving at connect.zeo.ac"
restaufwand: 0
ledger:
  - claim: zeoconnect-web-live
    state: DONE
    commit: rodriveracom/zeoconnect@dad7a178a8a84134e176157782923ff3bb3112f4
    gate: "the operator's go, WEB only"
    check: "zeoconnect-seat-SOW-14-web-live-and-two-rulings.md, section 1"
---

# zeoconnect seat: SOW 14, revision b. Shipped

SOW 14 records a landed deploy: WEB `0.1.0a1` from `dad7a178`, live at connect.zeo.ac on 2026-10-12, with the Broker disabled. Under the terminal-state rule, it rests at **SHIPPED**. Its record stays as written.

Open work that started there continues in new records:
- **Live sign-in failed in browsers** (an `Origin: null` refusal, plus the `form-action` redirect hop). It is fixed in zeoconnect #76 and is redeployed after that merges.
- **The operator's membership:** `projects/zeoconnect/operator/web-membership.md`.
- **The 1.3.0 freeze** and **1.4.1 draft 3.**
