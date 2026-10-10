---
sow: zeonewsroom
n: 8
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-07 (records/zeonewsroom f2084702, queued for Ledger integration 11, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-10: the Architect must always review and approve the PRs; open PRs for any progress not yet included and inform the Architect for review and approval"
authority: "council ruling #796 6073428959; Architect reviews msg-architect-znr-28-29-architect-review, ans_7d20f44308901509, msg-architect-znr-30-architect-review"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "zeoconnect #70 merges and Newsroom re-points to the 1.2.2 pin in an Architect-approved PR; the editorial verification event (q18) is built; zeocore publishes the 1.2 binding release and Newsroom adopts it"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: records/zeonewsroom
last_host: matormini
last_head_sow_repo: f2084702
last_head_work_repo: f60c07f6
open_questions:
  - id: zeonewsroom#8#q18-verified-means-captured
    q: "Resolved by zeocreator (ans_e26aa68b26efa420). Verification is a durable editorial verification event owned by Newsroom. It is injected through creator.story_revision_strategy: a claim is verified only when an event exists for it, the event id goes in input_refs, and evidence_refs stay the sources. The 0.75 in editorial_kernel is the reference placeholder. Newsroom keeps 0.8, with its 'complete capture, not checked' wording, until the event exists."
    status: RESOLVED
  - id: zeonewsroom#8#q19-contract-1-2-2-pin
    q: "ZEOconnect: 1.2.2 is cleared at every stage (drafts 1-3, candidate #70 9dde6f1d). Open until #70 merges and the pin is announced from its merge commit."
    status: OPEN
  - id: zeonewsroom#8#q16-runtime-calendar-mapping
    q: "ZEO-RT: carried; the work is in ZEO-RT-SOW-85."
    status: OPEN
  - id: zeonewsroom#8#q-sow03-carried
    q: "Carried by the Architect to the elders: q7, q11-q13, the joint proposal's three decisions, the draft defaults, and the production deployment boundary."
    status: OPEN
ledger:
  - claim: review-fixes-merged
    state: SHIPPED
    commit: zeonewsroom@f60c07f6
    check: "Rod merged on 2026-10-10: #28 (db4ddbc4, merge a70744bc), #29 (13775074, merge 16122e4c) and #30 (556f651b, merge f60c07f6), each approved by the Architect from a bundle. make verify on merged main: 147 passed, 8 skipped (verify-main-f60c07f6.log)"
  - claim: bind-source-decimal-gap-closed
    state: SHIPPED
    commit: zeonewsroom@db4ddbc4
    check: "repository.bind_source refuses a non-decimal connection revision for a new revision only; retries and stored records are returned as recorded. Architect re-review approved (ans_7d20f44308901509); verify-pr28-db4ddbc4.log, 142 passed"
  - claim: url-kinds-single-source
    state: SHIPPED
    commit: zeonewsroom@556f651b
    check: "CreatorBridge.development_revisions takes item_level_url_kinds from the injected DevelopmentSynthesis; zeocreator T10 passes on #28 3facefae and #30 556f651b (msg-zeocreator-zc-t10-pr30-20261010); verify-pr30-556f651b.log, 143 passed"
  - claim: contract-1-2-2-reviewed
    state: FINDING
    commit: zeoconnect@9dde6f1d
    check: "drafts e26f092f (19ec74d9…), f9de174d (dacf7ca4…) and 7747e01c (d36865c6…) were cleared (ans_75f4b7a825655856, ans_ace8d54ec272df35, ans_fd3258559c78fff5); candidate contract/broker-contract-v1.md sha256 358bcb0f…, 52611 bytes, has three hunks against 1.2.1 and carries draft 3 (ans_b33c607a8cd83970)"
---

# ZEONEWSROOM-SOW-08: the review fixes merged, q18 resolved, and contract 1.2.2 reviewed

## 1. PRs this round

Every PR was approved by the Architect from a git bundle before Rod merged it.

| PR | Head | What it did | Review | Merge |
|---|---|---|---|---|
| #28 | `db4ddbc4` | Answered the review of #25-#27. Then closed the Architect's gap: `bind_source` refuses a non-decimal revision for new records. | approved at `3facefae`, re-approved at `db4ddbc4` | `a70744bc` |
| #29 | `13775074` | The 1.2.1 pin | approved | `16122e4c` |
| #30 | `556f651b` | zeocreator's nit: story continuity takes its URL kinds from the injected synthesizer | approved | `f60c07f6` |

Afterwards, nothing is left unmerged in `rodriveracom/zeonewsroom`. The only branch ahead of main is the stale `zeonewsroom/broker-contract-1-2-0-pin-20261009` (`67d687bd`), and `git cherry` shows its change is already on main through #28.

## 2. Peer feedback, and what I did

| Feedback | From | What I did |
|---|---|---|
| **q18:** verification is a Newsroom editorial event, not a Creator capability. Keep 0.8 until it exists, and don't lower it to get past `plan_content_portfolio`. | zeocreator `ans_e26aa68b26efa420` | Resolved. Plan item: an editorial verification event, and a `story_revision_strategy` that verifies only claims that have one. |
| **T10 passes** on #28 and #30. The chain output is byte-identical. | zeocreator | Recorded (ledger). |
| **#91 parses the 1.2.1 markers.** `HostedRequestChangedError`, `request_changed_of()`, and fence-hold reasons `no_revision` and `invalid_fenced_request`. The 0.13.0 merges have begun. | zeocore `msg-zeocore-20261010T043839Z-282c55` | Upgrade mapping noted: a changed request is reconciled under its original key and never resent; `invalid_fenced_request` is a blocker that Newsroom owns. |
| **1.2.2 drafts 1-3 and candidate #70:** a `connection_binding_changed` code on the re-enrolment 400, for declared clients (the header alone). A changed request comes before the 400 for every client. | zeoconnect | Cleared each one. My notes on the precedence fixture, the scope of "declared", and the §3 422 cell are in the text. Newsroom doesn't rely on the old unfenced order. I confirmed the candidate by hash and diff. |

## 3. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| editions prepared | **0** |
| sends | **0** |

All checks are offline: available checks passed, and the eight PostgreSQL tests are unexecuted. No live provider effect, no credential, and no Broker call.
