# Managed actor lifecycle

ZEO distinguishes three objects:

- a **seat** is a stable organizational authority slot;
- a **binding** is one append-only occupancy lease for that seat;
- an **actor endpoint** is the provider process/session controlled for that binding.

A provider session never becomes a seat merely because ZEO can address it.
GitHub messages may mirror lifecycle evidence, but they are not a wake path,
consumption receipt, or authority boundary.

## Managed endpoints

`zeo daemon run` owns persistent Claude Code streaming sessions and Codex
app-server sessions. Each endpoint is fenced by organization, project, seat,
binding, lease epoch, provider session, endpoint generation, and controller
ownership expiry. Unmanaged interactive terminals are deliberately refused.

Claude Code permission mode is an explicit daemon installation choice via
`--claude-permission-mode`; the runtime never silently upgrades permissions.
Non-interactive seats that must persist governed artifacts may use
`bypassPermissions` only inside their isolated worktrees and under the same
binding-fenced command authority. Omitting the flag preserves Claude's default
permission behavior and may correctly prevent unattended mutation.

```text
zeo actor endpoint launch --provider claude-code \
  --endpoint endpoint_... --controller controller_... \
  --organization org_... --project prj_... --seat master \
  --binding binding_... --runtime runtime_... --epoch 7 \
  --binding-root /absolute/journal --capsule capsule_... \
  --declared-seats operator,principal,master,sparring \
  --provider-session 00000000-0000-4000-8000-000000000001 \
  --ownership-ttl 24h \
  --external-subject 261499607 --worktree /absolute/path \
  --agent zeo-master --context-window-tokens 200000

zeo actor endpoint list
zeo actor roster show
zeo actor control issue --endpoint endpoint_... \
  --kind STATUS_PROBE --authority policy:status-cycle-v1 \
  --instruction "Report current work and next durable checkpoint."
zeo actor control status --command lifecycle_...
zeo actor context observe --endpoint endpoint_...
```

This generic launch path is only for endpoints that provably do not intersect
a production-admission reservation. Once a production triad seat or any of its
reserved endpoint, runtime, capsule, binding, controller, provider-session, or
canonical worktree identities is reserved, generic launch refuses before the
provider starts. Only `admission apply` may register that endpoint, and control
independently requires its exact terminally activated admission.

Codex reports token use and its model context window through
`thread/tokenUsage/updated`. Claude turn results report uncached input, cache
creation, and cache-read tokens plus per-model `contextWindow` metadata. ZEO
sums the three input classes and uses the largest provider-reported window (the
primary model may have a larger window than auxiliary models). The endpoint's
governed `--context-window-tokens` is only a fallback for older provider output.
Missing or invalid context telemetry holds rotation; it never guesses.

## Control delivery

Commands are recorded before provider injection. A durable
`CONTROL_DISPATCHING` boundary prevents an ambiguous or recovered provider call
from being retried. Once a turn has been written to an owned streaming provider,
its dispatch fence is preserved even if a busy provider does not echo acceptance
within a wall-clock timeout; the controller observes that exact turn and never
duplicates it. A daemon restart with no recoverable turn fence becomes `HELD`.
Provider dispatch, acceptance, and actor consumption are separate facts. A command that receives no valid
binding-fenced actor receipt is followed up in the same exact session at a
bounded interval. After the configured attempts it becomes `HELD`; silence
never creates `VACANT` and never authorizes a replacement.

Active endpoint registration and every later command re-read the Unit 2D-I
binding journal. The current seat row must match binding ID, runtime, provider
session, capsule, and external subject. Provisional successors skip that check
because they deliberately hold no authority; they become active only after the
cutover adapter appends their superseding binding.

## Rotation

A rotation plan is immutable JSON submitted with:

```text
zeo actor rotation create --file /path/to/rotation-plan.json
zeo actor rotation status --rotation rotation_...
zeo actor rotation list
```

The daemon reconciles this crash-safe sequence:

```text
MONITORING
  -> HANDOVER_REQUESTED
  -> HANDOVER_READY
  -> REVIEW_REQUESTED
  -> REVIEW_ACCEPTED
  -> SUCCESSOR_PROVISIONED
  -> SUCCESSOR_READY
  -> CUTOVER_AUTHORIZED
  -> PREDECESSOR_RELEASED
  -> PREDECESSOR_STOPPED
  -> COMPLETE
```

The successor remains `PROVISIONAL` through orientation. Automatic cutover is
available only when the plan includes the existing Unit 2D-I organization
binding journal facts. That adapter appends an exact successor binding which
supersedes the predecessor. Only after that authority event does ZEO activate
the successor endpoint and terminate the provably owned predecessor process.

Every unknown or failed prerequisite transitions the rotation to `HELD`.
Provider process termination targets only the process group ZEO launched.
Provider-side sessions and unowned terminals are never killed by inference.

`HANDOVER_READY` is not admitted from an actor's assertion alone. Its reference
must resolve to a regular file inside the exact predecessor worktree; the
reported lowercase SHA-256 must match both disk and the blob at `HEAD`; the path
must be tracked and clean; and that exact `HEAD` must exist as an origin remote
ref. This establishes `REMOTE_PRESERVED`, not protected-trunk integration. The
independent reviewer still decides whether the handover is sufficient for boot.

## Standing supervision

An immutable supervision policy makes the recurring project loop a runtime
responsibility rather than an Operator relay:

```text
zeo actor supervision create --file /path/to/policy.json
zeo actor supervision status --policy supervision_...
zeo actor supervision list
```

At the governed interval, ZEO asks the exact Principal endpoint for a structured
five-part report (`OUTCOME`, `SEAT MOVEMENT`, `BLOCKERS`, `NEXT ACTS`, and
`EVIDENCE`). It admits only a binding-fenced receipt, then injects that report
only into the policy's named Master and Sparring endpoints. Each peer must
return a durable completion receipt. Context is observed for the exact endpoints
in the same cycle. Crossing the threshold starts only the exact pre-reviewed
rotation embedded in policy; without one, the policy reports `ROTATION_DUE` and
does not invent a successor.

Only one enabled, non-superseded supervision policy may govern an organization
and project. A revision is a new immutable policy naming the active predecessor;
the daemon stops ticking the superseded policy. This prevents two standing
pulse loops from nagging the same seats under rival clocks.

## Current provider boundary

Claude successor sessions can be allocated from a ZEO-generated UUID. Codex
thread identities must come from Codex app-server's provider-native
`thread/start` response; ZEO never invents one. The protocol and response shape
are documented by OpenAI at <https://developers.openai.com/codex/app-server>.

Fresh Codex allocation is deliberately separate from endpoint registration and
organization binding:

```text
zeo actor session allocate-codex \
  --runtime-root /absolute/production/runtime \
  --allocation codexallocation_... \
  --requested-at 2026-09-06T08:00:00Z \
  --worktree /absolute/principal/worktree \
  --approval-policy never \
  --sandbox workspace-write
```

The runtime writes the exact allocation intent before sending `thread/start`.
On success it stores only the provider-returned thread ID. If the transport
closes or times out after dispatch, the allocation becomes `HELD`; repeating
the same intent returns that durable terminal state and never sends a second
`thread/start`. A recovered intent with no terminal record is also held rather
than retried. Allocation creates no organization binding and no actor endpoint.

Production admission begins with a coordinator-owned reservation. Its strict
request contains roots, existing worktrees, existing capsule file references,
subjects, providers and governed permission/TTL inputs, but no caller-chosen
binding, runtime, capsule, endpoint, controller, allocation or Claude session
IDs. The coordinator durably and deterministically mints those identities and
returns a replay-safe receipt. Each capsule receipt binds both its minted ID and
the SHA-256 of the exact referenced bytes; the ID alone never proves a capsule.

`zeo daemon install` owns the initial binding-root bootstrap. It creates
`<runtime-root>/bindings` at mode `0700` when absent and is idempotent only when
the existing path is a real directory owned by the daemon user at that exact
mode. A symlink, non-directory, foreign owner, or broader mode refuses before
the launchd definition is installed. Install holds the validated directory
identity through the plist commit and revalidates the exact path afterward; an
in-call replacement refuses and rolls back that plist commit. Same-UID mutation
after a successful return is later filesystem drift, not a state this install
transaction claims to prevent.

Each reservation capsule is canonical JSON with schema
`zeo.production-admission-capsule/v1`. Unknown fields and noncanonical bytes are
refused. The required fields bind organization, project, seat, handle,
provider, external subject, repository, canonical worktree, branch, HEAD,
runtime release, authority message, first acts, and must-not constraints. For
each admission, `runtime_release_sha` is the exact clean VCS revision reported
by the daemon executable that serves the reservation. The production binary
derives this identity from Go build metadata and exposes it through daemon
status. The request, receipt, reviewed plan, and all three capsules must carry
that same 40-hex revision byte-for-byte. Missing VCS provenance, a dirty build,
or any different revision refuses before reservation persistence; ancestry
does not confer equivalence. Capsule files must use exact
canonical paths with no symlinked parent aliases and be distinct, read-only
regular files beneath the canonical production runtime root. The
reservation rechecks the target identity and live Git branch/HEAD, records a
durable digest set, and hashes the exact canonical bytes. A changed capsule or
path on replay refuses; the runtime never reconstructs one from reservation
fields. Applying a reviewed plan also rechecks the currently serving daemon
revision before any endpoint or provider effect, so replay under another build
refuses.

```text
zeo actor admission reserve \
  --runtime-root /absolute/production/runtime \
  --file /absolute/reservation-request.json
```

After the reserved Codex allocation has returned its exact thread ID, the
independently reviewed plan cites that reservation. Preparation and application
both require an explicit runtime root and reject a mismatch:

```text
zeo actor admission prepare \
  --runtime-root /absolute/production/runtime \
  --file /absolute/triad-admission.json

zeo actor admission apply \
  --runtime-root /absolute/production/runtime \
  --file /absolute/triad-admission.json
```

The plan has one exact runtime root, one exact binding root, the declared
`operator`, `principal`, `master`, and `sparring` seats, an explicit Claude
permission mode, and exactly three endpoint inputs. Principal must be Codex and
must cite an `ALLOCATED` record under that runtime root whose worktree,
approval policy, sandbox, and provider session ID all match. Master and
Sparring must be Claude Code with `zeo-master` and `zeo-sparring` agents. Every
binding, runtime, capsule, provider session, worktree, endpoint, controller,
generation, lease epoch, and ownership TTL is explicit and reservation-backed.
Runtime IDs, capsule IDs, provider sessions, resolved worktree directories,
endpoint IDs, and controller IDs are unique across the triad. Principal and
Master may share the same exact numeric/login subject; Sparring must differ
from both, and one numeric subject presented with two logins is refused.
Unknown fields are rejected, so credential material cannot be smuggled into
allocation, reservation, or admission records.

Preparation validates and prints the exact packet. It does not bind a seat,
register or launch an endpoint, install a daemon, create supervision policy, or
change occupancy. Apply is the one production-triad effect path: it revalidates
the reservation, capsule bytes, Codex allocation, daemon permission mode and
all three authoritative Unit 2D-I bindings before any provider start. It stores
and starts only the reviewed IDs. Each endpoint stays `PROVISIONAL` while the
three provider starts journal exact step receipts; control and supervision
remain fenced until a terminal `TRIAD_ACTIVATED` record follows activation of
all three endpoints. Identical partial state resumes without repeating an
already claimed provider run; changed plan bytes refuse.

Controller ownership is renewable rather than a static 24-hour enrollment.
The existing 24-hour launch default is both the default and maximum renewal
interval. During the final 12 hours, the owning coordinator appends a renewal
receipt fenced by endpoint, controller, binding, lease epoch, generation,
provider session and process incarnation. Restore projects the latest valid
receipt. Wrong-controller, stale-fence and already-expired renewals refuse;
expiry never silently restarts an endpoint.
