---
name: Unit 2A compatibility
overview: "Unit 2A only (approved in principle with amendments): freeze Python 0.10.0 goldens from ../org after preflight, add read-only Go inspect, and prove semantic parity. Implement in a new worktree from origin/main; do not touch the stale checkout. Stop before Unit 2B."
todos:
  - id: branch-from-unit1
    content: Resolve ../org with realpath while still in the stale checkout; then git fetch origin and git worktree add -b <unit2a-branch> <new-worktree> origin/main. Do not modify or clean the stale checkout or untracked bin/
    status: completed
  - id: capture-real-corpus
    content: Preflight ../org as the real 0.10.0 source; sanitize a minimized tree/ + git-topology.json (no nested .git). Record HEAD only if it still matches capture time (edceb49 was observed, not assumed)
    status: completed
  - id: contracts-and-models
    content: Add snapshot + inspect-plan JSON Schemas and Go compatibility models with presence types; canonical JSON must exclude absolute host paths
    status: completed
  - id: discover-parse-inspect
    content: Implement internal/governance + git + migration.Inspect; thin cmd/zeo migrate inspect with fsync+rename+parent fsync and Rel-based containment
    status: completed
  - id: parity-and-nowrite
    content: Reconstruct temp Git from git-topology.json in tests; test-only fingerprint (no write-tree, GIT_OPTIONAL_LOCKS=0); decision log + release fragment
    status: completed
  - id: gates
    content: Keep make verify / verify-go / go-unit1-gate-macos green; no apply, no Unit 3
    status: in_progress
isProject: false
---

# Unit 2A — Golden compatibility and read-only inspection

## Verified baseline (25 August 2026)

Do not trust local `main` as-is. Evidence:

- Local HEAD: `22b9f57` (`Update beginner Codex seat launch docs (#24)`), **6 commits behind** `origin/main`.
- `origin/main`: **`a48f5b4`** — Merge PR #25 (Go Unit 1 substrate). Matches the brief.
- Python: [`pyproject.toml`](pyproject.toml) `version = "0.10.0"`; installed entry remains `zeo = "zero_employee.cli:cli_entry"`.
- Go (on `origin/main` only): module `github.com/zeroemployeeorg/zero-employee`, `go 1.27` / `toolchain go1.27.0`; binary `bin/zeo`.
- Umbrella gate **on origin/main**: `make verify` → `verify-python` + `verify-go`. CI jobs: `python` (ubuntu), `go` (ubuntu, `go test -race`), `macos-unit1` (macos-14 arm64, real launchd).
- Local [`Makefile`](Makefile) and [`.github/workflows/ci.yml`](.github/workflows/ci.yml) are the **pre–Unit 1** Python-only files. Implementation must start from `origin/main`, not this stale tree.
- Unit 1 logs exist on origin: [`docs/decisions/go-unit1-substrate.md`](docs/decisions/go-unit1-substrate.md), [`docs/rulings/go-organizational-coordinator.md`](docs/rulings/go-organizational-coordinator.md). Obligation: Unit 2 must prove semantic compatibility; Unit 1 does not parse a corpus.
- No Unit 2 Go scaffolding exists. Python [`src/zero_employee/migrate.py`](src/zero_employee/migrate.py) is **in-place Class-A SOW schema migration**, not Go corpus import. Same verb, different product. Do not port it.

## Approval (implementation session)

Approved in principle with the amendments in this document.

Proceed with **Unit 2A only** and stop for review before Unit 2B.

## First implementation action (worktree, not this checkout)

The current checkout is stale and contains untracked `bin/`. Do **not** update, clean, or otherwise modify it as part of Unit 2A.

Before creating or entering the new worktree, resolve the authorized corpus relative to this stale checkout:

```bash
realpath ../org
```

Record that verified absolute path as local-only capture input. It must never appear in canonical snapshots, plans, fixtures, or digests.

```bash
git fetch origin
git worktree add -b <unit2a-branch> <new-worktree> origin/main
```

All implementation happens in that new worktree, from the latest `origin/main` (`a48f5b4` or a later descendant).

## Capture precondition (authorized source: `../org`)

Authorized real fixture source: **`../org`**, the official `make dogfood` fallback after `../sovereignagents-sows`. Do not rename or copy it merely to satisfy the preferred directory name.

Record commit `edceb49` **only if it remains the verified source HEAD at capture time**.

Preflight before capture (all required):

- It is a real operating corpus, not a generated test corpus.
- `claude-md/CLAUDE.md` is present.
- Python 0.10.0 discovers and validates it.
- Git commit and dirty status are recorded.
- A minimized snapshot can be safely sanitized and committed.

If preflight fails, stop and ask. Do not reconstruct a fake “real” corpus.

Sanitization: commit a **minimized** snapshot under `compat/python/0.10.0/`, not the whole corpus. Record source commit, dirty status, capture command, sanitization map, and SHA-256 of every authoritative file.

**Do not commit a nested `.git` directory.** Layout for the real fixture:

```text
compat/python/0.10.0/corpora/representative/
├── tree/                 # sanitized working tree only
└── git-topology.json     # declarative commits, branches, ancestry, containment, dirty additions, identities
```

Tests reconstruct a temporary Git repository deterministically from `tree/` + `git-topology.json`. The topology manifest must not retain credentials or unnecessary personal metadata. A Git bundle is allowed as an alternative, but the declarative manifest is preferred because it is easier to audit and sanitize.

## Contradictions (not resolved silently)

| Item | Brief / Unit 1 | Actual Python / repo | Unit 2A rule |
|------|----------------|----------------------|--------------|
| `migrate` | Go inspect/apply into runtime root | Python `--migrate` rewrites SOW frontmatter in place | New Go command; leave Python migrate untouched |
| Unknown fields | Retain and re-emit | `SowFrontmatter`/`RulingFrontmatter` `extra="ignore"` | Go retains raw keys; stricter than Python lint, required for re-emission |
| Duplicate YAML keys | Fail closed | `yaml.safe_load` keeps last key | Go **fails closed** (`schema.duplicate_key`); document as stricter |
| Seat names `master`/`sparring` | Preserve; no Steward/Challenger map | Config keys are arbitrary; templates use `zeo-master` as **type** | Compatibility records keep source names + explicit `legacy_seat_kind` / provenance; **no Unit 3 mapping** |
| Discovery env | `--source PATH` | `ZEO_SOWS_ROOT` tertiary | Inspect requires `--source`; ignore env (deterministic) |
| `seats.toml` | Identity in snapshot | Gitignored; names real accounts | Fixture uses **synthetic** seats + canary secrets that must not leak |
| R1 | Python foreground-only | Go coordinator already approved | Inspect is CLI-direct; daemon not required for 2A |
| gofmt paths | — | `gofmt -l cmd contracts internal` | Keep capture Python under `compat/`; no production Go there |
| Release fragment | Required for Unit 2 | Checker only watches Python public prefixes | Still add `.release/go-unit2a-compatibility.md`; extend the checker to `cmd/zeo/` so Go CLI cannot land silently |

The 2A/2B split is **safe**: inspect is a pure function over a source tree + Git read; apply (2B) is the first writer to a Go runtime root. Do not implement apply, index rebuild, GC execution, or generation pointers in 2A.

## Python 0.10.0 authority map (2A scope)

| Concern | Python authority | Durable inputs | Derived meaning | Go destination | Compatibility rule |
|---------|------------------|----------------|-----------------|----------------|-------------------|
| Corpus discovery | `core.corpus_root`, `find_sow_roots`, `project_of`, `cli._discover_root` | `claude-md/CLAUDE.md`; `*/sow` ∪ `projects/*/sow` | Selected root or conflict | `internal/governance` | Same marker; nested markers → `discovery.conflict`; no silent host default |
| SOWs | `extract_frontmatter`, `discriminate`, `lint_file`, `schemas/sow.py`, `sow_identity`, `awaiting_ruling` | `*-SOW-N-*.md` + frontmatter | Work identity, status, blockers, questions | typed `WorkRecord` | Preserve path identity, `n`, stream, project=path-grounded (never invent for flat-legacy) |
| Rulings | `ruling_id_from_bytes`, `grade_ruling`, `check_ruling_corpus`, `rulings_index` | `RULING-NNN-*.md`; homes `ruling/`, `projects/*/ruling`, `*/ruling` | Decision identity, requested_by, supersession | `RulingRecord` | **Byte-parse `ruling:`** (YAML octal trap); preserve links |
| Seats/identity | `seats.load_seats`, `resolve_seat`; session `_verify_independent_review` (pure subset) | `.zeo/seats.toml` | Launch/review authority candidates | `SeatRecord` | Missing file ≠ empty file ≠ malformed; ambiguity fail-closed; **no live `gh api` in 2A** |
| Sessions/projects | `session.SessionSnapshot`; `workspace.py` read | `sessions/*/session.yaml`, `events.jsonl` | Bindings | `SessionRecord` | `extra=forbid` in Python → invalid YAML is `schema.*`, not coerced |
| Git gates | `git_ref_state`, `classify_branch`, `check_base_fresh` | repo refs, dirty index | RESCUE/MERGED/LIVE/STALE-BASE/ORPHANED/UNKNOWN | `internal/governance/git` | Read-only; missing `origin/main` → UNKNOWN, never guessed |
| GC | `git_session.gc_plan` | sessions + ancestry | deletable vs refused | **2B only** | 2A may *report* ownership facts used by gates, not delete |
| Grandfather | `load_manifest`, `check_b2` | packaged empty TOML or corpus override | WARN vs ERROR era | `GrandfatherRecord` | Empty default = B2 unarmed |
| Python migrate | `migrate.py` | prose → schema_rev 17 | Unrelated | out of scope | Do not call or reimplement |

Work visibility for the snapshot follows board semantics, not CLI table strings: status enum from [`schemas/common.py`](src/zero_employee/schemas/common.py); `RULING-REQUESTED` closure via `awaiting_ruling` / `answered_by` / `resolved_by`; DARK/flat via `flat_dark_files`; VOIDED/SUPERSEDED as declared.

## Proposed Unit 2A layout

Production Go (new only):

```
cmd/zeo/migrate.go                    # thin flags → internal/migration.Inspect
internal/governance/
  discover.go                         # marker walk, multi-root conflict, bounds
  parse.go                            # bounded Markdown/frontmatter, duplicate keys
  validate.go                         # IDs, refs, collisions, genres
  model.go                            # compatibility records + presence types
  snapshot.go                         # versioned semantic snapshot
  diag.go                             # stable diagnostic codes
internal/governance/git/
  facts.go                            # arg-array git, timeouts, sanitized env, GIT_OPTIONAL_LOCKS=0
  gates.go                            # classify_branch / ref_state / identity facts
internal/migration/
  inspect.go                          # dispositions, plan digest, applicability
  canonical.go                        # deterministic JSON (no absolute host paths)
  output.go                           # --output fsync / rename / parent fsync + Rel containment
internal/migration/fingerprint_test.go  # TEST ONLY: no-mutation proof (not production)
# or internal/migration/internal/fingerprinttest/ if shared across packages
contracts/governance-snapshot.schema.json
contracts/migration-inspect-plan.schema.json
contracts/fixtures/…-v1.json
docs/decisions/go-unit2a-compatibility.md
.release/go-unit2a-compatibility.md
```

Compatibility-only (never imported by production Go):

```
compat/python/0.10.0/
  README.md
  manifest.json
  capture/capture.py                  # calls Python library functions; not CLI colors
  corpora/{minimal,representative,legacy-dark,collisions,invalid-identity}/
    # representative: tree/ + git-topology.json (never a nested .git)
  expected/{discovery,governance-snapshot,worklist,blockers,rulings,identities,gates}.json
```

Adversarial cases live as Go `testdata/` (symlinks, traversal, oversize) so they are not confused with golden corpora.

**CLI/daemon:** `bin/zeo migrate inspect --source PATH [--format json] [--output FILE]`. Router in [`cmd/zeo/main.go`](cmd/zeo/main.go) only. **Corpus rules stay out of `internal/service`.** 2A does **not** add Unix API methods (inspect needs no fence). 2B can add `migrate.inspect` / `migrate.apply` RPCs that call the same packages. Bump version string to `zeo-go unit2a`.

**IDs:** reuse Unit 1 typed IDs only where they already own the concept. Compatibility identity is **source** identity (`stream`+`n`, ruling integer, relative path, seat name). Do **not** mint `prj_`, `seat_`, `role_`, Steward/Challenger.

**Dependencies:** packages import inward to `internal/domain` only for shared primitives if needed (errors, canonical JSON helpers). Git/fs/clock behind narrow interfaces in `governance/git` and `governance` so tests inject clocks for ORPHANED age.

## Compatibility models (presence, not zero-values)

Each object carries at least:

- `source_path` (corpus-relative), `content_digest` (`sha256:…`)
- `schema` / `schema_rev` / `genre` (declared vs inferred, both retained)
- durable identity + kind
- declared vs **normalized** status (normalization documented; SUPERSEDED-SEE* kept as declared)
- project/stream/session links (project from **path**, plus declared `project:` as a separate field)
- predecessor/successor, resolves/resolved-by, requested_by, accountable seat
- blockers, open questions, commitments, rulings
- `legacy` / `grandfathered` flags
- `unknown_fields` map of raw YAML/JSON
- diagnostics `[{code, severity, message}]`

Use explicit optionals (`*string` / `NullString` / `Presence`) so missing ≠ `""` ≠ invalid ≠ inherited.

Parse defenses: max file size, UTF-8 policy, symlink escape (`Clean`/`Abs`/`EvalSymlinks` + `filepath.Rel`, not string prefixes), path `..`, duplicate IDs, duplicate YAML keys, malformed frontmatter (`MALFORMED` vs missing `---`), oversized frames.

## Golden-fixture and normalization

**Capture protocol**

- `compat/python/0.10.0/capture/capture.py` imports `zero_employee.core` / `seats` / git classifiers; writes normalized JSON matching the **Go snapshot schema**.
- Ordinary `go test` and `make verify-go` **never** invoke Python, never rewrite goldens.
- Explicit `make compat-capture` (developer-only) regenerates expected files; requires a visible diff + decision note if semantics change.
- `manifest.json` hashes every input file and every expected output; lists Python package version, source git commit, capture argv, sanitization rules, traversal order (sorted relative paths).

**Normalization (exclude from equality / canonical bytes)**

- Absolute host paths (never in snapshot, plan, or plan digest)
- Wall-clock timestamps that are not frontmatter/Git commit semantics
- Terminal color, board column layout, file mtimes
- Host Git user, remotes with tokens

**Keep**

- Logical corpus/fixture name, marker-relative identity, source manifest digest, source Git commit
- Status, n, stream, path-grounded project, ruling integers, requested_by tokens, open_question ids, branch **state names**, dirty/contained flags, seat **names** (`master`/`sparring`), declared account_login **after sanitization**

**`git-topology.json` (representative and Git-bearing synthetics)**

Declare enough to reconstruct gate semantics: commit graph (parent SHAs or content ids), branch/ref names, which commits are contained in trunk, dirty-state added/modified/untracked paths as overlays on `tree/`, and synthetic identities. Tests materialize a temp repo; CI never needs a committed `.git`.

**Fixture matrix**

- `minimal` — one project, one SOW, one ruling
- `representative` — sanitized real slice from `../org` (`tree/` + `git-topology.json`; Git reconstructed in tests)
- `legacy-dark` — flat `sow/`, DARK files, grandfather WARN path
- `collisions` — duplicate `n`, duplicate LIVE ruling ids
- `invalid-identity` — malformed seats, missing `account_login`, same login on author+reviewer seats
- Go testdata — symlink escape, nested second marker, dirty tree, detached HEAD, missing origin, spaces in path

**Secret canaries:** plant `CANARY_SECRET_*` in seats/ssh comments and Git remote URLs; tests assert absence from snapshot, plan, logs, diagnostics.

## `migrate inspect` contract (2A)

Command: `bin/zeo migrate inspect --source PATH [--format json] [--output FILE]`

- Default: stdout only. `--format` only `json` in 2A.
- `--output` is the **only** production write (stdout is the default). Installation sequence:
  1. create temporary **sibling** of the destination
  2. mode `0600`
  3. write
  4. fsync the file
  5. close
  6. rename onto the destination
  7. fsync the **parent directory**
- Refuse output that would enter the source (`integrity.output_inside_source`):
  - lexical containment after `filepath.Clean` + `filepath.Abs`
  - resolved containment: `EvalSymlinks` on the output parent and any existing target
  - **not** string-prefix checks; for `rel, err := filepath.Rel(sourceRoot, outputPath)`, reject as inside when `err == nil && rel != ".." && !strings.HasPrefix(rel, ".."+string(filepath.Separator))`
  - apply the same predicate to resolved physical paths after symlink evaluation; paths beginning `..` plus a separator are outside, while names such as `..backup` remain inside
- No writes to source tree, Git index/refs/worktrees, runtime root, SQLite, modes, xattrs, mtimes. Production inspect is intrinsically read-only and does **not** fingerprint the source during normal operation.
- Deterministic canonical JSON (sorted object keys, sorted arrays by domain key: kind, identity, path).
- Every source object: disposition `preserve` | `transform` | `skip` | `conflict` | `unsupported` with stable `code` + message for non-preserve.
- Conflicts / unsafe ambiguity → **nonzero exit**, full report still emitted (`applicable: false`).
- Unsupported-but-safe → `unsupported` + preserve payload, never dropped.
- Canonical plan identity fields (no host paths): logical fixture/corpus name, marker-relative identity, source manifest digest, source Git commit, corpus-relative paths. Plan digest hashes canonical bytes excluding the digest field itself.
- Absolute `/Users/...` (or other host paths) may appear only in **noncanonical** human diagnostics on stderr, never in the snapshot, plan, or plan digest.
- Schema in `contracts/`; `additionalProperties: true`; unknown fields round-trip.

Diagnostic families: `discovery.*` `schema.*` `identity.*` `collision.*` `reference.*` `git.*` `authority.*` `unsupported.*` `integrity.*`

## Read-only / no-mutation proof (test-only)

Fingerprint code lives in `internal/migration/fingerprint_test.go` (or a dedicated internal test-support package). Production `migrate inspect` must not import it and must not fingerprint the source twice (or at all) during normal operation.

**Never use `git write-tree`.** It can write tree objects into `.git/objects`.

Baseline fingerprint is taken **before any potentially mutating Git command**. All Git inspection uses `GIT_OPTIONAL_LOCKS=0` and `git -c core.fsmonitor=false ...` so status cannot refresh the index or invoke a repository filesystem monitor. Disable pagers, interactive prompts, credential helpers, and external diff commands through the sanitized Git environment.

Fingerprint contents:

1. Recursive working-tree file list: relative path, mode, size, sha256, mtime (unix nano), explicitly excluding Git administrative storage
2. Resolve the index with `git rev-parse --git-path index` (linked worktrees may use a `.git` pointer file), then SHA-256 that resolved file when present
3. `git ls-files --stage -z`
4. `git diff --cached --raw -z`
5. `git status --porcelain=v2 --untracked-files=all`
6. `git for-each-ref` (heads, remotes, notes)
7. `git rev-parse HEAD`

Assert byte-identical fingerprints before vs after inspect. Additional cases: `--output` failure (unwritable dest) leaves source unchanged; inspect of a read-only source (`chmod` files 0444) still succeeds; reconstructed repos from `git-topology.json` cover dirty/clean/detached/missing-remote cases.

## Unit 2A test and CI matrix

Table-driven + fault injection. Minimum:

- Empty / missing marker / nested markers
- All golden corpora vs committed expected JSON (domain field equality, then **byte-identical** canonical inspect JSON on two runs)
- Unknown fields parse + re-emit
- Duplicate IDs, broken refs, cycles, malformed FM, invalid UTF-8, oversize, symlink escape
- Missing vs empty vs invalid vs inherited fields
- Randomized `os.Create` order vs deterministic traversal
- Reconstruct temp Git from `git-topology.json` (clean, dirty, detached HEAD, missing remote, spaces in repo path, multiple worktrees — **read** listing only)
- Identity: mismatch, author==reviewer declared logins
- Inspect output-file failure without source mutation
- Canaries absent
- Unit 1 recovery + launchd tests unchanged (no mocks)

**Gates (after origin/main Makefile):**

- `make verify-python`
- `make verify-go` (already `gofmt`, `go vet`, `go test -race ./...`)
- `make verify`
- `make go-unit1-gate-macos` on Darwin (CI `macos-unit1`)

Optional alias `make go-unit2a-gate` → subset of `verify-go` with a named test prefix; **not** a substitute for `make verify`. Extend `scripts/check_python_distribution.py` forbidden markers with `/compat/` only if hatch would ever pack it (today sdist is `/src`+`/tests`; still add a comment + test that `go test` binaries do not exec `python`).

CI: no new job required if tests live under `./...`. Linux-only green remains insufficient because macOS Unit 1 job stays required.

## Explicitly not in this slice

- `migrate apply`, receipts, generation/current pointer, SQLite import rebuild
- GC deletion, session close, live GitHub review verification
- Unit 3 org/cells/Steward/Challenger, actors, adapters, worktrees fleet, outcomes, messaging, Homebrew
- Sovereign Agent 0.7.0 import
- Python CLI/behavior changes
- Unix API migration methods

**Confirmation:** Units 2B and 3–11 will not be implemented in the 2A execution pass. After 2A acceptance (including `docs/decisions/go-unit2a-compatibility.md`), **stop for review**.
