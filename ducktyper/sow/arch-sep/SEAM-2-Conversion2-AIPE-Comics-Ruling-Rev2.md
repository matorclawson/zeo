---
sow: arch-sep
project: ducktyper
rev: i
created: 2026-07-12
updated: 2026-07-12
supersedes: h                    # rev-h requested the scope ruling; Master ruled (Option 1) + added a rebase-coordination wrinkle. This banks both so ARCH-SEP-5 reads the ruling, not a reconstruction.
schema_rev: 11
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_head_sow_repo: 11efb35                                   # sows local HEAD (rev-h, unpushed)
last_head_work_repo: sovereignagents-platform@e860e2d7        # schema commit, local (a valid rebase pause)
last_host: riverar
issue_first: true
# No ledger: banks a ruling + amends the handover charter. Nothing new SHIPPED.
---

# SEAM-2 — Conversion #2, rev i · Master RULED AIPE-comics scope (Option 1) + rebase-awareness

> Master ruled rev-h's scope question and added a rebase-coordination note that post-dates the rev-g
> handoff. This banks both durably so ARCH-SEP-5 inherits the DECIDED state. Read rev-g (the full
> resume) + this (the ruling + the rebase wrinkle it didn't know about).

## A. Master's ruling — AIPE-comics scope = OPTION 1 (comic-cluster fills, one unit)
- **Scope:** author AIPE's comic-cluster fills as part of conversion #2 — the `comic` slice (9 refs
  incl. `bubbleText`), `roles` (foreground/primary/secondary/accent), and the `pillarAccents`/
  `slideTypeAccents` maps — exactly the surface the comic packages consume, so the resolve-matrix
  passes AIPE for the comic packages. Bounded to the comic cluster.
- **The full AIPE re-palette is a SEPARATE charter** (reconciling AIPE's `ground`/`formats`/`chrome`
  from the on-disk dummy alchemy palette to the real Quackster identity) — Master cuts it when a
  non-comic AIPE surface converts or the operator wants the full brand reconciled. Bolting it onto
  conversion #2 would be scope-creep (surfaces outside this unit's charter). NOT this unit.
- **AIPE resolves comics now (not fail-close).** The resolve-matrix (Part A2) requires AIPE to resolve
  every comic-package key; an unfilled AIPE comic/role/map key is now an undeclared-gap FAIL, not a
  correct fail-close. The fail-close branch no longer applies to AIPE for comics.

## B. Delegated brand-authoring vs fabrication (Master's precision — the authorized creative act)
Authoring AIPE's comic fills from the operator-supplied Quackster palette PNG, under the operator's
explicit delegation (rev-d §E / rev-e §D / rev-h A.3), is **delegated brand-authoring, NOT fabrication.**
The bright line:
- **Authorized:** applying the operator-supplied Quackster palette (role-named pixel/game register —
  `Primary #8B5CF6`, `Game *`/`Pixel *` sets, Press Start 2P) to the comic slots aesthetically, making
  AIPE visibly its own game/pixel register (the operator's visible-difference intent).
- **BANNED (escalate, don't invent):** a slot the PNG genuinely does not answer — no clean Quackster
  source for it. That is the escalate-don't-fabricate case (the never-invent-a-voiceId rule): flag it
  to Master/operator, do not invent a value.

## C. Rebase-awareness — REBASE-COORD-SOW-01 (NEW; post-dates the rev-g handoff)
SEAM-2 is the ahead-7/behind-13 stream, so it **rebases LAST and at a committed pause.** The schema
commit `e860e2d7` is a valid committed pause. Master is wiring REBASE-COORD-SOW-01 into ARCH-SEP-5's
boot so it knows its place in the sequence. Before building the conversion, ARCH-SEP-5 MUST:
1. **Content-address `origin/main`** (never build on an unverified/assumed base — §SHARED-MAIN).
2. **Check whether the font-infra fix landed and `MAIN_FONT` is defined.**
   - If the font fix is IN and SEAM-2's rebase turn has come: **rebase SEAM-2's commits (now 7+, incl.
     the schema commit) onto `MAIN_FONT` FIRST**, at this committed pause, then build the conversion on
     the fresh base.
   - If the font fix has NOT landed / it's not SEAM-2's turn: **hold the rebase**, build the conversion
     on the current base, rebase at the next committed pause.
   Either way: verify the base before building. (This is the one thing rev-g's resume couldn't carry —
   it did not exist at handoff.)

## D. Confirmed state (Master affirmed)
- Schema-first foundation SHIPPED + behaviorally verified: `e860e2d7` (local) on adapter `09d30210`
  (pushed). tsc-green + `parseBrandDescriptor(SA)` superRefine-green; pure-additions diff (98/0). The
  two catches (blank-line strip caught by the diff-gate not tsc; false-green heredoc from /tmp) banked
  in §6 delivery lessons.
- SOW chain a..h local (ride next batch, live-range-read/flag-foreign/never-force); this rev-i amends
  the handover charter with the ruling + rebase note.

## E. ARCH-SEP-5's charter (updated to the decided state — supersedes rev-g's "AIPE untouched")
1. **Rebase-check FIRST** (§C) — content-address `origin/main`, check `MAIN_FONT`, rebase-or-hold, build
   on a verified base.
2. **General adapter** (`buildBrandColors` reading roles/maps; `buildComicColors += bubbleText`; only
   `white` + gradients/alpha derive in-adapter) + **Part-A2 resolve-matrix** (resolves-or-correctly-
   fail-closes, D.1 — now AIPE must RESOLVE comics).
3. **AIPE comic-cluster fills** — author AIPE's `comic` slice + `roles` + accent maps aesthetically from
   the Quackster palette (visible-difference; delegated brand-authoring per §B; escalate any slot the
   PNG can't source). Fill SA is already done (`e860e2d7`).
4. **Swap comic-slides (8) then comic-primitives (13)** imports onto the adapters, each gated Parts
   A/A2/B/C + bundle-completes, alias KEPT.
5. **Comic-cluster pixel D-verdict** — now judges BOTH brands visibly-distinct (SA pinned deltas + AIPE
   Quackster register), deferred behind the E.7 comic-episodes retrofit (which must also resolve AIPE
   now that AIPE renders comics).
Not ARCH-SEP-5's: the font-infra unit (LLMaLS-HUD's TweetSpotlight bug, separate charter); the full AIPE
re-palette (separate charter); atmospherics STOP-gate; alias-delete; the `brand/pillarMaps.ts` deprecated
duplicate.

## F. Changelog
- **rev i — 2026-07-12:** Master RULED AIPE-comics scope = Option 1 (comic-cluster fills as one unit;
  full re-palette a separate charter; AIPE resolves comics, not fail-close). Recorded the delegated-
  brand-authoring vs fabrication distinction (apply the supplied Quackster palette = authorized; invent
  an unanswered slot = escalate). Banked REBASE-COORD-SOW-01 rebase-awareness (SEAM-2 rebases last/at-a-
  pause; `e860e2d7` is a valid pause; ARCH-SEP-5 checks `MAIN_FONT` + content-addresses origin/main
  before building) — the one thing rev-g's handoff predated. Amends ARCH-SEP-5's charter to the decided
  state. Supersedes rev-h.
