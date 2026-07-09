# SOW · D1 · Authoring Tooling — Rev 3 (ESCALATION: gate-green blocked by a repo condition, not D1 code)

**Supersedes nothing in Rev 2's rulings/riders — those stand. This ADDS one escalation
(§E) and records D1-A content as DONE-pending-a-shared-gate-question.**

<!--
REVISION HISTORY (§5 — new incremented name; never rewritten in place).
Rev 1 — recon + field contract. Rev 2 — Master ruling folded, cleared to build.
Rev 3 (this file) — TRIGGER: a PAID failure — `make verify` fails on a fresh d1
  worktree with 298 typed-lint errors in packages NOT touched by D1 (db,
  episode-visuals). Root-caused to unbuilt generated types, not code. Escalates
  the gate-sequencing question to Master. D1-A content is complete + committed-
  standard-blocked ONLY by this shared condition.
-->

## §E. ESCALATION — `make verify` red on a fresh worktree from unbuilt generated types

**What happened.** D1-A is one new file: `docs/authoring/moments-markdown-SKILL.md`
(a docs `.md`, no code). Running the committed pre-commit gate (`make verify`) on the
freshly-provisioned `feat/d1-authoring-tooling` worktree fails with **298 eslint errors
across packages D1 never touched** — `packages/db/src/client.ts` (4) and broad
`packages/episode-visuals/src/**` incl. `__harness__` (294).

**Root cause (byte-traced, full-log enumerated — not a summary):**
- All errors are the same signature: `no-unsafe-assignment` / `no-unsafe-member-access`
  / `no-redundant-type-constituents` — eslint's typed rules reading a type that
  **resolves to `any`**. `db/client.ts:18` literally says `'PrismaClient' is an 'error'
  type that acts as 'any'`.
- **`error TS count: 0`** — there are NO real TypeScript errors. This is typed-lint
  starved of generated/built types, not broken code.
- **Mechanism (Makefile):** `make verify` runs `lint:ci` + `typecheck` + `test` but
  does NOT run the type-PRODUCERS. Those run only under `make verify-full`:
  `clean → install → build-brand → generate-tool-tokens → content-gen →
  prisma-generate → verify → build`. On a fresh worktree, `db`'s Prisma client and
  `episode-visuals`' upstream `.d.ts` have never been generated/built, so the typed
  lint reads `any` and fails.
- **Proof it's environment, not code:** the identical files lint GREEN (a) in isolation
  with `--no-cache`, and (b) in the main worktree (same base `86ceb474`) whose generated
  artifacts were built by the prior epoch. Same bytes, different build state. Cache-bust
  did NOT clear it (ruling out stale cache); worktree isolation is proven (d1 `.git` is a
  worktree-file, main tree clean, no cross-pollution).

**Why D1 does NOT fix this (circle of control, §7):**
- Nothing in `db` or `episode-visuals` is broken — there is no D1 code to change, and
  editing another stream's packages to quiet a gate is exactly the scope-creep the
  doctrine forbids.
- The fix is a BUILD/SEQUENCING act (run the generate+build steps, i.e. `verify-full`
  or the specific producers, before the gate). Whether the per-stream commit gate should
  be `verify-full` (not bare `verify`) on a fresh worktree, OR whether provisioning
  should run the producers as a 6th ritual step, is a **shared-gate-config decision =
  Master's**, not a stream's to decide by running ad-hoc build targets.

**RULING REQUESTED (one of):**
- **E-a:** D1 runs `make verify-full` (or the minimal producer set: `build-brand`,
  `content-gen`, `prisma-generate`) once in the worktree to populate generated types,
  THEN commits against `make verify`. (Likely correct; it's what `verify-full` exists
  for — but it's slow and it's a sequencing choice Master owns.)
- **E-b:** The worktree ritual gains a step-6 "run the type-producers" so every stream's
  fresh worktree can pass the commit gate. (A doctrine/provisioning change.)
- **E-c:** Something else — this is a base/gate-config finding Master wants handled
  centrally (it will hit EVERY stream that provisions a fresh worktree, not just D1).

**ISSUE-FIRST STATUS (§0.1) — the important part:**
D1-A does NOT block issue #1. The skill file is COMPLETE, correct, schema-traced, and
sitting in the worktree at `docs/authoring/moments-markdown-SKILL.md` (sha256
`586529394eb49825f89dce3bc76965ab243627065515ed24e53cf6890d21e5a7`, 343 lines, all 8
formats + both riders + glob hazard, guard-verified). The operator can author from it
TODAY whether or not it is committed tonight. I have STOPPED grinding the commit (4
attempts is already past the point where continuing would itself be the failure mode)
and escalated rather than force a green by touching foreign code.

**D1-B STATUS:** not started. Its build-step-1 resolution gate (Rev 2 §3) will hit this
SAME unbuilt-types condition when it tries to import from `content-collections.ts` under
type resolution — so E's ruling likely also unblocks D1-B's gate. Holding D1-B until the
ruling, since building it just to hit the same wall wastes operator pastes.

## §NEXT (pending ruling)
On E-a/E-b: run the producers, re-run `make verify` (expect green — my file lints clean
in isolation), commit D1-A, then start D1-B build-step-1. On E-c: await Master's central
fix, keep D1-A usable-from-file in the meantime.
