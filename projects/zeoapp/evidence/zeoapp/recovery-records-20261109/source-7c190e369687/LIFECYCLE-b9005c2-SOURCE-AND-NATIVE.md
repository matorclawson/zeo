# Approved next source stage, no real refresh writer

SOW: zeoapp#294. Architect p1 ans_9d65dabbf1f1e7ca explicitly accepts guarded
load and rotating lifecycle DOUBLES ONLY, its own PR after97 verdict.
Answered ans_0f2f4b7ea575847a. Source branch zeoapp/connect-lifecycle-20261015,
worktree zeoapp-connect-lifecycle-sow294-20261015, exact
b9005c2ef680428b59d67de275d5ef7f23c03ef6, parent040d unchanged, normal forkpush.

Guarded Keychain load validates signature/team/group before any item reader,
then exact App schema/bounds/session fields; no CLI/foreign/future-schema or
file fallback. Source refresh request has only refresh_token, preserves
device_id, never owner grants. Lifecycle requires revision/ticket pending
before POST and replacement commit before GET. Unknown response/cancel/commit
failure leaves pending/ambiguous across model recreation; no old credential
reuse or automatic retry. Grant-expired is owner WEB renewal, not refresh.

No production type conforms to the rotation vault. Real refresh writer OFF
until Connect agrees cross-process serialization and Council reviews it.
Actor/CAS tests use a memory-only simulated durable boundary, not OS/crash
durability. Source co-design request to Connect includes process-held lock
coordination proposal; not implemented/adopted/enabled. No daemon/signing/
entitlement/production/real credential/window/studio operation.

Initial orchestratorv1 preflight had a malformed derived base literal before
candidate tests; original holder87329 normalexit1 after1s, coordinator1.
Preserved /Volumes/ZeoWork/zeoapp/logs/lifecycle294-native-v1-b9005c2e-admission.log.
Corrected orchestration validates both complete40hex IDs and syntax; source
itself unchanged. No failure is disguised as test success.

Revisedv2 original holder87418/job zeoapp-sow294-lifecycle-b9005c2e-v2,
coordinator61554: source-staticPASS, focus+journeyPASS4.247020208s;
derived identity-before-read control expectedexit2/3.149282958s and
commit-before-read control expectedexit2/3.159789417s; exact source restored.
Full make verify RUNNING, no qualification until actual terminal release.

Separate PR not yet opened because97 verdict is pending. Gate/source approval
of parent040d is not transferred. Remaining source follow-through estimate:
60minutes excluding native queue/review, actual fence and held go-live.
Canonical records acceptance remains NOT_ACCEPTED under retained publisher
blocker; local provenance and recovery do not establish filing.
