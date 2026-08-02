---
sow: arch-sep
project: ducktyper
rev: f
created: 2026-07-12
updated: 2026-07-12
supersedes: e                    # rev-e requested the M.5/comic-scope ruling (still open on D.2/operator); this records the schema-first commit that landed under the ruled design, independent of D.2
schema_rev: 11
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 4e1054c
last_head_work_repo: sovereignagents-platform@e860e2d7   # schema-first commit -- LOCAL, push pending Master (S4)
issue_first: true
ledger:
  - claim: schema-first-roles-sites-maps-plus-SA-fills
    state: SHIPPED
    commit: sovereignagents-platform@e860e2d7
    check: "cd packages/brand-descriptor && npx tsc -p tsconfig.json --noEmit -> rc0, 0 error TS (schema additions typecheck); npx tsx parse-harness (parseBrandDescriptor on SA yaml) -> PARSE OK + superRefine GREEN: roles/comic.bubbleText/pillarAccents(6, incl community->primaryLight)/slideTypeAccents(4) all resolve to real palette keys. git diff = 98 insertions, 0 deletions (pure-additions, reviewable). BEHAVIOR: the schema ACCEPTS the filled SA descriptor and its ref-checks pass -- not mere presence."
    gate: "scoped Part A (tsc, touched pkg) + a schema-parse behavioral check (superRefine green on SA). NOT the full conversion gate (Parts A2/B/C + bundle-completes come with the import-swap commit)."
---

# SEAM-2 — Conversion #2, rev f · schema-first commit SHIPPED (roles + bubbleText site + accent maps + SA fills)

> The schema-first half of Master's M.8 sequence landed at `e860e2d7` (LOCAL, push pending). This
> records it durably for Master (SOW, never chat), names the shape decisions I made within the
> M.1-M.8 latitude, and the two byte-corrections the authoring forced. The conversion proper (adapter
> + import swaps) is the NEXT unit; this SOW closes the schema step.

## A. What shipped (byte-grounded, e860e2d7)
Two files, one concern, 98 insertions / 0 deletions (pure additions — the diff is fully reviewable):
- **`packages/brand-descriptor/src/schema.ts`** (+70): `RolesSchema` (optional strict slice
  `{foreground, primary, secondary, accent}`, palette refs); `roles` field on the descriptor; comic
  slice `+= bubbleText`; `pillarAccents`/`slideTypeAccents` optional loose records; `checkRolesRefs`
  + `checkAccentMapRefs` superRefine functions wired in; `BrandRoles` type export.
- **`content/definitions/brand/sovereign-agents.brand.yaml`** (+28): `palette += primaryLight: "24
  85% 72%"`; `comic.bubbleText: foreground`; `roles:` (identity refs); `pillarAccents:` +
  `slideTypeAccents:` byte-preserving the former hardcoded `PILLAR_ACCENTS`/`SLIDE_TYPE_ACCENTS`.

## B. The check (behavior, not presence — §6)
- **Part A (tsc):** `cd packages/brand-descriptor && npx tsc -p tsconfig.json --noEmit` -> rc0, 0
  error TS. The additions typecheck; making `bubbleText` required-within-comic broke no TS literal.
- **Schema-parse behavioral check:** `parseBrandDescriptor(SA-yaml)` through the NEW
  `BrandDescriptorSchema` -> PARSE OK, superRefine GREEN, and structural assertions pass: every new
  ref resolves to a real palette key (`roles.*`, `comic.bubbleText`, all 6 `pillarAccents` incl.
  `community->primaryLight`, all 4 `slideTypeAccents`). This proves the schema ACCEPTS the filled
  descriptor and the ref-checks fire correctly — behavior, not just "the keys are present".
- **NOT the full conversion gate:** Parts A2 (resolve-matrix), B (lint), C (source-grep->0) and the
  bundle-completes D-proxy gate the IMPORT-SWAP commit (next unit), where the adapter actually reads
  these slices. This commit is the schema foundation; nothing consumes the new slices yet.

## C. Shape decisions (within Master's M.1-M.8 latitude — for review; corrigible)
Made consistently with the existing schema's own patterns (ground/formats), not invented:
1. **roles = a strict optional slice** parallel to `ground` (not a loose record) — the 4 roles are a
   fixed, known set, so strict-object is right; a consumer reading a role fails closed if the slice
   is absent (ground/formats discipline).
2. **`bubbleText` required within the comic strict object** (not optional) — it is a real site (M.2),
   SA fills it in the same commit, and the comic slice's other keys are all required; a comic brand
   defines all its sites or omits the slice entirely (fail-closed). Broke no literal (tsc green).
3. **`pillarAccents`/`slideTypeAccents` = loose records** (`z.record(NonEmpty, NonEmpty)`), NOT strict
   objects with hardcoded pillar keys — because the KEY vocabulary (pillars, slide types) is a CONTENT
   fact, and the schema's own documented boundary is "structure only; consumers validate engine/content
   vocabularies at their load". So the schema checks the map is string->palette-ref (refs validated in
   superRefine); the CONSUMER validates key completeness against `episode-ir` PILLARS / `SlideTypeEnum`
   and fail-closes on an unknown/missing key (M.3's "fail-closed on unknown pillar", at resolution).
   This also avoids a `brand-descriptor -> episode-ir` dependency (respects the layering).
4. **refs validated in superRefine** (`checkRolesRefs`, `checkAccentMapRefs`) exactly like
   `checkGroundRefs`/`checkFormatAccentRefs` — a ref to a non-palette key is a parse error, early.

## D. Two byte-corrections the authoring FORCED (recorded, not re-requested — byte-forced resolutions of a §3.1 drift Master already acknowledged)
1. **M.4 refinement — `primaryLight`/`foregroundDim` are byte-identity-forced palette LITERALS, not
   adapter-derivations.** M.4 (and the original §3.1) called them derived (light-of-primary /
   dim-of-foreground). But they are authored literals in `colors.ts` (`primaryLight hsl(24 85% 72%)`,
   `foregroundDim hsl(30 8% 55%)`), and SA byte-identity (the D-verdict invariant) FORBIDS runtime
   derivation — a "lighten" that lands on 71% instead of 72% breaks the pixel-identical requirement.
   So byte-identity forces them to be palette values a map/consumer references. Only `white` (#ffffff)
   is a genuine adapter constant. (`foregroundDim` was already in SA's palette; `primaryLight` was not
   — see D.2.)
2. **SA palette gained `primaryLight: "24 85% 72%"`** (its exact `colors.ts` value) so
   `pillarAccents.community -> primaryLight` resolves under `checkAccentMapRefs`. A byte-preserving
   addition (the value renders today via `colors.primaryLight`); flagged here, not silent. The parse
   gate is what surfaced the need — it rejected the ref until the palette carried the key (the
   resolve-check working at parse time, before any render).

## E. Not in this commit (scope held)
- **AIPE untouched** — comic-fail-closed per Master's D.2 lean; AIPE owes no fills for this
  comic-cluster conversion unless the operator rules AIPE ships comics. The new slices are optional,
  so AIPE omitting them parses fine.
- **The conversion itself** — the general adapter (`buildBrandColors` reading roles/maps +
  `buildComicColors += bubbleText`) and the comic-slides(8)/comic-primitives(13) import swaps are the
  NEXT unit, gated Parts A/A2/B/C + bundle-completes, alias KEPT, comic-cluster pixel D-verdict deferred.
- **The SEAM-deprecated `brand/pillarMaps.ts` `Pillar` duplicate** — flagged (drift vs the `episode-ir`
  content source), not touched (§7 circle of control; its retirement is the broader SEAM alias-delete).

## F. Carry-forward (the conversion unit)
1. Write the general adapter in comic-primitives (`buildBrandColors(d)` -> resolves roles + ground +
   accent maps, derivations `white`/`foregroundDim`/`primaryLight`... wait: primaryLight/foregroundDim
   are now palette-resolved, only `white` derives; gradients/alpha derive in-adapter). Extend
   `buildComicColors` to emit `bubbleText`. Add the Part-A2 resolve-matrix (resolves-or-correctly-
   fail-closes, D.1) as a `tsx` proof over every brand descriptor.
2. Swap comic-slides (8) then comic-primitives (13) `@sa/brand/*` source imports onto the adapters;
   `SpeechBubble` reads `bubbleText` instead of `colors.foreground`; the pillar/slide maps read the
   descriptor maps instead of hardcoded `PILLAR_ACCENTS`/`SLIDE_TYPE_ACCENTS`. Each gated Parts
   A/A2/B/C (source-grep -> 0) + bundle-completes D-proxy, alias KEPT.
3. Comic-cluster pixel D-verdict deferred (SA pinned deltas + AIPE fail-closed surface-aware) behind
   the E.7 comic-episodes retrofit.

## G. State
- `e860e2d7` LOCAL on `feat/seam-2-brand-token-data` (push pending Master, §4).
- Adapter contract (`09d30210`) + this schema commit are the shipped foundation; the swaps convert on top.
- SOW chain: rev a `ab54efe` .. e (local, ride next batch) + this rev-f.
- Open above: Master's D.2 (AIPE comics?) routed to operator; the M.5 resolve-matrix semantics ruled (D.1).
- Blocks: AS4-BOOT-01 .. -SCHEMA-COMMIT-27.

## H. Changelog
- **rev f — 2026-07-12:** schema-first commit SHIPPED (`e860e2d7`): schema.ts roles slice + comic
  bubbleText site + pillar/slide accent-map slices with palette-ref superRefine checks, + SA fills
  (roles identity refs, bubbleText->foreground, accent maps byte-preserving the hardcoded maps,
  palette += primaryLight). Gates: tsc green + superRefine green on SA (behavioral parse, not
  presence); pure-additions diff (98/0). Recorded shape decisions (roles strict / bubbleText required
  / maps loose-record with consumer-side key validation / refs in superRefine) and two byte-corrections
  (M.4: primaryLight/foregroundDim are literals not derivations; SA palette += primaryLight). AIPE
  untouched (D.2 pending). Conversion proper is the next unit. Supersedes rev-e.
