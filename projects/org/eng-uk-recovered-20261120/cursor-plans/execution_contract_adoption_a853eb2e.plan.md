---
name: Execution contract adoption
overview: "Implement the Sparring ruling’s A1–A6 seam in this Python package: a glossary, capability/receipt schemas, an optional evidence adapter, git-backed unattended-dispatch safety, and durable non-goal/release receipts — without embedding Sandcastle or a sandbox engine."
todos:
  - id: a1-glossary
    content: "A1: CONTEXT.md + tests/test_context_glossary.py + README pointer"
    status: completed
  - id: a2-capabilities
    content: "A2: ExecutorCapabilities Pydantic schema + dishonest-combination tests"
    status: completed
  - id: a3-receipts
    content: "A3: ExecutionReceipt JSON schema, termination fixtures, zeo execution validate/import, optional corpus walk"
    status: completed
  - id: a4-adapter
    content: "A4: ExecutionEvidenceAdapter protocol, lazy Sandcastle fixture adapter, Node-free core suite check"
    status: completed
  - id: a5-dispatch
    content: "A5: threat model doc + git-backed ownership/refusal/lease protocol + integration tests"
    status: completed
  - id: a6-receipts-process
    content: "A6: docs/non-goals R1-R7 + .release fragments + CI public-surface gate"
    status: completed
isProject: false
---

# Adopt Sandcastle execution contracts (A1–A6)

**Verdict in this repo:** implement the typed, receipt-bearing **evidence seam**. Do not add Docker/Podman/Daytona, agent subprocess orchestration, session-file search, or GitHub agent workflows (R1, R4, R7).

This repository is the **product** (`zero-employee` 0.7.0). It is not a zeo corpus root (no `claude-md/CLAUDE.md`). File the ruling/SOW chain in the org corpus separately; here, ship executable checks and keep a copy of the ruling under `[docs/](docs/)` for operators. Do **not** add `ruling/` or `sow/` trees that would make `[.github/workflows/zeo.yml](.github/workflows/zeo.yml)` treat this package as a corpus.

Work in **six commits** on one branch (SOW order). Each commit names its adoption class in the message (`A1` … `A6`) and lands the corresponding tests. Version impact of the whole landing: **minor** (new optional schema/CLI), with an A6 fragment that says so. Do not treat pre-1.0 breaks as silent `minor` (ruling A6).

**Do not implement this as an extension of existing ledger/conformance fields.** The package already has SOW `gate:`/`check:`, ruling `conformance:` (HINT-only for org + `all-streams`), and `requested_by`/`resolved_by` receipt closure. Those stay. The ruling’s deficit is a **typed executor/receipt envelope**; folding A2–A3 into `grade_sow`/`grade_ruling` or a new markdown genre in `lint_file()` would mix execution evidence with organizational artifacts and hit the open-world `genre-unknown` SKIP path. JSON walkers sit beside `iter_sow_files` (`rglob("*.md")`), not inside it.

Product-level [`docs/non-goals/`](docs/non-goals/) (A6) is also distinct from intake `NOT THIS:` / SOW `## Non-goals` authoring. Corpus filing of this Sparring ruling remains in the org sows repo (`ruling/`, `claude-md/CLAUDE.md`); this package only ships the mechanical checks.

```mermaid
flowchart LR
  subgraph zeo [ZeroEmployee]
    Intent[SOW_ruling_intent]
    Caps[ExecutorCapabilities]
    Rec[ExecutionReceipt]
    Lock[DispatchOwnership]
  end
  subgraph harness [ExternalHarness]
    Run[Sandcastle_or_other]
  end
  Intent --> Caps
  Run -->|probe_receipt| Caps
  Run -->|import_json| Rec
  Rec --> Intent
  Lock -.->|refuses_or_owns| Run
```



## Boundaries (R1–R7, encoded as A6 non-goals)


| ID  | In this package                             | Not in this package                                         |
| --- | ------------------------------------------- | ----------------------------------------------------------- |
| R1  | JSON schemas, validators, optional parser   | sandbox lifecycle, worktree engine, agent CLI orchestration |
| R2  | `seat_type` / `seat_instance` on receipts   | mapping AgentProvider → Master/Stream/Sparring authority    |
| R3  | isolation fields independent of SOW status  | “sandboxed ⇒ governed” or the reverse                       |
| R4  | opaque `runtime_address`, `log_ref`, hashes | ingest of provider session files into the corpus            |
| R5  | artifacts remain data                       | prompt-file shell expansion in core                         |
| R6  | Pydantic, Protocol, pytest, Hatch/uv        | Effect/Zod/Vitest/Changesets copies                         |
| R7  | lock/refusal/pin/lease **library + tests**  | copying Sandcastle’s GitHub workflows or `git push --force` |


## A1 — Canonical glossary

Add root `[CONTEXT.md](CONTEXT.md)` (explanatory only; rulings still win conflicts). Define every required term from the ruling, each with an **Avoid** list covering:

- seat type vs seat instance
- runtime address vs organizational identity
- commit vs delivered (remote containment)
- board/view vs source artifact
- session fork vs branch fork vs worktree isolation
- host repo vs governed repo vs corpus root

**Check:** `[tests/test_context_glossary.py](tests/test_context_glossary.py)` asserts required headings/terms and the cross-project distinctions are present (string/structure test, not a second authority).

Link `CONTEXT.md` from `[README.md](README.md)` in one line. Do not invent a markdown `genre` for the glossary.

## A2 — `ExecutorCapabilities` schema

New module `[src/zero_employee/schemas/executor.py](src/zero_employee/schemas/executor.py)` (Pydantic v2, `schema_version: 1`). Fields match the ruling’s YAML envelope. Honesty rules as model validators, including:

- `session_resume: true` requires session capture/storage evidence (`session_capture: true`; resume without capture is invalid)
- `filesystem_isolation: true` incompatible with `sandbox_kind: none`
- `network_policy` / isolation: `unknown` never coerced to `enforced` or `false`
- a self-description without `verification_receipt` cannot be `enforced` (stays `declared`)
- `session_fork: true` implies session capture (fork is session-only; not git/worktree)

Export from `[src/zero_employee/schemas/__init__.py](src/zero_employee/schemas/__init__.py)`. These are **not** markdown corpus genres and must **not** be routed through `[lint_file](src/zero_employee/core.py)` (open-world markdown genres already SKIP unknown `genre:` — JSON stays on a separate walker).

**Check:** `[tests/test_executor_capabilities.py](tests/test_executor_capabilities.py)` — valid fixture, plus each dishonest combination.

## A3 — Execution receipt schema + import/lint

New `[src/zero_employee/schemas/execution_receipt.py](src/zero_employee/schemas/execution_receipt.py)` with canonical JSON serialization (`model_dump(mode="json")`, stable key order). Envelope as specified. Termination enum:

`completed` | `completed_process_hanging` | `idle_timeout` | `lifecycle_timeout` | `aborted` | `provider_error` | `sandbox_error` | `invalid_structured_output` | `unknown`

Independent fields: `completion_signal_seen` vs `structured_result_valid`. A delivered-commit claim (`remote_contains: true`) requires named remote + verification evidence on that commit object.

Keep receipts **off the board**. Corpus convention: `executions/**/*.execution.json` (or an explicit `--receipts` path). Add a walker that is **not** `iter_sow_files` (that function is `rglob("*.md")` today).

CLI (thin, next to existing cost import — `[cost.py](src/zero_employee/cost.py)` already consumes `session-costs.jsonl`; receipts are the governed envelope, cost logs stay volatile):

- `zeo execution validate PATH` — schema + honesty checks
- `zeo execution import PATH` — normalize to canonical JSON (no transcript ingest)

Wire validation into corpus `--commit-check-corpus` only when receipt files exist, so empty corpora stay quiet.

**Check:** round-trip tests; one fixture per termination class; delivered-commit without remote containment fails; `artifact_refs` may point at SOWs but receipts are not graded as SOWs.

## A4 — Evidence adapter protocol (optional, capability-gated)

Core protocol (no Node, no Sandcastle package):

```python
class ExecutionEvidenceAdapter(Protocol):
    def probe(self) -> ExecutorCapabilities: ...
    def import_receipt(self, source: Path) -> ExecutionReceipt: ...
```

Place in `[src/zero_employee/execution.py](src/zero_employee/execution.py)`. Lazy-load only from the `execution` CLI.

Sandcastle adapter: `[src/zero_employee/adapters/sandcastle.py](src/zero_employee/adapters/sandcastle.py)` maps **checked-in fixture JSON** (Sandcastle-shaped result/log stubs under `tests/fixtures/sandcastle/`) onto `ExecutorCapabilities` + `ExecutionReceipt`. No subprocess to `node`, no session-directory crawlers (R4). Optional extra `[project.optional-dependencies] sandcastle = []` (or a comment-only extra) so the **base wheel** stays pydantic/pyyaml/tiktoken/typer.

**Check:**

- Default `uv run pytest` (non-`adapter` tests) never imports `zero_employee.adapters.sandcastle`.
- Dedicated CI step or test: import `zero_employee.cli` with `PATH` stripped of `node`/`npm` and without a sandcastle package; full non-adapter suite passes.
- Adapter tests (marker `adapter`) use fixtures only.

Do not add a sibling npm package in this repo.

## A5 — Unattended dispatch safety (protocol + git tests)

**Prerequisite artifact:** `[docs/threat-models/unattended-dispatch.md](docs/threat-models/unattended-dispatch.md)` — protected trunk, one-PR-per-session (RULING-359 language already in `[zeo-sparring.toml](src/zero_employee/scaffold_templates/codex-agents/zeo-sparring.toml)`), no bot self-merge, GitHub concurrency group ≠ organizational identity, no unconditional force-push (R7).

Then a **library**, not a workflow copy: `[src/zero_employee/dispatch.py](src/zero_employee/dispatch.py)`.

Ownership key (minimum): `repository + mutable branch` **or** `repository + governed stream`. A label, prompt, or seat name is not a lock.

Behavior to implement and test with **real git repos** (same discipline as `[tests/test_branch_gates.py](tests/test_branch_gates.py)`):

1. Refuse a second live owner of the same key; write a **refusal `ExecutionReceipt`** (`termination: aborted` or a dedicated refusal warning + `unknown`/`aborted`, not only stderr).
2. Pin input head/base SHA on the receipt.
3. Require an execution-owned branch name.
4. Detect remote advancement of that branch before push (`git rev-parse` / `ls-remote`).
5. Lease semantics when rewrite is explicitly allowed (`--force-with-lease` wrapper that fails if the lease does not match) — never a bare `--force`.
6. State transitions: success / refusal / failure / cleanup recorded on the receipt; failed/aborted state preserved unless a separately authorized cleanup flag is set.

CLI surface: `zeo dispatch acquire|refuse|check-remote|cleanup` against a git dir (operator/test harness). **Do not** add `.github/workflows` that invoke Codex/Claude or mutate `main`.

**Check:** contention on the same key; remote branch advances mid-work; cleanup-after-failure preserves inspectable state.

## A6 — Non-goals and release fragments

`[docs/non-goals/](docs/non-goals/)` with a short README template (rejected capability, why, seam/workaround, reopen evidence, prior refs). First records: **R1–R7**.

Release fragments: `.release/*.md` (or `.release/*.toml`) with `patch` | `minor` | `breaking` | `no-user-change`. Python checker `[scripts/check_release_fragment.py](scripts/check_release_fragment.py)` run from `[.github/workflows/ci.yml](.github/workflows/ci.yml)` (and documented in `[docs/releasing.md](docs/releasing.md)`):

Public paths that require a fragment:

- `[src/zero_employee/cli.py](src/zero_employee/cli.py)`
- `[src/zero_employee/schemas/](src/zero_employee/schemas/)`
- `[src/zero_employee/scaffold_templates/](src/zero_employee/scaffold_templates/)`
- `[src/zero_employee/hooks.py](src/zero_employee/hooks.py)` and `hooks_templates/`
- exported Python API (`src/zero_employee/__init__.py` and new public modules)

This landing’s fragment: **minor** (new `execution`/`dispatch` verbs + schemas). Keep Hatch/uv + `[CHANGELOG.md](CHANGELOG.md)` as the human release note; fragments are the PR-time declaration, not a Changesets port. [`CONTRIBUTING.md`](CONTRIBUTING.md) still asks PRs to flag user-facing changes for the changelog — the fragment is the mechanical gate on top of that.

**Check:** CI fails a diff that touches public paths with no fragment; `no-user-change` is allowed for comment-only/internal refactors with an explicit marker.

## What this landing will not do

- No `optional` Node extra, no vendored Sandcastle, no workflow that runs an agent.
- No new markdown grader that would let receipts fall through to SOW rules (the design-genre lesson in `[tests/test_design_genre.py](tests/test_design_genre.py)` / `genre-unknown` in `lint_file`).
- No changing `[docs/releasing.md](docs/releasing.md)` to treat every 0.x break as `minor` without a ruling.

## Acceptance (ruling §7, mapped)


| Claim                        | Evidence in this landing                                       |
| ---------------------------- | -------------------------------------------------------------- |
| Runtime supported            | A2 manifest + probe receipt field                              |
| Execution completed          | A3 receipt + termination fixtures                              |
| Structured result            | independent `structured_result_valid`                          |
| Commit produced vs delivered | SHA vs `remote_contains`                                       |
| Session resume/fork          | capability honesty tests; adapter does not crawl session files |
| Filesystem isolation         | A2 dishonest-combo tests                                       |
| Concurrent mutation          | A5 contention tests                                            |
| Public behavior              | A6 fragment + CI                                               |


