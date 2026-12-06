# ZeoAgenda implementation and delivery assessment — 31 October 2026

## Result

The supplied implementation had substantial durability machinery but lacked a
usable productivity service. The WIP contained task handlers that were never
mounted in the daemon. There was no seat planning model for time capacity,
ordered queues, calendar blocks or dependencies. The shipped executable denied
all organizational task access. The separate personal document was useful for
an operator UI but did not establish a shared agenda for actors.

This revision supplies the missing local task/planning service and durable
integration state for recurring tasks and reminders. It does **not** establish
live organization-wide notifications, production authority or a completed pilot.

## Source provenance

- Foundation: `rodriveracom/zeoagenda` archive `e7ea8d5d4596dc8584e3f2b3f38c74943f3e1806`.
- Implementation base: supplied WIP `matorclawson/zeoagenda`
  `6e3f92124f752f5f7cd8645b0072d288e6d3d24a`.
- Cross-component reference inspected read-only: current `zeoruntime-improved-20261031.zip`,
  SHA256 `fe3d5538beab4f1e1253c2361bbc1c2e9bd36795f0144d111529cabbc8`.
  This was the current version available at inspection, not an assumption about
  deployment or an unchanged earlier Runtime upload.
- No live hosts, credentials, GitHub branches, releases or services were modified.
  The included patch applies to the supplied WIP. No remote merge is claimed.

## Implemented changes

| Area | Result | Key source |
|---|---|---|
| Usable service | Task and productivity handlers mounted alongside existing APIs; adapters injectable; safe defaults preserved | `internal/app/server.go` |
| Local identity | Explicit per-seat bearer mapping, hashed registry, private token files, per-request revocation checks; no implicit admin | `internal/app/credentials.go`, `scripts/provision-local.py` |
| Task workflow | Exposed inspect/accept/cancel/full-list; fixed today projection to exclude future/completed tasks | `internal/agenda/todo_http.go` |
| Planning | Durable owner-scoped plans, optimistic revisions, exact replay, priorities, rank, estimates, not-before and acyclic dependencies | `internal/agenda/planner.go` |
| Calendar/capacity | Non-overlapping windows/blocks, clipped capacity accounting, deterministic first-fit suggestions and explicit overload/blockers | `internal/agenda/planner.go` |
| Recurring tasks | Immutable Runtime loop binding; atomic original-occurrence imports; duplicate/restart protection; cancellation stops further imports | `internal/agenda/series.go` |
| Reminder integration | Immutable one-time/finite recurrence intents; durable pending/unknown/cancel states; correlated adapter receipts; cancellation race protection | `internal/agenda/reminders.go` |
| Store fencing | Detect changed root, ancestor and writer-lock identities before subsequent operations, including personal writes | `internal/agenda/store_identity.go` |
| Developer usability | CLI task/productivity calls, private token input, API examples and local provisioning script | `cmd/`, `docs/API.md` |
| Regression strength | Domain, route, restart, authority, concurrency and recurrence tests; strengthened durable-before-effect assertion | `internal/**/productivity_test.go`, `acceptance/acceptance_test.go` |

Existing WIP formatting was normalized to satisfy the existing gofmt gate. The external archive used Go 1.22. The integrated candidate preserves the repository's Go 1.27.0 pin and unchanged Makefile; its current native gate is required separately from the historical archive results.

## Architecture boundaries

| Component | Responsibility |
|---|---|
| Agenda | Tasks, temporal intent, seat planning, calendar views, durable correlation and inspection |
| Runtime/Scheduler | Authoritative recurrence IDs, notification scheduling, execution admission, placement and supervision |
| Pomar | Isolated execution environment and continuity of the actor capsule |
| Messenger | Authenticated mailbox storage and transport receipts |
| Connect | Production credential custody and verification |
| Controlling | Budgets, actual resource accounting and delivery measurement |
| Zeo App | Human presentation and interaction using authenticated Agenda APIs |

An actor or human can use the same task/planning interface. There is no special
Architect ownership bypass. Assigned work remains an offer until accepted by its
owner under the existing task semantics. A blocked dependency or exhausted
calendar does not become authorization to acquire compute. A reminder's STORED
receipt does not complete its associated task or establish substantive acceptance.

## Historical Runtime findings before the paired integration

**Superseded for the paired source bundle:** see [RUNTIME-INTEGRATION.md](RUNTIME-INTEGRATION.md).
The following records the original council assessment; it is not the current
implementation status of the paired Runtime revision.

### Original findings

The current Runtime reference is further along than the old October checkpoint,
but three source facts prevent a generic working reminder adapter today:

1. `source/internal/service/agenda_reminder.go` limits accepted owners to exactly
   `zeocontrolling`. A payload cannot turn it into an all-seat service.
2. `source/internal/service/seat_caller.go` calls `withCurrentSeatCaller` with a
   nil authority provider. Its documented identity requires a kernel-observed
   peer and current endpoint/run/generation/incarnation held across the effect.
3. The facade's `notification.create/inspect/cancel` supports one-time reminders.
   `source/internal/autonomy/notification.go` requires expiry exactly five minutes
   after due time. The new Agenda generic interface permits bounded intervals
   and shorter windows; these must be rejected or supported by an adopted adapter,
   not silently translated into different semantics.

Accordingly, this revision does not guess an HTTP endpoint, forward a seat name
as authority, use a daemon PID as the originating actor, or call a fabricated
provider. The new gateway/calendar interfaces are implementable source contracts,
not claims of deployed wire compatibility. Local file credentials are not
Connect-issued identity and cannot satisfy Runtime's fenced current-actor checks.

## Verification

Executed with Go 1.22.2 on Linux amd64 in the supplied workspace:

- 88 top-level domain and acceptance tests PASS with race detection, including the new
  capacity/dependency/replay/restart/concurrency/recurrence/cancellation cases.
- Two authenticated route/credential tests PASS with race
  detection, using the actual daemon handler composition in process.
- All **34/34** existing meaningful mutation checks PASS. The durable-before-effect
  test was strengthened after directory fencing moved one old fault check earlier.
  It now inspects the committed immutable request at the actual submission boundary.
- Formatting, service import/process lint, vet and both CLI builds PASS.
- macOS arm64 daemon cross-compilation PASS. This is not macOS runtime qualification.
- **Full `make verify` is not green here:** the unchanged Unix socket integration
  test fails with `socket: operation not permitted`. The test remains enabled.
  There was no skip, authority fallback or relaxed gate. In-process HTTP checks
  establish route behavior; they do not establish Unix peer transport behavior.

Raw logs accompany the source in `verification/`. Re-run full `make verify` on a
host permitting Unix sockets before review/publication under the existing green-gate
rule. No seven-day pilot or installed service is claimed.

## Remaining work and precise next delivery

| Deliverable | Owner | Acceptance evidence |
|---|---|---|
| Full native daemon qualification | Agenda / admitted test-host owner | Exact candidate `make verify` PASS, Unix socket restart and permissions checks, independent review |
| Protected all-seat and human principal path | Runtime + Connect | Real current-actor/delegated human authority; foreign-owner and stale-generation refusals; actual authority held through effects |
| Notification gateway binding | Runtime + Agenda | Map real create/inspect/cancel receipts without losing original IDs; explicitly restrict unsupported recurring/window requests; lost-response/cancel race tests |
| Recurring task calendar adapter | Runtime + Agenda | Original Runtime occurrence projection, owner checks, recurrence/timezone tests and restart import evidence |
| Supervised reminder consumption | Runtime + Messenger | One reminder survives originating session, stores in the correct mailbox, and is inspected by a replacement session |
| Bounded retention and archive | Agenda + Runtime policy owners | Day-25/30 handling, uncertain-send retention, replay-key preservation and growth qualification |
| Operator product surface | Zeo App | Calendar/queue/capacity views over these authenticated APIs, mobile/browser qualification |

The first live reminder should use the existing five-minute Controlling behavior.
It remains independent of the underlying report obligation. After the actual
receipt and replacement-session acceptance, start the pilot without backdating.
This does not block continued planning/UI work.

## Deliberate limits and follow-up defects

- No web UI, installation daemon configuration or live deployment was produced.
- The standalone command leaves Runtime calendar, reminder, budget and execution
  adapters unbound. Saved reminder intent remains pending; series refresh is unavailable.
- Date-independent inbox tasks are still absent: existing task validation requires
  a due timestamp. Today is UTC; full local-calendar recurrence belongs to Runtime.
- First-fit planning is transparent, deterministic and bounded, not a global
  optimization solver. Existing blocks consume capacity even if a task completes;
  the owner explicitly edits their calendar. Suggestions may be late and label that.
- Snapshot/replay counts and bytes are finite; no compaction silently discards keys.
  Whole-snapshot persistence remains suitable only for the stated bounded workload.
- The integrated PR 3 encrypted helper authenticates the temporal journal, separate personal document and initialization marker together. It preserves original replay and refuses damaged initialized state. Synthetic restore qualification is not proof of a private installed recovery workflow. The operator removed backup as a precondition for personal sync activation.
- Filesystem identity checks fail on observed replacement but do not eliminate
  adversarial same-UID syscall races. Deployment still needs an exclusive state tree.
- Same-user local tokens do not isolate mutually hostile actors sharing that account.
  Production requires the protected authority path described above.

These limits are recorded so the next seat can deliver the remaining integration
without another broad design cycle or a misleading operational-readiness claim.

## Maintainer reconciliation with merged source

This candidate uses the newer paired Agenda subtree from the Runtime integration archive
(SHA256 4f10910c63391129c50a7c2d010f1f76409e0b66db9c95e73478ace46d90fbd3).
It is reconciled onto merged PRs 2 and 3 (279b66c), rather than replacing them.
The complete component backup, personal crash/replay fixes, short /tmp Unix socket
test and cleanup assertions, Go 1.27.0 and full Makefile are preserved. New store
identity checks also fence complete backup capture. Runtime receipt aliases are
refused using the same Unicode field-binding equivalence as encoding/json.

The archive's validation below remains attributed external evidence. Current native
formatting, full gate, optional local provisioning safety controls, source review,
publication and installation must be observed for this exact reconciled candidate.
Personal sync through Root/App remains independent and has no backup prerequisite.

## PR4 Council capacity repair (source, not yet qualified)

Latest four plan replay results per owner are retained; new operation keys bind
the expected revision and evicted requests refuse explicitly. Per-seat 512 KiB
serialized accounting and the 8 MiB aggregate include future receipt reserves.
The same atomic transaction prunes legacy replay excess and checks owner/shared
growth before persistence; failed writes publish no compaction or mutation.
Real-store regressions cover 400 replans of 100 items, retained retry/expired
retry/key reuse, owner fill followed by another owner's write, reopen, atomic
quota refusal, and future receipt capacity at owner/global limits. Missing
gateway creation refuses before persistence; recovery polling/rate and bounded
error-class logging are explicit. Eight appended overlay mutants preserve all
34 previous mutants and INVALID classification. Tests/formatting for this
repair run only in a newly admitted native qualification; no old head PASS is
transferred. The Linux build capsule for a4f remains held unstarted.
