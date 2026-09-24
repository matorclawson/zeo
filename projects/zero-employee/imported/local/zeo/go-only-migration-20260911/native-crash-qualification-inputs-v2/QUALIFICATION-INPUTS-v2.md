**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD

# Native crash v2 isolated qualification inputs

This packet is ready for principal review and isolated execution. It has not run.
No host candidate execution, guest action, signing, key access or installation
was performed to create it. It does not claim native custody or cutover success.

Runtime input is the exact clean retirement simulation
e971f3737bdc1d39bd014021f5bbde05dc270011 at
`/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v5`.
Read-only `git diff --exit-code` against
9b42de235c61622b3edf9e1ed0f29daa45ecbedc produced no difference for
`internal/runtimecutover` or `internal/service`. The packet never changes that
source checkout on the host. Its isolated build creates only ignored build
outputs, with checked Git status and HEAD before and after.

Private instrument source is exactly org
b54d65ab84cecf43cff4e56a261c9b0c58a0cb42, directory
`tools/stream-instruments/native-cutover-crash-20260912-v2`. The source tar was
created using git archive of that commit, then gzip -n. It contains exactly the
eight committed regular files and their directory entries. No working-tree
overlay or generated candidate source was inserted. Independent source review
588299b97a44239d52d30f1ee534c904d29da897 found F1/F2 corrected; that review does
not count as executed tests or native acceptance.

| Input | Bytes | SHA256 |
| --- | ---: | --- |
| native-crash-ci-plan-v2.json | 31173 | e39274e2d64bcece8b6123d3fe7e2fb9a9b0465d75ec4c95541e17eb158c6edd |
| qualify-native-crash-v2.sh | 4896 | 401acf14d8df2f412aa307ffb33172b4ee8076bf4874484fd27fd48f6526de40 |
| instrument-source-v2.tar.gz | 17006 | f6dfcebff2fe3c8537d22d6628a4fde7cf32f66ba2c7c9b7e58e5dd29f0e7a39 |
| instrument-source-v2.tar | 71680 | ffd7916e10006c5a5103fea0ab520b47a91152837158eb1d713c0f51919dd523 |

Expected Go Plan canonical digest:
`be26d298e689f14fd7a09c4178bbed066f85ede5c8d2d3fb08b7ccb95eaa6c7b`.
The separately saved `native-crash-ci-plan-v2.canonical.bytes` contains31110 bytes,
in the inspected Go Plan struct field order, with Go JSON HTML escaping and no
trailing newline. This digest was constructed as an inert formatting check; the
principal's admitted plan loader must reproduce it before use. The pretty JSON
file SHA above is a different hash and must not be confused with PlanDigest.

The plan retains the exact Colima/worker/repository envelope from
`/tmp/runtime-go-only-archive-filter-plan-20260912-v1.json`. It uses
image`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`,
timeout1800 seconds,10 commands, maximum command6618 bytes. No command contains
literal shell `${...}` or a newline. Both source archive and complete inner
script are base64 carried in literal commands, with SHA checks before execution.
The script executes through su as nobody and env -i with an explicit PATH; it
does not repurpose the host HOME or forward credentials. GOCACHE and GOMODCACHE
are new private isolated directories; GOENV and global Git configuration are
disabled for this job.

The only dependency network phase is an explicit official proxy/checksum seed
of the unchanged existing go.mod/go.sum. Their SHA256 values are checked before
and after download/verify:

- go.mod:8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98
- go.sum:dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9

Subsequent admission tests, pure race tests and artifact builds set GOPROXY=off,
GOSUMDB=off, GOWORK=off and -mod=readonly. The inert shell test actually executes
the v2 build script against fake Git/Go commands for first-status failure,
final-status failure and the clean control. Those fixtures never constitute a
real compiler or source provenance test. The next command runs the real v2
script and compiler. Both full admission and build logs are emitted, and the
entire test.log is emitted on success or failure when it exists. Checked status
assignments propagate Git failure rather than accepting empty stdout.

On successful isolated completion, retrieve:

`/woodpecker/src/build/native-crash-qualification-v2/native-crash-artifacts-v2.tar.gz`

Its SHA256 and size are printed by the job, along with the uncompressed tar SHA
and complete payload SHA256 list. The archive contains both Darwin binaries,
all metadata/hash manifests, runtime/instrument commit pins, admitted source
archive, inner script, full admission/build/test logs and the unproven native
disposition. Preserve the signed controller receipt, whole job log and exact
source/plan identities separately. The archive is created only after tests and
real builds succeed. Readback and metadata checks remain the principal's job;
no binary becomes host executable merely because it was received.

Local static verification only: bash -n on the inner script, JSON command count
and length checks, exact tar member listing, source comparison, and SHA/size
enumeration. All packet files are0600 under the new0700 private input directory.
The runtime simulation is still a simulation, and actual native service recovery,
recipient ledger effects, R436 custody and rendered Swift acceptance remain open.
