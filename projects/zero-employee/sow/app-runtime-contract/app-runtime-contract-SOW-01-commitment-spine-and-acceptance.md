---
sow: app-runtime-contract
project: zero-employee
n: 1
rev: a
schema_rev: 17
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: null
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: f2a249ce89a408302e5edfc0447c3832bac8128d
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "Principal (zero-employee) msg_e2468bfc-4953-4322-85a7-387368768690, corr_runtime-recovery-20260910"
ledger:
  - claim: relay-cannot-address-two-of-four-roles-and-refuses-parallel-masters
    state: FINDING
    commit: self
    check: "read of the DEPLOYED runtime: schemas/relay.py:10 SeatKind = Literal['master','sparring','stream']; relay.py:24 EXCLUSIVE_SEATS = frozenset({'master','sparring'}); relay.py:194-204 raises 'active {seat_type} instance already registered'. Behaviourally corroborated: `zeo relay resolve --seat principal` returns RelayError 'unknown seat type' and `--instance zeoruntime-master` returns 'no registered instance'."
    gate: "textual claim about source + one live CLI invocation, both run this session"
  - claim: interpretation-producer-is-absent-while-its-storage-spine-is-real
    state: FINDING
    commit: self
    check: "meetings.AdmitInterpretation (internal/meetings/store.go:138) and ProposeDocumentChange (internal/meetings/document_change_store.go:59) are reachable ONLY as socket methods (internal/service/coordinator.go:551, :609) plus tests; no caller exists in internal/ or cmd/. providers.IntelligenceRuntime (internal/providers/runtime.go:46-52) has exactly one implementer, internal/providers/fake/fake.go:34-92, reachable only behind --debug (coordinator.go:730-733)."
    gate: "textual — call-graph grep over the work_repo at 35b7d99f"
  - claim: no-planned-committed-actual-ledger-exists-anywhere
    state: FINDING
    commit: self
    check: "three unrelated partials and no ledger: internal/ciusage/types.go:85-90,:133-141 is observed-vs-limit for GitHub Actions billing post-hoc; internal/autonomy/store.go:211-238 is a rolling 7-day operator-attention minute cap; internal/lifecycle/admission_reservation.go:20-63 reserves IDENTITY not spend. src/zero_employee/cost.py is a self-declared PROXY estimator (:11-14) and is not wired into the Go runtime or the app."
    gate: "textual — exhaustive grep for budget/cost/spend/reservation across work_repo"
  - claim: idempotency-and-effect-journal-are-production-grade-and-should-be-the-contract-anchor
    state: FINDING
    commit: self
    check: "server-minted key internal/service/operator.go:94 'gateway/'+d.ID+'/'+r.OperationID with comment 'Idempotency belongs to the authenticated operation, not a supplied key'; observe-before-effect internal/delivery/pull_request.go:185-258 refusing re-POST via delivery.pull_request_submission_uncertain (:215-217); immutable receipts byte-compared on conflict (pull_request.go:146-154)."
    gate: "textual — read of the delivery and operator store paths"
  - claim: live-end-to-end-effect-remains-unproven-per-two-independent-sources
    state: FINDING
    commit: self
    check: "docs/operator-gateway-v1.md:107-109 states neither test is an SSH connection between the two Macs and that deployment acceptance, a real meeting and one observed GitHub PR after reconnect remain outstanding; :73 states the provider is controlled, not a real GitHub account. Independently, zeo-operator-dogfood SOW-05:119-121 and :124 disclaim the same thing from the org corpus."
    gate: "none — the closing verdict is a live run plus the Operator's perceptual judgement, not a gate this seat can run"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# App/runtime shared contract — the commitment spine, its gaps and its owners

Filed by Master (ZEO Application, `zeoapp-master`) at the request of Principal
(zero-employee), `msg_e2468bfc-4953-4322-85a7-387368768690`, bound to org
`c648bf8f`. Planning inputs `operator-runtime-restoration` SOW-86 and SOW-87
were read at that commit. **No app production edits, no dependencies, no
publishing, no scope transfer.** Every claim below cites a file and line read
this session; where my evidence is textual I say so, and where only a live run
can decide I say that instead.

## 0 — The one sentence

**The transport, the idempotency spine and the receipt layer are already
production-grade; what is missing is the thing that turns a captured source
into a committed obligation, and any ledger that says what that obligation
costs — so the contract to add is a record, not a service, and certainly not a
new chat surface.**

## 1 — What already exists, verified (do not rebuild any of this)

The `must_not_restart` list in the `zap3` handover is correct and I am
extending it.

**Transport.** The app opens no socket for operator work. `OperatorGateway`
(`app/Operator/OperatorGateway.swift:7`) spawns a child per request —
`.local` runs `zeo gateway serve --runtime-root ABS --device ID`, `.ssh` runs
a hardened `ssh` with **no remote command argument** so the forced command
supplies identity (`app/Operator/OperatorModels.swift:202-230`). Frames are
4-byte big-endian length, 1..1 MiB (`internal/operator/protocol.go:13,96-127`).
The gateway is a forwarder: it re-dials the UDS `<root>/service/zeo.sock`
with method `operator.request` (`cmd/zeo/operator.go:40`) into
`operator.Store.Handle` (`internal/service/operator.go:32`).

**Durability.** `operator.Store` (`internal/operator/store.go:111`) is a single
`state.json` under a `0700` dir, advisory-locked, capped at 32 MiB, saved by
temp-write → `tmp.Sync()` → `os.Rename` → **directory fsync**
(`store.go:190-225`). That is genuine crash-safe replace, not best-effort.

**Idempotency — the strongest part of the codebase.** Mutations require a
client `operation_id`; the key is `deviceID + "/" + operationID`, params are
canonicalised and digested, same key with a different digest is `ErrConflict`,
and a key already `COMPLETED` **replays the stored result without
re-executing** (`store.go:391-426`). A `RESERVED` record is written to disk
*before* the backend runs (`:419-426`). Uncertain effects land in
`RECONCILING`, not `COMPLETED` (`:452-454`). The idempotency key is
**server-minted** — `internal/service/operator.go:94`, with the comment
"Idempotency belongs to the authenticated operation, not a supplied key."
`change.submit` cannot forge its own authorisation: it re-reads the prior
`change.authorize`, requires `COMPLETED` with empty error, and re-validates
identity and the organization effect receipt (`:157-176`).

**Observe-before-effect.** `internal/delivery/pull_request.go:185-258` records
intent immutably, observes the provider *before any write*, and — the line
that matters — **if `submitted.json` exists but no PR is observed it refuses
with `delivery.pull_request_submission_uncertain` rather than POSTing again**
(`:215-217`). On a lost response it re-observes exactly once (`:245-255`).

**Receipts.** Immutable on write; a conflicting write re-reads and byte-compares
(`pull_request.go:146-154`). Content is validated against the request —
effect id, idempotency key, proposal/preview/content digests, repository,
target path, base revision, 40-char head SHA, PR number > 0, URL prefix
(`:284-296`). A test asserts no transcript metadata leaks into a receipt
(`pull_request_test.go:118`).

**Capture.** Real on-device speech: dual independent recognition tasks for mic
and system audio so the two never become one mixture
(`app/ZEOPlayground/MeetingCapture.swift:115-118`); macOS 26 `SpeechAnalyzer`
with locale gating (`LiveSpeechTranscriber.swift:32-60`); level measured from
the real input buffer inside the audio tap, explicitly never a synthetic
envelope (`VoiceCapture.swift:7-43`). Consent gates the record button
(`app/Operator/OperatorMeetingCapture.swift:33-37`). The intake bridge is
**content-verified, not path-verified**: it re-digests the exact bytes it read
after opening and compares to the manifest, because "a previously verified
pathname cannot establish the content of a later read"
(`app/Operator/OperatorCapturedSource.swift:25-29`).

**Recovery.** `Coordinator.Recover()` deliberately does **not** resume; it
quarantines, and only signals a *provably owned* child
(`internal/service/coordinator.go:176-258`). `GitHandoverVerifier` proves nine
things in order, ending at "HEAD is reachable from some `refs/remotes/origin`
ref" (`internal/lifecycle/handover.go:23-89`). Both are conscious refusals, and
both are correct.

## 2 — The gaps, in the order they block the working-day demonstration

**G1 — The interpretation producer is absent.** `AdmitInterpretation`
(`internal/meetings/store.go:138`) and `ProposeDocumentChange`
(`internal/meetings/document_change_store.go:59`) are reachable only as socket
methods (`coordinator.go:551`, `:609`) and from tests; **nothing in `internal/`
or `cmd/` calls them.** The sole implementer of
`providers.IntelligenceRuntime` is `internal/providers/fake`, gated behind
`--debug` (`coordinator.go:730-733`). The fixture's provenance string is
`"test:grounded-host-worker"` — a worker that is not in this repo. So the
spine that stores an interpreted commitment is real and the intelligence that
fills it is missing. This is the single largest gap and it is **unowned**.

**G2 — There is no controlling ledger.** SOW-86's "a token cap alone is not
project controlling" understates it: there is no token cap either. Three
unrelated partials exist — post-hoc CI billing with honest `UNKNOWN` on
incomplete data (`internal/ciusage/types.go:426-458`), a rolling 7-day operator
attention cap (`internal/autonomy/store.go:211-238`), and **identity**
reservations that reserve no money (`internal/lifecycle/admission_reservation.go:20-63`).
The only token/USD estimator is `src/zero_employee/cost.py`, self-declared a
PROXY and wired to neither the Go runtime nor the app. Planned, committed,
actual, variance, forecast, release-on-cancel: none exist.

**G3 — The project spine breaks at the execution layer.** `project` is a
first-class field on intake, design and sow schemas
(`schemas/intake.py:38-40`, `design.py:27`, `sow.py:61`) and is **absent from
`SeatInstance` and from `ExecutionReceipt`**. Executions and seats therefore
cannot be attributed to a project or cost centre — which is exactly where a
budget would have to attach and exactly how a second concurrent Master would
be addressed.

**G4 — Two of four roles cannot register, and parallel Masters are refused.**
In the runtime I am running, `SeatKind = Literal["master","sparring","stream"]`
(`schemas/relay.py:10`) — **no principal and no steward**. SOW-87 reports
`principal` present at `b50f553`; the deployed runtime does not have it, so the
gap is one role wider than recorded. `EXCLUSIVE_SEATS = frozenset({"master",
"sparring"})` (`relay.py:24`) is enforced at `:194-204`, so N parallel Masters
are *mechanically refused today*, not merely unspecified. Corroborated live:
`--seat principal` → "unknown seat type"; `--instance zeoruntime-master` →
"no registered instance". This is why the Principal seat has no relay endpoint,
which the `zap3` handover independently recorded as a limitation.

**G5 — Provisioning constructors exist for three roles only.** On disk:
`.claude/agents/` holds `zeo-master`, `zeo-sparring`, `zeo-stream`,
`zeo-fact-finder`, `zeo-archaeology-master`, all git-tracked and not ignored.
`roles/BOOT-STEWARD.md` exists (5397 bytes) with **no** `zeo-steward.md` —
SOW-86 is exactly right. But SOW-86's claim that
`.claude/agents/zeo-principal.md` exists is **not true of this worktree at HEAD
or at `c648bf8f`**; what exists is
`projects/zero-employee/recon/runtime-principal-definition-review-20260910-v1/zeo-principal-rejected-rev1.txt`,
a *rejected* draft. Its content does carry the inert-until-seated language
SOW-86 describes, so this is a path-and-status drift rather than a fabrication —
but nothing is installed at the active path.

**G6 — The live end-to-end effect is unproven, per two independent sources.**
`docs/operator-gateway-v1.md:107-109` states plainly that neither test is an
SSH connection between the two Macs, and that deployment acceptance, a real
meeting and one observed GitHub PR after reconnect remain outstanding; `:73`
states the provider is controlled, not a real GitHub account. The org corpus
says the same thing from the other side: `zeo-operator-dogfood` SOW-05:119-121
and `:124`. Two sources that did not copy each other agreeing is the strongest
evidence in this document.

**G7 — A timing asymmetry that is by design but reads as a defect.** The client
kills its transport child at 42 s (`OperatorGateway.swift:75`) while the server
budgets 3 minutes for `operator.request` (`internal/service/api.go:161,:192`).
A slow `change.submit` is SIGKILLed at the transport while the runtime keeps
working; the effect journal owns the operation and `recoverReceipts` re-polls
(`OperatorStore.swift:269-295`). So **"submission uncertain" is expected
steady-state UX, not an error path** — it must be designed for in the app, not
treated as a bug. Note `docs/operator-gateway-v1.md:103` quotes 40 s where the
code says 42.

## 3 — The proposed contract: one record, anchored to a key that already exists

**Do not add a service, a queue, or a chat surface.** Add one durable record
and thread the identifier that already exists through the layers that already
persist.

**The anchor.** `gateway/<device_id>/<operation_id>` is already server-minted,
already the idempotency key, already survives a lost reply, and already replays
rather than re-executes (`internal/service/operator.go:94`;
`internal/operator/store.go:391-426`). Make it the **commitment id**. Nothing
new has to be invented to make commitments addressable.

**The record — `CommitmentRecord`**, persisted by `operator.Store` beside the
existing state, carrying exactly the nine attributes SOW-87 demands and nothing
more: source provenance (the verified capture digest from
`OperatorCapturedSource.swift:27-29`), interpreted intent, outcome,
project/cost centre, acceptance conditions, deadline basis, dependencies,
budget envelope, escalation rules. Two field-level rules carry the doctrine
SOW-87 asked for:
- an explicit `date_basis: operator_committed | proposed` — so a proposed date
  can never be read as a commitment;
- an explicit `fact_basis: business_fact | interpreted_suggestion` — so an
  interpretation can never harden into a fact by being stored.

**Three additive fields, no behaviour change**: `project` on `SeatInstance`
(`schemas/relay.py:24`) and `project` + `commitment_id` on `ExecutionReceipt`
(`schemas/execution_receipt.py:62`). This closes G3 and is the smallest change
that makes budget attribution and N-Master addressing possible at all.

**The reservation, reusing the reservation pattern already proven for
identity.** `internal/lifecycle/admission_reservation.go` already reserves,
persists and releases — the shape is correct, only the quantity is wrong.
A `BudgetReservation` against a project envelope, taken **before** parallel
launch, released and reconciled on cancellation or seat replacement, and
reconciled against actuals afterwards. `ExecutionReceipt.usage.source`
(`provider | estimate | unknown`) already carries the estimate-vs-actual
distinction, and `ciusage`'s `UNKNOWN`-on-incomplete discipline is the right
precedent for refusing to assume zero. **Provider-reported cost is recorded as
provider-reported and never as an invoiced charge** — SOW-87's line, and the
receipt layer already has the vocabulary for it.

**What stays out of scope on purpose:** no change to the transport, the framing,
the capability model, the effect journal, the observe-before-effect ordering,
or `Coordinator.Recover()`'s refusal to resume. All of that is correct.

## 4 — Ownership, for the six capabilities named in the request

| Capability | State | Owner |
|---|---|---|
| Native intake / voice | **Exists and is strong** — dual-source capture, consent gate, content-verified bridge | **ZEO App**; app Principal decides, app Master sequences |
| Durable interpreted commitment | **Storage real, producer ABSENT (G1)** | **UNOWNED — needs a ruling.** Neither seat owns it today: the app captures, the runtime stores, nobody interprets |
| Project provisioning request | Exists as `project.provision` / `project.start` under the `operate` capability | **Runtime Master** |
| Deadline / budget admission | **Absent (G2)** — three unrelated partials, no ledger | **UNOWNED — needs a ruling.** Cross-cutting; cannot sit in one seat without a project spine (G3) |
| Status / review projection | Exists — `project.status`, `work.list`, `events.list`; SQLite projection is explicitly disposable | Shared: **Runtime** produces, **App** renders |
| Final effect receipts | **Strongest layer in the repo** — immutable, byte-compared, content-validated | **Runtime (delivery)**; App displays and re-polls |

Two of six are unowned, and they are the two the working-day demonstration
depends on most. **That is the finding this document exists to deliver.**

## 5 — Acceptance path, smallest falsifiable first

Ordered so each step can fail honestly and none depends on a capability that
does not yet exist.

1. **A1 — Contract lands as schema only.** `CommitmentRecord` plus the three
   additive fields. Acceptance: `make verify` green; a commitment round-trips
   through `operator.Store` and survives restart; a replayed `operation_id`
   returns the stored commitment without re-execution. *Purely computational —
   this one is fully gateable.*
2. **A2 — Reservation before parallel launch.** Take a reservation, launch two
   bounded scopes, cancel one, assert the reservation is released and
   reconciled. Acceptance: a test that fails if a cancelled scope keeps its
   reservation. **Blocked on G4** — two concurrent Masters cannot register
   today, so this step's prerequisite is a relay contract change, not app work.
3. **A3 — One interpreted commitment from a real captured source.** Requires
   G1's producer. Acceptance: source digest in the record matches the captured
   manifest; `fact_basis` and `date_basis` are populated and distinguishable.
4. **A4 — One live receipted effect.** The outstanding item from both
   `docs/operator-gateway-v1.md:107-109` and dogfood SOW-05:119-121: a real
   meeting, a real SSH hop between the two Macs, exactly one observed GitHub PR
   after a reconnect. **Acceptance here is a live run plus the Operator's
   perceptual verdict — there is no gate this seat can run for it, and I will
   not manufacture one.**

Steps 1 and 2 are mechanical and can be graded. Steps 3 and 4 cannot be graded
by any instrument I hold; 4 is an Operator checkpoint by doctrine.

## 6 — What I could not verify, stated rather than assumed

- **The Principal authority record.** PR 676 comment `5624837649`,
  `profrod-principal`, uid `325801611` — **unverified.** Every remote read from
  this seat except `gh api user` is refused
  (`seatprofile.action_remote_refused` / `tool_arguments_refused`). I verified
  only that bound commit `c648bf8f` is a real object readable from my tree and
  read SOW-86/87 at it. SOW-87 itself records that this commit's Git authorship
  is `matorclawson` — this seat's own account — so Git authorship cannot
  corroborate the Principal identity; only the comment can, and that is the read
  I cannot make. I state the boundary without changing any permission.
- **Live PR and release state** on `rodriveracom/zero-employee`: unknown, same
  refusal.
- **Whether SOW-87's `b50f553` differs from the deployed runtime** in ways
  beyond `SeatKind`: I read the installed runtime, not that commit.

## 7 — App-scope currency check

Every app-scoped stream is byte-identical between `master/zeoapp-repo1` and the
bound commit `c648bf8f`: `zeo-app-ada-2027` SOW-05, `zeo-operator-dogfood`
SOW-07, `zeo-app-experience-frontier` SOW-05, `zeo-release` SOW-18,
`zeo-console-app` SOW-08. Only `operator-runtime-restoration` advanced (29→87),
and that is the Runtime Master's stream. **The app queue is at current decided
state**; this proposal is not built on a stale picture.

## 8 — What this document does not do

It does not commission implementation, authorise a merge, transfer scope, seat
a role, or change a permission. G1, G2 and G4 each need a decision that is the
Principal's, not mine. Sequencing after those decisions is mine.
