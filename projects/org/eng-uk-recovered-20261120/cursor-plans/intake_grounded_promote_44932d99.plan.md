---
name: Intake grounded promote
overview: Ship Full V1 intake as the low-friction front door to ZEO, with a coding-agent investigation protocol and evidence-gated promotion into Rev-17 SOWs—reusing the existing sow_authoring write substrate.
todos:
  - id: intake-module
    content: "Add intake_authoring.py: weak schema, render/parse sections, create_intake, status normalize/aliases, list/doctor"
    status: completed
  - id: intake-cli-capture
    content: Wire zeo intake new/open/edit/doctor/list + stdin/--from/--spec + init intake/ dir
    status: completed
  - id: intake-schema-lint
    content: Add schemas/intake.py grader; stop genre-unknown SKIP for intake
    status: completed
  - id: mission-context
    content: Implement context retrieval + mission/investigate --json protocol
    status: completed
  - id: propose-evidence
    content: Implement propose --spec with evidence validation + .zeo proposal sidecar
    status: completed
  - id: promote-sow
    content: Implement promote + sow from-intake → create_sow + mark PROMOTED
    status: completed
  - id: doctrine-docs
    content: Update scaffold CLAUDE.md, README, CHANGELOG; gitignore .zeo/proposals
    status: completed
  - id: tests
    content: Add test_intake_authoring.py; keep ruling210 triage tests green with aliases
    status: completed
isProject: false
---

# Intake Capture and Grounded Promote

## Doctrine (encode in scaffold CLAUDE.md)

- **Intake captures intent before identity is known; SOW governs work after identity is known.**
- **An implementation SOW promoted from intake must be grounded in current repository bytes, not inferred from intake prose alone.**
- **The coding agent owns investigation and engineering judgment; ZEO owns evidence validation, identity, governance syntax, and the write gate.**
- Keep existing: **Agents provide semantic values; ZEO owns governance syntax.**

`zeo sow draft` stays the prose/Ollama peer loop. `zeo intake promote` is the high-assurance engineering path. No detached-LLM `intake refine`.

## Status vocabulary (chosen)

**Canonical write enum:** `OPEN | PROMOTED | DUPLICATE | REJECTED | PARKED`

**Why:** `PROMOTED` matches the new promote verb; `PARKED`/`DUPLICATE`/`REJECTED` cover the idea queue without SOW lifecycle jargon.

**Read aliases (normalize on load):** `CHARTERED→PROMOTED`, `DECLINED→REJECTED`, `SUPERSEDED→DUPLICATE`. Existing triage tests and any corpus files keep working; new writes only emit the canonical enum. Update [`intake_open_rows`](src/zero_employee/core.py) docstring accordingly (still OPEN-only for `--triage`).

Identity field: keep legacy `intake:` slug for triage compatibility, also write `id:` (same value) and `genre: intake`. Prefer reading `id` then `intake` then filename stem.

## Architecture

```mermaid
flowchart TD
  thought[Operator thought] --> capture[zeo intake new]
  capture --> intakeFile["intake/YYYY-MM-DD-slug.md"]
  intakeFile --> mission[zeo intake mission --json]
  mission --> agent[Codex / Claude Code]
  agent --> context[zeo intake context --json]
  agent --> propose[zeo intake propose --spec]
  propose --> receipts[".zeo/intake-proposals/ID.json"]
  receipts --> promote[zeo intake promote]
  promote --> validate[Verify evidence freshness]
  validate --> createSow[create_sow transactional]
  createSow --> mark[Mark intake PROMOTED]
```

## Module layout

| Piece | Path |
|-------|------|
| Authoring + promote | New [`src/zero_employee/intake_authoring.py`](src/zero_employee/intake_authoring.py) (mirror [`sow_authoring.py`](src/zero_employee/sow_authoring.py)) |
| Weak write schema | `IntakeWriteFrontmatter` in that module |
| Light grader | New [`src/zero_employee/schemas/intake.py`](src/zero_employee/schemas/intake.py) + wire in `discriminate` / `lint_file` so intake is graded, not `genre-unknown` SKIP |
| CLI | [`cli.py`](src/zero_employee/cli.py): early `if args[0] == "intake": return _cmd_intake(...)` |
| Proposal sidecars | `{corpus}/.zeo/intake-proposals/{intake-id}.json` (gitignored via init/hooks helper) |
| Tests | New `tests/test_intake_authoring.py`; extend triage tests for aliases |

Reuse: `words_to_slug`, `create_sow` / `create_sow_from_spec`, `transactional_create` / `transactional_replace`, `resolve_sow_target`, `allocate_n`, `doctor_file` patterns, `atomic_replace`.

## 1. Frictionless capture — `zeo intake new`

Inputs (any one path):

- Positional title: `zeo intake "Migrate local doctrine safely"`
- Flags: `--title`, `--what`, `--why`, `--done-when`, `--not-this` (repeatable), `--context` (repeatable)
- Editor: `--title` alone (or bare title) opens `$EDITOR` with template `WHAT:/WHY:/DONE WHEN:/NOT THIS:/CONTEXT:`
- Raw prose: `--stdin` / piped stdin / `--from FILE` → ZEO places text under `WHAT:` (or parses section headers if present)
- JSON: `--spec FILE|-` with semantic keys `title`, `what`, `why`, `done_when`, `not_this`, `context`, optional `project_hint` / `stream_hint`

ZEO owns:

- Path: `intake/YYYY-MM-DD-{slug}.md`
- Frontmatter: `genre`, `id`/`intake`, `created`, `updated`, `status: OPEN`, optional hints
- Ensure `intake/` exists (`zeo init` also creates `intake/` + short README)

Body is plain sections, no YAML from the user. Only `WHAT` required after materialization (title alone → `WHAT: {title}`).

Also: `zeo intake` with no args → status counts; `zeo intake open` → OPEN queue; `zeo intake edit latest` / resolve `latest` = newest `created` then mtime among OPEN (or all if none).

## 2. Weak schema + doctor

```python
class IntakeWriteFrontmatter(BaseModel):
    genre: Literal["intake"] = "intake"
    id: str
    intake: str  # same as id; triage compatibility
    created: date
    updated: date
    status: Literal["OPEN","PROMOTED","DUPLICATE","REJECTED","PARKED"] = "OPEN"
    promoted_to: str | None = None
    project_hint: str | None = None
    stream_hint: str | None = None
    # extra=allow for expressive intakes
```

`zeo intake doctor FILE`: parseable YAML, WHAT present, status known (after alias normalize), optionally note missing DONE WHEN as soft advice—not SOW machinery (no lifecycle/restaufwand/n).

## 3. Retrieval — `zeo intake context FILE [--json]`

Non-reasoning helpers:

- Tokenize intake body (identifiers, path-like tokens)
- Ripgrep / path glob against corpus + typical code roots if a worktree is detectable (`work_repo` hint later; for now search under corpus root and optional `ZEO_WORK_ROOT`)
- Surface likely `.py` / test matches and recent `git log` touches when git is available
- Output human table or JSON for agents

## 4. Mission protocol — `zeo intake mission FILE [--json]`

Returns structured protocol (no implementation claims):

- `protocol_version: 1`
- `action: investigate_then_promote`
- `intake` path, parsed sections, `repo_head`, optional worktree fingerprint
- `questions` (fixed checklist + intake-derived)
- `suggested_context` from `context` helper
- `submission`: command + JSON schema for proposal
- Alias: `investigate` → same as `mission`

## 5. Grounded proposal — `zeo intake propose FILE --spec -|path`

Accept JSON distinguishing:

- `observations[]`: `{fact, evidence: {path, line_start, line_end}}` — mechanically checkable
- `interpretations[]`: `{claim, based_on: [indices]}` — agent judgment
- `implementation`: problem, invariant, approach[], files_expected_to_change[], non_goals[], done_when[] (`type: command|inspection`)
- `destination`: optional `project` / `stream` / `title` (else hints / interactive)
- `repo_head`, `worktree_fingerprint`

ZEO validates evidence:

1. Paths exist under allowed roots
2. Line ranges exist
3. Optional sha256 of referenced byte ranges stored on the proposal
4. `repo_head` matches current HEAD (if git); refuse stale proposals

Persist accepted proposal under `.zeo/intake-proposals/{id}.json`. Does **not** write the SOW yet.

## 6. Promote — `zeo intake promote FILE [--spec proposal.json] [--project] [--stream]`

Meaning: **materialize an accepted evidence-backed proposal into a governed SOW** (not “call an LLM”).

Flow:

1. Load intake; require status OPEN (normalized)
2. Load `--spec` or last proposal for that intake id; re-validate evidence freshness
3. Resolve project/stream (flags > proposal > hints > interactive prompt)
4. Build SOW body from proposal (Problem / Invariant / Approach / Files / Non-goals / Done when)—concise contract, not full investigation dump
5. Call `create_sow(...)` with semantic fields; default status `DESIGN`, `done_when` from proposal, `restaufwand` default `1`, `requested_by` referencing intake id
6. On success: transactional update intake → `status: PROMOTED`, `promoted_to: <relpath>`, `updated`
7. Print receipt checklist (allocated n, lint, written, intake marked)

CLI sugar: `zeo sow from-intake FILE [project] [stream]` → thin wrapper to the same promote path (explicit lower-level equivalent). Interactive human path without prior propose may refuse for implementation intakes unless `--spec` provided—forces the grounded path. Optional `--allow-ungrounded` only for prose/charter-style promotion from intake sections alone (documented escape hatch; default off).

## 7. Agent protocol docs

Update [`scaffold_templates/claude-md/CLAUDE.md`](src/zero_employee/scaffold_templates/claude-md/CLAUDE.md) with the three doctrine sentences and:

```text
When promoting an intake:
1. zeo intake mission <path> --json
2. Read intake; inspect repo bytes (search before assuming)
3. zeo intake propose <path> --spec <proposal.json>
4. zeo intake promote <path>
Never author SOW YAML or choose n/filename.
```

Also README / CHANGELOG Unreleased; `zeo init` creates `intake/`.

## 8. Tests (primary falsifiers)

In `tests/test_intake_authoring.py`:

- `new` from title / `--spec` / stdin → file + ZEO frontmatter, no user YAML required
- doctor: WHAT missing fails; soft advice for DONE WHEN
- propose: bad path / stale HEAD / wrong line range rejected
- promote: green path creates lint-passing SOW, intake `PROMOTED` + `promoted_to`
- promote without proposal fails (default)
- status counts + `open` list
- legacy `CHARTERED` not listed as open; alias normalize
- CLI smoke for `mission --json` schema keys

Keep [`test_ruling210_intake_row.py`](tests/test_ruling210_intake_row.py) green via aliases (`CHARTERED` still closed for triage).

## Out of scope (explicit)

- Ollama/`intake refine`
- Making intake obey full SOW schema
- Replacing `sow draft` (it remains for prose assistance)
- Executing `done_when` commands inside ZEO (schema supports typed criteria; runner is future work)
