**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# H1 installed admission and transport rereview

This revision reviews complete admission/transport source and tests at
`abf5bcc9f91667feae7c225a8ffc3228e20a65c7` and `74dd7f2`, plus the transitive
offline-CI-approval delta from `878bece2cbe5e1a50a0bc30b8dcbd7a45fe9d5f8`.
It also verifies the one-line correction
`2c827d4f8a922474f914f7389c250fefe8019b81` and complete configuration-profile
correction `0b23b90e9e63a463bea08015271b6e5ba740be39`, including its tests and
admission addendum. The earlier review remains immutable
at `ci-policy-engine-review-20260912-v1.md`.

**Verdict:** the two prior candidate-selection blockers are closed in source
when both follow-up corrections are included. Proceed to exact-source
isolated qualification. Bootstrap and real provider use remain unadmitted by
this review; qualified administrative installation must still establish the
actual check floors, tool/config semantics and publisher isolation described
below. No candidate, test, key, build or authenticated provider call ran here.

## R1 closure: installed trust and established anchor

Live prepare/apply/rollback/status/reconcile/resolve/preparation-requirements
reject nonempty `--trust-file` before loading it. The CLI obtains both engine
trust and the key from `LoadCIPolicyAdmission`; there is no environment/path
override for that loader. Offline trust-digest and signing keep their explicit
review input without installing it as authority.

The admission path is fixed to `/etc/zeo/ci-policy-admission.json`, or
`/Library/Application Support/ZEO/ci-policy-admission.json` on Darwin. The loader
checks root ownership and nonwritable, nonsymlink ancestry, validates the registry
schema/trust and reads the existing fixed system Operator anchor. Every provider
call rechecks the registry digest and the same anchor bytes. Optional installed
caller-policy bytes receive a root-owned path check and exact digest; the optional
coordinator directory receives private, trusted-publisher custody checks.

Installed trust supplies the permanent check/publisher floor. A candidate cannot
replace it with a reduced re-signed trust artifact: the policy's trust digest
must still equal the installed trust. The generic trust schema does not hardcode
the deployment's check names; initial administrative admission must therefore
contain the actual approved runtime/native checks and publisher IDs. Root-owned
configuration alone does not prove that those values were chosen correctly.
Provisioning/replacing that registry is an administrative decision, not a policy
generation or candidate-controlled override.

## R2 closure: actual production process and API boundary

The CLI supplies the new private `ciPolicyGitHubRunner`, including to the
inherited `CI.checksGreen` path. It uses the admitted absolute executable rather
than PATH lookup. Its guard checks root ownership and nonsymlink ancestry,
executable permission and exact SHA256. The working directory and HOME are the
admitted private configuration directory. The complete child environment is
replaced; caller tokens, GH_HOST/GH_CONFIG_DIR, proxies, debug flags and PATH do
not survive. The actual argv includes `--hostname github.com`.

The private configuration directory admits only config.yml and hosts.yml; both
must have trusted owner/private modes and exact pinned digests. Registry, anchor,
tool, configuration and optional caller-policy drift refuse before dispatch.
The explicit boundary is a stable trusted publisher UID, isolated from candidate
workers. Separate metadata/hash checks and process launch do not purport to
defend against arbitrary hostile same-UID/root replacement.

Request validation admits structured API argv only. Writes are restricted to
unreferenced Git object creation and the exact GraphQL operations. Ref observation
is bound to installed repository/branch and the approval namespace. Mutation
validation requires installed repository ID, exactly two ref updates, nonzero
branch before/after OIDs, create-only approval-tag beforeOID and explicit false
force flags. Both the tag name and client mutation ID share the nonce. Wrong
repository, arbitrary GraphQL, extra refs and traversal refuse. Read routes also
serve the permanent caller's checks/workflows/pulls within that repository.
Output is capped while captured rather than only checked after collection.

## Configuration semantics correction and receiving gate

At 74dd7f2, the checker pinned configuration bytes without restricting their
GitHub CLI meaning. Review reported the concrete keyring/endpoint-override gap.
Commit 0b23b90 closes it with an explicit restricted profile checked after digest
verification on every guard, using the existing locked YAML dependency.

The profile requires one github.com host and a nonempty scalar file token;
only optional user/https fields are allowed there. General config accepts an
empty mapping or optional version1/https/prompt-disabled fields. Unknown keys,
API-host/socket overrides, keyring-only configuration, account maps, duplicate
keys, aliases, anchors, merges and multiple documents refuse. Parser failures
return a constant error without credential content. The complete parser and
positive/negative inert fixtures were read; no actual credential bytes were read.

Current primary gh source confirms the underlying concern: encrypted-storage
fallback when no configured token exists, and configurable API host/socket routing.
The selected admitted binary still needs version/config qualification; current
upstream source is not proof of that future pinned artifact's behavior.
[GitHub CLI authentication/config source](https://github.com/cli/cli/blob/trunk/internal/config/config.go),
[GitHub CLI HTTP client source](https://github.com/cli/cli/blob/trunk/api/http_client.go).
The deliberately restricted file-token profile is now source-enforced. Bootstrap
must receive that profile through the approved credential mechanism and qualify
the actual pinned binary, including any configuration migration behavior. This
review authorizes no new credential source or keyring export.

## Interim compile finding and adjacent offline approval

At 74dd7f2, `signCIPolicyApproval` assigned to undeclared `err`. This was reported
before candidate execution. Commit 2c827d4 changes that initializer to `err :=`;
the complete one-line diff was read and closes the static compile finding.
Qualification must include the correction, not the original 74dd7f2 snapshot.

The copied-plan approval addition reads a digest-pinned canonical plan, retains
its remote Directory, validates it against the selected offline trust/key, and
signs the existing exact-target approval representation. It does not prepare the
remote directory. The added test verifies successful signature consumption,
missing remote-directory preservation, remapped-directory refusal and wrong-pin
refusal. This is CI policy approval, distinct from the daemon offline signer.

## What the new authored tests do and do not establish

The actual subprocess test launches the test binary as an inert gh-shaped helper
and compares complete argv, environment and working directory. It also routes
legacy `CI.checksGreen` through that same adapter and checks guard drift/nil-guard
refusal. It uses a fixture guard; it does not exercise the full installed
root-owned registry/credential lookup. Separate ownership/mode/symlink tests
cover the path helpers; CLI tests execute all seven live selector-refusal routes.
GraphQL tests cover repository, query, force, create-only tag and ref cardinality.
These tests were read, not run in this review.

Outstanding acceptance remains: isolated package/CLI execution at the corrected
source, permanent outer caller integration, actual qualified registry and
credential/tool receiving, exact-source proof-C transport, and live scoped-ref
qualification including concurrent branch/tag conflicts, response-loss
reconciliation and immutable approval publication custody. The old REST plans
remain held. No source review or injected provider fixture constitutes H1 live
activation or permission to bootstrap a substitute trust anchor.
