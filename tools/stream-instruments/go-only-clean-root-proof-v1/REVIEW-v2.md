**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# Bounded clean-root guest transport revision

This replaces only the transport procedure in REVIEW-v1.md. The original script,
Go sources and source archive remain unchanged. Use
`clean-root-daemon-guest-v2.sh`, SHA-256
`bd950cb40f9f557716c1dfbe680b32e634b80c0913d9952fbd901da9fc67df4e`.
The six arguments and prepare/run/readback phases are unchanged. The Principal
must admit the exact revised script and its finite container stop authority before
guest execution. No guest execution or host candidate execution occurred here.
Shell syntax and static diff checks passed; behavior remains UNPROVEN.

The first G05 observation uses separately admitted product source
`fb92ed06b3a97c4c62053cb646e14a6251652ad9` and its exact full-gate receipt. The
private Go archive remains
`d692bcec4e7ab43284df77b6673f32d35e995ff65df9dfff1fb863bc38d2b712`.
Build/test this module only through the admitted isolated worker and independently
read back both binary digests as described in REVIEW-v1.md. This transport change
does not requalify the instrument or a product release.

## Execution bound and exact cleanup

Docker start is detached. Trusted guest `/proc/uptime` measures a 180-second
deadline beginning before start. Each Docker command has an independent 20-second
GNU timeout with a further five seconds before forced client termination; image
build receives 120 seconds instead. These are client deadlines, not a claim that
the container always stops within exactly 180 seconds. Poll latency, fresh custody
reads and cleanup calls add bounded overhead while the provider remains responsive.
No candidate code supplies the clock, target, timeout or Docker arguments.

A deadline, failed start or failed state poll makes the observation fail. Cleanup
first rereads the entire container identity/configuration tuple and the recorded
StartedAt incarnation. Only the exact full container ID is passed to `stop --time
5`. If still positively observed running, the full tuple and incarnation are read
again before `kill --signal KILL`. A successful stopped read is required afterward.
No container name, host PID, broad selector, volume, image or other container is
stopped or removed. Automatic restart is forbidden. The success path also checks
that StartedAt has not changed.

If fresh observations fail or disagree, the script refuses further mutation.
Bounded inspect/log attempts and a QUALIFICATION_FAILED record identify the exact
container for Principal reconciliation; cleanup remains unverified. Docker being
unreachable cannot authorize a blind kill and cannot establish absence. No timeout
or failed-start path becomes PASS even if cleanup subsequently succeeds. A start
failure before an observable incarnation similarly requires read-only reconciliation.
This does not promise survival against privileged guest interference or an
uninterruptible kernel/provider failure.

## Configuration and mount custody

Before starting, and before timeout mutation, successful Docker observations must
match the stored full ID, source-labelled name, image ID, UID/GID, hostname,
network-none mode, read-only root, dropped capabilities, no added capabilities,
unprivileged mode, private PID namespace, no restart policy and the exact
64-process/512-MiB/one-CPU limits. Entrypoint is `/proof`; Cmd contains the exact
four source/artifact digest arguments. Environment contains exactly HOME, PATH,
TMPDIR, LC_ALL and TZ with the declared values. SecurityOpt must contain exactly
one recognized spelling of no-new-privileges.

HostConfig.Tmpfs must contain exactly `/work` and `/tmp`, with the declared
read-write, nosuid, nodev, noexec, size, UID/GID and mode options. Binds,
VolumesFrom, devices, device requests, port bindings and links must all be empty.
Docker versions may expose `--tmpfs` only in HostConfig or also in Mounts. A
successful Mounts observation is accepted only when empty, or when it contains
exactly two writable anonymous tmpfs entries with empty Source and the distinct
destinations `/work` and `/tmp`. HostConfig options are required in either case.
An inspect error is never treated as an empty mount list. Any actual provider
normalization that differs from these expectations must be recorded and reviewed
before a new revision, not silently permitted during execution.

All full inspection and log outputs remain available for readback. The script
retains the exact container, image, context and artifact files. The original
foreground daemon/RPC/persistence claims and exclusions remain: this is G05's
clean-root Linux foreground proof, not Linux service-manager qualification,
G20 independent receipt, final release acceptance or VM attestation.
