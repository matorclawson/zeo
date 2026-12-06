# Resource-phase placement policy source slice

sow: Scheduler04rev7 / Runtime715. Council source-only PASS is for contract v2
at `cc2c2e4e`; it grants no installation, activation, keys or VM adoption.
This contribution uses official base `97094f6c988a8e3f8cee0a1fd04c4d1e314d5dca`.
It leaves the existing `jobplacement.Select` API and implementation unchanged.

`PhaseSpec` is a local typed projection of `zeo.resource-phase-spec/v1`, not a
new store or wire approval. Digests are exact 32-byte values; the Root adapter
owns decoding the canonical signed bytes and their domain-separated proofs.
`DispatchEvaluator` has no configured default verifier or fixture-key loader.
Its zero value refuses. Root supplies the protected verifier; all failures,
including a verifier panic, return REFUSED. A successful structural and owner
verification returns PROVISIONAL, never a permit, reservation or execution ID.
Current head/ref revision, stop/freeze/withdrawal, worker/image/policy identity,
budget/spec and usable dependency-closure evidence must still match. Raw seat
fields or a nonzero digest are not authority.

`EarliestFeasible` uses complete owner-projected capacity, fixed external demand
and separately listed managed claims. Do not include those same claims again in
fixed demand. Resource arithmetic refuses overflow and never rounds CPU millis
down to cores. Intervals are half-open. Every segment of a proposed run is
checked: sequential reservations are not summed as though concurrent. An UNKNOWN
claim sets `Retained`; its end is ignored until its owner changes the snapshot
from original-specific terminal/nonstart and custody evidence. Unknown demand
blocks conflicting resources or keys, not all independent work.

The query samples freshness at the actual supplied `now`; it never calls Select
at a fictional future time. A future answer explicitly retains the observation
expiry and requires revalidation. It predicts known committed intervals; it
neither proves future capacity nor commits/releases a claim. Protected windows
and exact sorted exclusive keys remain constraints. Inputs are bounded to128
claims/windows, 32 exclusive keys and 64 backfill requests. Unknown/unbound worker
class/image/isolation projection refuses. Projection hashes are not signatures;
Root must authenticate the snapshot before use and recheck it at commit/start.

The shared five-record pilot contract keeps Agenda's actual work/phase
references. A provisional forecast returns those same references and the
policy/reservation generations; it never invents budget, reservation or attempt
identities. Root owns the canonical typed records and their protected join.
This local projection is not a second definition or writer for those records.
The pilot's 3600-second maximum covers preparation through receipt. Supply that
whole bound as `Request.Timeout`; an unknown workload duration cannot shorten
the resource interval. `EndKind` is `WHOLE_PHASE_HARD_BOUND`, while
`EstimatedFinish` remains nil with `workload_estimate_unmeasured`. A calendar
must not display that bound as an estimated or actual finish. No subscription
token balance is read by this hardware-fit policy, and an unknown balance does
not create an additional refusal. Actual budget/authority checks remain with
Root's separately bound verifier and reservation transaction.

`ForecastForCanonicalPhase` imports the actual `contracts/phasecontract`
`WorkPhase` and `Budget` definitions from Root source-v4, committed as
`92fe6922010f8fd03fe1dc21143f4375960dda32` (tree
`230ee66baa8b7252a7914e804f9d6f945868a41e`).
It preserves the exact budget ID and revision in a provisional result, refuses
cross-phase/schema/reference mismatches and keeps labelled fixture records
ineligible. It does not replace the shared records with another schema. Its
reference check does not verify `ApprovalDigest`, interpret limit tags as installed
enforcement, approve budgets or write reservations. Those remain protected
Root responsibilities. Resource requests and complete capacity projections
still come from the owning accepted profile; missing hardware evidence refuses.
Unknown subscription balance does not become another gate. Decoding stays with
the maintained strict ingestion; this package adds no wire decoder.

The Root records and JSON examples are inherited from that exact committed
dependency; they are not Scheduler-owned additions. This candidate adds only
the six owned placement paths on top. The current contract's mandatory
`protection_status` and `protection_status_reason` fields on `Attempt` and
`CalendarView` remain with their canonical producer. This package constructs
neither record and does not infer protection from provisional hardware fit.
Consumer tests read the inherited shared examples rather than renamed fixture
records. The earlier source-v3 focused race result does not qualify this
source-v4 candidate: it needs its own native committed-head full gates against
the approved `97094f6c988a8e3f8cee0a1fd04c4d1e314d5dca` release base. Root's
source integration, protected adapter and live activation stay separate.

`BackfillNow` orders by owner priority, current dominant resource share, age and
stable work/phase IDs. It inspects later fitting requests when an older request
does not fit. Explicit protected reservations remain ordinary interval/key
constraints; a safe backfill cannot cross them. At most two outstanding requests
per work and one per phase are accepted in this queue projection. Root must
enforce the authoritative outstanding cap across queued, active and retained
UNKNOWN claims; this stateless package cannot infer those work identities.
The function returns one provisional candidate. Root must CAS the exact policy,
host and reservation generation and refresh the projection before another pick.
There is no second claim writer and no mutation to buildadmission's scheduler.

The tests exercise default refusal, spec/authority/closure/window/stop changes,
interval edges, sequential peak demand, retained ambiguity, CPU precision,
overflow, stale observations, independent concurrency, protected backfill and
bounded deterministic intake. Fixture verifiers exist only in `_test.go`; they
do not establish cryptographic authority or installed production behavior.
Tests and formatting have not been run in this source-only increment: the
requester's supplied instructions still require candidate validators/builds in
the admitted isolated worker. No gate, PR, release or installed worker is proven.

Root retains actual authority verification, service identity, atomic commit,
start/stop/restart, UNKNOWN notification/reconciliation and once settlement.
The 29 B3 checks are not all implemented by this pure package. UNKNOWN must have
an accountable owner and follow-up clock; time never refunds capacity. First
Linux b739 evidence is dispatch-proof-only, not Agenda source qualification.
All eight actual integration cases and exact-head review/publication remain
separate. Protected install and activation remain off under C1/C2/C6 and the
unresolved operator root-key decisions.
