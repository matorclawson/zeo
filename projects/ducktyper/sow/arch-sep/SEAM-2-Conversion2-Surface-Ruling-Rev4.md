---
sow: arch-sep
project: ducktyper
rev: d
created: 2026-07-12
updated: 2026-07-12
supersedes: c                    # rev-c requested the decision; Sparring + Master ruled (in chat). This banks the paired ruling durably + the recon-driven site list + the AIPE finding.
schema_rev: 11
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: be2c816                                   # sows local HEAD (rev-c; unpushed, rides next batch)
last_head_work_repo: sovereignagents-platform@9d94078c
issue_first: true
# No ledger: records a ruling + recon findings; nothing SHIPPED. Authoring (schema+SA) begins next block.
---

# SEAM-2 — Conversion #2 surface, rev d · the paired ruling banked; site list + AIPE finding

> Sparring (SP-AS4-RULING-03) ruled the strategy half and Master ruled the mechanism half (M.1-M.8),
> completing the two-party pair rev-c requested. Both lived only in chat — this rev banks them
> durably (§CHANNEL-DISCIPLINE) so ARCH-SEP-5 resumes from the decided state, records the
> recon-driven site list (M.8.1), and surfaces two findings from the AIPE palette + the recon that
> shape what gets authored. **The struck lean — "SA = canonical default, AIPE = override" — is
> superseded here (see D); it was a contradiction (default vs fail-closed) and is design-vocabulary
> non grata from now on.**

## A. The paired ruling, recorded durably
**Sparring (strategy):** grain-follows-surface — mint a SITE where a slot is real/stable/worth
independent brand control; keep a ROLE where consumption is diffuse; maps are brand-fact slices; NO
cross-brand inheritance (every brand fills every required key or throws — SA is the first exemplar,
not a fallback); resolve-matrix bound into the gate; model is engine-wide LAW, authoring slice-scoped
NOW; experimentation v0 = the descriptor-edit-and-render loop (USD-style override layer parked behind
a named trigger). E.6 dissolved: navy/terracotta were never roles, they are values inside a map.

**Master (mechanism), M.1-M.8:**
- **M.1** site-minting criteria: real stable render slot + demonstrated/plausible independent brand
  control + BOUNDED consumption (a few read-sites, not dozens). Diffuse → ROLE.
- **M.2** vocabulary, scoped to consumption: `palette` (primitive, per-brand, register-names FINE) +
  ROLES `{foreground, primary, secondary, accent}` (diffuse) + SITES (recon-proven slots, extending
  the comic slice's proven pattern; sites fill by palette ref OR role ref). Recon-driven, not
  pre-declared.
- **M.3** pillar/slide MAPS: their own per-brand map slice; the pillar KEYS live in the CONTENT
  schema (taxonomy is a content fact), the descriptor fills VALUES per brand; fail-closed on unknown
  pillar.
- **M.4** derived/compositional (gradients, alpha, `white`/`foregroundDim`/`primaryLight`):
  adapter-derived (§3.1), no descriptor keys.
- **M.5** RESOLVE-MATRIX → gate **Part A2** (between typecheck and lint): every consumed key resolved
  against EVERY brand descriptor; a throw fails the gate; static, no render. Catches conv#1's latent
  AIPE throw at commit. Joins the editorial-verifier family.
- **M.6** NO cross-brand inheritance (hard): every brand fills every required key or throws; strike
  "SA-default/AIPE-override" entirely.
- **M.7** experimentation v0 = descriptor-edit loop; USD override layer parked (substrate-reflex
  guard).
- **M.8** sequence: recon sites → request AIPE taste fills → schema commit (roles + sites + map, both
  descriptors, schema-first, scoped-gate incl. A2) → convert (comic-slides then comic-primitives,
  Parts A/A2/B/C + bundle-completes, alias KEPT) → comic-cluster pixel D-verdict behind the E.7
  comic-episodes retrofit (whose acceptance check IS the resolve-matrix).

## B. Recon-driven site list (M.8.1 DONE — AS4-SITE-CLASSIFY-RECON-15)
Per-key read/file counts sort the surface exactly per M.1's bounded-vs-diffuse test:
- **ROLES** (diffuse): `primary` 17r/7f, `secondary` 6/4, `accent` 8/4, `foreground` 13/4 → the
  `{foreground, primary, secondary, accent}` roles slice (M.2).
- **existing GROUND**: `background` 13/5, `foregroundMid` 16/3, `border` 2/1 → ground roles (no new
  keys).
- **the ONE new SITE**: `bubbleText` — SpeechBubble body text, hardcoded `colors.foreground` at
  `SpeechBubble.tsx:203/222/318/531` (all inside `renderFormattedText`). The comic slice already has
  `captionText`, `narratorText`, `bubbleBg` — but no `bubbleText` (the asymmetry the operator's
  experiment named). So **it extends the COMIC slice** (the already-site-keyed tier), defaulting to
  the `foreground` role, brand-overridable — NOT a new general "sites" tier.
- **MAP values**: `navy` 1/1, `terracotta` 1/1, `primaryLight` 1/1 — all inside
  `PILLAR_ACCENTS`/`SLIDE_TYPE_ACCENTS` (`ComicCover.tsx:52`, `ComicFrame.tsx:22`).
- **adapter-derived** (§3.1): `white`, `foregroundDim`, `${colors.x}NN` alpha washes
  (`NarrativeStage`), gradient bars (`OutroSlide`).

**Resulting schema shape** (minimal, consumed-only): roles slice `{foreground, primary, secondary,
accent}` + comic slice `+= bubbleText` + pillar/slide map slice; ground/fonts/derived unchanged.

## C. FINDING — the AIPE palette image is AIPE's REAL identity, superseding the on-disk DUMMY
The operator supplied AIPE's brand palette (`tailwind_color_font_palette.png`): a **role-named,
retro-game "Quackster" identity** — `Primary #8B5CF6`, `Secondary #7C3AED`, `Accent #C4B5FD`,
`Foreground #1D1724`, `Background #FDFBFF`, `Muted #F1F5F9`, `Destructive #EF4444`, plus a `Game *`
set (`Game Primary #FF6B6B`, `Game Secondary #4ECDC4`, `Game Accent #FFE66D`, …) and a `Pixel *` set
(`Pixel Black #181425` … `Pixel White #F5F5F5`); fonts **Press Start 2P**, Noto Sans, system-ui.
This does NOT match the on-disk `aipe-quackster.brand.yaml`, which is a JRPG-alchemy register
(`arcaneViolet`, `alchemGold`, `grimoireInk`…) with SA's fonts — and which self-documents as
placeholder ("FIRST PASS values… DUMMY… the brand-Claude replaces these"). So the image is AIPE's
real brand; the on-disk palette is the dummy it supersedes. Consequences:
1. The on-disk AIPE `ground`/`formats`/`chrome` refs point at alchemy keys — adopting this palette is
   a **re-palette** of AIPE, not just filling my new keys; those refs must reconcile.
2. **Taste ambiguities the image can't resolve** (operator's call, never fabricated): semantic role
   set (`Primary` purple) vs `Game` set (`Game Primary` coral) for the comic roles; the source for
   `ground.foregroundMid`/`border`; `fonts.display` (`Press Start 2P` vs Noto Sans); each pillar's
   color.

## D. OPEN for Master — the comic-capability wrinkle in M.5 (does NOT block schema+SA authoring)
AIPE has NO comic slice, so `buildComicColors` fail-closes for AIPE **by design** (the shipped
contract). So the resolve-matrix (M.5) must assert **"resolves OR correctly fail-closes,"** not
"always resolves" — else AIPE's correct comic throw reads as a gate FAILURE. And the scope question
this raises: **does AIPE render comics** (then AIPE needs a `comic` slice + a `bubbleText` value
added — a bigger fill) **or is AIPE-comic legitimately fail-closed** (then AIPE needs no
comic-package fills for this conversion, and the general roles/map fills are only owed when a
non-comic AIPE surface converts)? This decides whether the operator fills AIPE now or later. Flagged
to Master (M.5 homing); it does not block authoring the schema + SA fills (brand-agnostic + SA-only).

## E. AIPE fill-request (hand-off — operator edits the AIPE descriptor directly, I gate via A2)
When AIPE is filled (pending D's scope answer), these are the keys my conversion needs, with
candidate values from the palette and taste flags. **I author NONE of these — never fabricate.**

| key | candidate from image | note |
|---|---|---|
| `roles.foreground` | `Foreground #1D1724` | clean |
| `roles.primary` | `Primary #8B5CF6` OR `Game Primary #FF6B6B` | TASTE: semantic vs game set |
| `roles.secondary` | `Secondary #7C3AED` OR `Game Secondary #4ECDC4` | TASTE |
| `roles.accent` | `Accent #C4B5FD` OR `Game Accent #FFE66D` | TASTE |
| `ground.background` | `Background #FDFBFF` | replaces on-disk `parchmentBg` |
| `ground.foregroundMid` | (no obvious match — a Pixel gray?) | TASTE |
| `ground.border` | (no obvious match) | TASTE |
| `fonts.display` | `Press Start 2P` | TASTE (pixel identity) |
| pillar-map values (architecture, operator-diary, stack-tools, business-case, community, metrics + slide hook/intro/explainer/cta) | any palette color per pillar | TASTE, per-pillar |
| comic slice (incl. new `bubbleText`) | only if D says AIPE renders comics | scope-gated |

## F. Carry-forward (authoring, on the ruled sequence)
1. **Tiny read**: the CONTENT schema's pillar/slide-type vocabulary (M.3 — keys are content facts;
   confirm the full set, not just what `PILLAR_ACCENTS` happens to list) before authoring the map
   slice.
2. **Schema commit** (schema-first): `schema.ts` += roles slice + comic `bubbleText` + pillar/slide
   map slice; SA filled (all on disk: palette + `PILLAR_ACCENTS`/`SLIDE_TYPE_ACCENTS` give SA's
   values — no operator input needed for SA); AIPE key skeleton left for the operator's fill.
   Scoped-gate incl. Part A2 resolve-matrix (won't fully green until AIPE filled — by design, M.5).
3. **Operator fills AIPE** (E) directly; I gate via A2.
4. **Convert**: general adapter (palette + ground + roles + map + comic via buildComicColors,
   derivations in-adapter) + swap comic-slides (8) then comic-primitives (13), each Parts A/A2/B/C +
   bundle-completes, alias KEPT; `SpeechBubble` reads `bubbleText` instead of `colors.foreground`.
5. **Comic-cluster pixel D-verdict** behind the E.7 comic-episodes retrofit.

## G. State
- Adapter contract SHIPPED + pushed. Unaffected.
- Descriptors located + read: `content/definitions/brand/{sovereign-agents,aipe-quackster}.brand.yaml`.
- rev a `ab54efe`, b `38e2626`, c `be2c816`, this rev-d local (unpushed, ride next batch).
- E.7 comic-episodes `primary`→roles retrofit: separate gating unit; its acceptance check is the M.5
  resolve-matrix; must land before the comic-cluster AIPE pixel-verdict.
- Not mine: atmospherics STOP-gate; alias-delete; naming/§5-ledger items with Master; the AIPE
  brand-taste fills (operator's, requested not fabricated).
- Blocks: AS4-BOOT-01 … -DECISION-SOW-FILE-14, -SITE-CLASSIFY-RECON-15.

## H. Changelog
- **rev d — 2026-07-12:** banked the paired Sparring (SP-AS4-RULING-03) + Master (M.1-M.8) ruling
  durably (was chat-only); struck the "SA-default/AIPE-override" lean per M.6. Recorded the
  recon-driven site list — `bubbleText` is the one new site, extending the comic slice; roles
  `{foreground,primary,secondary,accent}`; pillar/slide map; rest ground/fonts/derived. FINDING: the
  AIPE palette image is AIPE's real retro-game "Quackster" identity, superseding the on-disk alchemy
  DUMMY (re-palette implied; taste ambiguities flagged). OPEN to Master: M.5 resolve-matrix must be
  "resolve OR correct-fail-close" + the AIPE-renders-comics scope question. Handed the operator the
  precise AIPE fill-request. Authoring (schema + SA) begins next; supersedes rev-c.
