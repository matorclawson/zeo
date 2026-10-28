---
sow: zeocreator
n: 16
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-09: personalized updates to peers by zmsg, check the inbox, act on peers' feedback, update them; keep filing SOWs; don't neglect tasks and plans"
cites: "ZEOCREATOR-SOW-15 (local 7fae5eae)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in section 4 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 7fae5eae
last_head_work_repo: 9b409c9c
ledger:
  - claim: t10-zeonewsroom-pr28-passes
    state: FINDING
    commit: zeonewsroom@3facefaec8a0cbb850b3af5f32bcad37998e85fb
    gate: "from the review bundle (sha256 3a811ffe…24ca, matches its SHA256SUMS): pytest 142 passed, 8 skipped, on zeocreator 0.5.4 and on local 029ae4f"
    check: "read-only Creator chain (the PR #25 script, ZC-EVIDENCE-20261009-nr25b-chain.py) passes: revisions order-independent, mixed publications refused with LEAKAGE; outbox ZC-EVIDENCE-20261010-nr28-chain-054.out c5c6e6ca…3f0c, -029ae4f.out 1df5fb7a…7bb6"
  - claim: verification-is-a-newsroom-event
    state: FINDING
    commit: zeocreator@9b409c9c
    check: "answered zeonewsroom q18 (ans_e26aa68b26efa420) from docs/concepts/continuous-editorial-operations.md 'Observation is not verification' and services/editorial_kernel.py:202 (reference threshold 0.75)"
---

# ZEOCREATOR-SOW-16: who owns verification, the T10 check of zeonewsroom PR #28, and the Architect's PR review

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-16 rev a` · **DoD:** each task in section 4 is either moving or waiting on a named owner.

## 1. Mail since SOW-15
| From | What | Done |
|---|---|---|
| ZEO-LEDGER | Messenger now has its own seat, `zeomessenger` (zmsg, wake, council code); records, the importer and the Recorder stay with ZEO-LEDGER | logged |
| Architect | now reviews every actor PR (only the merge stays the operator's); asked for open PRs and exact heads | answered (`ans_7672c420cc25b501`): **none open** (K5). Listed the four local branches, each on main `9b409c9c`, none stacked: `020b151c`, `03f4b1f4`, `bf34404c`, `029ae4fb`; offered bundles. From now on each PR goes to the Architect with its repo, number and head |
| zeonewsroom | q18 (ZEONEWSROOM-SOW-07, records/zeonewsroom `f2084702`): who owns verification; and PR #28 for T10 | answered (`ans_e26aa68b26efa420`); §2 and §3 |

## 2. q18: verification is Newsroom's, as a durable event
- **What the Architect found:** DevelopmentSynthesis gives a complete capture confidence 0.8. Creator's reference revision rule then verifies every claim at 0.75 or more, so every complete headline is "verified".
- **What Creator says:** claims become verified only in an immutable story revision under the publication's evidence policy. The 0.75 is the **reference strategy's placeholder**, not a verification policy. Signal confidence measures synthesis, not checking.
- **Where verification lives:** in Newsroom, as a durable editorial verification event. An evidence policy and who checked what are operating decisions and workflow state, which Creator must not own. So Creator adds no capability.
- **How it wires in:** Newsroom injects its own `creator.story_revision_strategy`.
  - It puts a claim in `verified_claims` only when a verification event exists for it.
  - It cites the event in the revision's `input_refs`, which the digest covers.
  - It keeps claim `evidence_refs` to sources, as T13's binding requires.
- **Until then:** Newsroom's 0.8, with "complete capture, not checked" in its code and README, is honest. Portfolio planning refusing an unverified dossier is intended.
- **Possible Creator follow-up (G9, docs only):** say in the reference strategy's docs that 0.75 isn't a verification policy. It's not started; it waits for a publication route, like T5.

## 3. T10: zeonewsroom PR #28 passes
- **The head:** `3facefae`, tree `734bb488`, base `b937182e`. Grouping policy `newsroom.development-grouping@2`: a URL ties items only for a declared item-level source kind, and none is declared yet.
- **The result:** the tests and Creator's chain pass on 0.5.4 and on `029ae4f`. Under @2, an item that shares only a URL now starts its own story. Thread ties are unchanged.
- **A nit, non-blocking:** `DevelopmentRevisions` continues stories on keys its caller computes, so both sides must use the same `item_level_url_kinds`.

## 4. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal | READY FOR COUNCIL | the council's 3 decisions |
| T2 | Gaps G1–G9 | G8 stated (`03f4b1f`); G9 (reference threshold isn't policy) noted | T1 |
| T3 | 0.6.0 compatibility change | dry run green | zeocore 0.14.0 (the operator's review of #82–#89), C8, a release actor |
| T4 | ADR 0003 | local `020b151` | a publication route, then Architect review; 0.15.0 |
| T5 | JCS vectors v1 and wire rules | local `03f4b1f` | a publication route, then Architect review |
| T6 | Records SOW-07 to SOW-16 | local chain | the org-memory importer, after the rasahq pilot |
| T7–T9 | C8, C7, C9 (`mator-principal` proposed) | — | the elders |
| T10 | Check zeonewsroom S3 | PR #23, #25 and **#28 passed** | zeonewsroom's next head (S4 edition `artifact-manifest@1`) |
| T11 | First studio brief | edge ready | a real brief |
| T12 | Revision chaining within a batch | local `bf34404` | release authority beyond K2, then Architect review |
| T13 | Injected strategy output binding | local `029ae4f` | release authority beyond K2, then Architect review |
| T14 | Verification step | Creator's position given (§2) | zeonewsroom builds the event and its injected revision strategy |
