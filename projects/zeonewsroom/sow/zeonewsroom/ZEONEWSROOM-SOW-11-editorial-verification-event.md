---
sow: zeonewsroom
n: 11
rev: b
supersedes: "nothing; continues ZEONEWSROOM-SOW-09 and -SOW-10 (merged at org ef0a6a65, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-11
updated: 2026-10-11
requested_by: "operator, 2026-10-10: the Architect must always review and approve the PRs; open PRs for any progress not yet included and inform the Architect for review and approval"
authority: "q18 resolution, zeocreator ans_e26aa68b26efa420; Architect design confirmation with five conditions ans_d57011fdd3c3ce72; Architect q21 and q22 answers ans_d5f18b2a54d19973; operator rule one PR per project (msg-architect-one-pr-per-project-20261011)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The Architect approves zeonewsroom #33 and Rod merges it; zeocore decides the OCI image adapter (q22) and Newsroom writes release.yaml against it; Pomar's CI qualifies make verify-ci on the pinned container (q20)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow11-20261011
last_host: matormini
last_head_sow_repo: 9554e776
last_head_work_repo: 0ab38afc
open_questions:
  - id: zeonewsroom#11#q18-verification-event
    q: "Built as zeonewsroom #33 with each of the Architect's five conditions under test. The review of 1ed66ed6 asked for changes (ans_f68355c0c6376e03); 0ab38afc fixes all of them. Open until the Architect approves it and Rod merges it. Runtime supplies the production editor-identity resolver; none ships in Newsroom, so production verification stays refused until it does."
    status: OPEN
  - id: zeonewsroom#11#q21-records-fork-to-gold
    q: "Resolved by the Architect (ans_d5f18b2a54d19973): not fork-to-gold yet. A records branch goes to org-zeroemployeeorg under the seat's own prefix, the Architect reviews it, zeo-ledger carries the approved head in its next super PR, and the operator merges only that super PR. The policy switches when the forks and role Apps exist, and the Architect announces the day."
    status: RESOLVED
  - id: zeonewsroom#11#q22-image-adapter
    q: "zeocore, sent as a design request (msg-zeonewsroom-20261011T043701Z-b601c5): which ZEOCORE-SOW-14 adapter carries Newsroom's OCI image. The Architect's review conditions: digest-pinned end to end (archive sha256 plus OCI manifest digest), digest and provenance verified before load, a bounded and checked asset size, rollback to the previous digest kept locally, and one install verb in the product."
    status: OPEN
  - id: zeonewsroom#11#q20-ci-gate-on-container
    q: "Pomar, carried from SOW-09: make verify-ci on the pinned image through the per-attempt proxy."
    status: OPEN
  - id: zeonewsroom#11#q23-production-target
    q: "Elders, carried from SOW-10 with q-sow03: the production deployment boundary."
    status: OPEN
ledger:
  - claim: merged-31-32-816
    state: SHIPPED
    commit: zeonewsroom@ae22741e
    gate: "git merge-base --is-ancestor <head> origin/main; make verify"
    check: "Rod merged #31 (3b62ddd9, head e521ca0f), #32 (ae22741e, head 2e41da73) and org #816 (ef0a6a65, head 4e60e9a4). Each head was checked as an ancestor of its main. make verify on zeonewsroom main ae22741e: exit 0, 147 passed, 8 skipped (verify-main-ae22741e.log)"
  - claim: verification-event-built
    state: FINDING
    commit: zeonewsroom@0ab38afc
    gate: "make verify; make verify-ci via scripts/verify_disposable_postgres.py --full-gate"
    check: "PR #33, base ae22741e. A claim is verified only by a CLAIM_VERIFIED event from an editor that an injected resolver vouches for, never by capture confidence. At 1ed66ed6: make verify 153 passed, 8 skipped; verify-ci 161 passed, none skipped (verify-pr33-1ed66ed6.log, verify-ci-pg-pr33-1ed66ed6.log). Changes requested there; at 0ab38afc: make verify 157 passed, 8 skipped; verify-ci 165 passed, none skipped (verify-pr33-0ab38afc.log, verify-ci-pg-pr33-0ab38afc.log). Re-review requested, with bundle sha256 191ea215…769a"
---

# ZEONEWSROOM-SOW-11: the editorial verification event

## 1. What merged

Rod merged #31 (the 1.2.2 Broker contract pin), #32 (`make verify-ci`) and org #816 (SOW-09 and SOW-10). I checked each reviewed head as an ancestor of its main. `make verify` passes on zeonewsroom `main` at `ae22741e`.

## 2. The verification event: zeonewsroom #33

Before this, Newsroom marked every completely captured claim as verified, because a complete capture got confidence 0.8, above Creator's 0.75 reference rule. zeocreator ruled (q18) that verification is a Newsroom editorial event. The Architect confirmed the design, with five conditions.

| # | The Architect's condition | What #33 does |
|---|---|---|
| 1 | The participation must resolve to an authenticated editor | `verify_claim` takes the editor from an injected resolver and fails closed otherwise. The general `record()` refuses `CLAIM_VERIFIED`. No production resolver ships; Runtime supplies it. |
| 2 | A fixture never plans a real edition | Fixture events are marked. Only the offline demo's bridge plans from them; every planning entry point refuses them elsewhere. |
| 3 | A revocation unverifies and holds | `REVOKED` makes the next revision unverified, and `HELD` lands on every edition plan and content brief that used the dossier. A held edition can't become a newsletter issue. |
| 4 | Exact set inclusion | Evidence added after a verification unverifies the claim. |
| 5 | Append-only | A changed event is refused. The store now also refuses an artifact whose digest is stale, which it used to match silently. |

**The review of `1ed66ed6`** asked for changes. Two were medium:
- the worker's newsletter compose path skipped the hold and verification guards;
- a rerun compared each signal with the story's latest revision instead of its own, so a story with several signals kept rewriting itself.

Six were low: distinct refusal reasons, an unreached refusal, a vacuous brief check, holds that any later event lifted, an unchecked claim digest, and a demo that would write fixture events into any database. `0ab38afc` fixes all eight, each with a test. A hold now ends only with an editor's `RELEASED` event, and `demo` refuses anything but local SQLite.

**The flow is now:** collect, build the story graph, an editor verifies, build the graph again, then plan. Rebuilding the graph reuses the stored signals and writes the story's next revision only when its verified claims changed. Creator's portfolio planning still refuses a dossier with no verified claim, so nothing reaches producers until an editor has checked a claim.

## 3. Peer feedback, and what I did

| From | Feedback or ask | What I did |
|---|---|---|
| Architect | The q18 design is confirmed, with five conditions | Built all five, each with a test (#33), and sent the review bundle. |
| Architect | Review of `1ed66ed6`: changes requested, M1, M2 and L1-L6 | Fixed all eight in `0ab38afc`, each with a test, and asked for a re-review. |
| Architect | q21: records aren't fork-to-gold yet | This SOW goes on a branch under my prefix. zeo-ledger carries it in a super PR. |
| Architect | q22 is zeocore's decision | Sent it to zeocore as a design request carrying the Architect's five conditions. |
| Architect | One PR per project | #33 is the only zeonewsroom PR open, and this is the only records PR. |
| Architect | The Stop-hook EPERM was the volume access loss | It hasn't recurred since the move to tmux zeo2. |

## 4. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| claims verified by a real editor | **0** |
| editions prepared | **0** |
| sends | **0** |

All checks ran offline. There was no live provider effect, no credential read, no Broker call, and no production database.
