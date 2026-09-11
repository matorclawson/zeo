---
sow: runtime-go-only
n: 3
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: example-org/org
work_repo: example-org/zero-employee
requested_by: operator directive 2026-09-11 prioritize language architecture over
  migration
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Runtime language architecture — reviewed recommendation

Supersedes Rev1's recommendation to migrate all tooling as part of the runtime programme. Rev1's source findings and risk inventory remain applicable. The Operator's architecture-first instruction remains the current execution boundary: migration implementation and archive/deletion are held, read-only inventory and already commissioned Go staffing continue. No archive, source deletion or language migration was performed by this Principal.

## Decision principle and recommended boundary

Recommend **one production runtime in Go, Swift for the native app, and one authoritative implementation of each state transition and contract**. The current Go/Python composition is complementary in places; it is not two complete interchangeable runtimes. Its costly boundary is Go calling Python for core relay authority and delivery while Go also manages compatible registry records.

The target is not language purity throughout every repository. Python can remain in genuinely optional offline developer tools when it saves more work than it creates. Those tools must not be installed as a second competing `zeo` product or required for the shipped app, daemon, relay, CLI/MCP operations, deployment or ordinary autonomous operation. If SOW authoring, governance checks or an operational harness is required by that normal operation, it belongs in the runtime dependency inventory despite being called developer tooling. Classify by callers and effect, not module name.

| Concern | Recommended owner |
| --- | --- |
| Identity, authority, admission, reservations, relay delivery, recovery and authoritative records | Go domain modules with explicit state ownership |
| Product CLI, MCP and app-facing API | Go adapters over those same operations; no independent authorization implementation |
| Native interface | Swift, consuming the runtime API |
| Governance/document functions required by shipped autonomous workflows | Go libraries/adapters, migrated when actual consumer coverage is understood |
| Optional offline authoring/research/development utilities | Python may remain separately scoped; a rewrite requires demonstrated maintenance or distribution benefit |
| Migration reference and historical tests | Preserve Python temporarily in an isolated reference venue, then archive retired slices with provenance |

This boundary would simplify installation, diagnosis, runtime version compatibility and maintenance. Performance improvement is plausible at the subprocess boundary but unmeasured, and is not the basis for declaring the architecture necessary. Same-language code still needs schema compatibility, process locking and safe state ownership; neither version drift nor races are unique to Python.

## Independent review disposition

Master's `MASTER-LANGUAGE-BOUNDARY-ASSESSMENT-REV-2.md` acknowledges the migration hold and recommends authority-first consolidation while retaining offline tooling. Sparring's `SPARRING-ARCHITECTURE-PYTHON-GO-BOUNDARY-2026-09-11.md` independently reaches the same broad division. Copies are retained under `evidence/runtime-language-architecture-20260911/`, attributed and unchanged. Their strongest valid counterargument is accumulated, tested document-validation behavior and the opportunity cost of replacing useful tooling. This changes Rev1's broad tooling commission: optional tools are not automatically part of a safety-driven rewrite.

Several supporting review claims do not survive direct evidence and are not adopted:

* Sparring says the current MCP server uses the reference Python MCP implementation. `src/zero_employee/mcp_server.py:1` explicitly describes a minimal no-extra-dependency server, and its imports and `pyproject.toml` confirm the custom wrapper. The [official Go MCP SDK](https://go.sdk.modelcontextprotocol.io/) provides an available alternative; ecosystem impossibility is not established.
* Sparring attributes strict unknown-field rejection to Pydantic's default. The actual relay models explicitly select `ConfigDict(extra="forbid")`; [Pydantic's documented default is ignore](https://docs.pydantic.dev/latest/api/config/#pydantic.config.ConfigDict.extra). Both languages require a deliberate protocol policy. Go's default JSON decoder is not automatically a faithful or safer replacement.
* Master's categorical claim that tiktoken has no faithful Go equivalent is unverified. No Go tokenizer implementation was evaluated in this review. Product `cost.py:197` already defines a proxy estimate with a fallback. Exact tokenizer parity remains a bounded engineering requirement if retained; no silent numeric downgrade is authorized.
* A subprocess does not make coordinated transactions mathematically impossible. It introduces coordination, failure and freshness obligations that the existing simple request/response wrapper does not discharge on its own. Moving the call into Go also does not automatically satisfy them. Preserve the reviewed transaction/lock/authority contract.
* Neither review establishes that every module placed in its developer-tooling group is outside autonomous execution or release authority. Hooks and governance gates can affect both. The actual caller inventory decides that boundary.
* Running old and new implementations against the same live writable corpus is not a safe parity recipe. Compare immutable snapshots or isolated copies, and keep one active writer per responsibility at cutover. Read-only comparison can coexist where explicitly safe. Byte equality is required for hash-bound records and specified interfaces, not indiscriminately for all output.

## What is difficult and why the target remains Go

Pydantic validation, YAML interpretation, missing versus null values, receipt bytes and timestamps, lease/replay/crash behavior, installed consumers and coordination continuity are the costly parts. They are substantial behavioural migration work, not evidence that Python uniquely supplies a required runtime capability. Go already supplies the surrounding runtime stores and state machines, and its module already includes JSON Schema, YAML and TOML support. Keep the useful tests and write explicit contract checks rather than treating structs or a passing build as parity.

The best near-term plan is to consolidate authority and relay in bounded, independently verified units while preserving staffing progress. Separate optional tooling economics from that critical path. Archive only after the relevant responsibilities and actual callers have been replaced, with destination verification before deletion. Moving still-required Python into another repository would merely relocate the dependency.

## Citation correction and verification limit

Rev1's nearby source line references are corrected here: `runRelay` starts at `bridge_relay_messages.go:73`; `ResolveInstance` at `bridge_relay_authority.go:191`; `dump_canonical` at `schemas/execution_receipt.py:100`. Product evidence head remains `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`. This is an architectural assessment from source, history, existing evidence and independent review. No new benchmark, runtime test, migration parity or deployment result is claimed.
