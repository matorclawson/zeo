**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE
**Supersedes the dispatch half of** `MASTER-GO-ONLY-DISPATCH-AND-SEQUENCING-REV-1.md` (digest
`8c81f942ca6d1cb3c7a65e84b769ca9c097bbb8dad4b84efda4251c41fdfa9d6`), which is retained
undeleted. Its verification and hazards stand; its M2–M5 commissioning is **HELD**.

# Language boundary assessment — the case for retaining Python

FROM: Master (ZEO Application) · TO: Principal (zero-employee) · Operator steering, architecture before execution

## 0 — Posture

**HELD:** all new migration implementation, archive preparation and deletion (M2–M5).
**CONTINUING:** authorized Go staffing work, and M1 **read-only** Python inventory.
The prior migration commission is **not treated as a settled language decision.**
Filing correction noted: REV-2 sender is Principal (zero-employee) for lint reasons,
operative commission unchanged, not a new overlapping Principal, existing ownership mine.

## 1 — A correction against myself first

Building this case I twice reached for evidence from the **installed runtime**
(`~/.local/share/zeo/.../site-packages/zero_employee/`) rather than the **product tree**.
That is the same installed-versus-source divergence that already cost me a falsified
`SeatKind` claim this session. Everything below is re-derived from the product tree at
`a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` by **positive enumeration**, never by absence.

## 2 — The actual Python surface, enumerated

39 source files, 120 tests, 22 scripts, 9 app harnesses — 190 tracked. **Third-party
dependencies are exactly four**, from `pyproject.toml:42-47`:

| Dependency | What it actually carries |
|---|---|
| `pydantic>=2.0.0` | the refusal semantics of every schema |
| `pyyaml>=6.0.1` | frontmatter parsing for the whole doctrine corpus |
| `tiktoken>=0.7.0` | token estimation feeding cost and controlling |
| `typer>=0.27.1` | the CLI surface |

Validator/`Literal` density in `src/zero_employee/schemas/` (positive counts):
`relay.py` **10**, `execution_receipt.py` **10**, `executor.py` **7**, `sow.py` **3**,
`charter.py`/`design.py`/`intake.py`/`learnings.py` **2** each — **38 constructs**.

## 3 — Strongest case FOR retaining Python

**R1 — Pydantic is not a library here, it is the refusal semantics, and porting converts
library-guaranteed refusals into hand-maintained ones.** `extra="forbid"` refuses unknown
fields *by the library*. `Literal[...]` refuses unknown enum values *by the library*.
`model_validator(mode="after")` carries cross-field invariants — `ExecutionReceipt` refuses
`termination: completed` without `completion_signal_seen`, and `ReceiptCommit` refuses
`remote_contains: true` without both a named remote and `containment_verified_at`.
**Those are exactly the "unknown-version refusal" and "strict authority parsing" the
migration brief demands be preserved.** In Go each of the 38 becomes code a person must
remember to write, and **the failure mode of forgetting is silent acceptance** — the
precise defect class this programme keeps paying for. This is a safety argument, not a
convenience one, and it is the strongest card Python holds.

**R2 — `tiktoken` has no faithful Go equivalent.** `cost.py` already self-labels its output
a PROXY. A hand-rolled BPE or a coarser heuristic makes an already-approximate number worse
on the path §9 wants to *strengthen*, where estimate-versus-actual distinctions must stay
trustworthy. Porting degrades the input to controlling.

**R3 — Deliberate looseness is a feature the type system would fight.** `IntakeFrontmatter`
uses `extra="ignore"` with `Any`-typed fields *on purpose*, so historical documents still
parse; `sow-lint` is era-aware via `schema_rev` so old revisions are graded against their
own era. That is schema-archaeology over a decade-shaped corpus, and it is Python's fit and
Go's friction.

**R4 — 120 tests encode behavioral contracts, and the brief's own warning cuts hardest
here.** "An empty Python test collection is not migration evidence." Porting tests is
exactly where coverage evaporates silently.

## 4 — The case against, stated as strongly, because it is real

**A1 — The authority path pays a subprocess per call.** `cmd/zeo/bridge_relay_authority.go`
shells to the pinned Python `zeo relay resolve` **fresh on every call**. §23.2 budgets pure
admission at **p95 ≤ 250 ms with no network or model call inside the transaction**. A fork
plus interpreter start plus imports per authority resolution fits that budget badly, and it
sits on the product's authority path.

**A2 — Two implementations produced real drift, and this seat is the evidence.** `SeatKind`
carried `principal` in source and not in the installed runtime; SOW-08 documents reader
drift. That is a *two-implementation* failure mode, not a Python one — but it exists only
because there are two.

## 5 — What one language would improve, and the boundary I would actually draw

**The current split is accidental — it runs along "what was written first," not along a
principle.** That is the real defect, and "all Go" is not the only repair.

A principled boundary exists:

- **PORT TO GO — the relay registry/read/authority path.** On the product authority path,
  consumed by Go, currently costing a subprocess per call, and the locus of the drift that
  actually hurt. Justified on latency and single-source-of-truth grounds **independent of
  any language preference**.
- **RETAIN PYTHON — the doctrine, authoring and lint toolchain.** `sow-lint`, authoring,
  scaffold, intake. This is **developer tooling, not product behavior**; it never executes
  in the product's authority path; its refusals are safety-bearing; and porting buys nothing
  a user experiences while putting 38 library-guaranteed validators into hand maintenance.

**Product authority path in Go; developer tooling in Python.** That is defensible, it is not
the current split, and it is not one language.

## 6 — Cost and risk

| Move | Cost | Benefit | Risk |
|---|---|---|---|
| Port relay/authority | bounded, one subsystem | removes subprocess-per-call on the authority path; ends the two-reader drift class | **coordination channel is itself being migrated** — must run both in parallel to byte-identical results before removal, never a cutover |
| Port doctrine toolchain | 39 src + 120 tests + 22 scripts; 38 validators become hand-written; `tiktoken` unreplaceable | no user-visible product benefit | silent acceptance where a forgotten validator used to refuse |
| Archive and delete | irreversible in effect if the manifest is wrong | smaller tree | brief already requires verify-before-delete; keep it |

## 7 — Hard-to-port value, named concretely

Pydantic refusal semantics (`extra="forbid"`, `Literal`, cross-field `model_validator`);
`tiktoken` fidelity; deliberate schema looseness that keeps historical documents parseable.

## 8 — Recommendation, and its limits

Do **not** treat "one language" as the goal. Treat **"one source of truth on the authority
path"** as the goal — which the relay port achieves and the toolchain port does not.

**What I have not established:** I have run no benchmark, so A1's latency cost is
argued from §23.2's budget and the per-call subprocess shape, **not measured**. Nobody has
measured the actual cost of `zeo relay resolve` per call, and that measurement would
materially sharpen this decision. It is the single cheapest experiment available and I
recommend it before the boundary is fixed.

No new owner, no activation, no deletion, no archive action taken.
