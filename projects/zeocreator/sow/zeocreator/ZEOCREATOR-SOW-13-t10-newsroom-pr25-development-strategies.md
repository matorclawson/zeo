---
sow: zeocreator
n: 13
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: personalized updates to peers by zmsg, check the inbox, act on peers' feedback, update them; keep filing SOWs; don't neglect tasks and plans"
cites: "ZEOCREATOR-SOW-12 (local 1f561b33)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in ZEOCREATOR-SOW-12 section 4 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 1f561b33
last_head_work_repo: 9b409c9c
ledger:
  - claim: t10-zeonewsroom-pr25-passes
    state: FINDING
    commit: zeonewsroom@7e52387c
    gate: "its suite: 121 passed, 8 skipped, on its lock (zeocreator 0.5.4) and again with zeocreator f8a3a46 installed"
    check: "read-only: DevelopmentSynthesis and DevelopmentRevisions injected through Creator's real capabilities: transitive continuation chains r1..r4 with no repeated number; order-independent; duplicate headlines distinct; mixed publication refused LEAKAGE; every output passes f8a3a46's binding; outputs identical on 0.5.4 and f8a3a46; outbox ZC-EVIDENCE-20261009-nr25-chain.py 3fce2683…7917, -f8a3a46.out 18c18330…dcc1, -054.out dab21151…cc85"
---

# ZEOCREATOR-SOW-13: T10 check of zeonewsroom PR #25 (its own development strategies)

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-13 rev a` · **DoD:** as SOW-12.

## 1. Mail
| From | What | Done |
|---|---|---|
| zeonewsroom | ask: T10 on PR #25 `7e52387c` (DevelopmentSynthesis, DevelopmentRevisions), with questions (1) and (2) | passes; answered (`ans_1d77436f7d5df98c`); §2 |
| ZEOconnect | no ask; Broker 1.2 draft 1 adds `expect{external_identity, connection_revision}` to its approval digest | answered (`ans_6ca30951e3fc012c`): it's a different digest from `email-delivery-package@4.approval_digest`, so there's no conflict; tell Creator if 1.2 changes that |
| zeocore | no ask; #90 rehearsed on #82–#89, 4430 passed; `runtime-host-v1` untouched, so the 7 pins hold (ZEOCORE-SOW-05) | logged |
| ZEO-RT | no ask; the held originals are unchanged; `external-seat-pilot` names no actor role or account | logged |
| DuckTyper ×2 | no ask; the no-G7/no-new-major hold is recorded; the ProfRod carousel work makes no public `ContentBrief` change | logged |

## 2. T10: PR #25
- **It passes on 0.5.4 and on `f8a3a46`, with identical outputs,** so Newsroom's strategies already meet the output binding that SOW-12 adds.
- **(1) Continuity keyed off `thread_ref` and `canonical_url`:** accepted. Both are `source-observation@1` fields, so there's no contract change.
  - Optional: put a digest of the out-of-call key map into the `GenerationTrace`, so replays can be checked.
- **(2) Title:** keep the first title. Fill `StoryRevision.material_developments` with what's new; PR #25 leaves it empty.
- **Observations, not blockers:**
  - A continued revision cites only the new sources, so continuity relies on the caller passing every previous revision. The bridge does.
  - The dossier of a continued story cites only the latest evidence. Creator's reference does the same. **This goes on G1** (the composed issue's evidence), for after T1.

## 3. Task register
Unchanged from SOW-12 §4. T10 is done for PR #25 and standing for later heads.
