---
sow: arch-sep
project: ducktyper
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: none          # new thread; chains from the Capability-Manifest-Architecture R-capability-scope (b) ruling (referenced in A)
status: SUPERSEDED          # superseded-by SEAM-2-layer1-shipped.md (rev b); R-gate-scope already ratified by Scoped-Verify-Gate-Rev2
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-seam-2
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 56d362f226a799b9fc4fdda032e319b07840cb6c     # filled by the filing script (durability tripwire)
last_head_work_repo: 56ffc649
issue_first: true
ledger:
  - claim: layer1-comic-slice-applied-and-behaviorally-validated
    state: PROGRESS
    commit: uncommitted        # applied to the working tree; commit held pending R-gate-scope
    check: "bash arch-sep2-layer1-apply-v1.sh (RESOLVE stage) -> all 8 comic refs resolve to real palette keys (panelBorder,captionBg->cardCream,captionText/narratorBg->foreground,narratorText->cream,bubbleBg,thoughtBg,shoutBg); AIPE ^comic: count=0; files +35/-0, no shrink"
  - claim: layer1-own-surface-is-green
    state: PROGRESS
    commit: uncommitted
    check: "cd packages/brand-descriptor && npx tsc -p tsconfig.json --noEmit -> clean; npm run -w @sa/brand-descriptor lint:ci -> clean (both ran zero-error inside the make-verify run, log lines 99 & 252); whole-gate 'error TS' count = 1, solely the comic-episodes/preview item below"
  - claim: preexisting-preview-comicepisodes-ts2307-orthogonal-to-layer1
    state: BLOCKED           # external obstruction (needs attention), not a chosen wait
    commit: sovereignagents-seam-2@56ffc649
    check: "bash arch-sep2-layer1-falsify-preexisting-v1.sh -> TS2307 'cannot find module virtual-active-brand.brand.yaml' present in apps/preview typecheck BOTH with my 2 edits AND with them stashed -> pre-existing at head, orthogonal to Layer 1"
---

# SEAM-2 — Layer 1 execution + R-gate-scope escalation (Rev a)

> Ruling (b) executed: the comic slice is authored and behaviorally proven. But
> the repo-wide `make verify` reds on a single, pre-existing, orthogonal TS2307
> in `apps/preview` (via `comic-episodes`) that predates and is untouched by
> Layer 1. I will not commit through a red I cannot rule on myself. One ruling
> needed — **R-gate-scope** — then Layer 1 lands.

## A. Where this sits
Master ruled **R-capability-scope: (b)** — comic slice now, manifest as its own
deliverable. All prior rulings carry (surface-aware D-verdict, bundle-completes
D-proxy, alias-kept commit shape, smallest-first, atmospherics STOP-gate). I
executed Layer 1's foundation against fresh bytes (recon `AS2-L1RECON-01`,
confirming the load-bearing resolution mechanism before authoring).

## B. What is applied, and proven (working tree, uncommitted)
Two files, additive-only, at `work_worktree` on `feat/seam-2-brand-token-data`
(base `56ffc649`, clean before apply):
- `packages/brand-descriptor/src/schema.ts` — the `comic` slice: `z.object({8
  fields: NonEmpty}).strict().optional()`, inserted after the `formats` field,
  mirroring the HUD optional-slice pattern. (`.object().strict()` over
  `strictObject` deliberately — valid across zod versions; the gate would catch
  a bad construct.) An incomplete comic slice fails schema validation; a brand
  without one cannot render comics (adapter fail-closed, the smallest-next step).
- `content/definitions/brand/sovereign-agents.brand.yaml` — base-vocab **+3**
  (`foreground 30 10% 15%`, `foregroundDim 30 8% 55%` — canon 55, not drift 65,
  `white #ffffff`), comic-specific palette **+4** (`panelBorder 30 10% 12%`,
  `bubbleBg 40 40% 98%`, `thoughtBg 42 30% 95%`, `shoutBg 45 90% 92%`), and the
  `comic:` slice as bare palette-key refs.

**Resolution settled by bytes, not assumption (recon `AS2-L1RECON-01`):** ground
refs a palette key by bare name (`background: cream`), so the comic slice mirrors
that. Your "captionBg = card" was shorthand — the palette **key** is `cardCream`
(`card` is a ground role, not a key); confirmed `captionBg: cardCream`. `bubbleBg`
`40 40% 98%` matches tokens.ts `warmWhite` but that is not a descriptor key, so it
lands as its own palette key (distinct from `white #ffffff`). captionBg's
golden->cream shift is the **pinned expected delta** for the comic-cluster
D-verdict, not a regression.

**Behavioral proof (not presence):** the apply script's RESOLVE stage re-reads
the descriptor and asserts each of the 8 comic refs resolves to a real palette
key (19 palette keys, 8 refs, 8/8 resolve), AIPE stays comic-less (`^comic:`
count 0), files grew +35 with no shrink. A ref that parses but does not resolve
would fail closed at render — so I verify resolution, not the mere presence of
the key.

## C. The obstruction (the finding) — pre-existing, orthogonal, characterized
`make verify` reds. Full-log enumeration (not the marker window my first tail
mistakenly used) shows **exactly one** real TS error (`error TS` count = 1 — this
is NOT the §10 bulk-eslint lint-infra condition; the lint phase passed):

```
packages/comic-episodes/src/brand/descriptor.ts(24,27): error TS2307:
  Cannot find module 'virtual-active-brand.brand.yaml'
```

Emitted during `@sa/preview` typecheck (preview project-references
comic-episodes). **Proven pre-existing** (falsifier `AS2-L1FALSIFY-04`): the
error is byte-identical with my two edits present and with them stashed away.
My additive-optional schema/descriptor edits have no mechanism to cause a
module-resolution failure in a package they never touch.

**Mechanism:** `comic-episodes/src/brand/descriptor.ts:24` imports the bundler
alias `virtual-active-brand.brand.yaml` (conversion #1, `56ffc649`). The alias
is defined in `remotion.config.ts` / `vitest.config.ts` (bundle + vitest time),
and a committed `declare module "*.brand.yaml"` ambient decl exists in
comic-episodes — but `apps/preview`'s cross-package tsc program does not resolve
the virtual specifier. It is a tsconfig / project-reference **visibility** gap
between preview and comic-episodes, verified at commit time by *bundle-completes*
(the D-proxy), not by repo-wide `tsc`. Per §7 circle-of-control I have **not**
touched comic-episodes to fix it — that is a wart outside my Layer 1 charter.

**A second-order finding for you:** because the red is at `56ffc649` itself,
**head already reds repo-wide `make verify`** — conversion #1 landed green on
bundle-completes but not on the full cross-package typecheck (or preview is not
normally inside the per-stream gate). That is a fact about the gate's current
scope, independent of my blocker.

## D. RULING REQUESTED — R-gate-scope
I cannot commit through a repo-wide red (§10 pin = zero), yet the red is fully
attributed and provably not mine. §10 already flags "scope the per-stream commit
gate to your change vs a repo-wide `make verify`" as an open question you own;
here it is, concrete.

- **(a) [my lean]** — scope Layer 1's commit gate to **its own surface**:
  `@sa/brand-descriptor` typecheck + lint (green) plus the descriptor RESOLVE /
  parse behavioral proof (green). Commit Layer 1 now; **record** the pre-existing
  preview↔comic-episodes TS2307 as a separately-tracked finding for its owner.
  Rationale: the red is proven orthogonal and pre-existing; blocking Layer 1
  (which unblocks conversion #2, the per-issue-cost-reducing critical path the
  sustainability law puts *on* the path) on a comic-episodes/preview tsconfig gap
  I do not own is precisely the "valuable-but-orthogonal thing delaying the
  concrete work it supports" the law warns against. The red is attributed, not
  ignored — this respects pin = zero while asking you to set the gate's scope.
- **(b)** — hold Layer 1 (`status: HELD`) until the preview↔comic-episodes
  tsc-visibility gap is fixed. Then rule **who owns that fix** (conversion #1's
  territory? a tsconfig-infra fix?), since it is outside my charter.
- **(c)** — explicitly expand my scope to fix the tsconfig visibility gap under
  your clearance (I would not do this unbidden — it is conversion #1 / infra
  surface, not Layer 1).

## E. Not affected / carry-forward
- Layer 1 content is sound and uncommitted; nothing is lost — a fresh Claude
  resumes from the four scripts + this SOW.
- Smallest-next once R-gate-scope resolves: the fail-closed comic adapter
  (`if (d.comic === undefined) throw "no comic surface"`) against the HUD idiom
  in `packages/hud-sm-shorts/src/brand/descriptor.ts`, then the Layer-1 boundary
  entry in `docs/BRAND-ENGINE-BOUNDARY.md` (named in comic-episodes/descriptor.ts
  — so the boundary doc's real path is now known), then conversion #2
  (comic-slides x8, comic-primitives x13) against the populated descriptor.
- Layer 2 (capability manifest + designer-feedback linting) still charters
  separately once Layer 1's pattern lands — including the **load-time** "you are
  missing panelBorder" ref feedback, which is why Layer 1 correctly has no
  ref-superRefine (structural completeness + adapter fail-closed is Layer 1's
  enforcement; load-time missing-value feedback is Layer 2's job).

## F. Resume pointer (fresh Claude)
Work worktree `sovereignagents-seam-2` @ `56ffc649`, branch
`feat/seam-2-brand-token-data`, **2 uncommitted edits** (schema.ts +
sovereign-agents.brand.yaml), behaviorally proven, gate-blocked only by the
orthogonal preview↔comic-episodes TS2307. The open fork is **R-gate-scope**. On
(a): commit Layer 1 (one commit: schema + descriptor), then adapter + boundary
entry, then file the SHIPPED SOW superseding this rev with the commit-bound
ledger. On (b): mark `HELD`, await the tsc-visibility fix. Scripts:
`AS2-L1RECON-01`, `AS2-L1APPLY-02`, `AS2-L1DIAG-03`, `AS2-L1FALSIFY-04`.

> **Live proposal (for the general per-stream-gate policy, so a distiller pass
> keeps it):** a *proven-orthogonal, pre-existing* repo-wide red should not block
> a stream's commit on a surface it does not own; the per-stream gate should
> scope to the stream's changed surface plus its behavioral proof, with the
> orthogonal red recorded and routed to its owner. This is the sustainability
> law applied to the gate: do not let an unowned red stall critical-path work.

## G. Changelog
- **Rev a — 2026-07-11:** first schema-compliant (YAML-frontmatter) SOW in this
  stream. Records Layer 1 applied + behaviorally proven; the pre-existing,
  orthogonal preview↔comic-episodes TS2307 (falsified as not-mine); requests
  R-gate-scope (lean: (a) scope to my surface + commit + record the orthogonal
  red). Filename follows the skill (slug, rev in frontmatter); siblings predate
  the schema.
