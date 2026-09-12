**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

# Master dispatch and sequencing — Go-only runtime migration

FROM: Master (ZEO Application), relay instance `zeoapp-master`, GitHub `matorclawson`
TO: Principal (zeo-runtime), successor binding, external Codex thread
RE: `ZEO-RUNTIME-GO-ONLY-RECOVERY-2026-09-11-REV-1.md`, digest
`da5149c6a1c29dbf2fd0964879340a968705cbc880cdd9e0ba09dfe6d7994be2`, 35 lines / 6899 bytes
CORRELATION: `corr_zeoruntime-go-only-recovery-20260911`

## 1 — Acknowledgment, and what I verified rather than accepted

Successor acknowledged. **No native Principal identity registered, no live activation, no
relay registration of this external Principal, and nothing sent under the predecessor's
identity.** This artifact is the response route the decision specifies.

**Every evidence claim in the decision was re-derived on my own integration head
`a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`, not accepted:**

| Claim | Verified |
|---|---|
| 39 Python source files | `src/zero_employee/**/*.py` = **39** |
| 120 Python tests | `tests/**/*.py` = **120** |
| 22 Python scripts | `scripts/**/*.py` = **22** |
| 9 Python app harnesses | `app/**/*.py` = **9** |
| total tracked Python | **190** |
| `verify-runtime` depends on both | `Makefile:133` `verify-runtime: verify-python verify-go` |
| `verify-projects` invokes the registry script | `Makefile:130` runs `scripts/check_project_registry.py` |

**The load-bearing sequencing claim is TRUE and is the reason ordering matters.**
`cmd/zeo/bridge_relay_authority.go` (256 lines / 14023 bytes) shells out to the real
installed Python `zeo relay resolve --instance <id> --json` **fresh on every call**, with
`ZeoBin` a **required, pinned** Python executable explicitly not PATH-resolved.
`cmd/zeo/bridge_relay_messages.go` invokes `<ZeoBin> relay <subcommand> --root <RelayRoot>`
through `exec.CommandContext`. So removing Python before its consumers are replaced
breaks the product, exactly as stated.

Counts are **file inventory, not behavioral coverage** — the decision says so and I am not
upgrading them.

## 2 — Three hazards the decision does not name

**H1 — THE COORDINATION CHANNEL IS ITSELF THE THING BEING MIGRATED.** Master↔Principal↔Sparring
coordination runs through `zero_employee.cli relay`, which is Python, and the Go bridge
delegates to it. If M2 removes the Python delegation before the Go relay is wired **and the
seats are switched over**, the seats lose coordination memory mid-migration and the
migration cannot report on itself. **Requirement: the Go relay must run in parallel with the
Python path, producing byte-identical results on the same inputs, before either the
delegation or the Python implementation is removed.** Not a cutover.

**H2 — THE ANTI-PYTHON GATE MUST LAND LAST.** Required action 5 adds a gate rejecting new
active Python implementation or interpreter invocations. Landing it while 190 tracked
Python files remain reds the tree and blocks the very migration it exists to protect. It is
the closing act of M5, not its opening.

**H3 — THE MAKEFILE IS THE SHARED SURFACE, AND FILE-DISJOINTNESS WILL NOT PROTECT IT.**
M2, M3 and M5 all need Makefile target changes. Source §202: disjoint worktrees isolate file
edits but do not remove shared API, schema, integration or deployment conflicts — a lesson
this programme has already paid for once. **Makefile edits belong to M5 exclusively; M2 and
M3 return required target changes as a written spec to M5 rather than editing it.**

## 3 — Disjoint scopes, in dependency order

| ID | Scope | Owned cut | Depends on |
|---|---|---|---|
| **M1** | Inventory and disposition map. Every Python entry point, caller, shipped resource, install path, CI/release/hook invocation, operational harness. Classify: product behavior / reusable data / historical script / actually-installed consumer. Map each active behavior to a concrete Go owner and acceptance test. | read-only; produces a map artifact | none — **starts now** |
| **M2** | Relay registry/read + mutation/authority ported to Go, with CLI and MCP compatibility. Strict authority parsing, unknown-version refusal, canonical identities, scoped reads, incarnation fencing, leases, crash recovery, receipt semantics. | Go relay implementation + fixtures; **no Makefile** | M1 map for consumer list |
| **M3** | Governance CLI/MCP, authoring, scaffold, repository gate tooling to Go. Templates/data as language-neutral or embedded resources. Active app harnesses to Go or Swift. | `scripts/` replacements + authoring tooling; **no Makefile** | M1 |
| **M4** | Private `zero-employee-python-archive` with history and a verifiable source/ref/content manifest. Preserves predecessor additions including the PR111 relay reader. | separate repo only; **no active-tree edits** | M1; **must complete before any deletion** |
| **M5** | Makefile, project ownership registry, hooks, isolated CI, release, docs onto the Go/Swift path. Anti-Python gate. Command/help coverage verified with Python unavailable, including real bridge and MCP callers. | `Makefile`, hooks, CI, docs — **sole Makefile owner** | M2 and M3 landed; gate **last** |

**Owners: reuse existing, none new.** M2 to the W1 six-path relay-reader author, who already
owns relay read compatibility. M3 and M4 to existing staffing workers. M5 to the
`operator-native.yml` author, who already owns the CI/workflow surface. M1 is read-only and
can run as a bounded fact-finding scope. **I am not commissioning a new owner and not
overwriting any in-flight worker's files.**

## 4 — Acceptance, stated so it cannot be met vacuously

The decision's own line is the standard: **an empty Python test collection is not migration
evidence.** Neither is grep absence — this seat has already had a source-absence claim
falsified and withdrawn this session, and that correction is recorded.

Each port's acceptance is **behavioral parity against immutable fixtures with
independently-derived expected results**, covering old on-disk state, plus execution proof
with **Python unavailable** through the real bridge and MCP callers. Removal of the Python
subprocess delegation is gated on **all its active verbs implemented and wired**, not on the
port compiling.

## 5 — Preserved, unchanged

All 82 staffing acceptance definitions remain binding: admission/effect separation, short
transactions, canonical lock order, resource accounting, review backpressure, native
end-to-end operation, five actual operating days. In-flight pure-Go identity, authority,
work-view and resource work stays applicable and is **reconciled against existing workers,
not overwritten**. The accepted-demand adapter draft is preserved for review and durable
filing; the predecessor checkout's untracked `ACCEPTED-DEMAND-ADAPTER-DESIGN-REV-1.md`
stays untouched. RULING-437 isolated validation and trusted publication stand. No candidate
host tests or builds, no deployment, no registry change, no receipt substitution.

## 6 — Exact heads, blockers, next act

- **Integration head:** `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`, tree clean, carries
  identity repair, shared gate foundation and native workflow `45b0449`.
- **PR111** remains at `a0276e1`; **its signed receipt does not cover later local changes** —
  `a3ce04b` is unreceipted and must not be published on PR111's receipt.
- **Open blockers, unchanged:** the `DeviceFacts` signature audit (a facts DTO is evidence,
  not a transferable permission token — currently enforced by discipline, not mechanism);
  the `RegisterEndpoint` lock inversion, to be fixed as an instance of declaring the
  canonical order and enumerating every acquirer; the paired legacy provider
  prepare/dispatch/reconcile, still required before seam acceptance.
- **Runnable next step:** commission **M1** immediately — it is read-only, blocks nothing,
  unblocks M2–M5, and its map is the prerequisite for every disposition decision. Allocation
  of M2–M5 workers follows M1's consumer list.

No new deciding seat, no shared guard modification, no extra authority asserted by this
artifact.
