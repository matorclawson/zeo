**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

# Go runtime operations and cutover preparation

This is the current operations guide for the Go-only candidate, read against
source `90448f7dcfba62390b5887baaf99eea2ff29af9f`. It supersedes the installation
and cutover instructions in v1/v2 and retains the operational corrections in
[v3–v6](operator-runtime-operations-v6.md). Doctrine: CLAUDE.md Rev 18.
The guide is active; release, archive transfer and deployment are not certified
by its publication. The retirement worktree is a simulation until its separate
archive and acceptance gates close.

## Install and address the runtime

Use an independently qualified Go bundle and its exact source revision and
digests. Runtime, governance, relay, hooks and MCP use the same `zeo` binary;
`sow-lint` is its installed alias. The Swift app remains a separately qualified
native product. Follow [Getting started](getting-started.md) for bundle layout
and [Releasing](releasing.md) for provenance, signing and receiving-machine checks.

After approved installation, inspect the selected runtime:

```sh
zeo --version --json
zeo --help
```

The pinning wrapper is `ops/bridge-watch-supervisor/pin-zeo-executables-v5.sh`.
Its Go `install-binary` contract takes `--root`, `--artifact`, `--sha256`,
`--revision`, `--version` and, on Darwin, the reviewed `--team-id`. It defaults
to preview; installation and activation are distinct explicit effects. Supply
`ZEO_BOOTSTRAP_BIN` as the absolute qualified bootstrap executable. No checkout,
language environment or alternate relay entrypoint belongs in the installation.

Managed consoles retain their admitted binary generation and source identity.
Inspect project status through the installed runtime:

```sh
zeo project status --runtime-root "$ZEO_OPERATING_ROOT" --id "$ZEO_PROJECT_ID"
```

Closing a console detaches it. Retirement, shutdown, rotation and changing its
binary generation are separate authorized operations. Keep pinned executables
while their consoles remain alive. A degraded observation does not authorize
another seat launch. A relay heartbeat is a verified process observation, not
proof that a model read or acknowledged a message. Keep the real registered
instance, managed relay root and corpus root distinct.

## Provision qualified workers

Candidate builds and behavioral tests run only in the approved isolated venue.
The host can inspect source; a host build is not a substitute for guest admission.

`scripts/bootstrap-isolated-ci-v4.sh` forwards to the Go bootstrap helper. Its
preview requires an explicit private root, qualified Colima binary/digest,
Docker path, measured tools manifest/digest and guest helper/digest/revision:

```sh
sh scripts/bootstrap-isolated-ci-v4.sh "$ZEO_CI_ROOT" \
  --colima "$ZEO_COLIMA" --colima-sha256 "$ZEO_COLIMA_SHA256" \
  --docker "$ZEO_DOCKER" \
  --tools-manifest "$ZEO_TOOLS_MANIFEST" \
  --tools-manifest-sha256 "$ZEO_TOOLS_MANIFEST_SHA256" \
  --guest-helper "$ZEO_CI_GUEST" \
  --guest-helper-sha256 "$ZEO_CI_GUEST_SHA256" \
  --guest-helper-revision "$ZEO_CI_GUEST_REVISION"
```

The existing qualified `ZEO_BOOTSTRAP_BIN` must be supplied in the environment.
The command above has no apply flag. Follow
[the image qualification record](migration/go-only-ci-image-qualification-20260911-v1.md)
for its outstanding admission boundary; a newly built helper is not automatically
approved to provision its own validation venue.

`scripts/bootstrap-native-worker-v3.sh` accepts the root, approved Tart input,
Woodpecker input and Go archive. It produces a native preparation plan; that
plan does not create, seal, start or qualify a macOS VM. Linux test results do
not establish native launchd, Accessibility, signing or app behavior.

## Review a Go-only bridge service

Use [the v6 plist template](../ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v6.plist).
It is marked `CANDIDATE, NOT INSTALLED`, which the Go installer refuses. Create
a separately named installation artifact, substitute every reviewed absolute
path and the already registered sender identity, obtain its review and digest,
and remove the candidate marker only in that cleared artifact. The template
itself stays unqualified; no command here installs it.

`ProgramArguments.0` and `--zeo-bin` must name the same exact pinned Go binary.
The other required inputs are `--store-root`, `--targets-file`, `--relay-root`,
`--relay-sender-instance-id` and `--claude-binary`; the template also explicitly
binds `--managed-relay-root`. The target file supplies the reviewed terminal
binding; the current relay owns effect-time write authority. Neither a plist
nor a service label registers a new deciding seat. Preserve the existing sender
admission and the provider binary's independent pinning requirements.

Before installation, provision the intended private state/log directories and
review all configured identities and permitted effects. The current wrapper is
`ops/bridge-watch-supervisor/bridgewatch-install-v3.sh`. Its preview is:

```sh
sh ops/bridge-watch-supervisor/bridgewatch-install-v3.sh \
  --home "$ZEO_SERVICE_HOME" --uid "$ZEO_SERVICE_UID" \
  --label org.zeroemployee.zeo.bridgewatch --plist "$ZEO_REVIEWED_PLIST" \
  --expect-source-sha256 "$ZEO_PLIST_SHA256" \
  --binary-sha256 "$ZEO_BINARY_SHA256"
```

Preview reads the reviewed plist, binary and current launchd state. A successful
preview does not establish readiness or permit installation. The installer
refuses an existing service or destination; it does not replace a running
service as a side effect. Registration/executable readback, sole-writer state,
queue preservation and native receiving-host behavior require separate proof.

## Prepare CI publisher changes without changing protections

The current standalone helper is `zeo-cutover ci`. Preparation reads GitHub and
writes its immutable local plan; it does not mutate repository rules. Supply
the exact repository, ruleset, qualified head and required publisher mapping:

```sh
zeo-cutover ci prepare --directory "$ZEO_CI_CUTOVER" \
  --repository "$ZEO_REPOSITORY" --ruleset "$ZEO_RULESET_ID" \
  --proof-head "$ZEO_VERIFIED_HEAD" \
  --check "$ZEO_REQUIRED_CHECK=$ZEO_PUBLISHER_APP_ID"
```

Repeat `--check` for every required publisher in the reviewed mapping. Preserve
unrelated rules, review counts, strictness, bypass actors and hosted publication
while the plan is under review. Authentication failures require credential
repair, not a retry loop or a different unreviewed account.

After independent plan review, `ci approve` can write a signed local approval
using the existing operator key; it performs no GitHub mutation:

```sh
zeo-cutover ci approve --directory "$ZEO_CI_CUTOVER" \
  --operator-authority "$ZEO_AUTHORITY_REFERENCE" \
  --operator-private-key "$ZEO_OPERATOR_PRIVATE_KEY_FILE" \
  --approval-output "$ZEO_CI_APPROVAL_FILE" \
  --approval-expires "$ZEO_APPROVAL_EXPIRY_RFC3339" \
  --allow-action apply --allow-action rollback
```

An approval binds the exact local plan, directory, repository, ruleset, source,
actions and validity window. It neither enrolls a trust key nor proves the
provider's mutation operation is atomic. **CI apply and rollback remain HELD
pending qualified provider-side conditional mutation.** Do not invoke those
verbs or disable hosted publication based on a local comparison and approval
alone. Preparation and approval evidence may be reviewed while that boundary is
unavailable.

## Daemon recovery, app checks and historical evidence

Use the standalone Go cutover helper and its signed plan/action contract for a
qualified daemon transition. Inspect its journal with `zeo-cutover daemon status`
and the explicit cutover directory. Recovery must use the current event digest,
the permitted action and separately signed operator approval. It never relies
on either relay to recover. The
[cutover reviews](migration/go-only-cutover-review-20260911-rev3.md) identify
remaining interruption/custody checks; this guide grants no live rollout.

The app's current entrypoints are `make verify-operator-window`,
`app/ZEOPlayground/test-operator-console-v2.sh`,
`app/ZEOPlayground/test-playground-v7.sh` and
`app/ZEOPlayground/package-release-v2.sh`. They use Go support and Swift native
components. Run native behavior only in the approved venue. An unlocked GUI,
Accessibility/Screen Recording permission and actual screenshots remain required
where the test depends on them; earlier window reports are historical results,
not proof that these replacements passed.

The [retirement plan](migration/go-only-retirement-plan-20260911-v1.md) preserves
the exact proposed path/blob manifest. Its simulation does not prove the remote
archive exists or is read-only. Retain neutral golden data, historical protocol
keys and dated evidence; archive executable predecessors only after byte custody
and replacement qualification are verified.
