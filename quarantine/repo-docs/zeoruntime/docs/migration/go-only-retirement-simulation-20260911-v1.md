**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Disposable retirement simulation scope and verification handoff

Principal authorized a disposable cleanup proposal based on
`90448f7dcfba62390b5887baaf99eea2ff29af9f`. The worktree is
`go-only-retirement-simulation-20260911`, on branch
`stream/go-only-retirement-simulation-20260911`. Active integration and main are
outside this mutation scope. This record does not establish remote archival
custody, replacement acceptance or deployment authority.

The [retirement manifest](go-only-retirement-plan-20260911-v1.md) lists 262 exact
mode/blob/path rows. All 262 were compared to this simulation base before
editing or deleting a manifest path; they match. Proposed retirement includes
all 190 tracked source files with the retired extension, three disguised
programs, the old package's duplicated resources, packaging metadata and
dependent script/configuration chains. Golden JSON and historical wire keys
remain unchanged. The two old operational guides may be removed from this
simulation after publishing their current replacement.

## Additive changes separated from removal

The first commit contains only retained documentation/configuration changes:

- New [Go operations v7](../operator-runtime-operations-v7.md); v1–v6 already
  exist, so reusing v3 would overwrite history. It teaches current Go bootstrap,
  same-binary relay identity, reviewed bridge preparation and CI prepare/approve.
  CI apply/rollback remain held pending qualified provider conditional mutation.
- New [bridgewatch v6 template](../../ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v6.plist),
  inspected against the actual Go `bridge watch` and `bridge-install` contracts.
  It has every required argument, identical watcher/relay binary paths and no
  invented live sender. It deliberately retains the installer-refused candidate
  marker. Native installation/readiness is not asserted.
- README navigation and a mechanical v3 historical-link repair. v4–v6 remain
  byte-identical. The historical predecessor link names the original immutable
  Git source; it does not pretend an archive repository has been verified.
- Tutorial example converted to Go paths and test evidence, with explicit
  illustrative status instead of claiming the revised example ran previously.
- Python-specific ignore rules removed while retaining shared build/dist output
  rules. Untracked working directories are not deleted by this change.

The second commit removes only the exact 262 manifest paths, after checking
their current file bytes and Git modes again. Parent may integrate the additive
commit independently. The removal commit must remain a simulation until archive
custody and replacement acceptance are established. Neither commit is pushed by
the delegated worker.

## Checks performed and exact isolated gate plan

Source/mode/blob comparison, diff checks and line-count checks are static.
Apple's `plutil -lint` accepted the new plist as source syntax; no installation
or service command was executed. No candidate build or test ran on HOST.

Parent should admit the exact simulation commit to its approved isolated worker,
record clean checkout and all command exits, then run:

```sh
make verify RELEASE_BASE="$REVIEWED_PR_BASE"
```

`REVIEWED_PR_BASE` is the actual reviewed merge base, including the migration's
release fragment, not an invented empty baseline. At this source `make verify`
runs project topology, Go formatting/vet/race tests/portable crash gate, release
fragment, host-safety inspection and the tracked-tree no-Python gate. Capture
the full output; a passed test subset is not the umbrella gate. Do not rerun a
second full race pass after this gate without a new failure or source change.

Then use the same candidate's existing differential and actual-store survivor
proof configuration from parent qualification. Confirm its independent golden
JSON/provenance is still available after package/generator removal. Verify
installed CLI/MCP/hooks and executable pinning all resolve the Go artifact.
Root's separately owned public bridge help correction is not included here.

Inspect each produced bundle and nested app/release payload with the Go
retirement scanner in that venue. DMG/pkg closures need approved native
extraction; unsupported-container refusal must not become an implicit skip.
The new plist's admission case should assert that the unchanged template is
refused and that a separately reviewed concrete artifact passes the expected
identity/argument checks without installing it during a source gate.

Native screenshots, signed runtime/package receipt, actual launchd interruption
and receiving-machine behavior are distinct remaining qualifications. Source
syntax, a disposable deletion diff or successful simulated tests establish none
of the archive repository's existence, archived state or byte custody.
