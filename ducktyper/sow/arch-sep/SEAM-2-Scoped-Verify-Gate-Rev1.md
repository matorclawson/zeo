# SEAM-2 — Scoped-Verify Gate Definition, Rev1  (SOW / the per-conversion instrument, for ratification)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE` (pending Master ratify §6)
**Stream:** SEAM-2 · **Worktree:** `sovereignagents-seam-2` @ `b9209cf0` · base `86ceb474` · device `riverar`.
**Purpose:** per Master's scoped-green ruling — define the conversion gate as ONE written,
repeatable instrument, run IDENTICALLY at every package conversion, so "scoped green" means
one specific thing (the discipline D1 applied to F-b: define the gate as an artifact, then
run it identically). Ratify §6 before the first conversion.

---

## 1. Scope of the gate
The gate runs against the TOUCHED package(s) of a single conversion — NOT whole-monorepo
`verify-full` (which reds on `@sa/school` OAuth secrets + ffmpeg media-infra, both
out-of-scope fresh-device provisioning debt per the scoped-green ruling). SEAM-2's six
engine packages + `@sa/brand` are the surface; the render is the verdict.

## 2. The four-part gate (run in order, per conversion)
For a conversion touching package(s) `@sa/<pkg>`:

**Part A — build + typecheck (the touched packages)**
```
npm run build -w @sa/<pkg>        # for each touched pkg (source-first pkgs echo no-op; that's a pass)
npm run typecheck -w @sa/<pkg>    # OR: tsc -p packages/<pkg>/tsconfig.json --noEmit
```
Pass = rc 0, zero `error TS`. (Producers already run at provision; if a conversion adds a
descriptor-type dependency, re-run the relevant producer first — noted per conversion.)

**Part B — lint (the touched packages), with the F-a caution BAKEN IN**
```
npx eslint packages/<pkg>/src --max-warnings=0
```
Pass = clean. **BINDING F-a caution:** if a red appears in `hud-sm-shorts/src/brand/*`
(only reachable if the R-share edit or a schema ripple touches HUD — my conversion targets
never include it), diagnose it against D1's **66-signature `no-unsafe-*` projectService
baseline FIRST**. A brand-dir red is almost certainly the foreign F-a condition, not the
conversion. Do NOT attribute a brand-dir lint red to SEAM-2 work without ruling out the
baseline; if it isn't the known baseline, STOP and report to Master.

**Part C — acceptance grep (the leak going to zero for THIS package)**
The per-package expected post-conversion count and HOW each hit clears (from the boundary
doc §5 ledger — gate and arbiter stay coupled):
```
grep -rnE "@sa/brand[\"'/]" packages/<pkg>/src --include='*.ts' --include='*.tsx' | grep -v "@sa/brand-descriptor" | wc -l
```
| Package | Pre-count (functional) | Clears via | Expected POST count |
|---|---|---|---|
| comic-episodes | 3 | import→descriptor-adapter | **0** |
| comic-slides | 8 | import→descriptor-adapter | **0** |
| comic-primitives | 13 | import→descriptor-adapter (incl. `tokens.ts` re-export) | **0** |
| render-remotion | 7 | imports→adapter + **delete 2 `tokens.dead/`** + `tokens.ts` re-export | **0** |
| office-hours-scenes | 23 | import→descriptor-adapter | **0** |
| image | 11 | imports→adapter + **rewire `build-bundle.ts:33` esbuild alias (injection)** + pillarMaps `pillars` slice | **0** |
Every package's post-count is **0**, but `render-remotion` and `image` reach 0 partly via
NON-import mechanisms (dead-line deletion; esbuild-alias rewire) — so "grep=0" for those is
verified together with those specific dispositions, not import-swap alone. The comment/JSDoc
refs (`atomic-orbital-pattern.tsx:7`, `renderBrandPrimitive.ts:41`) are scrubbed when their
package is touched. **Whole-stream grep=0 across all six = the DoD's mechanical half; this
per-package table is how it's reached incrementally.**

**Part D — render-verify (THE VERDICT — the thing whole-verify-full cannot do)**
The conversion is not done when A–C pass; it's done when the render proves it:
- **SA byte-identical:** render the package's surface under `--brand=sovereign-agents`,
  compare against the pre-conversion render — **byte-identical** (sha match), EXCEPT
  FORK-COLORS consumers (boundary doc §3.3: `colors.ts`-vs-`designTokens` drift —
  foregroundDim 65/55, navy 220/224) which are **legitimately eye-judged-different** and
  called out per render so a real change isn't misread as regression.
- **AIPE second-brand:** render the same surface under `--brand=aipe-quackster` —
  correctly-AND-differently branded, eye-judged. This is the proof no SA token leaked — the
  exact test that would have caught the original SEAM leak.
Operator runs the render + holds the eye-verdict (R5 taste). No conversion commits without
its render-verify passing.

## 3. What "one conversion" commits (per R-commit ruling: atomic, one per package)
Inject (config: shared `resolveActiveBrand` + `virtual-active-brand.brand.yaml` specifier)
+ convert (source: import→adapter) + delete the dead `@sa/brand` alias + boundary-doc entry
+ changelog + SOW mirror — ONE commit, gated by Parts A–D. `render-remotion` split
pre-approved (shared piece may land before dependents); I flag its seam-shape when reached.

## 4. Order (smallest-first, per the ruling)
comic-episodes (3) → comic-slides (8) → comic-primitives (13) → render-remotion (7, incl.
tokens.dead delete + the shared piece) → office-hours-scenes (23) → image (11, incl.
pillarMaps `pillars` slice + build-bundle alias). `@sa/atmospherics` = downstream STOP-gate:
recon + candidate split-line to Master, NO conversion, before any atmospherics-dependent
consumer.

## 5. Precedence: this gate runs the same every time
The invocation in §2 is fixed. Each conversion substitutes only `<pkg>` and reads its
expected count from the §2-C table. No per-conversion improvisation of the gate; changes to
the gate itself are a new Rev of THIS doc, ratified by Master — not an ad-hoc tweak mid-run.

## 6. RATIFY REQUESTED
Confirm §2 (A–D) as the fixed per-conversion instrument, the §2-C per-package expected-count
table, and the §2-B F-a lint caution. On ratify, first action is the boundary-doc
reconstruct-and-commit (`docs(seam-2):`), then the R-share selector move (isolated-verified,
STOP-and-report), then conversion #1 (comic-episodes) against this gate.

## 7. Changelog
- **Rev1 — 2026-07-09:** defined the scoped-verify gate as a ratifiable artifact per Master's
  scoped-green ruling — build+typecheck, lint (with F-a caution), per-package acceptance grep
  with expected-count/disposition table (coupled to boundary doc §5), and the render-verify
  verdict (SA byte-identical / AIPE second-brand). Awaiting ratify before conversion #1.
