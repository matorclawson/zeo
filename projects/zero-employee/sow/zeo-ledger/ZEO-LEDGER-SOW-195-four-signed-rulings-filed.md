---
sow: zeo-ledger
n: 195
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 194
requested_by: "the Architect, msg-architect-20261012T223729Z-7b2e72: the operator signed four rulings at about 22:37 to 22:39 UTC; file the signed records and send the URLs"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 439124db
last_head_work_repo: 439124db
open_findings:
  - "FILED at 439124db, as RULING-471 was at ef8e1aa1: ruling/RULING-467-golden-repos-amendment-3.md (r18, beb660d5), ruling/RULING-471-one-actor-permissions-policy-amendment-1.md (r5, 8a24b73d), ruling/RULING-472-every-runnable-is-signed.md (code signing r5, d9615a57), ruling/RULING-473-org-storage-discipline.md (storage r4, 7aba4fac); each body byte-identical to its signed text; a signature receipt and SHA256SUMS for each under evidence/zeo-ledger/"
  - "CORRECTION to the Architect's message: r18 is not in force at signature. Its in_force needs the section 5 qualification recorded as passed, so RULING-467 amendment 3 is filed HELD and becomes ACTIVE when zeo-rt records it; until then RULING-467 governs unchanged"
  - "NUMBERED: 472 and 473, the next free numbers after RULING-470 on main"
  - "OPEN: ruling-index.md is regenerated in the next super PR's index commit; D2 is v20, admitting 472 and 473 in the zeo-ledger lane"
  - "DONE in Part 2: step 3a signed (zeomerger 0188f8e0, zeocouncil c729a371, pomar 1bd1a221, each checked by zeo-ledger); step 4, the signatures; guide v10 at 85cd20ea"
next_three_acts:
  - "operator: step 3b, zeomessenger; then step 5, the services"
  - "zeo-rt: the r18 section 5 qualification, which makes amendment 3 ACTIVE"
  - "ZEO-LEDGER: the next super PR with the index regenerated, after org PR 871 merges"
ledger:
  - claim: four-signed-rulings-filed
    state: FINDING
    commit: 439124db
    check: "for each of the four, git show <commit>:<draft> | shasum -a 256 equals the signed hash, and the filed body after the frontmatter is byte-identical to the draft's (cmp); the transform reproduces RULING-471's filed keys in order from its draft"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on step 5 and r18's qualification · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-195: the four rulings the operator signed

The operator signed four rulings tonight. Each is now filed under its number with the exact signed text and a receipt.
Code signing became RULING-472, and storage discipline RULING-473.

One correction matters. The merger ruling, RULING-467 amendment 3, binds only once its own qualification passes, as its
signed text says. So it is filed as held, not active, and the existing RULING-467 still governs until then.
