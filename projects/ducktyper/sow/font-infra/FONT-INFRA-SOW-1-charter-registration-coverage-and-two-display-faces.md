---
sow: font-infra
project: ducktyper
rev: a
n: 1
schema_rev: 16
created: 2026-07-31
updated: 2026-07-31
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/worktrees/assets
branch: feat/asset-additions
last_host: ENG-UK-0006
last_head_sow_repo: 172ca74
last_head_work_repo: dedd4810
issue_first: true
ledger:
  - claim: the-barrier-EXISTS-and-is-well-built-the-defect-is-COVERAGE
    state: FINDING
    commit: ducktyper@dedd4810
    check: "packages/comic-episodes/src/BrandFont.tsx is a delayRender/continueRender-gated FontFace registration for Space Grotesk with documented graceful-degrade ('a missing font must NEVER hang the render'), mounted INSIDE EpisodeComposition (a sibling of <Composition> would only run in studio). Its own header calls itself 'a REPO-WIDE render-infra fix'. So the finding is NOT 'no barrier exists' (DT-FONT-BARRIER-RECON-166 [1] widened: 5 files use delayRender/continueRender) — it is that the barrier is mounted in ONE place."
  - claim: coverage-is-episode-renders-only-HUD-cards-render-unregistered
    state: FINDING
    commit: ducktyper@dedd4810
    check: "grep BrandFont|MonoFont across packages: mounted ONLY at comic-episodes/src/EpisodeComposition.tsx:103-105. hud-sm-shorts/src/root.tsx:65 registers its own <Composition> outside that tree. Corroborating: hud-sm-shorts/src/templates/TweetSpotlight.tsx:50 carries an in-component loader commented 'matching comic-episodes/BrandFont' — the pattern was COPIED because the shared one does not reach there (DT-BARRIER-COVERAGE-168 [1][2])."
  - claim: Source-Serif-4-is-PREFERRED-13-times-and-REGISTERED-NOWHERE
    state: FINDING
    commit: ducktyper@dedd4810
    check: "grep -rhoE of the four face names across packages: 'Space Grotesk' 21 (registered by BrandFont), 'JetBrains Mono' 6 (registered by MonoFont), 'Source Serif 4' 13 (registered by NOTHING), 'Fraunces' 0. fonts.serif names Source Serif 4; every serif surface has been silently resolving to Georgia/system-serif. Passes every computational gate; reaches the operator's eyes as 'slightly wrong', never as an error (DT-BARRIER-COVERAGE-168 [3])."
  - claim: the-fonts-token-cannot-express-two-display-faces
    state: FINDING
    commit: ducktyper@dedd4810
    check: "packages/brand/src/fonts.ts:4 is a 4-slot const (display/serif/mono + an 'animated-comic' alias resolving to the SAME Space Grotesk stack). The brand descriptor's fonts is a three-slot z.strictObject (display/serif/mono) per the PROFROD Master's referral item 7 at brand-descriptor/src/schema.ts:142-160. Prof Rod requires Space Grotesk for SHOW surfaces AND Fraunces for TEACHING surfaces (profrodai brand/PROFROD-VISUAL-IDENTITY-v1.md §3, exclusive). Neither structure can say that."
  - claim: neither-live-feTurbulence-carries-an-explicit-seed
    state: FINDING
    commit: ducktyper@dedd4810
    check: "packages/brand/src/primitives/NoiseOverlay.tsx:74 and packages/comic-primitives/src/NarrativeStage.tsx:263 both omit seed=. Sparring's precision note holds: they default to seed=0, deterministic WITHIN a renderer version — so byte-identity has been certifying on a version-pinned accident rather than an explicit contract. Version drift is the live exposure (DT-FONT-BARRIER-DEPTH-167 [2])."
---

# FONT-INFRA SOW-1 — registration coverage, the two-display-face slot, and seed normalisation (CHARTER)

> **Created:** 2026-07-31 · **Status:** DESIGN. Three findings from three sources meet in ONE file
> (`packages/brand/src/fonts.ts` and its descriptor twin), so they are ONE charter, not three streams
> editing the same lines. ASCII-only.
> **Sources:** Sparring's recon completion (block SP-FONT-RECON-01) · the PROFROD Master's cross-lane
> referral item 7 (`profrodai/org` `projects/profrod-site/sow/master/MASTER-SOW-1-…`) ·
> this seat's verification DT-FONT-BARRIER-RECON-166 / -DEPTH-167 / -COVERAGE-168 at `dedd4810`.

## 0 — THE CORRECTION THAT SHAPES THIS CHARTER
Sparring's recon reported "NO BARRIER EXISTS" from a two-directory grep. Widened, **five files use
`delayRender`/`continueRender`**, and `BrandFont.tsx` is a correct, well-documented implementation of
exactly the mechanism the finding asks for. **The defect is coverage, not absence.** That makes this
charter smaller and lower-risk than the finding implies: **EXTEND a proven pattern, do not invent a
second one.** Copy-never-rebuild applies inside our own repo, not only to stream instruments.

The finding is not diminished — it is sharpened. A barrier that exists and is mounted in one place is
arguably worse than none, because the surfaces it does not reach look identical to the surfaces it
does, and nobody is looking.

## 1 — SCOPE (three tasks, one file at the centre)
**A. REGISTRATION COVERAGE.** `BrandFont`/`MonoFont` mount only at `EpisodeComposition.tsx:103-105`.
Every composition registered outside that tree — `hud-sm-shorts/src/root.tsx:65` at minimum — renders
with unregistered faces. Decide and implement ONE of:
  (a) a shared `<FontRegistry />` mounted by every composition root, or
  (b) hoisting the registration into a wrapper each root already uses.
`TweetSpotlight.tsx:50`'s in-component loader is the workaround that proves the need; it is REPLACED
by the shared path, not left beside it. **Add `Source Serif 4`** — preferred 13×, registered nowhere.

**B. THE TWO-DISPLAY-FACE SLOT.** `fonts.ts:4` and the descriptor's `fonts` `z.strictObject` both
carry `display`/`serif`/`mono`. A brand needing two display faces (Prof Rod: Space Grotesk for show,
Fraunces for teaching) cannot be expressed. The `"animated-comic"` alias already in `fonts.ts` is the
shape's own hint that one display slot was never enough. Propose the schema change; **do not land a
descriptor change unilaterally** — the descriptor is chartered work (`RULING-090` re-scoped it as a
future engine-product concern), so this task DELIVERS A PROPOSAL to the CONTRACT stream and
implements only the `fonts.ts` side that the render path needs now.

**C. SEED NORMALISATION.** `NoiseOverlay.tsx:74` and `NarrativeStage.tsx:263` omit `seed=`. Normalise
both to an explicit seed **before** any chalk-texture class arrives, so the determinism contract is
stated rather than inherited from a renderer default. Cheap now; a baseline-wide reset later.

## 2 — THE GATE
1. `make verify-full` green.
2. **The registration proof is BEHAVIOURAL, not presence:** a render of a HUD card and an episode
   still, with a face deliberately unavailable, must **fall back visibly and continue** — never hang,
   never silently substitute without the graceful-degrade path being the thing that ran. Presence of
   a `<FontRegistry />` import proves nothing (§14 behaviour-not-presence).
3. **Byte-identity re-certified after the seed change** — an explicit seed may shift baselines. That
   is expected and is the point; capture the new baseline deliberately rather than discovering drift.
4. **Operator eye-verdict on frames.** Every font finding here is a "looks slightly wrong" defect, so
   the render is the only verdict that closes it (§6).

## 3 — WHAT THIS DOES NOT DO
Does not build the descriptor (task B delivers a proposal). Does not touch brand VALUES — Prof Rod's
palette and faces are `profrodai`'s to specify, this lane's to make expressible. Does not add
Fraunces as an asset: the face is a brand instance (Directive 4 §1 — instances are tenant), so the
FILE arrives from the profrodai side; this charter makes the SLOT.

## 4 — WHY IT IS ONE STREAM
Tasks A and B both edit `packages/brand/src/fonts.ts`; A registers what B declares. Splitting them
puts two streams in one file with a sequencing dependency — the collision this org's merge queue
exists to avoid. C is included because it is two lines in files A already opens, and because the
chalk-texture class it protects is queued behind this work.

## 5 — RESUME POINTER
Next act: read `BrandFont.tsx` in full (it documents the pattern and its own scars), then enumerate
every composition root in the repo — the coverage set is that list, and §1A's fix is whichever of
(a)/(b) fits all of them.

## CHANNEL AUDIT
All findings filed here: yes. Every ledger claim binds to `ducktyper@dedd4810` with a re-runnable
check. Sparring's two named probes are answered in the ledger (seed: NEGATIVE, both instances;
`render-diagnostics/` EXISTS, so their INCONCLUSIVE label was correct and the exclusion-list question
is answerable — it is not this charter's).
