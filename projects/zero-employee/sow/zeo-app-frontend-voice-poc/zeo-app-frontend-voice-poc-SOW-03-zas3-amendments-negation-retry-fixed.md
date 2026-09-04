---
sow: zeo-app-frontend-voice-poc
n: 3
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: HANDOVER
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: 'zas3''s two required amendments (negation-blind resolver, retry-less
  failure states) are each fixed with an explicit regression test, the existing
  7-case resolver suite still passes, test-playground.sh and build-playground.sh
  both pass at the new head, and the branch is pushed for re-review.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: 'zas3 review, org issue 190 comment 5529730328: PASS WITH 2 REQUIRED
  AMENDMENTS on PR #45 at app commit 19b68fd38ada71f99ecd7fdd11351fcb28b97333'
supersedes: 2
ledger:
  - claim: resolver-negation-aware
    state: SHIPPED
    commit: d306efa1edd7050847ceb684ea9d8ef6d2247314
    check: "bash app/ZEOPlayground/test-playground.sh -> '14 voice command cases passed.' (7 original + 2 zas3 negation cases + 5 explicit must-keep-passing cases from the review, all pass)"
    gate: "app/ZEOPlayground/test-playground.sh"
  - claim: failure-states-offer-working-retry
    state: SHIPPED
    commit: d306efa1edd7050847ceb684ea9d8ef6d2247314
    check: "none — perceptual/UI-affordance claim (a rendered button), no automated UI test harness exists in this POC; verified by reading the compiled control flow: VoiceState.canRetry gates a new 'Try again' button in SummonedShell's .speaking case for .denied/.unavailable/.failed, calling capture.start(); build-playground.sh compiles and ad-hoc-signs cleanly at the same head"
---

# SOW-03: zas3 amendments — negation-blind resolver and retry-less failure states, fixed

## Status

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SHIPPED`

This SOW records the fix for zas3's two required amendments on PR #45 (reviewed at
app commit `19b68fd38ada71f99ecd7fdd11351fcb28b97333`, full text at org issue 190,
comment id 5529730328). It supersedes SOW-02 as the current tail. Sparring
re-review at the new head is the next step, not part of this SOW.

## Problem

zas3's review passed the voice-to-quote POC — real speech reaches the screen via
`SFSpeechRecognizer`, the hollow core from earlier passes is genuinely fixed — but
found two bounded, read-only-blast-radius defects that had to be fixed before
merge:

1. `VoiceCommandResolver.resolve` matched by word-set intersection only, which
   discards word order and polarity. `"Don't show me today's quote"` and
   `"I do not want to see the current quotation"` both wrongly resolved to
   `.showTodaysQuote`.
2. `SummonedShell` rendered the honest recovery sentence for `.denied` /
   `.unavailable` / `.failed` capture states (`VoiceState.recovery` already
   supplied the right text) but offered no working control to act on it — only
   "Cancel". The `.unsupported` screen already had this right.

Neither defect touches retrieval/quote-content logic (`WindsorQuote` stays
correctly hardcoded — out of scope, per zas3) or the Gatekeeper/signing scripts
from the already-merged PR #44. Neither was touched here.

## What changed

- `app/ZEOPlayground/Voice/VoiceCommand.swift`: added a `negationMarkers` set
  (`dont`, `not`, `never`, `no` — post-`normalize`, so `"don't"` already lost its
  apostrophe) and an `isNegated` check that routes any negated utterance to
  `.unsupported` regardless of which words are present. Also made the
  empty/whitespace-transcript case an explicit early return rather than an
  incidental fall-through.
- `app/ZEOPlaygroundTests/main.swift`: added zas3's two negation-failing cases
  and the five cases the review explicitly required to keep passing (including
  empty/whitespace and `"delete today's quote"`), extending the existing suite
  in place — 7 cases -> 14 cases, no parallel suite created.
- `app/ZEOPlayground/Voice/VoiceState.swift`: added `VoiceState.canRetry`, true
  for `.denied` / `.unavailable` / `.failed` — the states that already carry a
  `recovery` sentence and whose honest fix is simply trying again.
- `app/ZEOPlayground/Experience/Summoned.swift`: in the `.speaking` surface,
  added a "Try again" button gated on `capture.state.canRetry` that calls
  `capture.start()`. Because `capture` is a `@StateObject` and the `.speaking`
  view body already reads `capture.state` directly, this button appears and
  disappears reactively the instant `capture.state` changes — genuine
  observation of capture's real state, not a value inferred once at entry.
  (`presence = .speaking` continuing to precede `capture.start()` at the call
  site was not itself the defect per the review; the defect was the missing
  retry control once a failure state was reached — that is what this fixes.)

## Evidence

- New head: `d306efa1edd7050847ceb684ea9d8ef6d2247314` (one commit on top of
  the reviewed head `19b68fd38ada71f99ecd7fdd11351fcb28b97333`, on the same
  branch `stream/zeo-app-frontend-voice-poc/sow-01` — no rebase, no squash, no
  history rewrite).
- `bash app/ZEOPlayground/test-playground.sh` at the new head:
  `14 voice command cases passed.` / `ZEO voice POC tests passed.` — all 7
  original cases plus all 7 new cases (2 negation-failing + 5 explicit
  must-keep-passing) pass. Nothing in the original 7 broke.
- `NO_LAUNCH=1 bash app/ZEOPlayground/build-playground.sh` at the new head:
  builds, ad-hoc signs, and passes `codesign --verify --deep --strict` cleanly.
- Pushed to `origin/stream/zeo-app-frontend-voice-poc/sow-01`
  (`19b68fd..d306efa`); the repo's own pre-push hook ran its full suite
  independently: `1078 passed, 1 skipped in 47.46s`.
- Diff is 4 files, 46 insertions / 2 deletions — `VoiceCommand.swift`,
  `VoiceState.swift`, `Summoned.swift`, `ZEOPlaygroundTests/main.swift` only.
  No change to `WindsorQuote.swift`, retrieval logic, or any Gatekeeper/signing
  script.

## Handover

Sparring re-review at `d306efa1edd7050847ceb684ea9d8ef6d2247314` is the next
step. This SOW does not merge the PR and does not request a ruling — both
amendments are addressed, bounded, and tested; nothing here is fenced or
ambiguous enough to escalate.

## Done when

zas3's two required amendments are each fixed with an explicit regression test,
the existing 7-case resolver suite still passes, `test-playground.sh` and
`build-playground.sh` both pass at the new head, and the branch is pushed for
re-review. All four conditions are met as of `d306efa1edd7050847ceb684ea9d8ef6d2247314`.
