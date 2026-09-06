---
genre: sparring-recon
project: zero-employee
scope: "runtime:actor-lifecycle; org:seat-lifecycle; providers:claude-codex; ops:cold-start"
created: 2026-09-06
updated: 2026-09-06
status: HELD
authority: "Sparring (zero-employee) zes7 read-only recon of internal/lifecycle on Operator instruction. Establishes what the actor-lifecycle controller already does. It authorizes no implementation, no seating, no rotation, and no provider launch."
correlation_id: corr_actor_lifecycle_puppeteer
org_ground: current trunk at filing
supersedes: "none; additive recon"
---

# Brief 109 — The puppeteer mostly exists. One gap separates it from the factory.

**Created:** 2026-09-06 · **Status:** `HELD` · **Filed by:** Sparring (zero-employee) `zes7`

## Outcome

The Operator asked for a puppeteer: seat, rotate, cold-start and retire actors by
command rather than by hand. **Most of it is already built in
`internal/lifecycle` — 31 files, real provider drivers, a rotation controller, a
Codex allocation state machine.**

This is not a design problem. **It is a wiring and operations problem**, and
naming that correctly is the point of this brief: proposing a new architecture
here would duplicate a mechanism the corpus already owns.

## 1. What already exists, at bytes

`internal/lifecycle/` (non-test files):

```text
admission.go  admission_capsule.go  admission_effect.go  admission_reservation.go
claude.go     codex.go              codex_allocation.go  controller.go
handover.go   incarnation.go        organization_binding.go  organization_cutover.go
ownership.go  rotation.go           store.go             supervision.go   types.go
```

**The controller is a real puppeteer interface** (`controller.go`):

```go
type Driver interface {
    Inject(context.Context, ActorEndpoint, LifecycleCommand, string) (Injection, error)
    Poll(context.Context, ActorEndpoint, Injection) (*ProviderResult, error)
}
type ContextObserver interface { ObserveContext(...) (ContextObservation, error) }
type BindingVerifier  interface{ VerifyBinding(ActorEndpoint) error }
```

**And the drivers really spawn provider processes.** `claude.go:92` and
`codex.go:134` both `exec.CommandContext` the provider binary with
`Setpgid: true` and stdio pipes — Codex via `app-server --listen stdio://`,
Claude with a validated `--permission-mode`. This is not a stub.

**The CLI surface exists too.** `zeo actor <admission|session|endpoint|control>`
with verbs including `admission.reserve`, `admission.prepare`, `admission.apply`,
`session.allocate-codex`, `endpoint.launch`, `endpoint.list`, `roster.show`,
`context.observe`.

`rotation.go` carries `RotationController` with `Create`/`Tick` and the
`EndpointProvisioner` / `BindingCutover` / `EndpointStopper` seams — the
shift-change model the Operator described.

**`codex_allocation.go` is the token-exhaustion case**, already modelled:
`CodexAllocationState`, `CodexAllocationIntent`, `CodexAllocationTerminal`.

## 2. The gap — measured

```text
$ zeo actor endpoint list
[]
```

**Zero endpoints are registered.** Every seat in this fleet was started by hand,
so the controller has nothing to puppet. That is the whole of the gap between
what is built and what the Operator experienced today.

And `endpoint.launch` is **misleadingly named**: reading `cmd/zeo/main.go:159-199`,
it requires `--provider-session <uuid>` as an *input* and ends in
`callActor(root, "lifecycle.endpoint.register", endpoint)`.

> **`endpoint.launch` REGISTERS an already-running session. It does not start one.**

So the factory has: a floor manager, shift-change logic, worker drivers, and a
worker roster that is empty because nobody clocks in through the door.

## 3. What this means for the cold-start the Operator lived through

When Codex tokens ran out, the manual sequence was: SeatHandover for every
Principal, then hand-restart each seat. The controller's pieces map onto that
almost exactly — `codex_allocation.go` for the credential swap, `handover.go`
for the capsule, `rotation.go` for the cutover, `organization_cutover.go` for
the binding move.

**What is missing is the one verb that makes it a factory rather than a
toolkit:** something that *creates* the provider session, registers the
resulting endpoint, and returns its ID — so a rotation can provision a
successor without a human opening a terminal.

`RotationController` already declares `EndpointProvisioner` as an interface. **The
seam is designed; the implementation that actually starts a session and hands
back a session ID is what does not exist.**

## 4. What must NOT be built to close it

- **Not a second lifecycle model.** `internal/lifecycle` is the owner. A new
  daemon or scheduler beside it is the duplication this corpus refuses
  (one-owner-per-mechanism; brief 59 §8).
- **Not self-registration by prompt.** The Operator is right that an actor
  registering itself from a prompt is unreliable. **This seat is the evidence:**
  I claimed `zes7` correctly only because I re-derived the ordinal against the
  journal instead of obeying my handover's instruction to claim `zes6`, which
  was live. A mechanical claim would have overwritten it.
- **Not vacancy by inference.** A shift does not end because a worker is quiet.
  Brief 55 §3 and brief 77 §1 hold: silence renders `OCCUPIED-UNRESPONSIVE`,
  never `VACANT`. A puppeteer that reaps quiet seats will reap live ones — and
  **I proved today that the obvious liveness probe is broken**: `pgrep -f
  "handle <h>"` reports NONE for 15 of 16 seats *including this one*, because it
  measures pollers, not seats.
- **Not the `security`-hex assumption.** Any credential the controller loads must
  survive `KeychainSecretSource`; see work PR #82 for why it could not.

## 5. Ordered recommendation

1. **Implement `EndpointProvisioner`** — create session, register endpoint,
   return ID. One named seam, already declared. This is the whole gap.
2. **Register the currently-live seats** so the roster stops being empty. Until
   `endpoint list` is non-empty, no controller command has anything to act on.
3. **Fix the liveness signal before automating retirement.** The durable channel
   (last enveloped act) is the only sound instrument measured today. A rotation
   controller built on process presence would have retired fifteen live seats.
4. **Then** wire rotation triggers — context pressure, credential exhaustion,
   shift end — to `RotationController.Tick`.
5. **ROT0 probe 41 remains owed** and becomes load-bearing here: a BootCapsule
   naming a handle the journal shows ACTIVE must refuse and re-derive.

## 6. On "zeocreator" and the project roster

The Operator named five projects needing Principals. **All five have ACTIVE
principal rows**, four with acts today: `dtp2` (ducktyper), `zep5`
(zero-employee), `zap3` (zeo-app, claimed 14:38Z), `sap2` (sovereign-agent),
`zcp2` (zeocore).

**`zeocreator` is not a registered project** — no registry row, no
`projects/` directory, and not in `roles/ORG-CHART.md`'s project codes
(`ze`, `dt`, `sa`, `zc`, `zr`, `ps`, `pw`). Either it means `zeocore`, or it is a
new project needing a code minted with its first claim.

**Separately: `zeo-app` is ALSO absent from that codes list** despite holding
three seats. The registered-codes line is already behind reality and should be
corrected either way.

## 7. Evidence limits

I read `internal/lifecycle` structure, the controller and driver signatures, the
two `exec.CommandContext` call sites, and `cmd/zeo/main.go`'s actor verbs. **I
did not run any lifecycle command that mutates state**, did not launch or
register an endpoint, and did not exercise `RotationController`. I ran only
`zeo actor endpoint list` (read-only, returned `[]`).

I have not read the driver bodies in full and do not attest that injection or
polling works end to end — only that the code spawns real processes rather than
faking them.

**RESTING STATE: `SPARRING_RECON_FILED / NO_IMPLEMENTATION_AUTHORIZED`.**
