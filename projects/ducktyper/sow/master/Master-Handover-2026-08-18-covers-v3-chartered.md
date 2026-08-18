---
sow: master
project: ducktyper
rev: handover
n: 100
schema_rev: 17
created: 2026-08-18
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session 2026-08-18: 'we will start this in a fresh
  session, provide everything such that your successor can get started'"
resolved_by:
---

# Master Handover — 2026-08-18, covers v3 chartered, ready for phase-1 dispatch

## 0 — where everything actually is, right now (all independently re-verified before
writing this, not trusted from memory)

**`ducktyper` main**: `53c0de81`, matches `origin/main` exactly. Working tree clean. Only
one local branch (`main`), only one worktree (`main`'s own). No stray branches, no
orphaned worktree directories — the operator's own `rm -rf` cleanup from earlier this
session (the two dead `ducktyper-animated-variants`/`ducktyper-props` directories, plus
the two doctrine-violating repo-tree render directories, `renders/covers-full-corpus-v1`
and `renders/composition-canvas`) is confirmed done; none of the four exist any more.

**`org` (sows repo)**: `a875414`, matches `origin/main` exactly. Working tree clean except
three untracked files belonging to OTHER concurrent sessions on this shared path
(`.master-scratch/`, a `dep-lint` SOW, an `llmals-hud` SOW) — not yours, do not touch them,
do not `git add -A`.

**No agents running.** `ListAgents` checked immediately before writing this: 3 peer
interactive sessions visible (`zero-employee-c9`, `zeocore-pypi-release-prep`, `org-83`),
all idle, none doing covers work.

## 1 — the actual state of the covers arc, compressed (read the real rulings for detail)

Five rulings, each superseding or extending the last — **RULING-300 is current and
binding; do not re-litigate 290/293/294/295/297/299**:

- RULING-290→293→294→295→297: the full v1→v2 arc (hand-authored collisions → slot
  redesign, rejected → "one grammar four dialects," rejected → **RULING-297, "a cover is
  a frame, not a form"**, the current base architecture: covers render through the SAME
  `compile()`/renderer pipeline episodes use, no standalone cover renderer, no glyph
  library, chrome at full weight, a feed-distance gate as the real anti-sameness
  mechanism). Landed via covers-SOW-13 (`7614c918`) + covers-SOW-14
  (`53c0de81`, merged by the outgoing Master of the PRIOR session, operator-approved on a
  real 20/65 batch grid — RULING-299).
- **covers-SOW-15** (this session): ran the full real 65-episode corpus through the
  merged pipeline. Real tally: **22/65 accepted, 3/65 exhausted retries, 40/65 skipped**
  (no authored `cover.displayTitle` — a real, pre-existing, unfixed content gap, unchanged
  since covers-SOW-14). Grid + all individual renders + `rejections.log` are at
  `/Users/rodbot/Documents/SA_Media/renders/covers-full-corpus-v1/` — **NOT** in the repo
  tree (see §2, a real doctrine violation this session found and fixed).
- **RULING-300 (CURRENT, binding)**: the operator viewed that real grid directly and gave
  a specific, mixed, actionable review — reproduced in full in RULING-300 §2 because the
  exact episode numbers and exact causes are what make it actionable; do not work from a
  paraphrase. Five named problems, priority-ordered:
  1. **Blurred-pixel field** (947, 902, 903, 917, 937, 962) — reads as a broken render,
     not a design choice. Highest-impact fix: vectorize into flat posterized bands
     (risograph/paper-collage read), not a Gaussian blur.
  2. **Empty void in colour** (919, 953, 001, 909, 912, 903) — scene-hero without a real
     staged scene. Rule chartered: scene-hero requires a real world set with props, or it
     falls back to face-hero. Never small-character-on-bare-gradient.
  3. **Boxed atmospherics panel** (910, 900, 925, 940, 981) — reads as a debug UI card.
     Full-bleed or not at all. (Fixed by construction once #1 lands — a vectorized
     full-bleed paint has no panel to box.)
  4. **Relevance-blind variant selection** (947 "music picked by facts" → trophy; 953
     "where the audience leaves" → jetpack) — the feed-gate optimizes distance with zero
     tie to what the episode is about. Chartered: tag ~50 variants + ~40 episode topics,
     relevance first, diversity (DPP) second, never override relevance.
  5. **Title collides with character** (947, 903, 912) — an occupancy problem the system
     already has the concept for (badgeReserve-style), not yet applied between title and
     character.
  - The named bar: **episode 939** ("would this sit next to Kurzgesagt without
    embarrassment? 939 yes, 947 no. Aim every cover at 939.") — re-render 939 after every
    phase and confirm it does not regress. That is the single fastest sanity check.

## 2 — a real doctrine violation this session found, corrected, and closed permanently
in RULING-300 §1 — READ THIS BEFORE RUNNING ANY COVERS BATCH

`render-cover-batch.mjs`'s `--out` defaulted to (or was invoked with) a repo-relative
path, writing 62MB of real render output directly into `ducktyper/renders/` as ordinary
working-tree files. **This repo's own standing doctrine is that ALL render output goes
through `$SA_MEDIA_ROOT`, never into the repo tree** (stated explicitly in
`packages/office-hours-scenes/README.md`, and followed by every other render target in
the root `Makefile` — `link-compiled`/`link-music`/`link-fonts`/`link-sfx` symlinks,
`generated/covers`, `renders/comics/...`). The operator caught this live and it was
corrected in-session: the render was relocated to `SA_Media/renders/covers-full-corpus-v1/`
(verified byte-identical, not just copied and trusted), and a SEPARATE, OLDER instance of
the exact same violation (`renders/composition-canvas/` — pre-existing, not from this
session) was found in the same pass and merged into `SA_Media` (5 repo-only files, none
overwritten). Both repo-tree copies are now deleted (operator's own `rm -rf`, confirmed
gone as of this handover).

**This is now item 0 of covers-SOW-16** (§3 below) — the script itself still needs its
`--out` default fixed to route into `$SA_MEDIA_ROOT` by construction, or the exact same
mistake recurs on the very next full-corpus run. Do not run `render-cover-batch.mjs`
again with a repo-relative `--out` before this is fixed.

## 3 — THE IMMEDIATE NEXT ACT: covers v3, phase 1, not yet dispatched to a stream

**Chartered, filed, pushed. Not started.** Read in this exact order:

1. `projects/ducktyper/ruling/RULING-297-covers-v2-a-cover-is-a-frame-not-a-form.md` —
   the binding base architecture.
2. `projects/ducktyper/sow/covers/Charter-cover-system-v2-frame-not-form.md` — the
   original proposal RULING-297 was built from (filed retroactively this session after
   the operator supplied the original text; a real citation gap the v3 proposal's own
   "extends cover-system-v2.md" reference pointed at nothing on disk until this). Read
   for context; where it and RULING-297 differ, RULING-297 wins.
3. `projects/ducktyper/ruling/RULING-299-covers-v2-archetypes-and-batch-merged-operator-approved.md`
   — the merge + sequencing-gate context (3-repo-split, profrodai — both cleared, neither
   reopened by this handover).
4. `projects/ducktyper/ruling/RULING-300-covers-v3-vectorize-the-field-gate-the-void-relevance-over-distance.md`
   — THIS session's own ruling. Full operator review, the 5 problems, the binding
   priority order (§4: field vectorization → saliency layout → relevance+DPP gate, EACH
   PHASE GATED ON A REAL RENDER BEFORE THE NEXT STARTS — do not reorder, do not bundle).
5. `projects/ducktyper/sow/covers/covers-v3-technical-proposal.md` — the full technical
   spec (pseudocode, math, test lists) for all 3 phases, operator-authored, preserved
   verbatim. Reconcile its sketched file paths (`packages/motion/src/field/`,
   `packages/core/src/layout/`, `packages/cover/src/gate/` — note `packages/cover`
   singular does not exist, the real package is `packages/covers` plural) against the
   repo's real module boundaries as established by covers-SOW-14
   (`@sa/covers/coverFrame`'s `dominantHue.ts`/`titleFit.ts`/`texture.ts` precedent) —
   do not follow the sketch blindly if it conflicts.
6. `projects/ducktyper/sow/covers/covers-SOW-16-v3-chartered-field-vectorization-first.md`
   — the actual dispatch document. **Scope: phase 1 ONLY** (field vectorization) plus
   item 0 (the `$SA_MEDIA_ROOT` script fix from §2 above). Do not scope-creep into phase
   2/3 in the same stream.

**What to do**: dispatch a `zeo-stream` agent against covers-SOW-16. Cut a fresh worktree
off current `main` (`53c0de81`, confirmed current as of this handover — re-fetch and
re-confirm before cutting, per standing discipline). The stream's own acceptance gate
(RULING-300 §5, restated in covers-SOW-16 §4) is a real render viewed directly — old
pixel background vs new vectorized background, same seed, side by side — plus episode 939
re-rendered and confirmed not regressed, plus one of the five Problem-3 episodes
re-rendered and confirmed the boxed-panel read is gone, plus a fresh full-corpus batch
grid (through the now-fixed, `$SA_MEDIA_ROOT`-routed script) for the next operator
eye-verdict. **That eye-verdict is operator-judged, not self-certifiable by any stream or
by Master** — same discipline as every prior covers ruling this whole arc.

## 4 — other threads, unchanged from the prior handover, still true

- **3-repo-split (RULING-291)**: sequencing gate CLEARED as of RULING-299 (covers landed
  + got a real eye-verdict). Starting the split itself is still a separate, undispatched
  act — this handover does not start it, and nothing about covers v3 reopens the gate.
- **profrodai outro/chrome** (`PROFROD-SITE-SOW-4`): same gate, same clearance. Also
  likely a real 5th "archetype dialect" of the cover grammar once v3 settles — don't
  design it in isolation from v3's own relevance-tagging work (phase 3).
- **Rename (RULING-296)**: DONE, merged, tagged, unrelated to any of the above.
- **font-infra**: DONE, merged, tagged, unrelated.

## 5 — standing operational discipline (do not relearn any of this the hard way —
everything below was true in the last handover and stayed true this session)

- **Master spawns, never executes stream work.** Use `zeo-stream` agents.
- **Merge ritual** (when covers v3 phase 1 is ready to land): rebase onto origin/main →
  gate 4x (`make hygiene-check`, `npm run typecheck`, `make lint-ci`, `make test`) in the
  stream's own worktree → merge `--no-ff` from the main-holding tree → gate 4x again on
  merged main → push → archive-tag (`archive/integrated/<name>`) and push the tag.
- **`--no-verify` is banned, no exceptions.**
- **A textual claim is never enough — view the actual rendered output.** This whole
  session's own covers-v3 charter exists BECAUSE the operator did exactly this against a
  real grid Master and a stream had already gates-green-approved on paper.
- **ALL render output goes through `$SA_MEDIA_ROOT`, never the repo tree.** New this
  session, binding, repeated because it was violated once already (§2 above). Before
  running ANY render script for the first time, confirm where its output actually lands.
- **`rm -rf` is denied to Master/stream even under bypass, correctly** — always was, still
  is. Hand irreversible deletions to the operator with the exact command, verified-safe
  first (content relocated/preserved, confirmed byte-identical where relevant).
- **The `org` checkout is a SHARED path** — at minimum this session and peer governance
  sessions write to it directly. Before any commit there: `git fetch origin main` +
  compare HEAD/origin immediately before staging, explicit pathspec on every `git add`/
  `git commit`, never `-A` or a bare `git commit`. This session hit a real (harmless) case
  of this mid-session — a previous stream's own commit had landed locally but never got
  pushed; caught by the fetch-and-compare step, not assumed either way.
- **A known flaky test**: `packages/studio/tests/unit/postiz-watcher.test.ts`'s
  "independent folders" case times out under heavy concurrent session load, passes in
  isolation. Re-run once before treating it as a real regression.

## 6 — what's actively running as of this handover

`ListAgents` checked immediately before writing this section: 3 peer interactive sessions,
all idle, none doing covers or ducktyper work. Nothing to hand off mid-flight.

— ducktyper Master (AGENT, RULING-206), 2026-08-18
