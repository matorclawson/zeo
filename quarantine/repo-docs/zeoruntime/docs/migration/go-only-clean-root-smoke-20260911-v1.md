**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# Linux arm64 packaged clean-root smoke, revision 1

This is a concrete, unexecuted G05 qualification procedure for the Go-only runtime. It tests the packaged Linux arm64 commands in an empty root filesystem inside the existing approved credential-free worker. It does not qualify G20, an independently received public release, macOS installation, signing/notarization, app rendering, or daemon deployment.

The parent reports all four portable archives qualified at source `4298e2c1fe1cdb08cc720d7502d64f871145658d`, request `87a025b743b2f8449ca43391a7e2c584dc0f1e87b77f17e7bf909ed349abdc46`. This procedure adds a stricter filesystem-dependency check to that existing artifact evidence. It does not reuse that request as evidence that the clean-root experiment has run.

## Reviewed controller

The temporary controller is `/tmp/zeo-clean-root-smoke-v1.sh`, SHA-256 `896332c8d8857ba652ba3581e0c931c915a635b9119ed5bc473099db2afb6b5e`. Its 192 lines were source-reviewed and passed `bash -n` on 2026-09-11. No controller, candidate binary, daemon or interpreter was executed on the operator host. Preserve the exact controller bytes with the approved isolated plan and evidence; it is a migration instrument, not a product build dependency.

The controller requires a native Linux arm64 container, an existing container marker, and the worker's existing root user for filesystem preparation. It refuses a host or wrong-architecture environment. It requires preinstalled GNU chroot/coreutils, tar, Bash and jq; the parent confirmed jq is already present in the approved image. Missing prerequisites fail rather than install dependencies or request additional capabilities.

The actual chroot capability probe runs the packaged checksum helper with `chroot --userspec=65532:65532 --groups=65532`. An unavailable capability, unsupported user drop, non-static executable or missing loader causes refusal at that point. The controller never assumes CAP_SYS_CHROOT works merely because Docker commonly supplies it, and never adds capabilities to repair a failure.

## Filesystem and execution boundary

The controller verifies the externally supplied archive SHA-256, exact entry allowlist, absence of duplicate paths, and archive entry types before extraction. Only the relative `sow-lint -> zeo` symlink is accepted. It verifies the manifest source/version/platform, exact companion inventory, every executable and metadata digest, and recorded clean Go build settings. The archive is the existing workflow layout with commands at its root, rather than a source checkout.

Worker root creates the fresh chroot. It contains only:

- The eight packaged Go executables in `/usr/local/bin`, owned by root and mode 0755, plus the relative alias.
- Read-only manifest and build-metadata data in `/usr/share/zeo`.
- `/work`, `/work/home` and `/tmp`, writable only by uid/gid 65532, plus neutral receipt inputs created by the controller.

There is no source checkout, Go toolchain, shell, interpreter binary, dynamic loader, library tree, credential file, `/dev`, or `/proc` in that filesystem. The scaffold operation subsequently creates product documentation and configuration from embedded resources. It does not import the repository's source or an installed interpreter.

Each candidate command runs through the existing worker's absolute chroot executable after `env -i`, with an explicit harmless HOME, PATH, TMPDIR, locale and UTC timezone. The candidate's uid, primary gid and supplementary group are 65532. Only packaged binaries are on its PATH. Command input is an empty file or the explicit MCP request fixture, never ambient stdin. Every invocation has a 20-second timeout and a two-second forced-termination bound. Root performs setup; candidate product effects run unprivileged.

The outer approved container remains the isolation venue. Chroot alone is not presented as a substitute security sandbox or a network-isolation mechanism. The selected commands perform offline work and require no provider credentials or external services. No mount, procfs imitation, extra capability, service manager or live runtime is introduced.

## Required observations

| Probe | Required result |
| --- | --- |
| Actual chroot and uid-drop probe | Packaged release helper computes the reviewed `zeo` digest from inside the empty root. |
| All eight embedded identities | Packaged helper reads each Go executable and verifies manifest source, clean build identity and Linux arm64 platform. This validates companion identity, not every companion's operational behavior. |
| CLI identity and alias | `zeo --version --json` reports the supplied version and source; the `sow-lint` alias returns identical JSON; help is nonempty. |
| Embedded scaffold | `init --codex` creates a corpus, canonical doctrine and Codex configuration; repeated init reports no new files. Files have uid/gid 65532. |
| Actual stream scaffold | `scaffold smokeproject smokestream` creates a real SOW identified in its output; repeating it is idempotent. The corpus remains a non-Git directory. |
| Offline corpus and token cost | Board contains the new stream; kosten returns positive token/cost values with the embedded cl100k tokenizer, without network calibration. |
| Installation write refusal | Unprivileged init cannot create a directory under the root-owned installed binary path. A permission-denied error and unchanged path are required. |
| Execution receipt | A neutral valid receipt succeeds; version 2 is refused with a schema-version diagnostic. Timeout or crash is not counted as refusal. |
| MCP protocol and real handler | Initialize, ping, tools/list and `zeo_verify` of the new SOW succeed. An unsupported method returns the specified JSON-RPC error. A notification that names a mutation tool produces no response. Corpus content hashes stay unchanged across MCP processing. |
| Daemon prerequisite | `daemon run` refuses specifically because real `/proc/self/exe` is absent and creates no runtime state. This is a recorded remaining service gap, not a daemon deployment pass. |

Every command has its own stdout, stderr and exit-status evidence file. Hashes before and after MCP detect content mutation. Filesystem inventories record ownership, mode, file kind and link targets before and after the experiment. A final bounded-scope receipt is emitted only after all required offline assertions and the exact daemon prerequisite refusal have passed.

## Invocation in the approved worker

The controller takes five arguments: absolute archive path, independently recorded archive SHA-256, exact full source SHA, manifest version, and a fresh absolute output directory whose parent already exists. Use the artifact and identity from the same approved build; do not invent a digest or copy the following example version into another release.

```sh
/bin/bash /qualification/zeo-clean-root-smoke-v1.sh \
  /qualified-dist/zeo_0.13.0-migration_linux_arm64.tar.gz \
  "$QUALIFIED_ARCHIVE_SHA256" "$QUALIFIED_SOURCE_SHA" \
  0.13.0-migration /qualification-output/clean-root-v1
```

This invocation belongs only in the existing approved credential-free worker plan. It is not an instruction to run on the operator machine. If that plan builds the archive first, its manifest source and supplied digest must bind the exact clean candidate. The script never builds or installs a tool.

Before worker teardown, preserve the entire output `evidence` directory, the reviewed script, its digest, the archive digest, candidate identity, approved plan/request identity and the signed complete command log. Retain failed outputs too. A new run requires a fresh output directory; the controller refuses overwrite and does not delete prior evidence. The printed evidence path alone does not prove durable custody after a container is removed.

## Remaining qualification

Linux daemon startup calls `os.Executable` before `Coordinator.Run`; Linux obtains this identity through `/proc/self/exe`. An empty chroot cannot supply real process identity without procfs. The parent explicitly rejected a fake proc tree, extra capabilities or a proc mount for this experiment. A separate already-approved venue with real process inspection must qualify startup, service RPC, persistence and orderly shutdown. Until that evidence exists, the G05 service part remains open even if the offline clean-root receipt passes.

Git-backed delivery, worktree management and independently verified GitHub operations require their actual platform tools and identity sources. This experiment exercises the supported offline subset and does not substitute fabricated tools for those dependencies. macOS service installation, actual independently received release artifacts and application render/installer qualifications remain separate G20 obligations.

Status remains HELD until the parent runs the exact reviewed controller in the approved venue, inspects every result, preserves its evidence and files a dated successor record. Static review and syntax checking establish only that the procedure is ready to run.
