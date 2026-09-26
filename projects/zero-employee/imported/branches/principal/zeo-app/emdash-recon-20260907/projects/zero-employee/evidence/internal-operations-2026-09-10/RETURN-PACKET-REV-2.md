# Issue 679 — principal return packet, revision 2

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD for native acceptance and real-trial facts

Revision 2 supersedes RETURN-PACKET.md. It adds passed foreign-entity package/view and contractual-date tests, plus verified GitHub download readback. Source and application bytes are unchanged.

## 1. Disposition

The financial preparation implementation and automated/runtime validation are delivered as source 089f8f9621da54976260e95fc00108561237d400 and signed Zeo 0.4.0 build 12. **Stage 1 is still open.** The Mac is screen-locked, so actual-window keyboard, visual, accessibility and usable-content latency gates have not been performed. A compiler or gateway fixture is not their substitute. The technical Stage 0 reconciliation is complete; factual Stage 0 readiness remains open. Stage 2 needs a verified real entity/month/accounts and an agreed accountant intake/return format. Stage 3 requires three real months. Stages 4/5 and optional financial effects remain gated.

Next increment: unlock the same Mac; execute the actual native sequence below at 1280×800 and the existing 760×600 minimum in light and dark; repair every observed defect; measure native 20-sample latency and preserve captures. Then establish the real trial configuration and attributable accountant return. No narrowing of the elders acceptance set is approved by this packet.

Download: https://github.com/rodriveracom/zero-employee/releases/download/zeo-app-v0.4.0-operator-review.9/zeo-app-v0.4.0-operator-review.9.dmg
Matching standalone runtime: https://github.com/rodriveracom/zero-employee/releases/download/zeo-app-v0.4.0-operator-review.9/zeo-runtime-v0.4.0-operator-review.9-macos-arm64.zip
Both are review assets in the existing private repository and require authorized GitHub access. The runtime is separate to retain the small app installer; it updates an existing enrolled runtime and does not create a financial bootstrap.

## 2. Current-state reconciliation

Controlling commission: org issue 679 and its complete894-line attached brief dated 2026-09-10, retained verbatim as elders-brief-original.md with source.json. SOW 69 and 70 continue the prior native workspace commission. Work repository rodriveracom/zero-employee, branch master/zeo-internal-operations-20260910, inherited app baseline 702098f, domain/native integration 889390d, recovery corrections 089f8f9. Protected trunk remains unmerged; the change is stacked above existing PR 108.

| Existing home | Implementation and ownership | Evidence classification |
|---|---|---|
| Today, personal tasks and projects | Existing OperatorShell and OperatorWorkspace retained. Organization heading opens Money; no new top-level finance shell. | Source-present; inherited native gate passed; new route walkthrough held |
| Work and shared availability | Go Operator decisions carry optional typed MoneySubject entity/month; service projection uses existing shared planner and enrolled scope. | Locally demonstrated by service test and live work.list |
| Capture / Ask Zeo | Same text/system-dictation capture sends a proposed financial fact, optionally linked to existing work; bank observation remains independent until explicit match. | Runtime demonstrated; native interaction held |
| Quick Find / work detail | Search and work-context filters return canonical Go record IDs. | Store/native client demonstrated; end-to-end route walkthrough held |
| Money / Transactions / Documents / Month / Review | Native SwiftUI views reuse palette, shell, buttons, forms, Quick Look and gateway. Swift owns drafts, retry references and read-only caches; Go owns exact records, authority, provenance and versions. | Source-present plus client/runtime demonstrations; visual acceptance held |
| Meetings and consoles | Existing capture and read-only console components remain in their original homes. | Existing qualified regression checks passed; broader historical holds unchanged |

No part of this increment has operator visual acceptance yet. Later commercial workflows are proposed/gated. No real accountant trial is classified as demonstrated or accepted.

## 3. Requirements map

Paths below are relative to the work repository at 089f8f9. Test evidence is retained under the private org evidence directory internal-operations-2026-09-10/validation-v1. PASS means the stated local behavior was demonstrated; it does not imply real-world or human acceptance.

| Brief section | Implementation | Evidence / disposition |
|---|---|---|
| 0–2 execution, continuity, trial scope | OperatorShell.swift:68,161; docs/operator-money-preparation-v1.md | Existing homes retained; real facts and native stage held |
| 3 model, ownership, exact money | internal/money/model.go, store.go, mutations.go:65 | Exact minor-unit arithmetic, verified account ownership, separate ventures; unit and authority tests |
| 4 state/provenance/versioning | import.go, document_correction.go, review.go:245 | Originals immutable; source rows and optimistic revisions; tested |
| 5–6 native IA/opening | OperatorMoneyViews.swift; projection.go opening | Cap/urgent projection tested; actual rendering held |
| 7 prepared review | OperatorMoneyReview.swift:69; review.go:21 | Durable current/evidence/draft and version conflicts tested; native hold/relaunch held |
| 8 capture/import | OperatorMoneyForms.swift:239; import.go; mutations.go:495 | Explicit mapping, proposal capture, deterministic matching; UI held |
| 9 period/accountant | package.go:81; review.go:169,245 | Independent extracted package and synthetic gateway correction passed; real return held |
| 10 calendar/attention | internal/service/operator_money.go; internal/operator/plan.go | Existing shared availability projection tested; native scheduling scenarios held |
| 11 offline/recovery | OperatorMoneyStore.swift:76,168,184,266 | Cache enrollment separation and transport outage tested; actual-window original recovery held |
| 12 native quality | Native forms, semantic palette, stable routes; native-macos-delight skill | Native build passed; keyboard/accessibility/visual and latency gates held |
| 13 contract | protocol/operator-v1.schema.json; internal/operator/store.go; service/operator_money.go | Same v1 gateway, scoped input, durable operation ID, known methods/capabilities tested |
| 14 later commercial continuity | Durable relationship, obligation, business object, allocation and mirror types | No Stage 4/5 workflow completion claimed; later-stage |
| 15–16 stages/measurement | Effort records and month report; explicit unknown accountant time | Storage behavior tested; real baseline and three-month disposition held |
| 17–18 fixtures/acceptance | money_test.go, acceptance_test.go, service/operator_money_test.go, OperatorMoneyTests.swift | Per-AT status below; required native gates remain open |
| 19 automatic failure checks | Exact money, original retention, no unsupported cash, authority denial, no hidden rules | Deterministic checks passed; no fabricated native/real acceptance |
| 20–21 return/direction | This self-contained packet | Reviewable delivery; overall commission remains open |

| AT | Scenario | Status | Implementation / evidence / remaining condition |
|---|---|---|---|
| AT-01 | Current-shell integration | HELD | OperatorShell.swift:68,161; existing organization and local Money routes. Native walkthrough held. |
| AT-02 | Contextual expense entry | HELD | OperatorMoneySearch.swift; OperatorShell.captureFinancial; mutations.go capture/link and work filter tests. Native route identity walkthrough held. |
| AT-03 | Entity ownership | HELD | mutations.go assign; entity/account ownership guard and negative test. Review UI held. |
| AT-04 | Brand/entity distinction | PASS locally demonstrated | money_test.go configuration with Studio and Teaching in one entity; state inspection. |
| AT-05 | Exact money | PASS locally demonstrated | Fixture A: GBP 129000 minor closing balance; cashFlow money out 25000, refunds 4000, net out 21000; own transfers excluded. |
| AT-06 | Re-import | PASS locally demonstrated | TestFixtureABalancesReimportTransfersRefundAndAllocations plus process interruption test; no duplicate replay. |
| AT-07 | Duplicate-looking genuine rows | PASS locally demonstrated | TestImportAmbiguityPendingLifecycleAndCoverage retains distinct stable source IDs. |
| AT-08 | ID-less overlap | PASS locally demonstrated | Same import test retains ID-less overlap as ambiguous. |
| AT-09 | Malformed row | PASS locally demonstrated | Same import test retains malformed row and incomplete control coverage. |
| AT-10 | Ambiguous date/sign | HELD | Explicit CSV date/sign/column mapping in import.go and OperatorMoneyForms.swift. Contract rejection tested; UI held. |
| AT-11 | Pending → booked | PASS locally demonstrated | Import state transition test retains one pending-to-booked movement. |
| AT-12 | Own-account transfer | PASS locally demonstrated | Fixture A transfer pairing retains both owned-account movements; cashFlow test. |
| AT-13 | Refund | HELD | Fixture A linked refund and original retained; native inspection held. |
| AT-14 | Split payment | PASS locally demonstrated | Fixture A exact GBP 500 allocation to GBP 300 and GBP 200 obligations. |
| AT-15 | Over-allocation | PASS locally demonstrated | Allocation test rejects over-allocation and mismatched currency/precision. |
| AT-16 | Document duplicate | PASS locally demonstrated | Original dedup test preserves one content hash and capture provenance. |
| AT-17 | Dictated expense | PASS locally demonstrated | TestCaptureEvidenceDisagreementAndVersionedReview: proposed dictated fact leaves eight bank observations and links to the same observation. |
| AT-18 | OCR/source disagreement | HELD | Synthetic OCR total conflict marks evidence insufficient and matching ambiguous; original byte identity tested. Native review held. |
| AT-19 | Evidence absent | HELD | TestMissingEvidenceExplanationAndAttributableNotRequired proves distinct states and attributable basis. UI held. |
| AT-20 | One-off assignment | PASS locally demonstrated | Original-document/assignment test confirms one-off assignment creates no rule. |
| AT-21 | Scoped rule correction | PASS locally demonstrated | TestExplicitRulesAndAtomicMixedAmountBatch confirms explicit rule application and disabled-rule affected records. |
| AT-22 | Batch correction | HELD | Same test proves atomic selected-record correction across exact different amounts; native selection count held. |
| AT-23 | Review interruption | HELD | Review test saves current question/evidence/draft, holds and resumes same review. Native kill/relaunch held. |
| AT-24 | Source revision during review | PASS locally demonstrated | Concurrent assignment then old review save returns version conflict. |
| AT-25 | Closing review | PASS locally demonstrated | Review finish with unanswered proposals is refused. Native failed-save continuation repaired. |
| AT-26 | Opening cap | HELD | opening() cap tested with nine urgent groups. Actual-window cap held. |
| AT-27 | Urgent overflow | HELD | Opening fixture retains urgent count 9 and earliest 2026-10-01T12:00Z; native presentation held. |
| AT-28 | No supported cash | HELD | Incomplete coverage suppresses unsupported balance in projection; actual missing-source UI held. |
| AT-29 | Historical statement | HELD | Historical source/as-of fields in opening projection; actual date label inspection held. |
| AT-30 | Unknown forecast | LATER / CAPABILITY GATED | Forecast measure omitted; no forecast engine enabled. |
| AT-31 | Multi-currency | PASS locally demonstrated | Separate USD/GBP projection and Swift exact formatting beyond 2^53 tested; no conversion. |
| AT-32 | Tax reserve | LATER / CAPABILITY GATED | Tax reserve omitted; no tax-liability or earmark display enabled. |
| AT-33 | Complete row accounting | PASS locally demonstrated | Import report retains all source rows with dispositions, including rejected/ambiguous; source-rows.csv. |
| AT-34 | Package portability | PASS locally demonstrated | Roundtrip instrument extracts ZIP independently, verifies every manifest hash and evidence path using Python standard library. |
| AT-35 | Export safety | PASS locally demonstrated | TestCSVFormulaSafetyAndUnknownEffort and package tests neutralize formula-bearing schedule text; originals retained unchanged. |
| AT-36 | Export vs handoff | PASS locally demonstrated | Gateway export leaves ready_for_handoff and empty handoff source; does not claim receipt. |
| AT-37 | Accountant correction | PASS locally demonstrated | Synthetic attributable return SYNTHETIC-R1 updates same record revision 1 to 2. Real accountant evidence remains required at Stage 2. |
| AT-38 | Stale correction | PASS locally demonstrated | Gateway and store tests reject stale return; revision 2 unchanged. |
| AT-39 | Late evidence | PASS locally demonstrated | Gateway creates package v2 with predecessor/delta; first ZIP remains byte-identical. |
| AT-40 | Reviewed vs filed | PASS locally demonstrated | handoff() state machine requires separate attributable handoff/ack/review; no filed/ledger-closed transition exists. |
| AT-41 | Recipient/package binding | LATER / CAPABILITY GATED | No external send capability; recipient/package send binding remains gated before any future send. |
| AT-42 | Uncertain effect | LATER / CAPABILITY GATED | No payment/send capability or automatic external retry; future effect tests required before enabling. |
| AT-43 | Stage-one write boundary | PASS locally demonstrated | Gateway capability test rejects money.send, money.pay and money.accounting.write. |
| AT-44 | Shared availability | HELD | Service test projects financial review into existing work.list and shared availability window; native conflict scenario held. |
| AT-45 | Due date vs session | PASS locally demonstrated | Private boundary test creates a source-backed bill, holds review until October 3 and verifies the whole obligation is byte-identical, including its September 5 contractual due date. |
| AT-46 | Missed session | HELD | Existing shared work plan and saved held review; native missed-session discovery held. |
| AT-47 | Preparation not ready | HELD | No prepared questions returns explicit no_prepared_questions; native missing-evidence scenario held. |
| AT-48 | Background completion | HELD | Async projection refresh and context guards preserve selected route; actual focus observation held. |
| AT-49 | Navigation return | HELD | Route/back stack, filter, selected record anchor and original cache present; complete native return/scroll evidence held. |
| AT-50 | Runtime/network outage | HELD | Native client test removes its own transport, retains projection and disables writes; full offline original/recovery window test held. |
| AT-51 | Import crash | PASS locally demonstrated | Child process exits 77 before and after atomic commit; same operation resumes without loss or duplication. |
| AT-52 | Access scope | PASS locally demonstrated | Two entities configured through the domain boundary: foreign original absent from scoped documents and every ZIP entry; cross-entity file/link refused. An injected inconsistent relationship makes export fail closed. Read-only/revoked/foreign-project gateway tests also pass. |
| AT-53 | Secrets | PASS locally demonstrated | Focused private-key/token patterns and credential filenames checked across 31 synthetic package/log entries; no matches. Scope is these synthetic outputs, not arbitrary real free text. |
| AT-54 | Keyboard completion | HELD | Return/Escape/Cmd-S and native form controls implemented; complete keyboard journey held. |
| AT-55 | Accessibility | HELD | Native controls, semantic statuses and AX labels implemented; keyboard focus/accessibility inspection held. |
| AT-56 | Native visual quality | HELD | Semantic light/dark layout and adaptive action groups implemented; actual 1280×800 and minimum-size captures held. |
| AT-57 | Local responsiveness | HELD | Runtime-only 20-sample p95 opening 8.032 ms, record 8.156 ms, search 8.365 ms at 1,000 transactions/201 docs. Native <=500ms/<=1s targets remain unmeasured. |
| AT-58 | Effort completeness | LATER / CAPABILITY GATED | Effort storage retains outside, setup, close, estimates and unknown intervals; real complete monthly baseline not supplied. |
| AT-59 | No burden shifting | LATER / CAPABILITY GATED | Accountant effort remains unknown, not zero; no attributable real rework feedback yet. |
| AT-60 | Three-month outcome | LATER / CAPABILITY GATED | Requires three comparable real months; no premature reduction claim. |
| AT-61 | Order identity | LATER / CAPABILITY GATED | Order/reprint lifecycle is gated to Stage 4/5; no fulfillment completion claim. |
| AT-62 | Commercial distinctions | LATER / CAPABILITY GATED | Selected commercial engagement end-to-end workflow is later-stage, not enabled by this increment. |
| AT-63 | Console continuity | PASS locally demonstrated | make verify-operator-shell passes existing console client recovery/build checks. Read-only console scope preserved; no broader interactive-console acceptance claimed. |
| AT-64 | Capture continuity | PASS locally demonstrated | make verify-operator-shell passes existing capture invariants, component reuse/removal and app build. Existing recording scope only; no new audio hardware acceptance claimed. |

## 4. Native journey

**Actual screen evidence is absent for this increment.** The production app was launched with an isolated synthetic connection; the established actual-window instrument reports accessibility/screen-capture permission available but screen_locked=true and refuses input/capture. No lock bypass was attempted. The following sequence is implemented and awaiting execution, not an observed success story:

1. Existing organization heading → Money. Start with absent coverage and confirm no fabricated cash figure. Capture an expense through existing Ask Zeo text/system dictation; inspect proposed status; navigate via work and Quick Find to the same durable identity.
2. Add statement original using native file panel. Confirm account, date layout, sign and column mapping; inspect rejected/ambiguous rows and control totals; explicitly accept import. Exercise identical re-import and genuine lookalike rows.
3. Transactions → selected record → retained original via Quick Look. Correct context once, then a mixed-amount selection; confirm exact count and each result. Return to the same filter/selection/scroll anchor.
4. Existing prepared work → financial Review. Enter a draft, inspect evidence, hold, navigate away, quit/relaunch and resume the same question/context. Force a stale revision and confirm failed save neither advances nor erases the draft. Refresh must not steal focus.
5. Month → coverage/questions → prepare/export immutable package. Export leaves handoff unrecorded. Import an attributable correction file, inspect same record revision and new package delta. Exercise an unmapped/stale return.
6. Disconnect the test transport; inspect an already cached original, retain drafts, refuse writes, reconnect and reconcile. Throughout, use keyboard traversal/Return/Escape/Cmd-S and verify existing recording stop/pause controls and console navigation.

## 5. Data and authority contracts

Go owns Entity, Account, Observation, Document, ImportBatch and row dispositions, Context, Relationship, Obligation, Allocation, BusinessObject, AccountingMirror, Correction, Question, Review, Period, Package, Rule, Capture and Effort. Runtime storage is under the normal runtime root and partitioned by enrolled organization/project plus entity. Atomic commits use locking, sync and rename. An applied-operation receipt resides in the same business commit and closes the crash gap with the gateway registry. Swift stores projections, drafts, original inspection copies and retry intent, never authoritative offline financial decisions.

Money uses signed 64-bit minor units transmitted as decimal strings with currency and scale 0–4; overflow, precision loss and unsupported conversion are refused. Statement source IDs establish duplicates; ID-less overlap remains reviewable. Source originals are SHA256 identified; every parser row retains its disposition. CSV schedules guard formula-bearing text; original bytes remain unaltered. Pending/booked, evidence, matching, context and accounting statuses are independent.

The existing OperatorGateway protocol remains version 1, adding scoped money methods and optional MoneySubject on existing decisions. Read, intake and decide capabilities remain enrolled-device authorities; mutations require operation_id and expected_revision. Source corrections, rules, assignments, review and packages are local preparation. No payment, external send or ledger-write method is reachable. Books remain external authority. Export, handoff, acknowledgement, accountant review, ledger closure and filing are not conflated.

Portable adapters: explicit-csv-v1 mapping; zeo-portable-v1 package; zeo-correction-v1 return wrapper with author/reference/kind/record/record_revision/reason and kind-specific fields. Different real accountant formats require a verified adapter. Native imports require explicit agreement, not guessed headers or inferred consent. See included runtime contract for complete return shape.

## 6. First-trial readiness

| Fact | Verified state |
|---|---|
| Real entity, legal owner, ventures | Not supplied; cannot infer from brand or repository name |
| Month, timezone and complete account coverage | Not supplied for real trial |
| Accountant/ledger and accepted statement/intake/return format | Not supplied; portable format agreement exists only in synthetic fixture |
| Enrolled production connection on this Mac | Absent; no production connection.json was created |
| Synthetic execution configuration | Example Media Ltd, September 2026, Europe/London, Studio/Teaching, GBP current/reserve; explicitly synthetic |
| Synthetic runtime | Existing Go daemon and enrolled Operator gateway under a private fixture root; matching financial implementation, no parallel financial API |
| Real attribution/feedback | No actual accountant response or effort measurement supplied |

Operator was asked for real entity/month/accounts/currencies/timezone/ledger and agreed formats. Those factual prerequisites remain unanswered. No invented production identity, financial data, credentials or consent was introduced.

## 7. Validation

Workstation: Mac16,11, 64 GiB memory, Apple Silicon, macOS 26.6.2 build25G83; Swift 6.3.3. Review app:0.4.0 build 12, source089f8f9. Actual user iMac behavior is not inferred from this Mini.

- `make verify`: PASS. Python 1168 passed, 1 skipped; all Go race packages passed. Full log retained, not only green markers.
- `make verify-operator-shell`: PASS on corrected source. Existing client/capture/components checks, new Money cache/draft/exact-format tests and native build.
- `build/operator-client/money-tests --connect <isolated fixture connection>`: PASS. Native client reads eight exact durable records through the enrolled gateway; removing only its own copied transport preserves observation and disables writes.
- Private boundary instrument against unchanged source `089f8f9`: both added race tests passed. Foreign entity evidence is excluded, even an inconsistent persisted cross-entity relationship makes export fail closed, and review deferral preserves the full contractual obligation.
- Go process fault injection: process exits 77 before/after business commit; replay resumes one operation without loss/duplicates.
- `zeo-money-roundtrip-v1.py`: PASS through actual framed gateway; independent ZIP extraction, manifest/evidence references, export state, attributable synthetic correction, preserved old package and stale return.
- 20 warm runtime reads on 1,000 transactions/201 documents: p95 opening 8.032 ms, record 8.156 ms, filtered search 8.365 ms. These are runtime timings, not usable native content latency. Native targets remain 500 ms/1 s and are unmeasured.
- Native environment probe: permissions available; screen locked. No actual screenshots, AX focus traversal or new visual PASS.

Observed failures retained: full gate initially rejected a missing protocol release fragment, then passed after the fragment was added; review-save Bool refactor briefly failed Swift compilation for a missing explicit return, corrected and rebuilt. Client audit found stale runtime cache/transfer state and failed-save advancement; corrected before final signing. The earlier signed source889390d candidate was not published.

Developer ID signature: Developer ID Application: Rodrigo Rivera (4CY8NU24K8). App and DMG notarization Accepted, tickets stapled, local mounted app and DMG accepted by Gatekeeper. DMG size 4,860,121 bytes (4.86 MB), SHA256 `08efcb820a072c4b08d1cc7cd1fa5d5fcbc9495a6739fc920110a52b0bf68253`. App notary `cd17b2ba-faa4-4d05-8ea1-4986baec0a28`; DMG notary `5a40c1fa-d07a-48dc-bfdc-17b8555dfdc8`. No model weights or private user data are bundled.

Matching standalone runtime ZIP: 6,181,251 bytes; SHA256 `f022c9f49d7dfd65530209aeadb2c1d6439b96584b8684ff184f8aef4deba5d5`; notary `e2f3aa9a-d071-413d-9714-4bba23167ea8` Accepted. The standalone CLI is Developer ID signed; it has no stapled app ticket. Installation does not supply production enrollment. GitHub download readback passed: every published asset matched the local receipt; the downloaded DMG and mounted app passed signature, stapled-ticket and Gatekeeper checks. The model-free small-bundle catalog matched the source.

## 8. Operator experience evidence

The session exercised synthetic programmatic/runtime and native-client tasks only. No actual operator financial administration session was observed. Active operator minutes, outside work, interruptions, misnavigation and accountant rework are unknown, not zero. Runtime execution duration and engineering time are not used as an effort baseline. Month reports retain confirmed/estimated/unknown intervals and separate setup, close and accountant effort; there is no claim of reduced burden or Apple Design Award quality from automated tests.

## 9. Accountant round trip

Synthetic return reference SYNTHETIC-R1, author Synthetic Accountant, original hash 5b29a62cc1db9510aca79fcc6c516813482189e88b5d2c52fcaadf2b02180c44. Record fbe5120b7795746cc04649c99532b527 remains the same identity; revision 1→2 assigns its exact GBP 120 amount to Teaching.

Package v1: 02086e1091c0cd55e310af99891ac469, SHA256 c19debbb073762887c219a45e5764c8d3df0619f36054fb7ee1aceaba48acdcd. Package v2: b05af7d4ec9345334578171b9288bf38, SHA256 9b38085c65b7d1437fea5c8000957747fb0cf3a9b7ba4ddb4c4a60a4f6006508. Version 2 includes its predecessor and correction delta; version 1 bytes remain unchanged. Export was recorded; handoff/acknowledgement/accountant-reviewed were not asserted. The duplicate stale return is retained as a version conflict and cannot overwrite revision 2. These are local synthetic artifacts, never evidence of a real accountant receiving or accepting a package.

## 10. Remaining limits

Native Stage 1 acceptance remains held by the locked screen, including full keyboard flow, appearance/minimum-size inspection, focus, interrupted review and on-screen latency. Dedicated foreign-entity package/view, contractual-date and focused secret-output checks passed for the synthetic artifacts. The actual real trial and agreed adapter facts are missing. There is no live bank integration, automatic OCR authority, payment/send/ledger-write capability, tax reserve, forecast engine, commercial fulfillment acceptance or three-month outcome. Unsupported/offline authority remains unavailable; prepared originals, drafts and immutable packages remain available within their verified scope.

An already enrolled runtime must run the matching Go implementation for Money. Installing the small native app alone cannot add methods to an older runtime. The separate signed runtime archive preserves that boundary; no synthetic enrollment is installed as production. No new dependency, external financial message, payment, accounting write or protected-trunk merge was performed.
