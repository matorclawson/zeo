---
sow: runtime-go-only
n: 2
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

# Runtime language architecture assessment

The Operator redirected the recovery from immediate migration to deciding whether the existing Python/Go split is architecturally justified. This supersedes the execution priority in GO-ONLY-RECOVERY Rev1/Rev2: new migration implementation and archive/deletion are held during assessment; existing commissioned Go staffing work and read-only inventory continue. No implementation was removed and no archive was created by this Principal. The target below is an architectural recommendation, not a claim that parity is already implemented.

## Recommendation

Converge on one Go implementation of the production runtime, CLI and MCP domain behavior, with Swift owning the native app. Retain existing Python temporarily as the working implementation of not-yet-replaced features and as an isolated migration reference. Do not maintain Python and Go indefinitely as coequal runtime implementations. Do not replace all Python in one large rewrite merely to achieve a language count.

The stronger architectural objective is one owner for each state transition, authority decision and persisted schema. Changing file extensions alone would not achieve it. CLI, MCP and app should use the same Go domain operations; online mutations go through the runtime owner, rather than separate adapters writing the same records independently. Offline corpus validation can reuse Go libraries without requiring a daemon. This permits a modular codebase and does not require one giant source file, one lock, or an extra service for every package.

## Observed architecture and why Python still runs

Reviewed product integration head: `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`, in the existing Master repo2 worktree. Published PR111 remains `a0276e140b2000fce56f9f4e5765e216848d8567`. Source inspection is not a fresh behavioral qualification of either head.

* Go owns daemon/service, operator gateway, actor lifecycle, authorization, delivery, terminal control, isolated CI, organization and durable runtime stores. These packages already exist under `internal/`.
* Python owns substantial corpus/governance tooling, authoring/scaffolding, relay registry and delivery lifecycle, a CLI and MCP adapter. `pyproject.toml` declares Pydantic, PyYAML, tiktoken and Typer as runtime dependencies. This is not a Python machine-learning training stack.
* The boundary crosses core runtime operations. `cmd/zeo/bridge_relay_messages.go:72` implements `runRelay`; at81 it invokes the pinned executable as a subprocess. `bridge_relay_authority.go:190` resolves effective instance identity through that same path. Python is therefore an active runtime dependency, not just a test utility.
* Go also defines and writes compatible relay rows in `internal/service/project_relay.go:20,65,96`. Python defines its models in `src/zero_employee/schemas/relay.py:10,26,80`. The source explicitly describes mirrored compatibility decisions. Language convergence should remove that independently maintained schema/behavior boundary, not reproduce it in two Go packages.
* `Makefile:133` runs both Python and Go verification. Staffing SOW08 records installed Python distributions reporting the same version while carrying different schema capabilities. PR111 adds a compatible Python read view to repair a real reader problem. Those tests were relevant to the product as it existed.
* The historical August31 supplement describes a maintenance/compatibility phase, and September1 seat memory explicitly distinguishes Go-primary from Python retirement. Current code is a transition that grew new Python behavior, not evidence that full retirement already happened. `internal/migrate/inspect.go:311` expressly limits existing migration support to corpus interpretation rather than Python CLI behavioral equivalence.

## Where Python has value, and whether Go loses it

| Existing Python responsibility | Architectural assessment |
| --- | --- |
| Pydantic models, YAML governance rules, document generation | Python is concise and pleasant for evolving document rules. Go can express the same rules, but requires explicit validation and careful parsing. Existing Go dependencies already include JSON Schema, YAML and TOML support. Productivity advantage is real; technical necessity is not established. |
| Relay locks, lease expiry, incarnation binding, authority projection and recovery | High migration risk because it contains accumulated correctness rules. Python `relay.py` is3648 lines including substantial historical commentary. File locks, durable writes and state machines are implementable in Go. The difficulty is reproducing the contract, including races and crash behavior, not a Python-only capability. |
| MCP | Current `mcp_server.py` is319 lines of JSON-RPC wrappers around existing functions, not a unique framework dependency. An official Go MCP SDK is available. Changing the transport does not automatically port its tools. |
| Model invocation | `ollama_client.py:17` sends HTTP JSON with a CLI fallback. No model-training library is involved in that path. Go can keep the same external protocol. |
| Token estimation | `cost.py:183` loads tiktoken, but `estimate_tokens_local` at197 already treats this as a proxy and falls back to a character estimate. Exact existing tokenizer output would need its own compatibility decision and fixtures; silently changing numbers is not parity. This bounded estimator does not justify Python owning runtime authority. |
| Test and operational scripts | Python is useful for fast scripting and independent black-box tests. Test language is distinct from production architecture. Retaining a frozen Python reference during migration can reduce risk; removing tests first would do the opposite. Active operational tooling can converge after critical runtime dependencies. |

In the inspected dependency manifest and source paths, no Python-specific workload was found that compels a permanent second production runtime. This is a bounded repository assessment, not a claim that every historical script has already been fully audited. A future specialized Python-only computation could be an isolated worker behind a versioned protocol; it should not own the runtime's authority or state transitions merely because it uses Python.

## The real migration difficulties

1. Preserve parsing semantics: absent/null/zero, bool/integer coercion, field-name matching, unknown fields, YAML scalar interpretation and time precision. A Go struct with plain `json.Unmarshal` does not automatically match Pydantic. Existing `internal/operator/store.go:542` demonstrates explicit validation beyond basic decoding; reuse proven patterns where the contract matches.
2. Preserve receipt and historical-record semantics. Python `schemas/execution_receipt.py:108` emits sorted, indented, non-ASCII-escaped JSON. Hash-bound records may require exact bytes, not merely equivalent objects. Scope byte equality to contracts that require it; do not mandate identical text for every help message or internal representation.
3. Preserve process-level concurrency, lease ownership, expired-owner recovery, replay idempotency and rejection of stale actors. Go mutexes alone do not serialize separate CLI processes. A successful parser port is not a successful relay port.
4. Keep observational reads tolerant of supported evolution while authority/mutation paths remain strict. Unknown roles must never receive privileged defaults. A single global permissive decoder would erase this distinction.
5. Migrate actual installed callers and the coordination channel used by the migration itself. Deleting source does not replace installed wheels or pinned executable paths. Compare old/new implementations against immutable snapshots or isolated fixtures. Never run two active writers against the live corpus just to demonstrate parallel parity.

## Alternatives and tradeoff

Keeping the current split avoids an immediate rewrite and preserves already-tested behavior. It is defensible as a transition. As a permanent architecture it retains two deployments, a Python environment, subprocess and environment handling, separately evolving schema readers/writers and a larger compatibility matrix without an identified specialist workload that repays that cost.

A permanent Go runtime plus an independent Python governance product could be reasonable if the latter were genuinely optional, separately useful and outside all runtime correctness paths. That is not today's boundary: the Go bridge consults Python for authority and delivery. Establishing this alternative would itself require moving those critical paths. There is currently no demonstrated product requirement that justifies maintaining the remaining Python tooling as a separate permanent product.

A wholesale Go rewrite would produce a tidy repository quickly at the expense of losing tested edge behavior and delaying staffing. Prefer replacing bounded responsibilities inside the existing architecture, proving them, switching their callers, then retiring the old implementation. No performance gain or delivery schedule is claimed from source inspection.

## Sequence after the architectural assessment

First establish the behavior/consumer inventory and one authoritative domain boundary. Move relay authority and delivery through a reviewed Go implementation, retaining the old reference in isolated tests. Continue existing Go staffing work through shared interfaces. Port the offline governance/CLI/MCP consumers in bounded units; adapt release and verification without dropping required coverage. Retire Python only after actual callers operate without it and rollback/state-compatibility constraints have been verified.

Prepare the private historical archive and verify its destination content before active-tree deletion. Moving files to another repository while production still imports or invokes them would add a repository dependency rather than simplify the system. Archive movement is the end of retirement, not its implementation.

## Review and supporting sources

Existing Master acknowledged successor and independently confirmed the hard Python dependency and inventory in `MASTER-GO-ONLY-DISPATCH-AND-SEQUENCING-REV-1.md`; its migration execution priorities are superseded by the Operator's architecture-first steering, which Master acknowledged in-session. Existing Sparring confirmed the dependency and strict-read/mutation distinction in `SPARRING-AUDIT-GO-ONLY-PARITY-AND-ARCHIVE-2026-09-11.md`. Their further strongest-case-for-Python assessments are pending at this filing. This Principal independently read the product paths above; no migration acceptance is attributed to those reviews.

Primary external references checked on2026-09-11: [official MCP Go SDK](https://go.sdk.modelcontextprotocol.io/) for Go transport support; [Go JSON documentation](https://pkg.go.dev/encoding/json) for explicit differences in decoding/serialization semantics; [tiktoken source](https://github.com/openai/tiktoken) for the specialist tokenizer dependency. These establish available capabilities, not parity of this product.
