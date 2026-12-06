---
name: Content Lint Hooks
overview: Wire content-lint into existing husky pre-commit/pre-push hooks so content and IR cannot be committed/pushed without passing, auto-install hooks via `make install`/`prepare`, and add a GitHub Actions workflow as the non-bypassable remote gate.
todos:
  - id: prepare-hooks-install
    content: "Add package.json prepare: husky + make hooks-install; document in AGENTS/CONTENT_LINT/help"
    status: completed
  - id: content-lint-changed
    content: Add scripts/content-lint-changed.mjs for staged/range modes
    status: completed
  - id: pre-commit-lint-staged
    content: Wire content/**/*.md through lint-staged to content-lint --no-tips
    status: completed
  - id: pre-push-content-lint
    content: Extend .husky/pre-push to run content-lint-changed on push range
    status: completed
  - id: gha-workflow
    content: Add .github/workflows/content-lint.yml for PR/push remote gate
    status: completed
isProject: false
---

# Content-lint git hooks + install path

## Current state

- [`.husky/pre-commit`](.husky/pre-commit) runs `npx lint-staged` (eslint/prettier only — no content files).
- [`.husky/pre-push`](.husky/pre-push) runs hygiene + `lint:ci` + typecheck + test — **not** `content-lint`, and **not** full `make verify`.
- Husky is a root dep, but root [`package.json`](package.json) has **no `prepare` script**, so `npm install` / `make install` does **not** install hooks in a new clone.
- No [`.github/workflows/`](.github/workflows/) yet — local hooks alone can be skipped with `--no-verify`.

## Approach

Enforce content-lint in three places (local commit, local push, remote CI). Install hooks automatically on `make install`.

```mermaid
flowchart LR
  clone[New clone] --> install["make install / npm install"]
  install --> prepare["prepare: husky"]
  prepare --> hooks[".husky pre-commit + pre-push"]
  commit[git commit] --> preCommit["lint-staged + content-lint staged"]
  push[git push] --> prePush["existing gates + content-lint changed"]
  push --> gha["GitHub Actions content-lint"]
```

## 1. Auto-install hooks in new environments

In root [`package.json`](package.json):

```json
"scripts": {
  "prepare": "husky"
}
```

In [`Makefile`](Makefile) `install` target (already `npm install`): document that prepare installs hooks. Add an explicit operator target:

```makefile
hooks-install: ## Install git hooks (husky) — also runs via make install / npm prepare
	@$(NPX) husky
```

Document in [`AGENTS.md`](AGENTS.md) and [`docs/CONTENT_LINT.md`](docs/CONTENT_LINT.md):

```bash
make install          # deps + husky hooks
# or on an existing clone:
make hooks-install
```

## 2. Shared changed-files runner

Add [`scripts/content-lint-changed.mjs`](scripts/content-lint-changed.mjs) so hooks/CI stay thin:

- Modes: `--staged` (pre-commit), `--range=<base>...HEAD` (pre-push / CI)
- Collect added/modified paths under:
  - `content/**/*.md`
  - `content/**/*.json` (e.g. labels sidecars only if detectKind supports them — skip unknown kinds)
  - committed IR if any under `packages/assets/public/episodes/*.ir.json` (not `.episode-cache/`, which is gitignored)
- If no matching files: exit 0 with a one-line skip message
- Else: `npx content-lint --no-tips <files...>` (errors hard-fail; tips off for quieter hooks)
- Fail closed on content-lint exit 1/3

## 3. Pre-commit (staged content must pass)

Update root `lint-staged` in [`package.json`](package.json):

```json
"content/**/*.md": [
  "node scripts/content-lint-changed.mjs --files"
]
```

Prefer calling the script with the file list lint-staged passes (or a dedicated `"content-lint --no-tips"` if the CLI already accepts multiple paths — it does). Use:

```json
"content/**/*.md": ["content-lint --no-tips"]
```

so each staged markdown batch is linted. Keep existing eslint/prettier globs unchanged.

## 4. Pre-push (pushed content must pass)

Extend [`.husky/pre-push`](.husky/pre-push) after existing gates (or before typecheck/test for faster fail on content):

```sh
node scripts/content-lint-changed.mjs --range="${REMOTE_REF:-origin/main}...HEAD"
```

Husky pre-push receives remote/url args; resolve the push range via `git rev-parse` / upstream (`@{u}` when set, else `origin/main`). If the range is empty (first push), lint all staged+committed content files in the push or fall back to `content/` trees present in HEAD.

Do **not** expand pre-push to full `make verify` in this change — only add content-lint.

## 5. GitHub Actions (cannot land without passing)

Add [`.github/workflows/content-lint.yml`](.github/workflows/content-lint.yml):

- Triggers: `pull_request` and `push` to `main`, path-filtered to `content/**`, `packages/content-lint/**`, `packages/episode-compiler/**`, `content-collections.ts`, and the workflow/script itself
- Steps: checkout (fetch-depth 0 for range), setup Node 22, `npm ci`, then:

```bash
node scripts/content-lint-changed.mjs --range="${{ github.event.pull_request.base.sha || github.event.before }}...HEAD"
```

- On `push` to main with empty `before`, fall back to linting all `content/**/*.md` via `npx content-lint content/daily-posts content/protocols content/episodes content/briefs`

This is the remote gate when someone uses `--no-verify`.

## 6. Docs

- [`docs/CONTENT_LINT.md`](docs/CONTENT_LINT.md): new “Hooks & CI” section (install, what runs when, how to reproduce locally)
- [`AGENTS.md`](AGENTS.md): note `make hooks-install` / prepare under operator commands
- [`Makefile`](Makefile) `make help`: mention hooks-install next to install

## Out of scope

- Replacing pre-push with full `make verify` (already diverges today; separate cleanup)
- Branch protection UI settings in GitHub (repo admin); workflow still runs on PR/push
- Linting gitignored `.episode-cache/*.ir.json` in hooks (local agent gate remains `make content-lint path=...`)
