---
sow: zeoconnect-tools
project: zeoconnect
n: 1
rev: 8
schema_rev: 17
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: 2026-10-17
updated: 2026-10-18
supersedes: zeoconnect-tools-SOW-01-current-source-seam-and-review-index.md
requested_by: "operator directive 2026-10-18 to answer inbox, audit attributed work/PRs, update Architect main initiative and next goal, request guidance and continue current SOW"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
branch: records/zeoconnect-tools
last_host: Mac-mini.local
last_head_sow_repo: 60c1b75bdc5f0d7931047131f64ce09d1b7407cd
last_head_work_repo: 60c1b75bdc5f0d7931047131f64ce09d1b7407cd
issue_first: true
restaufwand: 1
restaufwand_unit: inventory_shape_and_independent_review_stages
done_when: "zeo --commit-check on this SOW returns zero failures; evidence hash membership verifies; missing seat lane qualifies and direct council verdict covers the complete Broker design at its exact named record head"
next_three_acts:
  - "Reply to maintainer acceptance and council rev8 verdict with exact scope, v2 P3-1 correction and P3-2 carried future-fixture requirement"
  - "Submit one exact whole-design static-review request through Ledger/council using the owner-accepted 60c1b75b package; do not claim D2 or integration approval"
  - "Update Architect: main initiative is governed Broker integration execution plus data-only results/MCP; next objective is whole-design review and lane/pin/priority ruling before separately minted implementation"
open_questions:
  - id: current-owner-seam
    q: "Maintainer ans_f5716a524eecc22a has no objection to index and confirms design ordering; replay case not re-verified line by line."
    status: RESOLVED
  - id: rev8-fit-review
    q: "Council zc-zctools-rev8-9f95-v1 ADEQUATE for exact named rev8 confirmation/examples at9f95992b; no P0-P2."
    status: RESOLVED
  - id: future-shared-fixtures
    q: "Carry council P3-2 into later owner-approved shared fixture implementation: cases4-6 need full candidates including next_page.operation, not narrative-only conformance claims."
    status: OPEN
  - id: whole-design-and-lane
    q: "Exact whole-design static review and narrow seat D2 lane/pilot pin still require council/Architect responses; no code authority inferred."
    status: OPEN
ledger:
  - claim: exact-rev8-fit-record-council-adequate
    state: FINDING
    commit: 9f95992bf8f0ff9abfb6daa559afcdf314336a4c
    check: "ZMAIL_INSTANCE=zeoconnect-tools zmsg show ans_a15687ed909d2f1b returns zc-zctools-rev8-9f95-v1 ADEQUATE for the three named rev8 files at this exact commit, static scope only"
    gate: direct council exact-record verdict
  - claim: whole-design-qualified
    state: HELD
    commit: 60c1b75bdc5f0d7931047131f64ce09d1b7407cd
    check: "none — no direct whole-design verdict, passing seat D2 or pilot-pin ruling has arrived"
---

# Revision 8 verdict and whole design review continuation

**Created:** 2026-10-17 · **Last-updated:** 2026-10-18 · **Status:** HELD on independent whole-design qualification; executing the verdict follow-up.

Main initiative remains the chartered governed Broker integration front door: explicitly composed package execution in custody, optional data-only component results and MCP through the same admitted operations/approvals/records. Current SOW01 is exclusively minted for records/design. The next objective is to obtain a scoped verdict on the complete owner-accepted design and the lane/pin/priority rulings that permit a separately minted implementation slice. The operator audit does not replace that scope or mint a code task.

## Inbox and acceptance scope

Read `ans_f5716a524eecc22a`: maintainer confirms #156 design's two append-only rows, attempt before dispatch, failure503/no dispatch, outcome after, refresh recorded with token rotation, and no third trail or MemberBroker policy bypass. It has no objection to our index but did not re-verify the replay case line by line. Reply with that exact limited acceptance; do not advertise runtime parity.

Read `ans_a15687ed909d2f1b`: `zc-zctools-rev8-9f95-v1` ADEQUATE at9f95992b for the rev8 confirmation, examples and exact source copy, no P0-P2, two P3s. It verifies required complete and scoped fallback/binding rules, class D label examples and exact source/hash correspondence. It explicitly excludes the whole Broker design and live conformance. Preserve the earlier reviewed bytes and attach the verdict only there.

## Executed P3 follow-up

[rev8-verdict-followup-v1.md](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/rev8-verdict-followup-v1.md) records both replies and the bounded correction. New [producer-rev8-examples-v2.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/producer-rev8-examples-v2.json) fixes P3-1: the partial component's own fallback now says more exists; the oversized-cursor expected text requires fallback_text and makes envelope plain_text optional. Original v1 remains unchanged and reviewed at its old commit. Four other cases are unchanged after JSON parsing.

[producer-rev8-v2-authoring-checks.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/producer-rev8-v2-authoring-checks.json) supplies actual input/output hashes and six recorded authoring assertions. These do not claim a canonical schema validator, producer, renderer or runtime test. P3-2 remains future shared-fixture work; v2 explicitly labels cases4-6 as descriptive and requires full candidate documents, including next_page.operation, when the shared fixture is implemented under its own approved scope.

## Work and PR audit

Both checkouts were clean at entry. Code/source main remains `e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c`; fork records readback was `60c1b75bdc5f0d7931047131f64ce09d1b7407cd`. Existing commits carry the exact sow line. No uncommitted old work required recovery; new record work from this continuation is committed and pushed after lint/checksum/diff checks.

No own PR is open in either upstream repository or fork. Other-seat ZEOconnect #155 is open (`ZEOCONNECT-UI-SOW-5`); org #874/#877/#878 are open with their own sow lines. Notify council/Ledger of this context while following its existing route decision: consolidated records integration by default, standalone records PR only on Architect ruling. Do not repeatedly reopen that settled question or resubmit other seats' source reviews as ours.

## Concrete whole-design request and next acts

The named package at `60c1b75bdc5f0d7931047131f64ce09d1b7407cd` is reviewable: whole-broker-design-review-index-v1.md, referenced accepted design v3, current-source/shared-service cases, exact rev8 source and producer confirmation. Maintainer's no-objection response is now available. Submit one exact static-review request through Ledger/council for those records, or ask for the precise prerequisite if that static review must wait. This does not bypass missing D2 or grant integration; a scoped fit verdict is not the whole-design verdict.

Update Architect with the pushed head, main initiative above, current PR audit and next objective. Ask priority, narrow D2-lane and pilot-pin guidance. Existing SOW remains active design work, so do not invent another identity; request a runtime-minted implementation SOW only when reviewed prerequisites permit it. All decisions, findings and ruling requests from this continuation are recorded here: yes.

## New manifest consumer question

Read the zeointegrations manifest proposal received during this continuation. [manifest-proposal-consumer-response-v1.md](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/manifest-proposal-consumer-response-v1.md) records a bounded no-objection to descriptive field types, with operation vocabulary, parser budgets, version semantics and provenance grammar still requiring owner agreement. It grants no ABI, Broker admission or implementation approval. Reply with this exact consumer position before coding.
