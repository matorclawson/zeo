# Issued approval grouping: exact existing seam and scope decision

sow: zeoconnect-ui-SOW-31

Architect msg-architect-architect_approvals_superseded_grouping_0549 issues display-only/no-migration grouping by same(connection,operation,targetobjectid), newestprimary, older literal "superseded, approving it does nothing"/approve disabled, missingtarget nevergrouped; gatedreadyPR30Oct18:00Z. UI accepted ans_e60883218b03d13e. Brokerowneragreement is reported ans_e444a42fb1ea0196; no backendauthority transferred.

## Actual source / owner evidence

UI independently inspected currentgold2483 app/broker/web_approvals.py PendingItem/SqlWebApprovals.pending, migration20261020070000_approval_snapshot.sql private.web_pending_approvals, app/broker/snapshot.py and app/web/pending_approvals.py/browser.py/home.html. Owner actualP2ans_54e9df16b06cb81e confirms samefacts:

- PendingItem: approval_id, operation_id, connection_display, expires_at, preview, snapshot, snapshot_digest, application_name. No connection_id/org/account/issued_at groupingidentity.
- PGfunction returns connection.external_display (notuniqueid), oldest-expiry then randomuuid,51rowlookahead/PAGE_SIZE50. A true newestmatchingrequest may be on a laterpage; currentpagecannotprove globallynewest.
- Validated HubSpotupdatesnapshot target has Broker-verified draft_url withdraftid inURL and creation_execution_id; creates have notarget. Missing/nulltarget mustnevergroup. Subject/HTML/URLname or displaylabel is not connectionidentity.
- Owner says later expires_at isnewer within sameoperation because30minfixedwindow, randomUUIDties deterministicnotchronological.
- Owner explicitly confirms no Broker superseded/noeffect condition; older rowsremainlivepending until expiry. Withdrawal is design-only48f9acd03/addendum, unimplemented. DisabledHTMLbuttonalone does not turn an olddecisionpath into no-op.
- Owner reports no overlapping writer in pending_approvals.py, templates or theirtests; delegationbranch isseparate.

## Exact conflicts requiring issuer/owner disposition

1. "same connection" cannot be guaranteed from nonunique connection_display. Owner recommends label+operation+drafturl and documenting collisions inPR; that changes the ruledkey and cancombine distinctconnections. UI willnot silentlymake that substitution. Owner says exposingtrueid requires pendingfunction migration/venue/receipt, contrary tono-migration scope.
2. "approving it does nothing" is nottrue under currentBrokerstate; olderapprovalsdirectdetail/POST remainlive. A new WEB/Broker decisionrefusal is behavior/authority change beyond display-only. UI willnot representdisabledpresentation as implementedcancellation.
3. A paginatedoldest-first listcannotlabelrequest newestglobally justfrom currentpage. Ownerbacked newest-per-key facts or boundedcrosspage readsemantics areneeded; droppingcursor/auth guards or inferringfromUUID isnotauthorized.

Concrete receiving request STORED Architect+owner zeoconnect-ui-approvals-exact-identity-noeffect-scope-conflict-20261030: issue smallest owner-backed exactidentity/newest/readmodel and real supersededdecisionrefusal contribution (explicitSOWcoverage/Council and migration ifneeded), OR explicitly amend acceptance/key/copy to a truthful UI-only olderrequest treatment and specify allowedidentitysubstitute. This is a substantive conflictingcontract decision, not a repeatedgeneralpermission/sourcevote or a date-only ask.

UI can contribute presenter/template/tests against an approved exactseam and scoped backend contribution through the owningmaintainer ifassigned. No competingBrokerwriter/migration/provider/nativejob/sourcechanges started for thisitem. Existing18Z commitment retained with this exactdependency; header/coveredclocktest U6 qualification advancesindependently. Operatorcalendar/Appdailylist/Friday12join/18delta remainexistingreceiving; no emailoptions/reportseries reopened.

Nextact: consumeissuer/owner exactruling and implement withinthatauthority. Missingfields/nocancellation areobservedfacts, not a whole-seatBLOCKED label. SameMessenger decisionrequest iscontinuation; no timer/job claimed.

## Issuer resolved scope; isolated UI source prepared

Actual Architect P1 ans_c8459366f0da2e5d supersedes the initial no-effect/disabled-button instruction. Authorized today: key connection_display + application + operation + target, all required; accepted remote display-label collision edge; loaded-page grouping only; newest by created time if available, otherwise exposed expiry under fixed30min window; deterministic ties. Exact older copy: "Older request for the same draft. The newest is above; approve only the newest." Older requests stay enabled and secondary-styled. No no-op promise, backend change or migration. Exact connection identity and actual superseded refusal belong to owner's later withdraw after289.18Z gatedPR commitment stands.

Executed isolated source preparation on branch zeoconnect-ui/approval-groups-20261030 from fresh origin/main2483, own worktree /Volumes/ZeoWorkCS/zeoconnect-ui/approvals-grouping-20261030. Local commit775fa2485897ea33b452e18f17e41f2fda16388d/treeeef07dcbf4d1cbb2e2a6d010d5e6b2357bbca75c. Five paths only: app/web/pending_approvals.py pure grouping, existing home handler context in browser.py, home.html, scoped approval CSS, tests/test_approval_grouping.py. No Broker, SQL, auth/decision route, cursor semantics or provider change. Source is NOT pushed, tested, qualified or a readyPR.

Implementation uses validated stored snapshot + Broker-verified full draftURL (portal+draft target), operation, connection_display and snapshot application_id; application name must also be available. Different application IDs do not merge even when labels match. Missing/invalid snapshot/digest/target/application/connection facts remain individual. Current loaded page alone is grouped; cursor/read count unchanged, no invented newer rows. Newest is first and older entries fold beneath it. Older secondary "Review and approve" control opens the existing exact-preview /approvals/id page; no one-click summaryPOST or disabled approval. UI says comparison is page-limited, never that an older pending request is canceled or ineffective. Existing direct approval/POST behavior stays unchanged.

Prepared meaningful regression cases for four-key separation, missing/unverified facts, no cross-application label merge, equal-expiry deterministic ordering, page independence, and actual WEB handler grouping/continuation/secondary review links. Python AST parsing only; tests and templates have NOT been executed. Existing role/session/cursor/security suites will still run at qualification. No fake capture or claim of current visual acceptance.14 parametrized cases prepared, no passing count inferred.

Accepted scope sent owner zeoconnect-ui-truthful-approval-grouping-issued-ui-implementation-shape-20261030 and answered Architect ans_4f26b03859cefbfd. Currentheader/coveredclocktest U6 remains first qualification increment. Grouping source stays isolated pending normal current-base integration and actual admitted tests/fullgate before forkpush/one-readyPR. Do not gate this old2483 branch through the known expired-clock tests without integrating the covered repair through normal source sequencing. No new nativejob or reservation started.

Current execution continued after PR290 integration: see CURRENT-EXECUTION-20261030.md for source3f0d/2679, prepared real-handler/browser qualification and native full-bundle/pin proof. No test/gate result yet.
