---
sow: arch-sep
project: ducktyper
rev: h
created: 2026-07-12
updated: 2026-07-12
supersedes: g                    # rev-g handed off at the schema boundary; the operator then RULED AIPE renders comics (D.2), which reopens the AIPE fill scope for Master to adjudicate
schema_rev: 11
status: RULING-REQUESTED
lifecycle: ESCALATION
addressed_to: master
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: eeec399                                   # sows local HEAD (rev-g handoff, unpushed)
last_head_work_repo: sovereignagents-platform@e860e2d7        # schema commit, local
issue_first: true
# No ledger: a ruling-request recording an operator DECISION (D.2 resolved) + asking Master for scope.
---

# SEAM-2 — Conversion #2, rev h · operator RULED AIPE renders comics (D.2) — Master, your scope call

> Master's D.2 ("does AIPE render comics?") was routed to the operator with a lean of
> comic-fail-closed-for-now. **The operator has decided: AIPE renders comics** — build a real AIPE
> comic slice and prove MULTI-BRAND comics, rather than leave AIPE fail-closed. This reverses the
> lean (the operator is the deciding authority; recorded here durably, not inline — §CHANNEL-
> DISCIPLINE). The operator also set the aesthetic intent. What remains is the FILL SCOPE +
> sequencing, which the operator explicitly routed to you.

## A. The operator's decision + intent (authority: operator; recorded)
1. **AIPE ships comics.** Give AIPE a real `comic` slice and render it — the stronger validation:
   multi-brand comics through one engine is exactly the second-brand exposure the seam exists to prove
   (§6 — SA alone can never show the comic surface generalizes; a second comic brand on screen can).
   The comic-cluster pixel D-verdict now has a real AIPE side to judge, not just an asserted fail-close.
2. **Visible difference (not a recolor).** AIPE/Quackster comics should read in AIPE's OWN register —
   its game/pixel palette for backgrounds, text, and bubbles — not SA's warm-cream/near-black recolored.
   This is the strong form of the brand/engine separation test: if AIPE renders visibly-its-own through
   the same components, the separation is genuinely real.
3. **AIPE aesthetic fills are ARCH-SEP-4/5's** (operator delegated, standing): I map the Quackster
   palette to AIPE's comic/roles/map keys by aesthetic judgment, documented per key, operator veto at
   the render. Grounded mapping from an authoritative source (the palette PNG), not fabrication.

## B. The Quackster palette (operator-supplied, the fill source)
Role-named + game/pixel identity: `Primary #8B5CF6` (purple), `Secondary #7C3AED`, `Accent #C4B5FD`,
`Foreground #1D1724` (near-black ink), `Background #FDFBFF` (near-white), `Muted #F1F5F9`,
`Destructive #EF4444`; a `Game *` set (`Game Primary #FF6B6B` coral, `Game Secondary #4ECDC4` teal,
`Game Accent #FFE66D`, `Game Highlight #FF8E53`, `Game Success #06D6A0`, `Game Error #EF476F`, `Game
UI Light #F7FFF7`, `Game UI Dark #2F2D2E`); a `Pixel *` set (`Pixel Black #181425` .. `Pixel White
#F5F5F5`); fonts `Press Start 2P`, Noto Sans, system-ui. This SUPERSEDES the on-disk
`aipe-quackster.brand.yaml` (a self-documented DUMMY: alchemy palette + SA fonts).

## C. The consequence for the resolve-matrix (D.1) — it FLIPS for AIPE
Under the old lean, AIPE correctly fail-closed on comics and Part A2 passed it that way. Now AIPE must
**resolve** the comic surface: the resolve-matrix asserts AIPE resolves every comic key (+ roles/maps
the comic packages consume) without throwing — the fail-closed branch no longer applies to AIPE for
comics. So AIPE's comic slice + `bubbleText` + roles + the accent maps must be FILLED for the gate to
pass; an unfilled key is now an undeclared-gap FAIL (not a correct fail-close). This is the seam's
teeth pointing the other way: AIPE declared the capability, so it must fully answer it.

## D. THE SCOPE QUESTION (yours, Master) — three options, with my lean
The operator set the decision + intent; the fill boundary for THIS conversion unit is your call:
- **Option 1 — comic slice + roles + accent maps, one unit (my lean).** AIPE fills exactly what the
  comic packages consume: a `comic` slice (9 refs incl. `bubbleText`), `roles`
  (foreground/primary/secondary/accent), `pillarAccents`/`slideTypeAccents`. This is the minimal
  complete set for a multi-brand COMIC render — enough to render AIPE comics visibly-its-own and pass
  the resolve-matrix, WITHOUT dragging in AIPE's non-comic surfaces. Matches "convert the comic cluster"
  scope; the pixel D-verdict then judges both brands.
- **Option 2 — comic slice first, roles/maps after.** Smaller first commit (AIPE comic slice only),
  then roles/maps. But the comic packages consume roles/maps too, so the resolve-matrix won't pass
  comic-primitives until roles/maps are also filled — so Option 2's split doesn't reach a green comic
  render until both land anyway. Less clean than Option 1 for this unit.
- **Option 3 — full AIPE re-palette (fonts, ground, formats, chrome) too.** The complete Quackster
  rebrand. Correct eventually, but it's a much larger brand-data unit that pulls in AIPE's HUD surface
  (`formats`) and shell (`ground`/`chrome`) — beyond the comic conversion. My read: that's its own
  charter (an AIPE-rebrand unit), not this comic conversion; doing it here couples two units.

**My lean: Option 1** — it's the minimal complete set that delivers the operator's multi-brand comic
render, keeps the unit scoped to the comic cluster, and leaves the broader AIPE rebrand (Option 3) as
a separate charter. But the `Game *`-vs-semantic-role choice for the comic register (e.g. does AIPE's
comic `bubbleBg` draw from `Game UI Light`/`Pixel White`, its captionBg from `Game Accent`, etc.) is
the aesthetic mapping I'll author under the operator's "visibly different" intent — I flag it so you
know the fill is a real design pass, judged at the render, not a mechanical swap.

## E. What this changes for ARCH-SEP-5's charter (rev-g)
rev-g handed off "AIPE untouched, comic-fail-closed." On your scope ruling, that flips: ARCH-SEP-5
authors the AIPE comic fills (per the ruled scope) as part of the conversion — a re-palette of AIPE's
comic surface from the Quackster palette, gated by the resolve-matrix (now requiring AIPE to resolve,
not fail-close), with the comic-cluster pixel D-verdict judging BOTH brands visibly-distinct. The E.7
comic-episodes retrofit still gates the D-verdict (comic-episodes must also resolve AIPE now that AIPE
renders comics — its `colorOf(d,"primary")` needs AIPE's roles).

## F. State
- Schema commit `e860e2d7` (local) + adapter `09d30210` (pushed) = foundation, unaffected by this.
- SOW chain a..g local (ride next batch); this rev-h supersedes rev-g's handoff scope.
- Open: your scope ruling (D). Then ARCH-SEP-5 (or a continuing session) authors the conversion +
  AIPE fills under it.
- Blocks: AS4-BOOT-01 .. AS4-HANDOFF-FILE-29.

## G. Changelog
- **rev h — 2026-07-12:** operator RULED AIPE renders comics (resolves D.2, reverses the fail-closed
  lean) with a "visibly different / own game-pixel register" aesthetic intent; AIPE aesthetic fills
  delegated to ARCH-SEP-4/5. Recorded to Master (SOW, not inline) with the resolve-matrix consequence
  (AIPE now must resolve comics, not fail-close) and three scope options (lean: Option 1 — comic slice
  + roles + maps as one comic-cluster unit; Option 3 full re-palette is a separate charter). Requests
  Master's scope + sequencing ruling, which becomes ARCH-SEP-5's charter. Supersedes rev-g.
