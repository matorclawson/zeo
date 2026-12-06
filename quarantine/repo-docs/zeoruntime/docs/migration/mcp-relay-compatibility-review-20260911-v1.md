**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# G07 independent MCP and relay compatibility review

This source review compares frozen Python `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`
against Go `6aa34c0452a2b362ab6d4b4c1f10b68e8c10b17c`. It records findings before
their correction. Tooling owns MCP implementation and compiled-client acceptance;
the relay contributor independently reviewed the boundary and now has Principal
authorization to correct shared relay root discovery and reply presence separately.
No candidate program, tests, build, Python, guest action, credential probe or remote
mutation was executed for this review. Source agreement is not behavioral acceptance.

## Ten-tool inventory

All arguments below are optional strings unless marked required or typed otherwise.
The common `root` default is nearest corpus above cwd, then `ZEO_SOWS_ROOT` if cwd
has no corpus. Explicit root must discover its own corpus and cannot fall back in MCP.
Both published schemas permit additional properties. All successful tool responses
contain one text block holding JSON; tool failures set `isError: true`.

| Tool | Frozen public arguments and defaults | Response and Go disposition at reviewed commit |
| --- | --- | --- |
| `zeo_orient` | `root` | Orientation object; calls shared builder with coding-agent role and current cwd in both implementations. Root fallback differs, F3. Deep orientation content is a separate qualification scope. |
| `zeo_triage` | `root` | `{exit_code,text}` retained; Go additionally captures stderr, C1. Root F3. |
| `zeo_inbox` | required `stream`, `root` | `{exit_code,text}` retained; empty stream refuses. Root discovery precedes empty-stream refusal in Go, opposite Python. Root F3 and stream capture C1. |
| `zeo_relay_resolve` | `seat`, `instance`, `root`, `read_view:boolean=false` | Strict `{instances}` versus Go CLI envelope, F4. Truthy instance takes precedence over seat in Python. Read view returns projection directly. |
| `zeo_relay_send` | required `from_instance,to_instance`; `kind` defaults to `follow-up` when omitted/empty; `body` defaults empty; `conversation_id,reply_to,message_id,root`; `artifact_refs:array[string]` | Message object. Actual legacy handler additionally accepts scalar refs. Required kind F1, empty refs F6, explicit empty reply F7. Conversation/message IDs regenerate when omitted/empty in both implementations. |
| `zeo_relay_receive` | required `instance`, `root`, `read_view:boolean=false` | Strict `{messages}` versus raw Go array, F2. Read view returns projection directly. Empty instance refuses in strict mode; read-view empty-instance refusal should be tested independently. |
| `zeo_relay_ack` | required `message_id`, `root` | Message object; unbound acknowledgement remains observed, never receiver-bound consumed. Actual legacy handler accepts hidden `message` alias, falling back when message_id empty; schema reconciliation C2. |
| `zeo_relay_status` | `root`, `read_view:boolean=false` | Strict `{instances,queued,delivered,acked,dead}` or projection retained. Generic forwarding F5. |
| `zeo_doctor` | none | `{codex:{binary,version,install_method,mcp_server,exec_resume,app_server,subagents,authenticated,notes}}` retained. Nullable fields and missing-binary defaults agree; timeout/diagnostic differences C3. |
| `zeo_verify` | required `path` | `{exit_code,text}` retained, empty path refuses. Combined stream order differs, C1. Detailed lint output belongs to corpus qualification. |

## Findings requiring correction and isolated proof

**F1 — P1, known to tooling before this review: kind default removed.** Python
`src/zero_employee/mcp_server.py:84` defaults omitted/empty kind to `follow-up` and
its schema requires only sender and recipient (`:199`). Go `cmd/zeo/mcp.go:111`
requires kind and forwards an empty value to a CLI requiring nonempty kind. A valid
legacy send therefore refuses before queuing. Test both omitted and empty kind.

**F2 — P1, known to tooling before this review: receive envelope changed.** Python
MCP `:113` returns `{messages:[...]}`; Go returns the CLI's array directly. The CLI
array itself is correct for CLI clients and must remain an array. Test empty and
nonempty MCP results independently from CLI JSON.

**F3 — P1: MCP omitted-root environment fallback removed.** Python MCP `:26` calls
`_discover_root`; frozen `cli.py:141` searches cwd before consulting the environment.
Go MCP `:44` only calls `corpus.FindRoot(cwd)`; `internal/corpus/frontmatter.go:102`
contains no environment fallback. An MCP launched outside a corpus with a valid
`ZEO_SOWS_ROOT` fails all eight corpus-based tools. Explicit invalid root must still
refuse, including when cwd or environment points to a valid corpus. Non-string root
must still fail schema validation before any mutation. Test cwd precedence with two
distinct corpora and absent/empty explicit root, not only successful explicit roots.

**F4 — P2: MCP resolve inherits CLI-only selection and response behavior.** Python
MCP `:81` returns only instances; Go relay CLI `internal/relay/command.go:236` adds
`should_spawn` whenever seat is present. Python `relay.py:2499` returns an explicitly
selected instance before considering seat; Go Store does likewise, but the CLI then
normalizes the unused seat to calculate its extra field. Consequently an existing
instance with an invalid or empty seat succeeds in frozen MCP and refuses in Go MCP.
MCP must preserve instance precedence and exact envelope without removing the CLI's
own documented `should_spawn` response.

**F5 — P2: unrelated permitted properties change relay operations.** Go MCP `:128`
maps all relay fields for every operation; its artifact-ref forwarding is also global.
Both schemas allow extra fields, and Python handlers ignore unrelated arguments.
For example, ack with valid `message_id` and extra `instance` used to acknowledge but
now forwards an invalid CLI flag and refuses. Status with extra seat likewise fails.
Map only each operation's accepted arguments. Keep the existing explicit prohibition
on `read_view` for tools that cannot provide it, even when the supplied value is false.

**F6 — P2: empty scalar artifact refs changes durable content.** Python MCP `:86`
normalizes `artifact_refs=""` to `[]`; Go accepts scalar strings in its widened schema
but forwards an empty reference, persisting `[""]`. A nonempty scalar remains a
one-element list. An explicitly supplied array `[""]` must remain unchanged: the
legacy normalization applies to the empty scalar, not each array element.

**F7 — P2: explicit empty reply becomes null in durable ledger.** Python MCP `:96`
passes `reply_to` unchanged to `relay.py:2614`; `schemas/relay.py:83` permits both empty
string and null. Go `internal/relay/messages.go:61` calls `nullable(o.ReplyTo)`, losing
presence. CLI `command.go:279` also passes only the string value. Preserve omitted
reply as null, explicit empty as empty, and nonempty as supplied. Prove persisted
bytes, reopened Store receive and idempotent resend; a response-only rewrite is wrong.

**F8 — P1: standalone relay CLI can select the wrong corpus.** Go
`internal/relay/command.go:75` accepts any existing explicit directory and consults
environment before cwd. Frozen `_discover_root` walks upward from explicit paths and
prefers cwd over environment. Running inside corpus A with environment set to corpus B
therefore targets B in Go; an explicit subdirectory of A can create a second ledger
under that subdirectory instead of using A. Restore canonical selection and fail before
effects when no corpus is available. Frozen CLI `cli.py:3400` did fall back from an
invalid explicit root to cwd for strict operations; Principal's requested invalid-root
no-effects control intentionally tightens that unsafe fallback. Record this exception
rather than claiming byte-identical legacy behavior. Read-view blocked diagnostics
remain observational and cannot supply mutation authority.

## Other response and protocol differences to disposition

- **C1:** Python triage/inbox capture stdout only; Go returns stdout plus stderr.
  Python verify uses one shared capture writer, whereas Go concatenates two buffers
  after execution, potentially reordering diagnostics. Preserve envelope and document
  any deliberate text-stream change. Literal relay failure messages also acquire a
  `zeo relay:` prefix from the CLI adapter; schema-valid empty-value errors can name
  CLI flags instead of legacy MCP argument names.
- **C2:** Python's actual ack handler accepts `message` despite its schema requiring
  `message_id`; Go strict schema validation rejects alias-only calls. Tooling reports
  it is publishing the alias and retaining message_id-first precedence. This is an
  explicit schema reconciliation with actual legacy behavior, not an unchanged schema.
- **C3:** Python doctor subprocess timeout raises and becomes an MCP tool error; Go
  capability probing absorbs command failures and can return a partial capability
  object successfully. Version stdout/stderr preference also differs. The additional
  Go canary note correctly identifies authentication as declared, not probed. No live
  doctor or authentication probe was performed; no authentication conclusion follows.
- Principal SOW-19 protocol corrections are intentionally not treated as regressions:
  supported protocol negotiation instead of echoing arbitrary versions; validating the
  advertised schema before handlers; rejecting malformed roots; suppressing mutation
  notifications. Valid schema inputs still require retained handler behavior. JSON key
  ordering, escaped formatting, sorted tool order and descriptive wording are not
  semantic payload equivalence criteria in this review.

## Acceptance gap and handoff

At the reviewed commit, `cmd/zeo/mcp_acceptance_test.go:136` supplies kind on send,
`:150` assumes receive is an array, and `:477` repeats the incorrect required-kind
schema. A separately compiled client is useful execution evidence but does not make
an implementation-derived expected contract independent. Root tests at `:213` cover
cwd fallback and malformed roots, not a valid environment corpus outside cwd. The
extra-property example uses an unrelated metadata name that cannot expose F5.

Tooling has the concrete F3-F7 cases and reports corrections in progress; this review
does not claim their unreviewed future revisions pass. Principal owns isolated execution
and final G07 disposition. Required follow-up includes exact ten-tool schema/response
fixtures grounded in frozen handlers, the above defaults and selector cases, persisted
reply semantics, no-effects invalid-input snapshots and read-view incomplete-result
`isError` checks. The rest of relay's delivery/authority verbs and deep corpus/render
equivalence require their separate qualification evidence; this boundary review does
not certify them by proxy.
