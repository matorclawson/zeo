---
sow: zeo-ledger
n: 145
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-144-merger-against-seven-boundaries-r12.md
requested_by: "the Architect (msg-architect-actor-policy-v1-zeo-ledger), on the operator's ask for one structured permissions policy by actor: does section 3 conflict with a standing ruling, and is it one ruling or an amendment"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 82fed825
last_head_work_repo: 82fed825
open_findings:
  - "CONFLICT 1: RULING-467's conformance, every automated write in a matorclawson fork and the only PRs into gold the Architect's batches, against the proposal's baseline of own branch and own PR; recommended reading: own branch on the seat's fork, opening fork-to-gold PRs, which amends that sentence explicitly"
  - "CONFLICT 2: RULING-467's operator-merges rule stands until amendment 3 r12 is signed, so the merger row depends on it"
  - "CONFLICT 3: R-36l keeps release tags on the fork as an automated act; the proposal's operator-only tag row contradicts it unless restricted to gold or R-36l is amended"
  - "NO CONFLICT on records: zeo-ledger's records lanes match D2 v14"
  - "FORM recommended: one new actor-policy ruling naming exactly what it amends in RULING-467, depending on amendment 3 for the merger, not folded into amendment 3"
  - "NOTED: seats pushing branches to gold as matorclawson today already departs from RULING-467; the policy should name the transition"
next_three_acts:
  - "operator: rule on the policy's section 3, then ZEO-LEDGER drafts the ruling"
  - "operator: sign r12 and the storage ruling r2; the pending repositories"
  - "zeo-rt and the Architect: actors.yaml and the generator"
ledger:
  - claim: actor-policy-reading
    state: SHIPPED
    commit: none-mailbox-act
    check: "none — a reading of RULING-467 (origin/main ruling/RULING-467-golden-repos.md) against the Architect's proposal v1, answered in ans_685a307667af320e"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's ruling on the policy · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-145: one actor policy, against the standing rulings

**The operator wants one structured permissions policy by actor.** Some seats can't open PRs; others can do anything.
The Architect proposed one `actors.yaml`, from which GitHub rules, ZEOconnect roles and every seat's settings are
generated.

**Against RULING-467, which is in force:**

| Proposal | RULING-467 | Reading |
|---|---|---|
| every seat pushes its own branch and opens its own PR | automated writes land in forks; the only PRs into gold are the Architect's batches | own branch **on the seat's fork**, opening fork-to-gold PRs. That amends the batch sentence explicitly, as the operator's direction today and r12 section 5 already point |
| only the merger merges | only the operator merges | holds once amendment 3 r12 is signed; until then, the operator |
| only the operator tags | R-36l: release tags on the fork, as an automated act | restrict the row to gold, or amend R-36l |
| zeo-ledger pushes records lanes | D2 v14 lanes | no conflict |

**Form:** one new ruling that names exactly what it amends in RULING-467, and depends on amendment 3 for the merger.
Amendment 3 is the merger's text, cleared through r12, and should not be reopened for a policy table.

**Today's practice** of seats pushing branches to gold as `matorclawson` already departs from RULING-467, whose lock
waits for the forks. The policy should name the transition rather than bless it.
