---
sow: arch-sep
project: ducktyper
rev: b
created: 2026-07-12
updated: 2026-07-12
supersedes: a                    # SEAM-2-Conversion2-Surface-Ruling-Rev1.md (that rev asked; Master ruled; this rev records the ruling + a byte finding that refines it)
schema_rev: 11
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: ab54efe                                   # sows local HEAD (rev-a ruling-request; unpushed, rides next batch)
last_head_work_repo: sovereignagents-platform@9d94078c        # adapter base, pushed
issue_first: true
# No code ledger: records a ruling + surfaces an ESCALATION finding. Nothing claimed SHIPPED.
---

# SEAM-2 — Conversion #2 surface, rev b · Master ruled; the descriptor recon refines the scope

> rev-a asked whether the general-surface `roles` slice is ratified. **Master ruled (E.1/E.2/E.3
> below) — recorded here durably (was chat-only; §CHANNEL-DISCIPLINE).** Then cleared-step-1 (locate
> the physical descriptors, confirm every consumed key homes) turned up a byte finding that makes
> E.1's "minimal, chiefly `foreground`" scope structurally too narrow, exposes a latent issue in
> SHIPPED conversion #1, and forks on descriptor architecture. Surfaced, not authored (§6/§7).

## A. Master's ruling, recorded (rev-a → this)
- **E.1 — the `roles` slice: RATIFIED**, an optional slice parallel to `ground`, scoped minimally to
  `foreground` *plus any other consumed role the post-ruling descriptor recon finds lacks a
  palette/ground home* — nothing speculative. Derivations/constants stay adapter-derived (§3.1).
- **E.2 — the `Capability-Manifest` BLOCKED does NOT block this.** BLOCKED = Layer-2 (manifest +
  designer-feedback) deferral (R-capability-scope (b)); the `roles` slice is a Layer-1 slice like
  comic, authorable now. The manifest gate blocks the manifest system, not slice authoring.
- **E.3 — governing per-key map = `Full-Slice-Inventory-Rev1`, but VERIFY against live recon;**
  recon is the ground, recon wins on disagreement, flag inventory drift.
- **Sequence:** locate descriptors → confirm homes → author `roles` slice as its own schema-touching
  commit (schema-first, like the comic slice) → then general adapter surface + comic swap, per
  conversion, alias KEPT. Never fabricate a value; if a key homes nowhere → escalate.

## B. Cleared-step-1 DONE — descriptors located
`content/definitions/brand/sovereign-agents.brand.yaml` + `aipe-quackster.brand.yaml`, resolved by
`packages/brand-descriptor/src/select.ts` (`BRAND_DIR = cwd/../../content/definitions/brand`,
cwd = `packages/<consumer>`; `SA_ACTIVE_BRAND` the single read; fail-closed on unknown id). Both
read in full (block AS4-DESCRIPTOR-LOCATE-RECON-11).

## C. The finding — the roles gap is 6 general roles, not "chiefly foreground" (byte-grounded, BOTH brands)
E.1 authorized "foreground plus any consumed role that lacks a palette/ground home." Homing every
consumed general key against BOTH brands:

| consumed key(s) | SA | AIPE | cross-brand home |
|---|---|---|---|
| `background`, `foregroundMid`, `border` | ground roles | ground roles (parchment) | **ground — resolves both** |
| `fonts.display` | fonts | fonts | **fonts — resolves both** |
| `white`, `foregroundDim`, `primaryLight` | palette / — | absent | **§3.1 adapter-derived** (const / dim-of-fg / light-of-primary) — no home needed |
| `foreground`, `primary`, `secondary`, `accent`, `navy`, `terracotta` | palette (role-named) | **ABSENT** | **NO cross-brand home — THE ROLES GAP** |

Root cause: **SA's palette is ROLE-named** (`primary`, `secondary`, `accent`, `foreground`,
`foregroundDim`, `white`, `navy`, `terracotta` are literal keys), so `colorOf(d, "primary")`
resolves for SA. **AIPE's palette is REGISTER-named** (`arcaneViolet`, `alchemGold`, `potionGreen`,
`grimoireInk`, `emberOrange`, `crystalBlue`, `parchment`, `runeTeal`) with **no** key named
`primary`/`secondary`/`accent`/`foreground`/`navy`/`terracotta`. A general adapter resolving those
as literal palette keys **fail-closes on AIPE** — the exact second brand SEAM-2 exists to support.
So the roles gap is the whole general-color surface (6 roles), not one.

Consumption counts (AS4-PRECEDENT-RECON-08): comic-primitives `foreground ×13, primary ×17,
accent ×8, secondary ×6, navy ×1, terracotta ×1`; comic-slides `primary ×2, foreground ×1`.
`navy`/`terracotta` have **no obvious AIPE equivalent** — filling `AIPE.roles.navy/terracotta` is a
brand-taste call (operator/brand-Claude), not an adapter decision.

## D. Latent issue in SHIPPED conversion #1 (RECORDED, not fixed — §7 circle of control)
comic-episodes' shipped adapter (`buildComicEpisodesColors`) does `colorOf(d, "primary")`. Same
AIPE gap: AIPE has no `primary` palette key → it would throw under AIPE. Not yet surfaced because
the comic-cluster pixel D-verdict (where AIPE first renders) is DEFERRED. Flagged to Master/its
owner; I do NOT touch comic-episodes. A green commit gate (SA-only bundle-completes) passed over a
behavior (second-brand resolution) it never exercised — the §6 presence-vs-behavior gap, at the
conversion boundary.

## E. The fork for Master (E.1 could not have decided it — ruled against the stale 07-09 proposal)
1. **Scope:** confirm the `roles` slice covers the 6 consumed general roles
   (`foreground, primary, secondary, accent, navy, terracotta`), not just `foreground`. This is
   E.1's own "any consumed role lacking a home" clause — but 6× the anticipated size, and the reason
   (AIPE register-naming) is structural, so I confirm rather than assume.
2. **Architecture:** resolve via a **`roles` slice** (role→per-brand palette ref, the proven
   `ground`/`formats` pattern: SA `roles.primary→primary`, AIPE `roles.primary→arcaneViolet`), OR
   make AIPE's palette conform to role-key names (rename register keys). The former keeps AIPE's
   register identity + matches `ground`/`formats`; the latter is simpler adapter code but rewrites
   AIPE's palette + conflicts with AIPE's own `formats` refs (which use register names).
3. **Brand-taste:** `AIPE.roles.navy`/`terracotta` have no clean equivalent — operator/brand call,
   or drop those two consumptions if they're SA-decorative (a behavior question, not mine to decide).
4. **Conv#1:** does the same role-mapping retrofit into comic-episodes' `primary` resolution before
   its AIPE pixel-verdict, and is that this stream's or a separate unit's?

## F. My lean (§7 — escalate with a cut-line)
The `roles`-slice-per-brand-ref pattern (E.5-fork option 2a) is right: it IS the `ground`/`formats`
pattern already proven cross-brand, keeps AIPE's register identity, and adds only genuine brand
facts (§3.1). Shape: `roles` slice carries `{ foreground, primary, secondary, accent }` (the
cleanly-mappable general roles); SA fills to its role-named keys, AIPE to its register keys
(`roles.foreground→grimoireInk`, `roles.primary→arcaneViolet`, `roles.secondary→alchemGold`,
`roles.accent→potionGreen`); `white`/`foregroundDim`/`primaryLight` derive in-adapter (§3.1);
`navy`/`terracotta` I flag for an operator/brand-taste fill (or a behavior ruling to drop them).
The schema `roles` slice + both descriptors' fills is one schema-touching commit (SPLIT, schema-
first per the sequence); the general adapter + comic swap follows. I do NOT author until the scope
(6 roles vs. minimal) + architecture (roles-slice vs. AIPE-rename) + navy/terracotta are ruled —
authoring a foreground-only slice would ship a gate-green conversion that fail-closes on AIPE at the
(deferred) pixel-verdict: the §6 trap.

## G. Settled by this recon (no ruling needed)
- Descriptors located + resolver understood (B).
- `background`/`foregroundMid`/`border` resolve via `ground` for both brands.
- `fonts.display` resolves via `fonts` for both brands.
- `white` (#fff constant), `foregroundDim` (dim-of-foreground), `primaryLight` (light-of-primary)
  are §3.1 adapter-derived — no descriptor home. (Minor drift flagged: boundary §3.1 says
  `primaryLight=accent`, but `colors.ts` value is a lightened primary `hsl(24 85% 72%)`, not accent
  `hsl(45 70% 50%)` — a §3.1-note error to correct in the ledger-refresh pass, not here.)
- `navy` canonical is `224` in the descriptor; `colors.ts` drifted to `220` (FORK-COLORS wart,
  already noted in the descriptor comment) — descriptor wins; no action.

## H. State / carry-forward
- Adapter contract SHIPPED + pushed (`platform@09d30210`/`9d94078c`). Unaffected.
- rev-a ruling-request local `ab54efe` (unpushed, rides next batch). This rev-b supersedes it.
- Conversion #2 authoring HELD pending the E-section ruling. On ruling: author `roles` slice
  (schema + both descriptor fills) schema-first → general adapter surface + comic swap, comic-slides
  (8) then comic-primitives (13), each Parts A–C + bundle-completes D-proxy, alias KEPT, pixel
  D-verdict at the comic cluster (SA pinned captionBg golden→cream + AIPE fail-closed surface-aware,
  now also exercising the roles-resolution under AIPE — the behavior conv#1's gate never hit).
- Not mine: comic-episodes' latent AIPE `primary` throw (recorded D, owner/Master's); atmospherics
  STOP-gate; alias-delete; the naming/§5-ledger items already with Master.
- Blocks: AS4-BOOT-01 … -RULING-SOW-FILE-10, -DESCRIPTOR-LOCATE-RECON-11.

## I. Changelog
- **rev b — 2026-07-12:** recorded Master's E.1/E.2/E.3 ruling durably (was chat-only). Cleared-
  step-1 done (descriptors located). Byte finding: roles gap = 6 general roles not "chiefly
  foreground" (AIPE palette register-named, absent SA role-key names → general adapter fail-closes
  on AIPE); latent same issue in SHIPPED comic-episodes (`colorOf(d,"primary")`, recorded not fixed);
  architecture fork (roles-slice vs AIPE-palette-rename) + navy/terracotta brand-taste gap surfaced
  with lean. Authoring HELD pending refined ruling; supersedes rev-a.
