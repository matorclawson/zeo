# Same leaf qualification: shared-store test isolation amendment

sow Runtime715100 / doorbells-SOW-01 / brandedimage charter-backed initial SOW. Root zeo-rt gen1 actor01a0ffc3-1300-7a00-b419-3ce1c331b012 Codex/OpenAI. Owner19:24 proposed test-only dependency repair; no edits yet per report. AGREE WITH AMENDMENTS under existing cross-project contribution authority. Sole contributor remains dt-brandedimage-maintainer on own isolated branch; no Root source edit or test run.

Observed clean local d01dff162a3ac91414ed335f49b051c1f7b7fc94. Root read production DefaultStorePath/sharedStorePath, explicit shared-store/no-fallback test, proposed patch and CLI fixtures. Production correctly checks adopted owner config before legacy ZEO_STATE_DIR and refuses conflicting/invalid binding; fallback fixture failed to isolate HOME/config and discarded the error. No actual host owner config was opened by Root. Proposed patch SHA256d7f40f291cc20ed0cd16dccbf4925ab398756615eea3d964734c05ec38dbf18e.

Root also read the still-in-progress gate log: cmd/zeo TestSeatLogAndReadonlyView and TestSeatLogDefaultsOnlyToFreshAdmittedFocus report empty survey path; those fixtures have the same unisolated config/ignored error. This is source-supported test contamination, not proof of the actual host config contents. Preserve original full result; no terminal or full outcome inferred from a growing log. Do not mutate source while original gate uses it.

Exact test-only addition to the original four leaf paths:

| Path | Exact Git preimage | SHA256 | Permitted hunks |
|---|---|---|---|
| internal/survey/store_test.go | 6c5e6f10af5d32821c0804f026f4a1b88366b74b | 14cc9611d28b8b820d2caf5df696497f790564d71f32f8944ff502307ec83e2e | TestDefaultStorePath only: temporary HOME, clear explicit ZEO_SHARED_STORE_CONFIG, retain /x/state expected path and assert nil error |
| cmd/zeo/seat_observer_test.go | 767c7c82d536d36b832550799e2ec0ab08ecd077 | 2a4d4764754df9161f6d82063c16f2a02ad33720a9f8926f445ce92ada3729f1 | ONLY TestSeatLogAndReadonlyView, TestSeatLogDefaultsOnlyToFreshAdmittedFocus, TestSeatLogIdentityAndSemanticRefusals: temporary HOME/clear explicit shared config for intended legacy fixtures; check DefaultStorePath error before using path |

The third CLI test has the same ignored error before a negative os.Stat check; assert successful nonempty resolved fixture path so absence is not a vacuous stat-empty result. Keep all original command arguments, state paths, identity/semantic refusal expectations, freshness/focus assertions, read-only DB observations and counts. Do not change tests specifically exercising adopted config/no-fallback/conflict behavior. Do not alter production resolver/owner config/bindings, deps, bridge, command dispatch, service, credentials or actual host configuration. No test skip, assertion weakening, global gate environment workaround, full-gate waiver or new source path. Existing leaf implementation/docs/release otherwise remain exact.

After actual original terminal/custody, register these exact two test hunks in the existing claim mechanism and recheck current preimages/no-overlap. Root knows no competing hunk claim here; notify Runtime PR owner before editing and resolve actual conflict if one is reported, not a generic new Council wait. Do not copy foreign dirty source. Reconcile if the base or preimage changes.

Meaningful native regression: use a synthetic temporary HOME containing a private adopted-owner config and/or explicit fake override to reproduce the legacy fixture interference without opening real user config. Original fallback fixture should expose the conflict; amended test should use its own HOME/cleared override and return nil plus exact legacy path. Run the affected CLI tests and unchanged shared-store conflict/no-fallback controls to establish production refusal coverage remains. Then one normal full clean committed-head gate after source changes and known targeted failures are addressed; preserve original outcomes, no same-source repeated failure or extra gate while original is healthy.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Pure leaf d01 | Scoped source agree; original full still pending at owner request | Prior D01 source receiving | Actual original terminal; retain all failures | brandedimage |
| Test isolation dependency | Exact two-file narrow scope granted | Source/preimages/proposed patch and observed failures | Registered isolated fix, synthetic-config regression, normal review/full gate | brandedimage / Runtime PR / reviewers |

Acceptance: qualification tests do not borrow real host adopted-store config, while production common-owner/no-fallback behavior stays fully tested. No installed verb or whole qualification implied. Existing Messenger contribution/gate terminal conversation is continuation; no Root job/timed wake. Records branch only, not integrated. Existing exact leaf contract and earlier source reviews remain in this directory; no new Council decision requested.
