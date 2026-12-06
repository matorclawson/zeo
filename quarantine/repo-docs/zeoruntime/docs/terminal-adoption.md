# Provider-free terminal observation and adoption planning

`internal/terminal` is the read-only boundary for inventorying an inherited
tmux topology before the runtime has provider, credential, or lifecycle proof.
It deliberately does not import or write lifecycle or organization state.

The production inspector receives a runner and one canonical tmux socket. It
prefixes every invocation with `tmux -S <socket>`, derives the server PID and
server start time from that same server, and obtains its clean runtime release
SHA through `internal/buildidentity.ExecutableSource` (with a test-injectable
source). It never accepts a caller-asserted PID or arbitrary SHA as inspection
truth. Pure parsing and journal replay still accept and validate historical
identity fields; that syntax-validation path is not a live inspection.
The inspector invokes only read-only `display-message`, `list-sessions`, and
`list-panes` commands. The resulting
`zeo.terminal-observation/v2` record binds session, window, and pane identifiers
and the window name to the pane PID, OS process start time, terminal, current command,
and current working directory. tmux does not expose the `pane_created` format
assumed by the original v1 inspector. The v2 inspector obtains each pane process's
start time from the OS through `/bin/ps`, with a fixed UTC locale, and repeats both
the tmux snapshot and process observations to reject changes during collection.
The timestamp has second precision and is observation evidence, not an activation
or authority fence. The v1 schemas/fixtures remain archived; existing v1 records
are preserved and must be re-observed as v2 before current planning. No historical
timestamp is silently relabeled as OS evidence.

`zeo.terminal-adoption-plan/v2` compares a fresh observation with an expected
session and four-role topology. Every expected slot receives exactly one of:

- `ADOPT`: one live pane has observable PID and pane-start identity;
- `CREATE_REQUIRED`: a fresh observation has no pane for the expected slot;
- `CONFLICT`: duplicated, reused, extra, or unexpected identity was observed;
- `UNVERIFIABLE`: the observation is stale or the pane is dead/incomplete.

An observed `@zeo_seat` value is marked `OBSERVED_METADATA`; it is never a seat
binding. Every plan fixes the inherited process disposition to `PRESERVE` and
both credential and control knowledge to `UNKNOWN`.

Each expected session must contain its four tagged roles in exactly one shared
window named `team`. Repeating that window ID across the four panes is normal.
A fresh expected session with no panes, whether absent from the session list or
observed pane-less, produces four `CREATE_REQUIRED` entries; when the same
observation is stale those entries are `UNVERIFIABLE`.
A window ID crossing session identity is rejected by `Observation.Validate`, so
no observation or plan is produced. In an otherwise valid observation, multiple
`team` window IDs, an unexpected window name, or an untagged/extra pane is
retained and yields `CONFLICT`; empty metadata is never trimmed out of the
protocol.

The store writes canonical, content-addressed records only below
`<root>/terminal/observations` and `<root>/terminal/adoption-plans`. Identical
replay is idempotent, changed bytes cannot replace an identity, and a plan is
accepted only after its exact observation is already durable. Inspecting or
persisting these records cannot create an actor endpoint, endpoint-run claim,
binding, allocation, assignment, credential claim, or authority.

JSON Schema validates the structural wire format. Cross-record uniqueness,
cross-session window identity conflicts, pane/process alias refusal, canonical
ordering, filename/content ID equality, continuity, and current-state freshness
are semantic checks enforced by the Go validator and store.

The repository has no shared portable UID/owner validation contract for these
journals. This increment therefore enforces canonical nonsymlink paths and
private modes on newly created directories/files, but does not invent a
platform-specific owner rule. Establishing such a policy remains an explicit
store-hardening follow-on.

The Go CLI exposes `terminal inspect --socket <canonical absolute socket>`.
Add `--runtime-root <canonical absolute root>` to persist the observation.
`terminal plan --socket <socket> --runtime-root <root> --sessions <name,name>`
observes fresh state and persists its observation and plan before printing the
plan. `--max-age 30s` sets the whole-second observation freshness window.
`terminal status --socket <socket> --runtime-root <root> --plan <plan_id>`
validates a recorded plan against another live observation before printing it.
All operations require a clean executable build identity; use a built binary
from a clean commit. There is no implicit socket, inferred session list, or
coordinator registration. These commands never mutate tmux. Promotion into
managed lifecycle state remains a separate admission with its own provider,
credential, binding, and control evidence.

Continuity validation rejects both pane-ID reuse with a changed PID/start
identity and disappearance of any previously observed pane. Reading current
status requires a caller-supplied fresh observation and validation time, and
refuses server generation, runtime provenance, pane liveness, seat tag, TTY,
command, path, identity, or topology drift. Canonical session lists are also
continuity evidence: adding, removing, or remapping even a pane-less session
is refused. Historical plans cannot remain
`ADOPT` merely because their journal bytes are valid. This does not
change first-observation planning: a desired slot absent from a fresh initial
observation remains `CREATE_REQUIRED`.
