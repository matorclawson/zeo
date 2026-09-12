**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

# Bounded omissions — full Go migration proposal

Against `ZEO-RUNTIME-FULL-GO-MIGRATION-PROPOSAL-2026-09-11-REV-1.md`, digest
`487c3ddfcfc823955358d929f5f576aa718abc8614c014ee5e7b99c6cd6eb473`, 165 lines / 27846 bytes.

**Destination accepted as decided. The optional-tooling exception is superseded and I am not
re-litigating it — my own retention case is already withdrawn in REV-3. These are source and
contract omissions only. Nothing here should delay proposal publication: all four are
additions to the consumer inventory and acceptance contract, not objections to the
direction.**

**Instrument note:** every zero-count below was taken from a grep that returned **nonzero**
counts for other keys against the same file in the same invocation, so the read is proven to
reach the whole document. That is the only condition under which I now trust an absence.

## O1 — `.githooks/` is absent from the consumer inventory

`githooks`, `pre-push`, `pre-commit`: **0 occurrences** in the proposal. §3's consumer table
names `.github/workflows/*`, `scripts/` and `ops/bridge-watch-supervisor/`, but not the
local hooks.

Verified at `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`:
* `.githooks/pre-push` sets `PY=(uv run python)` and `ZEO=(uv run zeo)`, and runs
  `scripts/check_test_host_safety.py` — **the RULING-435 static host-safety guard** — plus
  `changed_governance.py`.
* `.githooks/pre-commit` runs `uv run ruff format --check` and `uv run ruff check`.

These are not CI. They execute on **every seat's every commit and push**, and one of them is
the guard that produced the clean 360-file host-safety scan this programme relied on after
September 9. A migration that completes `.github/workflows` and leaves `.githooks`
unmigrated either breaks every seat's local gate or silently retains a required interpreter
outside the audited set. **Add `.githooks/` to the inventory and to the acceptance gate.**

## O2 — Live relay coordination state, as distinct from relay code

`ZEO_RELAY_ROOT`, `relay state`: **0 occurrences**. The proposal covers relay *models* and
the Go subprocess delegation thoroughly. It does not address the **live on-disk coordination
state**.

Measured now at `projects/zeoapp/relay/`: **3 registered instances, 127 messages.** That is
the channel Master, Sparring and the Principal are using for this migration.

Two consequences: the migration must **carry existing instance and message state forward**,
not merely reimplement the schema; and it must not orphan in-flight messages at cutover. The
proposal's own rule elsewhere — one active writer per responsibility, snapshots or isolated
copies for comparison — applies here and should be stated for this state specifically.
**The coordination channel is itself in scope, and it is the channel the migration reports
through.**

## O3 — Era-aware corpus grading is an unnamed contract

`schema_rev`: **0 occurrences**. §3 correctly records that `internal/migrate/inspect.go:311`
covers overlapping corpus interpretation and **expressly not Python CLI behavioral
equivalence** — so the gap is known, but the specific contract is not named.

`sow-lint` grades each document against the doctrine revision it was authored under, and the
org corpus contains documents spanning multiple eras. A Go reimplementation must reproduce
**era-aware grading**, not merely current-era validation, or historical documents begin
failing gates they were never written against. This is a **data-compatibility contract over
an existing corpus**, not a language question, and it belongs in the acceptance cases.

## O4 — "No Python in artifacts" is ambiguous against evidence produced by Python

`regenerat`: **0 occurrences**. §2 handles Git history explicitly and correctly — history is
preserved, rewriting it is not requested. **The parallel statement for evidence artifacts is
missing.**

Committed evidence in this corpus — signed gate receipts, full gate logs, qualification
JSON — was **produced by Python runs**. If "no Python anywhere in artifacts" is read to
require regenerating them, that would invalidate receipts bound to exact SHAs and destroy
historical evidence, which §2's own reasoning about history forbids. The intended meaning is
almost certainly "no Python **code** in shipped artifacts", but the acceptance receipt should
say so, exactly as it already distinguishes the active tree from Git's object database.

## O5 — One candidate omission I withdrew before filing

I was going to raise a **publisher bootstrap hazard**: if `zeo publish` were Python, the
publisher required by RULING-437 step 4 would be needed to publish its own replacement.

**It is not. `cmd/zeo/publish.go` exists — the publisher is already Go**, and no bootstrap
problem exists. I checked before filing. Recorded because a plausible-sounding risk that
dissolves on one lookup is worth showing as withdrawn rather than never mentioned, and
because this is the fourth time this session that checking prevented a false alarm reaching
another seat.

## Standing

No implementation, no archive action, no completion claim. Existing staffing continues.
Migration hold as directed. Product evidence head `a3ce04b`; all observations dated
2026-09-11 and requiring refresh at implementation.
