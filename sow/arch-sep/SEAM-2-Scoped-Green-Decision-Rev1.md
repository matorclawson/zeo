# SEAM-2 — Scoped-Green Decision Request, Rev1  (SOW / gate-definition ruling)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (first commit gated on §4 ruling)
**Stream:** SEAM-2 · **Worktree:** `sovereignagents-seam-2` @ `b9209cf0` · base `86ceb474`
(freshly provisioned on the `riverar` device).
**Trigger:** whole-monorepo `verify-full` reds on a fresh-device provision — but the
failure is an unrelated app's missing secrets, not SEAM-2's surface. Requesting a
gate-definition ruling before the first commit lands.

---

## 1. Provisioning state (fresh `riverar` device — what's DONE and green)
- Worktree fetched from origin, HEAD `b9209cf0` / parent `86ceb474` verified (base intact).
- `.env` created from `.env.example`; `SA_MEDIA_ROOT` set to this device's vault
  (`/Users/riverar/Documents/SA_Media`, vault present + gate face + 144 faces ≥ 71 manifest).
- `npm ci` rc=0.
- `make link-fonts` ✓ (fonts symlinked to vault).
- **Type-producers (Rev6 §10-step-5) all green:** `prisma-generate` rc=0, `content-gen`
  rc=0 (15 collections / 130 docs), `build-brand` rc=0 (Mator/Quackster `.d.ts` emitted).
- **All SEAM-2 surface built + typechecked + linted CLEAN:** every `tsc --noEmit` pass;
  `@sa/brand` tsup build ok; `@sa/image` `cover-bundle.js` built ✓; test phase
  "No test files … code 0"; **marker count 0, no-unsafe count 0.** This is NOT the
  §10 type-starvation condition — types are produced and resolve.

## 2. The ONLY failure (byte-traced, unrelated to SEAM-2)
`verify-full` → `build` → `npm run build -ws` reds on **one workspace: `@sa/school`**
(`apps/school`, a Next.js 15 School-Backend app). Its `next build` **compiled
successfully** (`✓ Compiled successfully in 5.0s`, types valid) and then failed at
"Collecting page data" on **missing server env secrets**:
```
Error: ❌ Invalid/missing server environment variables:
  - SUPABASE_SECRET_KEY: required
  - GITHUB_CLIENT_ID / GITHUB_CLIENT_SECRET: required
Check apps/school/.env.local against .env.example
```
So: **env-only, not code.** `apps/school` needs its own `.env.local` with a Supabase
secret key + GitHub OAuth credentials — real account secrets that don't exist on this
fresh device and that I cannot and must not invent. (A related line 814 shows
`ffmpeg exited 1` on an audio-extract step — also fresh-device media infra, also not
SEAM-2 surface.)

## 3. Why this is a gate-definition question, not something I fix or bypass
- `@sa/school` is **not** one of SEAM-2's six engine packages (`render-remotion`,
  `image`, `office-hours-scenes`, `comic-slides`, `comic-episodes`, `comic-primitives`).
  It has **zero intersection** with brand-token conversion — it's a backend auth app.
- Every package SEAM-2 actually touches is green (§1). The whole-monorepo `verify-full`
  reds solely because an unrelated app lacks OAuth secrets on this machine.
- The DoD says "green `verify-full`." I will **not** unilaterally redefine that to exclude
  a failing app, even an obviously-unrelated one — the gate definition is Master's.
- I also will not invent `@sa/school`'s secrets (Supabase/GitHub account credentials).

## 4. RULING REQUESTED
Which is the SEAM-2 conversion gate on this device?
- **(a) Scoped green** — SEAM-2's six engine packages + `@sa/brand` build/typecheck/lint
  clean, plus per-conversion render-verify (SA byte-identical / AIPE second-brand). The
  `@sa/school` OAuth-secret gap and the ffmpeg step are out-of-scope fresh-device infra,
  tracked but not blocking brand-token conversion. **← my recommendation.**
- **(b) Whole green first** — provision `apps/school/.env.local` (Supabase + GitHub OAuth
  secrets — operator-held) and the media/ffmpeg infra so `verify-full`-whole is green
  before any conversion commit.

**Recommendation: (a).** Coupling brand-token conversion to an unrelated backend app's
OAuth-secret provisioning blocks SEAM-2 on infra it doesn't touch. The honest gate for a
verdict-repair stream is: the packages it converts build+typecheck+lint clean, and the
render is the verdict at each step. A scoped `verify` over the six packages (+ brand) is
the right instrument; whole-monorepo `verify-full` is the wrong instrument on a fresh
device that hasn't provisioned unrelated app secrets. But it's the DoD's wording, so it's
your call to scope it.

## 5. If (a): the scoped gate I'd run per conversion
`npm run build -w @sa/<pkg> && tsc --noEmit` for the touched package(s), the acceptance
grep for that package → its expected count, and the render-verify (the actual verdict).
I'll define the exact scoped-verify invocation and bring it for confirmation before the
first conversion, so the instrument is agreed, not improvised.

## 6. Held pending this ruling
No commit lands until §4 is ruled — not the boundary-doc commit, not any conversion. The
boundary-doc reconstruct-and-commit (its own `docs(seam-2):` commit) is queued as the
first action AFTER the gate is agreed, since even a docs commit should land against a
known-green (scoped or whole) tree.

## 7. Changelog
- **Rev1 — 2026-07-09:** filed after fresh-`riverar`-device provisioning reached green on
  all SEAM-2 surface but whole `verify-full` red on `@sa/school` missing OAuth/Supabase
  secrets (env, not code, out-of-scope). Requested scoped-green-vs-whole-green ruling;
  recommended scoped. All commits held pending.
