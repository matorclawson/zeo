# Issue 679 — principal return packet, revision 3

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD for native acceptance and real-trial facts

Revision 3 supersedes RETURN-PACKET-REV-2.md. It delivers the fresh-install Organizations and explicit Money entry repair, signed build 13, actual native review recovery, batch assignment, opening captures and measured native load timings. The complete 64-scenario matrix remains intact.

## 1. Disposition

The financial preparation implementation and discovery repair are delivered as source e8104259a39675bea487d0f1f728456b20492d48 and signed Zeo 0.4.0 build 13. A fresh installation now always shows Organizations; importing the existing enrolled connection exposes an explicit Money entry. Unsupported runtimes show a support message and functional recheck. This fixes the operator's report that the latest DMG exposed no financial preparation.

**Stage 1 remains open.** The Mini is unlocked. Actual native discovery, enrolled connection import, Money/transaction navigation, mixed-amount batch assignment with Return, held review restart/resume, opening light/dark captures and native timing targets have now been demonstrated. Remaining complete keyboard/accessibility, fixture-D visual/urgency, native capture/import/accountant-return and outage/context sequences remain explicit below. Stage 2 still needs verified real entity/month/accounts and an agreed accountant intake/return format. Stage 3 requires three real months. No narrowing of the elders acceptance set is approved by this packet.

Next increment: finish the remaining native scenarios using the unlocked Mini and signed candidate, repairing observed defects before claiming Stage 1 acceptance. Establish the actual enrolled production connection and real trial facts without inferring legal ownership or accountant agreement.
Download: https://github.com/rodriveracom/zero-employee/releases/download/zeo-app-v0.4.0-operator-review.10/zeo-app-v0.4.0-operator-review.10.dmg
Matching standalone runtime: https://github.com/rodriveracom/zero-employee/releases/download/zeo-app-v0.4.0-operator-review.10/zeo-runtime-v0.4.0-operator-review.10-macos-arm64.zip
Both are review assets in the existing private repository and require authorized GitHub access. The runtime is separate to retain the small app installer; it updates an existing enrolled runtime and does not create a financial bootstrap.

## 2. Current-state reconciliation

Controlling commission: org issue 679 and its complete894-line attached brief dated 2026-09-10, retained verbatim as elders-brief-original.md with source.json. SOW 69 and 70 continue the prior native workspace commission. Work repository rodriveracom/zero-employee, branch master/zeo-internal-operations-20260910, inherited app baseline 702098f, domain/native integration 889390d, recovery corrections 089f8f9, organization discovery repair e810425. Protected trunk remains unmerged; the change is stacked above existing PR 108.

| Existing home | Implementation and ownership | Evidence classification |
|---|---|---|
| Today, personal tasks and projects | Existing OperatorShell and OperatorWorkspace retained. Always-visible Organizations uses shared enrollment; explicit Money entries live under connected scopes. | Actual native empty/install/connect/Money/Today/Cmd-N route demonstrated |
| Work and shared availability | Go Operator decisions carry optional typed MoneySubject entity/month; service projection uses existing shared planner and enrolled scope. | Locally demonstrated by service test and live work.list |
| Capture / Ask Zeo | Same text/system-dictation capture sends a proposed financial fact, optionally linked to existing work; bank observation remains independent until explicit match. | Runtime demonstrated; native interaction held |
| Quick Find / work detail | Search and work-context filters return canonical Go record IDs. | Store/native client demonstrated; end-to-end route walkthrough held |
| Money / Transactions / Documents / Month / Review | Native SwiftUI views reuse palette, shell, buttons, forms, Quick Look and gateway. Swift owns drafts, retry references and read-only caches; Go owns exact records, authority, provenance and versions. | Actual opening and review windows inspected; complete long-label/accessibility journey remains held |
| Meetings and consoles | Existing capture and read-only console components remain in their original homes. | Existing qualified regression checks passed; broader historical holds unchanged |

No part of this increment has operator visual acceptance yet. Later commercial workflows are proposed/gated. No real accountant trial is classified as demonstrated or accepted.

## 3. Requirements map

Paths below are relative to the work repository at e810425; inherited line references identify the earlier implementation and file paths remain stable. Test evidence is retained under the private org evidence directory internal-operations-2026-09-10/validation-v1. PASS means the stated local behavior was demonstrated; it does not imply real-world or human acceptance.

| Brief section | Implementation | Evidence / disposition |
|---|---|---|
| 0–2 execution, continuity, trial scope | OperatorShell.swift:68,161; docs/operator-money-preparation-v1.md | Existing homes retained; real facts and native stage held |
| 3 model, ownership, exact money | internal/money/model.go, store.go, mutations.go:65 | Exact minor-unit arithmetic, verified account ownership, separate ventures; unit and authority tests |
| 4 state/provenance/versioning | import.go, document_correction.go, review.go:245 | Originals immutable; source rows and optimistic revisions; tested |
| 5–6 native IA/opening | OperatorMoneyViews.swift; projection.go opening | Cap/urgent projection tested; normal/incomplete opening rendered light/dark; fixture D urgency remains held |
| 7 prepared review | OperatorMoneyReview.swift:69; review.go:21 | Durable current/evidence/draft and version conflicts tested; native hold/restart/resume preserves same question and draft |
| 8 capture/import | OperatorMoneyForms.swift:239; import.go; mutations.go:495 | Explicit mapping, proposal capture, deterministic matching; UI held |
| 9 period/accountant | package.go:81; review.go:169,245 | Independent extracted package and synthetic gateway correction passed; real return held |
| 10 calendar/attention | internal/service/operator_money.go; internal/operator/plan.go | Existing shared availability projection tested; native scheduling scenarios held |
| 11 offline/recovery | OperatorMoneyStore.swift:76,168,184,266 | Cache enrollment separation and transport outage tested; actual-window original recovery held |
| 12 native quality | Native forms, semantic palette, stable routes; native-macos-delight skill | Native gates and measured latency targets passed; full keyboard/accessibility and long-label appearance checks remain open |
| 13 contract | protocol/operator-v1.schema.json; internal/operator/store.go; service/operator_money.go | Same v1 gateway, scoped input, durable operation ID, known methods/capabilities tested |
| 14 later commercial continuity | Durable relationship, obligation, business object, allocation and mirror types | No Stage 4/5 workflow completion claimed; later-stage |
| 15–16 stages/measurement | Effort records and month report; explicit unknown accountant time | Storage behavior tested; real baseline and three-month disposition held |
| 17–18 fixtures/acceptance | money_test.go, acceptance_test.go, service/operator_money_test.go, OperatorMoneyTests.swift | Per-AT status below; required native gates remain open |
| 19 automatic failure checks | Exact money, original retention, no unsupported cash, authority denial, no hidden rules | Deterministic checks passed; no fabricated native/real acceptance |
| 20–21 return/direction | This self-contained packet | Reviewable delivery; overall commission remains open |

| AT | Scenario | Status | Implementation / evidence / remaining condition |
|---|---|---|---|
| AT-01 | Current-shell integration | PASS locally demonstrated | Organizations is visible without enrollment; signed build13 native connection import exposes explicit Money, full-card edge click opens it, and Cmd-N from Organizations reveals Inbox editor. Existing shell remains intact. |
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
| AT-22 | Batch correction | PASS locally demonstrated | Signed native build13 selected Cables GBP48 and Printing GBP80, showed exactly two records, focused Basis, and committed with Return. Both canonical records advanced to revision2 with distinct exact allocations to Studio and the same attributable basis; no rule created. |
| AT-23 | Review interruption | PASS locally demonstrated | Actual native review e408f8e262f2d21193312ffe0d521a25 held with current question09994f3691d71e1e4842a460afb1f405 and typed draft; process restart reopened the same draft/question and Resume advanced revision4 to6. Before/after durable JSON and actual Light capture retained. |
| AT-24 | Source revision during review | PASS locally demonstrated | Concurrent assignment then old review save returns version conflict. |
| AT-25 | Closing review | PASS locally demonstrated | Review finish with unanswered proposals is refused. Native failed-save continuation repaired. |
| AT-26 | Opening cap | PASS locally demonstrated | Projection cap tests plus actual signed opening at1280x800 and actual760x652 minimum show one supported measure/two groups; missing-source load fixture shows no cash measure/one group. Fixture D urgent overflow remains separately held underAT27. |
| AT-27 | Urgent overflow | HELD | Opening fixture retains urgent count 9 and earliest 2026-10-01T12:00Z; native presentation held. |
| AT-28 | No supported cash | PASS locally demonstrated | 1000-transaction/200-document native fixture lacks its Reserve statement. Actual Light opening at both sizes states the precise missing source and displays no invented zero/current-cash amount. |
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
| AT-54 | Keyboard completion | HELD | Native file picker with Cmd-Shift-G/Return, Cmd-N task entry, focused batch Basis with Return, and review Cmd-S demonstrated. Entire first-trial keyboard journey is still incomplete. |
| AT-55 | Accessibility | HELD | Actual AX button/checkbox/textfield names and focused batch editor observed. Complete focus traversal, keyboard navigation mode and evidence alternatives remain to verify. |
| AT-56 | Native visual quality | HELD | Normal/incomplete opening captured and inspected in Light/Dark at1280x800 and actual760x652 minimum. Full long translated labels/large amounts/status fixtureD and every trial form are still open. |
| AT-57 | Local responsiveness | HELD — timing targets passed | At1000 transactions/200 retained originals, 20 warm native p95 Money73.835ms, record79.264ms, 20 distinct searches551.248ms. Signed source binding and raw samples retained. Long-operation navigation/recording continuity still requires its full native scenario. |
| AT-58 | Effort completeness | LATER / CAPABILITY GATED | Effort storage retains outside, setup, close, estimates and unknown intervals; real complete monthly baseline not supplied. |
| AT-59 | No burden shifting | LATER / CAPABILITY GATED | Accountant effort remains unknown, not zero; no attributable real rework feedback yet. |
| AT-60 | Three-month outcome | LATER / CAPABILITY GATED | Requires three comparable real months; no premature reduction claim. |
| AT-61 | Order identity | LATER / CAPABILITY GATED | Order/reprint lifecycle is gated to Stage 4/5; no fulfillment completion claim. |
| AT-62 | Commercial distinctions | LATER / CAPABILITY GATED | Selected commercial engagement end-to-end workflow is later-stage, not enabled by this increment. |
| AT-63 | Console continuity | PASS locally demonstrated | make verify-operator-shell passes existing console client recovery/build checks. Read-only console scope preserved; no broader interactive-console acceptance claimed. |
| AT-64 | Capture continuity | PASS locally demonstrated | make verify-operator-shell passes existing capture invariants, component reuse/removal and app build. Existing recording scope only; no new audio hardware acceptance claimed. |

## 4. Native journey

Actual-window evidence is retained in native-discovery-v1/. The Mini is unlocked, AX trusted and screen capture permitted. Native controls were exercised with CG pointer input and System Events keyboard events, then durable runtime state was checked. AX attribute assignment was not counted as an edit. The signed build13 was independently launched with an empty profile, then connected through its file picker. Review restart/resume and exact mixed-amount batch correction passed. Current native recordings are synthetic and do not establish Rod's real monthly experience.

The following full sequence remains the acceptance checklist; completed pieces are stated explicitly in the matrix rather than treating partial walkthroughs as total acceptance:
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

Workstation: Mac16,11, 64 GiB memory, Apple Silicon, macOS 26.6.2 build25G83; Swift 6.3.3. Review app:0.4.0 build 13, sourcee810425. Actual user iMac behavior is not inferred from this Mini.

- `make verify`: PASS. Python 1168 passed, 1 skipped; all Go race packages passed. Full log retained, not only green markers.
- `make verify-operator-shell`: PASS on corrected source. Existing client/capture/components checks, new Money cache/draft/exact-format tests and native build.
- `build/operator-client/money-tests --connect <isolated fixture connection>`: PASS. Native client reads eight exact durable records through the enrolled gateway; removing only its own copied transport preserves observation and disables writes.
- Private boundary instrument against unchanged source `089f8f9`: both added race tests passed. Foreign entity evidence is excluded, even an inconsistent persisted cross-entity relationship makes export fail closed, and review deferral preserves the full contractual obligation.
- Go process fault injection: process exits 77 before/after business commit; replay resumes one operation without loss/duplicates.
- `zeo-money-roundtrip-v1.py`: PASS through actual framed gateway; independent ZIP extraction, manifest/evidence references, export state, attributable synthetic correction, preserved old package and stale return.
- 20 warm runtime reads on 1,000 transactions/201 documents: p95 opening 8.032 ms, record 8.156 ms, filtered search 8.365 ms. These older runtime timings remain separate from the new actual native measurements. Native load fixture uses exactly1,000 transactions/200 originals; 20 warm p95 Money73.835ms, record79.264ms, and20 distinct query searches551.248ms pass the500ms/1s targets. Keyboard dispatch overhead is included in search timing; samples and methodology are retained in native-discovery-v1/load/NATIVE-TIMINGS.json.
- Native environment: unlocked with AX/capture permission. Fresh-install connection, native Money navigation, same-review restart/resume, batch assignment Return and source-bound window captures passed. First instrumentation attempt raced the Back transition; its16 samples remain retained, then the entire20-trial record run passed with an explicit readiness prerequisite. An empty statement fixture was correctly refused; a new private fixture used one statement and199 receipts. Neither failure was hidden or treated as a product PASS.

Observed failures retained: full gate initially rejected a missing protocol release fragment, then passed after the fragment was added; review-save Bool refactor briefly failed Swift compilation for a missing explicit return, corrected and rebuilt. Client audit found stale runtime cache/transfer state and failed-save advancement; corrected before final signing. The earlier signed source889390d candidate was not published.

Developer ID signature: Developer ID Application: Rodrigo Rivera (4CY8NU24K8). App and DMG notarization Accepted, tickets stapled, local mounted app and DMG accepted by Gatekeeper. DMG size 4,899,533 bytes (4.90 MB), SHA256 `cac3a82043ad316ec3dbc3835ae4af77d8215d1733caadd4bfb7b54669eeb067`. App notary `da194bd1-30cc-4088-9e26-36a5c3e8b352`; DMG notary `19033426-97ff-4ab1-b597-4df07044037b`. No model weights or private user data are bundled.

Matching standalone runtime ZIP: 6,181,246 bytes; SHA256 `41dbe72011f110f95fa17b3a855a3a403e06b225c1b475c65a6cf959697786b4`; notary `6ac4c4e1-afc9-4ffa-88a2-d66f8ff8f818` Accepted. The CLI is signed; it has no stapled app ticket. Installation does not supply production enrollment. Published-download verification is a separate retained receipt; no remote readback PASS is inferred from these local checks.

## 8. Operator experience evidence

The session exercised synthetic runtime, native-client and actual-window tasks, including typed review drafts and exact batch correction. Engineering-driven interaction is not a real administration baseline. No actual operator financial administration session was observed. Active operator minutes, outside work, interruptions, misnavigation and accountant rework are unknown, not zero. Runtime execution duration and engineering time are not used as an effort baseline. Month reports retain confirmed/estimated/unknown intervals and separate setup, close and accountant effort; there is no claim of reduced burden or Apple Design Award quality from automated tests.

## 9. Accountant round trip

Synthetic return reference SYNTHETIC-R1, author Synthetic Accountant, original hash 5b29a62cc1db9510aca79fcc6c516813482189e88b5d2c52fcaadf2b02180c44. Record fbe5120b7795746cc04649c99532b527 remains the same identity; revision 1→2 assigns its exact GBP 120 amount to Teaching.

Package v1: 02086e1091c0cd55e310af99891ac469, SHA256 c19debbb073762887c219a45e5764c8d3df0619f36054fb7ee1aceaba48acdcd. Package v2: b05af7d4ec9345334578171b9288bf38, SHA256 9b38085c65b7d1437fea5c8000957747fb0cf3a9b7ba4ddb4c4a60a4f6006508. Version 2 includes its predecessor and correction delta; version 1 bytes remain unchanged. Export was recorded; handoff/acknowledgement/accountant-reviewed were not asserted. The duplicate stale return is retained as a version conflict and cannot overwrite revision 2. These are local synthetic artifacts, never evidence of a real accountant receiving or accepting a package.

## 10. Remaining limits

Native Stage 1 acceptance remains open for the full first-trial keyboard flow, fixtureD long-label/urgent appearance, all capture/import/return, focus and offline-context sequences. Discovery, normal/incomplete opening sizes/appearances, interrupted review, exact batch correction and on-screen timing targets have been demonstrated. The screen is unlocked; there is no remaining lock prerequisite. Dedicated foreign-entity package/view, contractual-date and focused secret-output checks passed for the synthetic artifacts. The actual real trial and agreed adapter facts are missing. There is no live bank integration, automatic OCR authority, payment/send/ledger-write capability, tax reserve, forecast engine, commercial fulfillment acceptance or three-month outcome. Unsupported/offline authority remains unavailable; prepared originals, drafts and immutable packages remain available within their verified scope.

An already enrolled runtime must run the matching Go implementation for Money. Installing the small native app alone cannot add methods to an older runtime. The separate signed runtime archive preserves that boundary; no synthetic enrollment is installed as production. No new dependency, external financial message, payment, accounting write or protected-trunk merge was performed.
