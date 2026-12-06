---
name: Pydantic lint big bang
overview: Replace hand-rolled frontmatter checkers with Pydantic genre schemas (SOW, ruling, learnings, charter), add HINT-severity agent guidance, and upgrade mint to generate canonical names and reserve them by writing stubs.
todos:
  - id: hint-finding
    content: Add HINT severity + CLI rendering (non-failing); Finding message shape with fix-it text
    status: completed
  - id: schemas-pkg
    content: Create schemas/common.py + Sow/Ruling/Learnings/Charter Pydantic models from authoring skills
    status: completed
  - id: rewire-lint
    content: Big-bang rewire lint_file to models; stop learnings SKIP; thin/delete old check_* field validators
    status: completed
  - id: share-enums
    content: Share status/lifecycle enums between migrate.py and schemas so write/lint cannot drift
    status: completed
  - id: reserving-mint
    content: Upgrade --mint to --words slug + exclusive stub reservation for SOW and ruling canonical names
    status: completed
  - id: hint-catalog
    content: Ship first HINT catalog (presence-check smell, conformance, learnings ground, non-canonical name pointer)
    status: completed
  - id: tests-verify
    content: Update/add tests; make verify green
    status: completed
isProject: false
---

# Pydantic lint + HINT + reserving mint

## Decisions locked
- **Names:** keep doctrine canonical forms (`<stream>-SOW-<n>-<slug>.md`, `RULING-<NNN>-<slug>.md`). Agents supply 4–5 words; the tool owns `n`/`NNN` + slug.
- **Collision:** mint **reserves** by creating a stub file (not advisory-only).
- **Scope:** big bang — genre validation moves to Pydantic in one slice; path/corpus rules that cannot live on a single document stay as multi-file checks.

## Architecture

```mermaid
flowchart TD
  cli[cli.main] --> lintFile[lint_file]
  lintFile --> disc[discriminate genre]
  disc --> sowM[SowFrontmatter]
  disc --> rulM[RulingFrontmatter]
  disc --> learnM[LearningsEntry]
  disc --> charM[CharterFrontmatter]
  sowM --> findings[Finding ERROR WARN HINT]
  rulM --> findings
  learnM --> findings
  charM --> findings
  lintFile --> pathChecks[path and filename checks]
  cli --> corpus[check_corpus n-collision ruling-collision]
  cli --> mint["--mint sow|ruling --words ..."]
  mint --> stub[atomic stub write O_EXCL]
```

## 1. Findings: add HINT for agents

In [`src/sow_lint/core.py`](src/sow_lint/core.py):
- Extend `Finding` usage: `ERROR` / `WARN` / **`HINT`**.
- CLI in [`src/sow_lint/cli.py`](src/sow_lint/cli.py): symbol for HINT (e.g. `→`), print under a `HINT:` bucket; **HINT never fails exit code**.
- Message shape for agents: short diagnosis + **concrete fix** (field name, example value, or command). Prefer actionable text over doctrine citations alone.

Severity policy:
- **ERROR** — schema/enum/keystone/landing_commit/collision (gate must fail).
- **WARN** — era/backfill/STALE-SCHEMA/grandfathering (existing behavior, including `--commit-check` escalations).
- **HINT** — best practices from the authoring skills (presence-check smell, missing `gate:`, omitted `done_when` on resting docs that still plan work, learnings without addressable `ground`, missing channel-audit reminders, etc.).

## 2. New package: `src/sow_lint/schemas/`

Mirror migrate’s typed approach ([`migrate.py`](src/sow_lint/migrate.py) `Claim` / `MigratedFrontmatter`) for **lint**:

| Module | Model | Source of truth |
|--------|--------|-----------------|
| `common.py` | shared enums, `LedgerEntry`, date/unknown helpers, Finding builders from `ValidationError` | skills + existing `_STATUS_ENUM` |
| `sow.py` | `SowFrontmatter` | sow-authoring skill (status, lifecycle, ledger keystone, working fields `done_when`/`restaufwand`, identity block, standdown fields when HANDOVER/CLOSEOUT) |
| `ruling.py` | `RulingFrontmatter` | ruling-authoring skill (`landing_commit` for ACTIVE/AMENDED, mutable-field doctrine stays as WARN/ERROR in model validators + existing amend rules) |
| `learnings.py` | `LearningsEntry` / file wrapper | learnings-authoring skill (required `date`/`stream`/`kind`/`genre`/`lesson`/`ground`; grade list entries instead of SKIP) |
| `charter.py` | `CharterFrontmatter` | existing `check_charter` vocabulary |

Conventions:
- `extra="ignore"` on read models initially so unknown future fields do not hard-fail the whole corpus; forbid only where migrate already forbids on write.
- Field validators encode enums and keystone (`SHIPPED`/`FINDING` → `commit` + non-empty `check`).
- Model validators emit structured errors with codes mapped to `Finding(severity, code, message)` so tests can still assert on codes like `n-mismatch`, `status-enum`.

Keep **path-derived** checks outside models (they need `path`/`root`): `check_n` filename vs `n:`, `check_project`, `project_of`, B2 grandfather — call them after successful or partial parse.

## 3. Rewire `lint_file` (big bang)

In [`lint_file`](src/sow_lint/core.py):
1. Parse YAML as today (`extract_frontmatter`).
2. `discriminate` genre.
3. **Stop SKIP for learnings** — validate with `LearningsEntry` (list-of-entries file shape or single-entry; match live `learnings/` layout).
4. For `sow` / `ruling` / `charter`: `model_validate(fm)` → findings; delete or thin-wrap old `check_keystone`, `check_status`, `check_working_fields`, `check_ruling` body rules so there is one source of truth.
5. Preserve corpus passes unchanged: `check_corpus`, `check_ruling_corpus`, `check_ruling_receipts`, `check_binds_corpus`.
6. Map Pydantic errors → existing finding codes where tests already pin them; add new HINT codes with `hint-` prefix.

`migrate.py` keeps its write-side models; share enums via `schemas/common.py` so migrate and lint cannot drift on status/lifecycle.

## 4. Canonical mint with reservation

Upgrade [`_mint`](src/sow_lint/cli.py) / helpers in `core.py`:

```text
sow-lint --mint sow <stream> --words "motion diagnosis two mechanisms" [--dir path]
sow-lint --mint ruling --words "ghost requested-by reciprocity" [--dir path]
```

Behavior:
1. Resolve stream/project dir via existing `locate_stream` / `ruling_homes`.
2. Compute next free `n` / ruling id (keep ruling ref-scan widening from RULING-220).
3. Slug: normalize agent words → lowercase kebab, strip junk, cap length (reuse/`extend` `slug_from` / `_SLUG_CLEAN`).
4. Build canonical name: `canonical_name(stream, n, slug)` or `RULING-{NNN:03d}-{slug}.md`.
5. **Reserve:** write stub with minimal valid frontmatter (`genre`, `n`/`ruling`, `status` DRAFT or ACTIVE-placeholder fields, `created`/`updated` today) using **create-exclusive** semantics (`os.open(..., O_CREAT|O_EXCL)` or write-temp + `os.link`/`rename` only if absent). If the name appears between mint and create, bump `n`/id and retry (small bounded loop).
6. Print absolute path + frontmatter skeleton; remove “not reserved” race note for the successful path (keep a note only if reservation refused after retries).

Do **not** invent date-prefix filenames. Legacy speechbubble names remain WARN-until-`--promote`.

## 5. Agent-facing HINT catalog (first set)

Ship a focused set, not every skill paragraph:
- Ledger `check` looks like presence (`import`, `ls`, `test -f`) behind SHIPPED/FINDING → HINT with rewrite example.
- WORKING status missing `done_when`/`restaufwand` stays ERROR (existing); resting with empty ledger and no resume pointer → HINT.
- Ruling ACTIVE without behavioral `conformance` when org+all-streams → HINT (floor `acknowledged` already OK).
- Learnings: lesson >3 sentences or missing addressable ground → ERROR/HINT per skill.
- Filename not canonical but schema-shaped → keep WARN + HINT pointing at `--mint` / `--promote`.

## 6. Tests and gate

- Port existing `test_*` assertions to new codes only where behavior intentionally changes; keep n-collision / promote / mint race tests.
- New tests: Pydantic happy/fail matrices per genre; HINT does not fail exit code; mint creates stub and second concurrent mint gets next id; learnings no longer SKIP when well-formed/malformed.
- `make verify` must stay green; expect a large test touch in `tests/`.

## 7. Out of scope for this slice
- Rewriting the whole speechbubble corpus.
- Changing `_SOW_FILE_RE` or birth-order `--promote` semantics.
- Live Ollama / claim-verifier execution of ledger checks.
- Full skill text as runtime docs (HINT messages cite the rule briefly; skills remain authoring source).

## Implementation order
1. `schemas/common.py` + HINT plumbing in Finding/CLI.
2. Genre models + `lint_file` switchover (SOW → ruling → charter → learnings).
3. Share enums with migrate; delete dead `check_*` bodies.
4. Reserving `--mint` + slug-from-words.
5. HINT catalog + tests until `make verify` green.
