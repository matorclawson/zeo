# Issue 679 — principal return packet, revision 4

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** READY FOR OPERATOR REVIEW; real trial held on verified facts

Revision4 supersedes RETURN-PACKET-REV-3.md. The entire64-scenario acceptance set is retained. Source9fba2da92b8b30b9d4a3363968a05f29ec45c495 ships signed Zeo0.4.0 build15. The installer is4,984,033bytes. No local model weights or synthetic financial records are bundled.

## Delivered application

[Download signed Zeo build15](https://github.com/rodriveracom/zero-employee/releases/download/zeo-app-v0.4.0-operator-review.12/zeo-app-v0.4.0-operator-review.12.dmg)

[Download matching signed runtime](https://github.com/rodriveracom/zero-employee/releases/download/zeo-app-v0.4.0-operator-review.12/zeo-runtime-v0.4.0-operator-review.12-macos-arm64.zip)

Both are review assets in the existing private repository and require authorized GitHub access. Open Organizations, import the existing enrolled connection, then open Money beneath the connected organization. An older runtime must use the matching executable while retaining its own runtime root and enrollment. Installation never creates a production entity, connection or accounting authority. The standalone runtime stays separate from the small app.

Organizations is visible on a fresh installation. The explicit Money entry fixes the report that financial preparation was absent. Native records, documents, review and versioned packages connect to existing projects, Ask Zeo capture, Quick Find and shared availability. Code remains on master/zeo-internal-operations-20260910 in stacked draft PR110 above PR108; protected trunk is not merged.

## Native findings implemented

- Bounded minimum-size layouts; readable exact amounts, dates and urgent attention groups; priority and group-specific question inspection; pagination resets and Back preserves context.
- Captured facts use canonical project work and open their own identity without stale filters. Linked captures, refunds, transfer counterparts and invoice allocations expose the existing records and originals.
- Package changes name the transaction and amount, with distinct accessible version actions. Exports remain separate from handoff and accountant review.
- Reopening a completed financial form restores defaults; interrupted drafts survive. Rejected amount/revision changes give specific explanations.
- Background reads do not block task entry or steal focus. Accepted useful decision time, paused review, invoice due date and shared capacity remain separate.

## Evidence and disposition

Stage1 is ready for the operator’s native interaction, accessibility and aesthetic review. The agent does not self-award perceptual acceptance. Stage2 needs the verified real entity/month/accounts/currencies/timezone, enrolled production connection, authoritative accountant/ledger and agreed statement/intake/return format. These facts have not been supplied. Stage3 requires three comparable real months and attributable effort/rework observations. No real accountant trial or outcome is invented.

Ground truth: the complete894-line elders brief is retained as elders-brief-original.md. SOW69–82 and the subsequent release SOW carry the continuation. Native evidence lives in native-financial-flow-v1 and native-financial-flow-v2; the latter retains86 source-bound artifacts plus its review note. Every financial record, invoice and return in those fixtures is explicitly synthetic. No production device file, cache, credentials or actual recording is included.

The core model remains in internal/money; gateway integration in internal/service/operator_money.go; prepared work uses internal/operator. Swift OperatorMoneyStore/Views/Review/Forms/Search use the existing OperatorShell and workspace. New question priority, package presentation and record relation projections derive from authoritative retained objects rather than another finance model. Native accepted work and capture IDs are traced through the enrolled gateway to the same Go state.

## Complete acceptance matrix

PASS locally demonstrated means the named engineering behavior was observed; it does not imply operator aesthetic approval or a real-world trial. READY FOR OPERATOR REVIEW is the perceptual checkpoint. LATER / CAPABILITY GATED preserves the brief’s optional or staged scope.

| AT | Scenario | Status | Evidence / remaining condition |
|---|---|---|---|
| AT-01 | Current-shell integration | PASS locally demonstrated | Organizations is visible without enrollment; signed build13 native connection import exposes explicit Money, full-card edge click opens it, and Cmd-N from Organizations reveals Inbox editor. Existing shell remains intact. |
| AT-02 | Contextual expense entry | PASS locally demonstrated | Native Ask Zeo Command-Return creates a proposed fact with canonical work example-media/studio. Project Money, Quick Find and linked record navigation preserve the same durable identities; no settlement invented. SOW79/81 and native flow revisions1/2. |
| AT-03 | Entity ownership | PASS locally demonstrated | Verified entity/account ownership and foreign-scope negative tests pass; native header, work assignment and correction remain in the configured entity. No production owner is inferred. |
| AT-04 | Brand/entity distinction | PASS locally demonstrated | money_test.go configuration with Studio and Teaching in one entity; state inspection. |
| AT-05 | Exact money | PASS locally demonstrated | Fixture A: GBP 129000 minor closing balance; cashFlow money out 25000, refunds 4000, net out 21000; own transfers excluded. |
| AT-06 | Re-import | PASS locally demonstrated | TestFixtureABalancesReimportTransfersRefundAndAllocations plus process interruption test; no duplicate replay. |
| AT-07 | Duplicate-looking genuine rows | PASS locally demonstrated | TestImportAmbiguityPendingLifecycleAndCoverage retains distinct stable source IDs. |
| AT-08 | ID-less overlap | PASS locally demonstrated | Same import test retains ID-less overlap as ambiguous. |
| AT-09 | Malformed row | PASS locally demonstrated | Same import test retains malformed row and incomplete control coverage. |
| AT-10 | Ambiguous date/sign | PASS locally demonstrated | Native file panel and explicit date/sign/column mapping preview 500 USD rows and commit identical re-import as500 established duplicates. All1000 movements and200 originals remain unchanged; invalid mappings are refused in domain tests. |
| AT-11 | Pending → booked | PASS locally demonstrated | Import state transition test retains one pending-to-booked movement. |
| AT-12 | Own-account transfer | PASS locally demonstrated | Fixture A transfer pairing retains both owned-account movements; cashFlow test. |
| AT-13 | Refund | PASS locally demonstrated | Native Printing refund GBP40 opens original Printing payment GBP80 and Back returns to the same refund and filtered list. Both accepted identities and amounts remain intact. |
| AT-14 | Split payment | PASS locally demonstrated | Native invoice forms create INV-300 GBP300 and INV-200 GBP200 with retained source. GBP500 Customer collection is explicitly allocated300+200; both invoice originals open from the payment, including signed-build keyboard inspection. |
| AT-15 | Over-allocation | PASS locally demonstrated | Allocation test rejects over-allocation and mismatched currency/precision. |
| AT-16 | Document duplicate | PASS locally demonstrated | Original dedup test preserves one content hash and capture provenance. |
| AT-17 | Dictated expense | PASS locally demonstrated | TestCaptureEvidenceDisagreementAndVersionedReview: proposed dictated fact leaves eight bank observations and links to the same observation. |
| AT-18 | OCR/source disagreement | PASS locally demonstrated | Native extracted total121 conflicts with unchanged GBP120 payment/original. Record becomes insufficient/ambiguous. Native source correction to120 and source-backed discrepancy resolution preserve original hash and accepted amount. |
| AT-19 | Evidence absent | PASS locally demonstrated | Native Cables explanation leaves no document linked, evidence insufficient and its question retained. Distinct attributable evidence-not-required behavior is separately covered by domain tests; no explanation is promoted to a receipt. |
| AT-20 | One-off assignment | PASS locally demonstrated | Original-document/assignment test confirms one-off assignment creates no rule. |
| AT-21 | Scoped rule correction | PASS locally demonstrated | TestExplicitRulesAndAtomicMixedAmountBatch confirms explicit rule application and disabled-rule affected records. |
| AT-22 | Batch correction | PASS locally demonstrated | Signed native build13 selected Cables GBP48 and Printing GBP80, showed exactly two records, focused Basis, and committed with Return. Both canonical records advanced to revision2 with distinct exact allocations to Studio and the same attributable basis; no rule created. |
| AT-23 | Review interruption | PASS locally demonstrated | Actual native review e408f8e262f2d21193312ffe0d521a25 held with current question09994f3691d71e1e4842a460afb1f405 and typed draft; process restart reopened the same draft/question and Resume advanced revision4 to6. Before/after durable JSON and actual Light capture retained. |
| AT-24 | Source revision during review | PASS locally demonstrated | Concurrent assignment then old review save returns version conflict. |
| AT-25 | Closing review | PASS locally demonstrated | Review finish with unanswered proposals is refused. Native failed-save continuation repaired. |
| AT-26 | Opening cap | PASS locally demonstrated | Projection cap tests plus actual signed opening at1280x800 and actual760x652 minimum show one supported measure/two groups; missing-source load fixture shows no cash measure/one group. Fixture D urgent overflow remains separately held underAT27. |
| AT-27 | Urgent overflow | PASS locally demonstrated | FixtureD signed build15 shows4 urgent questions with earliest accepted useful time,12 total unresolved questions and only3 attention groups. Exact group drilldown and chronological question ordering were exercised in native flow revision1. |
| AT-28 | No supported cash | PASS locally demonstrated | 1000-transaction/200-document native fixture lacks its Reserve statement. Actual Light opening at both sizes states the precise missing source and displays no invented zero/current-cash amount. |
| AT-29 | Historical statement | PASS locally demonstrated | Final signed Light/Dark minimum and wide openings explicitly show Cash at31 August2026 and per-account records through2026-08-31. Historical statement control amounts are not presented as current balances. |
| AT-30 | Unknown forecast | LATER / CAPABILITY GATED | Forecast measure omitted; no forecast engine enabled. |
| AT-31 | Multi-currency | PASS locally demonstrated | Separate USD/GBP projection and Swift exact formatting beyond 2^53 tested; no conversion. |
| AT-32 | Tax reserve | LATER / CAPABILITY GATED | Tax reserve omitted; no tax-liability or earmark display enabled. |
| AT-33 | Complete row accounting | PASS locally demonstrated | Import report retains all source rows with dispositions, including rejected/ambiguous; source-rows.csv. |
| AT-34 | Package portability | PASS locally demonstrated | Native exported package4 independently opens with Python ZIP support; all17 manifest entries and original paths match hashes. Prior portable gateway roundtrip remains retained. |
| AT-35 | Export safety | PASS locally demonstrated | TestCSVFormulaSafetyAndUnknownEffort and package tests neutralize formula-bearing schedule text; originals retained unchanged. |
| AT-36 | Export vs handoff | PASS locally demonstrated | Native package4 export records exported_at while handoff/review remain absent. Native cards explicitly say handoff not recorded. |
| AT-37 | Accountant correction | PASS locally demonstrated | Native attributable synthetic answer and work assignment return files traverse the file panel and enrolled gateway. Adobe identity and exact GBP120 persist; real accountant roundtrip remains Stage2. |
| AT-38 | Stale correction | PASS locally demonstrated | Gateway and store tests reject stale return; revision 2 unchanged. |
| AT-39 | Late evidence | PASS locally demonstrated | Native package4 includes late evidence, source correction and allocation changes, links package3 and preserves package3 bytes. SHA256 and independent17-entry manifest verification retained. |
| AT-40 | Reviewed vs filed | PASS locally demonstrated | handoff() state machine requires separate attributable handoff/ack/review; no filed/ledger-closed transition exists. |
| AT-41 | Recipient/package binding | LATER / CAPABILITY GATED | No external send capability; recipient/package send binding remains gated before any future send. |
| AT-42 | Uncertain effect | LATER / CAPABILITY GATED | No payment/send capability or automatic external retry; future effect tests required before enabling. |
| AT-43 | Stage-one write boundary | PASS locally demonstrated | Gateway capability test rejects money.send, money.pay and money.accounting.write. |
| AT-44 | Shared availability | PASS locally demonstrated | Historical synthetic shared-window fixture schedules finance and holds editorial because one capacity window cannot fit both. Signed native replan after expiry yields no slots, NOT_READY finance and NO_COHERENT_WINDOW editorial. No calendar booking or second capacity budget. |
| AT-45 | Due date vs session | PASS locally demonstrated | Private boundary test creates a source-backed bill, holds review until October 3 and verifies the whole obligation is byte-identical, including its September 5 contractual due date. |
| AT-46 | Missed session | PASS locally demonstrated | Signed native Today retains missed financial work. It opens the same review/draft; explicit Hold and Replan leave work unapproved and available in Anytime. Canonical invoice due dates remain unchanged. |
| AT-47 | Preparation not ready | PASS locally demonstrated | Native review shows the specific missing Cables original and retained explanation/draft, with source evidence insufficient. Explicit pause makes shared prepared work NOT_READY and holds scheduling; no empty approval session is manufactured. |
| AT-48 | Background completion | PASS locally demonstrated | Signed app retains a focused search through regular background refresh. A four-second delayed real gateway read allows native navigation and task entry before response, preserving focused typed text after completion. |
| AT-49 | Navigation return | PASS locally demonstrated | Native page2 scroll resets to top; changed search remains editable; capture clears obsolete filters; Back restores filtered page and record. Signed keyboard Escape/Command-[ returns from original inspection to the same Customer collection search. |
| AT-50 | Runtime/network outage | PASS locally demonstrated | Earlier native signed14 actual-window transport outage/original recovery evidence and final client cache/enrollment tests pass. Original and draft remain available, writes require confirmed runtime; no new offline financial authority. |
| AT-51 | Import crash | PASS locally demonstrated | Child process exits 77 before and after atomic commit; same operation resumes without loss or duplication. |
| AT-52 | Access scope | PASS locally demonstrated | Two entities configured through the domain boundary: foreign original absent from scoped documents and every ZIP entry; cross-entity file/link refused. An injected inconsistent relationship makes export fail closed. Read-only/revoked/foreign-project gateway tests also pass. |
| AT-53 | Secrets | PASS locally demonstrated | Focused private-key/token patterns and credential filenames checked across 31 synthetic package/log entries; no matches. Scope is these synthetic outputs, not arbitrary real free text. |
| AT-54 | Keyboard completion | READY FOR OPERATOR REVIEW | Native Tab/Space sidebar→Money→Views→search result→original, Command-F, Escape and Command-[ pass on signed15. Native file-panel keyboard navigation, Return saves, Command-Return capture/pause and Command-S review also pass. Full first-trial operator acceptance remains the human checkpoint. |
| AT-55 | Accessibility | READY FOR OPERATOR REVIEW | Native focus traversal and original link activation pass with Keyboard Navigation enabled; prior preference restored. Distinct record checkboxes include name/date/currency/amount; package/export/original actions have unique names/IDs. Operator accessibility acceptance remains open. |
| AT-56 | Native visual quality | READY FOR OPERATOR REVIEW | Final signed15 captured at760x652 actual minimum and1280x800 in Light/Dark with long names, exact amounts, historical balances and urgent overflow. Forms, original inspection and readable changes captured. Human aesthetic verdict remains the operator’s. |
| AT-57 | Local responsiveness | PASS locally demonstrated | Final signed15, exactly1000 transactions/200 originals,20 trials each: p95 Money283.233ms, record99.100ms, search580.044ms. Four-second delayed gateway test preserves navigation/typing/focus; existing recording/console regression checks pass, without claiming new physical audio hardware acceptance. |
| AT-58 | Effort completeness | LATER / CAPABILITY GATED | Effort storage retains outside, setup, close, estimates and unknown intervals; real complete monthly baseline not supplied. |
| AT-59 | No burden shifting | LATER / CAPABILITY GATED | Accountant effort remains unknown, not zero; no attributable real rework feedback yet. |
| AT-60 | Three-month outcome | LATER / CAPABILITY GATED | Requires three comparable real months; no premature reduction claim. |
| AT-61 | Order identity | LATER / CAPABILITY GATED | Order/reprint lifecycle is gated to Stage 4/5; no fulfillment completion claim. |
| AT-62 | Commercial distinctions | LATER / CAPABILITY GATED | Selected commercial engagement end-to-end workflow is later-stage, not enabled by this increment. |
| AT-63 | Console continuity | PASS locally demonstrated | make verify-operator-shell passes existing console client recovery/build checks. Read-only console scope preserved; no broader interactive-console acceptance claimed. |
| AT-64 | Capture continuity | PASS locally demonstrated | make verify-operator-shell passes existing capture invariants, component reuse/removal and app build. Existing recording scope only; no new audio hardware acceptance claimed. |

## Validation and source binding

`make verify` and `make verify-operator-shell` pass on final source. Focused Money/client/gateway/shared-capacity tests pass. Full logs are retained, including the corrected relation-test compilation failure and actual repeat-form failure. Native instruments use CG pointer events and System Events keyboard events; AX attribute assignment is not counted as an edit. Keyboard Navigation was enabled for the signed keyboard walkthrough and restored to its exact prior state.

Machine: Mac16,11,64GiB Apple Silicon, macOS26.6.2 build25G83, Swift6.3.3. Final signed executable SHA256 `06e65cfcf31039facde66d2a384a7c838176b369c1f1d615dde776d0a2b85c88`. With1,000 movements and200 originals,20 warm trials per action yield p95 Money283.233ms, record99.100ms and search580.044ms. Limits are500ms/500ms/1s. Search includes actual keyboard dispatch, debounce and rendered response. A separate intentional four-second transport delay demonstrates native task entry before completion and preserved focus afterward; it is excluded from performance samples.

Originals remain content-addressed and immutable. All imported rows retain dispositions; exact money is an int64 minor-unit decimal string with currency and scale. In the native USD re-import,500 duplicate source rows leave1000 movements and200 originals unchanged. A deliberately conflicting extracted total flags evidence and matching without changing the accepted payment; corrected details and source-backed discrepancy resolution retain the original SHA256. No explanation substitutes for a receipt.

## Package and attributable return

Native package3 received a synthetic attributable work correction against Adobe revision3. Exact GBP120 and the record identity were preserved; work example-media/studio, linked capture and source inspection remained connected. These are synthetic author/reference files, not actual accountant correspondence.

Native package4 `f87f55942f54f7fa6311160c04cb6c7c` was prepared after late evidence, allocations and source correction, then exported via the native save panel. SHA256 `8ca4a2a928b9f7ab1e4992e3c6e43a2f8abbf41870b0a8f8f1cdecf5e3b014e4`; all17 manifest entries verify independently. Package3 SHA256 `6c8e0877173e315a964e4f45e4047c47249f7546df7bd6cd19d37d5e02513826` remains byte-identical. Package4 points to its predecessor and retained correction reasons. Exported_at is recorded; handoff, acknowledgement, accountant review, ledger closure and filing are not inferred. Stale/unmapped returns remain exceptions; domain and gateway rejection tests remain applicable.

## Authority and continuity

The protocol remains Operator gateway v1 with scoped Money methods and typed MoneySubject on existing work. Go owns financial facts, revisions, authority and retained originals. Swift owns drafts, scoped read-only caches and retry references. Mutations require enrolled capabilities, operation identity and expected revision. Missing/revoked/foreign enrollment and invalid package scope fail closed. No payment, external send, ledger-write or automatic bank integration is enabled. Later forecasts, reserves and commercial workflows remain gated.

Shared historical fixture scheduling uses normal Configure/PutDecision/Prepare/Handle and Money review operations with an explicit synthetic clock. Finance and editorial work cannot exceed one capacity window. The missed review remains discoverable and unapproved; native Hold and Replan preserve the same draft, retain contractual invoice dates and create no unauthorized booking. Questions remain available on demand. Existing recording and console regression gates pass; no new physical microphone/call-audio hardware acceptance is claimed here.

## Signed artifacts

Developer ID Application: Rodrigo Rivera (4CY8NU24K8). App and DMG were signed, notarized, stapled and accepted by Gatekeeper. App notarization `cedacfca-713e-4dfb-be95-c21e3333a4dc`; DMG notarization `b9c9cb4d-1362-4893-a232-d81d6258e73c`. DMG SHA256 `80b65e3f80f28496c472aed5ae670d4930d5ca90a22dab923f042f8faa12d939`.

Matching standalone runtime:12,272,153bytes, SHA256 `5c4d4f79712a6555b9d4cd4b76fa67f66ca5a03aafae806353484f2eb282589e`; notarization `d9b69b0d-685a-463e-832b-3edb2f1966b7` Accepted. The signed executable is built from the exact clean commit; Go build metadata declares vcs.modified=false. A standalone executable cannot hold an app stapling ticket. Published-download readback is a separately retained receipt, never inferred from local signing.

## Operator review and real-trial boundary

Review the installed Money experience: visible entry, record/source navigation, keyboard behavior, form recovery, review holds, readable package changes and background responsiveness. Source and screenshots alone do not decide whether it is delightful. The complete matrix remains the review contract.

Real entity, legal owner, complete accounts, actual month/timezone, accepted accountant format and production enrollment are unknown. Actual operator minutes, interruptions and accountant rework are unknown, not zero. Synthetic runtime duration is not a human administration baseline. Stage2 cannot be honestly completed without those facts and a real attributable return; Stage3 cannot be compressed into this engineering session. No scope reduction or fabricated business outcome is claimed.
