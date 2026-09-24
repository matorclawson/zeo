# Issues 717 and 719 — overnight preparation checkpoint 11

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: fd81191ba7f92fd7e84e8aba94e95457f4cffcd7
Exact patch baseline: ae10befc191eb26210bbcca534e0221dcf5dc127 (checkpoint 10)

717 C1 preparation: strict private owner decoding; immutable v2 custody generation
pinned across backend restart and preserved across profile changes; lost/replaced
custody refuses admission/release. Legacy observation never upgrades ownership.
A one-way HoldScheduling primitive retains and synchronizes an exact-generation
pause intent before provider access. Only a new intent permits a pause PATCH;
retained intents permit observation only. Unknown replies never permit replay.
401/403 retain an auth marker and an in-memory latch before marker persistence.
Storage repair cannot clear the running backend's authorization refusal. Failed
marker persistence does NOT prove durable auth hold after a process restart.

Prepared fixtures cover restart, unknown/rejected mutation, auth refusal, unsafe
or partial storage, missing reservation/owner, changed identity, symlink intent,
and marker persistence failure. ALL behavioral fixtures remain UNEXECUTED.
The hold and drain primitives are NOT connected to Serve. Its existing cleanup
still stops transport and guest service after observation failure. Independent
custody supervisor, observer/transport lifetime separation, durable recovery,
explicit transitions/resume, and actual workflow survival proof remain required.
This is not a C1 completion claim or a live owner migration.

Added required minor release fragment. Previously qualified installed checker
54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
ran release-fragment and no-python checks successfully at 3f3a8b7 plus fragment;
test-host-safety exited successfully WITH 68 advisories. Those results predate
later custody/hold changes and do not qualify this head. Current edits received
gofmt, whitespace checks and static commit hooks only. No candidate compilation,
behavioral/race/process/crash test, model invocation or live-provider mutation.

No new binary/profile/venue installed, source push, activation or deployment.
Named qualification venue delegation remains outstanding under ruling5754861521.
The ed1e4b96 registered request and ae10befc draft do not qualify this source head.
Latest paginated717 readback found no comments after checkpoint10 (5757115227).
Full717/719 scope remains active: C1, act9, PR132 current-head App attestation,
reserved operational acts, GitHub review-publication bridge, full orchestration,
resource/usage accounting, and accepted work-ledger program are not complete.

## Current scope record

