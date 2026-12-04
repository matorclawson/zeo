---
name: Educational 1.0 reboot
overview: Authorize the v1 educational reset in-repo without moving v0.7.0, then rebuild sovereign-agent on a dedicated branch as a Pydantic-only executable textbook. Store walking skeleton lands in Units 2–5 without Pulse; first proactive milestone is Unit 9. Chapters 0–7 complete in Unit 10; Chapters 8–12 land with the Unit 11 store expansion.
todos:
  - id: unit-0
    content: Land educational-reset ruling, v0.7 freeze/migration docs, removal manifest, resolved OQ-2/OQ-3 SOW metadata, and non-goals reversal on v1-educational
    status: completed
  - id: unit-1
    content: "Replace package skeleton: Python 3.14, pydantic-only runtime, argparse CLI, doctor, budget/dependency verifiers. Chapter 0 directory/narrative shell only; do not tag book-v1-ch00."
    status: completed
  - id: units-2-5
    content: Core plane plus store walking skeleton; Unit 5 slice is manually dispatched replenishment (no Pulse). Tag book-v1-ch00 when scripted first-success works.
    status: completed
  - id: unit-6
    content: Claude, Codex, and Cursor adapters with probed capabilities, offline fixtures, opt-in live smokes, and the corresponding chapter
    status: completed
  - id: units-7-9
    content: Workspaces, supervisor recovery/approvals; Unit 9 pulse/schedules/service is the first fully proactive milestone
    status: pending
  - id: unit-10
    content: Complete and verify Chapters 0–7; establish instructor-note and drift-verification machinery. Do not claim Chapters 8–12 exist.
    status: pending
  - id: unit-11
    content: Expand the Store; land Chapters 8–12 with inventory, sourcing, customer, economic, adversarial, and live-operation features; start the 30-day pilot
    status: pending
  - id: unit-12
    content: Finish the pilot, complete all curriculum verification, Andrea-profile soaks, provider smokes, and 1.0 release
    status: pending
isProject: false
---

# Sovereign Agent 1.0 educational reboot

Approved with sequencing amendments. Unit 5 is a manually dispatched store slice. Pulse and unprompted replenishment wait for Unit 9. Chapters 8–12 wait for the Unit 11 store expansion.

## Locked product decisions

- **1.x is an executable textbook**, not a smaller v0.7 fleet manager. Production destination is Zero Employee in Go. OQ-1 is already approved.
- **v0.7 public API ends at 0.x.** Pin path remains `pip install "sovereign-agent<1"`. Do not move, retag, or rewrite [`v0.7.0`](https://github.com/zeroemployeeorg/sovereign-agent).
- **OQ-2:** only `sovereign-agent`. No `sov` alias in 1.0.
- **OQ-3:** one runtime concept named **supervisor**. OS hosting uses **service** (`install` / `status` / `uninstall`). Teaching default is `sovereign-agent supervisor --watch`.
- **Runtime:** Python `>=3.14`, direct dependency **only** `pydantic>=2,<3`, stdlib `argparse` CLI.
- **Cursor** is a first-class adapter in 1.0. It does not exist in [`src/sovereign_agent/providers/`](src/sovereign_agent/providers/) today (Claude + Codex only).

## Current baseline (do not preserve in 1.x)

Inspected tree is v0.7.0: ~150 modules, 161 `__all__` names in [`src/sovereign_agent/__init__.py`](src/sovereign_agent/__init__.py), runtime deps ZeoCore / OpenAI / Typer / croniter / dateutil in [`pyproject.toml`](pyproject.toml), CI on Python 3.13 in [`.github/workflows/ci.yml`](.github/workflows/ci.yml). Five chapters still teach the v0.2 substrate ([`chapters/`](chapters/), [`tools/verify_chapter_drift.py`](tools/verify_chapter_drift.py)). [`docs/non-goals.md`](docs/non-goals.md) currently **forbids governance in this package**; that document is the first thing the reset must reverse, in the same change as the ruling.

Keep as **migration input / rewrite knowledge**, not as a compatibility surface: atomic file writes, JSONL traces, tickets/receipts/approvals, Claude/Codex CLI probe logic, seat/relay identity, local git worktrees.

## Delivery rule

Do not replace `main` in one commit. Cut `v1-educational` from current `main`. `main` stays the 0.7 line until Unit 12’s definition of done. Merge and publish `1.0` only after the store pilot proof pack exists.

Checkpoint tags (`book-v1-ch00` through `book-v1-ch12`) point to **commits**, not branches. Preserve those tagged commits in the eventual `main` ancestry. Do not maintain chapter-specific branches. Do not squash away tagged commits.

```mermaid
flowchart LR
    unit0[Unit0_ruling_and_freeze]
    unit1[Unit1_skeleton]
    slice[Units2to5_manual_store_slice]
    providers[Unit6_live_adapters]
    recover[Units7to8_workspaces_supervisor]
    pulse[Unit9_first_proactive_milestone]
    ch07[Unit10_chapters_0_to_7]
    store[Unit11_store_and_chapters_8_to_12]
    release[Unit12_pilot_soaks_and_10]
    unit0 --> unit1 --> slice --> providers --> recover --> pulse --> ch07 --> store --> release
```

Each implementation unit follows:

```text
implementation unit
→ corresponding chapter
→ runnable exercise
→ learner verification
→ checkpoint tag on the commit that made it runnable
```

Two distinct store milestones:

**Unit 5 offline slice (no Pulse):**

```text
sale → inventory signal persisted → manually dispatched replenishment SOW
→ Scripted Operator → evidence → Sparring → acceptance
```

**Unit 9 first fully proactive milestone:**

```text
sale → inventory signal → deterministic wake gate → pulse
→ replenishment work created without a human prompt
→ Scripted Operator → evidence → Sparring → acceptance
```

Do not imply that Unit 5 has proactive pulse behavior.

The walking skeleton (`Product`, `InventoryPosition`, `CashEntry`, transactional mutations, scripted sale, inventory signal, replenishment SOW) is introduced in Units 2–5. Unit 11 expands it; it does not create the store from nothing.

## Unit 0 (first repository action)

Land authorization so the corpus story and this repo agree. Runtime implementation of the new package must not start before this lands.

Files to add/update on `v1-educational` (docs-only; no new runtime modules):

- Binding ruling matching SOW §4 (educational reference, minimum governance, one dependency, 0.x compatibility ends, v0.7.0 immutable).
- Update [`docs/non-goals.md`](docs/non-goals.md) / [`CHANGELOG.md`](CHANGELOG.md) so “no governance in this package” is explicitly superseded for **1.x** (v0.7 line unchanged).
- [`docs/migration-v0.7-to-v1.md`](docs/migration-v0.7-to-v1.md): 1.0 is a new educational API; old users pin `<1`.
- Removal manifest from [`docs/public-api-v0.7.txt`](docs/public-api-v0.7.txt) plus top-level packages (`fleet`, `api`, `channels`, `voice`, `memory`, `capabilities`/ZeoCore, OpenAI client, Typer, croniter): retain / rewrite / drop.
- Maintenance note: 0.7 line is historical; do not extend it as the teaching product.
- SOW metadata recording OQ-2 and OQ-3 as resolved, plus the sequencing amendments above.

`sow_repo` is still TBD. Record the ruling in this work repo as the implementation-history source of truth. If a Zero Employee corpus path is provided later, file the same holdings there; do not block Unit 0 on that URL.

## Units 1–5: offline vertical slice plus store walking skeleton

Replace the package skeleton rather than wrapping v0.7.

Target layout (≤40 production modules, ≤6000 non-blank lines, ≤30 root exports), matching SOW §14:

[`src/sovereign_agent/`](src/sovereign_agent/) → `cli.py`, `models.py`, `ids.py`, `files.py`, `database.py`, `events.py`, `policy.py`, `governance.py`, `actors.py`, `relay.py`, `providers/{base,scripted}.py`, then later live adapters, `workspaces.py`, `execution.py`, `evidence.py`, `approvals.py`, `schedule.py`, `pulse.py`, `effects.py`, `supervisor.py`, `service.py`.

**Unit 1:** Python 3.14 metadata; `Requires-Dist` is only Pydantic; `scripts/verify_runtime_dependencies.py`; argparse `sovereign-agent --help` / `doctor`; clean-import test; size/export budget scripts. CI matrix moves to 3.14; drop ZeoCore compat job. May introduce the Chapter 0 directory and narrative shell. Do **not** tag `book-v1-ch00` in this unit.

**Unit 2:** Pydantic models from SOW §7 (`extra="forbid"`, schema versions, UTC, sortable IDs). SQLite WAL, FKs, forward-only migrations, append-only events. Governance projections via temp+fsync+replace. Introduce the smallest [`reference_organizations/store/`](reference_organizations/store/) walking skeleton: `Product`, `InventoryPosition`, `CashEntry`, and transactional inventory/cash mutations in the **same transaction** as the recording event. Scripted sale persists an inventory signal. That signal is not a pulse.

**Unit 3:** Outcomes, SOWs, rulings, evidence, acceptance. Pure transitions in `policy.py`. No-self-approval. Persistence:

> JSON/TOML is canonical for committed governance; SQLite is canonical for operational state; Markdown is generated.

CI checks Markdown projection drift against governance JSON. The walking skeleton gains a replenishment SOW bound to the store outcome. Dispatch remains explicit.

**Unit 4:** Actor TOML (`tomllib` read, tiny deterministic writer for `init`). Durable mailbox with claim leases. Actor instance IDs ≠ role ≠ provider.

**Unit 5:** `subprocess` argv arrays only. Scripted provider + `.sovereign-out/report.json` protocol. Timeouts, cancellation, malformed JSONL, invalid reports → failed receipts, never guessed success. Close the **manually dispatched** teachable loop:

sale → inventory signal persisted → manually dispatched replenishment SOW → Scripted Operator → evidence → Sparring → acceptance.

Tag `book-v1-ch00` here, on the commit where the scripted first-success experience actually works.

CLI surface to grow toward (no `sov`): `init`, `actor list`, `outcome new`, `plan`, `run`, `status`, `inbox`, `ruling decide`, `approval grant`, `verify`, `accept`, `workspace clean`, `demo`, `pulse …`, `supervisor --watch`, `service install|status|uninstall --user`, `graduate`, `doctor`. Pulse commands are not part of the Unit 5 teaching path.

## Units 6–9: providers, recovery, pulse

**Unit 6:** Rewrite Claude/Codex into the small `IntelligenceProvider` protocol (`probe` / `build_invocation` / `parse_event`). Add Cursor (`agent -p --output-format stream-json --workspace`). Capability claims come from live `--help`/status probes, fail-closed. Offline golden fixtures; opt-in live smokes never in default CI. Chapter 3 (actor is not a model) lands with this unit.

**Unit 7:** `temporary_directory`, `git_worktree`, `read_only_snapshot`. Promote vs dispose with manifests. Cleanup refuses unowned/dirty trees. Matching chapter and checkpoint.

**Unit 8:** Foreground supervisor loop (load → recover → claim → gate → one actor → validate → checks → receipt). Digest-bound approvals. Kill during a run never marks complete. Matching chapter and checkpoint. The supervisor may run assigned work; it does not yet create replenishment from a pulse.

**Unit 9:** Signals, `Every` / `DailyAt` / `OnEvent` (no croniter). Deterministic `should_wake` before any provider. Initiative 0–4; no self-expansion of authority. `PULSE_QUIET` is auditable and silent. macOS `launchd` generation for `service install --user` is explicit, prints paths, and uninstalls cleanly. Default CI must not mutate the host. Chapter 7 (the organization wakes up) lands here. This is the first fully proactive milestone: a persisted inventory signal plus the wake gate creates replenishment work without a new human prompt.

## Units 10–12: core book, store expansion, proof

**Unit 10:** Complete and verify **Chapters 0–7**. Establish instructor-note and drift-verification machinery (`scripts/verify_curriculum.py`). Do not say all chapters already exist. Chapters 8–12 cannot be complete before the Store is expanded.

**Unit 11:** Expand the walking skeleton into the complete simulated/shadow/live store (sourcing, customers, purchasing, pricing, fulfillment, connectors, adversarial scenarios). Land **Chapters 8–12** alongside those features. Start the 30-day pilot. Modes `simulated` / `shadow` / `live` with no skip from fixtures to live spend. External systems via JSON stdin/stdout connectors, not SDKs. Stay within ≤2500 extra non-blank lines, Pydantic/stdlib only.

**Unit 12:** Finish the pilot, complete all curriculum verification, conduct Andrea-profile teaching soaks, run provider smokes, audit the redacted proof pack, and release 1.0 only when SOW §21 is true.

## Naming and teaching vocabulary

| Thing | Canonical word |
| --- | --- |
| Package and CLI | `sovereign-agent` |
| Control loop | `supervisor` |
| Installed OS hosting | `service` |
| Proactive wake | `pulse` |
| Intelligence CLI | `provider` |
| Governed identity | `actor` |

Conceptually there is only one supervisor. `service` describes how that supervisor is hosted, not a different organizational component.

## Verification (definition of done, condensed)

- `python -m pytest -q` → 0 failures
- `python scripts/verify_curriculum.py` → 0
- `python scripts/verify_runtime_dependencies.py` → exactly pydantic
- `sovereign-agent demo store --mode simulated` → `ACCEPTED`
- Foreground supervisor and installed-service pulse tests: proactive governed work with durable receipts
- Timed Andrea quickstart: first accepted outcome within 10 minutes
- 30-day store pilot: redacted proof pack accepted

## Immediate next step

Unit 0 only. After Unit 0, report branch, commit, files, ruling holdings, OQ-2/OQ-3, verification, and confirmation that no runtime source changed. Do not start Unit 1 until that report is accepted.
