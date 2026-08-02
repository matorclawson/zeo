---
sow: arch-sep
project: ducktyper
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: none                 # ruling-request; chains from SEAM-2-Comic-Adapter-Shipped-Rev1.md (rev a) + the Conversion2 onboarding
schema_rev: 11                   # authored against CLAUDE.md Rev 11; descriptive filename grandfathered (Master ruling E.1)
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 0c1e852                                   # sows main after AS4-SOWS-PUSH-06 (durable)
last_head_work_repo: sovereignagents-platform@9d94078c        # docs HEAD, pushed (adapter base for conversion #2)
issue_first: true
# No ledger: this is an ESCALATION (a design-fork checkpoint), not a code-landing or a recon recording.
# The fork is prose-carried below; nothing is claimed SHIPPED.
---

# SEAM-2 — Conversion #2 surface ruling-request (rev a) · the fork the adapter left open

> ARCH-SEP-3 deliberately handed conversion #2 an assumption-delta (§3): the shipped
> `buildComicColors` emits ONLY the 8 comic refs, but comic-slides (8 imports) and
> comic-primitives (13) also consume general `colors.*` and `fonts`. ARCH-SEP-4's recon
> (blocks AS4-DELTA-RECON-07 … AS4-DESCRIPTOR-SURFACE-RECON-09) confirms the delta is a
> real fork, that conversion #1 is NOT its precedent, and that the chain designed a
> resolution that reads as a *proposal against a BLOCKED manifest*. That ratification state
> is Master's to settle — hence this request. **The adapter contract is unaffected and
> stays SHIPPED; only conversion-#2 authoring is gated here.**

## A. The fork (byte-grounded, read by content)
`buildComicColors` (`packages/comic-primitives/src/brand/descriptor.ts`) returns a `ComicColors`
of exactly 8 keys (`panelBorder, captionBg, captionText, narratorBg, narratorText, bubbleBg,
thoughtBg, shoutBg`) and **no fonts, no general palette**. But the two packages' imports bind the
GENERAL surfaces (`{ colors } from "@sa/brand/colors"`, `{ fonts } from "@sa/brand/fonts"`), and
member-level dereference (AS4-PRECEDENT-RECON-08 [4]/[5]) shows the real consumed surface:

- **comic-primitives** `colors.*`: `foreground` ×13, `foregroundMid` ×16, `primary` ×17,
  `panelBorder` ×18, `background` ×13, `accent` ×8, `secondary` ×6, `border` ×2, `bubbleBg` ×3,
  `captionText` ×2, `narratorText` ×2, `thoughtBg` ×2, `white` ×2, `navy` ×1, `terracotta` ×1,
  `primaryLight` ×1, `captionBg` ×1, `narratorBg` ×1, `shoutBg` ×1; **`fonts.display` ×40**.
- **comic-slides** `colors.*`: `background` ×5, `primary` ×2, `panelBorder` ×2, `border` ×1,
  `foreground` ×1, `foregroundDim` ×1, `foregroundMid` ×1; **`fonts.display` ×3**.
- **`tokens.ts:1`** `export { colors, fonts } from "@sa/brand"` — a comic-primitives BARREL
  re-export of both general surfaces from the bare root; fans out via `index.ts` to consumers.

So the consumed surface is strictly larger than the comic slice: general palette + `fonts` +
a `foreground` role. `buildComicColors` emits none of the general keys and no font. Gluing it
beside a still-live `{ colors }`/`{ fonts }` is the partial-surface anti-pattern §3 bans.

## B. Why conversion #1 is NOT the precedent that resolves this
comic-episodes (conversion #1) emitted a bespoke 2-key surface (`{ primary, background }`) and
reached source-grep → 0 **without a descriptor→fonts path** — its fonts come via
`@sa/render-remotion/tokens` + direct font-face registration (`BrandFont`/`MonoFont`), not the
adapter (AS4-PRECEDENT-RECON-08 [1]/[3]). It never faced the general-palette surface or a
descriptor-sourced `fonts` surface. So there is no ruled pattern for either from conversion #1.

## C. Why this is a ruling, not a self-decision (the chain designed it — as a PROPOSAL, gated)
AS4-DESCRIPTOR-SURFACE-RECON-09 [6] found the chain already designed the general surface, but the
state is conflicting and unratified for this portion:
- `SEAM-2-Descriptor-Extension-Proposal-Rev1` proposes an **optional `roles` slice** (role→palette
  key) for engine-consumed roles beyond `ground` — "chiefly `foreground`" — but as a *"Proposed
  delta"*, not a ratified one.
- `SEAM-2-Full-Slice-Inventory-Rev1` says comic-slides/comic-primitives are "already mapped" and
  "covers all six packages' full `colors.*`/`fonts.*` usage" — the classification exists.
- `SEAM-2-Capability-Manifest-Architecture-Rev1` **Status: `BLOCKED` — "conversion #2 + slice
  authoring gated on §5 ruling"** (2026-07-09), while its own body notes the *comic* slice is
  separately ratified (R-capability-slice) and unblocks conversion #2.

The COMIC slice is ratified; the GENERAL-surface (`roles`/`foreground`) portion reads proposed +
manifest-BLOCKED. That ratification/gating state is a governance fact I cannot settle from bytes —
it is Master's. Reading more docs cannot flip a proposal to ratified.

## D. Schema ground (what the descriptor already carries — AS4-…-09 [2])
`packages/brand-descriptor/src/schema.ts` already has: `palette` (record), `fonts` (strictObject),
`ground` slice (roles: `background, surface, foregroundMid, border`, validated as palette refs),
`comic` slice (optional). It does NOT yet carry a general `roles` slice (the proposed `foreground`
home). Per boundary §3.1 (Master R1): brand *values* (primary/secondary/accent/…) live in
`palette`; *derivations/constants* (`white` #fff, `foregroundDim` literal, `primaryLight`=accent)
are **adapter-derived, not descriptor**. `foreground` is the one clearly-brand role with no home.

## E. The question for Master
1. **Is the general-surface conversion pattern RATIFIED for authoring conversion #2** —
   i.e. build a general adapter surface from `palette` (direct brand values) + `ground` roles +
   the proposed `roles` slice (for `foreground`) + the `fonts` slice, deriving aliases/constants
   (`white`, `foregroundDim`, `primaryLight`) in-adapter per §3.1 — or does the `roles` slice /
   the `Capability-Manifest` BLOCKED gate still need a ruling?
2. If ratified, **which doc is the governing per-key classification** to author against
   (`Full-Slice-Inventory` claims to cover all six)?
3. Does `foreground` (and any other consumed role lacking a palette/ground home) get a **schema
   extension** (the `roles` slice — a bigger, schema-touching commit), or is it resolvable as a
   direct palette key in the actual descriptors?

## F. My lean (§7 — escalate with a proposed cut-line, not just the fork)
The §3.1-consistent shape is right: conversion #2 authors a general adapter surface = `palette`
values + `ground` roles + a ratified `roles` slice (chiefly `foreground`) + `fonts.display`, with
`white`/`foregroundDim`/`primaryLight` derived in-adapter; comic keys resolve via
`buildComicColors`. **Lean: ratify (or confirm already-ratified) the `roles` slice + point me at
the governing per-key map, and I proceed.** If `foreground`/others lack descriptor homes, the
`roles` schema extension is a distinct, larger commit I would scope separately (SPLIT) rather than
bolt onto the import-swap. I do NOT author the swap until this is ruled — no glue-and-move-on.

## G. Recon still owed (downstream of the ruling, does NOT gate this request)
The physical SA/AIPE `.brand.yaml` descriptors are NOT under `packages/` (AS4-…-09 [3] find
returned empty — they are bundler-injected `virtual-active-brand.brand.yaml`). Before authoring I
must locate them (brands dir or brand-data repo) and confirm every consumed key homes. This read
is post-ruling (a proposal's ratification is independent of the yaml contents), so it is flagged,
not blocking.

## H. State / carry-forward
- Adapter contract SHIPPED + PUSHED (`sovereignagents-platform@09d30210`, docs `9d94078c`,
  both on `origin/feat/seam-2-brand-token-data` — verified content-addressed, AS4-ADAPTER-PUSH-03).
  Unaffected by this request.
- rev-a SOW + onboarding durable on sows `origin/main@0c1e852` (AS4-SOWS-PUSH-06).
- Conversion #2 authoring HELD pending this ruling. On ruling: locate physical descriptors →
  confirm key homes → author the general surface + comic swap, gated Scoped-Verify-Gate-Rev2
  Parts A–C + bundle-completes D-proxy, alias KEPT, comic-cluster pixel D-verdict deferred.
- Not mine (unchanged): `preview↔comic-episodes` TS2307; `@sa/atmospherics` STOP-gate;
  alias-delete (final phase); the two items already flagged to Master (naming grandfathered E.1;
  stale §5 ledger prose queued).
- Blocks this session: AS4-BOOT-01, -DURABILITY-RECON-02, -ADAPTER-PUSH-03, -SOWS-RECON-04,
  -ONBOARDING-FILE-05, -SOWS-PUSH-06, -DELTA-RECON-07, -PRECEDENT-RECON-08,
  -DESCRIPTOR-SURFACE-RECON-09.

## I. Changelog
- **rev a — 2026-07-12:** conversion #2 surface fork surfaced to Master as RULING-REQUESTED.
  Byte evidence: general `colors.*` + `fonts.display` consumed beyond the comic slice; conversion
  #1 not a precedent; chain designed a `roles` slice but proposed + manifest-BLOCKED. Lean stated
  (§3.1-consistent general adapter surface; ratify roles slice + point at governing per-key map).
  Physical-descriptor location flagged as post-ruling recon. Adapter stays SHIPPED; only
  conversion-#2 authoring is held.
