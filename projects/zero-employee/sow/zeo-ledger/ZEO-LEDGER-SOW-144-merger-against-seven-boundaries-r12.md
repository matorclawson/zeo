---
sow: zeo-ledger
n: 144
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-143-merge-key-outside-zeoconnect.md
requested_by: "ZEO-LEDGER's own commitment in SOW-143: check zeomerger against ZEO-RT SOW-150's seven boundaries before its first PR"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: b2e9433e
last_head_work_repo: b2e9433e
open_findings:
  - "CHECKED: zeomerger 8862a17 against ZEO-RT SOW-150's seven boundaries; five met in code, one a deployment property for ZEO-RT, one not applicable"
  - "FINDING, in the ruling, not the code: Contents write lets the merger push commits, and r11's no-bypass ruleset did not require a pull request, so a stolen merger key could push to main directly"
  - "DRAFTED: amendment 3 r12 adds require-a-pull-request to the no-bypass ruleset, the merger included, with its readback and a refused direct push by the merger; r11 superseded"
next_three_acts:
  - "Architect: review r12; operator: sign r12 instead of r11"
  - "ZEO-RT: immutable protected execution and exact egress for the merger's deployment"
  - "ZEO-LEDGER: push zeomerger once the repository exists"
ledger:
  - claim: seven-boundaries-check-and-r12
    state: SHIPPED
    commit: this-commit
    check: "none — a review against SOW-150 and a ruling draft; r12's section 5 readback and refused-push test are the behavioural checks"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the Architect's review and the operator's signature · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-144: the merger against SOW-150's seven boundaries, and r12

| Boundary (ZEO-RT SOW-150) | zeomerger 8862a17 |
|---|---|
| 1. immutable protected execution | a deployment property: the binary pinned and unwritable by `rodbot`, run as its own user. ZEO-RT's launch and custody |
| 2. distinct merger, check and source custody | met: its own key and user (decision 2); no Statuses write, so it can't post a check or an approval; no Pull requests write. **The gap is below** |
| 3. caller identity independent of client labels | met: the approval's creator is checked by numeric id, and provenance by account id, never by name |
| 4. least-permission minting and exact egress | met in code: single-repository tokens with exactly r11's permissions, wider grants discarded, one configured API host. Network egress is ZEO-RT's to fence |
| 5. class-specific adopted operation policy | met: it merges only through its decision core under r12 |
| 6. durable intent and uncertain-effect reconciliation | met: intent journaled before the call; a lost answer is reconciled by reading, with no second call |
| 7. transport-aware constrained Git publication | not applicable: the merger pushes no git objects |

**The gap, under boundary 2.** The merge endpoint needs Contents write, and Contents write can also push. r11 made the
merger the only bypass of the restrict-updates ruleset, but the no-bypass ruleset didn't require a pull request. A stolen
merger key could therefore push to `main` directly, and no code check can stop that.

**r12 closes it in the ruling:** require a pull request in the no-bypass ruleset, the merger included, with a readback
and a refused direct push by the merger in qualification.
