---
sow: session-handover-2026-08-21
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 6a84648d
requested_by: "operator, live in-session 2026-08-21: 'we will start a new
  session, provide the handover sow for your successor, make sure to make
  clear what is still not started, what is done, what is pending, etc'"
resolved_by: null
done_when: "N/A -- this filing's own job is to exist as the successor's
  entry point, not to close a work item."
restaufwand: 6   # (1) rasa-episode final re-verify, dispatched, in flight
  # at filing time; (2) RULING-343 items 1/2/3/5 (narration-clock,
  # screens/retirement, demo layer), fully recon'd, zero code shipped;
  # (3) SVG asset storage architecture -- Sparring-endorsed with 2
  # blocking conditions, zero implementation started; (4) episode
  # renderer restaufwand named by RULING-342's own build stream (wall-
  # board info prop, world density, chip-occupancy two-flip-candidates
  # gap, full bakeBubble/solveSlide adoption); (5) MainScene169/
  # MainScene11 safe-area coverage, not exercised by the confirmed
  # defect but structurally unprotected; (6) dt ship has no --brand flag
  # on any surface
next_three_acts:
  - "Check on stream `rasa-episode` (dispatched by this seat just before
     this filing, background agent, chain `projects/ducktyper/sow/rasa-
     episode/`). It was BLOCKED at its own SOW-19 waiting on the whisper-
     bubble-text fix, which merged to main at `f2a96b1b` shortly before
     this filing. Re-dispatched to rebase, re-render episode 004 fully,
     redo its own thorough 24-frame check, and file a closing SOW. If it
     has already reported back by the time you read this: independently
     re-verify against real rendered bytes (view stills directly, do not
     trust the SOW's prose alone) before merging its branch -- same
     discipline as every merge this session. If it has not reported back:
     check its worktree state directly
     (`ducktyper-worktrees/rasa-episode`) and its own SOW chain before
     assuming it is still working; a stalled or crashed background agent
     looks identical to a slow one from the outside."
  - "RULING-343 items 1/2/3/5 (narration-as-clock, screens/retirement +
     12% ink budget, the demo layer) remain fully real, fully recon'd
     (file:line-grounded, `rasa-hud-SOW-2`'s own resume pointer), and
     completely unbuilt. Only the priority-zero incident fix (item 0) and
     the brand-flag/safe-area work (this session's own final merge,
     folding in item 4/character-stage-slot as already-satisfied) have
     shipped. This is real, multi-session subsystem work -- read
     `RULING-343` in full and `rasa-hud-SOW-2`'s own recon before
     chartering a dispatch."
  - "The SVG asset storage architecture proposal
     (`CAST-ART-STORAGE-ARCHITECTURE-PROPOSAL-2026-08-21.md`) was
     endorsed by Sparring with two blocking conditions (replication-
     before-deletion tooling, a dangling-blob doctor check) plus a
     symlink-bundler pilot requirement before any real migration batch --
     none of that follow-up implementation has been chartered as a
     dispatch yet. Read `SPARRING-REVIEW-CAST-ART-STORAGE-2026-08-21.md`
     in full, and this session's own asset-count correction
     (`rasa-hud-SOW-3`: true counts are 78/27/4, not the proposal's
     stale 75) before starting."
ledger:
  - claim: five-pending-streams-merged-gated-pushed
    state: SHIPPED
    commit: "ducktyper@6a84648d (final); intermediate merges at
      8099e76c, 2edc1046, dd61f43a, f2a96b1b"
    check: "All five streams that were in-flight at this session's own
      compaction boundary reported back, were independently re-verified
      by this seat against real bytes (not trusted from their own SOWs
      alone), and merged one at a time with a full dt verify gate on
      main between each merge and each push -- never stacked. Full
      detail per-stream below in 'What shipped this session, in detail'.
      `git log --oneline -1 origin/main` confirmed matching local HEAD
      after every push, not assumed from a background task's own
      'completed' status (one push genuinely failed on a flaky test and
      was correctly not retried blind -- see the process note below)."
    gate: "dt verify, run directly by this seat in each stream's own
      worktree before merge, then again on main before each push --
      never merged or pushed on a stream's own claimed-green report
      alone"
  - claim: two-stale-eslint-cache-false-alarms-diagnosed-not-worked-around
    state: FINDING
    commit: "N/A -- a process finding, not a code change"
    check: "Twice this session (main after the comic-slides-carousel-
      cover merge, and independently inside the episode-whisper-bubble-
      text-fix and hud-shorts-brand-and-safearea worktrees after
      rebasing), `dt verify` failed with 14 @typescript-eslint/no-unsafe-*
      errors in packages/covers/src/protocolCarousel/assembleCarouselPdf.ts
      -- a file none of those streams touched. Each time, traced to the
      SAME real, reproducible mechanism rather than assumed as a trunk
      defect or worked around: a fresh dependency (pdf-lib, added by the
      carousel-cover merge) was never installed via `npm install` after
      the local checkout/worktree rebased onto a commit that added it to
      package-lock.json, and a stale node_modules/.cache/eslint file
      compounded it even after installing. Fixed each time with `npm
      install` (root) + invalidating the eslint cache; `dt verify` then
      passed clean with zero exceptions needed. Two independent stream
      agents (hud-incident-ingress-trace's sibling and hud-shorts-brand-
      and-safearea) hit and correctly self-diagnosed the identical
      pattern before reporting back, rather than filing a false 'trunk is
      broken' claim -- named here so a future session recognizes the
      signature immediately (14 unsafe-* errors in exactly that file,
      right after a rebase) instead of re-deriving it from scratch."
    gate: "reproduced independently by this seat (not just cited from a
      stream's own report) via direct npm install + eslint cache
      inspection, twice"
  - claim: one-real-flaky-test-diagnosed-not-blindly-retried
    state: FINDING
    commit: "N/A -- a process finding, not a code change"
    check: "A `git push origin main` attempt failed on a real pre-push
      hook test failure (tests/unit/postiz-watcher.test.ts, 'no ready
      event within 3000ms' -- a filesystem-watcher test racing a fixed
      timeout). Rather than retry blindly, ran the single test file in
      isolation three times (3/3 clean) to confirm non-determinism before
      retrying the real push, which then succeeded. Same flake CLASS the
      hud-incident-ingress-trace SOW had already independently documented
      for a different file (castCoverage.test.ts) earlier the same
      session -- a k-means/fs-watcher fixture racing a tight timeout
      under concurrent machine load from multiple simultaneous streams,
      not a real regression either time."
    gate: "isolated re-run, 3x, before accepting the non-determinism
      hypothesis and retrying"
  - claim: rasa-episode-blocker-fix-verified-and-merged
    state: SHIPPED
    commit: "ducktyper@f2a96b1b"
    check: "The whisper-bubble-empty-text defect rasa-episode's own
      thorough 24-frame check found (not a sample) is fixed: a pure CSS
      stacking-order bug in packages/comic-primitives/src/SpeechBubble.tsx's
      WhisperBubble (its text <p> had no position/z-index, so its sibling
      OrganicBubbleBody SVG painted over it). Fixed with two CSS
      properties. Independently verified by this seat before merge: ran
      `make verify-whisper-bubble-text` directly (self-proof OK,
      present=0.1676 absent=0.0050 floor=0.02, matching the stream's own
      numbers exactly); manually reverted the fix and confirmed the
      check genuinely fails (FATAL, exit 2, real measured 0.0000) before
      restoring it -- proved the regression test has real teeth, not
      cosmetic; ran dt verify directly. rasa-episode itself has been
      re-dispatched (see next_three_acts) to do its own full re-render
      and 24-frame re-check on top of this fix -- NOT yet independently
      confirmed end-to-end on the real episode, only on the isolated
      probe fixture and the underlying component fix."
    gate: "make verify-whisper-bubble-text + manual revert-and-confirm-
      fail + dt verify, all run directly by this seat"
  - claim: operators-three-direct-instructions-all-shipped
    state: SHIPPED
    commit: "8099e76c (vertical default), 2edc1046 (cover+outro+PDF),
      6a84648d (brand flag + safe-area)"
    check: "(1) 'we should rend huds vertical by default' -- dt hud-
      render's --format default changed from all to 9x16 (--format=all
      remains available as an explicit opt-in, not removed).
      (2) 'comic slides must always render a cover... an outro last
      page... a pdf with all pages' -- all three shipped: a cover (S0)
      reusing the protocol's own coverPoses selection mechanism (a real,
      documented design fork away from the ruling's own selectCover
      pseudocode, which was built for a different product), an outro
      slide reusing existing OutroSlide/BrandOutro machinery unmodified,
      and a combined multi-page PDF (pdf-lib, post-hoc assembly from
      already-rendered PNG bytes) alongside the existing individual PNGs.
      (3) 'the hud is still broken, it rendered for zeroemployeeorg and
      not for profrod, the text is bleeding' -- a real --brand flag now
      exists on dt hud-render/hud-still (the underlying brand-descriptor
      resolution was already correct throughout hud-sm-shorts; the gap
      was purely that the CLI layer never threaded the flag through), and
      a new safe-area fit-check (packages/hud-sm-shorts/src/brand/
      safeArea.ts) fixes the confirmed top-clipping and character-text
      collision, plus a real prerequisite bug found and fixed along the
      way (4:5 renders were silently using 9:16's own type scale and
      band geometry)."
    gate: "each independently re-verified against real rendered
      bytes/frames by this seat before merge -- see 'What shipped this
      session, in detail' below for the specific frames viewed"
---

# SOW — session-handover-2026-08-21, Rev 1 (successor briefing)

## Read this first if you are the successor session

This filing is the entry point. It supersedes nothing (this is the first
`session-handover-2026-08-21` filing) but continues directly from
`session-handover-2026-08-20-SOW-2`, whose own three still-open items
(fallback-pose-vocabulary, Quackster's F1 collision, `RULING-316` §5/§6)
were **not touched by this session** and remain exactly as that filing
left them — read it if picking one of those up.

## Where things stand, in one paragraph

`ducktyper@main` is at `6a84648d`, clean, gated, pushed, matching origin
exactly (confirmed by direct fetch immediately before this filing). Five
streams that were in-flight when this session's context was compacted
have all reported back, been independently re-verified against real
rendered bytes (not trusted from their own SOWs alone), and merged one at
a time with a full `dt verify` gate between each merge and each push. All
three of the operator's direct, concrete instructions this session (HUD
vertical-default, comic-slides cover+outro+PDF, HUD brand-flag+safe-area)
are shipped and merged. One more stream (`rasa-episode`, doing its own
final full re-render + 24-frame re-check now that its blocker is fixed)
was dispatched moments before this filing and has **not yet reported
back** — check on it first. Several large, real, multi-session bodies of
work remain fully recon'd but entirely unbuilt: RULING-343 items 1/2/3/5
(the HUD content-engine rebuild), the SVG asset storage architecture
migration, and assorted smaller restaufwand named honestly by their own
build streams. None of this was hidden or smoothed over — see below.

## What shipped this session, in detail

### 1. `hud-default-vertical-format` — `ducktyper@8099e76c`

`dt hud-render`'s `--format` default changed from `all` to `9x16` across
four independent hardcoded sites (CLI runtime fallback, CLI declared
default, `dt ship --surface=hud`'s own fallback, both relevant Makefile
targets). `--format=all` remains a real, working explicit opt-in.
Verified: real `--format [default: 9x16]` in `dt help hud-render`, clean
diff, `dt verify` green.

### 2. `comic-slides-carousel-cover` — `ducktyper@2edc1046`

RULING-341 §4's carousel cover, plus a real mid-dispatch scope addition
(outro slide + PDF export) folded into the same stream. Three real bugs
found and fixed by the stream via direct render, not assumed: wrong
cover character (content-collections silently reorders
`protocol.characters[]`; fixed to read the deck's own structural
opening-speaker signal instead), a `THE FILE` badge clipping its own
trailing digit (a glyph-width safety-factor gap), and a fully blank outro
render (a `frame: opts.frame ?? 0` driver default silently defeating an
in-browser fallback since `0` is not `null`/`undefined`).

Independently re-verified by this seat before merge, against real bytes:
viewed the S0 cover and S9 outro PNGs directly for both zero-employee and
profrod brands (correct chrome, no clipping, correct brand strings,
correct opening character); confirmed the render manifest's
`requestedBrand === resolvedBrand`; independently re-verified the 10-page
PDF two separate ways — a macOS `qlmanage` thumbnail (an independent
renderer from the code under test, matching the S0 cover exactly) and a
fresh `pdf-lib` reload confirming 10 pages at 810×810pt = 1080×1080px,
matching the PNGs' own real pixel size.

### 3. `hud-incident-ingress-trace` — `ducktyper@dd61f43a`

Answers Sparring's `SPARRING-URGENT-OFF-CATALOG-IMAGE-2026-08-21` four-
demand follow-up on the (already root-caused and fixed, prior session
phase) marriage-proposal brand-safety incident. Traced the exact ingress
path for the specific incident post (a second, independent structural
gap beyond the original root cause: `ToolOfTheDay.tsx` never even
forwards `relevanceTags` to `VideoShell`, so even a hand-authored tag
could never have reached the byline for this format). Swept all 89
content files (zero second instance of the incident's defect class
found). Built and proved a real closed-catalog content-lint gate
(`Z031`–`Z034`, plus a `Z030` extension and a new `PROP_IDS` catalog
where none existed before). Resolved a real asset-count discrepancy
across three prior filings — true counts are 78/27/4 (profrod/mator/
quackster), not any of the three previously-cited numbers (75, 76, 77) —
mechanism found: an SVG-only filter was silently dropping two real
tracked `.png` files unique to profrod's asset directory.

Independently re-verified by this seat before merge: ran
`npm test -w @sa/content-lint` directly (24/24, matching); ran the CLI
directly against two off-catalog fixtures myself (real exit 1, correct
Zxxx codes); swept the full 89-file corpus through the gate myself (zero
false positives); independently re-derived the asset-count correction
from scratch via `git ls-tree`/`ls-files` across the exact fix commit
(matched exactly).

### 4. `episode-whisper-bubble-text-fix` — `ducktyper@f2a96b1b`

See the ledger's own `rasa-episode-blocker-fix-verified-and-merged`
claim above for the fix and this seat's own verification.

### 5. `hud-shorts-brand-and-safearea` — `ducktyper@6a84648d`

See the ledger's own `operators-three-direct-instructions-all-shipped`
claim above (item 3) for the fix. This seat independently triggered a
**completely fresh** `--brand=profrod` render (not reusing the stream's
own cited render paths), extracted 23 real frames via `ffmpeg` at 1fps,
and viewed title/body/CTA frames directly — confirmed correct branding
throughout, zero text clipping, zero character-text collision. One frame
this seat initially flagged as a clipped CTA ("More agent-architecture
notes in the ser—") turned out to be a mid-transition sample (a star
icon animating in); the adjacent settled frames showed the full sentence
cleanly. Named here as a real self-correction, not smoothed over: sample
more than one frame around any suspicious finding before concluding a
render is broken. Also independently extracted and viewed the 4:5
render, confirming the routing-bug fix (4:5 was silently reusing 9:16's
own type scale and band geometry before this fix) holds on real bytes.

## A process pattern worth naming explicitly for the successor

**Rebase before merge, every time, even when a stream's own SOW claims
`dt verify` is green.** Three of the five streams above were cut from a
base that predated one or more of the other four merges. Merging any of
them directly, unrebased, would have silently REVERTED already-landed
work — their own diffs against a stale base showed files like
`assembleCarouselPdf.ts` and `SpeechBubble.tsx`'s whisper fix as
deletions. Caught each time by diffing against `origin/main` (not the
stream's own claimed base) immediately before merging, then rebasing
locally and re-diffing to confirm the reduced diff was exactly the
stream's own real, scoped work. The rebased branch could not always be
pushed back to the remote stream branch (force-push is correctly denied
to this seat — an operator act, not Master's) — merged directly from the
local rebase instead in those cases, which is fine since the remote
stream branch is never merged from again afterward.

## What's genuinely open — not started, real, sized

1. **`RULING-343` items 1/2/3/5** — narration-as-clock (VO required,
   forced timing alignment), a real `Screen` unit with retirement and a
   12% ink-coverage budget, and the demo layer (`file-tree`/`terminal`/
   `chat`/`diagram` as the visual anchor replacing prose). Fully recon'd
   with file:line evidence (`rasa-hud-SOW-2`'s own resume pointer names
   an 8,525-line package with real gaps at every item, zero shallow
   implementation attempted) but **zero code shipped for any of these
   four items.** Item 0 (the incident fix) and item 4 (character stage
   slot, confirmed already satisfied by `BylinePortrait.tsx`'s existing
   reserved-slot design, extended this session by the safe-area work) are
   the only parts of this ruling actually done.
2. **SVG asset storage architecture** — Sparring endorsed the migration
   proposal with two blocking conditions (replication-before-deletion
   tooling must exist before any deletion; a dangling-blob doctor check)
   plus a symlink-bundler pilot requirement before any real migration
   batch runs. None of that follow-up implementation is chartered as a
   dispatch yet. Read `CAST-ART-STORAGE-ARCHITECTURE-PROPOSAL-2026-08-21.md`
   and `SPARRING-REVIEW-CAST-ART-STORAGE-2026-08-21.md` in full, and use
   this session's own corrected counts (78/27/4) rather than either
   filing's own stale numbers.
3. **Episode-renderer restaufwand**, named honestly by `RULING-342`'s
   own build stream and untouched since: the wall-board info prop, world
   density work, the chip-occupancy two-flip-candidates-occupied gap
   (confirmed non-blocking by `rasa-episode`'s own check, not fixed),
   and full `bakeBubble`/`solveSlide` adoption across the shared bubble
   engine.
4. **`MainScene169`/`MainScene11`** (16x9/1x1 HUD layouts) were not
   given the new safe-area fit-check — not exercised by the confirmed
   defect, read clean on direct inspection this session, but have no
   structural protection against a future post whose content grows long
   enough to overflow them.
5. **`dt ship` has no `--brand` flag on any surface** (`--surface=hud`
   or `--surface=comic-slides`) — a small, real, pre-existing gap named
   by more than one stream this session, never chartered as its own fix.
6. **`rasa-episode`'s own final re-verification** — dispatched moments
   before this filing, not yet reported back. See `next_three_acts`.

## Repo state, for orientation

- **`ducktyper`**: `main` at `6a84648d`, clean, matches `origin/main`
  exactly (fetched and confirmed immediately before this filing). Many
  stream worktrees and branches still exist locally
  (`ducktyper-worktrees/*`, `stream/*` in `git branch`) — all of the five
  merged this session are safe to prune; several others
  (`comic-slides-chrome-v2`, `comic-slides-panel-solver`,
  `comic-slides-tail-mirror-style`, `cast-art-pipeline*`,
  `narrative-author-*`, `nebius-provider-fix`, `hud-shorts-content-
  engine`, `episode-shared-bubble-engine`, `animated-variants-still-fix`)
  are FROM EARLIER SESSION PHASES already merged to main in prior
  commits — confirm each is genuinely fully merged (`git merge-base
  --is-ancestor <branch> main`) before deleting, per this repo's own
  branch-cleanup precedent (`branch-cleanup-2026-08-20-SOW-1`), rather
  than assuming from the name. `rasa-comic-slides`, `rasa-hud`, and
  `rasa-episode` are this session's own live content-authoring chains —
  `rasa-episode`'s worktree is actively in use by the just-dispatched
  stream, do not touch it.
- **`org`**: `main` at `18fab33` locally, matches `origin/main` (fetched
  and confirmed). **Two untracked files and one untracked directory
  exist in this checkout that are NOT this seat's own work** —
  `projects/ducktyper/sow/dep-lint/DEP-LINT-SOW-04-...md`,
  `projects/ducktyper/sow/llmals/llmals-hud-SOW-60-...md`, and
  `projects/zeocore/` (a whole separate project namespace). No git
  history exists for any of them — they belong to a concurrent session
  sharing this same corpus checkout (`org-2d`/`org-67`/`org-83`/etc. per
  `ListAgents` were all live during this session). Do not stage, commit,
  or delete them; they are not yours to dispose of.
- **`RULING-344`** (agent-alignment) landed on org main during this
  session from a different seat, not this one — not read in depth by
  this seat, worth a look if agent-alignment/doctrine questions come up.

## Channel audit

All decisions this session are filed in their own SOW/ruling chains —
this filing is the entry point, not a substitute for reading them. No
side-channel chat decisions. The operator's three direct instructions
this session (HUD vertical-default, comic-slides cover+outro+PDF, HUD
brand-flag+safe-area) are fully executed; the operator's fourth
instruction ("all this needs sows to document... start a new session")
is what this filing itself fulfills.

— DUCKTYPER Master, 2026-08-21
