---
name: SOW Authoring Ergonomics
overview: Make SOW authoring a first-class ZEO workflow so humans and agents supply semantic values only, while ZEO owns YAML serialization, numbering, filenames, validation, and atomic writes — including an Ollama-backed collaborative draft loop.
todos:
  - id: write-substrate
    content: Add sow_authoring write model, yaml.safe_dump renderer, n/path allocation, transactional create; share ollama client; refactor scaffold/mint onto it
    status: completed
  - id: sow-new
    content: Implement zeo sow new with cwd inference, --json/--spec/--body-from/--interactive/--edit, post-create checklist UX
    status: completed
  - id: sow-mutate
    content: Implement zeo sow set|add|remove with full re-serialize + atomic_replace + lint gate
    status: completed
  - id: doctor
    content: Implement zeo doctor / zeo sow doctor with path scope and --changed git filter
    status: completed
  - id: sow-draft
    content: Implement zeo sow draft Ollama peer loop (human TTY + agent JSONL bounce-back, body-only, transactional write)
    status: completed
  - id: scaffold-docs-tests
    content: Wrap scaffold through sow new; README/CLAUDE.md/CHANGELOG; acceptance + regression tests
    status: completed
isProject: false
---

# SOW Authoring Ergonomics

## Invariant

> A user or agent must be able to create a valid SOW without writing YAML, calculating `n`, constructing a filename, or using a heredoc.

Doctrine principle to encode:

> **Agents provide semantic values; ZEO owns governance syntax.**

## Current gap

Today creation is split and incomplete:

- [`scaffold.py`](src/zero_employee/scaffold.py) writes Rev-17 stubs via **f-string YAML**, fixed `n`, no post-write lint
- [`reserve_sow_stub`](src/zero_employee/core.py) auto-increments `n` but also uses f-strings and omits `project:`
- [`migrate.py`](src/zero_employee/migrate.py) already has the right patterns: typed claim/ground split, `yaml.safe_dump`, Ollama client, gate loop, `atomic_replace`
- There is **no** `zeo sow` verb group, field mutator, doctor, or body-only draft loop

## Architecture

```mermaid
flowchart TD
  semantic[Semantic input: title status done_when body]
  zeoOwn[ZEO owns schema n path YAML]
  assemble[Assemble typed frontmatter + body]
  gate[parse validate lint]
  write[Exclusive create or atomic replace]
  semantic --> zeoOwn --> assemble --> gate
  gate -->|PASS| write
  gate -->|FAIL| reject[Refuse write with actionable reason]
```

**Division of labor**

| Party | Owns |
|-------|------|
| Human / external agent | meaning, title, problem, requirements, `done_when`, ledger claims, body prose |
| ZEO | schema, YAML, `n`, filenames, paths, `schema_rev`, key order, normalization, validation, atomic writes |
| ZEO Ollama LLM | body drafting/review inside `sow draft` only — never invents identity fields |

## Shared write substrate (foundation for everything else)

Add a new module, e.g. [`src/zero_employee/sow_authoring.py`](src/zero_employee/sow_authoring.py), that centralizes:

1. **`SowWriteFrontmatter`** — Pydantic write model for *working* SOWs (unlike migrate’s resting-only `MigratedFrontmatter`):
   - Required: `sow`, `n`, `schema_rev: 17`, `project`, `status`, `lifecycle`, `created`, `updated`, `genre: sow`, `sow_repo`, `work_repo`, `requested_by`
   - Conditional: `done_when`, `restaufwand` when status ∈ `STATUS_WORKING`
   - Optional lists: `binds`, etc.
2. **`render_sow(frontmatter, body) -> bytes`** — `yaml.safe_dump(..., sort_keys=False, allow_unicode=True)` with canonical key order from the model field declaration (same pattern as [`render_candidate`](src/zero_employee/migrate.py)).
3. **`resolve_sow_target(root, project?, stream?, cwd)`** — project/stream from args, cwd under `projects/<p>/sow/<stream>/`, or error if ambiguous.
4. **`allocate_n(stream)`** — reuse `locate_stream(...).next_n` with exclusive-create retry (from `reserve_sow_stub`).
5. **`canonical_sow_filename(stream, n, title)`** — lock **zero-padded** `SOW-{n:02d}` to match the user’s desired UX; update [`canonical_name`](src/zero_employee/core.py) / mint stubs to the same rule so scaffold/mint/`sow new` stop diverging.
6. **`transactional_create(path, bytes)`** — temp file → parse → schema validate → filename/`n`/stream checks → `lint_file(..., commit_mode=True)` in a temp tree or in-memory equivalent → `O_CREAT|O_EXCL` or `os.replace` into place. On any failure: no corpus write, print `✗ SOW not written` + reason.
7. Extract/reuse [`ollama_model`](src/zero_employee/migrate.py) into a small shared client (e.g. `ollama_client.py`) so migrate and draft share one path.

Refactor [`scaffold_project_stream`](src/zero_employee/scaffold.py) and `reserve_sow_stub` to call this serializer instead of f-strings.

## CLI surface

Add verb group in [`cli.py`](src/zero_employee/cli.py) (same hand-rolled style as `scaffold`/`hooks`):

```text
zeo sow new ...
zeo sow set|add|remove ...
zeo sow draft ...
zeo sow doctor ...   # also top-level: zeo doctor
```

### 1. `zeo sow new` — safe creation

```bash
zeo sow new <project> <stream> --title "..." [--status DESIGN] [--done-when "..."] [--restaufwand N]
zeo sow new --title "..."          # cwd = stream dir
zeo sow new --spec -               # JSON on stdin
zeo sow new ... --json             # machine-readable result
zeo sow new ... --body-from FILE
zeo sow new ... --edit             # open $EDITOR after structure exists
zeo sow new ... --interactive      # concrete prompts, not schema jargon
```

Defaults:

- `schema_rev: 17`, dates = today, `requested_by` from env/`unknown`
- Interactive kind map (ZEO translates; user never types enums unless they want to):

| Kind | status | lifecycle |
|------|--------|-----------|
| Design | DESIGN | DESIGN-MEMO |
| Implementation | PROGRESS | DESIGN-MEMO |
| Finding | FINDING | DECISION-RECORD |
| Handover | HANDOVER | HANDOVER |
| Closeout | CLOSEOUT | CLOSEOUT-RECORD |

Success output matches the user’s checklist (path, identity fields, ✓ parse/required/Rev17/collision/lint).

### 2. `zeo sow set|add|remove` — mutate fields safely

```bash
zeo sow set FILE project zero-employee
zeo sow set FILE status SHIPPED
zeo sow add FILE binds doctrine-migration
zeo sow remove FILE binds governance-layer
```

Implementation: parse YAML → mutate one top-level key (or list membership) → re-serialize entire frontmatter via `render_sow` → body byte-identical → transactional validate → `atomic_replace` with expected-bytes guard. Replace stringly `_set_or_insert` for this path.

Also expose `zeo artifact set` as a thin alias that dispatches by genre once SOW path works.

### 3. `zeo sow draft` — Ollama collaborative body authoring

ZEO never asks any party for frontmatter bytes. Flow:

```mermaid
sequenceDiagram
  participant Peer as Peer_human_or_external_agent
  participant ZEO as ZEO_CLI
  participant Ollama as ZEO_Ollama_LLM
  Peer->>ZEO: semantic seed title prompt status
  ZEO->>ZEO: allocate n path render valid shell
  loop until accept or escalate
    ZEO->>Ollama: body-only prompt plus structure plus feedback
    Ollama-->>ZEO: markdown body sections only
    ZEO->>ZEO: attach body parse lint
    alt lint FAIL
      ZEO-->>Peer: findings ask revise or retry
      Peer->>ZEO: revised body or notes JSON/TTY
    else lint PASS
      ZEO-->>Peer: candidate show accept/edit/reject
      Peer->>ZEO: accept or bounce notes
    end
  end
  ZEO->>ZEO: atomic write
```

Modes:

- `--peer human` (default TTY): show candidate body, accept / edit in `$EDITOR` / send notes back into the Ollama loop
- `--peer agent`: newline-delimited JSON protocol on stdin/stdout so an external agent and ZEO’s Ollama can bounce turns without either emitting YAML

Peer message shape (semantic only):

```json
{"role":"peer","action":"seed|revise|accept|reject","title":"...","notes":"...","body":"## Problem\n..."}
```

ZEO message shape:

```json
{"role":"zeo","action":"propose|needs_input|written|failed","body":"...","findings":[],"path":null}
```

Ollama constraints (mirror migrate):

- Prompt demands **body-only** markdown sections (Problem, Desired invariant, Approach, Done when, …)
- Strip fences/`<think>`; reject if output contains a `---` frontmatter block
- `--model` defaults to same tag as migrate (`gemma4:latest`); reuse shared `ollama_model`
- Cap attempts; escalate with last gate reason rather than writing junk

### 4. `zeo doctor` — actionable readiness

```bash
zeo doctor PATH
zeo doctor --changed
zeo sow doctor PATH   # alias
```

Scoped checks only (not corpus noise): YAML valid, Rev 17, filename = stream + `n`, project/stream exist, `n` free or consistent, required working fields, `lint_file` PASS, no historical-mutation smell when applicable.

`--changed`: `git diff --name-only` + staged paths, filtered to SOW/ruling markdown under the corpus.

## Scaffold evolution

- `zeo scaffold <project> <stream>` becomes a **greenfield wrapper**: ensure project `CLAUDE.md` + call `sow new` for SOW-01 (or next `n` if stream already exists)
- Document `zeo scaffold` as lower-level / compatibility; primary UX is `zeo sow new`
- Keep opt-in IDE bridges on scaffold/init only (unchanged zero-clutter rule)

## Tests (acceptance)

New tests under `tests/test_sow_authoring.py` (and CLI wrappers):

1. **Happy path:** `sow new test-project test-stream --title "Test SOW" --done-when "pytest -> 0 failures" --restaufwand 1` → file grades `1 passed`
2. **Auto-n:** second create → `SOW-02`
3. **YAML edge cases:** titles/values with colons, quotes, multiline, Unicode — still parse
4. **Transactional refuse:** missing `done_when` on DESIGN → no file left behind
5. **`sow set`:** change `project` / `status`; body unchanged; lint after
6. **`sow add/remove`:** list field membership
7. **Draft peer protocol:** mock Ollama returns body-only; reject frontmatter-emitting model output; accept writes once
8. **`doctor --changed`:** only lists dirty SOWs
9. **Scaffold still works** but emits via shared serializer

## Docs / doctrine touchpoints

- README command table + getting-started: lead with `zeo sow new`
- Scaffold template [`CLAUDE.md`](src/zero_employee/scaffold_templates/claude-md/CLAUDE.md): one line encoding the principle (agents supply semantics; ZEO owns syntax)
- CHANGELOG entry for the new verb group

## Delivery order (one workstream, sequential landings)

1. Shared serializer + transactional create + filename/`n` alignment + refactor scaffold/mint onto it
2. `zeo sow new` (+ `--json` / `--spec` / `--body-from` / `--interactive` / `--edit`)
3. `zeo sow set|add|remove`
4. `zeo doctor` / `--changed`
5. `zeo sow draft` Ollama peer loop
6. Docs + scaffold-as-wrapper polish

Each landing keeps the invariant true for what it ships; later landings add surfaces on the same write substrate.