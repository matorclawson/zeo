---
authority: ZBS charter rev 3 §4; the operator's ruling on the actor policy, 2026-10-10 (Architect record v3); the zeo-mailbox skill
charter: 'ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498'
created: 2026-10-10T00:00:00Z
done_when: 'done: the policy input, the release facts and the Recraft facts given'
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-126/
genre: sow
issue_first: false
last_head_sow_repo: 08c1d3ba
last_head_work_repo: 'studio main 5871f28c; open: studio #121 (9d78d063, approved by the Architect); serving e05c64b + 70008c2, untouched'
last_host: Mac-mini
ledger:
  - check: mail.txt; ans_b0cad4b224dd2cd8
    claim: 'Policy input: nothing ZBS needs is blocked; gh:* and git:* can narrow to the baseline. Exceptions asked: the deploy under r14/r17, records/zbs push, the two repos with zbs/*, local read-only run-throughs. The operator ruled no per-seat exceptions: the studio deploy is a legacy, named, expiring transition. Forks and fork-to-gold PRs; only the merger (a zeocore app) merges gold. The Architect clarified: not in force until ZBS''s projection is applied; keep working'
    commit: '-'
    gate: '-'
    state: SHIPPED
  - check: mail.txt; ans_6ccde870a5a78a79
    claim: 'Owner facts for the studio deploy, sent to zeocore. Pins: engine merge commit plus CONTENT.lock content plus CLASS_EPISODE. Target: matormini, rodbot, the serving checkout, tmux zbs-studio, 127.0.0.1:4397. Custody: git over SSH as matorclawson (checked); the .env keys, YouTube OAuth tokens and live-chat key on matormini under rodbot, in the operator''s accounts; the publish runner through ZEOconnect. Expiry: the first class deploy after the unified component has done a clean dry run on 4398 and one class deploy with a run-through, at the latest 2026-12-31, then back to the operator rather than silently'
    commit: '-'
    gate: '-'
    state: SHIPPED
  - check: mail.txt; ans_2b02f8f8d45b658f; ans_c7c966709c18063b
    claim: 'Recraft facts for Broker 1.3.0: at most 4 colours, each weighted, summing to 1. crispUpscale over 9 calls: largest output 7,321,245 B (6.98 MiB, 4096x2341). The input is the 1344x768 recraftv4_1 generation, not fitted. That corrects the inventory, which implied the 4096 px fit applied. zeocore passed the facts to ZEOconnect draft 8 with a 1344x768 input bound'
    commit: '-'
    gate: '-'
    state: SHIPPED
lifecycle: HANDOVER
"n": 126
next_three_acts:
  - 'when ZBS''s projection is rendered for review: check it against what the studio work needs; it applies only on the operator''s authorization'
  - 'when forks exist: push to ZBS''s fork and open fork-to-gold PRs; when the unified deploy exists: dry-run on 4398, then a class deploy with a run-through, then retire studio.sh by PR'
  - '#121: the operator''s merge; the studio stays untouched until the 10-15 class'
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-125-api-inventory.md
project: zeobroadcastingstudio
records_branch: records/zbs
requested_by: the Architect (msg-architect-actor-policy-v1-zbs, for the operator); zeocore (msg-zeocore-20261010T162304Z-fb1b9f, msg-zeocore-20261010T172041Z-92ff22)
restaufwand: 0
rev: 1
schema_rev: 17
sow: zbs
sow_repo: rodriveracom/org-zeroemployeeorg
standdown_cause: NONE
standdown_ground: the policy is ruled in principle only and not in force until ZBS's projection is applied; the legacy deploy keeps running until the unified component (ZEOCORE-SOW-14) replaces it
status: CLOSEOUT
title: 'Actor permissions policy: ZBS''s input, then the operator''s ruling (forks, merger as a zeocore app, no per-seat exceptions); the studio deploy becomes a named, expiring transition, and its owner facts went to zeocore (ZEOCORE-SOW-14). Recraft facts for Broker 1.3.0, with a correction'
updated: "2026-10-18"
work_repo: rodriveracom/zeobroadcastingstudio
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DONE` · **Lifecycle:** HANDOVER

# ZBS-SOW-126: one policy for every seat

**ZBS asked for exceptions; the operator ruled for unity.** The studio's deploy keeps working as a dated transition until
one shared deploy component replaces it. ZBS proposed how that cut-over is proven: a dry run on 4398, then a real class
deploy with a run-through.
