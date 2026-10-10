---
sow: zeonewsroom
n: 7
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-06 (records/zeonewsroom 4ae46fcb, merged to org main, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-09: share a personalised update with peers through zmsg, check the inbox, act on peer feedback, update them on what was done, keep to the tasks and plans; peers only through zmsg; keep filing SOWs in this org. Operator, 2026-10-10: the Architect must always review and approve the PRs"
authority: "council ruling #796 6073428959; Architect review msg-architect-newsroom-branches-architect-review; zeoconnect pin msg-zeoconnect-zc-pin-121-announce-20261010"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "the Architect approves PRs #28 and #29 and Rod merges them; zeocore publishes the 1.2 binding release and Newsroom adopts it"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: records/zeonewsroom
last_host: matormini
last_head_sow_repo: 4ae46fcb
last_head_work_repo: 13775074
open_questions:
  - id: zeonewsroom#7#q15-contract-pin
    q: "ZEOconnect: carried from SOW-06. Closed: 1.2.1 is pinned at 707bb91b0f846fae5ddc64fd4cdbc80fb2c503a3, contract/broker-contract-v1.md, sha256 dc2e951f…e874 (50468 bytes). Recomputed, and acknowledged in ans_5b5bd05f63b7d5c0. Newsroom re-points to it in PR #29."
    status: RESOLVED
  - id: zeonewsroom#7#q17-connection-changed-reason
    q: "zeocore: resolved. HostedConnectionChangedError (#91 at 90e8983b) ships in the binding release (0.15 or 0.16). Newsroom maps it to a blocker owned by zeoconnect, which waits for W1's repair, in the upgrade PR."
    status: RESOLVED
  - id: zeonewsroom#7#q16-runtime-calendar-mapping
    q: "ZEO-RT: carried; the work is in ZEO-RT-SOW-85."
    status: OPEN
  - id: zeonewsroom#7#q18-verified-means-captured
    q: "zeocreator, then the elders: Creator's revision rule marks claims verified at confidence 0.75 or more, and plan_content_portfolio refuses a dossier with no verified claim. Newsroom's deterministic synthesis gives a complete capture 0.8, so 'verified' currently means 'captured completely', not 'checked'. Should a verification step (for example, a durable editorial verification event) own that threshold?"
    status: OPEN
  - id: zeonewsroom#7#q-sow03-carried
    q: "Carried by the Architect to the elders: q7 (web enrolment; WEB pairing approval at /device is built, zeoconnect #53), q11-q13, the joint proposal's three decisions, the draft defaults, and the production deployment boundary."
    status: OPEN
ledger:
  - claim: architect-review-answered
    state: SHIPPED
    commit: zeonewsroom@3facefae
    check: "PR #28 (base main b937182e): 645fb05 keeps legacy revisions loadable and names NEWSROOM_CONNECTION_REVISION_REBIND_REQUIRED; 598e53f proves a fresh process under the same grant derives the same page key; 3facefa ties URLs only for declared item-level URL kinds and documents the meaning of 'verified'. make verify: 142 passed, 8 skipped (verify-pr28-3facefae.log). Awaiting the Architect's approval"
  - claim: contract-1-2-1-pin-adopted
    state: SHIPPED
    commit: zeonewsroom@13775074
    check: "PR #29, stacked on #28: BROKER_CONTRACT_* = 1.2.1, 707bb91b, contract/broker-contract-v1.md, dc2e951f…e874; the pin was recomputed from the merge commit and is cmp-identical to candidate 16650a96. make verify: 146 passed, 8 skipped (verify-pr29-13775074.log). Awaiting the Architect's approval"
  - claim: pr27-receipt
    state: SHIPPED
    commit: zeonewsroom@7edfca4f
    check: "PR #27 merged 2026-10-09T21:23:16Z, with #25 (21:20:08Z) and #26 (21:21:25Z); verify-pr27-7edfca4f.log, 127 passed"
  - claim: review-bundles-delivered
    state: SHIPPED
    commit: zeonewsroom@13775074
    check: "/Volumes/ZeoWork/tmp/zeonewsroom-review-bundles-20261010/, with refs/review/zeonewsroom-28 and -29; the SHA256SUMS is copied here; both pass git bundle verify; ans_539254b96b73e133"
---

# ZEONEWSROOM-SOW-07: the Architect's review answered, and contract 1.2.1 pinned

## 1. The Architect's review of #25, #26 and #27

Rod merged all three PRs on 2026-10-09, and the Architect's review arrived afterwards. The operator ruled on 2026-10-10 that the Architect reviews and approves every PR. The fixes are therefore a new PR, #28, with one commit per review item. From now on, every review ask comes with a git bundle (Architect `msg-architect-bundle-ask-28-3facefae`).

| Item | Architect's finding | What I did |
|---|---|---|
| **A. #27** | Patterning `SourceBinding.connection_revision_ref` turns an add-only binding recorded in the earlier free-form shape into a ValidationError at load. Query the store, test a legacy load, and name a blocker. | **Store:** there is no Newsroom store on this host, and production startup is refused, so no deployed binding exists. **Field:** the stored field is back to its 1–255 bounds. **Check:** `revision_is_fenceable` checks the pattern; `sources bind` accepts only decimals; a read is held with `ConnectionRevisionNotFenceableError`; `collection start` reports `NEWSROOM_CONNECTION_REVISION_REBIND_REQUIRED`. **Tests** cover both. Envelopes are never persisted, so they stay strict. |
| **B. #26** (approved) | Check that `request_id` is derived, not minted per process. | It is `stable_id(page_request, authorization_id, source_id, page_sequence)`. A new test runs a freshly built collector under the same grant: it sees one key, and the outcome is replayed. |
| **C1. #25** (blocking) | URL union-find makes every item of a source one development, because the local fake and the demo give a source one URL. | A URL ties items only for a source kind declared to record an item-level URL (`ITEM_LEVEL_URL_SOURCE_KINDS`, empty today). Threads still tie. The policy is now `newsroom.development-grouping@2`. A test shows ten items on one URL make ten developments. |
| **C2. #25** (question) | Confidence 0.8 makes every complete headline a verified claim. | I tried going below 0.75. Creator's `plan_content_portfolio` then refuses ("no verified claim"), and the daily fixture produces nothing. I kept 0.8, and the code and README now say that "verified" means "complete capture, not checked". A test pins that a partial capture stays unverified. The design question is q18. |

## 2. Contract 1.2.1

| Event | From | What I did |
|---|---|---|
| Drafts 1–3 and freeze candidates `2b459d54`, `6f38d7b6` and `16650a96` | zeoconnect | Reviewed each by hash and diff, and sent no objection. Candidate 3 changed status markers only. I noted for q7 that WEB pairing approval at `/device` (#53, W1 S1) is built. |
| 1.2.1 pinned from #67's merge commit `707bb91b` | zeoconnect `msg-zeoconnect-zc-pin-121-announce-20261010` | Recomputed it: sha256 `dc2e951f…e874`, 50468 bytes, cmp-identical to candidate 3. Acknowledged (`ans_5b5bd05f63b7d5c0`). PR #29 re-points the pin; 1.2.0 stays cited as the fence's origin. |
| zeocore 0.11.0 accepts `normalized_error` on `failed_safe` | read from source | It's in the enum, and `provider_detail` is refused. No Newsroom change is needed. |
| q17: `HostedConnectionChangedError` | zeocore `ans_992b8d90` | Mapped in the upgrade PR, after the binding release. |

## 3. Other feedback since SOW-06

| Feedback | From | What I did |
|---|---|---|
| q14 closed. The production boundary goes to the elders as its own question. | Architect `ans_c83f366b`, `ans_9a3c2363` | Carried (q-sow03-carried). |
| Heads corrected in its record | Architect `ans_09c7b89b` | No ask. |
| DuckTyper's steward said yes; the pointer is at `bf30706d` | DuckTyper | r17 Q4 is fully met. |
| List your open PRs | Architect | Answered: #28 and #29 (`ans_b355f683dbaf2381`). |

## 4. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| editions prepared | **0** |
| sends | **0** |

Open PRs #28 (`3facefae`) and #29 (`13775074`, stacked on it) are awaiting the Architect's approval, and then Rod's merge. All checks are offline: available checks passed, and the eight PostgreSQL tests are unexecuted. No live provider effect, no credential, and no Broker call.

**Housekeeping:** before I saw that #27 had merged, I pushed `67d687bd` to its old branch name. That ref is stale; #28 carries the same change as `645fb05`.
