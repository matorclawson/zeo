# Review token settlement

Settlement records final, attributable token usage for an operationally closed
review job. It does not execute a review or publish findings. Runtime activation
and grant provisioning are separate from this source capability.

The protected review grant must contain an explicit `token_settlement` policy
inside `review_budget`: `id`, `principal_id`, `basis` and `expires_at`. The only
supported basis is `provider-total-with-measured-input/v1`. The principal must
differ from both actor and worker. No policy, principal or expiry is inferred
from a recovery grant or an actor's revocation. Policy expiry also refuses replay.

Protected daemon startup accepts `--review-settlements` and
`--review-settlements-sha256`. Both are required together. They are accepted only
by `daemon run`; supplying either to install/start/stop/status refuses before a
service action. No socket caller can replace this configuration.

The configuration is a private file at an absolute canonical path, with schema
`zeo.review-settlements/v1` and a `targets` array of one to 32 entries. Each entry
contains:

| Field | Required value |
| --- | --- |
| `job_id` | Exact existing review job; unique within the file |
| `principal_id` | Principal independently named by that job's protected settlement policy |
| `profile` | Complete historical `EvidenceProfile` whose digest matches the retained job and grant |

The configuration supplies no grant, telemetry, price or new execution allowance.
Do not reconstruct a partial profile or substitute current asset versions for
the retained profile. Settlement verifies historical profile identity without
opening the model, executable or backend credential. Unknown fields, duplicate
JSON fields, invalid targets, unsafe files and digest mismatch refuse loading.

The supervisor attempts one target per pass. A refused target remains unresolved
and does not prevent the next target from being considered. Restart may revisit
targets; the journal's original receipt prevents duplicate accounting. The file
pin is rechecked after acquiring the admission lock and immediately before
commit or replay acknowledgement. Configuration drift refuses further effects.
Lock waiting observes the supervisor context, with no deferred waiter left to
write after cancellation. Filesystem stalls and power-loss durability are not
qualified by cancellation tests.

Settlement requires consistent provider input/output/total counts and agreement
between provider input and measured prompt tokens. Missing or ambiguous usage
stays held. A single atomic journal commit records full token consumption,
releases only proven unused tokens, and retains the observation and its hashes
in a separate settlement receipt. Usage above the reservation is recorded as an
overrun. Whole-job time remains reserved: generation elapsed time is not a proof
of the full job lifetime. Jobs, outbox, operational receipts and historical
admission decisions remain unchanged.

Cancellation before commit refuses without accounting changes. Cancellation or
loss of the response after commit cannot undo consumption; retrying the same
authorized operation returns its original receipt. Different telemetry under
the same settlement identity is a conflict, not correction authority.

Provider correction lineage, monetary pricing, whole-job time reconciliation,
panel/synthesis/retry accounting and live operational acceptance remain separate
requirements. A passing source gate does not activate this supervisor.
