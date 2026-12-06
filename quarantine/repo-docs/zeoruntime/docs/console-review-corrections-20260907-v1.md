# Console implementation review corrections

Created 2026-09-07. Status: FINDING. Continues the implementation described in
console-action-boundary-20260907.md and operator-console-launch-20260907.md.
This dated correction controls where those historical descriptions differ.
No full-restoration, managed admission or production-cutover acceptance is claimed.

## Command and workspace behavior

Generated Git and gh entry points now use exact per-command option grammars.
Unknown options and long-option abbreviations refuse. Option values are consumed
before parsing subsequent flags; a literal path after -- cannot satisfy a required
flag such as --reset-author. Git push requires explicit refs to origin and refuses
prune, tag bulk operations, deletion/force refspec syntax, configured remote push
refspecs and enabled mirror mode. Digest equality alone is not policy validation.
The supported subset is enumerated in action_arguments.go. Unsupported operations
fail explicitly; full Master merge/rebase and multiple assignments remain open.

The actual cwd must resolve to the assigned top-level, common Git directory and
registered Git directory. Ordinary subdirectories retain their path semantics.
Nested repositories and initialized submodules require separate assignments and
refuse here. A checked cwd descriptor is used for exec after revalidation.
Linked worktrees read worktree-local configuration only when worktreeConfig is
enabled. Two registrations on the same branch refuse.

gh is restricted to the enumerated read operations for issues, PRs and runs, plus
GET-only API reads for user or the assigned origin repository. Arbitrary methods,
GraphQL, input/fields/headers, repo overrides, URL item selectors, merge/cancel and
other mutation commands refuse. The execution environment pins GH_REPO to origin.
This does not create an authority grant. Ordinary Git commits/pushes remain within
the declared cooperative boundary, with existing repository hooks still trusted.

Configured filters, external diff/text conversion, editors/pagers, merge drivers
and remote program/proxy settings now refuse. This prevents those configured
programs from executing during the status audit or allowed command paths. Existing
hooks and hooksPath remain an explicit trusted-code boundary; this is not hostile
same-UID or hostile-repository containment. HTTPS transport and ambient netrc
behavior remain unverified; helper configuration is not transport evidence.

## Activation and process behavior

Launch retains its authentication proof in coordinator memory under the nonce
mutex. Activation checks the recorded runtime, exact kernel child, nonce hash,
expiry and fresh proof before local spec/workspace verification. It performs no
network verification. Restart cannot manufacture the missing proof or challenge.
Redeem still enforces proof validity atomically. The activation handler has an
8-second context budget and refuses before redemption if its remaining budget is
under one second. Request reading no longer consumes the server reply-write budget;
launch has a bounded 30-second handler and 40-second client deadline. Disk stalls,
client disappearance and crash-induced lost receipts remain recovery obligations.

The child checks the recorded runtime revision before challenge delivery. Tool
entry points also require the recorded clean build. A bounded re-observation handles
the tmux fork/exec interval only while the same child/server birth is unchanged.
The shared tmux server receives a minimal environment, not the first seat profile.
Provider status still requires a native executable image matching the pinned path;
script wrappers/interpreter launch parity is not implemented or claimed.

The earlier transition document is a design record: there is no separate durable
provider-start intent before exec, and exec replaces the process memory rather than
an explicit nonce-memory scrub. Repeated launch handling is in the coordinator;
fresh Intent values are not a stable public idempotency key.

## Evidence and remaining work

The canary requires an explicit expected runtime SHA and compares it with the
journal. It logs binary/tmux hashes, exact author/committer readback, optional
Principal-root preservation and wrapper regressions. Env values and argv elements
are hashed and compared with the actual nonce hash. The full Go gate disables test
caching. Fixture local authentication tests prove local verification does not
invoke GH or SSH, while socket tests discriminate non-child and invalid-nonce
refusal before spec loading. Live host tests remain opt-in and are not implied by CI.

Still open from review: explicit reservation release, the full external crash
matrix and fault injection beyond Redeem, native/script provider parity, actual
SSH/HTTPS repository transport and netrc precedence, trusted-hook policy, pinned
read-only inventory executable selection, file-protocol/submodule policy, and
remaining nondiscriminating/circular legacy tests. Darwin's executable-path string
is not an immutable image handle. These stay visible in SOW-01 acceptance; none
is silently treated as fixed by the present corrections.
