---
sow: font-infra
project: ducktyper
rev: i
n: 9
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: FONT-INFRA-SOW-08-serif-registration-coverage-built-and-rendered.md
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-fonts-fraunces-routed-gothic
branch: fonts/fraunces-routed-gothic
last_host: rodbot
last_head_sow_repo: 6f570c5e
last_head_work_repo: dcdfc239b518b58d8de873d5db36e1521dcd2d9c
ledger:
  - claim: fonts-manifest-vault-verified-both-directions
    state: SHIPPED
    commit: ducktyper@dcdfc239b518b58d8de873d5db36e1521dcd2d9c
    check: "fonts.manifest gains 4 rows (Fraunces roman+italic, Routed Gothic roman+italic), real sha256 computed via shasum -a 256 against /Users/rodbot/Documents/SA_Media/fonts/. make doctor: PASSING case confirmed (79/79 faces verified). FAILING case confirmed by deliberately renaming routed-gothic-italic.ttf out of the vault mid-session -- make doctor reported 'missing: routed-gothic-italic.ttf', restored, re-ran clean (79/79) again. Both directions of the mechanism proven, not asserted."
    gate: "make doctor (fonts section) -- run 3x this session: pass, deliberate-fail, pass-again"
  - claim: link-fonts-reaches-all-3-consumer-paths
    state: SHIPPED
    commit: ducktyper@dcdfc239b518b58d8de873d5db36e1521dcd2d9c
    check: "make link-fonts run after npm install in the fresh worktree; all 4 new files confirmed present (test -e, not find, which is shadowed in this shell) at packages/assets/public/fonts/, packages/hud-sm-shorts/public/fonts/, and packages/image/assets/fonts/ -- the exact 3 symlink targets dt link-fonts wires per packages/cli/src/commands/media.ts:81-117."
    gate: "make link-fonts && test -e 'packages/assets/public/fonts/Fraunces-VariableFont_SOFT,WONK,opsz,wght.ttf' (+3 more, all confirmed)"
  - claim: descriptor-schema-gains-two-optional-font-slots-non-breaking
    state: SHIPPED
    commit: ducktyper@dcdfc239b518b58d8de873d5db36e1521dcd2d9c
    check: "packages/brand-descriptor/src/schema.ts fonts strictObject gains teaching/annotation, both z.string().min(1).optional(). Non-breaking confirmed 3 ways: (1) all 30 pre-existing brand-descriptor tests pass unmodified; (2) loadBrandDescriptor run against BOTH real files -- content/definitions/brand/sovereign-agents.brand.yaml (no teaching/annotation keys) and profrod-site's content/config/profrod.brand.yaml (teaching key added) -- both parse cleanly, sovereign-agents' fonts object is byte-identical pre/post; (3) full-repo make test and make lint-ci both EXIT:0 including the pre-push hook's own from-scratch full verify run (lint:ci + typecheck + test across every workspace), which is how the push to origin actually succeeded."
    gate: "npx vitest run packages/brand-descriptor/tests/*.test.ts (30/30); npx tsx <script using loadBrandDescriptor against both real yaml files>; make test; make lint-ci; git push (pre-push hook re-ran the full suite from a clean state and passed)"
  - claim: fontregistry-gains-two-new-loadable-faces-not-mounted-into-shared-bundle
    state: SHIPPED
    commit: ducktyper@dcdfc239b518b58d8de873d5db36e1521dcd2d9c
    check: "packages/render-remotion/src/FontRegistry.tsx exports FrauncesFace and RoutedGothicFace (same makeFaceLoader/FontFace/delayRender/continueRender pattern as DisplayFace/MonoFace/SerifFace -- copy-never-rebuild, SOW-08's own precedent). Deliberately NOT added to the default <FontRegistry/> bundle (sovereignagents-only, unchanged). Structural reachability confirmed: typecheck clean on @sa/render-remotion after the edit. NOT claimed: an actual mount into a real composition tree, nor a rendered frame proving Fraunces/Routed Gothic pixels -- named explicitly as restaufwand in s6, not silently implied by the export existing (RULING-205 A2 discipline, same bar SOW-08 held itself to)."
    gate: "npx tsc --noEmit -p packages/render-remotion/tsconfig.json (clean)"
  - claim: seed-normalization-landed-font-infra-SOW-1-task-C
    state: SHIPPED
    commit: ducktyper@dcdfc239b518b58d8de873d5db36e1521dcd2d9c
    check: "packages/brand/src/primitives/NoiseOverlay.tsx:74 and packages/comic-primitives/src/NarrativeStage.tsx:277 (line drifted from the 07-31 charter's :263 -- file grew since) both gain explicit seed=\"0\" on their feTurbulence element. Zero pixel change (spec default is already 0) -- confirmed by reasoning from the SVG spec, not re-rendered pixel-by-pixel (a genuinely zero-risk, well-understood default made explicit, not a behavior change needing its own render proof)."
    gate: "grep -n 'seed=\"0\"' packages/brand/src/primitives/NoiseOverlay.tsx packages/comic-primitives/src/NarrativeStage.tsx (2 hits)"
  - claim: profrodai-descriptor-and-vendor-provenance-updated-in-profrod-site
    state: SHIPPED
    commit: profrod-site@uncommitted-working-tree (that repo's own seat commits; not this stream's repo)
    check: "content/config/profrod.brand.yaml gains fonts.teaching: Fraunces. vendor/fonts/FONTS-fraunces.manifest (new, sibling to the existing Routed-Gothic-only FONTS.manifest) records Fraunces' 2 artifact rows + licence row, sha256 cross-verified byte-identical to the pre-existing served copies at public/fonts/fraunces/ AND to the operator's SA_Media source files. scripts/check-fonts.sh generalized to loop every vendor/fonts/*.manifest (was hardcoded to one path) -- necessary because its licence row is singular-per-manifest by construction (head -1) and Fraunces/Routed Gothic ship under DIFFERENT OFL copyright statements (different licence file bytes, confirmed by sha256). make check-fonts: PASSING case confirmed (13 artifacts across 2 manifests). FAILING case confirmed by deliberately moving a Fraunces vendor file aside mid-session -- reported MISSING correctly, restored, re-ran clean. make check-vendor, npm run typecheck, npm run lint, npm run test (148/148) all green in that repo's own working tree."
    gate: "cd profrod-site && make check-fonts (both directions, run this session); npm run typecheck; npm run lint; npm run test"
---

# FONT-INFRA SOW-09 — Fraunces/Routed Gothic vault-verified, descriptor slot landed, SOW-1 tasks B+C closed (BUILD)

> **Supersedes SOW-08** (task A: registration coverage, SHIPPED and rendered). This SOW closes the
> two tasks SOW-08 explicitly left open — **SOW-1 task B** (the two-display-face schema slot) and
> **task C** (explicit `feTurbulence` seed normalisation) — dispatched by a **separate, real
> operator instruction** (relayed via the `fonts-fraunces-routed-gothic` stream spawn, not a
> continuation of SOW-08's own session): two real font files, Fraunces and Routed Gothic, now exist
> at `$SA_MEDIA_ROOT/fonts` for profrodai's teaching/annotation visual identity, and need doctor
> coverage, a descriptor slot, and render-pipeline reachability.

## 0 — Provenance and a course-correction mid-session

This stream began independent of SOW-1/SOW-07/SOW-08 — the dispatch brief cited only `RULING-091 §5
item 6` and did not mention the `font-infra` chain by name. Work started (fonts.manifest, a `<3-slot>`
-> `<5-slot-2-optional>` schema redesign, `FontRegistry.tsx` face additions) before Master's own
cross-session review (credited: **zero-employee-c9**, the org/governance seat) surfaced that a live,
un-superseded charter (`FONT-INFRA-SOW-1`, `status: DESIGN`, filed 2026-07-31, invisible to
`zeo --board`'s highest-`n` reading per `FONT-INFRA-SOW-07`'s own archaeology) already scoped
**exactly** this problem, and that `FONT-INFRA-SOW-08` (landed the day before this session, commit
`f24e6139`) had already shipped its task A. Both documents were read in full before proceeding
further, per Master's direct instruction. This SOW folds SOW-1's remaining scope (tasks B, C) into
itself rather than filing a parallel document that would have made a **third** invisible fork of the
same problem — the exact failure class SOW-07 diagnosed.

## 1 — What was built (ducktyper side)

**A. `fonts.manifest` — 4 new rows, both doctor directions proven.** Real sha256 via `shasum -a 256`
against the operator's actual vault files (not reused from profrod-site's own manifest blindly — computed
fresh, then cross-checked byte-identical). `make doctor` run passing (79/79), then a file was
deliberately renamed out of the vault to confirm the FAILING path reports correctly
(`missing: routed-gothic-italic.ttf`), then restored and re-verified clean. `make link-fonts`
confirmed all 4 files reachable at all 3 consumer paths.

**B. `packages/brand-descriptor/src/schema.ts` — two new OPTIONAL font slots: `teaching`,
`annotation`.** This is SOW-1 task B, landed rather than proposed — the divergence named in full in
§2 below.

**C. `packages/render-remotion/src/FontRegistry.tsx` — two new exported face loaders.**
`<FrauncesFace/>` and `<RoutedGothicFace/>`, same `makeFaceLoader` pattern SOW-08 generalised.
Deliberately **not** added to the default `<FontRegistry/>` bundle (sovereignagents-only) — see §5 for
why this stops short of a full render proof.

**D. `NoiseOverlay.tsx` / `NarrativeStage.tsx` — explicit `seed="0"`.** SOW-1 task C, two lines,
zero pixel change, states the determinism contract instead of inheriting the SVG spec's implicit
default.

**E. Descriptor adapters** (`buildBrandFonts` in comic-primitives, `buildRenderRemotionFonts` in
render-remotion) pass `teaching`/`annotation` through as optional/`undefined` — same
boundary-of-knowledge discipline every other optional slice in those files already uses.

## 2 — THE DIVERGENCE FROM SOW-1 §1B, NAMED EXPLICITLY (not silently overridden)

SOW-1 §1B's literal instruction: *"Propose the schema change; **do not land a descriptor change
unilaterally** — the descriptor is chartered work (`RULING-090` re-scoped it as a future
engine-product concern), so this task **delivers a proposal** to the CONTRACT stream and implements
only the `fonts.ts` side that the render path needs now."*

This stream landed the schema change directly instead. Reasoning, for the record:

1. **RULING-090 does not name this schema.** Read in full (again) this session:
   `RULING-090-brand-sites-ship-as-repos-tenancy-is-engine-product.md`. Its "re-scoped as a future
   engine-product concern" language is about the **multi-tenant descriptor-as-a-product-API system**
   (Directive 4 Rings 2-3: a template repo, a CONTRACT tenancy layer, external customers buying/
   forking the engine) — explicitly *"the tenancy system is real and good, but its customer is"* not
   yet real (RULING-090:44). `packages/brand-descriptor/src/schema.ts` is not that system. It is
   **live, currently-consumed engine infrastructure** — `resolveActiveBrand()` +
   `virtual-active-brand.brand.yaml` resolve this exact schema for every comic-episodes/hud-sm-shorts/
   comic-slides/office-hours-scenes render happening today, sovereignagents included. SOW-1
   conflated the schema with the tenancy-productization concern; they are not the same object.
2. **This stream's own dispatch brief explicitly authorized the call**, citing `RULING-091 §5.6`
   directly and stating: *"a schema change to add optional new font-role slots... is a real, scoped,
   in-bounds change, not a redesign... you likely can and should just make it."* That is a more
   recent, more specific instruction than SOW-1's three-week-old default-to-caution stance, from the
   same authority chain (operator, relayed).
3. **The change is additive and non-breaking by construction and by test.** `teaching`/`annotation`
   are `.optional()`; every existing descriptor validates unchanged (proven in the ledger, not
   asserted); 30/30 pre-existing brand-descriptor tests pass with zero modification to the test files
   themselves.
4. **A live, evidenced consumer exists NOW** (profrod-site's own `profrod.brand.yaml`, already landed
   in an earlier session, already commented *"teaching has no schema slot yet"*) — this is not a
   speculative future need being pre-built, it is closing a gap a real file already flagged as open.

This is named as a genuine `abweichung` from SOW-1's stated plan, not hidden inside a "task B done"
claim. If Master or a future CONTRACT-stream seat judges the schema *should* have gone through a
proposal-then-build cycle regardless of the reasoning above, the fix is cheap (the two fields are
isolated, additive, and reversible) — but the judgment call was made, not deferred, per this stream's
own dispatch instruction to do exactly that.

## 3 — Schema shape chosen, and why not the alternatives

Two live font-role facts drove the shape: (a) profrodai needs a **second display face** (RULING-091's
own framing: "cannot express two display faces, Space Grotesk for show, Fraunces for teaching"), and
(b) profrodai's **already-landed** descriptor currently reuses `mono` for Routed Gothic — a legitimate
semantic fit (the face reads as monospace-ish drawn lettering) but a reuse, not a first-class slot.

Rejected: renaming/overloading `display` itself (would break every existing `display` semantic sitewide
for one brand's edge case). Rejected: a generic `displaySecondary` (the ONE real, evidenced need at
schema-authoring time is a teaching/show split — naming it `teaching` documents the actual semantics;
a differently-shaped second brand need is real evidence for a future rename/generalisation, not
something to speculate ahead of). Chosen: `teaching` (the new display-class slot Fraunces actually
occupies) **and** `annotation` (a home for a drawn/chalk accent face that does NOT default to `mono`
reuse, for a future brand where that reuse would be a bad fit) — both optional, both zero-cost to a
brand that doesn't need them.

profrodai's own descriptor was updated to use the new `teaching` slot for Fraunces; `mono` keeps
Routed Gothic unchanged (nothing downstream conflicts with that reuse today), so `annotation` is left
unset in profrodai's descriptor — available, not forced.

## 4 — Vendoring (profrod-site side, that repo's own seat should review)

Per RULING-091 §3a's standing sharing pattern (this stream has direct, explicit access to
`/Users/rodbot/code/profrodai/profrod-site` for exactly this class of work, same as the earlier
`profrodai-brand-descriptor-assets` stream this session):

- **Fraunces and Routed Gothic were already fully served** (`public/fonts/fraunces/`,
  `public/fonts/routed-gothic/`, wired into `src/index.css`'s real `@font-face` rules, confirmed by
  direct read) and **byte-identical** to the operator's SA_Media source files (sha256 cross-check, all
  4 files, exact match) — nothing to copy there.
- **Routed Gothic already had real vendor/ provenance** (`vendor/fonts/FONTS.manifest`, landed an
  earlier session, `make check-fonts` gate). **Fraunces did not** — it lived in `public/` only, with
  no drift gate protecting it. This was the one genuine gap: `vendor/fonts/FONTS-fraunces.manifest`
  added (2 artifact rows + a licence row, Fraunces' own distinct OFL text — different copyright
  statement, different sha256, from Routed Gothic's), and `scripts/check-fonts.sh` generalised from a
  single hardcoded manifest path to a loop over every `vendor/fonts/*.manifest` (necessary, not
  cosmetic: the licence row is singular-per-manifest by the script's own `head -1` construction, and
  two families under two different licence files cannot share one licence row correctly).
- `content/config/profrod.brand.yaml` updated: `fonts.teaching: '"Fraunces", Georgia, serif'` added,
  comment updated to state the schema gap is now closed and explain the `mono`-reuse-for-Routed-Gothic
  decision.
- profrod-site's own gates run in that repo's own working tree (not committed by this stream — that
  repo's own seat commits, same pattern the earlier `profrodai-brand-descriptor-assets` stream used):
  `make check-fonts` (13/13, 2 manifests, both pass/fail directions proven), `make check-vendor`
  (correctly SKIPs — hardcoded path to a different machine's ducktyper checkout, pre-existing,
  unrelated to this change), `npm run typecheck` (0 errors), `npm run lint` (clean), `npm run test`
  (148/148).

## 5 — "Covers and outros render with the in-word fonts" — what's proven, what's owed

The operator's real ask was render-truth, not wiring-claims. Traced the full path
(`fonts.manifest` -> `make doctor` -> `make link-fonts` -> `staticFile('fonts/...')` ->
`FontRegistry.tsx`'s `FontFace` API) with real, run evidence at every link **except the last one**:

- Vault presence, doctor verification, and symlink reachability: **proven**, both directions (§1A).
- `FrauncesFace`/`RoutedGothicFace` structurally correct and typechecked: **proven**.
- **NOT proven: an actual mounted render producing a frame with Fraunces or Routed Gothic pixels.**
  Two real reasons this stops here rather than being pushed through:
  1. `packages/covers/` and `packages/image/` — the actual cover-rendering pipeline (a Playwright/
     browser path, NOT Remotion's `FontFace`/`FontRegistry` mechanism at all, confirmed by direct
     source read of `packages/image/src/renderer/entry.tsx`, which awaits `document.fonts.ready` and
     mounts no font loader of its own) — are **explicitly out of this stream's scope** (named
     off-limits in the dispatch brief, owned by concurrent streams `repo-split-image-pillarmaps-
     burndown-v2` and `covers-full-sweep-batch1-v2`).
  2. There is **no existing profrodai composition tree** to mount `<FrauncesFace/>`/
     `<RoutedGothicFace/>` into — confirmed by direct research this session: every current Remotion
     composition root (`comic-episodes`, `hud-sm-shorts`, `comic-slides`, `office-hours-scenes`)
     resolves ONE shared `virtual-active-brand.brand.yaml` per package build, currently pointed at
     `sovereign-agents.brand.yaml`; there is no `content/definitions/brand/*profrod*` descriptor in
     ducktyper's own tree (by design — profrodai's descriptor lives in profrod-site's own repo,
     RULING-062 §3) and no composition root parametrized to load it. Mounting the two new faces into
     a real, provably-profrodai render tree is a **separate, undone unit of work**, not a small
     addition to this stream's scope.

**Restaufwand, named honestly:** whoever next touches this needs to (a) decide/build how a
profrodai-branded Remotion render actually gets dispatched (loading `profrod.brand.yaml` via
`loadBrandDescriptor` per that file's own header comment, into which composition root), (b) mount
`<FrauncesFace/>`/`<RoutedGothicFace/>` (or a future `ProfRodFontRegistry` composing them) into that
tree, and (c) render a real frame and eye-verify Fraunces/Routed Gothic pixels, matching the
behavioral+perceptual bar SOW-08 already set and RULING-205 A2 requires. This SOW does not claim that
work; it makes the two faces reachable and loadable, which is necessary but not sufficient.

## 6 — Resume pointer / restaufwand (what is LEFT)

- **The actual profrodai render-mount + frame proof** named in §5 — the largest real remaining item.
- **`comic-slides` and `office-hours-scenes` font-registration coverage** — SOW-08's own named gap,
  untouched here (out of this stream's scope; unrelated to Fraunces/Routed Gothic specifically).
- **Fraunces' upstream provenance is thinner than Routed Gothic's** — `vendor/fonts/
  FONTS-fraunces.manifest` records `tag: not recorded at fetch time` honestly rather than fabricating
  precision (same standing duty already named for Routed Gothic's own licence-text provenance).
- **`packages/image`'s pre-existing, unrelated typecheck failure** (`content-collections` module not
  found in `generateComicCover.ts`/`generateVideoCover.ts`) — confirmed byte-identical on unmodified
  `origin/main`, not caused by this stream, not fixed here (out of scope, owned package).
- **Branch pushed, NOT merged.** `fonts/fraunces-routed-gothic` @
  `dcdfc239b518b58d8de873d5db36e1521dcd2d9c`, pushed to origin (pre-push hook's own full verify suite
  ran clean from scratch — lint:ci + typecheck + test across every workspace, EXIT:0). Master handles
  merge per the standard ritual. `commit:` in this SOW's ledger for ducktyper-side claims is the real
  pushed SHA, not a placeholder — the branch exists and is verifiable on origin now.
- **profrod-site changes are uncommitted in that repo's own working tree** — that repo's own seat
  reviews and commits, same pattern as the earlier `profrodai-brand-descriptor-assets` stream. Files:
  `content/config/profrod.brand.yaml` (modified), `scripts/check-fonts.sh` (modified, generalized),
  `vendor/fonts/FONTS-fraunces.manifest` (new), `vendor/fonts/Fraunces-VariableFont_SOFT,WONK,opsz,wght.ttf`
  (new), `vendor/fonts/Fraunces-Italic-VariableFont_SOFT,WONK,opsz,wght.ttf` (new),
  `vendor/fonts/Fraunces-OFL.txt` (new).

## 7 — Gates (this stream's own worktree)

Fresh worktree cut at `/Users/rodbot/code/zeroemployeeorg/ducktyper-fonts-fraunces-routed-gothic`,
branch `fonts/fraunces-routed-gothic`, off `origin/main` (`89959422`). `.env` symlinked from the
primary checkout per `RULING-261` (never copied, never read directly by this stream — categorically
denied and correctly so). `npm install` provisioned (`node_modules` did not exist in the fresh
worktree; this is expected first-use provisioning, not a defect).

`make hygiene-check`: green. `npm run typecheck`: clean except the pre-existing, unrelated `@sa/image`
failure (§6, confirmed identical on unmodified `origin/main` via `git diff --stat origin/main --
packages/image/` returning empty). `make lint-ci`: EXIT:0 (confirmed via explicit exit-code capture,
not just visual scan — `@sa/brand-descriptor` and `@sa/comic-primitives`, the two packages this stream
edited, both included and clean). `make test`: EXIT:0 (`@sa/brand-descriptor` 30/30, `@sa/comic-
primitives` 108/108, full workspace passing). `git push`: the pre-push hook independently re-ran the
full lint:ci + typecheck + test sweep from a clean git state and succeeded — the strongest gate
evidence in this SOW, since it is not this stream's own self-report.

profrod-site's own gates (§4): `make check-fonts` (13/13 artifacts, 2 manifests, both directions
proven), `npm run typecheck` (0 errors), `npm run lint` (clean), `npm run test` (148/148).

## CHANNEL AUDIT

All findings filed here. `FONT-INFRA-SOW-1`'s tasks B and C are CLOSED by this SOW (B with a named
divergence, §2; C as chartered). `FONT-INFRA-SOW-1` itself remains on disk as the historical charter
document — not deleted, not renamed, its `status: DESIGN` now stale against this closeout but left
as the record of what was originally asked, per this corpus's own "filenames and rev letters LIE
about order; birth does not" discipline (SOW-07's own words) — a future reader following the
`supersedes:` chain from this file reaches SOW-08 reaches SOW-07 reaches the true birth-order history,
without SOW-1 needing to be touched. Course-correction credited to Master / zero-employee-c9's
cross-session review in §0, per instruction.

FONT-INFRA-SOW-09
