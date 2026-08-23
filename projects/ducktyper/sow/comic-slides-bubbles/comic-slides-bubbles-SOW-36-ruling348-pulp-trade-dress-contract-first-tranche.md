---
sow: comic-slides-bubbles
project: ducktyper
n: 36
rev: 1
schema_rev: 17
incarnation: 22a34801
created: 2026-08-22
updated: 2026-08-22
supersedes: 35
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/ducktyper-master-session-20260822
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-work-session-20260822
branch: codex/2026-08-22-session
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: c0e1cb301979520729387245d7a62c3c0ffc6c1e
requested_by: "RULING-348, dispatched by Ducktyper Master on 2026-08-22 under the operator's session-branch cadence"
resolved_by: "ruling: RULING-348"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
done_when: "RULING-348's five-cover, two-brand conformance matrix and operator-eyes gates are met; NOT yet met"
restaufwand: 6
ledger:
  - claim: pulp-trade-dress-descriptor-contract-landed
    state: SHIPPED
    commit: "ducktyper@c0e1cb30"
    check: "optional-as-a-whole and strict-within coverTradeDress descriptor slice; palette-reference validation; fail-closed Node resolver; resolved values threaded into protocol browser props and manifest. @sa/brand-descriptor 32/32 tests, focused covers 2/2, both packages typecheck and strict lint green. No comic-slides -> covers import added; the existing covers -> image -> comic-slides dependency direction remains intact."
  - claim: canonical-logo-bytes-are-a-real-operator-checkpoint
    state: BLOCKED
    commit: "ducktyper@c0e1cb30"
    check: "Neither production brand currently has a canonical committed lockup SVG suitable for RULING-348's logo-ref and 200px legibility gates. The stream correctly declined to fabricate taste assets or put placeholder refs into either descriptor."
open_questions:
  - id: canonical-cover-lockups
    text: "Which committed canonical SVG lockup should each production brand use for coverTradeDress.logoRef?"
    status: open
next_three_acts:
  - "operator/brand-art supplies or designates the two canonical lockup SVGs"
  - "declare the slice in both production descriptors and build the pulp browser renderer with composeWorld hero occupancy >= 0.62"
  - "run the five-cover/two-brand grid, 200px/logo and pair gates, then record operator eyes"
---

# SOW — RULING-348 first implementation tranche

The mechanism is now real without creating a second brand file or reversing the live
package dependency direction. Brand-specific cover trade dress is an optional slice of
the existing descriptor; when present it is strict, palette references fail closed, and
the Node cover producer passes resolved pure data into the browser render request.

This is deliberately a progress filing. No pulp cover is claimed rendered. The binding
remaining condition is real brand art: RULING-348 requires a canonical SVG lockup and a
200px legibility gate for both brands, while neither descriptor currently has such a
committed asset to name. Inventing those pixels would be an operator-taste decision, not
an engineering default.
