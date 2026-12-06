# Interim trusted development gates

Created: 2026-10-13. Workplan: Runtime SOW392/399. Source candidate, not deployed.

From a clean, pushed branch, submit a gate without choosing an execution host:

```sh
ZMAIL_INSTANCE=zeoapp zeo job run --sow zeoapp#224 -- make verify
zeo job run --sow zeo-rt#392 --seat zeo-rt --json -- go test -race ./...
```

Runtime's interim route uses the existing pinned ENG-UK-0006 SSH identity
`zeobuild` UID504. It preflights identity, verifies the current branch is pushed
to an existing configured GitHub remote, and transfers an immutable Git bundle to a
new scratch clone. The source worktree is not used for execution. An offline
route refuses; it never falls back to Mat or queues behind a host-exclusive lock.

Supported forms are `make verify`, `make check`, `make lint`, or `go test` with
relative packages and the listed race/short/verbose/count flags. Publication,
signing, deployment, mail and org-record hooks are outside this scope. This is
trusted development code under a shared-user convention: argv allowlisting does
not provide hostile-code isolation, per-episode AX authority or signed provider
results. Those remain Pomar/CC's separate provider slice2 and Council C1-C5.

Logs stream as job data and are retained under the job identity. JSON mode keeps
gate logs on stderr and returns one structured result on stdout. Actual gate
exit is read from a separate job control file, never parsed from job output;
transport failure without an original terminal record is UNKNOWN and never
automatically retried. Wall duration measures the client gate session;
CPU remains null with its explicit interim reason. This does not settle CPU cost.

Caller metadata and bounded local logs reside on internal account state. Scratch
clones and remote logs live in the existing ENG development work root. This
client introduces no role account, daemon, VM, credential copy or signing grant.
The current compiled CLI remains unchanged until exact source and receiving gates
and normal release/deployment complete. The broad pure planner is a separate
source increment; it does not supply this interim route with fictional capacity.

Local and remote retained logs are capped at 64 MiB per attempt while output
continues to stream. A transport timeout does not prove remote termination;
the original terminal file is queried once, otherwise custody is UNKNOWN.
No CPU coverage or descendant-reaping proof is inferred from SSH completion.

The corrective successor makes SSH/SCP ignore user config (-F none), selects
only the existing admitted /Users/rodbot/.ssh/id_ed25519 identity, and disables
agent use/forwarding. It does not copy the key or infer another host's key.
Commands receive a generated job-private HOME and XDG paths, which prevents
accidental dotfile lookup but does not deny filesystem reads under this shared
UID. result_integrity is same-uid-self-reported and seat_authority is an
unauthenticated provenance hint.

A CLI gate failure is exit1; usage2 and refusal/unknown3 stay distinct. JSON
keeps the actual command exit code. On a transport timeout, Runtime retrieves
only the original process control and verifies PID/PGID/UID/start time/exact
worker path before best-effort TERM (then revalidated KILL). Missing/mismatched
proof sends no signal. Cleanup never implies quiescence or authorizes replay;
result stays UNKNOWN, including escaped descendants or incomplete control.

Retention policy keeps completed evidence at least seven days and permits
retirement only after verified preservation plus owned quiescence. Unknown,
unfinished and unique unpreserved work stays held. Pilot preflight refuses new
jobs at 128 retained job directories, 8 GiB retained bytes, or less than 8 GiB
actual free space. This is a storage preflight, not an atomic capacity claim.
No automatic deletion runs under the shared UID; scoped archival/retirement
receiving remains a separate preservation gate.

Known limits: a descendant that calls `setsid()` or double-forks may leave the
recorded process group and survive its TERM/KILL. Group cleanup is best-effort;
a timeout stays UNKNOWN and does not prove descendant quiescence. Per-attempt
UID custody and containment belong to the separate provider slice2.

The CLI's fixed identity path currently supports only the admitted matormini
`rodbot` caller. Other callers receive an identity refusal; source qualification
does not enroll another host. Before other-host support, the caller identity
must become configurable through an independently adopted owner binding.
Do not discover, copy or forward another user's key to manufacture that route.

## Configured source remotes

The selector tries `fork`, then `origin`, then other configured remote names.
Candidate names must match `[A-Za-z0-9][A-Za-z0-9._-]{0,63}`; the candidate list
is capped at 128, including the preferred names. Invalid or excessive names
refuse before execution transport. This adds no caller-selected remote option
and does not rename or push a remote. Each candidate still needs an allowed
GitHub URL and the exact published branch HEAD; an alias does not waive those
checks or grant source-publication authority.

## Safe preparation refusal diagnostics

Preparation failure keeps the existing `REFUSED` result and
`job.remote-preparation-or-retention-budget` reason, with no source transfer or
gate start. A separate stderr line reports only fixed `stage` and `status`
labels. The same classification is retained as `preparation_stage` and
`preparation_status` in the structured result. Raw helper errors, paths and
values are never echoed or embedded in result JSON or the gate log.

On failure, the client retains up to 64 KiB of original stderr in
`preparation-stderr.bin` inside the existing private local job directory. The
file is created exclusively with mode 0600, including for an empty stderr
stream. Result metadata names this private artifact and its retained byte count;
`preparation_stderr_truncated` is true if further bytes were drained. Treat the
artifact as potentially sensitive: do not publish it or attach it to ordinary
logs. If artifact retention fails, the client refuses with
`job.preparation-diagnostic-retention-failed` and does not dispatch a gate.

A stage is identified only by one complete exact allowlisted `ZEO_PREP_V1`
failed-check marker and a reliable exit status of 1. Empty, mixed, oversized,
truncated or unrecognized output, or a missing reliable failed status, leaves
the stage `UNKNOWN`. Classification uses at most 256 transient bytes,
independently of the larger private capture. The markers identify the UID, base creation/link check,
retained count, retained-usage read, retained-byte check, free-space check or
job-directory creation check. A named failed check does not establish its
underlying cause or prove a quota was exceeded. Success remains quiet.

These source changes cannot reconstruct the original silent preparation
failure. They grant no retry, deletion, capacity reservation, alternative
identity/executor or native execution. All existing source guards, UID504,
retention limits and operating/qualification boundaries remain unchanged.
