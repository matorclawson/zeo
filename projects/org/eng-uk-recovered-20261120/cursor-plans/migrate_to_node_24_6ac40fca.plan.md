---
name: Migrate to Node 24
overview: Raise the project Node floor from >=22 to >=24, align Makefile/doctor and typings, add a local version pin, then reinstall and verify on Node 24.
todos:
  - id: engines-types
    content: Bump package.json engines (node >=24, npm >=11) and @types/node to ^24
    status: completed
  - id: makefile-nvmrc
    content: Align Makefile doctor to >=24; add .nvmrc with 24
    status: completed
  - id: install-verify
    content: npm install on Node 24; run doctor, typecheck, test, build
    status: completed
isProject: false
---

# Migrate to Node 24

Current state: [`package.json`](package.json) requires `node: ">=22"` / `npm: ">=10.9"` and pins `@types/node` to `^22.16.5`. [`Makefile`](Makefile) `doctor` still checks `>=20`. No `.nvmrc`, CI, or Docker pins. npm + `package-lock.json` only.

## Changes

1. **[`package.json`](package.json)**
   - `engines.node`: `>=22` → `>=24`
   - `engines.npm`: `>=10.9` → `>=11` (Node 24 ships npm 11)
   - `devDependencies.@types/node`: `^22.16.5` → `^24`

2. **[`Makefile`](Makefile)** `doctor` (lines ~167–171)
   - Change the major check and messages from `>=20` to `>=24` so they match `engines`.

3. **Add [`.nvmrc`](.nvmrc)**
   - Contents: `24` (gives fnm/nvm/asdf a concrete pin; none exists today).

4. **Lockfile**
   - Run `npm install` on Node 24 so [`package-lock.json`](package-lock.json) picks up root `engines` + `@types/node@24`.

5. **Verify**
   - `make doctor`
   - `npm run typecheck`, `npm test`, and a quick `make build` (or the repo’s usual verify target) on Node 24.

## Out of scope / external

- **Vercel**: no in-repo runtime file. Updating `engines.node` is enough for Vercel’s package.json engines detection; confirm the project dashboard shows **24.x** after deploy if it doesn’t pick it up automatically.
- No dependency blockers found for Node 24 (Vite/Vitest/ESLint engines already allow it).

## Default choices

- Keep minimum-floor style (`>=24`) rather than `24.x`-only, matching the existing `>=22` pattern.
- Add `.nvmrc` only; skip README Node docs unless you want that in the same change.