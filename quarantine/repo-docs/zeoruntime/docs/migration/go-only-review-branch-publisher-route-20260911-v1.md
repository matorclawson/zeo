**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Existing trusted publisher route for a simulation review branch

This read-only investigation identifies the existing RULING-437/438 publication
route. No publisher was executed, no credential file was read, no remote was
contacted and no ref was changed. Principal owns the eventual invocation.
Publishing an explicitly labelled simulation review branch does not remove
Python from active integration/main or satisfy the archive precondition.

## Proven installed publisher

The previously exercised publisher remains at:

`/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-binary-b9dc578-v1/zeo`

Its current independently measured SHA-256 is
`8d6290cf2067483b32c612073f2a881ce058411c593bc1d95ef06cb4a5c095d0`;
file size is 22,148,402 bytes and mode is 0700, owned by rodbot.
The historical build record names source
`b9dc5788bef2ddb61cd556bc52795ee62a1f5750`, Darwin arm64, Go 1.27.0,
`cmd/zeo`, and `vcs.modified=false`.

Durable evidence in the Principal org worktree is
`projects/zero-employee/recon/runtime-publisher-first-publication-20260910-v1/`:
`invocation.json`, `result.json`, `build-receipt.json`, `buildinfo.txt`, and
`manifest.json`. The result records exit 0 and PUBLISHED for exact b9 source,
receipt `f543d08c062ad520b82617228ed00b2ebd836851945cf3fefab9a9387c853028`,
ref `refs/heads/master/zeoruntime-repo2`. The
`runtime-test-safety-guard-SOW-7-first-real-publication-proven.md` record binds
that successful act to this binary digest and independent remote readback.
This is stronger custody evidence than simply finding a binary with a familiar
filename. The separate `zeo-publisher-549efae-v1` was also found and hashed, but
this investigation did not find equivalent artifact-specific publication
acceptance for it; use the proven b9 executable unless separately qualified.

The existing trusted bare publisher checkout also remains at:

`/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-owned-v1/repository.git`

Existence is verified; its current destination/configuration must still pass the
publisher's own checks immediately before the new act. Historical configuration
is not a substitute for those live checks.

## Exact command/configuration contract

The command is `zeo publish`, not `zeo ci local publish`. The latter is the
accepted35 GitHub check publisher and does not publish a Git ref. The trusted
ref publisher takes these explicit arguments:

| Argument | Required value or provenance |
|---|---|
| `--runtime-root` | Private existing local-CI root containing the signed receipt, original request/log and installed plan |
| `--required-plan` | Principal-selected complete `make verify` plan ID, independently selected rather than copied from an arbitrary receipt |
| `--required-plan-digest` | Exact reviewed canonical digest of that installed plan |
| `--id` | Verified full-gate request ID |
| `--sha` | Exact proven clean source SHA, never a descendant |
| `--ref` | One independently selected `refs/heads/principal/...`, `master/...` or `sparring/...` review ref |
| `--repository-path` | Clean checkout of the exact SHA used only for source verification/object transfer |
| `--publisher-checkout-path` | Separate trusted bare checkout above, resolving to a distinct canonical location |
| `--remote` | Trusted checkout remote name, historically `origin` |
| `--allowed-repository` | Independently permitted actual owner/repository, historically `rodriveracom/zero-employee` |
| `--allowed-push-url` | Repeatable explicit permitted resolved destination, historically `https://github.com/rodriveracom/zero-employee.git` |

The compiled ref shape is
`^refs/heads/(master|sparring|principal)/[a-zA-Z0-9._/-]+$`.
`refs/heads/principal/go-only-simulation-review-20260911` fits; it is a proposed
review ref, not an assertion that it is absent or authorized by a remote policy.
Bare `main` and `master` are refused. No mandatory literal plan name exists:
the ID must satisfy `^[a-z][a-z0-9_-]{0,63}$`, and the plan check name starts
`ci/zeo/`. Principal must inspect actual commands to establish the full gate;
the executable cannot infer that an arbitrarily chosen plan is the right one.

The historical explicit credential configuration names `--home /Users/rodbot`,
`--gh-config-dir /Users/rodbot/.config/gh-principal`, empty `--ssh-auth-sock`,
and `--credential-helper '!/opt/homebrew/bin/gh auth git-credential'`.
These are recorded paths/arguments only. Current credential availability was
not tested or read. The publisher receives only named credential fields for
the final push; source observations receive none. Use a trusted process PATH,
since this accepted executable resolves Git through PATH. The published checkout
must remain outside candidate control. Do not execute this argv as a dry run:
there is no verify-only CLI flag; successful checks proceed to publication.

The implementation uses the existing local-CI receipt verifier, checks signed
PASSED/0, exact request/plan/log/source binding, clean HEAD including untracked
files, and an independently regenerated HEAD bundle digest. It resolves every
push URL using Git's own resolver, refuses unapproved destinations, mirror and
configured push-ref expansion, fetches the immutable source locally without
credentials, and performs a normal one-ref push with no follow-tags or force.
Candidate hooks/tests/builds never run in this publisher path. Its internally
fixed hook configuration is part of the accepted publisher, not permission for
a stream to bypass the repository's direct-push refusal.

## Compatibility constraint and preparation

The b9 and 549 publisher/CLI/local-CI model/store sources are unchanged between
those revisions. Their `localci.Plan` predates `guest_helper_binary` and
`guest_helper_sha256`. A new plan with nonempty helper fields therefore cannot
verify through these executables: unmarshalling loses those fields, changing
the canonical plan digest. Do not strip fields, edit signed artifacts, or call
the mismatch harmless.

A valid route already exists: produce the exact review SHA's full gate under a
legacy-shaped plan with the accepted controller and qualified image. Helper
retirement qualification may use a separate helper-aware plan/request. For
example, existing plan `runtime-go-only-removal-simulation-20260911-v2` has no
helper fields and actually invokes full `make verify` as nobody, but its receipt
only qualifies its own historical source; it cannot publish a later freeze.

Preparation requires a frozen clean review checkout, exact full-gate receipt
and original log, reviewed plan ID/digest/image/commands, independently bound
repository/ref/destination, trusted publisher checkout, and a saved explicit
invocation packet without secret values. Recheck the publisher file digest and
read back its resulting ref after the act. The absence of a prepared packet or
new exact-source receipt is work to complete, not a newly inferred Operator
permission requirement. An incompatible helper-bearing receipt, failed gate,
dirty or different HEAD, denied destination/ref, non-fast-forward update or
actual authentication refusal is a concrete blocker. No such effect was tried
in this investigation.
