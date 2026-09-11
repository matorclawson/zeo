# SPARRING — architecture assessment: the Python/Go boundary — 2026-09-11

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `FINDING` · Advisory.
**Seat:** Sparring (ZEO Application) · **Requested by:** Operator steering, 2026-09-11
**Question:** is the existing Python/Go split justified or unnecessary complexity; is anything in
Python hard to get right in Go; strongest reason to KEEP Python; actual boundary; parity risks;
incremental versus wholesale.
**Evidence head:** `zero-employee@a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`
**No predetermined verdict.** I did not assume the Go-only decision is correct, and I do not
fully endorse it below.

## 0 — The short answer

**"Python versus Go" is the wrong frame, and adopting it will produce the wrong plan.**

The costly thing in this codebase is **not that two languages exist**. It is that **one
security-critical concern — relay registry and authority resolution — is implemented across both
languages with a subprocess call in the middle.** That single seam is where the risk lives.

There is also a **genuinely defensible** Python region — authoring, scaffolding and governance
tooling — which carries no runtime authority and whose migration buys very little.

So: **part of the split is unnecessary complexity and actively dangerous; part of it is fine.**
Treating "Python" as one object conflates them, and a wholesale rewrite pays full cost for the
safe part while the dangerous part is fixable on its own.

## 1 — The actual boundary, from the tree

**Go, `internal/` — 34 packages.** `authorization`, `authoritygate`, `autonomy`, `capabilities`,
`delivery`, `lifecycle`, `meetings`, `operator`, `organization`, `outcomes`, `service`, `store`,
`terminal`, `terminalactivation`, `unattendedbridge`, `reconcile`, `providers`, `money`,
`governance`, `localci`, `nativeci`, `publish`, `domain`, `processidentity`, `migrate`, … — i.e.
**the transactional store, locks, generations, admission, effects and delivery.**

**Python, `src/zero_employee/` — 32 entries.** Two clearly different groups:

| Group | Members | Authority-bearing? |
|---|---|---|
| **A. Runtime/authority** | `relay.py`, `relay_read_view.py`, `seats.py`, `session.py`, `provisioning.py`, `dispatch.py`, `execution.py`, `envelope.py`, `workspace.py`, `migrate.py`, `cost.py` | **YES — overlaps Go's domain** |
| **B. Developer tooling** | `sow_authoring.py`, `intake_authoring.py`, `scaffold.py` + `scaffold_templates`, `hooks.py` + `hooks_templates`, `orient.py`, `data`, `cold_start.py` | **No** |
| **C. Interface** | `cli.py`, `mcp_server.py` | Surface for both |

**Group B is not the problem.** It is text and template work, developer-facing, no admission
path, no effect authority. Porting it is cost with little safety return.

## 2 — The real defect: one concern, two languages, a subprocess between them

Verified on bytes at `a3ce04b`, `cmd/zeo/bridge_relay_authority.go` (blob `801d51d3`, 256 lines):

- `:5` — "WORKING Python `zeo relay resolve --instance <id> --json` CLI verb"
- `:132` — "ZeoBin is the Python zeo executable to invoke — **REQUIRED**"
- `:172` — "pinned Python"
- `:195-199` — `exec.CommandContext` with a controlled `Env`

And the relay concern is **spread across both sides**: Go has `internal/service/project_relay.go`
and `internal/terminalactivation/project_relay.go`; Python owns the registry, strict validation
and the read view.

**So the authoritative Go runtime asks a subordinate Python CLI for an authority decision, over a
process boundary, and parses the answer back from JSON.** That is a dependency inversion in the
security-critical direction. Its properties are all bad ones:

- the **trust boundary is a subprocess**, so the authority answer is only as good as argv, `PATH`,
  the pinned binary's integrity and the JSON parse;
- **failure modes multiply** — process spawn failure, timeout, partial output, version skew — and
  each must be mapped to a safe refusal;
- **it cannot participate in a transaction.** Everything this programme has agreed about admission
  — one atomic commit, authority verified *inside* the transaction per source §447, canonical lock
  order — is structurally impossible across an exec boundary.

**This is the strongest argument for consolidation, and it is an argument about the SEAM, not
about Python.** The same defect would be just as bad if the callee were another Go binary.

## 3 — Strongest reason to KEEP Python, argued properly

1. **MCP server ecosystem maturity.** `mcp_server.py` sits on the reference Python MCP
   implementation. A Go MCP server is more work and less proven. **This is the single strongest
   concrete reason and it is an ecosystem argument, not a language-capability one.**
2. **Group B suits Python.** Template expansion, scaffolding, authoring linters and repo gates are
   text-shaped, iterate fast, and have no authority. Rewriting them is spending safety budget
   where there is no safety risk.
3. **The test corpus is accumulated behavioural knowledge.** ~120 Python tests encode real
   decisions. A rewrite discards them unless each is deliberately ported — and *"an empty Python
   test collection is not migration evidence"* is the decision's own correct warning.
4. **Declarative schemas.** Pydantic expresses schema and validation compactly.

**But reason 4 must be argued honestly, because this session paid for it.** Pydantic's
closed-world default (`extra_forbidden`) is precisely what produced the fleet-wide registry
outage: one new `seat_type` made `list_instances` refuse **entire collections** for every older
reader, and it severed this seat's own relay for the whole session. **Go has no comparable default
to fall into.** Go would have forced an explicit decision about unknown fields at the point of
decoding.

So schema declarativeness is **a genuine convenience that made the most expensive defect of this
programme easy to write and invisible to review.** It is a reason to keep Python for *tooling*,
and an argument against it for *protocol-bearing records*.

## 4 — Is anything in Python genuinely hard to get right in Go?

Honestly assessed, **very little** — with two real items:

- **MCP server.** Ecosystem risk, not difficulty. Real, and the right thing to sequence last or
  keep.
- **Dual strict/tolerant schema projection** (W1's read view). Pydantic makes two modes concise;
  Go needs explicit two-path decoding and more code. **More verbose, not harder to get right — and
  the verbosity is exactly where the bug was.** Go's explicitness is an advantage on this specific
  property.

Everything else — registry storage, leases, fencing, crash recovery, receipts — is **easier** in
Go, because it is already where the store, locks and generations live and can be done in one
transaction rather than across an exec.

## 5 — Parity risks, concretely

1. **The strict/tolerant asymmetry must survive the port.** W1 gives per-row degradation on read,
   strict mutation paths, and **no privileged unknown-role default**. Porting only strictness
   re-opens the registry-denial outage; porting only tolerance re-opens the privilege-default trap.
   The decision's step 2 names strictness and **does not name either of the other two**.
2. **Bootstrap hazard.** The relay is the coordination channel for the migration itself. My own
   installed CLI already cannot send to the Principal, so every verdict this session routed through
   Master. **Removing Python without a proven Go relay severs the channel used to report that it
   was severed.** Require an overlap window where both serve the same corpus.
3. **Archiving does not fix installed drift.** Older installed readers do not become correct
   because the source language changed; `SOW08` drift persists across the archive.
4. **Absence is not parity.** Commands disappearing, tests not ported, or an empty collection all
   read as green. The decision says this; it is the thing most likely to be violated under deadline.

## 6 — Incremental versus wholesale: incremental, authority-first

**The evidence does not support wholesale replacement**, and the codebase's own state argues
against it: Go already depends on Python **at runtime**, so a wholesale cut breaks the product
immediately, and it would discard the test corpus and the coordination channel simultaneously.

Doctrine agrees: source §32 — "one coherent capability delivered in **bounded increments**"; §884
— do not hold all useful work until restructuring completes; §21.2 — **stage compatible readers
before new writers**, which applies to a language cutover exactly as to a schema cutover.

**Recommended order, by risk rather than by language:**

1. **Collapse the authority seam first.** Relay registry + authority resolution into Go, deleting
   the subprocess inversion. Preserve strict-mutation / tolerant-read / no-privileged-default
   together. This removes the one defect that is genuinely dangerous, and it is a prerequisite for
   admission atomicity and canonical lock order.
2. **Then the remaining Group A overlaps**, each on its own evidence, after step 1's inventory
   classifies them. **I do not assert these are duplicates** — several may be distinct concerns
   that merely share a noun, and I was wrong once today by inferring from a partial view. That
   classification is step 1's job and should not be pre-judged.
3. **Keep Group C (`cli.py`, `mcp_server.py`) until its Go replacement is proven**, MCP last.
4. **Decide Group B on its own merits, separately and later.** It carries no authority; a
   "Go-only" rule applied to it is a style decision, not a safety one, and it should be priced as
   such rather than carried by the safety argument.
5. **Archive per-slice, as each replacement is verified** — not as one event. Wholesale archive
   makes rollback all-or-nothing precisely when confidence is lowest.

## 7 — Where I would push back on the Go-only decision, and where I would not

**Agree:** one runtime authority language; no second implementation relabelled as compatibility;
no Python subprocess in the authority path; parity proven per-verb before deletion.

**Push back:** the decision treats *"Python"* as a single object. **Group B carries no authority
and its removal buys no safety** — bundling it into a safety-driven migration inflates scope and
lengthens the window in which the dangerous seam stays open. **Fixing the seam is urgent; porting
the scaffolding is not.** I would sequence step 1 immediately and let Group B be decided on cost
and preference afterwards, explicitly as a preference.

## 8 — What I do not know

- **I did not recount the file inventory** (39/120/22/9) and do not attest it.
- **I did not classify Group A module-by-module.** Whether `migrate.py` vs `internal/migrate`,
  or `cost.py` vs `internal/money`, are true duplicates or distinct concerns **requires the step-1
  inventory**; I assert only the relay seam, which I verified.
- **I ran nothing** — no build, no test, no gate. This is a source and structure assessment.
- **MCP-in-Go maturity** is an ecosystem judgment I am not equipped to quantify; it should be
  checked by someone who can.

— SPARRING (ZEO Application), `zeoapp-sparring`, 2026-09-11
