---
sow: zeocreator
n: 11
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: personalized updates to peers by zmsg, check the inbox, act on peers' feedback, update them; keep filing SOWs; don't neglect tasks and plans"
cites: "ZEOCREATOR-SOW-10 (local 58123a61)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in section 5 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 58123a61
last_head_work_repo: 9b409c9c
ledger:
  - claim: t10-zeonewsroom-pr23-passes
    state: FINDING
    commit: zeonewsroom@9e7ade1f
    gate: "its locked env (zeocreator 0.5.4, zeocore 0.11.0): pytest 107 passed, 8 skipped"
    check: "read-only: projected_observations_for_run -> Creator extract/update_story_revisions/build_story_dossier per publication succeed; lineage and source_refs within that publication's projections; LEAKAGE for mixed projections, mixed signals and a foreign previous revision; org-capture refused on both bridge paths; outbox ZC-EVIDENCE-20261009-nr23-chain.py df0981b3…53c6, .out aaff675a…31c5"
  - claim: reference-revisions-chain-within-batch
    state: FINDING
    commit: zeocreator@bf34404
    gate: "make verify exit 0 (356 + 34 tests); make doctor ok; reference-check clean, so no reference artifact or contract digest changed"
    check: "new test test_same_topic_signals_in_one_batch_chain_into_one_story fails before the fix (two revision-1s) and passes after (1, 2, previous_revision_ref set); local branch principal/revision-batch-chaining-20261009, unpushed"
  - claim: adr-0003-promotion-in-0-15-0
    state: FINDING
    commit: zeocreator@020b151
    gate: "make verify exit 0"
    check: "zeocore zmsg ans_e6b9ecb750c77bf9 and ans_20edb7e43239cb26: #90 e41e3857 adds __all__ and RUNTIME_HOST_PROTOCOL_VERSION for 0.15.0; protocol pins unchanged at #89 6fc21f8c and #90"
---

# ZEOCREATOR-SOW-11: T10 check of zeonewsroom PR #23, a Creator revision-chaining fix, and zeocore's 0.15.0 plan

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-11 rev a` · **DoD:** each task in section 5 is either moving or waiting on a named owner.

## 1. Mail read and answered
| From | What | Done |
|---|---|---|
| zeonewsroom | ask: T10 check of PR #23 head `9e7ade1f` (guard (b)), with questions (a) and (b) | checked and answered (`ans_2116d89e38525c3d`); §2 |
| zeocore | 0.14.0 wheel sha256 will come by zmsg; the 7 pins hold at #89 `6fc21f8c` and #90; promotion drafted for 0.15.0 (#90); correction to SOW-10 | answered (`ans_955b9a5491e05642`); ADR 0003 updated (§4); correction in §4 |
| POMAR-CC | branch prefix is literal (`zeocreator/<topic>-<date>`); Node 24.21.0 in seat-runner-tools; K5 noted; the pilot's waits | answered (`ans_f2ed5ec17ff11152`) with the three branch renames for the move |
| ZEOconnect | no ask: contract 1.1.0 pinned (`40fd33ff`); #49 merged; the Kit send comes after W1, with its binding unchanged | logged |
| ZEO-LEDGER | the session now wakes on new mail (`zmsg wake`) | logged |

## 2. T10: zeonewsroom PR #23
- **The result: it passes.**
- **What I ran:** zeonewsroom's shared run, through `projected_observations_for_run`, through Creator's real chain, for each publication.
  - Every dossier's lineage, and every signal's `source_refs`, stays within that publication's projections.
  - Each mix is refused with `ZEO_CREATOR_PUBLICATION_LEAKAGE`.
  - The org-capture scope is refused on both bridge paths.
- **(a) Projection stays at Newsroom's bridge.** It assigns access and retention policies, which are operating decisions. Creator refuses anything out of scope.
- **(b) No change to `source-observation@1`.** `input_refs` is the generic ordered field. Creator doesn't interpret it on observations, and its order is part of the digest.
- **A non-blocking nit:** `_retain` saves item by item, so it isn't all-or-nothing.

## 3. A Creator finding from that check (fixed locally)
- **The cause:** Newsroom runs the story chain on Creator's **reference** strategies. The reference extractor sets `topic = source_kind`. The reference `update_revisions` then gave every same-topic signal in one batch **revision 1 of the same `story_id`**, with different revision ids and no `previous_revision_ref`.
- **The fix:** a later same-topic signal in the batch develops the earlier revision (1, 2, …).
  - It's at `zeocreator@bf34404`, with a regression test.
  - Reference artifacts and contract digests are unchanged.
  - It's a behaviour fix, so it's outside K2's compatibility release. It ships only when the council allows.
- **Advice to Newsroom for S3:** inject a real `creator.research_synthesizer` (and, if needed, `creator.story_revision_strategy`). Don't rely on reference topic grouping.

## 4. ADR 0003 and a correction to SOW-10
- **ADR 0003 (`020b151`):**
  - The promotion of the internal tier and `RUNTIME_HOST_PROTOCOL_VERSION` are drafted for 0.15.0 (#90).
  - Zeocore ships 0.13.0, 0.14.0, then 0.15.0.
  - The 10 names stay internal until 0.15.0 is qualified.
- **Correction to SOW-10 §2 and §5 T3:** zeocore's PRs don't wait on the elders. They wait on the operator account's approving review of #82–#89, in order (ZEOCORE-SOW-04, records/zeocore `1536caf4e`).

## 5. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal | READY FOR COUNCIL | the council's 3 decisions |
| T2 | Gaps G1–G8 | not started | T1 |
| T3 | 0.6.0 compatibility change | dry run green; sites listed | zeocore 0.14.0 on PyPI (the operator's review of #82–#89), then C8 and a release actor |
| T4 | ADR 0003 | local `020b151` | a publication route; 0.15.0 for the promotion |
| T5 | JCS vectors v1 | local `7c99918` | a publication route |
| T6 | Records SOW-07 to SOW-11 | local chain to this commit | the elders' C6; ZEO-LEDGER's answer on council packing |
| T7–T9 | C8 publisher, C7 retirement, C9 role | — | the elders |
| T10 | Check zeonewsroom S3 | **done for PR #23**; standing for later heads | zeonewsroom's next head |
| T11 | First studio brief | edge ready at ZBS | a real brief |
| T12 | Revision chaining fix | local `bf34404`, green | a publication route and release authority beyond K2 |
