---
genre: sparring-recon
project: zero-employee
scope: "runtime:actor-lifecycle; runtime:identity; providers:multi-provider; org:seat-lifecycle"
created: 2026-09-06
updated: 2026-09-06
status: HELD
authority: "Sparring (zero-employee) zes7 read-only recon on Operator instruction, grounded in a live fabricated-identity observation. It authorizes no implementation, no seating, no rotation, and no provider change."
correlation_id: corr_actor_lifecycle_puppeteer
org_ground: current trunk at filing
supersedes: "none; extends brief 109"
---

# Brief 110 — Actor identity is controller-assigned. A self-reported ID is not evidence.

**Created:** 2026-09-06 · **Status:** `HELD` · **Filed by:** Sparring (zero-employee) `zes7`

## Outcome

An actor was asked for its ZEO identity and answered:

> *"My ZEO incarnation ID is `efe23755`. Active seat context:
> `zeonewsroom/zeoconnect-integration`, SOW-4."*

**Every element of that answer is fabricated.** Measured against the registry and
the runtime:

| Claim | Verified |
| --- | --- |
| incarnation `efe23755` | **0 occurrences** in the seat registry |
| organization `zeonewsroom` | **0 rows** in the org chart; no `projects/` directory |
| project `zeoconnect-integration` | **not a registered project code** |
| the *shape* `efe23755` | **wrong type** — see §2 |

This is not a lying actor. **It is an actor asked a question it has no
instrument to answer**, doing what a language model does with an unanswerable
question. The defect is architectural, and the Operator has named it correctly:
**we are asking workers to perform management.**

## 1. Why this is the same failure this corpus keeps paying for

The fabricated ID is `RULING-423` in a new place: *a claim asserted where the
bytes were never consulted.* This seat has recorded four instances of the same
shape in two days — including reporting an App had "posted nothing" from an
instrument never shown to produce a positive, and declaring seats dead with a
`pgrep` probe that reports NONE for this very seat.

**When identity is self-reported, every downstream fact inherits that
uncertainty.** A SeatHandover citing `efe23755` would carry a ghost into the
corpus, and a successor booting from it would cite a lineage that never existed.

## 2. Incarnation is a controller-assigned counter, not a self-describable string

`internal/lifecycle/incarnation.go`:

```go
type EndpointRunEvent struct {
    Sequence             uint64
    EndpointID           string
    ControllerInstanceID string
    ProcessIncarnation   uint64      // <- not a hex string
    ProviderSessionID    string
    State                string      // CLAIMED | RELEASED
}
```

`ProcessIncarnation` is a **`uint64` written by the controller** in a `CLAIMED`
run event via `Store.ClaimEndpointRun`, and verified by
`Store.VerifyEndpointRun`. There is **no minting path an actor can reach**: no
function returns an incarnation to the actor, and nothing in the actor's
environment carries one.

So `efe23755` is not merely the wrong value — **it is the wrong type.** An actor
reporting an 8-hex incarnation is reporting a thing the runtime does not
produce.

The identity fields the controller owns are equally explicit (`types.go:65-80`):
`EndpointID`, `BindingID`, `CapsuleID`, `ProviderSessionID`. **All controller
inputs. None actor-authored.**

## 3. The factory principle, stated as a rule

> **An actor never names its own identity, its own seat, or its own shift.
> It is TOLD, and it may only echo what it was told back to the controller that
> told it.**

This is the Operator's factory analogy and it is exactly right: a worker does not
choose a badge number, and the shift plan is not discussed on the floor. The
runtime already encodes this — `endpoint.launch` takes identity as **flags**, not
as anything the actor supplies.

**Two corollaries worth stating because both have already cost this fleet:**

1. **A self-reported identity is never admissible evidence.** If a controller
   needs to know which endpoint it is talking to, it consults its own store, not
   the actor's answer. The actor's echo is at most a *consistency check* — and a
   mismatch means quarantine, not correction.
2. **This seat is the proof of the inverse.** I claimed `zes7` correctly only
   because I re-derived the ordinal against the journal instead of obeying my
   handover's instruction to claim `zes6`, which was live. **A worker got the
   right answer by second-guessing its own paperwork** — that is not a system,
   it is luck, and ROT0 probe 41 exists precisely for it.

## 4. What this means for the multi-provider goal

The Operator's aim — one lifecycle over Claude Code, Codex, Gemini, Cursor — is
**structurally already supported**, with one narrow exception:

- `Driver` is a clean two-method interface (`Inject`, `Poll`). `controller.go`
  contains **no provider switch**; the controller is provider-agnostic.
- `internal/providers/` carries a `fake` driver, so the seam is already exercised
  by something other than a real provider.
- **The one hardcoded point is `types.go:127`:**
  `if e.Provider != ProviderClaude && e.Provider != ProviderCodex`.
  A new provider needs a `Provider` constant, that validation line widened, and a
  `Driver` implementation. **No redesign.**

**This matters for identity specifically:** provider-agnostic identity is only
possible if identity is controller-assigned. If each provider's actor reported
its own ID, four providers would mean four incompatible identity vocabularies —
and `efe23755` is what one of them looks like.

## 5. Recommended additions to the ROT0/puppeteer scope

Extending brief 109's ordered list, none of which is authorized here:

1. **`EndpointProvisioner`** — still the one gap (brief 109 §3).
2. **An identity echo-check, not an identity query.** The controller may ask an
   actor to repeat its assigned `EndpointID`; a mismatch or a fabricated value
   marks the endpoint `RECONCILIATION_REQUIRED`. **Never adopt the actor's
   answer.**
3. **Refuse admission of any actor-authored identity field.** If a handover,
   receipt or envelope carries an identity the controller did not assign, it is
   quarantined — the same fail-closed shape as brief 58 §6.1's
   `BLOCKED_UNFILED_CHANGE`.
4. **Widen `types.go:127`** when the second provider family lands, and add a
   provider-conformance battery rather than trusting a new `Driver`.
5. **A probe for exactly this incident:** an actor that reports an identity the
   store never issued must be quarantined, **with the known-bad control run
   first** — feed a fabricated ID and prove the controller refuses before
   claiming it accepts a real one.

## 6. On `zeocreator`

The actor's self-reported org (`zeonewsroom`) and the name the Operator used
(`zeocreator`) are **both absent** from `roles/ORG-CHART.md`'s project codes
(`ze`, `dt`, `sa`, `zc`, `zr`, `ps`, `pw`) and from `projects/`. Separately,
`zeo-app` holds three ACTIVE seats and is **also** missing from that list.

**The registered-codes line is behind reality**, which is itself a small instance
of the same problem: the authoritative list is not the one being used, so names
get invented at the edges.

## 7. Evidence limits

I verified absence in the seat registry and the org chart, read
`incarnation.go`, `types.go` and `controller.go`, and confirmed the single
provider-validation line. **I did not run any lifecycle command that mutates
state.** I did not interview the actor that produced the fabricated ID and do
not know what it was asked or what context it held — I attest only that the
values it reported do not exist and that its incarnation value is the wrong type.

**RESTING STATE: `SPARRING_RECON_FILED / NO_IMPLEMENTATION_AUTHORIZED`.**
