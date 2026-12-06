# App host installer transaction candidate

sow: zeo-rt-SOW-715 / App34rev13. This increment implements durable install
intent, replay, exclusion and recovery. It does not install the App or register
a new service. There is no public apply CLI or production backend yet.

The request is closed canonical JSON: `schema` (`zeoapp.host-install/v1`),
`operation_id`, and `manifest_sha256`. An operation never supplies its own
policy, account, shell command or service authority. The maintained owner
`Resolver.WithPlan` must verify source and independent qualification, App's
adopted hosting profile, full runtime closure, installed policy, actual host,
account exclusions, paths/modes, rendered unit and ports. Its guard spans all
effects. The resolved pilot is fixed to ENG-UK-0006, `_zeoappweb` 497:497,
`ac.zeo.zeoapp-web`, and its source-head release directory. Hash declarations
alone do not authorize any of them.

`Backend.Preflight` is read-only. Under the per-service journal lock the
installer writes and syncs APPLYING **before** invoking `Backend.Apply`.
The backend must enforce the admitted total deadline outside its descendants,
stage the exact qualified release, preserve private state, perform the approved
native account/service/proxy transaction, and return actual readback through
`Verify`. Those native operations are not implemented by a synthetic backend.
Successful verification binds operation, manifest, source head, rendered unit
and an evidence digest. COMPLETE is synced before a success result is returned.
The receipt is a historical installation fact, not a current health observation.

A completed exact replay returns the original receipt without reinstalling.
A changed manifest or different operation ID cannot replace this service's
original journal. A lost apply response, failed readback, deadline or failed
COMPLETE save leaves APPLYING. Another Apply refuses. Explicit Reconcile only
observes the original plan and operation: APPLIED with matching evidence can
complete it; conclusive ABSENT records absence but never launches a retry;
UNKNOWN remains unresolved. There is no automatic rollback or private-state
rewind. Upgrades, abandoned journal retirement and native rollback require a
separate maintained owner transaction; callers cannot erase uncertainty by
choosing a fresh ID.

The Unix journal uses an already-admitted private directory descriptor owned
by its effective user with mode 0700. Ancestor/root custody is the native
owner's responsibility. Lock and record entries must be single-link regular
0600 files; symlinks, FIFOs, unsafe modes and oversized/noncanonical JSON
refuse. A persistent advisory flock excludes concurrent originals. File and
directory sync surround atomic replacement. An interrupted `install.pending`
is retained, never automatically deleted or reclaimed using a PID. Journal
repair is an explicit custody operation. Replacing the directory pathname does
not redirect an already-open journal descriptor.

A terminal rename may be visible after its directory sync failed. Therefore
every COMPLETE/ABSENT read re-establishes directory durability before exposing
the terminal state or receipt. Status, Apply replay and Reconcile all refuse
while that sync fails. Once it succeeds they recover the exact original record
without reapplying, re-observing or rewinding an effect. Tests inject the failure
after the actual terminal rename, rather than only before a fake Save.

Tests use temporary directories and instrumented native doubles. They cover
intent-before-effect, completed replay, manifest conflict, refused policy and
port preflight, cancellation, missing dependency, uncertain responses,
mismatched readback, failed completion persistence, restart recovery, concurrent
calls, unknown/absent reconciliation, symlink/hardlink/FIFO refusal and pending
evidence retention. They do not qualify account creation, launchd, Tailscale
443, the App source or an installed service. The full exact-head Runtime gate
and independent review remain required before a PR; source publication itself
is not live host authority.

Next: bind the already-adopted App hosting-profile manifest to an actual guarded
Resolver and bounded native Backend, then exercise App's existing installer
acceptance cases on the admitted ENG route. Do not replace them with these
transaction tests or mark this candidate an effectful installer delivery.
