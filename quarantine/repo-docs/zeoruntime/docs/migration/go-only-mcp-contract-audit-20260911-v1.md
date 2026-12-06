**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

# MCP contract correction and G07 acceptance addendum

Scope: the ten public MCP tool adapters, protocol negotiation and schema validation. Frozen reference: `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`, `src/zero_employee/mcp_server.py`. This is a source audit and correction record. Execution of the resulting commit remains with Principal's isolated qualification venue; no candidate code or reference interpreter was executed on the host.

## Correction of the earlier inference

My commit `8e83fd6` made `kind` required because the Go relay CLI requires `--kind`. That inference was wrong for MCP: frozen `_tool_relay_send`, lines 84–100, supplies `arguments.get("kind") or "follow-up"`; its schema, lines 184–201, requires only the sender and recipient. The CLI's mandatory flag did not establish the MCP input contract.

Request `8ae7fcf4d922664b4a9fb2c242d169bd3b57e03cbd45727cc7a8e2461fa41531` at source `100a046` failed `TestMCPRelayUsesDurableSharedStore` at its read-view refusal case. The missing `kind` was schema-rejected before the intended read-view guard. The correction restores MCP's default and optional schema field, retaining the original refusal test and requiring the precise read-view error. It does not weaken the assertion to accept any failure.

Earlier request `936ba9d9ad6ed24cf6c30ec4b2d4c118674d8ff584d386889cd0601de8035d1c` at source `52e5` exposed my incorrect bare-array expectation for resolve; commit `43421cf` corrected that assertion. This subsequent audit found the analogous receive mismatch in the adapter itself. Passing a test derived from the new CLI shape would not have established frozen MCP compatibility.

## Principal's explicit disposition

On 2026-09-11 Principal directed restoration of the frozen optional/empty `kind` default and the receive `messages` envelope, with no approved caller migration replacing either contract. Principal also directed retention of the frozen acknowledgement alias: use nonempty `message_id` first, otherwise `message`; accept either spelling in the schema, refuse invalid types and absent/empty identifiers, and test precedence. For orientation, implement the intended documented object and record the broken frozen import rather than reproduce its failure.

The acknowledgement schema now describes both names as strings and requires at least one nonempty value through `anyOf`. A malformed value is rejected even when the other name is usable. This follows the Principal's explicit malformed-type disposition. Existing schema validation still permits unknown fields where the schema permits them.

## All ten tool response shapes

Line references below address the frozen file unless another file is named. Go adapters live in `cmd/zeo/mcp.go` and invoke shared domain handlers.

| Tool | Frozen public payload | Go contract and acceptance |
| --- | --- | --- |
| `zeo_orient` | Lines 35–39 intend the orientation object produced by `build_orientation`. The imported `render_orientation_json` symbol is absent from frozen `orient.py`; `orientation_to_dict` is defined at line 480 instead. | Shared `orientation.Build` returns the documented object with protocol version 1. Actual-client assertion checks that object and `oriented: true`. The unresolved frozen import is a source-observed defect, not an executed reference result. |
| `zeo_triage` | Lines 42–51 return `{exit_code, text}` from the CLI view. | Same envelope and numeric exit code; client requires successful shared corpus operation. Text content is not byte-differentially qualified here. |
| `zeo_inbox` | Lines 54–67 return `{exit_code, text}` for the requested stream. | Same envelope and stream requirement. Missing required input is a protocol validation error before the handler. |
| `zeo_relay_resolve` | Lines 70–81 return exactly `{instances: [...]}`; a read view returns its projection directly. | Normal adapter projects the CLI result to `instances`, removing the CLI-only `should_spawn` field. Client checks exact envelope, recipient identity/address, seat lookup, and unwrapped complete read view. |
| `zeo_relay_send` | Lines 84–100 return one message record, default missing/empty kind to `follow-up`, default body to empty text, and accept a scalar artifact reference. Empty scalar references normalize to an empty list. | Adapter supplies the explicit CLI kind flag and retains all these defaults. Client checks defaulted kind/body, scalar/list/empty references, durable queuing, and idempotency. Non-string kind still fails validation. |
| `zeo_relay_receive` | Lines 103–113 return exactly `{messages: [...]}`; a read view returns its projection directly. | Adapter restores the normal envelope without wrapping projections. Client and durable integration test inspect the real message array; empty receive remains `{messages: []}`. |
| `zeo_relay_ack` | Lines 116–121 return the acknowledged message record; nonempty `message_id` wins over `message`. | Adapter retains selection order, exposes the alias in the schema, and invokes the shared unbound acknowledgement. Client verifies alias, empty primary identifier, precedence, unselected message preservation, and invalid-input non-effects. Existing durable test checks `acknowledgement_kind: observed`, without elevating it to consumed. |
| `zeo_relay_status` | Lines 124–129 call `relay.status_payload`: exactly `instances`, `queued`, `delivered`, `acked`, `dead` (`relay.py` lines 3609–3635), or direct read projection. | Shared status payload has those five fields. Client checks the exact field count and measured queue counts, and verifies an unwrapped read view. Authority projection semantics remain covered by the relay package's domain qualification. |
| `zeo_doctor` | Lines 139–142 return `{codex: capabilities}`. Frozen `runtimes/codex.py` lines 64–75 name binary, version, install method, four capability booleans, authenticated, and notes. | Same outer object and capability fields from `tooling.ProbeCodex`. Empty-PATH actual client confirms absent binary and no inferred authentication. Live provider capability detection is outside this offline test. |
| `zeo_verify` | Lines 145–156 return `{exit_code, text}` from governed-file validation. | Same envelope, with a required string path. Actual client checks a generated governed file and malformed input refusal. Historical validation semantics are qualified separately by the corpus and tooling suites. |

## Protocol and input validation

The server explicitly implements the `2024-11-05` stdio tools profile. Supported requests return that version; unsupported strings negotiate that supported fallback. No support for newer protocol revisions is claimed. Missing or empty version retains the former compatibility default; non-string versions refuse. This follows the [MCP lifecycle version-negotiation contract](https://modelcontextprotocol.io/specification/2024-11-05/basic/lifecycle).

Published input schemas are JSON-normalized and compiled using the already locked `jsonschema/v6` dependency, fixed Draft 2020-12, and `UseLoader(nil)`. Embedded standard metaschemas and local definitions resolve; external HTTP and file references do not load. Missing, malformed or unresolvable server schemas refuse with `-32603`; invalid tool arguments refuse with `-32602` before shared handlers. Business refusals retain `result.isError`. This follows the distinction in the [MCP tools error contract](https://modelcontextprotocol.io/specification/2024-11-05/server/tools).

## Acceptance and limits

`TestMCPCompiledClientAcceptance` builds or accepts an independently built actual product binary, verifies Go build metadata, copies it into an installation directory, and launches interactive stdio clients. Each client negotiates before tool operations and closes stdin for shutdown. Runtime processes receive a fresh HOME, an empty PATH, generated corpus fixtures, and no inherited credentials or source checkout in their working directory.

The test includes a fully valid mutating notification, a ping ordering barrier, a corpus snapshot, and the identical request as a positive control. Malformed-root probes run with the process inside a valid corpus so the former fallback could have mutated real records; invalid inputs must leave the corpus unchanged, while omitted/empty valid roots retain their intended fallback.

These clients are not a filesystem jail: absolute host paths are not made inaccessible by an empty PATH. G05's separate clean-root/chroot evidence establishes the bounded source/interpreter-absence claim. This addendum does not claim G20 release receipt, live-provider interoperability, all historical record-field parity, or execution of the new correction before the isolated runner reports it.

Suggested isolated command after integration: `go test ./internal/mcp ./cmd/zeo -count=1 -timeout=10m`. Preserve the two failed requests and evaluate the new source identity separately.

## Additional argument-boundary audit

The relay worker's independent source audit identified three more MCP adapter differences, corrected in this same change. Frozen `cli.py` lines 141–170 establish explicit-root lookup with no fallback on failure, then cwd discovery, then a direct marker at `ZEO_SOWS_ROOT` with home expansion. The adapter now reuses `orientation.DiscoverCorpusRoot`; real clients exercise explicit/cwd/environment precedence, empty root, home expansion, failed explicit lookup and rejection of an environment path whose marker is only in an ancestor.

Argument forwarding is now scoped to each operation. An unrelated field permitted by the schema remains ignored instead of becoming another operation's CLI flag. Actual clients cover those fields on resolve, send, receive, ack and status. Normal resolve also retains instance precedence over a supplied seat, while read-view selector validation remains intact.

An explicitly empty scalar artifact reference is normalized to an empty list, as frozen `_tool_relay_send` does. An explicitly empty `reply_to` is a separate shared-store persistence difference: the old message retains an empty string while the Go string-only `SendOptions` collapsed it to null. Principal assigned the relay worker an additive presence representation and CLI propagation; this MCP adapter forwards the explicit flag and does not fabricate corrected response bytes over incorrect stored bytes.

This outer-shape audit is not a claim of byte-identical diagnostics. The independent relay review also identified triage/inbox stderr capture and verify stream-order differences, a CLI prefix on relay errors, and installed-provider timeout classification differences in doctor. Principal owns disposition of those findings. The normal offline response shapes and corrected argument contracts have explicit client assertions; live provider behavior and full diagnostic-byte parity remain outside this correction's measured evidence.
