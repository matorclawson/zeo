**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Finite qualification of the installed guest retirement helper

This is a prepared procedure, not execution evidence. No helper/controller was
installed, candidate executed, guest changed or job retired by this author.
The three named shell files passed `/bin/sh -n` only. Principal reviews and
admits their exact bytes before executing each phase. Source review references:
[controller review v1](go-only-ci-controller-acceptance-review-20260911-v1.md),
[controller review v2](go-only-ci-controller-acceptance-review-20260911-v2.md),
and [image route v2](go-only-ci-image-qualification-20260911-v2.md).

## Inputs and admission

The pending full gate/artifact request starts `326cb72`, with source starting
`fb92ed06`; these abbreviated identifiers are context, never executable pins.
Principal must verify its completed PASSED/0 signed receipt, complete log,
actual source bundle, artifact custody and exact-image provenance through
accepted control. Record the complete source revision, controller/helper binary
hashes and their independent readbacks. Inspect command/platform/VCS metadata
with trusted tooling without running candidate binaries on the host. Admit the
exact private Darwin controller for the finite `ci local` scope below before
its first invocation. Preserve the old controller and signing key.

The corrected image is
`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`.
The guest helper must be Linux arm64 `cmd/zeo-ci-guest`, with recorded source
revision and `vcs.modified=false`. Its installed basename is `zeo-ci-guest`;
the private controller basename must be neither `git` nor `gh`. Historical plans
cannot acquire helper fields in place. The old accepted controller does not
understand these new fields; use the specifically accepted new controller.

| Reviewed local artifact | SHA-256 |
| --- | --- |
| `/tmp/zeo-helper-install-guest-20260911-v2.sh` | `fa3ca4a76b6b279de81c7a3205518a6bc95eb33181486bcc28aea7c6c5f9b6ff` |
| `/tmp/zeo-helper-proof-guest-20260911-v2.sh` | `5344e0b17ee7a3432351f3331a2224de82aa7e33bcf7e4c6dc57bd72d0d0560e` |
| `/tmp/zeo-helper-qualification-transport-20260911-v2.sh` | `c86809e65fac2047779db115edd7bac507633f64ba44eb347c49e6a0a8774678` |

The v1 temporary drafts are not selected. Preserve the selected scripts in
private evidence storage before execution; retain these exact `/tmp` paths for
the finite transport allowlist. Any script change requires a new version and
new admission. The transport verifies the selected script, supplied artifact
and pinned Colima before sending source text to the existing `zeoci` guest.
It never evaluates candidate source on the host. Colima is
`/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima`, SHA-256
`55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf`.

Guest scripts require measured production UID 501 and primary GID 1000,
canonical owned HOME and private helper/proof directories. They do not substitute
host identity. The Docker probe verifies `/usr/bin/docker` SHA-256
`9d8163c26d97f7a12c1fcd091204aa9528f82aab395a9a49ba6f533e8380218e`,
`/proc/1677/exe` SHA-256
`eb4bf018da78f7b9d01d69209d0944d1fe995869ac3caefa5c93e4552e181301`
and daemon ID `56b05758-89a0-4109-9726-698b96c0d5ee`. No daemon start ticks
were measured. Changed process identity or unavailable evidence requires renewed
measurement and review, never replacement of a pin merely to pass the script.

## Phase 1: exclusive supplied-binary installation and readback

Use a fresh private evidence directory and literal reviewed inputs. In the
following command blocks, uppercase shell variables are explicit Principal
inputs, not defaults: `HELPER_ARTIFACT` is the verified private received file;
`HELPER_SHA` is its 64-digit digest; `SOURCE_REV` is the complete 40-digit source;
`CONTROLLER` and `CONTROLLER_SHA` identify the accepted private Darwin binary;
`CI_ROOT` is the existing private runtime root; `EVIDENCE` is a newly created
mode-0700 evidence directory. Do not source an unreviewed environment file.
Use `set -eu`, `umask 077` and noclobber when capturing each new evidence file.
Hash the transport and controller against this record/admission before use.

```sh
transport=/tmp/zeo-helper-qualification-transport-20260911-v2.sh
installer=/tmp/zeo-helper-install-guest-20260911-v2.sh
installer_sha=fa3ca4a76b6b279de81c7a3205518a6bc95eb33181486bcc28aea7c6c5f9b6ff
test "$(/usr/bin/shasum -a 256 "$transport" | /usr/bin/cut -d ' ' -f1)" = c86809e65fac2047779db115edd7bac507633f64ba44eb347c49e6a0a8774678
test "$(/usr/bin/shasum -a 256 "$CONTROLLER" | /usr/bin/cut -d ' ' -f1)" = "$CONTROLLER_SHA"
(set -C; /bin/sh "$transport" "$installer" "$installer_sha" "$HELPER_ARTIFACT" install "$HELPER_SHA" "$SOURCE_REV" > "$EVIDENCE/install.txt" 2>&1)
(set -C; /bin/sh "$transport" "$installer" "$installer_sha" - readback "$HELPER_SHA" "$SOURCE_REV" > "$EVIDENCE/helper-readback" 2> "$EVIDENCE/readback.err")
test "$(/usr/bin/shasum -a 256 "$EVIDENCE/helper-readback" | /usr/bin/cut -d ' ' -f1)" = "$HELPER_SHA"
/usr/bin/cmp "$HELPER_ARTIFACT" "$EVIDENCE/helper-readback"
(set -C; /bin/sh "$transport" "$installer" "$installer_sha" "$HELPER_ARTIFACT" install "$HELPER_SHA" "$SOURCE_REV" > "$EVIDENCE/install-replay.txt" 2>&1)
/usr/bin/cmp "$EVIDENCE/install.txt" "$EVIDENCE/install-replay.txt"
```

Installation creates one exclusive hash directory at actual guest HOME plus
`.local/lib/zeo-ci-guest/<SHA>/zeo-ci-guest`, with mode 0700 and a source-pin
receipt. Parent ownership and absence of group/world write are required;
the helper root and hash directory are private. It hashes before chmod and
receipt publication, synchronizes files/directories, and refuses partial or
conflicting installations. An incomplete directory is retained for inspection,
not overwritten or removed. Readback performs no creation. Repeat installation
only accepts the same binary and receipt. Record the absolute helper path from
`install.txt` as `GUEST_HELPER`; no tilde, source checkout or mutable alias.
Binary readback must stay redirected to a file, never terminal output.

## Phase 2: fresh helper-aware completed request

Create a NEW reviewed plan file using this exact shape, replacing only the
explicit input placeholders. The repository path must point at the clean frozen
source already qualified, with actual HEAD equal to `SOURCE_REV`. If that tree
has advanced, use an independently prepared clean worktree at the qualified
commit and record its path; do not reset another actor's tree.

```json
{
  "schema": "zeo.ci-plan/v1",
  "id": "runtime-go-only-helper-qual-20260911-v1",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "REPLACE_WITH_CLEAN_FROZEN_WORKTREE",
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "profile": "zeoci",
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "guest_helper_binary": "REPLACE_WITH_ABSOLUTE_GUEST_HELPER",
  "guest_helper_sha256": "REPLACE_WITH_VERIFIED_HELPER_SHA",
  "commands": [
    "test ! -e /var/run/docker.sock",
    "test ! -e /Users",
    "test -z \"$SSH_AUTH_SOCK\"",
    "test ! -e helper-qualification-owned.txt",
    "printf '%s\\n' runtime-go-only-helper-qual-20260911-v1 > helper-qualification-owned.txt"
  ],
  "timeout_seconds": 120
}
```

This small completed job supplies owned retirement material. It does not replace
the prior full source/image gates. The trusted runner mounts only its checkout
into the candidate, never the Docker socket. The candidate executes no helper
or privileged cleanup command. Container `/Users` absence remains distinct from
the valid guest-local `/Users` directory.

Invoke only the accepted controller, with a controlled working directory and
sanitized process environment. `PLAN_FILE` is the newly reviewed private JSON;
`BASE_REV` is its recorded full ancestor commit. Capture each command's complete
output/status into separate exclusive evidence files, inspect before continuing:

```sh
controller() {
  /usr/bin/env -i HOME="$HOME" PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin LC_ALL=C "$CONTROLLER" ci local "$@" --runtime-root "$CI_ROOT"
}
controller install --file "$PLAN_FILE"
controller prepare --plan runtime-go-only-helper-qual-20260911-v1 --head "$SOURCE_REV" --base "$BASE_REV" --generation helperqualification1
# Set REQUEST to the complete returned ID after inspecting request and plan.
controller run --id "$REQUEST"
controller receipt --id "$REQUEST"
```

Read back installed plan bytes, changed plan digest and request. Require a
verified terminal PASSED receipt with exit 0, exact source/image/worker/helper
plan pins and complete log. Set `SOURCE_SHA` to the verified request's source
bundle digest, not the source commit. Verify all three digest inputs are complete
lowercase hexadecimal. Capture host baseline SHA-256 for the explicitly named
`$CI_ROOT/local-ci/requests/$REQUEST/{request.json,source.bundle,output.log,receipt.json}`
and the installed plan; do not inspect or print the signing key. These bytes
must remain unchanged through every following phase. No unrelated job is selected.

## Phase 3: actual helper refusals and a real stopped bind container

Set `proof=/tmp/zeo-helper-proof-guest-20260911-v2.sh`,
`proof_sha=5344e0b17ee7a3432351f3331a2224de82aa7e33bcf7e4c6dc57bd72d0d0560e`
and `IMAGE` to the exact image above. For each named action, the invocation is:

```sh
/bin/sh "$transport" "$proof" "$proof_sha" - "$ACTION" "$HELPER_SHA" "$REQUEST" "$SOURCE_SHA" 0 "$IMAGE"
```

Run `init`, inspect success, then `refusals`, inspect every result, then
`create-overlap`, inspect success. Do not execute all phases blindly as one
block. Each phase refuses inconsistent or already consumed proof state.

`init` requires the exact source bundle, outcome and candidate-created ownership
file. It exclusively creates a private proof directory outside the job and a
true sibling directory at `zeo-ci-jobs/helper-qualification-sibling-<REQUEST>`.
That sibling has a sentinel whose digest is independently retained in the proof
directory. Every subsequent phase verifies the sibling directory and bytes.

`refusals` invokes the actual installed helper with malformed arguments, then
with a deliberately different valid source digest. The exact diagnostic
`retirement source changed` proves the production confinement guard read the
actual kernel evidence and passed before that source check. It then invokes
the actual helper with synthetic `GH_TOKEN` and `SSH_AUTH_SOCK` values, requiring
the exact credential/agent refusal. No real credential value is read or printed.
It also exercises the literal production descriptor-verifying shell command
from `internal/localci/retirement.go` with a wrong digest and helper symlink.
Those two probes intentionally refuse before helper execution. They qualify
the exact transport guard, not full alternate-plan controller behavior; this
is narrower than review v1's suggested separate bad-plan requests. Principal
must accept this explicit coverage distinction; signed plans are never edited.
All six failures require nonzero exit and preserve job, sibling and marker absence.

`create-overlap` verifies pinned Docker, daemon and image, then creates exactly
one labeled, never-started container with one read-only bind from this job's
`work` into `/proof`. It verifies full container ID/name/image/stopped state,
label and complete mount list before invoking the actual helper. The required
error is `container still references job`; the job must remain intact.

While that exact container exists, invoke `controller retire --id "$REQUEST"`
and require a nonzero status plus `ci.guest_retirement_refused`. Capture status
explicitly with `set +e`, a saved result and restored `set -e`; do not use an
unconditional success fallback. Host `retirement.json` must remain absent.
The receipt-bound `retirement-intent.json` is expected and retained. Recheck
the baseline host artifacts. This is the actual controller-to-helper refusal.

Run `remove-overlap` next. It revalidates the exact proof-owned stopped container
before `docker rm <full-ID>` with no force or volume-removal option. A running
container or changed metadata is refused; no stop/kill/prune is authorized.
If setup or removal failed, stop and retain evidence. Never select a replacement
container by name pattern or remove an arbitrary container to unblock the helper.
Then run `before-retire`; it requires a successful Docker inventory response
with no remaining container carrying the exact proof label, intact job/sibling
and absent guest marker. Missing Docker evidence is a refusal, not absence proof.

## Phase 4: accepted controller retirement and durable replay

Invoke `controller retire --id "$REQUEST"` and require exit 0. Save its complete
JSON output. Run `after-retire` through the same pinned transport; require job
absence, exact guest marker tuple and unchanged true sibling sentinel. The helper
removes only the selected job's work and directory. The proof directory,
sibling and host evidence remain for inspection.

Read back host `retirement.json`, checking exact request, verified receipt digest
and nonzero timestamp against the successful output. Re-run `controller receipt`
and compare all baseline artifact hashes. Hash `retirement.json`, invoke
`controller retire --id "$REQUEST"` again, and require the same returned JSON
and unchanged retirement-file digest. Repeat `after-retire`; its marker and
sibling hashes must equal the first result. Controller replay returns the
durable receipt-bound result without another guest removal.

Record all exit statuses, complete logs, before/after hashes, source/controller/
helper/image/plan/request pins and Principal admission. Preserve proof material;
this procedure includes no broad cleanup, product daemon promotion, publisher,
credential change, VM restart or source-checkout installation.

## Limits of the proof

The helper's actual `/proc` mount inspection establishes its local boundary;
the independently pinned Colima/profile custody establishes VM identity. Guest
pathname presence alone does not establish host sharing. The literal measured
mount fixture SHA-256 is
`b85bc1e681e59aacb53d76591513d74f89bd99c3a20296fea3b8cdaf6e8f3de7`,
originally captured at `/tmp/zeo-guest-mountinfo-20260911-v1.txt`; it is a
regression baseline, not a substitute for these live helper observations.
This procedure does not inject a privileged concurrent mount change or a guard
failure at its fourth call after privileged removal. The existing injected test
covers calls one through three. Report those limits, never infer exhaustive race
or recovery coverage from the finite successful retirement.
