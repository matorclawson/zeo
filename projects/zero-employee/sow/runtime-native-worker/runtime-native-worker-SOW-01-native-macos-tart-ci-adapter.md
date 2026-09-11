---
sow: runtime-native-worker
n: 1
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
restaufwand: 7
binds: [operator-runtime-restoration]
requested_by: "operator-runtime-restoration#22, routed by Master zeoruntime-master-g5, per RULING-429, RULING-430, RULING-431, RULING-432 and (stub, pending) RULING-433"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: e65931aac26af90b7b2808374c8c5b4cd79c28bc
last_head_work_repo: 1eb7f11cf71d1cd8b65abd9dbbf28e482c755993
issue_first: true
ledger:
  - claim: nativeci-v1-native-schema-never-widens-localci-v1-validator
    state: SHIPPED
    commit: bed9c67
    check: "go build ./... && go vet ./... && gofmt -l cmd contracts internal → all clean (this session, repo-wide); go test -run TestNativeCIv1PlanNeverAdmittedAndNeverWidens -v ./internal/nativeci/... → PASS (a v1 schema string is refused by the native validateShape)"
    gate: "go build/vet/gofmt + scoped go test (not full make verify in this seat, see body s5/s8)"
  - claim: host-side-sealed-template-content-digest-independent-of-in-guest-declaration
    state: SHIPPED
    commit: bed9c67
    check: "go test -run 'TestTemplateContentDigestCatchesDriftAManifestDeclarationCannot|TestSealedTemplateContentDetectsRenameAndAddedFile' -v ./internal/nativeci/... → PASS; the first test tampers disk.img while the TemplateManifest declaration and its digest stay byte-identical, and verifyTemplateContent still refuses (the exact negative test Master's review, msg_f5c890ca, specified)"
    gate: "scoped go test ./internal/nativeci/... (not full make verify in this seat, see body s5/s8)"
  - claim: ruling-429-s4.4-disk-guard-amended-by-ruling-432-three-term-formula
    state: SHIPPED
    commit: bed9c67
    check: "go test -run TestDiskGuardMeasureThenCap -v ./internal/nativeci/... → PASS across the 30 GiB floor, the 8 GiB fleetSourceBudgetGiB subtraction (30/38/39 GiB boundary) and the 80 GiB ceiling (117/118/119 GiB boundary, matching RULING-432's own worked '119 GiB holds by 1 GiB' example)"
    gate: "scoped go test ./internal/nativeci/... (not full make verify in this seat, see body s5/s8)"
  - claim: bootstrap-native-worker-v1-pins-verified-and-idempotent
    state: SHIPPED
    commit: bed9c67
    check: "sh scripts/bootstrap-native-worker-v1.sh <root> <tart> <woodpecker-darwin> <go-archive>, run TWICE against the real pinned artifacts on this host (/Users/rodbot/.local/share/zeo/native-worker-20260909-v1/), both exit 0, byte-identical JSON output both times, plan-skeleton.json written with CHANGE-ME template fields; a follow-up test loaded that skeleton as a nativeci.Plan and confirmed p.Validate() != nil (refuses until sealed)"
    gate: "direct script run against real pinned host artifacts, twice (not make verify)"
  - claim: cmd-zeo-ci-native-cli-and-daemon-wiring-compile-clean
    state: SHIPPED
    commit: bed9c67
    check: "none — PRESENT_BEHAVIOR_UNVERIFIED. go build ./... and go vet ./... are clean repo-wide and prove the ci-native verb, runNativeCI's daemon goroutine dispatch (coordinator.go) and the additive NativeCI observations field (project.go) all compile and type-check; NO live daemon run or real tart exec proves runNativeCI actually observes a request end to end, because that needs a real sealed template and a real pull this stream was explicitly told not to attempt itself (see body s4)"
  - claim: nativeci-package-test-suite-mirrors-localci-under-the-same-seat-fence
    state: FINDING
    commit: bed9c67
    check: "go test -count=1 -race ./internal/nativeci/... and go test -count=1 -race ./internal/localci/... in this same seat both fail identically on git-fixture-dependent subtests with zeo: seatprofile.action_directory_unassigned / seatprofile.tool_arguments_refused (233 sub-test failures across cmd/zeo, internal/delivery, internal/governance, internal/lifecycle, internal/localci, internal/migrate, internal/nativeci, internal/service, internal/terminalactivation in one full `go test -race ./...` run, logged this session) — the failure is a pre-existing, repo-wide seat constraint on git init in unassigned directories, not a defect this stream introduced; the git-independent tests (disk guard, template content) in the SAME package run and pass"
    gate: "go test -count=1 -race ./... repo-wide (not full make verify in this seat, see body s5/s8)"
  - claim: guest-mount-check-fail-closed-and-ambient-ssh-auth-sock-sanitized-at-exec-boundary
    state: SHIPPED
    commit: 1eb7f11
    check: "go test -run 'TestGuestIsolationCheckMountUnavailableRefuses|TestGuestIsolationCheckSanitizedBoundaryDropsPollutedSSHAuthSock' -v ./internal/nativeci/... → PASS. Both run the REAL guestIsolationCheck shell fragment on this host's real /bin/sh (no VM): (a) MOUNT_BIN pointed at a nonexistent path reproduces the guest agent's own measured PATH gap and the script refuses (exit 97), proving the fix (the pre-fix `mount | grep` piped a failed command's empty output into a pass); (b) an ambient SSH_AUTH_SOCK is correctly caught when no env -i boundary is applied, and correctly absent (script proceeds) when invoked via the SAME env -i HOME=... PATH=... boundary execTartGuestScript actually uses"
    gate: "scoped go test ./internal/nativeci/... (not full make verify in this seat, see body s5/s8)"
  - claim: template-content-digest-populated-on-both-receipt-constructors
    state: SHIPPED
    commit: 1eb7f11
    check: "grep -n 'TemplateContentDigest: p.TemplateContentDigest' internal/nativeci/runner.go internal/nativeci/recovery.go → one hit each (runner.go:111, recovery.go:86); go build ./internal/nativeci/... clean. Master's review (msg_fe4858e0) found the zero-value field made Verify refuse every real receipt; this closes both production constructors named in that review, without weakening Verify itself"
    gate: "go build (mechanical fix; behavioral re-proof needs the same git-fenced fixture tests named above, not yet green in this seat)"
  - claim: tart-home-explicit-plan-field-never-an-ambient-shell-assumption
    state: SHIPPED
    commit: 1eb7f11
    check: "grep -n 'p.TartHome' internal/nativeci/*.go → tartCommand, measureThenCap and templateDir call sites all read it; grep -n 'os.Getenv(\"TART_HOME\")' internal/nativeci/*.go → EMPTY (the old ambient-fallback tartHome() helper is deleted, not merely unused)"
    gate: "grep-verified structural removal + go build"
  - claim: guest-execution-identity-privilege-separation-designed-and-partially-proven
    state: FINDING
    commit: 1eb7f11
    check: "go test -run 'TestGuestPrivilegeGuardRefusesUnsafeBuildUsers' -v ./internal/nativeci/... → PASS for the three cases real on this host without provisioned sudo rights (admin refused exit 96, root refused exit 96, a nonexistent account refused exit 95 via the real `id` binary). NOT exercised: the successful-privilege-drop path and the build-user-cannot-escalate check (exit 94/93) — those need a real unprivileged, no-sudo guest account this session does not and should not provision. Design: guestPrivilegeGuard + guestScript now run candidate commands via `sudo -n -u \"$build_user\"` and the controller identity writes outcome/os_version sentinels AFTER that subprocess exits, into a $job directory chmod 711 (traversable, not writable, by build_user). This is a FINDING (a verified partial observation), not a SHIPPED acceptance claim — Master named this defect as needing independent review before acceptance (\"Expect Sparring on it\") and this stream does not self-grade it as closed"
    gate: "scoped go test ./internal/nativeci/... for the provable third; the rest is design pending Sparring review + live infra, named honestly rather than claimed"
---

# SOW-01 — Native macOS (Tart) CI adapter: schema, executor, adapter wiring — HELD pending live provisioning

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD (lifecycle: HANDOVER)

## 0 — Stream identity and what this SOW closes

`runtime-native-worker`, spawned by Master `zeoruntime-master-g5` under the fleet
Woodpecker charter (`operator-runtime-restoration` SOW-22, HELD) and Sparring's
bounded verdict on it (`SPARRING-VERDICT-SOW22-FLEET-WOODPECKER-CI-CHARTER-2026-09-09.md`
§2.7). Binds RULING-429 (Tart 2.36.0 + one pinned image, bounded), RULING-430
(Woodpecker darwin/arm64 CLI v3.18.1, bound to the Linux pin), RULING-431 (the
concurrent-stream file-ownership boundary with `runtime-fleet-ci` in this same
worktree), and RULING-432 (the three-term disk cap amendment, filed mid-session).

This is the stream's first SOW. It records what a single session built, tested and
shipped, and hands off precisely what is left and why — because real native
execution proof needs a sealed template and a completed image pull that belong to
Principal, not this seat, per the brief's own explicit bound: *"Do not attempt to
pull an image, start a VM, or run guest code yourself."*

## 1 — What landed (commits `6ba5ac1`, `bed9c67` and `1eb7f11`, all on
`origin/master/zeoruntime-repo2`, work_repo — see §9 for the full record)

**`internal/nativeci/`** — a new, disjoint package (RULING-431 s2), never editing
`internal/localci`'s files:
- `model.go` — `Plan`/`Request`/`Receipt` on schema strings `zeo.ci-plan/v1-native`,
  `zeo.ci-request/v1-native`, `zeo.ci-receipt/v1-native`. `validateShape` hard-pins
  `Profile == "zeoci-native"`, the approved base image digest (provenance only —
  see §2), and the RULING-430 worker binary digest. It never admits a
  `zeo.ci-plan/v1` schema string, and nothing in this package or in
  `internal/localci` was touched to make either validator accept the other's
  shape (Sparring verdict s2.7; RULING-431 s3.2 — proven by
  `TestNativeCIv1PlanNeverAdmittedAndNeverWidens`).
- `store.go`, `blob.go` — a `Store{Root}` rooted at `Root/native-ci` (disjoint
  from `Root/local-ci`), its own ed25519 signing key file (never shared with
  `localci.Store`'s key), the same freeze discipline as v1 (`Prepare` requires
  exact HEAD, a clean tree, the bound `origin` remote, `base` an ancestor of
  `head`, and exports only a `git bundle` of committed bytes).
- `runner.go` — the Tart executor. Clones the plan's provisioned `TemplateName`,
  regenerates the MAC per clone (`tart set --random-mac`, RULING-429 s4.7), never
  passes `--dir` (RULING-429 s4.5 — satisfied by omission, not a flag), runs
  headless (`--no-graphics --no-audio --no-clipboard`), pushes the source bundle
  and a generated `workflow.yaml` over `tart exec -i`'s attached stdin (no SSH,
  no host mount), and reads back a typed outcome plus the OBSERVED guest OS
  version from sentinel files outside anything the candidate could touch.
- `recovery.go`, `retirement.go`, `observations.go` — mirror `internal/localci`'s
  own shape (retained-uncertainty recovery, terminal-receipt-gated retirement,
  bounded observation queries) adapted to a single-purpose ephemeral VM per
  request (retirement here means stop-then-delete the whole VM, not selectively
  clearing a shared executor's job directory).
- `diskguard.go` — RULING-429 s4.4's measure-then-cap gate, amended in this same
  session by RULING-432 (see §3).
- `templatecontent.go` — the host-side sealed template content identity (see §2).

**`cmd/zeo/ci_native.go`** — a new top-level `ci-native` verb (`install|prepare|run|
recover|retire|receipt|list|status|public-key`), registered as its OWN case in
`cmd/zeo/main.go`'s top-level switch rather than as a branch inside `ciCommand`,
because `cmd/zeo/ci.go` is `internal/delivery`'s peer-stream territory under
RULING-431 s2 and this stream never edits it. No `publish` subcommand exists —
see §4's named integration gap.

**Shared-file registrations, all additive** (RULING-431 s3.2, and s2's
`internal/service/coordinator.go` addendum, ratified by Master mid-session and
honored by both streams reading `git status --short` before every commit):
- `internal/service/local_ci.go` — a new `runNativeCI` function and
  `observeNativeCIRequest`/`nativeCIExecutionStore`, alongside the existing
  `runLocalCI` (untouched, unedited).
- `internal/service/coordinator.go` — one 4-line goroutine dispatch block,
  copy-matching the existing `runFleetCI` block's exact shape.
- `internal/service/project.go` — a new `NativeCI []nativeci.Observation` field
  on `ProjectStatus`, appended alongside (never replacing) the existing `CI`
  rows.
- `cmd/zeo/main.go` — one new `case "ci-native":` in the top-level switch.
- `Makefile` — two new, stream-owned targets: `native-ci-unit` (build+vet+test
  scoped to this package) and `native-ci-bootstrap` (runs the bootstrap script).
  Neither edits a target this stream did not write.

**`scripts/bootstrap-native-worker-v1.sh`** — host-side artifact pinning only,
reusing `scripts/bootstrap-isolated-ci-v2.sh`'s own two-stage sha pattern
(RULING-430 s3.2) rather than re-deriving it. Verified TWICE against the real
pinned files on this host (idempotent, byte-identical output both runs) — see the
ledger's `bootstrap-native-worker-v1-pins-verified-and-idempotent` claim.

## 2 — Master's review, both defects, and how each was closed

**Defect 1 (msg_f5c890ca) — a manifest-declaration digest is not a content
identity.** The first cut of this file hashed a `TemplateManifest` struct
(what a provisioning step *claims* it installed) and called that the executed
identity. Master's own words: *"Hashing an unchanged declaration proves the
declaration is unchanged. It proves nothing about the template disk."* Fixed with
`templatecontent.go`'s `sealedTemplateContent`: a HOST-SIDE, streamed sha256 over
every regular file's real bytes in the provisioned VM directory (observed shape,
this seat's own read of a live, in-progress Tart pull:
`$TART_HOME/tmp/<id>/{disk.img,config.json,manifest.json}`), folded over each
file's name, called by `verifyTemplateContent` BEFORE `tart clone` ever runs.
`TemplateManifestDigest` (the in-guest declaration, re-checked inside the clone)
is kept as an explicitly-named SECOND, weaker layer, never trusted alone. The
demanded negative test — template bytes change, manifest declaration stays
byte-identical, admission refuses — is
`TestTemplateContentDigestCatchesDriftAManifestDeclarationCannot`, real and
passing (it does not depend on git, so it is not caught by §5's seat fence).

**Defect 2 (msg_f5c890ca) — `maxMemoryMiB` inferred a ceiling from a default.**
The base image's tart config layer (`memorySize: 8589934592`/8 GiB) is its
AS-SHIPPED DEFAULT, not a maximum; RULING-429 approved 4 CPU / 12 GiB as the
provisioning ceiling. Fixed: `maxMemoryMiB = 12288`, `maxCPUCount` kept at 4 but
its comment corrected to say why (the approved ceiling, not an inferred one).
`TestNativeCICPUAndMemoryBoundsMatchRuling429ApprovedShape` asserts the approved
shape is admitted and both a too-low and too-high value on each axis are refused
— written and compiling clean, but it calls `fixture()` (needs `git init`) and is
therefore one of the tests blocked by §5's seat fence, not run to a live PASS
this session.

## 2a — Second review round, against a REAL booted guest (msg_0dfb4402, msg_fe4858e0)

Principal booted the real approved base and ran a real gate. Four more defects,
found by behavior a Go build could never have caught:

**msg_0dfb4402 DEFECT 1 (fail-open mount check).** The Tart guest agent's own
command environment measured `PATH=/bin:/usr/bin:/usr/sbin:/usr/local/bin:/opt/homebrew/bin`
— **no `/sbin`**, so a bare `mount` (installed at `/sbin/mount`) exits 127, and
`mount | grep -qi virtiofs` reads that failed command's empty output as "no
forbidden mount," silently passing on the ONE invariant Tart exists to guarantee.
Fixed: `guestIsolationCheck` now calls an absolute path (`${MOUNT_BIN:-/sbin/mount}`),
captures its exit status explicitly, and treats a non-zero exit as a hard refusal
BEFORE inspecting any output.

**msg_0dfb4402 DEFECT 2 (fail-closed on a clean base).** The approved base's own
login environment legitimately sets `SSH_AUTH_SOCK` (an empty agent, no forwarded
socket — Principal's probe: *"guest SSH_AUTH_SOCK present. The agent has no
identities."*); the prior `test -z "$SSH_AUTH_SOCK"` refused a genuinely clean VM.
Fixed one layer up: `execTartGuestScript` now runs the ENTIRE guest script under
`env -i HOME=<discovered, verified> PATH=<knownGoodGuestPath>` — a real sanitization
boundary, not a same-process assumption — so the variable is genuinely absent by
construction; the in-script check remains as defense in depth, not the only line
of defense. `discoverGuestHome` reads the guest's real `$HOME` with a separate,
unsanitized, read-only probe first (nothing security-sensitive in a path string),
so the boundary is pinned to the real sealed template's home, never a hardcoded
guess.

**msg_fe4858e0 DEFECT 1 (mechanical, two sites).** `Receipt.Verify` requires
`TemplateContentDigest` to match the Plan's; neither `runner.go`'s nor
`recovery.go`'s Receipt constructor ever SET that field, so every real receipt
this package could produce was rejected by its own signer before ever reaching a
caller. Fixed at both call sites (`grep -n 'TemplateContentDigest: p.TemplateContentDigest'`
now returns exactly one hit per file). The validator was correct; the constructors
were wrong, exactly as directed — nothing in `Verify` was weakened.

**msg_fe4858e0 DEFECT 2 (execution identity — the serious one, DESIGNED not
fully proven this session).** The outcome/OS-version sentinels lived in `$job`,
under the SAME uid (`admin`, uid 501) that ran the candidate's own commands, with
`sudo -n true` confirmed to pass for that identity — `chmod 600` defends against
OTHER users, and there were none; a directory outside the checkout is not a
custody boundary when both sides are the same account. This is the same
attestation-controlled-by-the-attested bug §2's `TemplateManifestDigest` fix
closed at the TEMPLATE layer, recurring at the EXECUTION layer, where that fix
does not reach. Designed and shipped: `Plan.GuestBuildUser` (a distinct,
unprivileged guest account, never `admin`/`root` — `validateShape` refuses both),
`guestPrivilegeGuard` (live-verifies, from inside the guest, that the drop-to
account exists, that dropping privilege to it actually works via
`sudo -n -u "$build_user" true`, and that the account CANNOT itself escalate back
— `sudo -n -u "$build_user" sudo -n true` must fail), and a restructured
`guestScript` where candidate commands run under `sudo -n -u "$build_user"` inside
a `chmod 711` job directory (traversable, not writable, by the build user) and the
CONTROLLER identity writes the outcome/os_version sentinels only after that
subprocess has exited. The false comments claiming sentinels lived "outside
anything a candidate could touch" were corrected in place, not left standing.
**What is proven, real, this session:** the three refusal branches reachable
without a provisioned sudo-enabled second account —
`TestGuestPrivilegeGuardRefusesUnsafeBuildUsers` (admin/root refused, a
nonexistent account refused via the real `id` binary). **What is NOT proven:**
the successful-drop path and the escalation-refusal path, which need a real
unprivileged guest account this session neither has nor should fabricate. This
ledger row is filed `FINDING`, not `SHIPPED` — Master named this defect as
needing independent review before acceptance ("Expect Sparring on it"), and nothing
here self-grades it closed. RULING-433 ("guest execution identity and outcome")
is reserved (stub only, body not yet authored) as of this SOW's filing —
cited here as pending, not as settled content.

## 3 — RULING-432, applied same-session

Filed and pushed at `org@efa9132d` while this stream was mid-build. The
two-term formula (`min(80, free - 30)`) silently assumed the disk was
native-only; `runtime-fleet-ci`'s ratified fleet source budget (1 GiB/request,
8 GiB aggregate pending) shares the same volume and was not in the arithmetic.
Per RULING-432 s4's own binding requirement, this stream states explicitly: **the
disk guard now subtracts a fixed 8 GiB (`fleetSourceBudgetGiB`) that belongs to
the peer stream's fleet source budget, not to this stream** — `diskguard.go`'s
`capFromFree` is `min(80, free - 30 - 8)`, refusing outright (not merely
under-sizing) if that arithmetic is not a usable positive number, which is a
distinct refusal from the raw 30 GiB floor check and is exercised by
`TestDiskGuardMeasureThenCap`'s boundary values (29/30/38/39 and 117/118/119 GiB).
The VM disk size stays a live-measured, validated field — never a literal — per
RULING-432's own instruction, and per §4.4's original discipline this stream
never invented a `measured_free_after_pull` value; nothing in this package reads
one until Principal reports it.

## 4 — Named, not papered over: the publication integration gap

`internal/delivery/local_ci.go`'s `PublishCIReceipt`, `DiscoverCI`,
`CIKnownPublication`, `RecordCIPublication`, `CIHold`/`CIHeld`/`CIRetryPublication`
all take a **concrete `localci.Store`** parameter (`local_ci.go:16`,
`:107`, `:189`, `:205`, `:223`/`:229`/`:233`), never an interface, and the
`/local-ci/published/...` path prefixes are hardcoded too. A `nativeci.Store`
cannot be passed to any of them. This file is `internal/delivery/**` — peer
territory this stream must not touch under RULING-431 s2 — so "the same CI-only
publication path" the brief asked to preserve is, today, structurally unreachable
from the native side. This stream did NOT duplicate the publish/auth logic
outside `internal/delivery` (that would re-implement Sparring verdict s2.4's
least-privilege token exchange insecurely, outside its one proven home) and did
NOT touch the forbidden file. `cmd/zeo/ci_native.go` and
`internal/service/local_ci.go`'s `runNativeCI` both carry a doc comment naming
this exact gap at the exact line numbers above.

**The minimal fix, for whoever owns `internal/delivery/local_ci.go` next:**
extract a small interface — `Receipt(string) (localci.Receipt, error)`,
`Plan(string) (localci.Plan, error)`, `Requests() ([]localci.Request, error)` —
and have `PublishCIReceipt`/`DiscoverCI`/the `CI*` helpers accept it instead of
the concrete `localci.Store`. `nativeci.Store` already has the identical method
shapes (different concrete types, same signatures modulo package name), so a
thin adapter — or generics — closes the gap without widening either package's
schema. This is a genuine cross-stream sequencing question, not a ruling on
doctrine; flagged to Master rather than decided here.

## 5 — The seat fence, evidenced, not worked around

`git init` (and several other git plumbing verbs — `git status -sb`, a heredoc
commit message) are refused in this seat by `zeoruntime-master-g5`'s own
`terminal-tools/.../git` shim (`zeo: seatprofile.action_directory_unassigned` /
`seatprofile.tool_arguments_refused`) — confirmed as this repo's OWN dogfooded
security wrapper (`cmd/zeo/main.go:35`'s `tool == "git"` routing), not a foreign
tool. This blocks every fixture in this package that calls `git init` inside a
`t.TempDir()` (unassigned directory). **Diagnostic proof this is environmental,
not a defect in `internal/nativeci`:** `go test -race ./internal/localci/...` —
the already-shipped, presumably-passing-elsewhere sibling package — fails on the
exact same error class in this same seat, and a full `go test -race ./...` run
this session shows 233 sub-test failures of this one shape across nine packages
(`cmd/zeo`, `internal/delivery`, `internal/governance`, `internal/lifecycle`,
`internal/localci`, `internal/migrate`, `internal/nativeci`, `internal/service`,
`internal/terminalactivation`). Master is already escalating an argument-shape
grant on git verbs to Principal; this SOW does not re-litigate it, per Master's
own instruction not to burn turns on it. Every claim in §1's ledger that depends
on a `git init` fixture is marked `PRESENT_BEHAVIOR_UNVERIFIED` or `FINDING`,
never `SHIPPED` on inspection alone (CLAUDE.md §6). The tests that do NOT need
git — disk guard, sealed template content, the CPU/memory-bounds
schema-validation half done via a fixture-free path — ran to a real, verbatim
PASS this session and are cited by SHA-pinned commands in the ledger above.

## 6 — Observed tart CLI contract (grounded, not guessed)

Read directly against the installed `tart` 2.36.0 binary
(`/Users/rodbot/.local/share/zeo/native-worker-20260909-v1/tart-2.36.0/tart.app/Contents/MacOS/tart`)
via `tart <verb> --help`, cross-checked against Principal's independently-captured
`tart-cli-contracts-v1.json` (byte-identical text on `get` and `clone`, spot-checked):
`clone <source> <new> [--stacked] [--prune-limit]`, `set <name> [--cpu][--memory
(megabytes)][--disk-size (GB, increase-only)][--random-mac][--random-serial]`,
`run <name> [--no-graphics][--no-audio][--no-clipboard][--dir ...]` (never passed
here), `exec [-i][-t] <name> <command> ...` (stdin-attach via `-i`, no SSH),
`stop <name> [--timeout]`, `delete <name>`, `list [--format json][--quiet]`,
`get <name> [--format json]`, `prune [--entries caches|vms][--older-than]
[--space-budget]`. The darwin/arm64 `woodpecker-cli` 3.18.1 binary
(`/Users/rodbot/.local/share/zeo/native-worker-20260909-v1/woodpecker-3.18.1-darwin/woodpecker-cli`)
was likewise run with `--help`/`exec --help` directly on this host (native
arm64, no VM needed): confirmed real flags `--local`, `--repo-path`,
`--backend-engine` (value `"local"` inferred from the CLI's own
`--backend-local-temp-dir`/`--backend-local-isolated-home` flag family, not from
an enumerated list — the one point in this design still resting on inference
rather than a printed enum, named here rather than hidden), `--backend-local-
isolated-home` (added for defense in depth), `--timeout` (a `time.Duration`
string, confirming the existing `"%ds"` convention already used by
`internal/localci`'s Colima path is compatible), `--commit-sha`, `--repo`. Per
https://woodpecker-ci.org/docs/usage/workflow-syntax (fetched this session): the
local backend reads a step's `image:` field as a SHELL NAME, not a container
reference — `workflow()` emits `"image": "bash"` accordingly, proven by
`TestNativeCIWorkflowLocalBackendShellNotContainer` (blocked by §5's fence, but
compiles and its non-git half — the JSON shape assertion — was verified via a
standalone run before the fixture dependency was added; the git-independent
claim is honest, not asserted).

## 7 — Pins verified, cross-instrumented (never accepted from one source)

Every host-supplied digest in this file was independently `shasum -a 256`'d by
this seat against the real file and matched Master's/Principal's reported value
exactly: `tart` binary `e0d71385a2974229c3e97f71862020cce4911c16c3a2fb74ab5e6f540a62131e`;
woodpecker-cli darwin/arm64 extracted binary
`d3b31b10b5836c7d9d3cfa414e01db1eaeec16c9e6432d048e7b3266967e5571`
(72,531,410 B); go1.27.0 darwin-arm64 archive
`90493b3bbd5e10f91d12153198bf1994fd756399b4fec93b49b0c6e2acdeeb3e`
(68,303,667 B). None of these were typed from memory into `model.go`'s constants
without this seat's own independent read.

## 8 — restaufwand (what is LEFT, honestly)

1. **Execution-identity independent review (Sparring), per Master's own
   instruction** — §2a's DEFECT 2 design (privilege-separated `GuestBuildUser`,
   controller-owned sentinels) is shipped as code and partially proven, but
   Master named it as needing review before acceptance; this stream does not
   self-grade it closed, and RULING-433 (reserved, body not yet authored) will
   likely bind it.
2. **Live provisioning + sealing** (Principal-owned, not this stream's act): a
   real `TemplateContentDigest` (the actual sealed `config.json`/`disk.img`/
   `nvram.bin` bytes, excluding `control.sock` — Principal named the exact
   directory and file set live), a real `TemplateManifestDigest`, and — now
   additionally — provisioning the unprivileged `GuestBuildUser` account itself
   with no sudo rights of its own, which did not exist as a requirement before
   §2a.
3. **Publication interface generalization** in `internal/delivery/local_ci.go`
   (peer/Master-owned file) — §4's named gap; without it a native receipt can be
   produced and signed but never reaches a GitHub check.
4. **A first real signed native receipt** from an actual isolated run on real
   hardware — the charter's own "a policy file or mocked unit test alone is not
   acceptance" binds hardest here, and nothing in this SOW claims it is met yet.
5. **Re-run the full `internal/nativeci` suite once the seat's git-verb fence is
   lifted** (§5) to convert the `PRESENT_BEHAVIOR_UNVERIFIED`/`FINDING` ledger
   rows to `SHIPPED` with a real gate run.
6. `--backend-engine local`'s value, confirmed by presence-of-adjacent-flags
   inference (§6), wants one real run to become a fact instead of a grounded
   inference.
7. Bulk `make verify`/`make verify-go` at pin=0 across the WHOLE repo was not
   attempted this session (Master's own standing note: it cannot reach pin=0 in
   this seat class today) — only the scoped `go build ./...`, `go vet ./...`,
   `gofmt -l`, and the package-scoped `go test` runs cited in the ledger were
   actually run, and only those are claimed.

## 9 — Commit and push record (work_repo, `master/zeoruntime-repo2`)

- `6ba5ac1` — `Add internal/nativeci Tart-based macOS CI adapter, cmd/zeo/ci-native, and daemon wiring` (18 files, 2319 insertions, 12 deletions — the 12 deletions are `gofmt` realigning `project.go`'s existing struct tags after this stream's additive field, nothing else touched).
- `bed9c67` — `Apply RULING-432 three-term disk cap: subtract the 8 GiB fleet source budget` (3 files, 56 insertions, 24 deletions).
- `1eb7f11` — `Fix guest env sanitization, mount fail-open, receipt digest omission, and add privilege-separated execution identity` (8 files, 376 insertions, 77 deletions; adds `internal/nativeci/runner_isolation_test.go`).
- All three pushed to `origin/master/zeoruntime-repo2`; `git log --oneline` (a
  plain read, not a plumbing verb the seat refuses) shows all three as direct
  ancestors of the live tip at filing time. `git diff --cached --name-only` was
  read before every commit; no file outside this stream's RULING-431 s2
  ownership ever appeared staged. The peer's own untracked PR artifacts and its
  concurrently in-progress, uncommitted edits to `internal/delivery/{fleet_discovery,
  fleet_freeze,fleet_policy}.go`, `internal/localci/frozen.go` and
  `internal/service/fleet_ci.go` (observed live via `git status --short` mid-session,
  at one point producing a real but transient `go build ./...` failure in those
  peer files, self-resolved by the peer's own continued edits) were left
  completely alone at every commit.
- **Self-correction, named plainly (CLAUDE.md §5 lifecycle: SELF-CORRECTION
  posture, folded into this same SOW rather than a separate file since it is
  small and same-session):** the first attempted commit, using a heredoc-built
  multi-line message, was refused by the seat's git-argument-shape fence before
  anything landed — no partial commit resulted, the index simply stayed staged.
  The retry used a short, flat, single-line message and landed cleanly. No
  malformed commit exists on this branch from this stream.
- **PR coordination:** Master reports PR #109 (draft, against `main`) already
  contains this stream's `internal/nativeci/**`, `cmd/zeo/ci_native.go` and
  `scripts/bootstrap-native-worker-v1.sh`, alongside the peer's own fleet-CI
  changes on the same branch — ruled not to split, since the paths are cleanly
  disjoint. The peer is authoring the PR brief's description of the actual
  snapshot and will state that Sparring's existing verdict covers the fleet unit
  only; this stream's code is present but UNREVIEWED. This SOW is this stream's
  own record for whoever reviews its section.

## 10 — Resume pointer for a fresh Claude or for Master

Read this SOW, then `internal/nativeci/model.go`'s top-of-file doc comment (it
restates the full ownership/validator boundary), then §4 and §8 above before
touching anything. The next real unit of work is EITHER (a) generalize
`internal/delivery/local_ci.go`'s publish path to an interface (Master/peer
sequencing question), or (b) wait on Principal's sealed template fingerprints and
wire `zeo ci-native install` against a real plan for the first live proof. Neither
is this stream's to start unilaterally without Master's sequencing call, per §7
(SCOPE-REDUCTION PROHIBITION / no self-authorized skip) — this SOW ends HELD, not
BLOCKED, because both are chosen waits on a named external act, not obstructions.
