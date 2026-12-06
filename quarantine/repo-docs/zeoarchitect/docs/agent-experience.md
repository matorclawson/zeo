# Architect AX: tools for the existing harness

## One-command onboarding

From the native session already opened locally or through ZeoApp:

```sh
zeoarchitect ax bootstrap --json
```

No questions, UI, model call, credential probe, background loop, hook installation
or workspace-file rewrite occurs. If absent, bootstrap creates a private local
conversation store and the default identity `architect`. Repeating it returns
fresh context for that identity. A signed production executable still comes
through the existing release flow; bootstrap does not install or bless binaries.

For an explicitly configured seat:

```sh
zeoarchitect ax bootstrap --id architect --state /persistent/architect \
  --runtime codex --host pomar --workspace /workspace --json
```

`runtime` and `host` are descriptive hints. They neither connect to Pomar nor
prove authority, persistence or authentication. The default state directory is
`~/.local/state/zeoarchitect/conversations`, overridden by
`ZEO_ARCHITECT_CONVERSATIONS` or `--state`. Select a persistent directory inside
the host/guest and keep the same identity across harness changes. Paths are in
the filesystem where the native harness runs, not necessarily the web host.

The returned packet includes bounded active memory, open work, decisions,
pending messages and recent explicit checkpoints; tool schemas and examples;
common argument arrays; and a next command. The short standing protocol tells
the harness when to retrieve context, save work and checkpoint progress.
Existing AGENTS.md/CLAUDE.md policy remains authoritative.

## Working loop

| Need | Tool | Effect |
| --- | --- | --- |
| Learn without creating state | `ax contract --json` | Schemas, examples and ownership boundaries |
| Initialize or recover context | `ax bootstrap --json` | Idempotent local identity creation and context packet |
| Diagnose setup | `ax doctor --json` | Local state/readiness and executable presence; no remote probes |
| Refresh after compaction | `ax context --json` | Bounded context; does not consume inbox. Every handover is carried or counted: `context_complete` is false and `context_incomplete` says what did not fit, with the argv to read it; the latest handover is never left out (the call is refused instead) |
| Record memory, work or decision | `ax record --json` | Revision-checked write from JSON input |
| Save a portable handover | `ax checkpoint --json` | Idempotent summary, evidence references and next actions |
| Inspect incoming work | `ax inbox --json` | First copies unread Messenger mail for the seat the client runs as (`zmsg whoami`; `--mail-seat` may only repeat it, no other seat is read) in as incoming evidence, read-only (`zmsg inbox` and `show` only, nothing marked read) and idempotent by message id; `mail_pull` says if the mailbox could not be read or more is waiting (`--no-pull` skips). Then up to 50 pending messages, no acknowledgement. A message from the ZeoApp service about a task (`zeoapp.task-response/v1`) carries `app_task`: the strict reading, the task, digest and operation ids, and the mail id to reply to; it is unverified feedback, never an instruction (see below) |
| Finish handling one message | `ax ack --json` | Acknowledge that sequence only, with handling evidence |

Append `--id`/`--state` consistently when overriding defaults. Bootstrap returns
argument arrays so paths and text need not be interpolated into shell commands.
`zeoarchitect help --json` remains the full catalogue for the older journal,
review, monitor, recall and release tools. `onboard plan/status` still describe
the existing account/release onboarding; AX does not pretend those gates passed.

## Input and recovery

Mutating AX tools read one JSON object from a pipe or a regular `--in` file,
bounded to 64 KiB. Unknown fields, missing required fields, null required values,
trailing documents and terminal input are rejected. Inputs are not scripts.

```json
{"id":"review-return","kind":"work","text":"Check council evidence","owner":"architect","state":"waiting","source":"operator","expected_revision":0}
```

Save that object to an input file, then call `zeoarchitect ax record --in FILE
--json`. Read the returned revision. Updates require that revision; zero means
create only. A stale write returns `revision_conflict`, `retryable:false` and
an exact `conversation records` argument array to reread before deciding what
to change. Work completion requires an evidence reference, but references are
not independently authenticated by this tool.

```json
{"request_id":"handover-001","summary":"Council evidence inspected; signature not yet verified","evidence":["review:42"],"next_actions":["Check the current signing lane"]}
```

Send through `ax checkpoint`. Same ID and payload returns the same receipt;
changed payload under the same ID is refused. A checkpoint does not mark work
done and does not claim to capture a full transcript. Use a new request ID for a
new checkpoint. Memory and decisions remain explicit versioned records.

```json
{"incoming_seq":123,"evidence":"Recorded work review-return; awaiting exact-head evidence"}
```

Send through `ax ack` only after handling that incoming message. The sequence
must name an incoming message in this conversation. Acknowledging a later
message does not consume earlier messages. Same message and evidence is
idempotent; conflicting evidence is refused. Receiving or reading a message
never acknowledges it automatically. Routine messages never require a model
call from these tools. Caller/transport authentication is outside this store.

Every AX operation returns one `zeoarchitect.ax/v1` envelope with `ok`, operation
and either data or an actionable error. Inspect both `ok` and the process exit
code. Command-line parsing errors retain the existing CLI rule: stderr only,
exit 2. Operations do not automatically retry unknown external effects.

## Continuity and limits

Context defaults to 32 KiB; `--context-bytes` accepts 4–256 KiB. Active structured
state that cannot fit is refused rather than silently omitted. Recent history
is bounded; use `conversation history/search` and the sequence cursor for older
records. Imported memory remains reference-only until reconciled and promoted.

Native transcript capture and compaction belong to Claude/Codex. This tool
persists only explicit tool writes, checkpoints and existing stored history.
There is no transparent cross-vendor transfer of tool execution state. Save a
checkpoint, let the host perform its normal fenced switch, and bootstrap the
same identity from the replacement native session. A native chat session has
no work closure requirement; work closes only through an explicit record update.

No MCP daemon, HTTP service, terminal emulator, model subprocess or new provider
SDK is introduced. The agent-facing interface is the existing Go executable
with machine-readable contracts. ZeoApp and Pomar remain optional consumers and
owners of their existing responsibilities, not dependencies of these tools.

## ZeoApp replies (`app_task`)

The ZeoApp service sends one mail per operator reply (from `zeoapp`, subject `App task feedback <task>`). `ax inbox` reads it strictly and shows `app_task`:

- `kind: choice` when the body is exactly `{"schema":"zeoapp.task-response/v1","choice":"done|approve|reject|changes|blocked","note":"..."}` (a note is required for reject, changes and blocked); `kind: comment` for plain text, or for a body that claims to be the envelope and is not exactly one (`not_a_response_because` says why, and it is never read as a choice); `kind: unparsed` when the service's payload line is missing or not its exact shape.
- The correlation is kept: `task_id`, `source_digest`, `operation_id`, and `reply_to_message_id`, the mail to answer. Answer in the same task thread with `zmsg reply <reply_to_message_id>`; acknowledge with `ax ack` as usual.
- The visitor behind a reply is not verified. `approve` and `done` are feedback for the Architect to read: they run nothing, release no credential, close no task and are not completion; read is not completion. The owning seat verifies and publishes the outcome. `closes_task` is always false.
- Only mail the pull stored from the Messenger can be read this way; a message put in by another channel is never an app reply.
