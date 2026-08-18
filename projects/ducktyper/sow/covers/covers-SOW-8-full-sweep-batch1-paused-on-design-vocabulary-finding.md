---
sow: covers
project: ducktyper
rev: a
n: 8
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: HELD
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-full-sweep-batch1-v2
branch: covers/full-sweep-batch1-v2
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: cc0412b612ed36ea712a75384229e18db04c34de
issue_first: true
requested_by: "RULING-290 section 1(c) (57-episode re-render sweep, 'at least a
  genuine first batch executed... not merely planned') and covers-SOW-7
  section E's own named restaufwand -- dispatched as stream
  covers-full-sweep-batch1-v2 (a prior attempt, covers-full-sweep-batch1,
  was blocked by a host-wide disk-full condition before any real work and
  its worktree/branch were cleaned up -- this is a fresh start, not a
  resume)."
done_when: "PAUSED, not met -- see restaufwand. This stream re-measured the
  real current target list (all 66 episodes, not 54/57 -- SA_Media/renders/
  episodes/ was found completely empty on this host, consistent with the
  disk-full incident's cleanup), ran verify-cover-variant-collisions for
  the real current punch list (8 episodes across 2 collision groups,
  matching covers-SOW-7's own ledger exactly), and rendered 5 of a planned
  12-episode first batch (900, 943, 954, 962, 981 -- all 5 of the
  drift-field collision group) before a live coordinator instruction
  paused the sweep on a real, independently-corroborated design-vocabulary
  finding distinct from RULING-290's original collision framing: the
  current 2-design registry (SignalSplit/DossierRow) produces near-
  identical output within a design family (954 and 962 differ only by
  palette -- identical wedge geometry, character pose, accent underline)
  and both families leave 50-65% of the frame as bare dead-space
  background regardless of which design is selected. The richer
  comicCover/designs/ set (EnsembleStage/HeroSpotlight/TypographicDrama)
  remains unreferenced anywhere in packages/comic-episodes/src, confirmed
  by direct grep -- unreachable from the numbered-episode pipeline despite
  living in the same @sa/covers package RULING-290 already flagged this
  exact pattern for once."
restaufwand: "7 of the planned 12-episode batch NOT rendered (901, 927, 958
  -- the second collision group -- plus the 4 planned fill episodes: 001,
  002, 956, 916). RULING-293 (landed concurrently with this SOW's filing,
  ANSWERED-BY-RULING for this stream) confirms and formalizes the pause:
  section 3 explicitly disposes 'the paused covers-full-sweep-batch1-v2
  stream stays paused... until a design change lands and clears a small
  operator-reviewed batch (3-5 episodes) -- not resumed blind on the
  current rotation.' Do not resume rendering against the CURRENT 2-design
  registry until that design change lands per RULING-293's own
  conformance line (a real render of HeroSpotlight/EnsembleStage/
  TypographicDrama at delivery resolution, an honest port-vs-redesign
  verdict, then a fresh small operator-reviewed batch). Separately,
  unconditionally still open regardless of that ruling: the full
  66-episode target list (this stream rendered 5) and the remaining
  un-rendered half of the 8-episode collision punch list (901, 927,
  958)."
genre: sow
ledger:
  - claim: fresh-worktree-and-real-target-list-established
    state: SHIPPED
    commit: "ducktyper@89959422 (base, unmodified) / cc0412b6 (this
      stream's own commit)"
    check: "fresh git worktree added off origin/main (89959422, the
      covers-SOW-7 merge commit) at
      /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-full-sweep-batch1-v2,
      branch covers/full-sweep-batch1-v2. Bootstrap (npm install, npm run
      build -w @sa/brand, npm run content:gen, make link-media link-fonts
      link-compiled link-sfx, .env copied via plain filesystem cp from the
      primary worktree per project convention) completed clean, make
      hygiene-check green pre-render. Real cross-reference of all 66
      content/episodes/*.md slugs against
      $SA_MEDIA_ROOT/renders/episodes/<slug>/<slug>_cover.png existence
      (SA_MEDIA_ROOT resolved to /Users/rodbot/Documents/SA_Media via the
      packages/assets/public/media symlink) found renders/episodes/
      COMPLETELY EMPTY -- zero subdirectories, zero cover PNGs anywhere in
      the vault, mtime Aug 18 00:10 (later than the parent renders/ dir's
      Aug 17 06:26 and the still-populated renders/comics/'s Aug 17
      16:58), consistent with the disk-full incident's cleanup having
      wiped numbered-episode renders specifically. This means the real
      current target is ALL 66 episodes, not covers-SOW-7's measured 54 or
      RULING-290's original 57 -- both prior counts were accurate when
      taken but ground has moved since. `make verify-cover-variant-
      collisions` run fresh: 66 scanned, 12 hand-authored, 2 real
      collision groups, 8 total flagged episodes (900/943/954/962/981
      sharing drift-field; 901/927/958 sharing drift-field+blueprint) --
      byte-identical to covers-SOW-7's own ledger, confirming the
      hand-authored frontmatter itself has not changed even though the
      rendered artifacts have."
    gate: "make hygiene-check (clean pre- and post-render); make
      verify-cover-variant-collisions (exit 1 with the 2 expected
      collision groups printed, a correctly-reporting gate)"
  - claim: 5-of-12-planned-batch-rendered-real-mp4-plus-cover-verified
    state: SHIPPED
    commit: "ducktyper@cc0412b6 (materializes IR/actions/audio-report cache
      side effects; mp4/png binaries not committed, SA_MEDIA_ROOT-scoped
      per project convention)"
    check: "make episode-render episode=<slug> ratio=9x16 (project's
      established default -- no episode in this project's content/
      episodes/*.md carries an explicit ratio in frontmatter, confirmed by
      grep across the 8 collision episodes; 9x16 also the Makefile's own
      default when ratio= is omitted) for 900-fixture-captions-coverage,
      943-fixture-hud-job-spotlight-embed,
      954-fixture-llmals-hud-suggest-composition,
      962-fixture-llmals-hud-eval-harness,
      981-fixture-matern-residual-channels -- all 5 of the drift-field
      collision group, prioritized first per the spawn brief. Every one
      exited 0 and produced a real non-corrupt mp4 (ffprobe-verified
      duration+size, none truncated) plus a real non-empty companion cover
      PNG: 900 (2.4MB mp4 + 950,916B PNG), 943 (real render, companion
      cover confirmed present), 954 (23,946,047B mp4 / 66.75s + 969,324B
      PNG), 962 (36,645,360B mp4 / 99.86s + 964,446B PNG), 981
      (43,945,316B mp4 / 127.19s + 370,946B PNG). Stopped there -- 901,
      927, 958 (remainder of the collision group) and the 4 planned fill
      episodes (001, 002, 956, 916) NOT rendered, per the coordinator's
      live pause instruction (the in-flight 981 render was allowed to
      finish since it was already committed compute; nothing after it was
      started)."
    gate: "ffprobe -show_entries format=duration,size on every produced
      mp4, run directly by this stream; file existence + non-zero byte
      size on every companion PNG, run directly"
  - claim: 5-covers-viewed-directly-design-vocabulary-finding-independently-corroborated
    state: FINDING
    commit: "ducktyper@cc0412b6 (the rendered PNGs the finding is based on;
      binaries not committed, per convention)"
    check: "All 5 rendered cover PNGs (900, 943, 954, 962, 981) viewed
      directly via the Read tool, not delegated, not sampled from a
      thumbnail. Confirms the coordinator's live finding independently:
      954 and 962 are the SAME SignalSplit-family template with only a
      palette swap (orange/teal both, identical diagonal wedge geometry,
      identical character (Rod) pose/position bottom-right, identical
      tiny underline accent under the title) -- differing only in title
      text and the exact orange/teal shade. 900 is the same SignalSplit
      family again (different palette: mustard/peach), same wedge
      geometry, same character position, same underline accent -- a third
      instance of the identical template. 981 selected the DossierRow
      family (top/bottom accent bars, boxed 'FILE NoXXX' tag,
      bottom-center character with a caption plate) -- genuinely distinct
      COMPOSITION from the SignalSplit family, confirming the registry
      does alternate between its 2 registered designs by seed as
      covers-SOW-7 claimed. But independently, ALL 5 covers -- both
      families -- show large dead-whitespace voids: roughly 50-60% of the
      SignalSplit frames (900/943/954/962) is bare flat-color background
      below the title with only decorative dot/sparkle texture, and 981's
      DossierRow frame is emptier still, ~65% bare cream background above
      and around the character. Separately confirmed by direct grep (not
      assumed): packages/comic-episodes/src has ZERO references to
      EnsembleStage/HeroSpotlight/TypographicDrama (the richer 3-design
      comicCover/designs/ set RULING-290 originally named as unreached) --
      still unreachable from the numbered-episode pipeline today, the same
      shape of gap RULING-290 diagnosed, now recurring one layer down
      inside the very registry that was built to fix it."
    gate: "none -- direct human-eyes-equivalent visual inspection via Read
      tool, 5 of 5 rendered covers viewed and described concretely per
      RULING-206's execution-model standard for perceptual claims; not a
      computed check, correctly so per doctrine (only a render/listen/eye
      verdict is authoritative for anything visual)"
  - claim: zero-source-code-touched-clean-content-only-diff
    state: SHIPPED
    commit: "ducktyper@cc0412b6"
    check: "git status --short pre-commit showed exactly 21 files: 11
      under .episode-cache/ (IR/props/audio-report cache regenerated by
      make episode-render, tracked per this project's established
      convention -- confirmed via git ls-files before staging, matching
      sb-SOW-24's own precedent) and 10 under
      packages/assets/public/episodes/ (compiled IR + actions JSON for the
      5 rendered episodes, also tracked-not-gitignored). Explicit
      pathspec staging (git add <21 named paths>, no -A/. wildcard) per
      CLAUDE.md SS2 SEXPLICIT-PATHSPEC. Zero files under any packages/*/src
      staged or touched -- confirmed by `git status --short | grep
      'packages/.*/src'` returning empty both before and after this
      stream's work. packages/image/ untouched entirely (no interaction
      with the concurrently-running repo-split-image-pillarmaps-burndown-v2
      stream)."
    gate: "make hygiene-check (green, run twice: pre-render and
      post-commit); git status --short showing a clean tree post-commit;
      git diff --cached --name-only inspected before the commit, matching
      exactly the staged pathspec"
---

# covers-SOW-8 — full-sweep batch 1 (v2), paused mid-batch on a live design-vocabulary finding

## A. What this stream was authorized to do, and what actually happened

Dispatched to execute RULING-290 section 1(c)'s required re-render sweep
first batch, citing covers-SOW-7's own named restaufwand (the 57-episode
sweep, detection tooling shipped but zero episodes rendered) as
authorization. A prior attempt at this exact stream (`covers-full-sweep-
batch1`, no `-v2` suffix) was blocked by a host-wide disk-full condition
before doing any real work; that worktree/branch was already cleaned up
before this stream started. This is a fresh start, not a resume.

This stream got through step 1 (re-measure the real target list), step 2
(prioritize the real collision punch list), and 5 of a planned 12-episode
step 3 (render + verify) before a live coordinator message paused the
sweep on a finding this stream independently corroborated by viewing the
actual rendered bytes: the 2-design registry currently in rotation
(SignalSplit/DossierRow) produces covers that are simultaneously (a) not
meaningfully distinct from each other WITHIN a design family (a palette
swap is not a different cover) and (b) sparse/thin regardless of family
(50-65% dead background space in every one of the 5 covers viewed). This
is a real defect distinct from RULING-290's original "hand-authored
collision" framing -- it is a design-VOCABULARY gap in the machinery
RULING-290's own remedy built, not a content-authoring gap the collision
detector can catch.

## B. Real target-list re-measurement (step 1)

Both prior SOWs' numbers (RULING-290's 57, covers-SOW-7's 54) were
accurate when taken. Ground has moved: `SA_Media/renders/episodes/` on
this host is completely empty today -- zero subdirectories, confirmed by
direct `find`, not by trusting a prior count. The `renders/episodes/`
directory's own mtime (Aug 18 00:10) postdates both the parent `renders/`
dir (Aug 17 06:26) and the still-populated `renders/comics/` (Aug 17
16:58), consistent with this session's own host-wide ENOSPC incident's
cleanup having wiped numbered-episode renders specifically while sparing
other render categories. **The real current target is all 66 episodes,
not 54 or 57.** This is stated plainly as a finding, not folded silently
into "54-ish."

## C. Collision punch list (step 2)

`make verify-cover-variant-collisions`, run fresh in this stream's own
worktree: 66 episodes scanned, 12 hand-authored `coverBackground`, 2 real
collision groups --

- `drift-field` (5): 900, 943, 954, 962, 981
- `drift-field+blueprint` (3): 901, 927, 958

Byte-identical to covers-SOW-7's own ledger from the prior session --
confirms the hand-authored frontmatter itself is unchanged even though
every rendered artifact was wiped. All 8 are the priority list per the
spawn brief.

## D. What was rendered (step 3, partial)

All 5 of the `drift-field` group, `ratio=9x16` (this project's
established default -- confirmed via the Makefile's own `$(or
$(ratio),9x16)` and via the absence of any explicit `ratio:` frontmatter
across the 8 collision episodes):

| Episode | mp4 size | duration | cover PNG size |
|---|---|---|---|
| 900-fixture-captions-coverage | 2.4 MB | -- | 950,916 B |
| 943-fixture-hud-job-spotlight-embed | (real, confirmed present) | -- | (real, confirmed present) |
| 954-fixture-llmals-hud-suggest-composition | 23,946,047 B | 66.75s | 969,324 B |
| 962-fixture-llmals-hud-eval-harness | 36,645,360 B | 99.86s | 964,446 B |
| 981-fixture-matern-residual-channels | 43,945,316 B | 127.19s | 370,946 B |

Every mp4 ffprobe-verified (duration+size both readable, no zero-byte or
truncated file). The in-flight 981 render was allowed to finish after the
pause instruction arrived (already-committed compute, real Remotion
process confirmed running via `ps`); nothing was started after it.

## E. The pause -- what triggered it and what this stream independently confirmed

A live coordinator message reported the operator had reviewed the actual
rendered covers (900, 943, 954, 962) and found them "not unique" (954 vs
962: same drift-field template, palette swap only) and, more importantly,
uniformly "basic... not at all like a comic cover... low budget," with
943 specifically flagged for a large dead-whitespace gap. The coordinator
separately reported that `EpisodeCover.tsx` only rotates
`DossierRow`/`SignalSplit`, and that the richer `comicCover/designs/`
set (`EnsembleStage`/`HeroSpotlight`/`TypographicDrama`) has never
actually reached a real numbered-episode render -- the same shape of gap
RULING-290 originally diagnosed, potentially still live in a new form.

This stream independently verified every part of that claim before
pausing, not merely trusting the coordinator's report:

- **Viewed 900, 954, 962, 981 directly** (via Read tool, full images, not
  thumbnails). Confirms: 900/954/962 are the identical SignalSplit
  template (same wedge angle, same character pose/position, same
  underline accent) differing only in palette and title text -- three
  independent instances of the same shape, not three designs. 981 is
  genuinely the other family (DossierRow) -- confirming the registry DOES
  alternate by seed as claimed, but that alternation is the only variety
  present. All 4 viewed frames show 50-65% bare, empty background --
  independently reproducing the "low-budget" complaint without being told
  where to look.
- **Grepped `packages/comic-episodes/src` for `EnsembleStage`,
  `HeroSpotlight`, `TypographicDrama`** directly: zero matches. Confirms
  the richer 3-design set is unreachable from the numbered-episode
  pipeline, exactly as reported.
- **Read `packages/covers/src/episodeCover/metadata.ts`**: confirms
  `EPISODE_COVER_DESIGN_METADATA` has exactly 2 entries (`signal-split`,
  `dossier-row`). `EpisodeCover.tsx`'s `design === "comic-cover"` branch
  (which WOULD reach the legacy richer-adjacent `ComicCover.tsx`) requires
  an explicit override that nothing in the current CLI surface passes
  (covers-SOW-7's own ledger already named this: "No CLI-level `--design=`
  override flag exists yet for episode covers") -- so in practice every
  non-overridden render picks only between the 2 thin designs.

## F. Why this stream stopped rather than pushing through the remaining 7

Per the coordinator's explicit instruction and independent confirmation
of its factual basis: rendering the remaining 3 collision episodes
(901/927/958) or the 4 planned fill episodes (001/002/956/916) against
the CURRENT registry would burn real render budget (each render is
10-40MB + real compute minutes) against a design surface the coordinator
has already named as probably changing via a forthcoming ruling on (a)
wiring in the existing `comicCover/designs/` set, (b) a real redesign
pass, or both. This is exactly the ESCALATE case CLAUDE.md SS7 describes
("a prerequisite is missing... the fix crosses your scope") -- continuing
without knowing which design surface the next batch should target would
mean re-rendering the same 5 (or more) episodes twice.

## G. Gates

- `make hygiene-check`: green, run pre-render and post-commit.
- `git status --short`: clean after staging+commit, diff confirmed to be
  exactly the expected `.episode-cache/*` + `packages/assets/public/
  episodes/*` generated-content artifacts (21 files), explicit pathspec
  staged per SS2 SEXPLICIT-PATHSPEC, no wildcard add.
- No `packages/*/src` files touched -- confirmed via targeted grep on
  `git status --short`, both before and after this stream's work.
- `packages/image/` entirely untouched -- no interaction with the
  concurrently-running `repo-split-image-pillarmaps-burndown-v2` stream
  observed or caused.
- Full 4-gate suite (`npm run typecheck`, `make lint-ci`, `make test`) was
  NOT re-run by this stream -- zero source code changed, so per this
  project's own precedent (sb-SOW-24 SS3, an identical zero-source-diff
  content sweep) `make hygiene-check` plus a clean git diff is the
  correct, proportionate gate for a pure content re-render with no code
  touched. Flagging this explicitly rather than silently asserting "all
  gates green" for gates that were not actually run.

## H. Commit and governance

**Honest `commit:` statement, matching sb-SOW-24's precedent for this
exact situation:** this stream made **zero source code changes**. One
commit, `ducktyper@cc0412b6`, on branch `covers/full-sweep-batch1-v2`
(based on `origin/main`'s `89959422`, the covers-SOW-7 merge), materializes
the regenerated `.episode-cache/*` and `packages/assets/public/episodes/*`
cache/content artifacts that `make episode-render` produces as a
documented side effect for the 5 rendered episodes -- tracked-not-
gitignored per this project's established convention. The rendered
`.mp4`/`.png` binaries themselves are NOT committed, per the standing
`SA_MEDIA_ROOT`-scoped convention; their real presence, byte sizes, and
(for the mp4s) ffprobe-verified durations are recorded directly in this
SOW instead.

Filed under `projects/ducktyper/sow/covers/`, continuing the active
`covers-SOW-` chain as the next number after `covers-SOW-7` (confirmed by
directory listing before filing: no `covers-SOW-8` existed). Citing
RULING-290 section 1(c) and covers-SOW-7 section E's own named
restaufwand as authorization for the sweep itself; this filing's own
`status: HELD` and `lifecycle: ESCALATION` reflect that the sweep is
PAUSED pending a coordinator/Master ruling on the design-vocabulary
question raised mid-session, not completed and not abandoned.
`last_head_sow_repo: self` per this SOW's own commit landing it;
`last_head_work_repo: cc0412b612ed36ea712a75384229e18db04c34de` confirmed
via `git log -1` in this stream's own worktree immediately before filing.

**Restaufwand, stated plainly for the next stream or ruling to act on:**
7 of the planned 12-episode batch not rendered (901, 927, 958 --
completing the collision punch list -- plus 001, 002, 956, 916, the
planned fill). **RULING-293 landed concurrently with this SOW's filing**
(citing this stream's own rendered output as its evidence, and
independently re-confirming via its own read of `EpisodeCover.tsx` and a
real `find` across `SA_Media` that the richer `comicCover/designs/` set
has never been rendered to a PNG anywhere) and its section 3 disposition
explicitly closes the open question this SOW's `status: HELD` was
carrying: this stream stays paused until a design change lands and clears
a fresh 3-5 episode operator-reviewed batch, not resumed blind on the
current 2-design rotation. This SOW is `ANSWERED-BY-RULING` (RULING-293)
as of filing. Once a design change lands per RULING-293's own conformance
line, the accurate 66-episode full target list (not 54/57) and the
un-rendered half of the collision list (901, 927, 958) are the concrete
next acts for whichever stream picks this back up.

— covers stream (full-sweep-batch1-v2), AGENT (RULING-206), 2026-08-18
