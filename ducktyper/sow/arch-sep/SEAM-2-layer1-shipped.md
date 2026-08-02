---
sow: arch-sep
project: ducktyper
rev: b
created: 2026-07-11
updated: 2026-07-11
supersedes: a
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-seam-2
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 6396bd541067382859aaa92c2350229e957e7e6d     # filled by the filing script (durability tripwire)
last_head_work_repo: sovereignagents-seam-2@4504e024   # Layer 1 commit -- LOCAL, push/merge pending Master (S4)
issue_first: true
ledger:
  - claim: layer1-comic-slice-schema-and-descriptor
    state: SHIPPED
    commit: sovereignagents-seam-2@4504e024
    check: "scoped gate (Scoped-Verify-Gate-Rev2, touched pkg @sa/brand-descriptor): cd packages/brand-descriptor && npx tsc -p tsconfig.json --noEmit -> rc0, no error TS; npx eslint packages/brand-descriptor/src --max-warnings=0 -> rc0; parse-through-schema via parseBrandDescriptor -> SA parses, comic 8/8 refs resolve (captionBg->cardCream=40 25% 95%), AIPE .comic undefined"
    gate: "Scoped-Verify-Gate-Rev2 Part A (typecheck; source pkg has no build) + Part B (isolated lint) + parse-proof (behavior, not presence)"
---

# SEAM-2 — Layer 1 SHIPPED + self-correction (rev b)

> Layer 1 (the comic capability slice) is committed under the ratified scoped
> gate. This rev also corrects the record: my rev-a R-gate-scope escalation was
> redundant -- that question was already ruled. Named plainly, not buried.

## A. Self-correction (first-class; the misstep and its fix)
Rev a (`SEAM-2-layer1-gate-escalation.md`) requested **R-gate-scope** -- whether
Layer 1 could commit scoping its gate to its own surface rather than being
blocked by a whole-monorepo `make verify` red. **That was already ruled.**
`SEAM-2-Scoped-Verify-Gate-Rev2.md` is `ACTIVE`, ratified by Master
(R-alias-lifetime); its §1 defines the SEAM-2 gate as scoped to a change's
**touched package(s)**, NOT whole-monorepo `verify-full`. I filed rev a before
reading my own stream's chain -- the §9 error (the SOW chain is the state; I
resumed on partial context: two SOWs + the ruling message, not the full dir).
Reading the chain *before* idling on the escalation caught it. **Rev a is
SUPERSEDED; no ruling on R-gate-scope is needed.**

*Process lesson (for the next fresh Claude): a resume on partial context must
list its own `sow/<stream>/` and read the live chain before escalating -- the
answer may already be filed. Boot should include the chain read, not just the
work-worktree recon.*

## B. Layer 1 SHIPPED
Committed **`sovereignagents-seam-2@4504e024`** (LOCAL; push/merge pending
Master, §4). Two files, additive-only:
- `packages/brand-descriptor/src/schema.ts` -- optional `comic` slice
  (`z.object({8 palette-key refs}).strict().optional()`; `.object().strict()`
  over `strictObject` for zod-version safety). A brand without the slice cannot
  render comics (fail-closed adapter is the smallest-next step).
- `content/definitions/brand/sovereign-agents.brand.yaml` -- base-vocab **+3**
  (`foreground 30 10% 15%`, `foregroundDim 30 8% 55%` canon-55, `white #ffffff`)
  + comic palette **+4** (`panelBorder`, `bubbleBg 40 40% 98%`, `thoughtBg`,
  `shoutBg`) + the `comic:` slice as bare palette-key refs.

**Gate (ratified, scoped to the touched package):** `@sa/brand-descriptor` has
no `build` script -- it is the schema/parser source package, so its Part A is
the typecheck. Part A typecheck rc0 / zero `error TS`; Part B isolated lint rc0;
and the **behavioral** proof -- `parseBrandDescriptor` loads the SA descriptor
(comic present, 8/8 refs resolve, `captionBg -> cardCream = 40 25% 95%`) and the
AIPE descriptor (`.comic === undefined`, optional works). Behavior, not presence:
the real loader accepts it and the refs resolve at runtime. `captionBg`
golden->cream is the pinned expected delta for the comic-cluster D-verdict.

## C. The preview<->comic-episodes TS2307 -- recorded, out of scope
Whole-monorepo `make verify` at head reds on one pre-existing TS2307
(`comic-episodes/src/brand/descriptor.ts:24`, `virtual-active-brand.brand.yaml`
unresolved in `apps/preview`'s cross-package tsc). Falsified as **not mine**
(byte-identical with my edits present and stashed). It is **another instance of
the whole-verify-reds-on-orthogonal-surface class the scoped gate exists to
exclude** -- directly analogous to `Scoped-Green-Decision-Rev1`'s `@sa/school`
OAuth-secret red. Mechanism: comic-episodes carries its colocated
`brand-yaml.d.ts` (its own typecheck passes; conversion #1's bundle-completes
gate held), but preview's cross-package tsc program does not resolve the virtual
specifier -- a tsconfig / project-reference **visibility** gap in
comic-episodes<->preview. Per §7 circle-of-control I recorded it and did **not**
touch comic-episodes to fix it. **Routed to its owner; not a Layer 1 blocker.**

## D. Carry-forward (smallest-next, now unblocked)
1. Fail-closed comic adapter (`if (d.comic === undefined) throw "no comic
   surface"`) mirroring the HUD idiom in
   `packages/hud-sm-shorts/src/brand/descriptor.ts`.
2. Layer-1 boundary entry in `docs/BRAND-ENGINE-BOUNDARY.md` (path known --
   comic-episodes/descriptor.ts names it).
3. Conversion #2: comic-slides (8) -> comic-primitives (13), per-conversion gate
   (Parts A-C + bundle-completes D-proxy), comic-cluster pixel D-verdict deferred
   exactly as Rev2 prescribes.
4. Layer 2 (capability manifest + designer-feedback linting) charters separately,
   including the load-time "missing panelBorder" feedback -- which is *why* Layer
   1 correctly carries no ref-superRefine (structural completeness + adapter
   fail-closed is Layer 1's enforcement; load-time missing-value feedback is
   Layer 2's job).

## E. Resume pointer (fresh Claude)
Work worktree `sovereignagents-seam-2` @ `4504e024` (Layer 1 committed **LOCAL,
unpushed** -- awaiting Master merge; origin will not contain it until then, which
is the correct state, not a durability loss). Scoped gate green
(`AS2-L1SCOPEDGATE-08`). Next action: the fail-closed adapter, then the boundary
entry, then conversion #2. Blocks this session: `AS2-L1RECON-01`, `-L1APPLY-02`,
`-L1DIAG-03`, `-L1FALSIFY-04`, `-CHAINREAD-06`, `-L1SCOPEDGATE-08`,
`-L1COMMIT-09`.

## F. Changelog
- **rev b -- 2026-07-11:** Layer 1 SHIPPED (`4504e024`) under the ratified scoped
  gate (typecheck + isolated lint + parse-through-schema, all green). Self-
  correction: rev a's R-gate-scope escalation withdrawn as already-ratified
  (`Scoped-Verify-Gate-Rev2`); rev a marked `SUPERSEDED`. The
  preview<->comic-episodes TS2307 recorded as out-of-scope orthogonal (same class
  as the `@sa/school` whole-verify red), routed to its owner.
