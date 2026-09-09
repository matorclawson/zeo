# ZEO runtime — issue602 residual correction review packet v3

Created 2026-09-09. Runtime source 0179baf0887b8c3aa1a9d6a67f7b6608dd39e369. Base main 5aee783b8b027eb73a4bb571277767515495fe58. Prior accepted checkpoint f4f1b7807a10f4b41ee69e72321e3fe1c0814d37. PR101 remains the implementation vehicle; this revision does not create another branch or PR.

This single flat Markdown file contains the relevant prior and latest elder reviews, all current cmd/internal/contracts sources and protocol files, changed base sources, complete diffs, Git commit/tree objects, uncached verification logs, final GitHub check receipt, isolated real-daemon receipt, failure evidence and runnable offline verifier. No codebase access is required. Source byte ranges and Git objects prove attribution and completeness; claimed execution receipts are supplied evidence, not an independent reviewer execution. Save the verifier block as verify.py and run python3 -I verify.py against this file. The embedded test driver also checks four packet corruption refusals.

## Requested verdict and scope

Both latest elders accepted checkpoint f4f1b7 as bounded technical closure, with no new blocker. Elder2 left residual C8, C9 and C10 and noted surviving C5/C6 mutants. This revision closes that specified work and one additional crash-recovery defect found by the new tests. Acceptance of this revision is not a request to accept live seat restoration or the whole unattended organization.

| Finding | Current behavior and discriminating evidence |
| --- | --- |
| C8 corruption isolation | Ingest, ObserveProvider and InvalidateEndpoint use the valid active policy scan; corrupt siblings remain HELD diagnostics. New-policy Create retains strict uniqueness scanning. Tests ingest and observe a healthy bound session, restart, invalidate it, refuse revival, refuse wrong epoch/session, and retain known supersession, beside malformed and semantically invalid siblings. |
| C9 prepared capacity adoption | Actual capacity Tick writes batch and command; a provider-driver fixture returns HANDOVER_READY; rotation Create with a distinct ID adopts without issuing another command, including after restart. Both legacy and current batch directories are exercised. Missing batch/policy, wrong ID/digest/sequence, changed command and changed policy authority refuse. A second rotation reusing the prepared command refuses after HELD or COMPLETE. |
| C10 operating counts | Real store-backed occurrences in two loops are recovered through operations.status and serialized JSON. Distinct expected counts 1/2/3/4/5 prevent confusing recorded/dispatched/completed/held/failed. Both recorded-to-held and dispatched-to-held are exercised. Accepted business outcomes remains null. |
| C10 exhaustion actuals | Test-owned crash fixtures retain old epoch/window/reset metrics and durable exhausted samples. Restart derives the earliest matching actual; two later ingestions must preserve it. The new test initially failed because Ingest overwrote the recovered actual with its later observation. Recovery and publication now share earliest matching selection. |
| C5 overflow | An observer blocks while 65 more notices enter a 64-entry buffer. The reader must return before release, and subsequent overflow handling must invalidate the bound policy. |
| C6 quota scope | A valid 100 percent sample warns despite a later 40 percent report. Other policies, epochs, windows, resets, stale samples and future samples must not contaminate the current 40 percent observation. |

The isolated mutation instrument runs the named behavioral tests against 18 deliberate defects: each of the three strict scans; always-true and always-false batch matching; reuse of an already adopted handover; omission of held count; omission of metric epoch; omission of sample recovery; newer metric publication; missing overflow invalidation; blocking overflow send; and omission of each of six high-water filters. Its exact committed input hashes, baseline output and every failing-test output are included. A build failure does not count as a rejected mutant.

## Evidence boundaries that remain

- Unattended GitHub delivery and automatic RESUME_WORK remain mechanically disabled pending durable release/path-lease and commission authority. No enabling change was made.
- Batch adoption uses the established fake provider and handover verifier. The COMPLETE case constructs valid durable state transitions to isolate single adoption; it does not exercise live cutover. Existing handover verification still requires the prepared artifact commit at predecessor HEAD.
- Codex overflow uses real notification handling and actual policy invalidation with an in-process blocked callback, not a live authenticated provider connection. Availability of installed-provider quota events remains unverified. Claude statusline integration remains manually composed.
- Runtime stores remain within the documented same-UID trust boundary. Account display labels do not establish authenticated account identity. No production credentials, sessions or endpoint configurations are changed by these tests.
- Exhaustion recovery can use retained durable samples only, bounded to 512 observations. It does not fabricate missing history. An empty isolated CLI daemon restart probe demonstrates wiring and refusal, not actual capacity forecasting or live rotation.
- PR101 checks must be COMPLETED/SUCCESS at the exact source above in the embedded receipt. Deep governance is explicitly SKIPPED. Local corpus verification is separate from its existing old released CLI with a 15-minute CI limitation. No successful corpus CI is claimed.
- The doc status strings saying pending verification are source-history context. The final gate and CI receipts in this packet determine which verification actually completed.

The accepted-checkpoint diff isolates this round's six files. The complete proposed diff separately covers the whole still-open PR101 relative to main. Prior packet v2 and its publication remain unchanged; this packet supersedes its implementation head and residual test-coverage claims.
