# Prepared follow-on: exclude the namespace mutation hook from production

sow: zeoapp#294. DESIGN PREPARATION ONLY; NOT SUBMITTED, NOT GRANTED,
NOT IMPLEMENTED. Conditional on105 acceptance and a separate explicit decision.
This is neither a real writer nor production composer proposal.

Current source retains OperatorConnectFileFence.init(directory:beforeNamedIdentity:)
with a default empty closure. The fixture deterministically replaces the owned
lock name after opening/locking it and before fstatat identity verification.
That proves a real inode mismatch refuses without leaking the original lock.
The same two-argument initializer remains callable in the production build:
a default empty argument does not exclude a fixture hook. Source105 explicitly
leaves this before-composer condition OPEN.

Proposed narrow change: retain only init(directory:) in ordinary production.
Expose the two-argument hook solely under one agreed test-only compilation
condition in this same source file. The dedicated native file-fence test target
alone supplies that flag; App/Screens/other suites do not. The condition name
and recipe change require Architect agreement before any implementation.
No dependency, syscall abstraction, extra scheduler or production factory.

Use a direct negative compilation check on ENG-UK: ordinary production sources
plus a tiny caller attempting the two-argument initializer must fail with the
specific extra-argument diagnostic. The ordinary one-argument caller must compile.
The existing deterministic replacement native test must pass with the fixture
flag. A control making the hook unconditional must make the production-refusal
check fail; a control removing the fixture callback must make the inode-replacement
behavioral assertion fail. Do not count mere source grep as hook exclusion.
No tests execute on matormini and no GUI or physical item is involved.

Acceptance must distinguish source/API exclusion from a same-user security boundary.
A compilation flag does not establish signed runtime provenance. The App build
must still be identified and checked for its actual compilation inputs; before
any later composer/writer, all one-to-one namespace/fence/lifecycle binding,
every-v1-writer exclusion, signed-Mac C/D, roots/transport, actual UI actions and
process restart, and App principal admission conditions remain independent.

If an agreed existing flag can express this scope without broadening production
hooks, prefer it; do not reuse ZEO_SCREENS merely to make native tests callable.
Changing the source-only gate or bypassing a test to exclude the hook is not proposed.
Only request the next scoped source/test decision after current105 review/acceptance;
this file does not start another ACTIVE SOW or change current qualified head.

## Concrete v2 decision requested after105 acceptance

Use the explicitly proposed compilation condition ZEO_CONNECT_FENCE_FIXTURE_TESTING
only in the existing dedicated connect-file-fence-test recipe. No App/Screens or
other production build recipe supplies it. Ordinary source exposes init(directory:)
only; the two-argument initializer has no default and exists only under that
condition. Its stored closure and callback invocation are conditionally excluded
too. Keep every actual named-inode safety check in both builds.

The native required checks use the existing Swift compiler, not a new instrument:
production one-argument probe compiles; production two-argument probe refuses with
the specific extra-argument diagnostic; fixture two-argument probe compiles and
the deterministic replacement behavioral test runs. A control making the fixture
API unconditional must fail the production-refusal check. A second control that
removes the named-inode safety comparison must fail the actual replacement test.
Both mutants must compile; arbitrary compilation failure is never a killed guard.
The full existing gate remains required on the changed exact head.

No production composer or singleton is added. The later composer must retain one
coordinator for the whole App process, bind one namespace/fence/lifecycle to it,
and bind OperatorConnectSetupView.recoveryActions and
OperatorConnectSetup.presentCoordinationRecovery to actual lifecycle and foreground/
network policy, including folder reveal. These prepared presentation points do
not grant authority. Physical/receiving conditions stay OPEN.

Fold the two remaining105 wording details while this separate next source scope
already requires its own qualification: name both presentation points in source06
and make release-cause versus clear-cause assertion text distinct. No behavior or
acceptance criterion is weakened. Proposal remains NOT_SUBMITTED/NOT_GRANTED.
