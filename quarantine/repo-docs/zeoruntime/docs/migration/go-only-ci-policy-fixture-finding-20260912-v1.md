**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# H1 isolated fixture failure and correction

Actual isolated request
`61532b914ec172141137cf82d0f43342a3ba17af6a28dcef61ea9f1f6aa485bb`
at source `0b23b90e9e63a463bea08015271b6e5ba740be39` failed. The entire output
log was read; its SHA256 is
`9287c7a79b872f6c56a00f050a4223d60fcad166833d59ca8d9f1480458a939f`.
The log remains at the original request path under the private migration
`local-ci/requests` directory. No failed receipt or log was rewritten.

The runtimecutover result contains eleven failing policy test families, including
two concurrent-writer subtests, all stopped at `ci_policy_test.go:313` with
`directory must be private and owned`. The command package passed. The enclosing
runner exited 1, and the later Darwin build was not reached. The log contains no
additional test failure cause; this does not make unexecuted code paths green.

Diagnosis: the new policy fixture passed the existing `t.TempDir` directory into
`Prepare` without establishing the private artifact-directory contract. Existing
`ciFixture` instead appends a fresh `private-cutover` child. Production
`openDirectory` creates missing children using mode 0700, and `privateDirectory`
requires effective-UID ownership plus no group/other permissions. The original
error combines owner and mode; the log does not separately measure which part
failed. Therefore the mode hypothesis is grounded in the fixture mismatch but
is not claimed as a separately observed stat result.

Correction `7921a2f` changes only the test fixture to pass a new `private-policy`
child, exercising production private-directory creation, then checks that its
private custody contract holds. An added 0755 directory control requires refusal
before any provider call or artifact write and verifies that production did not
silently chmod the supplied directory. No production validation was weakened.

The falsifier is the parent-owned isolated rerun of the exact corrected source:
if the private-directory refusal persists, the fixture mismatch was insufficient
and the newly surfaced custody evidence must be investigated. Formatting and
`git diff --check` passed locally. No host candidate execution occurred, and no
passing rerun is claimed in this finding.
