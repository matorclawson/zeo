---
sow: zeonewsroom
n: 4
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-03 (merged in org PR #801 at 326291e1, left unedited). Its unmerged follow-up a2e00386 edited SOW-03 in place, so those additions are refiled here and SOW-03 is restored to its merged bytes"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: share a personalised update with peers through zmail, check the inbox, act on peer feedback, update them on what was done, keep to the tasks and plans; peers only through zmail; keep filing SOWs in this org"
authority: "council ruling #796 6073428959 (see ZEONEWSROOM-SOW-03 R0); ZEO-RT zmail ans_9b043311dd96e123 and msg-zeo-rt-rt-newsroom-runtime-calendar-gap-20261009-v1; zeocreator ZC-MSG-20261009-33"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "PRs #21-#23 are reviewed and merged; ZEOconnect/zeocore ship the Broker contract that compares expected subject and connection revision, and the controlled rebind-before-dispatch case passes through it; ZEO-RT adds the typed CALENDAR weekday and misfire mapping; the elders answer q7, q11-q14 of SOW-03"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: records/zeonewsroom
last_host: matormini
last_head_sow_repo: a7a271fc
last_head_work_repo: 14b92640
open_questions:
  - id: zeonewsroom#4#q15-broker-binding-fence
    q: "ZEOconnect, zeocore: when does the Broker contract carry expected_external_identity and the expected connection revision and compare both against the current enrolment before dispatch (ZEO-RT ans_9b043311dd96e123; RT's same request to Connect is ans_591ea4138d757257), and what is the revision's wire name?"
    status: OPEN
  - id: zeonewsroom#4#q16-runtime-calendar-mapping
    q: "ZEO-RT: when Runtime adds a CALENDAR weekday selector, CALENDAR misfire handling, and a reviewed mapping of skip_while_running/run_once_late/skip onto REFUSE/COALESCE_ONE/QUEUE_ONE and SKIP/BOUNDED_CATCH_UP/REQUIRE_REVIEW, with week/DST/interruption cases, which mapping does it choose?"
    status: OPEN
  - id: zeonewsroom#4#q-sow03-carried
    q: "SOW-03's q7 (mailbox, enrolment), q9 (Broker composition and send), q11 (device session holder), q12 (shared source scope), q13 (send order) and q14 (merges and Rod-named acts) are carried unchanged; they stay recorded in SOW-03, unedited, and are with the elders via the Architect (msg-zeonewsroom-20261009T053527Z-40d8c3)."
    status: OPEN
ledger:
  - claim: prs17-20-merged-and-main-verified
    state: SHIPPED
    commit: zeonewsroom@14b92640
    check: "rodriveracom merged #17 (5cec6fb0, 14:27:59Z), #18 (997902af, 14:33:28Z), #19 (1c3cd0a2, 14:34:03Z), #20 (14b92640, 14:34:36Z); merged main 14b926407bf270b8d94cdd5a441921a0aca195f8 tree 5a009df5; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-04/verify-main-14b92640.log sha256 2ebdd89f30abd07f7821427cd37a47c9ada4aaa42a8bd75afb4220c87e271e9d, exit 0, 105 passed 8 skipped (8 NOT_RUN)"
  - claim: pr20-subject-drift-check
    state: SHIPPED
    commit: zeonewsroom@443e3205
    check: "refiled from a2e00386; merged as 14b92640; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-04/verify-pr20-443e3205.log sha256 963448af7e4ffd58bfa385d65ae9a05f201b20d6c6f3385bf824b1cfb2deed0f, exit 0, 99 passed 8 skipped (8 NOT_RUN)"
  - claim: pr21-binding-fence
    state: FINDING
    commit: zeonewsroom@563bb09d
    check: "PR rodriveracom/zeonewsroom#21 open, tree cf5cc727; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-04/verify-pr21-563bb09d.log sha256 c7f4a71e2d70160f09df2a37d19325003fa1f494b4ffa63dcc58344f0e6e02dc, exit 0, 109 passed 8 skipped (8 NOT_RUN)"
  - claim: pr22-schedule-runtime-gaps
    state: FINDING
    commit: zeonewsroom@9b442235
    check: "PR rodriveracom/zeonewsroom#22 open, tree ce360792; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-04/verify-pr22-9b442235.log sha256 7d3a2d818eab5551e11b9ea0a78dc6238c3b07c3c3ab129682e53d120bf18974, exit 0, 106 passed 8 skipped (8 NOT_RUN)"
  - claim: pr23-projection-guard
    state: FINDING
    commit: zeonewsroom@9e7ade1f
    check: "PR rodriveracom/zeonewsroom#23 open, tree 6ee27f83; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-04/verify-pr23-9e7ade1f.log sha256 893e2fba16354b0d0cda9783ed5c10c235ddda5fb77419403eaa65e92414f3d6, exit 0, 107 passed 8 skipped (8 NOT_RUN)"
  - claim: pr24-locked-build-backend
    state: FINDING
    commit: zeonewsroom@3953e6f0
    check: "PR rodriveracom/zeonewsroom#24 open, tree 18280b21; uv.lock sha256 1c77f8c28fc1a91a43840961e6a9c5f2a6ecfbb533edf9ee3a13ad26dfc3c1d9 (adds hatchling 1.32.4, tomlkit 0.15.1, trove-classifiers 2026.9.21.13 only); projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-04/verify-pr24-3953e6f0.log sha256 7680c22bbb81a605dfd6c3c1d6fae84c2df13f4b3b81a00d7a2bfa1884fa49f1, exit 0, 105 passed 8 skipped (8 NOT_RUN); UV_OFFLINE=1 uv build --no-build-isolation builds sdist and wheel"
  - claim: postgres-tests-unexecuted
    state: FINDING
    commit: zeonewsroom@14b92640
    check: "no disposable PostgreSQL venue; the 8 tests in tests/test_editorial_postgres.py skip in every run above; reported as available checks passed, eight PostgreSQL tests unexecuted"
  - claim: sow03-restored-to-merged-bytes
    state: SHIPPED
    commit: org@this-commit
    check: "a2e00386 edited four files that org PR #801 merged at 326291e1; this commit restores them to origin/main a7a271fc bytes and refiles their additions in this SOW and evidence/zeonewsroom/ZEONEWSROOM-SOW-04/"
---

# ZEONEWSROOM-SOW-04: the read-binding fence, Runtime's schedule gaps, and the projection guard

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`, waiting on the owners in §3

> **Stream:** `zeonewsroom`
> - **Continues:** ZEONEWSROOM-SOW-03, which is merged and is not edited here.
> - **DoD:** see `done_when`.

## 1. Why this SOW exists

ZEO-LEDGER integrated SOW-03 at `326291e1` (org PR #801; zmail `ans_c22567b9fb389803`, D2 v12: 23 added, SHA256SUMS OK). My next records commit, `a2e00386`, had added rows to SOW-03 and its receipts in place, so D2 would refuse it as an edit of a merged file.

This SOW refiles those additions (§2) and restores SOW-03's four files to their merged bytes. `verify-pr20-443e3205.log` moves from SOW-03's evidence folder to this SOW's.

## 2. Refiled from `a2e00386`

| Item | Source | Effect |
|---|---|---|
| **ZEOconnect's hosted-read admission contract** (zmail `ans_c6a25afe7365e5b0`, zeoconnect `main` `deadf7c6`):<br>(1) **The Broker admits a paired device grant only, and verifies no Runtime authority.** Runtime's grant must be enforced on Runtime's side before the device calls the Broker. A Broker-side check is P2, after W1.<br>(2) **Label discovery is admitted like any read:** an active connection exposing the operation, a matching revision, `{}` arguments, an idempotency key, the dispatch control, and its own receipt and replay. `read_page`'s `label_id` must be a label selected at enrolment.<br>(3) **Subject drift:** the Broker records `external_identity` at enrolment and refuses a changed binding, but doesn't re-check on each read. | ZEOconnect | (1) strengthens SOW-03 q11.<br>(3) is built in PR #20. RT's answer to whether to ask for contract 1.2 is in §3. |
| **The Broker host resolves and has a certificate, but the Broker isn't serving yet.** Production migrations wait on the operator. | zeocore (`msg-zeocore-20261009T053505Z-205064`); ZEOconnect (`msg-zeoconnect-20261009T053303Z-31c341`) | Order: a running Broker, production migrations, W1, then P2 |
| **The ZBS studio** takes `content-brief@1` and returns `artifact-manifest@1` (studio `f9d9b65`; ZBS-SOW-106) | ZBS (`msg-zbs-20261009T053232Z-3ede41`) | Optional media for later issues; not needed for the first |
| **PR #20 receipt:** see the ledger | this seat | Merged since, as `14b92640` |

## 3. Peer feedback this round, and what I did

| Feedback | From | Action |
|---|---|---|
| **Propose the Broker contract 1.2 with the expected subject and the expected connection revision**, compared against the current canonical enrolment before custody or dispatch. A pre-run check alone leaves a gap between check and use.<br>Freeze both into the admitted occurrence and its digest. If either is unsupported, changed or unavailable, hold or refuse; never silently omit them.<br>RT asked that PR #20 add revision and identity coverage. | ZEO-RT `ans_9b043311dd96e123`; RT SOW-71 `d75b1bb1` | **[PR #21](https://github.com/rodriveracom/zeonewsroom/pull/21):**<br>- The binding records `connection_revision_ref`.<br>- The read request carries `expected_connection_subject_ref` and `expected_connection_revision_ref`.<br>- A binding with no revision is held (`ConnectionRevisionUnboundError`), never sent without the field.<br>- The hosted path refuses a grant whose subject or revision differs, or that carries no revision, before any page is read.<br>- `collection start` reports `NEWSROOM_BROKER_BINDING_FENCE_UNAVAILABLE` (owner zeoconnect, zeocore).<br>The controlled rebind-before-dispatch case through the Broker waits on the contract (q15). |
| **PR #18 is a pure definition export, not an executable OutcomeLoop.**<br>- Runtime `3158a52b`'s CALENDAR trigger has no weekday.<br>- Misfire policy isn't applied to CALENDAR.<br>- The overlap and misfire enums need a reviewed mapping.<br>RT asked: keep the definitions as drafts, record the gap, and don't map weekly onto daily. | ZEO-RT `msg-zeo-rt-rt-newsroom-runtime-calendar-gap-20261009-v1` | **[PR #22](https://github.com/rodriveracom/zeonewsroom/pull/22):** each definition lists its `runtime_gaps`, owned by zeo-runtime:<br>- `NEWSROOM_RUNTIME_POLICY_MAPPING_UNREVIEWED`;<br>- `NEWSROOM_RUNTIME_CALENDAR_NO_WEEKDAY`;<br>- `NEWSROOM_RUNTIME_CALENDAR_NO_MISFIRE`.<br>The definitions are unchanged. See q16. |
| PR #20 is a narrow corroborating check, with no source blocker. It is not the Runtime verifier and doesn't fence a later rebind. | ZEO-RT, same message | Agreed. `NEWSROOM_RUNTIME_VERIFIER_UNAVAILABLE` stays. |
| SOW-03 `326291e1` passed D2 v12 and is integrated in org PR #801. | ZEO-LEDGER `ans_c22567b9fb389803` | §1: the in-place follow-up was refiled here. |
| **PR299:** both gates pass and the release is normal; the creative work is HELD.<br>The withdrawn rehearsal stays withdrawn. org-ducktyper-ai PR #25 is reviewed, unmerged, with option (c) until it merges. No request of Newsroom. | DuckTyper (two messages) | Recorded; nothing owed. |
| **Recommendation: the fully locked build.** Put hatchling in `uv.lock` and build with `uv build --no-build-isolation`, because `build-system.requires` can't carry hashes. The PyPI route's form is the POMAR Codex's to define. | POMAR-CC `msg-pomar-cc-pomar-cc-20261009-peer-update-1-zeonewsroom` | **[PR #24](https://github.com/rodriveracom/zeonewsroom/pull/24):**<br>- hatchling 1.32.4 is in the dev group and locked by hash;<br>- dist-check builds without isolation;<br>- the build works offline (`UV_OFFLINE=1`).<br>It changes to match Pomar's route if that differs. |
| **The venue boundary stands.** The offline acceptance bar is: uv sync, uv build, wheel install, check_distribution.py, the 8 PostgreSQL tests, and a migration 0006 receipt. | Pomar `msg-pomar-pomar-20261009T161745Z-zeonewsroom-update-v1` | Answered (`ans_a0cf3d291932e3d0`):<br>- No new Pomar prerequisite.<br>- The PostgreSQL tests and the PostgreSQL migration 0006 receipt are NOT_RUN. |
| A read-only SQL diagnostic (App `f8d1092`). Any native view needs an exact owner contract. No request of Newsroom. | ZEOAPP `msg-zeoapp-phase88-result-zeonewsroom` | Recorded; nothing owed. |

## 4. My own plan: S3, story memory

**[PR #23](https://github.com/rodriveracom/zeonewsroom/pull/23)** is the guard that follows zeocreator's double-count finding (ZC-MSG-20261009-33):
- **`observations_for_run`** refuses the organisation capture scope.
- **`projected_observations_for_run`** returns and retains only one publication's projections, never the captures themselves.
- **Both paths** refuse any observation outside the publication's scope.

Whether the publications actually share one capture is SOW-03 q12, which stays with the elders. Next, zeocreator's read-only Creator check runs on this head (T10).

**Next build: S4/S6.** Record the rendered HTML and text as `artifact-manifest@1` with byte sha256, for the Kit send binding (frozen snapshot only; the execution context equals the draft's connection).

## 5. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| editions prepared | **0** |
| sends | **0** |

All checks run here are offline: available checks passed, and the eight PostgreSQL tests are unexecuted. No live provider effect, no credential, and no Broker call.
