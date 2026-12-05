---
name: Fix verify-full lint
overview: "Unblock `make verify-full` by stopping ESLint from linting the stale, gitignored `.content-collections/` directory and removing that directory in `make clean`. The earlier `astro: command not found` is a missing-install symptom, not a separate code bug."
todos:
  - id: eslint-ignore
    content: Add .content-collections/** to eslint.config.mjs ignores
    status: completed
  - id: make-clean
    content: Remove .content-collections in Makefile clean target
    status: completed
isProject: false
---

# Fix verify-full lint on `.content-collections`

## Diagnosis

**Lint failure (the real blocker)**  
[`make verify-full`](Makefile) runs `clean-all` → install → `verify` → `lint`. Lint runs `npx eslint .`, and [`eslint.config.mjs`](eslint.config.mjs) ignores `.astro/**` but **not** `.content-collections/**`.

`.content-collections/` is:
- Already in [`.gitignore`](.gitignore)
- **Not** produced by current deps (no `@content-collections` package; site uses Astro content collections / `.astro/`)
- **Not** removed by [`clean` / `clean-all`](Makefile) (those only wipe `dist`, `.astro`, `node_modules`)

So a leftover cache file (`.content-collections/cache/content-collection-config.mjs`) survives the “clean” install and trips `@typescript-eslint/no-unused-vars` / recommended unused-vars on generated `_content`. That matches the path in your log.

**`astro: command not found`**  
[`make dev`](Makefile) → `npm run dev` → `astro dev`. That fails when `node_modules/.bin/astro` is missing (you ran `dev` before install). After a successful install, `make dev` should work; no Makefile/script change required unless you still see it with `node_modules` present.

```mermaid
flowchart LR
  verifyFull[verify-full] --> cleanAll[clean-all]
  cleanAll --> install[npm install]
  install --> lint[eslint .]
  stale[".content-collections leftover"] --> lint
  lint --> fail[lint Error 1]
```

## Changes

1. **Ignore generated leftover in ESLint** — in [`eslint.config.mjs`](eslint.config.mjs), add `.content-collections/**` next to the existing `.astro/**` ignore (same rationale: generated / not source of truth).

2. **Wipe it on clean** — in [`Makefile`](Makefile) `clean` target, also `rm -rf .content-collections` so `verify-full` cannot leave a lint-breaking stale tree.

No changes to source under `src/` or to content-collection config: the failing file is not owned by this repo anymore.

## Verify

On the machine that failed:
- `rm -rf .content-collections` (or rely on updated `make clean`)
- `make lint` should pass
- Optionally re-run `make verify` (or full `verify-full` if you want the clean-install path)

After install: `make dev` should start Astro on port 8080.
