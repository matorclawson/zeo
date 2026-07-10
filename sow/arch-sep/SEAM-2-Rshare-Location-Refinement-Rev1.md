# SEAM-2 — R-share Location Refinement, Rev1  (SOW / one confirmation before the selector move)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (R-share edit gated on §3 confirm)
**Stream:** SEAM-2 · **Worktree:** `sovereignagents-seam-2` @ `ceb664b0` (boundary doc r3 tracked) · base `86ceb474` · device `riverar`.
**Trigger:** the R-share pre-edit recon surfaced a byte-level constraint that refines
Master's ruled location (`@sa/brand-descriptor/select`). Filing the refinement rather than
self-granting a change to a ruling. Small; one confirmation.

---

## 1. The constraint the bytes impose (why `/select` needs refining)
Master ruled: move `resolveActiveBrand` from `hud-sm-shorts/brand.config.mjs` to
`@sa/brand-descriptor/select`, pure/zero-dep. The recon shows a hard conflict:
- **`resolveActiveBrand` is fs-touching** — it uses `node:fs` + `node:path`,
  `readdirSync(BRAND_DIR)`, `existsSync`. It reads the brand directory from disk. It is
  **node-side logic**, not pure.
- **`@sa/brand-descriptor` has an explicit PURITY LAW** (its own `package.json`
  description): *"Pure core (no node built-ins, no React/framer/tailwind, no @sa/brand)
  loads in every context by construction; fs loading lives behind ./node."* Its exports
  are `.` (pure `index.ts`) and `./node` (fs-touching `node.ts`).
- **Therefore the selector CANNOT live in the pure `.` entry or a pure `/select`** without
  breaking the load-in-every-context guarantee that is the descriptor package's entire
  reason to exist (SEAM-01). A pure subpath importing `node:fs` would violate the
  purity-guard test that pins that birth condition.

So the refinement is only about the pure/node boundary, NOT about whether to share
(share = ruled, correct). The selector must sit behind the `./node`-class boundary.

## 2. Options (both honor the purity law)
- **(a) Add to the existing `./node` subpath.** `node.ts` already exists as the fs-loading
  home; `resolveActiveBrand` joins it. Minimal; no new export; respects the existing
  pure/node split exactly. Import site: `@sa/brand-descriptor/node`.
- **(b) New node-side `./select` subpath.** A new fs-touching entry parallel to `./node`
  (NOT pure like `.`). Matches Master's named location `/select`, keeps *selection*
  conceptually distinct from *loading*. Import site: `@sa/brand-descriptor/select`.
  **← recommended:** it is Master's named location, clarified as node-side; and
  select-vs-load are genuinely different concerns worth separate subpaths (one resolves an
  id→path, the other parses yaml→descriptor).

Either way the pure `.` core stays pure; the purity-guard test stays green; the selector is
imported from a node-side subpath by node-side callers (render configs, CLIs).

## 3. CONFIRM REQUESTED
- **R-share-loc:** (b) node-side `./select` subpath [recommended], or (a) fold into
  existing `./node`? Either is correct; (b) matches your named location clarified as
  node-side.

## 4. Two findings from the same recon (recorded; not blocking)
- **Isolated HUD lint is CLEAN — 0 `no-unsafe`, not 66.** Captured pre-edit baseline:
  `eslint packages/hud-sm-shorts/src --max-warnings=0` → **rc=0, no-unsafe=0**
  (`/tmp/seam2-baseline-hud-pre.log`). This CONFIRMS D1's finding as you relayed it: the
  66-signature red is the **bulk `eslint .` projectService** condition, NOT the isolated
  lint. So the gate's Part-B isolated lint is the honest instrument, and the R-share
  before/after diff is sharp: after the edit, isolated HUD lint must STILL be 0 — any
  non-zero is my edit, not the foreign baseline (which is clean in isolation). The
  captured-clean baseline makes attribution unambiguous.
- **`BRAND_DIR` is `process.cwd()`-relative** (`resolve(process.cwd(),"..","..","content/
  definitions/brand")`) — the §1b-class cwd fragility. The move preserves this contract:
  the resolver still runs in the *caller's* cwd, so lift-and-shift keeps behavior
  identical. I do **NOT** de-fragile it in this move (scope discipline — §1b is its own
  concern, not to be folded into the selector-share). Flagged so the cwd assumption is a
  known-carried property, not an accident.

## 5. The move, once R-share-loc is confirmed (for reference)
Lift `resolveActiveBrand` (+ its `DEFAULT_BRAND`, `BRAND_DIR`, R5 fail-closed/log/one-read
logic) verbatim into the chosen node-side home; re-export or import it from
`hud-sm-shorts/brand.config.mjs` (which becomes a thin re-export preserving the one-read-site
rule). Its own commit. Isolated-verified: descriptor pkg lint/typecheck green + HUD isolated
lint still 0 (vs the captured baseline). STOP-and-report green before conversion #1.

## 6. Changelog
- **Rev1 — 2026-07-09:** filed after R-share pre-edit recon. Purity-law constraint refines
  `/select` to a node-side subpath (selector is fs-touching; descriptor pure `.` core must
  stay pure). Recommended (b) node-side `./select`. Recorded: isolated HUD lint clean (0,
  not 66 — bulk-only), sharpening the before/after diff; `BRAND_DIR` cwd-relative carried
  as-is (lift-and-shift, not de-fragiled). Awaiting R-share-loc confirm before the edit.
