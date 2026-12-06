# Makefile entry points

Start with `make help`; `make help-all` lists every target from its `##`
description. `make help-check` rejects undocumented targets. The guide does
not load `.env`, enumerate private configuration or install anything.

## First checkout

1. Run `make hooks`. The checked-in guard blocks main/master updates and
   deletions and runs no builds or tests. Installation refuses a different
   existing hook rather than overwriting its owner's controls. It respects the
   active Git hooks path and never rewrites global or repository Git settings.
2. Run `make doctor`. Each prerequisite gets a PASS or FIX line; missing
   prerequisites make the doctor helper return exit 3 (Make reports a failed
   recipe). Environment variables are identified by name,
   never their contents. Doctor does not source `.env`, install packages, change
   SDK selection, start services, create state or write a report file.
3. On the currently admitted build venue, run `make setup`. It uses the tracked
   web lockfile with `npm ci --ignore-scripts --offline`; populate the reviewed
   dependency cache through the existing venue owner if it is unavailable.
   No new package version or browser installation is selected by this target.
4. Use `make build-web`, `make typecheck` and `make test-web` for the TypeScript
   application. `make verify` runs source checks, the Makefile-interface checks, CLI fixtures,
   private-install adapter tests, the legacy web suites and the TypeScript build
   and tests. On a Mac it then invokes `make verify-native`; on other hosts it
   prints explicit SKIP lines for native toolchain/build/tests. A portable
   success never establishes native qualification.

The web source pins Node 24.22.1 and npm 11.19.1. Browser tests use the admitted
Playwright 1.64.1 Chromium executable named by `ZEO_BROWSER_EXECUTABLE`.
`DOCTOR_PROFILE=web make doctor` checks web prerequisites without requiring
native tooling. The default `all` profile also checks retained native gate
prerequisites: Python, jq, Swift, Xcode 27.2 build 27B52 and macOS SDK 27.2.
`DEVELOPER_DIR` and `SDKROOT` are per-process selections; doctor never changes
them. `DOCTOR_PROFILE=native` checks that retained lane alone.

The web allowlist recognizes production-03 and production-04 as zeobuild.
It also retains the former ENG-UK venue. As of November 20, 2026, ENG-UK is offline for reinstallation: do not send it jobs, gates,
files or sessions until its return is announced. A source allowlist is not
current admission. Request a bounded Linux slot through the existing owner;
use only an exact head compatible with the selected venue.

Portable web builds and tests stay on admitted Linux hosts. The November 20
native Xcode exception (Architect msg-architect-arch-native-venue-macmini-20261120)
selects the Mac mini for the dedicated App macOS user once created. Architect
ans_4a80bbd350f7261f permits temporary native builds and tests as rodbot.
`make verify-native` selects the pinned Xcode per process. It checks the
toolchain, waits for every retained native suite, then starts the build in
a separate recursive make. Record the account used in each receipt. The current
fixture root is `/Volumes/ZeoWorkCS/seats/zeoapp/zeoapp-SOW-34-native-qualification`.
Use an owned TMPDIR under it. Keep Swift workers at two.

## Running and inspecting a staged web application

`make run` starts the already built Next frontend on 127.0.0.1:4173 and retains
its native TypeScript config-loader flag. `SERVICE_CONFIG=/absolute/private/file
make run-api` starts Fastify with the existing private configuration contract;
this is a pathname, not credentials on the command line. Both commands require
the admitted venue and do not provision a service account or production host.
The API port and build/runtime `ZEO_API_ORIGIN` stay at 127.0.0.1:4380. Node's
256 MiB old-space setting is not a total service memory measurement.

`DOCTOR_PROFILE=runtime SERVICE_CONFIG=/absolute/private/file make doctor`
checks the configuration file's presence/readability and bounded loopback TCP
reachability on 4380/4173 using `nc`. It never prints the path's contents or
sends authenticated requests. Reachability and file presence do not establish
configuration validity, private custody, real Connect authorization, task
restoration, ingress/TLS, memory compliance or installation acceptance. Those
remain the reviewed installer/operator receipt's responsibility. Source work
requires no external volume or remote service; runtime services are checked
only in the runtime profile, not mistaken for prerequisites to reading help.

## Release and cleanup

`make release` delegates to the existing artifact preparation interface. Its
inputs are `RELEASE_SOURCE`, `RELEASE_APP`, `RELEASE_INPUT`, `RELEASE_RECEIPT`
and `RELEASE_OUTPUT_PARENT`; see `scripts/release/prepare.sh`. It does not sign,
publish, install or approve a release. The task-preserving one-line installer
is separate unfinished work and is not represented by a fake install target.

`make clean` previews ignored files under the generated Next `.next` directory.
It deletes nothing: retained evidence and private state are not Makefile cleanup
inputs. Any actual cleanup follows the existing owner/operator procedure.

## Scope and qualification

This follows the Architect's November 20 Makefile direction and the
`dt-animationstudio` help/help-all/doctor pattern, adapted to App's pinned
runtime and retained gate. Portable and native coverage are reported separately. Native suites remain
required for native qualification with the pinned Mac toolchain. No additional host permission is granted. The hook is a local refusal layer, not server-side
branch protection, and a missing or bypassed hook does not grant merge rights.

## Portable ownership fixtures and native case conservation

The ownership handler fixtures freeze time seven days before the unchanged
preview expiry. Existing expiry tests override that clock past the cutoff;
CSRF, status, nonce and side-effect assertions are unchanged. The production
preview lease is not extended.

Five existing real native identity/peer cases move without body changes from
`test_operator_run_result.py` to `test_operator_run_result_native.py` and run
through `ownership-pilot-native-test` in `verify-native`. The test-only AST
ledger checks all 99 original method bodies in the affected modules, preserves
portable inheritance, and requires exactly the five named native assignments.
Changing a test later requires an explicitly reviewed ledger update. It is a
split-conservation check, not a substitute for running either lane.

The two genuine wrong-account controls require a real native fixture caller
outside UIDs 0/501/502. The temporary rodbot UID501 permission for native builds
does not satisfy that negative-control prerequisite. These cases remain required
and held until the real fixture account is available; no fake UID/account or
platform mock replaces them. The separate native venue/pin amendment is PR171;
its earlier native pass predates these added cases and is not their result.

## Attended Linux installation and uninstall

For a fresh Hetzner CAX11 with Ubuntu on ARM64, run from the exact reviewed,
root-owned checkout. Use the App artifact, runtime, controller and receipts
bound to the approved profile. The controller installs App's dedicated
systemd services and unprivileged service account. It uses its fixed config
and state paths and pinned local inputs. The fresh profile binds the dedicated
`zeoapp` service account, `/etc/zeoapp/runtime.json`, `/var/lib/zeoapp` and
loopback API and web ports 4380 and 4173. The host controller verifies
ownership before adopting any existing resource.

```sh
sudo make install-linux PROFILE="$APPROVED_INSTALL_PROFILE" PROFILE_SHA256="$APPROVED_INSTALL_PROFILE_SHA256"
sudo make uninstall-linux PROFILE="$APPROVED_UNINSTALL_PROFILE" PROFILE_SHA256="$APPROVED_UNINSTALL_PROFILE_SHA256"
```

Both commands refuse on other architectures. Each profile pins the observed
host short name, `mode=fresh`, the exact `app_source` and the
`controller_sha256` for `/usr/local/libexec/zeoapp/host-transaction.py`.
An install profile uses `zeoapp.install-linux/v1` with
`rollback_receipt_sha256`. An uninstall profile uses
`zeoapp.uninstall-linux/v1` with `ownership_receipt_sha256`. The uninstall
receipt identifies the exact installed service, unit and release that may
be removed. An install approval cannot be reused to uninstall.

The launcher verifies the bound profile and controller bytes and compares
the literal `BINDING` with the host, mode, source, operation and its
receipt. It passes a read-only `APP_INSTALL_APPROVAL` with the verified
profile, profile digest and operation to the controller's `--apply` or
`--uninstall` entry. The controller verifies original receipts and observed
state before any mutation.

An identical install on a verified installed instance and an uninstall of
the same verified removed instance return the retained operation outcome.
The controller holds if it finds drift, a conflicting operation or an
uncertain prior result. Uninstall stops and removes only the service and
release resources identified in the ownership receipt. It retains data and
configuration. The replacement controller, native package and clean-host
install/uninstall rehearsal are each required for an accepted installation.

The operator-designated production target for `app.zeo.ac` is
`zeoconnect-production-01`. Bind the production profile to that exact
short name after an approved read verifies the host identity and the
effective App route. Preserve the currently serving App and its state.
The rollback receipt identifies its observed route and release preimages.
Start the new App on separate state and an isolated origin, then verify
it before switching only the `app.zeo.ac` route.

Record the effective routes and reachability of the unrelated services on
the verified host before applying a change. Verify them again after the App
switch and any rollback. On rollback, restore the captured App route and
verify the previous public release before stopping only the new App
resources. Hold for reconciliation if the live configuration drifts. Retain
both App services' state.
