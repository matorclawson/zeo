---
name: dt CLI coverage
overview: Close the evidenced everyday-workflow `dt` gaps (gate verbs + atomic worktree provision), fix make-routing error copy, and land the still-open doctrine wording that caused streams to hesitate this session.
todos:
  - id: gate-verbs
    content: Add dt hygiene-check, lint-ci, dep-lint-gate, format, format-check, hooks-install; thin-wrap Makefile
    status: completed
  - id: worktree-provision
    content: Add dt worktree-provision (.env symlink + install + link-media/fonts); document in CLI.md + WORK-REPO.md
    status: completed
  - id: covers-sfx-caps
    content: Add dt image-covers-all-protocols; fix sfx-enum make→dt error copy; regenerate capabilities
    status: completed
  - id: doctrine-open
    content: Fix WORK-REPO rebase wording; sync .agents/profiles/zeo-master.md; add background-task standing instruction
    status: completed
isProject: false
---

# dt CLI coverage gaps (post–Master 2026-08-19)

## Live-repo corrections to the brief

Before building: several rows in §01 are already covered or mislabeled.

| Brief claim | Live fact |
|-------------|-----------|
| `link-media` + 6 siblings have no `dt` twin | **Already have** `dt link-media`, `link-fonts`, `link-compiled`, `link-music`, `link-sfx`, `link-anchors`, `link-recordings` ([`packages/cli/src/commands/media.ts`](packages/cli/src/commands/media.ts)) |
| `insurance-all` / `-verify` only partial | **Already** `dt insurance --all` / `dt insurance --verify <dir>` (Makefile is a thin wrapper) |
| `sfx-generate` needs a `dt` twin | Make target **hard-fails** (“never ported”); real SFX face is `dt sfx-enum` / `sfx-enum-check` |
| `dt verify` missing hygiene/lint | `dt verify` → `make verify`, which **already runs** hygiene-check + lint:ci (+ more). Gap is **standalone verbs** for the lighter hand-assembled ritual, not absence from verify |

Real gaps that still match session evidence: **`hygiene-check`**, **`lint-ci`**, **`dep-lint-gate`**, **`format` / `format-check`**, **`hooks-install`**, **atomic worktree provision**, **`image-covers-all-protocols`**, **sfx drift messages saying `make sfx-enum`**, plus still-open doctrine in [`WORK-REPO.md`](.claude/WORK-REPO.md) / [`.agents/profiles/zeo-master.md`](.agents/profiles/zeo-master.md).

```mermaid
flowchart LR
  subgraph today [Today merge ritual]
    A[make hygiene-check] --> B[npm typecheck]
    B --> C[make lint-ci]
    C --> D[make test]
  end
  subgraph after [After]
    E[dt hygiene-check] --> F[npm typecheck]
    F --> G[dt lint-ci]
    G --> H[npm test]
    I[dt verify] --> J[full suite including both]
  end
```

## Approach (concrete verb shapes)

Flat verbs per [`docs/CLI.md`](docs/CLI.md). Makefile stays thin wrappers that call `$(DT) …`. Logic goes in `packages/cli/src/ops/` where reusable; handlers in `packages/cli/src/commands/`.

### 1. Everyday gate verbs (Priority 1)

Add to [`packages/cli/src/commands/gates.ts`](packages/cli/src/commands/gates.ts) (and/or `ops.ts` for hooks):

| Verb | Implementation |
|------|----------------|
| `dt hygiene-check` | Port the `find packages …` recipe from Makefile into a small `ops/gates/hygiene-check.ts` (or `.mjs`); exit `1` on strays |
| `dt lint-ci` | `npm run lint:ci` via existing `runNpm` |
| `dt dep-lint-gate` | `npx tsx scripts/dep-lint-gate.ts` (keep script; dt is the operator face) |
| `dt format` / `dt format-check` | `npx prettier --write` / `--check` with the same globs as Makefile |
| `dt hooks-install` | `npx husky` — satisfies the stale `OPS_TARGETS` entry in [`generate-capabilities.mjs`](packages/cli/src/ops/capabilities/generate-capabilities.mjs) that already lists `hooks-install` with no registered verb |

Wire Makefile targets to `$(DT) …` so make and dt stay twins.

**Merge ritual guidance:** Update [`AGENTS.md`](AGENTS.md) / [`WORK-REPO.md`](.claude/WORK-REPO.md) to state that the full merge gate remains **`dt verify`**, and that the common four-step loop can be composed with `dt hygiene-check` + `dt lint-ci` (plus typecheck/test) when a stream intentionally wants the lighter pre-push-shaped subset — without inventing a third composite verb.

Do **not** add a dead `dt sfx-generate`. Fix drift copy instead (below).

### 2. Atomic worktree provision (Priority 2)

Add **`dt worktree-provision`** (flat; not nested `dt worktree add`):

Flags (proposed):
- `--path=<abs-or-rel>` (required) — existing empty dir or path for `git worktree add`
- `--branch=<seat/topic>` (required when creating)
- `--from=<ref>` default `origin/main`
- `--skip-create` — provision an already-added worktree (env + install + links only)

Atomic steps (fail closed; print which step failed):

1. **Create** (unless `--skip-create`): `git worktree add -b <branch> <path> <from>`
2. **`.env` symlink** from the primary worktree (first entry from `git worktree list --porcelain` whose path contains a real `.env`, or the worktree whose `.git` is a directory). Refuse to invent secrets; if no source `.env`, exit `3` with Fix: create `.env` in the main checkout first.
3. **`npm install`** in the new tree (`dt install` semantics).
4. **`dt link-media` + `dt link-fonts`** if `SA_MEDIA_ROOT` is set; otherwise warn and exit non-zero only if render paths are required later (prefer: require `SA_MEDIA_ROOT` and fail with Fix, matching `link-media` today).

Document in [`docs/CLI.md`](docs/CLI.md) and a short note in [`WORK-REPO.md`](.claude/WORK-REPO.md). Cite Master’s RULING-261 intent in comments/docs even though that ruling file lives outside this work repo.

### 3. Category twins + trust seams (Priority 3)

- **`dt image-covers-all-protocols`**: port the Makefile loop in [`Makefile` ~1152](Makefile) into a `dt` handler (call `@sa/image` CLI the same way); make wraps dt.
- **SFX error copy**: in [`packages/cli/src/ops/sfx/generate-sfx-enum.mjs`](packages/cli/src/ops/sfx/generate-sfx-enum.mjs), change `Run: make sfx-enum` (and generated-block header) to **`dt sfx-enum`** / `dt sfx-enum-check`.
- Regenerate capabilities (`dt capabilities`) so `CAPABILITIES.md` / JSON list the new verbs and stop implying make-only faces for OPS_TARGETS.

### 4. Still-open doctrine / process (cheap, same PR or immediate follow-up)

| Item | Fix |
|------|-----|
| [`WORK-REPO.md`](.claude/WORK-REPO.md) “rebasing … denied” | Narrow to: **rebase/force-push/delete while on trunk** denied; **own-branch rebase onto `origin/main` is the normal merge-prep act** (align with [`check-trunk-guard.sh`](.claude/hooks/check-trunk-guard.sh) and fixed [`zeo-master.md`](.claude/agents/zeo-master.md)) |
| [`.agents/profiles/zeo-master.md`](.agents/profiles/zeo-master.md) | Sync MASTER PERMISSIONS text with `.claude/agents/zeo-master.md`; drop broken `@claude-md/CLAUDE.md` import if still present |
| §04 background-task pattern | Add a short standing rule under WORK-REPO (or stream seat doc): **a stream must await/poll its own long-running shell jobs; Master-spawned-agent completion notifications do not fire for subprocesses the stream started itself** |

## Out of scope

- Reviving `sfx-generate` library generation
- Duplicate `dt insurance-all` / `insurance-verify` verbs (flags already exist)
- Harness-level Cursor notification fix for stream self-subprocesses (docs only unless product changes land elsewhere)

## Verification

- `npx dt commands --json` lists every new verb
- `dt hygiene-check`, `dt lint-ci`, `dt dep-lint-gate`, `dt format-check`, `dt hooks-install` exit 0 on a clean tree
- `make hygiene-check` / `lint-ci` / etc. still work via dt wrappers
- Manual: `dt worktree-provision --skip-create --path=<existing-wt>` on a worktree missing `.env` + links → after run, `.env` symlink + vault links present
- `dt sfx-enum-check` failure text mentions `dt sfx-enum` only
- `dt agent-smoke` / `dt capabilities-check` green after capabilities regen
