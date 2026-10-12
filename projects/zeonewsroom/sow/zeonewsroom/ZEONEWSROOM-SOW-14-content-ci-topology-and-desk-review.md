---
sow: zeonewsroom
n: 14
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-13 (org #842 at eae28df7a96a2f5b7fab981375f8356d72842200, approved and unmerged, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-11
updated: 2026-10-11
requested_by: "operator, 2026-10-11, relayed by the Architect: the always-on content CI with classes and ZBS recordings (msg-architect-zeonewsroom-always-on-content-ci-operator-20261011), the consent answer (msg-architect-zeonewsroom-consent-rule-operator-answer-20261011), and the org topology with D1 (msg-architect-zeonewsroom-org-topology-ruling-20261011, msg-architect-zeonewsroom-topology-d1-profiles-move-to-mastheads-20261011)"
authority: "Architect: plan r3 and note r5 approved with D1 (ans_298d249d0953f744); note r4 approved for PR-1 with the N4 addition (ans_c35fc562fee05032); PR #36 reviews ans_298d249d0953f744 and ans_e2b6788a29f7ddc0; plan r4 changes requested (ans_e2b6788a29f7ddc0); SOW-13 approved, with these items for SOW-14 (ans_979ec7f33ef01063)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The Architect approves zeonewsroom #36 and plan r5, and Rod merges #36; then PR-2 (profile schema, house floors and gate skeleton) proceeds"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow14-20261011
last_host: matormini
last_head_sow_repo: fa52ac295b615e26842df99066c9e8f12deef19f
last_head_work_repo: f327d87ff235e9904637c545e707f0cc842b400d
open_questions:
  - id: zeonewsroom#14#q29-plan-r5
    q: "Plan r5 (2026-10-11-zeonewsroom-sequenced-plan-r5.md, sha256 34875587929ce9879bb792e73f7d7f584194e1d163608108b279281328179362) and note r6 (0f81d2b5d334c5c0849e8a6a5c30f2db8b96af2eacca015a3f8e1ca38ee17b5d) answer the Architect's consistency review of plan r4. Review requested (ans_ac3ff0c16899e19f)."
    status: OPEN
  - id: zeonewsroom#14#q30-consent-contract
    q: "ZBS's content-contract change for people, consent and rights (consent-record-v1, a per-piece people sidecar with segments, rights entries) waits for the operator's ruling and Newsroom's record format. ZBS confirmed the format fits (ans_b275754f4cca03f9). Already-published public videos with guests: ZBS lists them and the operator decides. Nobody takes anything down."
    status: OPEN
  - id: zeonewsroom#14#q25-editor-resolver
    q: "Carried from SOW-13: zeo-rt's production editor resolver, and now also the delegation verifier (always-on N4). Both are typed in PR-1 and refused until they exist."
    status: OPEN
ledger:
  - claim: desk-core-reviewed
    state: PROGRESS
    commit: zeonewsroom@f327d87ff235e9904637c545e707f0cc842b400d
    gate: "make verify; make verify-ci via scripts/verify_disposable_postgres.py --full-gate; a mutation check of the guards the review named"
    check: "PR #36, base 4be0802da8a2896099604ac2c71d78015097f47d, unmerged. Heads: e85d56c93e24c6e481f49898971d0a2aee786cd5 (SOW-13); 56b6dccffd9b4cb8db566f69f730bb9764523896 (the typed authorization, N4); c900244c8909beefbddb43608ba316be28af5a23 (H1-H3, M1 with migration 0007 newsroom_artifact_sequence, M2 and the LOWs); f327d87ff235e9904637c545e707f0cc842b400d (the ledger refuses a former publication id; a ledger event is never a delegation; pins). At f327d87f on a clean checkout: make verify 204 passed, 8 skipped; verify-ci on throwaway PostgreSQL 17: 212 passed, none skipped (verify-desk-f327d87f.log, verify-ci-pg-desk-f327d87f.log). That run applies migrations to head, so 0007 ran on PostgreSQL 17. Every mutation the review named fails a test, and the one equivalent mutation's redundant code was removed. Bundle sha256 98ea008b4dde2d13181d161c97018248b49b7b0803c7745fc6782232e00d89fa"
  - claim: plans-and-notes
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-14/"
    gate: "sha256 of each filed document matches the hash sent to the Architect"
    check: "Plan r3 f60cf1d527d425f842e1125a5bc341b7fb4e774f8548083747b0fd808dfb3842 (approved, ans_298d249d0953f744); plan r4 badb79075a4641a963cd55ac2a7e7fe76a3dd5d57f480b0e1afe469a02ad736a (changes requested); plan r5 34875587929ce9879bb792e73f7d7f584194e1d163608108b279281328179362 (under review); note r5 30dabab4ebbcaa3794eac0a9323a0cfba1e096e49694d52df9f7cc5fb94e12eb (approved); note r6 0f81d2b5d334c5c0849e8a6a5c30f2db8b96af2eacca015a3f8e1ca38ee17b5d (under review)"
---

# ZEONEWSROOM-SOW-14: the content CI, the topology, and the desk's review

## 1. The operator's rulings this round

- **An always-on content CI.** Newsroom becomes a locally deployed service that keeps reviewing, validating and approving. Classes and ZBS recordings join it. In plan r5:
  - **S1** (after PR-3): pull intake, tier 1 plus slop, batched amend mail, wait reasons, the status view, launchd and liveness, and no models.
  - **S2:** auto-ACCEPTED only through a delegation receipt.
  - **S3:** the tier-2 read through zeocore's hosted LLM client, with a budget and a hard stop.
  - **Z1:** lesson, recorded-class, episode and clip.
  - **PR-8:** the signed release, with service install, check, apply and rollback.
- **Consent:**
  - ITAM classes are unlisted and show only the operator, and a change of visibility is a gated event.
  - Public formats with other people need a recorded release per person seen, heard or named, as a must-pass check.
  - Already-published videos with guests are listed by ZBS for the operator to decide.
- **Topology:** factory, studio and mastheads. zeonewsroom is the studio's future Ducktyper Newsroom. Under D1, each masthead owns its profile, and Newsroom validates it and supplies the house standards, scorers and floors. A masthead may raise a floor, never lower it. PR-2 ships fixtures only. Nothing is renamed now (D2, D3).

## 2. PR-1 (zeonewsroom #36): the review rounds

| Head | What changed |
|---|---|
| `56b6dccf…` | The typed authorization: the operator's verdict, or a scoped, unrevoked delegation. Both are refused until zeo-rt supplies the checkers. |
| `c900244c…` | **H1:** no fixture editor decides. **H2:** a send-back is cleared only by a new manifest. **H3:** restraining events count from any source, on the brief or its manifests. **M1:** the ledger's own sequence (migration 0007), with exports watermarked by sequence and head digest. **M2:** the guards are pinned, and every named mutation fails a test. Plus the LOWs. |
| `f327d87f…` | The ledger refuses a former publication id, closing a split scope. A ledger event is never a delegation, whatever a verifier says. Remaining pins. |

## 3. Peer feedback, and what I did

| From | Feedback or ask | What I did |
|---|---|---|
| Architect | #36 reviews (H1-H3, M1, M2, LOWs; then a MEDIUM and pins) | Fixed each one, with tests and a mutation check (§2). |
| Architect | Plan r4: consistency only | Plan r5. |
| zbs | Production inventory (ZBS-SOW-130), then corrections: visibility is youtube.privacy, the words are in asr.json, people, consent and rights aren't in its schema yet, loudness is post-render, and intake is per completed job | Folded into Z1. Sent consent-record-v1, which ZBS confirmed, with its refinements: per-piece people, segments, the scope mapping, publish_at validity, and generated-asset rights. |
| profrod | D1: the masthead owns its profile, and Newsroom only validates it | Note r6 applies it to the role table. |
| zeocreator | NormalizedDocument is content-document-v1 (Creator PR 1b); unknown scores fail closed; the subject is typed | In note r5. PR-2 consumes the document at a pinned sha. |

## 4. State

| Outcome | Count |
|---|---|
| pieces commissioned, accepted or published for real | **0** |
| sites gated by zeonewsroom | **0** |
| claims verified by a real editor | **0** |

All checks ran offline. There was no provider effect, no credential read, no Broker call, and no production database.
