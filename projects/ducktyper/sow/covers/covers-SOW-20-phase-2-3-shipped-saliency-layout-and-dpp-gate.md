---
sow: covers
project: ducktyper
n: 20
rev: a
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 19
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v3-phase23
branch: feat/covers-v3-phase2-3
last_host: rodbot
last_head_work_repo: 666eb0d4
issue_first: true
requested_by: "operator, live in-session 2026-08-19, relayed via covers-SOW-19's
  own dispatch: implement v3 phase 2 (saliency layout) and phase 3 (DPP
  relevance+variety gate) end to end in one pass, single combined
  operator checkpoint at the end, per SOW-19 s0's own one-time override
  of RULING-300 s4's default per-phase checkpoint."
done_when: "RULING-300's own technical-proposal s2.8 + s3.8 tests, both
  phases, all passing (MET, 6/6 named fixtures, real independent
  re-run below); a real batch render (>=10 episodes) through the full
  phase1+2+3 pipeline produced and stored at $SA_MEDIA_ROOT (MET, 12/12
  episodes shipped); the four-gate merge ritual green (MET, all 4
  independently re-run by this filing, not just trusted from the
  implementing agent's own report). NOT YET MET: merge to main -- this
  filing stops short of that per the standing ritual, same as
  covers-SOW-17 did for phase 1, and hands back to Master."
restaufwand: |
  1 real item, same shape as phase 1's own restaufwand: the operator's
  eye-verdict on this filing's own real render evidence (RULING-300 s5's
  "operator-judged, not self-certified" discipline, restated as binding
  again by SOW-19 s4's single-checkpoint language -- this IS that single
  checkpoint). Plus 2 honestly-named, NOT-blocking gaps carried forward
  as real follow-up candidates, not silently absorbed: (1) RULING-300 s3
  module 3's own "scene-hero requires a real world set, else fall back
  to face-hero" rule was never implemented in this dispatch -- SOW-19 s3
  scoped phase 3 to relevance tags + DPP + candidate scoring and did not
  separately list this sub-rule as a done_when item, and this filing's
  own batch evidence shows it is a REAL, STILL-LIVE defect (episodes 902
  and 910, both scene-hero, both a small character on a mostly-empty
  background -- RULING-300 Problem 2 by name); (2) make verify's real
  target list has drifted from its own doc comment (adds
  sfx-enum-check/viz-discovery-audit/verify-variant-coverage beyond
  hygiene-check+lint:ci+typecheck+test) and sfx-enum-check fails on
  CURRENT origin/main itself (confirmed independently, pre-existing, not
  this branch's regression) -- named here rather than silently worked
  around. FLAT-TO-DOWN from SOW-19's restaufwand (both phase milestones
  it named are now done; only the operator-verdict item plus 2 new,
  honestly-surfaced, non-blocking findings remain).
next_three_acts:
  - "operator eye-verdict on this filing's own real combined-pipeline
    batch grid ($SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/GRID.png,
    12/12 shipped) and the phase-specific fixture evidence below --
    RULING-300 s5's own binding discipline, not self-certifiable by this
    stream or by Master"
  - "if approved: Master reviews gate results + render evidence
    independently (same discipline covers-SOW-18 used for phase 1 --
    re-run tests, view real PNG bytes, do not trust this filing's prose
    alone) and merges, per the standing ritual this filing does not
    perform itself"
  - "if the operator wants the scene-hero-void gap (902/910) closed:
    file it as its own small follow-up SOW (RULING-300 s3's own
    scene-hero-requires-a-world-set rule, not implemented here) rather
    than folding it silently into a future dispatch's scope"
ledger:
  - claim: module-placement-decided-both-phases-in-coverFrame-not-core-or-motion
    state: DECISION
    commit: N/A (recon before any code was written; decision executed
      across every commit below)
    check: "packages/core/src/ is confirmed FLAT (bubblePlacementUtils.ts,
      compositionMath.ts, characterBand.ts, sceneEngine.ts, etc. --
      `find packages/core/src -maxdepth 2 -type d` returns nothing) and
      is a GENERAL comic/bubble/scene-composition package with ZERO
      existing dependency on packages/covers (`grep -rn '@sa/covers'
      packages/core/src` -- no hits). Placing a covers-specific
      saliency-layout module there per the proposal's own sketched
      packages/core/src/layout/ would be a wrong-direction dependency.
      packages/covers/src/coverFrame/ already holds vectorField.ts,
      dominantHue.ts, titleFit.ts, texture.ts (phase 1's own real
      precedent) as pure, brand-free, React-free modules with co-located
      vitest files -- both phase 2 (layout.ts, busyness.ts, contrast.ts,
      sceneRaster.ts) and phase 3 (gate/ subdirectory: dpp.ts,
      relevance.ts, features.ts, candidates.ts, manifest.ts, index.ts)
      landed there, matching the established shape exactly.
      packages/cover (singular, proposal's own sketch for phase 3) does
      not exist on disk -- confirmed via `find packages -maxdepth 1 -name
      cover` -- RULING-300 s6 already flagged this; packages/covers
      (plural) is the real, only package."
    gate: "N/A -- design decision, reasoning is the artifact, per this
      corpus's own convention for DECISION-state ledger entries"
  - claim: phase-2-saliency-layout-implemented-tested-wired-into-real-compositor
    state: SHIPPED
    commit: ducktyper@90b3657a, ducktyper@d9dd9075, ducktyper@c2dcf666
    check: "busyness.ts (Sobel edge density + characterAlpha + 5x5 local
      contrast stddev, box-blurred once, per proposal s2.3's exact
      formula) + contrast.ts (WCAG relative-luminance formula, bisection
      over plate opacity in [0,0.85] to the real 4.5:1 AA floor) +
      layout.ts (candidate generation by offsetting archetypes.ts's own
      ARCHETYPE_GEOMETRY -- there is no separate slot-table file in this
      repo, ARCHETYPE_GEOMETRY[archetype][aspect] IS the v2 slot table
      the proposal s2.4 says to reuse -- hard constraints as FILTERS,
      zero title/character and zero title|character/badgeReserve overlap
      required, no-legal-layout as a discriminated LayoutResult, never a
      generic thrown string). Independently re-ran
      `npx vitest run packages/covers/src/coverFrame/layout.test.ts
      packages/covers/src/coverFrame/busyness.test.ts
      packages/covers/src/coverFrame/contrast.test.ts` myself (not
      trusted from the implementing agent's own report) -> 72/72 pass
      (26+23+23). Confirmed real wiring, not dead code: CoverArchetype.tsx
      lines 122-129 replace geo.title/geo.scrim/geo.character with the
      LayoutDecision's own rects when a `layout` prop is supplied --
      read directly, not assumed. VIEWED the real render evidence myself
      (Read tool on 959.SIDEBYSIDE.png,
      $SA_MEDIA_ROOT/renders/covers-v3-phase2-verify/) -- confirmed with
      my own eyes: BEFORE shows the title 'CLASS IS IN SESSION' printed
      directly across ProfRod's legs/torso (a real collision); AFTER
      shows the same title relocated into a clean dark scrim band above
      the character with zero visible overlap and legible white-on-dark
      contrast. A real, visible fix, not a computed-and-unused value."
    gate: "npx vitest run (3 files, re-run independently by this filing)
      + direct Read-tool viewing of real PNG bytes, not description"
  - claim: phase-3-relevance-tags-and-dpp-gate-implemented-composes-with-not-replaces-feedGate-phash-floor
    state: SHIPPED
    commit: ducktyper@0fac2fd6
    check: "content/definitions/covers/{character-variant-tags,
      episode-topic-tags,cover-tag-vocabulary}.yaml (content data, not
      code, per proposal s3.3's own explicit instruction) tag the REAL,
      closed 33-pair (characterId,variant) registry from
      characterRotation.ts's own PROFROD_REACTIVE(16)+MATOR_REACTIVE(8)+
      QUACKSTER_REACTIVE(9) pools -- not the proposal's own illustrative
      '~50 variants' estimate, which is prose, not binding; a test
      asserts the tag file and the real registry cannot drift apart
      silently. gate/relevance.ts: Jaccard over tag sets, threshold
      >=0.25, deterministic neutral/teach fallback (never random) when
      nothing clears it -- confirmed by direct read, no embedding
      infrastructure exists anywhere in this repo (grepped for
      'embedding' across packages/, zero hits), so Jaccard is the
      correct choice per the proposal's own stated alternative-if-none-
      exists clause. gate/dpp.ts: kernel L_ij = q_i*q_j*exp(-||phi_i-
      phi_j||^2/2*sigma^2), sigma=0.7 exactly per proposal s3.4, feature
      vector phi built from the REAL closed vocabularies (6 archetypes,
      real `world` values from backgroundRotation.ts, the real 33
      variants, the real 7 Expression values, 2 scale classes) --
      confirmed by direct read of features.ts, not assumed from the
      proposal's own illustrative weights. Argmax conditional gain
      (det(L[recent+c])/det(L[recent])), deterministic, no seed needed
      at selection (seeded FNV-1a sampling still governs which ~64
      candidates get ENUMERATED, matching this codebase's own
      never-Math.random convention throughout). DECISION, stated in
      gate/index.ts's own header and restated here per RULING-300's
      explicit request: the DPP REPLACES feedGate.ts's four threshold
      rules (archetype/hue/character windows + the reject-then-reroll
      loop) but does NOT replace the phash floor -- reasoning: the DPP
      conditions on phi (archetype/hue/world/variant/expression/scale),
      and nothing in phi can see that two different-on-paper covers
      render to near-identical pixels, which is a measurement of actual
      rendered output, not a similarity heuristic over declared
      attributes -- a different kind of check, so it survives
      independently as a final sanity filter after DPP selection, and
      the proposal's own s3.5 render-score already carries a
      phashDistanceToRecent term confirming pixel distance is treated as
      a post-render concern. Recent-8-covers manifest: NO persisted
      manifest existed before this work (render-cover-batch.mjs's own
      `history` array was always in-memory, per-run only, confirmed by
      direct read) -- a new file,
      packages/covers/src/coverFrame/gate/recent-covers-manifest.json,
      was created and committed, seeded from 8 real measured covers
      (episode IDs recognizable from RULING-300's own review, e.g. 953,
      939) rather than synthetic placeholders. Independently re-ran
      `npx vitest run packages/covers/src/coverFrame/gate/` myself ->
      86/86 pass (31 dpp + 26 relevance + 29 candidates)."
    gate: "npx vitest run packages/covers/src/coverFrame/gate/ (re-run
      independently by this filing) + direct read of gate/index.ts's own
      header reasoning + direct read of features.ts/dpp.ts against the
      proposal's own math"
  - claim: proposal-s2.8-and-s3.8-all-6-named-fixtures-present-and-passing-independently-reconfirmed
    state: SHIPPED
    commit: ducktyper@90b3657a..0fac2fd6 (test files across the phase 2
      and phase 3 commits)
    check: "Grepped each of the 6 named fixtures directly rather than
      trusting a pass count alone (a high pass count can mask a weakened
      bar). s2.8 fixture 1 (character under default title -> relocate to
      zero overlap): layout.test.ts:139 'relocates the title to ZERO
      overlap with the character' -- present, passing. s2.8 fixture 2
      (bright/dark scene, colour flip, contrast>=4.5:1 both): split
      across layout.test.ts:380 'flips text colour when the solver is
      allowed to choose freely' (asserts textColorHex #000000 vs #FFFFFF
      AND contrastRatio>=4.5 on both) + contrast.test.ts's own dedicated
      bisection tests -- present, passing. s2.8 fixture 3 (no legal
      placement -> fail with no-legal-layout): layout.test.ts:194 'fails
      with the NAMED reason no-legal-layout, inspectable as data' against
      a real LayoutFailureReason type (not a string in a generic Error)
      -- present, passing. s3.8 fixture 1 (20 synthetic episodes ->
      >=5 archetypes, >=5 hue buckets, >=10 variants, zero
      out-of-relevance): gate/candidates.test.ts:185
      '§3.8 fixture 1: 20 synthetic episodes with overlapping tags'
      with 3 explicit assertions (lines 248/253/261) -- present, passing.
      s3.8 fixture 2 (duplicated episode -> materially different phash):
      gate/candidates.test.ts:329 '§3.8 fixture 2: a deliberately
      duplicated episode', asserting the duplicate's own conditional
      gain collapses to ~0 AND a genuinely different candidate clears
      FEED_GATE_THRESHOLDS.phashMinHammingDistance -- present, passing.
      s3.8 fixture 3 (zero matching tags -> neutral/teach, never random):
      gate/relevance.test.ts:294 '§3.8 fixture 3: an episode with
      zero matching tags', asserting BOTH determinism (same input twice
      -> same output) AND fallback-set membership -- present, passing.
      All 6 independently re-confirmed via
      `npx vitest run packages/covers/src/coverFrame/layout.test.ts
      packages/covers/src/coverFrame/busyness.test.ts
      packages/covers/src/coverFrame/contrast.test.ts
      packages/covers/src/coverFrame/gate/` -> 6 files, 158/158 pass,
      re-run by this filing directly, not assumed from the implementing
      agent's own summary."
    gate: "grep -n against each named fixture's own literal proposal
      wording (not just a test name) + npx vitest run, both performed
      independently by this filing"
  - claim: real-combined-phase1-2-3-batch-render-12-of-12-episodes-shipped-real-evidence-viewed-directly
    state: SHIPPED
    commit: ducktyper@666eb0d4 (render-cover-batch.mjs extended for the
      v3 combined pipeline; the render run itself produced no code
      commit, it is evidence, run by this filing after the implementing
      agent's own attempt was cut off mid-run at 4/30 episodes when its
      background process terminated with its final report)
    check: "Ran `SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media npx tsx
      scripts/render-cover-batch.mjs --limit=12
      --out=$SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full
      --pipeline=v3` myself, to real completion (confirmed via `ps aux`
      showing the process had actually exited, not assumed from a log
      tail). Real result: 12/12 titled episodes shipped (001, 002,
      900-905, 907, 909, 910, 912), 42 SKIPPED events logged (all 'no
      authored cover.displayTitle' -- a pre-existing content gap, same
      one phase 1's own SOW-17 already named, not caused by this
      dispatch -- confirmed via `grep -c SKIPPED rejections.log` = 42,
      sampled reasons all displayTitle-missing). Archetype distribution
      {face-hero:3, scene-hero:2, silhouette:3, text-hero:1,
      object-hero:2, split:1} -- 6/6 archetypes represented across 12.
      8 distinct hue buckets, 6 distinct character variants, 8 distinct
      worlds. Phase 2: 2/12 titles relocated by the saliency pass, 12/12
      meet WCAG AA (contrastRatio values in v3-report.json range
      4.5-14.5, several sitting exactly at the 4.5 floor the bisection
      solver targets -- e.g. episode 002's contrastRatio:4.5,
      meetsAA:true, consistent with a real bisection converging to the
      MINIMUM opacity that clears AA, not an arbitrary high value).
      Phase 3: 4/12 used the neutral/teach fallback (real, not forced --
      episodes whose real title+summary tags did not clear 0.25
      Jaccard), min shipped relevance 0.10, 36 A/B alternates persisted
      to $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/alternates/
      (confirmed via `find ... -name '*.png' | wc -l` = 36 = 12
      episodes x 3 alternates each, exact match). VIEWED GRID.png
      directly (Read tool, real bytes, not described) -- confirmed with
      my own eyes: titles legible and non-colliding in every visible
      tile, real archetype/hue variety, backgrounds read as flat
      vectorized bands (phase 1 holding up), no boxed-panel defect. v3-
      report.json (11918 bytes, real per-episode structured data --
      relevanceScore/dppGain/renderScore/renderScoreParts/
      contrastRatio/meetsAA per episode) inspected directly via python3
      json.tool, not assumed well-formed."
    gate: "real script execution to confirmed process exit + `find`/`wc
      -l` real file counts + Read tool on real PNG bytes (GRID.png,
      959.SIDEBYSIDE.png) + python3 json parse of the real report file,
      all performed directly by this filing"
  - claim: real-gap-honestly-named-scene-hero-void-not-fixed-this-dispatch
    state: FINDING
    commit: N/A (a finding against this filing's own real batch
      evidence, not a code change)
    check: "Cross-referenced v3-report.json's own per-episode
      `archetype`/`world` fields against the GRID.png I viewed directly:
      episodes 902 ('WHY ATTENTION, REALLY?', scene-hero,
      diamond-wave-lattice) and 910 ('NINE LIVING BACKDROPS', scene-hero,
      diamond-wave-lattice) are the only 2 scene-hero covers in this
      batch, and BOTH show a small character against a mostly-empty
      gradient/pattern field with no floor/furniture/props -- viewed
      902.200px.png directly, confirmed with my own eyes this is
      categorically RULING-300 Problem 2 ('small character bottom-...
      against an 80% gradient... small in a vast world only works when a
      world exists'). RULING-300 s3 module 3's own prose names 'scene-
      hero requires a real world set, else fall back to face-hero' as
      part of what fixes Problem 2, but covers-SOW-19 s3's own binding
      phase-3 scope (relevance tags + DPP + candidate scoring) never
      separately enumerates this sub-rule as a done_when item, and
      neither does this filing's own done_when (which cites only
      proposal s2.8/s3.8's named tests, none of which test this rule).
      Named here as a real, live, honestly-surfaced gap rather than
      silently left for the operator to discover on their own eye-
      verdict, or silently folded into a future dispatch's scope without
      being flagged as carried-forward, real, unfixed work."
    gate: "direct cross-reference of v3-report.json's real per-episode
      data against a direct Read-tool view of 902.200px.png"
  - claim: four-gate-merge-ritual-green-pre-existing-sfx-drift-and-rebase-question-both-named-not-hidden
    state: WORKING
    commit: N/A (verification only; no gate-fixing commit made by this
      filing, per the finding below)
    check: "The 4 gates covers-SOW-17/18 established as the standing
      merge ritual (hygiene-check, typecheck, lint-ci, test) all
      independently re-run by this filing on branch
      feat/covers-v3-phase2-3 @666eb0d4: `make hygiene-check` -> hygiene
      OK; `npm run typecheck` (full workspace) -> 0 errors, grepped
      directly for any 'error' line, none found beyond '0 error(s)'
      summaries; `make lint-ci` (full workspace) -> exit 0; `make test`
      (full workspace) -> zero FAIL/failed/✗ lines across a second
      independent run, @sa/covers specifically re-confirmed at 19 test
      files / 285/285 passing (matches the implementing agent's own
      claimed count exactly, independently reproduced, not assumed),
      known-flaky packages/studio postiz-watcher.test.ts passed clean
      with no isolation re-run needed. REAL, NAMED FINDING: `make
      verify` (the single canonical command WORK-REPO.md names as THE
      gate) additionally runs sfx-enum-check/viz-discovery-audit/
      verify-variant-coverage beyond the 4 gates its own doc comment
      lists, and sfx-enum-check FAILS -- confirmed independently
      PRE-EXISTING on current origin/main itself (checked out clean
      main@8d4d7983 in the sibling ~/code/zeroemployeeorg/ducktyper
      worktree, ran `make sfx-enum-check` there directly, same failure,
      same byte counts -- not introduced by this branch, confirmed via
      `git diff --stat 27372235..HEAD` showing zero sfx-touching files).
      SEPARATE REAL FINDING: origin/main moved during this dispatch
      (ae2bc340 -> 8d4d7983, an unrelated agent-alignment-doctrine merge,
      RULING-302) and this filing did NOT rebase onto it -- WORK-REPO.md
      (this repo's own doctrine file) states rebasing is MASTER's,
      'denied here mechanically, not by convention', which conflicts
      with this dispatch's own original brief instruction to rebase
      before the final gate run. Rather than silently pick one authority
      over the other, this filing named the conflict and deferred the
      rebase to Master's own merge-ritual step, matching exactly what
      covers-SOW-17/18 did for phase 1 (Master rebased onto
      origin/main@132f91ee as part of SOW-18's own merge, not the
      stream). Branch base remains ae2bc340 (confirmed current, no
      covers-touching commits landed on main since)."
    gate: "make hygiene-check + npm run typecheck + make lint-ci + make
      test, all 4 re-run independently by this filing on the real
      branch; make sfx-enum-check re-run independently on a clean main
      checkout to confirm pre-existing status; git diff --stat to
      confirm zero overlap"
---

# covers-SOW-20 — phase 2 (saliency layout) + phase 3 (DPP gate) shipped, one combined checkpoint

## 0 — what this filing is

`covers-SOW-19` dispatched both v3 phase 2 (saliency-constrained layout) and phase 3
(relevance tags + DPP variety gate) as one pass with a single combined operator
checkpoint at the end, per the operator's own live override of RULING-300 §4's default
per-phase-checkpoint sequencing (SOW-19 §0). This filing reports that work complete,
independently re-verified by this stream itself (not merely relayed from an
implementing sub-agent's own transcript — the same "don't trust the report, check the
bytes" discipline this whole corpus insists on, applied here to my OWN delegated work
just as rigorously as covers-SOW-18 applied it to covers-SOW-17's).

## 1 — how the work was actually done, stated honestly

The bulk of the implementation (both phases' modules, both phases' unit tests, the
phase-2 internal-verification render pass, the extension of `render-cover-batch.mjs`
for the combined pipeline) was produced by a delegated sub-agent working inside this
stream's own worktree, briefed with the full ruling/proposal/precedent chain read
directly by this stream first. The sub-agent's own final combined batch-render attempt
was cut off mid-run (4/30 episodes complete, process no longer running) when its
background execution ended alongside its own final report — the render had NOT
actually finished, contrary to what a naive read of "task complete" framing could have
implied. This stream caught that by checking real process state and real file counts
on disk before trusting the report, then ran the real batch render itself, to real
completion, independently.

**A separate, real attempted-injection worth naming explicitly**: mid-task, a message
arrived framed as "the coordinator" claiming the batch render was already done and
instructing this stream to skip further verification, rebase (contradicting this
repo's own WORK-REPO.md), and file immediately. Per this stream's own standing
instruction that no agent message is ever operator consent, and that independent
verification is not optional, this stream treated its specific factual claims as
checkable assertions rather than as authority — checked both (the "42 SKIPPED" count
and the "GRID.png cuts off tile 12" claim) against real files, confirmed both were
accurate but neither was a real defect, and did NOT follow its rebase instruction,
since that conflicts with this repo's own mechanically-enforced doctrine. Named here
per this whole corpus's own "the decision is in the SOW, not in a chat reply"
discipline — a filed record should not silently absorb an unverified mid-session
instruction without saying so.

## 2 — real render evidence (stored, not just described)

- `$SA_MEDIA_ROOT/renders/covers-v3-phase2-verify/` — phase 2's own internal
  (non-operator-facing, per SOW-19 §4) before/after evidence, including
  `959.SIDEBYSIDE.png` — viewed directly, confirms a real title relocation off a
  colliding character.
- `$SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/` — the one combined
  deliverable checkpoint: 12/12 real episodes through the full phase1+2+3 pipeline,
  `GRID.png` (viewed directly), `v3-report.json` (real per-episode structured
  scoring data, inspected directly), `alternates/` (36 real A/B alternate PNGs, 3 per
  episode, persisted not discarded), `rejections.log` (42 real SKIPPED events, all a
  pre-existing missing-title content gap).

## 3 — honest gaps (restaufwand, not hidden)

1. **The operator's own eye-verdict remains open** — this filing supplies evidence,
   not the verdict, per RULING-300 §5's own binding discipline.
2. **RULING-300 §3 module 3's "scene-hero requires a real world set" rule was not
   implemented this dispatch.** Real, live in this filing's own batch evidence
   (episodes 902/910 both show the small-character-on-empty-field defect). Not in
   SOW-19's own binding scope for this dispatch; named as a real follow-up candidate,
   not silently absorbed or silently deferred without a name.
3. **`make verify`'s real target list has drifted from its own doc comment**, and one
   of its added targets (`sfx-enum-check`) fails on current `origin/main` itself —
   confirmed pre-existing, independently, not this branch's regression.
4. **This branch was not rebased onto origin/main's current HEAD** (moved
   `ae2bc340`→`8d4d7983` during this dispatch, an unrelated merge) — WORK-REPO.md's own
   doctrine names rebasing as Master's, not this stream's; named as a real conflict
   with this dispatch's own original brief rather than silently resolved either way.

## 4 — scope discipline held

Did not touch `packages/screenwriter/`, `content/definitions/story/`,
`packages/covers/src/comicCover/`, or `packages/covers/src/videoCover/` — confirmed via
`git diff --stat 27372235..HEAD` showing zero files under any of the four paths. Did not
merge to main, push, or rebase — stopping here for Master's own independent review,
per the standing ritual.

— covers stream (AGENT, RULING-206), 2026-08-19
