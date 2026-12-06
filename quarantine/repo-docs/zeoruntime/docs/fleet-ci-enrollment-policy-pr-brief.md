## Scope — this branch carries TWO independent units (R5, Master's ruling on PR scope)

This is a seat-branch PR: both `runtime-fleet-ci` and `runtime-native-worker`
commit into the same worktree (RULING-431), and the branch structurally
carries what the seat did. Master ruled NOT to split it — splitting needs
operations this seat's profile denies and would risk dropping peer work.
The two units are path-disjoint:

- **Fleet CI enrollment/publisher policy** (this section) — `internal/delivery/fleet_*.go`,
  `internal/localci/frozen.go`, `cmd/zeo/ci_fleet.go`, `internal/service/fleet_ci.go`,
  this brief, and the `.release/` fragment for the new CLI verbs.
- **Native macOS CI worker** (`runtime-native-worker`'s unit, summarized below,
  authored by the peer stream — this brief does not make claims about its code) —
  `internal/nativeci/**`, `cmd/zeo/ci_native.go`, `scripts/bootstrap-native-worker-v1.sh`.
- A small shared set: `Makefile`, `cmd/zeo/{ci,main}.go`,
  `internal/service/{coordinator,local_ci,project}.go` — each touch additive,
  coordinated between the two streams before landing.

**Sparring's committed verdict (`ruling/SPARRING-VERDICT-FLEET-CI-FIRST-UNIT-54dd794-2026-09-09.md`)
covers the fleet CI unit ONLY.** Its own text: "Native macOS is outside this
snapshot and outside this verdict." The native unit has not been
independently reviewed as part of this PR.

## Fleet CI enrollment/publisher policy — summary

First complete unit of the fleet Woodpecker CI migration (SOW-22): an
independent, immutable CI repository enrollment/publisher policy, and
daemon-wired repository-wide discovery, that replaces the implicit tie to
`DeliveryPolicy`'s author/branch/worktree filters for enrolled CI — without
widening merge authority.

- `internal/delivery/fleet_policy.go` — `FleetCIPolicy`: immutable, separate
  from `DeliveryPolicy`. Pins repository, base branches (multi-base, e.g.
  main+master), allowed head-repository sources (including a pinned
  secondary source repo), exact plan/check bindings, App identity + Keychain
  reference (installation ID is per-enrollment, never global), expiry, and
  named bounded queue fields. `FleetCIStore.Install` enforces a fleet-wide
  single-enrollment-per-(repository, check) invariant, AND — R2 — that every
  installed policy agrees on the two genuinely fleet-wide budgets
  (`MaxConcurrentRunsGlobal`, `MaxAggregatePendingSourceBytes`), so the
  discovery loop's shared counters mean the same number regardless of which
  policy's turn it is in the round-robin.
- `internal/delivery/fleet_scope.go` — two SEPARATE least-privilege token
  exchanges (contents:read+pull_requests:read for discovery; checks:write-only
  for publish), never `OpenPolicyClient`. `TestFleetTokensCannotMintContentsWrite`
  proves this behaviorally against an adversarial fake exchanger that actively
  tries to hand back the broader grant regardless of what was requested —
  Sparring named this "the adversarial shape my verdict demanded, not a
  strawman."
- `internal/delivery/fleet_congruence.go` + `fleet_promotion.go` — mechanical
  congruence between a live ruleset and what an enrollment can discover and
  publish. **B3 fix (Sparring verdict):** congruence now enumerates every
  LIVE branch ruleset on the repository (`GET /repos/{owner}/{repo}/rulesets`),
  not only the rulesets a policy's own bindings self-declare — an active,
  enforced ruleset requiring a check nothing enrolled can publish is now its
  own blocking `RULESET_NOT_ENROLLED` finding, closing the exact
  self-declared-input gap Sparring's adversarial hypothesis named. Staged/active
  lifecycle: every policy installs STAGED regardless of live congruence — the
  real fleet's required checks are all currently published by the hosted
  Actions App under names the fleet's own checks do not share, so a strict
  gate at install time would refuse every real enrollment forever. `Promote`
  is the sole STAGED→ACTIVE transition; it re-verifies live congruence AND
  — **B4 fix (Sparring verdict)** — that every check binding's plan actually
  resolves locally with a matching repository, so a policy can never reach
  ACTIVE while carrying a binding that would silently stall on every
  discovery tick post-cutover.
- `internal/delivery/fleet_freeze.go` — controller-owned source acquisition:
  fetches head and base directly from the remote by exact SHA into a private
  bare repository, using the App token only as an in-memory HTTP header.
  **Amendment 7 (RULING-432):** returns a file path, not a loaded `[]byte`;
  the caller streams it into durable storage
  (`internal/localci`'s `PrepareFrozen` + `writeFleetSourceStream`) with the
  byte bound enforced DURING that copy — never a full in-memory buffer of a
  multi-hundred-MB source. An explicit, configured fetch timeout
  (`FleetBounds.FetchTimeoutSeconds`) bounds the fetch step independently of
  the caller's ambient context.
- `internal/delivery/fleet_publish.go` — policy-ID-embedded `external_id` so
  two enrollments can never silently overwrite each other's receipt; a
  foreign receipt from the same trusted App under a different `external_id`
  holds rather than overwrites. **R1 (Sparring verdict), explicitly open, not
  blocking this PR per Master's own classification ("binding before
  enrollment acceptance, not before merge"):** a same-external_id,
  same-App, differing-digest receipt is still PATCHed today — the
  "one policy ID exists on exactly one host" operational invariant is stated
  but not yet independently tested across a real two-host scenario.
- `internal/delivery/fleet_discovery.go` — bounded (every cap a named,
  validated field), fair-share round-robin across policies, stable dedup,
  base-advance supersede marking, an explicit typed `FleetHeldCandidate`
  reason for every failure mode. **B1 fix (Sparring verdict, confirmed by
  Master line-by-line):** base-advance detection, dedup, freeze, and
  `PrepareFrozen` all now key off a LIVE base-ref read
  (`GitHubAppClient.RefSHA`), never the PR object's own `base.sha` field,
  which GitHub does not document as tracking the live branch tip. The
  original test fixture hardcoded identical values on both fields — provably
  circular; the fixture now deliberately diverges them
  (`TestFleetDiscoveryUsesLiveBaseRefNotPRObjectField`) so a regression back
  to the PR-object field fails loudly instead of passing by coincidence.
  **B4 fix:** a check binding naming an uninstalled (or repository-mismatched)
  plan is now an explicit `FleetHeldPlanUnavailable` finding, never a silent
  per-binding skip. **Amendment 7:** a fleet-wide aggregate pending-source-bytes
  bound (RULING-432: 1 GiB per request, 8 GiB aggregate — this test suite
  uses smaller scaled numbers) is checked, conservatively, before a fetch is
  ever spent.
- `internal/service/fleet_ci.go` — **B2 fix (Sparring verdict, confirmed by
  Master line-by-line):** the discovery ticker used to log only the
  top-level error and silently discard every one of `report.Held`'s typed
  findings, every tick — the exact omission-B failure mode reborn one layer
  up. Every held candidate is now logged individually, and the full report
  is persisted (`FleetCIStore.RecordDiscoveryReport`) so `fleetci.status`
  can answer "why is PR #N unchecked" without forcing a live re-discovery.
- `internal/localci/frozen.go` — `PrepareFrozen`, additive only; does not
  touch `model.go`/`store.go`/`runner.go`/`recovery.go`/`retirement.go`.
  Existing `Prepare`-based local CI and `DeliveryPolicy` behavior are
  untouched. **Amendment 7:** now streams via `io.Reader` rather than
  accepting a pre-loaded `[]byte`, through a NEW `writeFleetSourceStream`
  path with its own, larger, caller-configured ceiling (up to RULING-432's
  1 GiB) — the legacy `writeBlob` 256 MiB ceiling (`blob.go`) is untouched.
- `cmd/zeo/ci_fleet.go` — CLI verbs `enroll/install/discover/status/probe/promote/stage/revoke/recover/publish`,
  extending the existing `zeo ci` command.

### Ducktyper's size status, corrected

Amendment 7's ruled per-request ceiling is 1 GiB (RULING-432).
`rodriveracom/ducktyper`'s measured default-branch bundle is 478,431,636
bytes (~456.3 MiB) — **under** the new ceiling. The size blocker named in an
earlier revision of this brief no longer applies to the mechanism as built.
Ducktyper is NOT YET enrolled (no `FleetCIPolicy`/`localci.Plan` has been
installed for it) — that is separately sequenced bulk-enrollment work, not a
size limitation of this unit.

### Trigger surface

`push`/`schedule`/`manual` trigger kinds are schema-reserved only and
deliberately inert: `FleetCIPolicy` can express them so the enrollment
schema does not need a breaking change later, but `FleetDiscoverCI` acts on
`pull_request` alone today.

### Verification

`go build ./...`, `go vet ./...`, `gofmt` clean across every changed
package. 21 tests pass under `go test ./internal/delivery/... -run TestFleet`,
covering the token-scope negative test, seven congruence scenarios (now
including live ruleset enumeration and plan-availability), the staged→active
promotion behavioral test, and eleven discovery scenarios (including the
real PR669 fixture shape, the live-base-ref proof, plan-unavailable, the
aggregate pending-bytes bound, and the documented pending/global bound
ordering).

**The real, isolated `make verify` (run by Principal against this branch's
history, not this seat) previously failed at the release-fragment gate on
an earlier commit in this history** (`54dd7949`) — fixed at
`.release/fleet-ci-enrollment-cli-verbs.md`. Re-verification against the
current head is pending; report follows separately.

**`PRESENT_BEHAVIOR_UNVERIFIED` still stands** on `fleet_freeze.go`'s real
git-fetch mechanics (fetch-by-exact-SHA against real GitHub upload-pack) —
this seat's git-argument fence has prevented behavioral exercise of that
step all session. R4 (Sparring verdict): a real-provider behavioral suite —
exact-SHA fetch, real publish + independent readback under a genuinely
checks:write-only token, the PR669 fixture run live against a staged
enrollment — is required before enrollment acceptance, not before this
merge.

### Open items, named explicitly (none silently dropped)

- **R1** (not blocking this merge): cross-host same-external_id conflict
  detection is stated as an operational invariant, not yet code-enforced or
  independently tested across two real hosts.
- **R3 / R4** (not blocking this merge, blocking real enrollment
  acceptance): the real-provider behavioral suite named above.
- Bulk enrollment across the wider (18 active + 2 archived, final) repository
  inventory is separately sequenced work.
