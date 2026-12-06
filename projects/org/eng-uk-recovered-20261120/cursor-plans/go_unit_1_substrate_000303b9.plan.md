---
name: Go Unit 1 substrate
overview: "Full 11-unit architecture with a Unit 1-only implementation slice: Go 1.27 substrate, umbrella make verify, crash-safe persistence, length-prefixed Unix API, launchd on a real Mac, and a doctrine ruling that reopens the resident coordinator for the Go product line only."
todos:
  - id: go-module-layout
    content: Root go.mod (Go 1.27 toolchain), cmd/zeo, umbrella make verify / verify-python / verify-go, CI; Python zeo stays on PATH
    status: completed
  - id: doctrine-ruling
    content: Land Go-coordinator doctrine ruling and R1 reopen note in the first implementation commit
    status: completed
  - id: domain-contracts
    content: Unit 1 typed IDs + non-exhaustive prefix contract; execution SM; IntelligenceRuntime; JSON schemas with unknown-field round-trip
    status: completed
  - id: store-index
    content: Exclusive-create request/receipt, append-only events, projected state.json, quarantine originals, rebuildable SQLite
    status: completed
  - id: service-fence
    content: Length-prefixed Unix API, owner-only perms, peer UID, coordinator fence, process identity tokens, launchd commands
    status: completed
  - id: fakes-and-gate
    content: Fake provider (block/emit/complete/fail only); Linux crash matrix; make go-unit1-gate-macos; decision log; stop before Unit 2
    status: completed
isProject: false
---

# SOW-01 Go runtime: architecture plus Unit 1 slice (amended)

Approved in principle. Implement **Unit 1 only**. Do not scaffold Units 2–11.

## Current ground

`[zero-employee](https://github.com/zeroemployeeorg/zero-employee)` is Python 0.10.0 only. CI is Ubuntu + pytest. There is no Go tree.

Python doctrine still rejects a silent resident daemon in the **Python** product (`[docs/non-goals/R1-no-embedded-harness.md](docs/non-goals/R1-no-embedded-harness.md)`, RULING-351). Unit 1 **lands a product-repo ruling** that reopens a resident coordinator **only for the Go product line**: the daemon is the organizational supervisor, not an embedded model harness. Python `zeo relay start` stays foreground-only. Do not change Python relay semantics.

Sovereign Agent 0.7.0 remains an external fixture source (Units 2/7). Do not vendor Python packages.

## Dual-run coexistence (Units 1–10)

- Keep `[src/zero_employee/](src/zero_employee/)` and the published Python `zeo` entry point unchanged.
- Go module at **repo root**: `github.com/zeroemployeeorg/zero-employee`.
- **Go 1.27** (`go 1.27` + `toolchain go1.27.0` in `go.mod`). Pin CI to `1.27.x`. Go 1.24 is out of the two-release support window.
- CGO-free (SQLite via `modernc.org/sqlite`).
- Build artifact `bin/zeo` (gitignored). Pip/`uv tool` still owns `zeo` on PATH until Unit 11.
- `**make verify` is the umbrella.** `make verify-python` is the existing format/lint/fragment/pytest gate. `make verify-go` is `gofmt` + `go vet` + `go test -race ./...` plus the portable Unit 1 crash matrix. `make verify` runs both. Once Go lands, a green Python suite is not sufficient.
- Linux CI runs `verify-python` and `verify-go` (or `make verify` with both toolchains). Darwin/`launchd` is **not** deferred to Unit 11: `make go-unit1-gate-macos` must pass on a real Mac (this host and/or Mac mini / self-hosted runner) before Unit 1 is complete. Plist goldens and a fake `Launchctl` are extra, not a substitute.
- Do not add `make acceptance-macos` until Unit 11.

## Program architecture (do not scaffold Units 2–11)

Create only packages Unit 1 needs. Later units add the rest.

```mermaid
flowchart LR
  subgraph unit1 [Unit 1 this slice]
    CLI[cmd/zeo]
    SVC[internal/service]
    DOM[internal/domain]
    ST[internal/store]
    PROV[internal/providers]
  end
  subgraph later [Later units not created now]
    GOV[governance org outcomes]
    ACT[actors scheduler]
    EX[execution fleet workspaces]
    CH[channels]
  end
  CLI --> SVC
  SVC --> DOM
  SVC --> ST
  SVC --> PROV
  GOV --> DOM
  ACT --> DOM
  EX --> PROV
  CH --> SVC
```



**Dependency order after review:** U1 → U2 migrate → U3 org/CoS → U4 actors → U5 metabolism → U6 live adapters (U1 `IntelligenceRuntime`) → U7 admission/fleet → U8 outcome verification → U9 capsules → U10 channels → U11 packaging/`make acceptance-macos`.

## Unit 1 decisions that must not block later units

1. **IDs Unit 1 owns** (typed, validated): `org_`, `ex_`, `rec_`, `lease_`, `turn_`, `rt_` (runtime instance). Prefix contract: `^[a-z][a-z0-9]*_[0-9a-z]{16,}$`. Later units introduce their own typed IDs when models land. A **non-exhaustive** reserved-prefix list is documented (not typed yet): `out_`, `msn_`, `act_`, `inst_`, `seat_`, `cell_`, `prj_`, `role_`, `room_`, `cap_`, `commitment_`, `approval_`, `message_`, `artifact_`, `channel_`, `account_`. The list is not a frozen universe.
2. `**IntelligenceRuntime**` in `internal/providers` as the SOW specifies. Unit 1 ships **only** `fake`. The fake may **block, emit events, complete, or fail**. It must **not** set organizational states (`QUEUED`, `ADMITTED`, `PREPARING`, `WAITING_APPROVAL`, `VERIFYING`, `CANCELLING`). The coordinator/test harness does that.
3. **Go contracts retain unknown JSON fields.** Python 0.10.0 stays `extra=forbid`. Dual-run comparison is Unit 2.
4. **Files are authority; SQLite is a deletable projection.** Runtime root in tests is a temp dir. macOS default: `~/Library/Application Support/Zero Employee/orgs/<org-id>/`.
5. **Unix API (chosen, not TBD):** versioned **length-prefixed JSON** (`uint32` big-endian payload length + JSON). Max frame size, read/write deadlines, structured errors. Runtime directory and socket **owner-only** (`0700`/`0600`). Verify same-user peers (`LOCAL_PEERCRED` / `SO_PEERCRED`) where supported.
6. **Clock, Process, FS, Launchctl** are interfaces.

## Persistence semantics (Unit 1)

Per execution directory `executions/<ex_id>/`:

- `request.json` — immutable; **exclusive-create** only.
- `events/<sequence>.json` — organizational state transitions are individually atomic ordered files (`0000000001.json`, etc.). Each event uses exclusive sequence allocation, temp-write, file sync, rename, and parent-directory sync where supported. No durable transition is silently discarded. Provider-volume JSONL and segmented-journal recovery wait for Unit 6.
- `state.json` — optional atomically replaced **projection** (temp + file sync + rename + parent-dir sync where supported). Never the only copy of state.
- `receipt.json` — immutable; **exclusive-create**. Recovery validates an existing receipt's schema, execution ID, and request digest and treats a valid receipt as terminal truth. It never creates or overwrites a second receipt. Quarantine only when the existing receipt is corrupt or conflicts with the execution record.
- `process.json` — persisted process identity: execution token, PID, start time, executable path, identity-file path. PID+start-time alone is **not** adoption evidence.
- Corrupt originals go to quarantine with a reason record; originals are preserved.

SQLite (`index.db`) can be deleted entirely; `RepairIndex` rebuilds from files.

## Process recovery (Unit 1)

Every child receives an **execution token** and writes a durable identity file. After restart:

- Reattach only when identity **and** recoverability are provable (not Unit 1; resume is Unit 6).
- **Default: quarantine** `RUNNING` executions after coordinator crash.
- Terminate a leftover process only when exact ownership is proven (token + identity file). Never kill on PID reuse.
- Never claim success because a PID is still alive.
- Reconciliation terminates every provably owned synthetic child using exact token/process identity and asserts no owned process leaks. An unprovable process is reported and quarantined, never killed by PID alone.

## Daemon commands

```text
zeo daemon run       # foreground coordinator
zeo daemon install   # install launchd definition
zeo daemon start     # launchd bootstrap (not foreground)
zeo daemon stop
zeo daemon status
```

Synthetic execution RPCs live under `debug.*` and require `zeo daemon run --debug`. Not a stable public `execution.start`.

`launchd` lifecycle is idempotent: `install` atomically writes the plist; `start` bootstraps when unloaded and kickstarts when loaded; `stop` stops/boots out safely; `status` reports **installed**, **loaded**, and **running** separately.

## Unit 1 packages

- `[cmd/zeo](cmd/zeo)` — CLI as above; `debug child-hold` helper for real children
- `[internal/domain](internal/domain)` — IDs, execution SM, lease, quarantine, token
- `[internal/store](internal/store)` — atomic files, events, quarantine, SQLite index
- `[contracts/](contracts/)` — JSON Schema + fixtures + drift test
- `[internal/providers](internal/providers)` — interface + fake
- `[internal/service](internal/service)` — UDS API, fence, recovery, logging
- `[internal/service/launchd](internal/service/launchd)` — plist + real/fake Launchctl

## Unit 1 gates

**Portable (Linux CI + `make verify-go`):** for every nonterminal organizational state, SIGKILL the coordinator, restart, prove exactly one terminal receipt **or** explicit quarantine; no duplicate dispatch; `RepairIndex` after deleting `index.db`; seeded secrets absent from logs/events/receipts.

**Additional assertions:**

- A terminal `receipt.json` is never overwritten across repeated restart/recovery.
- Two simultaneous `daemon run` starts yield exactly one owner, including when a stale socket or crash artifact is present.
- No provably owned synthetic child remains alive after reconciliation; unprovable processes are quarantined and reported without PID-only termination.

The test harness/coordinator places executions into organizational states; the fake provider only blocks/emits/completes/fails.

**macOS (`make go-unit1-gate-macos`, real Mac, required for Unit 1 complete):** `launchd` bootstrap/bootout, daemon restart, UDS creation, runtime-root owner-only permissions, fencing. Initially this host and/or Mac mini/self-hosted runner.

**Python coexistence:** `verify-python` builds the Python wheel and sdist, installs the wheel into an isolated environment, and proves the existing Python `zeo` entry point works. Go sources are excluded from the Python wheel; the sdist includes only the existing explicitly configured Python/documentation sources and must not accidentally absorb the Go tree.

## Explicitly out of this slice

Empty packages for org/CoS/channels/fleet, migrate inspect, Homebrew, `make acceptance-macos`, live provider CLIs, Python golden corpus capture.

After gates are green: Unit 1 decision log, **stop for review** before Unit 2.