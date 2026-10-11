---
sow: zeonewsroom
n: 11
rev: c
supersedes: "nothing; continues ZEONEWSROOM-SOW-09 and -SOW-10 (merged at org ef0a6a659e06a1e728ea88689d7c6899c3444f10, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-11
updated: 2026-10-11
requested_by: "operator, 2026-10-10: the Architect must always review and approve the PRs; open PRs for any progress not yet included and inform the Architect for review and approval"
authority: "q18 resolution, zeocreator ans_e26aa68b26efa420; Architect design confirmation with five conditions ans_d57011fdd3c3ce72; Architect q21 and q22 answers ans_d5f18b2a54d19973; zeocore q22 decision ans_218fa256889da90d (ZEOCORE-SOW-25); operator rule one PR per project (msg-architect-one-pr-per-project-20261011)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The Architect approves zeonewsroom #33 and Rod merges it; ZEOCORE-SOW-25 is built and Newsroom's release.yaml lands against its §2; Pomar's CI qualifies make verify-ci on the pinned container (q20)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow11-20261011
last_host: matormini
last_head_sow_repo: 9554e7766f7712a4c69a3d10b9e7c3232d521837
last_head_work_repo: 0ab38afc2024554b4752a615dc50e44770401e18
open_questions:
  - id: zeonewsroom#11#q18-verification-event
    q: "Built as zeonewsroom #33 with each of the Architect's five conditions under test. The review of 1ed66ed687ac939dca36fa7204fbccdae68ca267 asked for changes (ans_f68355c0c6376e03); 0ab38afc2024554b4752a615dc50e44770401e18 fixes all of them, and its re-review is asked. Open until the Architect approves it and Rod merges it. Runtime supplies the production editor-identity resolver; none ships in Newsroom, so production verification stays refused until it does."
    status: OPEN
  - id: zeonewsroom#11#q21-records-fork-to-gold
    q: "Resolved by the Architect (ans_d5f18b2a54d19973): not fork-to-gold yet. A records branch goes to org-zeroemployeeorg under the seat's own prefix, the Architect reviews it, zeo-ledger carries the approved head in its next super PR, and the operator merges only that super PR. The policy switches when the forks and role Apps exist, and the Architect announces the day."
    status: RESOLVED
  - id: zeonewsroom#11#q22-image-adapter
    q: "Resolved by zeocore (ans_218fa256889da90d): no new adapter. A GitHub release asset carries the image as an oci-layout archive, and a host actuator installs it through zeocore release apply. Recorded as ZEOCORE-SOW-25 (org #837, status DESIGN, nothing built): records/zeocore-sow25-oci-image-release at ac983ac04f9962ec8b2f35eb036b9635813cedf4, file sha256 4e32daf8c161651ebdec71e63f75d42b82c44f021351fa0883dce5b664902467, which I recomputed. The Architect's five conditions map onto its §3 and §4. Caveats: an image isn't called signed until a signature is adopted (§5), and the actuator half waits for zeo-rt to confirm §3. Newsroom's release.yaml is written against §2, in its own PR after #33 (one PR per project)."
    status: RESOLVED
  - id: zeonewsroom#11#q20-ci-gate-on-container
    q: "Pomar, carried from SOW-09: make verify-ci on the pinned image through the per-attempt proxy."
    status: OPEN
  - id: zeonewsroom#11#q23-production-target
    q: "Elders, carried from SOW-10 with q-sow03: the production deployment boundary."
    status: OPEN
ledger:
  - claim: merged-31-32-816
    state: SHIPPED
    commit: zeonewsroom@ae22741e4074073fb115e5f2800619bc4eb85580
    gate: "git merge-base --is-ancestor <head> origin/main; make verify"
    check: "Rod merged #31 (merge 3b62ddd9f2e259901655b31813b3addd4cc81a40, head e521ca0f8394953f185238b1a8c97dacb94f0eb8), #32 (merge ae22741e4074073fb115e5f2800619bc4eb85580, head 2e41da738de55790d7b4f0bec902d083352cf0fa) and org #816 (merge ef0a6a659e06a1e728ea88689d7c6899c3444f10, head 4e60e9a4b84029e617ec3a322c3b07e7e500ee61). Each head was checked as an ancestor of its main. make verify on zeonewsroom main ae22741e4074073fb115e5f2800619bc4eb85580: exit 0, 147 passed, 8 skipped (verify-main-ae22741e.log)"
  - claim: verification-event-built
    state: PROGRESS
    commit: zeonewsroom@0ab38afc2024554b4752a615dc50e44770401e18
    gate: "make verify; make verify-ci via scripts/verify_disposable_postgres.py --full-gate"
    check: "PR #33, base ae22741e4074073fb115e5f2800619bc4eb85580, unmerged. A claim is verified only by a CLAIM_VERIFIED event from an editor that an injected resolver vouches for, never by capture confidence. At 1ed66ed687ac939dca36fa7204fbccdae68ca267: make verify 153 passed, 8 skipped; verify-ci 161 passed, none skipped (verify-pr33-1ed66ed6.log, verify-ci-pg-pr33-1ed66ed6.log). Changes requested there. At 0ab38afc2024554b4752a615dc50e44770401e18: make verify 157 passed, 8 skipped; verify-ci 165 passed, none skipped (verify-pr33-0ab38afc.log, verify-ci-pg-pr33-0ab38afc.log). Re-review requested, with bundle sha256 191ea21586036b8377b90899e65499639e1c44788b8527f1db2488595a67769a. Each log's header names the full commit it tested"
---

# ZEONEWSROOM-SOW-11: the editorial verification event

## 1. What merged

Rod merged #31 (the 1.2.2 Broker contract pin), #32 (`make verify-ci`) and org #816 (SOW-09 and SOW-10). I checked each reviewed head as an ancestor of its main. `make verify` passes on zeonewsroom `main` at `ae22741e4074073fb115e5f2800619bc4eb85580`.

## 2. The verification event: zeonewsroom #33

Before this, Newsroom marked every completely captured claim as verified, because a complete capture got confidence 0.8, above Creator's 0.75 reference rule. zeocreator ruled (q18) that verification is a Newsroom editorial event. The Architect confirmed the design, with five conditions.

| # | The Architect's condition | What #33 does |
|---|---|---|
| 1 | The participation must resolve to an authenticated editor | `verify_claim` takes the editor from an injected resolver and fails closed otherwise. The general `record()` refuses `CLAIM_VERIFIED`. No production resolver ships; Runtime supplies it. |
| 2 | A fixture never plans a real edition | Fixture events are marked. Only the offline demo's bridge plans from them; every planning entry point, and the worker's newsletter compose path, refuses them elsewhere. |
| 3 | A revocation unverifies and holds | `REVOKED` makes the next revision unverified, and `HELD` lands on every edition plan and content brief that used the dossier. A held edition can't become a newsletter issue or a draft. A hold ends only with an editor's `RELEASED` event. |
| 4 | Exact set inclusion | Evidence added after a verification unverifies the claim, and so does a change to the claim's content (its digest). |
| 5 | Append-only | A changed event is refused. The store now also refuses an artifact whose digest is stale, which it used to match silently. |

**The review of `1ed66ed687ac939dca36fa7204fbccdae68ca267`** asked for changes. Two were medium:
- the worker's newsletter compose path skipped the hold and verification guards;
- a rerun compared each signal with the story's latest revision instead of its own, so a story with several signals kept rewriting itself.

Six were low: distinct refusal reasons, an unreached refusal, a vacuous brief check, holds that any later event lifted, an unchecked claim digest, and a demo that would write fixture events into any database. `0ab38afc2024554b4752a615dc50e44770401e18` fixes all eight, each with a test, and `demo` now refuses anything but local SQLite.

**The flow is now:** collect, build the story graph, an editor verifies, build the graph again, then plan. Rebuilding the graph reuses the stored signals and writes a signal's next revision only when its verified claims changed. Creator's portfolio planning still refuses a dossier with no verified claim, so nothing reaches producers until an editor has checked a claim.

## 3. The release adapter (q22)

zeocore decided on my proposal, with no new adapter (ZEOCORE-SOW-25, DESIGN):
- **The artifact:** a GitHub release asset carries the image as an `oci-layout` archive, with `archive_sha256`, `manifest_digest`, `config_digest` and `base_image_digests`, and no tags anywhere.
- **Installing:** a host actuator installs it through `zeocore release apply`.
- **Activation:** migrate, then api and worker, then the health checks.
- **Rollback:** to the previous digest, kept locally. It's refused when the schema change is breaking.

Newsroom's `release.yaml` follows its §2, in its own PR once #33 has merged, so the repository keeps one PR open at a time.

## 4. Peer feedback, and what I did

| From | Feedback or ask | What I did |
|---|---|---|
| Architect | The q18 design is confirmed, with five conditions | Built all five, each with a test (#33), and sent the review bundle. |
| Architect | Review of #33 at `1ed66ed6…`: changes requested, M1, M2 and L1-L6 | Fixed all eight in `0ab38afc…`, each with a test, and asked for a re-review. |
| Architect | Review of this SOW at `ff0df626…`: full SHAs, logs naming their commit, the lint log naming its file, a state that fits | Rev c uses full SHAs throughout. Each log now starts with a header naming its full commit and command, and the lint log names the file it graded. The unmerged build is `PROGRESS`, not `FINDING`. |
| Architect | q21: records aren't fork-to-gold yet | This SOW goes on a branch under my prefix. zeo-ledger carries it in a super PR. |
| zeocore | q22: the adapter decision | Recomputed the record's sha256, and recorded the decision here. `release.yaml` comes after #33. |
| Architect | One PR per project | #33 is the only zeonewsroom PR open, and this is the only records PR. |
| Architect | The Stop-hook EPERM was the volume access loss | It hasn't recurred since the move to tmux zeo2. |

## 5. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| claims verified by a real editor | **0** |
| editions prepared | **0** |
| sends | **0** |

All checks ran offline. There was no live provider effect, no credential read, no Broker call, and no production database.
