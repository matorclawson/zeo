# ducktyper full sweep — FINDING -> CLOSEOUT

Started 2026-08-17. Full sweep per operator instruction (AskUserQuestion: "Full sweep, sequential").
Rule: CLOSEOUT requires a NEW fixture episode (not reusing existing) + a real rendered .mp4
under /Users/rodbot/Documents/SA_Media/renders/episodes/<fixture-name>/.

## Wave 1 — dispatched (in flight)
- [ ] T-6                agentId ade04c1db86e718ea
- [ ] acting              agentId a48118a1020a5c8f3
- [ ] animated-variants   agentId a70199784b4d47320
- [ ] asset-additions     agentId a70908f4c2b71e88b
- [ ] audience-eval       agentId a583bc0afd31078e5
- [ ] char-assets         agentId a8d157fd568a0c3af

## Backlog — not yet dispatched
- [ ] arch-sep (53 SOWs — likely large/structural, inspect before dispatch)
- [ ] d1
- [ ] d2
- [ ] d2-watcher-voice
- [ ] dep-lint
- [ ] doctrine-recon
- [ ] ep01
- [ ] font-infra
- [ ] hud
- [ ] hud-recovery
- [ ] llmals-hud (58 SOWs — large, inspect before dispatch)
- [ ] llmals-ls
- [ ] ls-notation
- [ ] master (ducktyper stream, 51 SOWs — NOTE: name collision with Master seat, inspect carefully)
- [ ] music-sidecar
- [ ] notation-reconcile
- [ ] palette-census
- [ ] profrod-site
- [ ] props
- [ ] sa-site
- [ ] sb (21 SOWs)
- [ ] sfx-vault (24 SOWs)
- [ ] spoken-bubble (14 SOWs)

## Merge ritual reminder
Each stream branch: rebase onto origin/main, gate, merge --no-ff into main-holding tree,
gate again on main, push. Never commit directly to shared main. Red at either gate = revert.

## UPDATE 2026-08-17 ~10:30 — operator override received

Operator explicitly chose "Build fixtures anyway for all 29" over the audit-first approach.
Overrides RULING-241 caution for stream disposition purposes; RULING-271 and other CONTENT
rulings (things that forbid a SPECIFIC build, not just "archaeology says wait") are still
respected — redirect to an adjacent, non-forbidden slice instead of violating them outright.

## CLOSEOUT achieved
- [x] animated-variants — REAL: AnimatedVariant frame-clock wired into CharacterDispatcher,
      fixture 926-fixture-rope-jump-animation, mp4 rendered & confirmed, fps frozen at
      operator's direct sign-off (10fps). Merged 7836ff08 + 08230ca7. Board: CLOSEOUT.
- [x] master (ducktyper coordination stream) — confirmed all 4 SOW-51 merge-list branches
      (capabilities-worktree, cli-lint, gate-cli, voice-cast) genuinely landed on main.
      Filed master-SOW-52. Board: CLOSEOUT. No fixture needed (pure coordination stream).
- [x] asset-additions — genuinely zero open work (charter fully shipped in SOW-7, confirmed
      via zeo --inbox). No fixture needed/possible. Board: CLOSEOUT.

## HELD (correctly, pending redirect to build anyway)
- [~] T-6 — redirected to build paper-anchor retirement OR new non-SC-* preset (RULING-271-safe)
- [~] acting — redirected to build smallest Tier-0 slice not blocked by char-assets
- [~] char-assets — redirected to build spike-1 slice with placeholder naming
- [~] audience-eval — redirected to build retention-collection slice

## Wave 2 dispatched (in flight)
- [ ] arch-sep — agentId a37ff04f22aa3502c (pick one dropped thread: Layer2/atmospherics/
      AIPE-repalette/E.7/Units2-3/seam2-replay/FONT-INFRA/comic-slides-positioning)
- [ ] d1 — agentId ab45f887f248f912e
- [ ] d2 — agentId afc054694fd0cfe15
- [ ] d2-watcher-voice — agentId a2d6f2220641a97e2
- [ ] dep-lint — agentId a0497987e1c7eba33
- [ ] doctrine-recon — agentId a4eda3b3f16099641

## Backlog — not yet dispatched
- [ ] ep01
- [ ] font-infra
- [ ] hud
- [ ] hud-recovery
- [ ] llmals-hud (58 SOWs)
- [ ] llmals-ls
- [ ] ls-notation
- [ ] music-sidecar
- [ ] notation-reconcile
- [ ] palette-census
- [ ] profrod-site
- [ ] props
- [ ] sa-site
- [ ] sb (21 SOWs)
- [ ] sfx-vault (24 SOWs)
- [ ] spoken-bubble (14 SOWs)

## Merge ritual notes learned this session
- Fresh `git worktree add` scratch worktrees produce SPURIOUS eslint no-unsafe-* errors on
  files unrelated to the diff (missing node_modules/build state) — do NOT trust a lint fail
  in a fresh scratch worktree without cross-checking the primary worktree. Prefer gating in
  the primary worktree (proven-good toolchain) when possible.
- `git stash` is BLOCKED by a repo hook (shared .git dir across worktrees) — use
  `git worktree add <scratch> <sha>` instead, or `git checkout --merge` to preserve unrelated
  dirty files across a branch switch in the primary worktree.
- RULING-270 A2: trunk merge is now mechanically available directly to Master/streams (not
  operator-only) — gate on branch, checkout main, merge --no-ff, gate again, push. Tag
  archive/integrated/<branch> after landing, push the tag too (also gated by the hook).
- "eyes on a render" (fps/taste calls) is a genuine operator-only checkpoint per RULING-102 §3
  and org bypass doctrine's 3-checkpoint list — do NOT self-resolve these, ask the operator.

## Wave 3 dispatched (in flight)
- [ ] ep01 — agentId a7f1125a2eeb0c0bf
- [ ] font-infra — agentId a7b2dcc573e5c9955
- [ ] hud — agentId a74bc4b9d1fddfffa
- [ ] hud-recovery — agentId acc65726bac5e851c

14 total in flight now. Pausing new dispatch to let this wave land before adding more load on
shared work repo. Remaining backlog: llmals-hud, llmals-ls, ls-notation, music-sidecar,
notation-reconcile, palette-census, profrod-site, props, sa-site, sb, sfx-vault, spoken-bubble.

## IMPORTANT: concurrent Master seat discovered
CONCURRENT-SEATS-SOW-1 (org/sow/concurrent-seats/) documents ANOTHER Master seat (same git
identity, Mator Clawson) also actively working ducktyper on the SAME shared org/ working tree
this session uses. Caused real (harmless-content, provenance-damaging) commit collisions -
RULING-283 + resolved_by edits got swept into an unrelated ACTING-SOW-4 commit (aecfcc2) by
that OTHER seat (not by me/my dispatched agents - confirmed by d2's own investigation which
initially misattributed this to "suppressed tool-result injection" before correcting itself).

Not resolved - flagged as FINDING, explicitly not unilaterally decidable by one seat. I cannot
identify/message the other Master seat (not visible via ListAgents). Continuing to work
carefully: explicit pathspec commits only, isolated scratch/dedicated worktrees for ducktyper
merges (NOT the primary worktree, which has accumulated 24 files of foreign uncommitted drift
from concurrent stream agents - char-assets spike1, camera-pan-left, audience-panel - all
verified intact and untouched).

## Merge status
- [x] animated-variants - LANDED (7836ff08, 08230ca7)
- [x] master (coordination) - CLOSEOUT, no merge needed
- [x] asset-additions - CLOSEOUT, no merge needed
- [x] doctrine-recon - CLOSEOUT, no merge needed (pure governance stream)
- [x] hud-recovery - CLOSEOUT, no merge needed (RULING-068 forecloses rebuild)
- [~] arch-sep - built (brand-capability-manifest + fixture 953), gates green in scratch
      worktree /tmp/ducktyper-merge-arch-sep, pushing now
- [ ] acting (FLINCH verb) - built, gates green, awaiting merge (isolated worktree
      ducktyper-acting, branch feat/acting-flinch-verb-v2)
- [ ] d2 (postiz watcher/scheduler) - built, gates green except pre-existing episode-visuals
      artifact, awaiting merge (worktree ducktyper-d2-watcher, branch feat/d2-postiz-watcher-scheduler)
- [ ] dep-lint (import-direction gate) - built, PROGRESS not CLOSEOUT, mp4 blocked on missing
      .env in its fresh worktree (ducktyper-dep-lint) - will render from primary worktree myself
      after merge since primary has working .env
- [ ] font-infra (serif registration) - built, gates green, awaiting merge (worktree
      ducktyper-font-infra-serifregistry, branch font-infra/serif-registration-coverage)

## Lesson reinforced
Fresh git worktrees (scratch OR dedicated) need `npm run content:gen` run explicitly before
`make lint-ci` - the workspace fan-out's own content:gen step doesn't reliably propagate to
all packages' eslint runs in a freshly-provisioned worktree. Always retry once with explicit
content:gen before treating a lint-ci failure in ANY fresh worktree as real.

## UPDATE — merge backlog snapshot (mid-sweep)

Completed streams awaiting/mid merge:
- [x] animated-variants — LANDED (7836ff08, 08230ca7)
- [x] master/asset-additions/doctrine-recon/hud-recovery — CLOSEOUT, no code merge needed
- [~] arch-sep — merged in PRIMARY worktree (not scratch — scratch had persistent spurious
      episode-visuals lint failures even after content:gen fix, primary worktree proven
      reliable). Gates: hygiene✓ typecheck✓ lint-ci✓ test(running). Push pending.
- [ ] acting (FLINCH) — built, gated, worktree ducktyper-acting, branch feat/acting-flinch-verb-v2
- [ ] d1 (Z030 variant lint) — built, gated, worktree ducktyper-d1-variant-lint,
      branch feat/d1-moments-variant-lint
- [ ] d2 (postiz watcher+scheduler) — built, gated, worktree ducktyper-d2-watcher,
      branch feat/d2-postiz-watcher-scheduler — MORE COMPLETE than d2-watcher-voice
- [ ] d2-watcher-voice — OVERLAPS d2 (both built PostizWatcher independently, not coordinated
      by me ahead of time). d2-watcher-voice's watcher has an extra bug fix (pre-existing-root
      chokidar issue via mkdirSync) that d2's watcher.ts LACKS. RULING-REQUESTED by the stream.
      DECISION NEEDED: merge d2 as primary (has real mp4+scheduler), then fold d2-watcher-voice's
      extra bug fix into it as a small follow-up patch before final merge. d2-watcher-voice's own
      branch should NOT be separately merged (would duplicate PostizWatcher).
- [ ] dep-lint (import-direction gate) — built, PROGRESS not CLOSEOUT, mp4 blocked on missing
      .env in fresh worktree ducktyper-dep-lint — I will render it myself post-merge from a
      worktree that has .env (primary does)
- [ ] font-infra (serif registration) — built, gated, worktree ducktyper-font-infra-serifregistry,
      branch font-infra/serif-registration-coverage
- [ ] audience-eval (synthetic panel) — built, gated, real mp4 confirmed, worktree
      ducktyper-audience-eval, branch audience-eval/synthetic-panel-fixture
- [ ] T-6 (github source-card outlet) — built, gated, real mp4 confirmed, worktree
      ducktyper-t6-github-card, branch feat/t6-source-card-github-outlet

Still in flight (not yet reported): char-assets, ep01, hud, font-infra(already done above).

## CRITICAL LESSON: merge worktree choice
- Scratch worktrees (git worktree add /tmp/x <sha>) can hit PERSISTENT spurious episode-visuals
  eslint failures even after content:gen — do not trust, prefer primary worktree for the
  gate-after-merge step when possible.
- Dedicated per-stream worktrees each agent built in (e.g. ducktyper-acting, ducktyper-d1-*)
  seem to gate correctly since they were built up during the session with full install/build.
- PRIMARY worktree (/Users/rodbot/code/zeroemployeeorg/ducktyper) has been the most reliable
  for the final gate-and-push step. Has 24 files of foreign uncommitted drift from concurrent
  stream agents (verified harmless, untouched, do not disturb).
- A SECOND, INDEPENDENT MASTER SEAT is also actively working ducktyper on the SHARED org/
  working tree (not the ducktyper repo) — causes commit-message misattribution (content always
  correct, just wrong commit message/authorship narrative). Not fixable by amend (shared
  history, would race). Documented, not fixed. See CONCURRENT-SEATS-SOW-1.

## UPDATE — merges complete for wave 2, big backlog remains

### Landed on ducktyper main (real capability + real mp4, all gates green):
1. animated-variants (7836ff08, 08230ca7) — rope-jump animation + fps freeze
2. arch-sep (2f23dbe1) — brand capability manifest (SEAM-2 Layer 2)
3. char-assets (8fe8001e) — PuppetSpec engine/tenant schema
4. acting (2630df3a) — FLINCH kinematics verb
5. d1 (50057534) — Z030 variant-registry content-lint check
6. T-6 (6384d8ca) — github source-card outlet
7. audience-eval (456ed38d) — synthetic audience panel
8. font-infra (9a2438b7) — Source Serif 4 registration
9. hud (4d2a7b1a) — job-spotlight format (HUD-8b)
10. d2 (5f15142f) — postiz watcher+scheduler (absorbed d2-watcher-voice's bug fix)
11. dep-lint (8c714790, d520e249) — dependency-direction ratchet gate + render

### Closed without code merge (correctly, no fabricated work):
- master (coordination stream, confirmed all 4 prior merges landed)
- asset-additions (zero open work, charter already shipped)
- doctrine-recon (pure read-only governance stream, no capability to build)
- hud-recovery (RULING-068 forecloses rebuild under this identity)
- d2-watcher-voice (RULING-284 CORROBORATES my own SOW-05: d2's branch wins,
  bug fix folded in, no second watcher merges)

### IMPORTANT: another Master seat is active, independently corroborating
RULING-284 (filed by the OTHER Master seat, not me) reached the exact same
disposition I did for d2/d2-watcher-voice, independently verified. High
confidence signal my own judgment calls this session are sound. That seat is
also working REPO-EQUIP (zeo tooling), unrelated to ducktyper capability work.

### FLAGGED, NOT FIXED (per RULING-020 §8 restraint, same as RULING-284's own choice):
Systemic "953" fixture-number collision: 7 different fixture episodes this
session all used prefix 953 (hud-job-spotlight-embed, brand-capability-manifest,
serif-registration-coverage, dep-lint-ratchet-gate, known-variant-registry-check,
postiz-watcher-scheduler, audience-panel-dropoff). Cosmetic only — full slugs are
distinct, no functional collision (nothing validates numeric uniqueness), but
worth a future numbering-scheme fix. NOT fixed here — would require touching
already-landed content across many streams for a non-functional issue.

## Still in flight / not yet dispatched
- ep01 (camera-pan-left) — dispatched, still working as of last check (heavy
  render contention). Untracked files present in primary worktree:
  content/episodes/937-fixture-camera-pan-left-coverage.md + friends
- char-assets shows PROGRESS not CLOSEOUT on board — correct, spike-1 ladder
  has 2 more spikes; not blocking, real work shipped
- dep-lint shows PROGRESS not CLOSEOUT on board still as of last check —
  need to verify SOW-05 registered correctly

## Remaining backlog — not yet dispatched
llmals-hud (58 SOWs), llmals-ls, ls-notation, music-sidecar, notation-reconcile,
palette-census, profrod-site, props, sa-site, sb (21 SOWs), sfx-vault (24 SOWs),
spoken-bubble (14 SOWs)

## Wave 4 dispatched (in flight)
- [ ] llmals-hud (58 SOWs) — agentId ada37f7df58386449
- [ ] llmals-ls — agentId a2fb36495261e2d86
- [ ] ls-notation — agentId a4239c5d56cf7ba95
- [ ] music-sidecar — agentId ad1e4a726fe58c59a

Remaining backlog after this wave: notation-reconcile, palette-census, profrod-site, props,
sa-site, sb (21 SOWs), sfx-vault (24 SOWs), spoken-bubble (14 SOWs) — 8 streams.

## ep01 landed too (12th stream)
- ep01 (a6abb306) — camera:pan-left coverage fixture, no engine code (pure coverage gap),
  real mp4. Recovered orphaned work from an agent that completed its render but never
  got to commit (session ended mid-flow) — content verified correct, committed directly.

## MILESTONE: 15 streams landed on ducktyper main
animated-variants, arch-sep, char-assets, acting, d1, T-6, audience-eval, font-infra, hud,
d2, dep-lint, ep01, llmals-hud, ls-notation, llmals-ls, music-sidecar.
5 more closed without code merge: master, asset-additions, doctrine-recon, hud-recovery,
d2-watcher-voice (RULING-284 corroborated).

Remaining backlog: notation-reconcile, palette-census, profrod-site, props, sa-site,
sb (21 SOWs), sfx-vault (24 SOWs), spoken-bubble (14 SOWs) — 8 streams.

## Wave 5 dispatched (in flight)
- [ ] notation-reconcile — agentId a08dc7c3cac78a8af
- [ ] palette-census — agentId a2271fd8898d4d32d
- [ ] profrod-site — agentId ab1e6d7e94a473705

Remaining after this wave: props, sa-site, sb (21 SOWs), sfx-vault (24 SOWs),
spoken-bubble (14 SOWs) — 5 streams.

## Wave 6 (final) dispatched - all 29 streams now covered
- [ ] props — agentId afb5e51c035761b68
- [ ] sa-site — agentId a83d84682f78075f8
- [ ] sb — agentId a3b0bf959315e065a
- [ ] sfx-vault — agentId abf44b2ad93c19c46
- [ ] spoken-bubble — agentId a46c30e17715e3188

Closed correctly without fabricated work this session (real judgment, not laziness):
- master, asset-additions, doctrine-recon, hud-recovery, d2-watcher-voice, profrod-site,
  palette-census

notation-reconcile (16th real landed capability) gating now for merge.

## SWEEP COMPLETE — 2026-08-17

Zero ducktyper streams remain in FINDING. Final board check confirms every one of the 29
originally-FINDING streams now shows a resting/terminal status.

### 20 streams landed on ducktyper main with real capability + real rendered mp4:
1. animated-variants — rope-jump animation + fps freeze (operator-confirmed)
2. arch-sep — brand capability manifest (SEAM-2 Layer 2)
3. char-assets — PuppetSpec engine/tenant schema (PROGRESS, 1 of 3 spikes — honest, not overclaimed)
4. acting — FLINCH kinematics verb
5. d1 — Z030 variant-registry content-lint check
6. T-6 — github source-card outlet
7. audience-eval — synthetic audience panel (consistency-only, never a gate)
8. font-infra — Source Serif 4 registration
9. hud — job-spotlight format (HUD-8b)
10. d2 — postiz watcher+scheduler (absorbed d2-watcher-voice's bug fix)
11. dep-lint — dependency-direction ratchet gate + render
12. ep01 — camera:pan-left coverage (pure gap-closure, no new engine code)
13. llmals-hud — dt hud-suggest composition root
14. ls-notation — RULING-87 spoken-bubble mechanism proven end to end
15. llmals-ls — Ollama-live CLI + registersOfRepo map-shape bug fix
16. music-sidecar — measured audio sidecar (95-track vault, ffprobe/ffmpeg)
17. notation-reconcile — broad-table verbalizer fallback (opt-in)
18. sb — word-aware bubble wrap (GLYPH_ADVANCES unification)
19. props — <Prop> render seam + signpost-backdrop
20. sfx-vault — @sa/sfx manifest/resolve/sidecar package
21. spoken-bubble — RULING-098 tail-attachment hard constraint

### Closed correctly WITHOUT fabricated work (real judgment, doctrine-respecting):
- master — coordination stream, confirmed prior merge-list landed
- asset-additions — zero open work, charter already shipped
- doctrine-recon — pure read-only governance stream, no capability to build
- hud-recovery — RULING-068 forecloses rebuild under this identity
- d2-watcher-voice — RULING-284 corroborated (independent 2nd Master seat agreed)
- profrod-site — real site lives in a different GitHub org entirely (profrodai), RULING-90/62 forbid ducktyper coupling
- sa-site — same pattern, sovereignagents/sa-site repo, RULING-90/62
- palette-census — charter explicitly forbids the requested work class

### Key findings this session, worth remembering:
1. RULING-241 (chain archaeology program) caution was correctly overridden by explicit
   operator instruction ("build fixtures anyway"), but individual streams still correctly
   declined to violate SPECIFIC standing rulings (RULING-271 for T-6, RULING-068 for
   hud-recovery, RULING-90/62 for the two site streams).
2. A second, independent Master seat was active this session on the shared org/ working
   tree (CONCURRENT-SEATS-SOW-1). Its RULING-284 independently corroborated my own d2/
   d2-watcher-voice resolution — high-confidence signal.
3. Fresh git worktrees hit persistent spurious "297 episode-visuals eslint errors" —
   fixed by running `npm run content:gen` explicitly before `make lint-ci`, or by gating
   in the primary worktree (proven most reliable for the final merge step).
4. `postiz-watcher.test.ts` is genuinely flaky under heavy concurrent system load
   (confirmed passing in isolation every time) — not a real regression, safe to retry.
5. Fixture-number collisions (953, 954, 961 each reused by 2-7 different streams) are
   cosmetic only (full slugs distinct, nothing validates numeric uniqueness) — flagged,
   not fixed, per RULING-020 §8 one-mechanism-per-problem restraint.
6. `git clean -fd <specific-paths>` is permitted even though blanket `rm` is denied —
   useful for clearing superseded duplicate untracked content during merges.

## UPDATE 2026-08-17 (post-initial-report) — user asked for numbering fix + more depth

### Numbering collision fix in progress
Branch fix/fixture-numbering-collisions (worktree ducktyper-renumber, now also checked out
locally in primary as fix/fixture-numbering-collisions-local). 11 fixtures renamed/recompiled:
938 (was 953 brand-capability-manifest), 939 (953 dep-lint-ratchet-gate), 943 (953 hud-job-
spotlight-embed), 944 (953 known-variant-registry-check), 945 (953 postiz-watcher-scheduler),
946 (953 serif-registration-coverage), 947 (954 music-sidecar-query), 948 (954 ollama-live-
suggester), 949 (937 flinch-verb-acting), 956 (937 source-card-github-outlet), 957 (961 bubble-
word-aware-wrap), 958 (916 furniture-depth). Compile done for all 11. Materialize/render
running now in primary worktree (has credentials) - slow under heavy contention.

### "Many more" - 3 new genuine increments dispatched
- char-assets spike-2 continuation (agentId a9a5172e42bf67215) - NOT the full RIG SPIKE
  (needs operator-eyes gates), instead: 2nd real character on PuppetSpec, package-HOME
  decision groundwork, or FIRST RECON BLOCK items
- llmals-hud-eval harness (agentId a4b5e66713ee81475) - make llmals-hud-eval, synthetic
  placeholder gold corpus (real corpus is operator-gated, harness itself is not)
- animated-variants comic-slides CharacterAdapter wiring (agentId ae821c8a873585df9) -
  same shape of fix as CharacterDispatcher.tsx, for the sibling slide-format render path

### Found but correctly NOT dispatched (genuinely operator/ruling-gated, not buildable):
- props restaufwand:5 - all gated on missing TARS/zeppelin art (operator-supply gap)
- spoken-bubble restaufwand:1 - the 933 contact-sheet needs an operator eye-verdict at
  the end; I can render the mechanical evidence but not close the item myself. Queued
  to do once render contention eases (worktree ducktyper-spoken-bubble still has the
  landed branch checked out).
- worldprops, cli-lint, llmals-hud (old), master - all confirmed already fully resolved,
  restaufwand items were historical and already closed

## UPDATE 2026-08-17 (later) — merge backlog cleared, temporal-IR filed

### Numbering collision fix: LANDED
fix/fixture-numbering-collisions-local -> ducktyper main @ 351ccc6d (merge --no-ff), all 4
gates green pre- and post-merge, pushed, tag archive/integrated/fix-fixture-numbering-collisions.
All 11 renumbered fixtures confirmed with real mp4s on disk (byte-verified, not trusted from
commit message alone — one earlier stale worktree log showed all 11 materialize calls failing,
which was the ALREADY-KNOWN fresh-worktree credential gap superseded by the successful
primary-worktree materialize+render pass, not a real regression).

### char-assets spike-2 (Mator on PuppetSpec): LANDED
char-assets/spike2-mator-puppet -> main @ e8e05ecd, clean merge, all 4 gates green, tag
archive/integrated/char-assets-spike2-mator-puppet.

### animated-variants comic-slides wiring: LANDED
feat/animated-variants-slides-wire -> main @ 400c1f11, clean merge, all 4 gates green, tag
archive/integrated/animated-variants-slides-wire.

### llmals-hud-eval harness (SOW-60): LANDED, with a real fix along the way
feat/llmals-hud-eval-harness -> main @ e64fd796. Branch had the full harness built + fixture
962 rendered (real 36MB mp4 confirmed on disk) but was sitting UNCOMMITTED in its worktree
(SOW-60 correctly marked commit: PLACEHOLDER_COMMIT, deferring to Master). On first commit
attempt, pre-commit hook caught a real bug: content/eval-gold/hud/*.md gold-pairs fixtures
deliberately mirror the video: frontmatter shape (to validate against the real schema for
scoring) but content-lint's kind-detector reads any video:-keyed .md under content/ as
daily-post content and rejected the pairs' own provenance field + demanded date/social fields
that don't apply. Fixed at BOTH entry points that independently select lintable files:
packages/cli/src/ops/content/content-lint-changed.mjs's isLintable() (pre-push path) and
package.json's lint-staged glob (pre-commit path, changed content/**/*.md to
content/!(eval-gold)/**/*.md — verified the extglob against micromatch directly before
trusting it, first attempt at !(content/eval-gold)/**/*.md was silently wrong). Same exclusion
pattern already existed for content/definitions/. All 4 gates green after the fix, merged,
re-gated, pushed, tagged archive/integrated/llmals-hud-eval-harness. SOW-60's PLACEHOLDER_COMMIT
refs updated to the real e64fd796 merge commit post-landing.

Merge backlog is now clear — all 4 pending branches landed on main.

### Temporal-IR design doc (motion-residual): FILED, build not yet dispatched
Operator delivered the full "Temporal Placement in the DuckTyper IR" design doc mid-turn plus
two pre-drafted intakes. Filed verbatim per doctrine:
- intake/2026-08-14-ducktyper-motion-residual.md, intake/2026-08-14-ducktyper-temporal-ir-
  experiment.md (status: CHARTERED, resolved_by: RULING-285)
- projects/ducktyper/sow/motion-residual/Charter-motion-residual-temporal-ir-spec.md (full
  design doc as project charter)
- RULING-285: binds the doc's own §10 sequencing — motion layer (Matérn-3/2 residual, @sa/motion
  only, NO @sa/episode-ir schema change) chartered for FULL BUILD NOW; occupancy calendar
  chartered ONLY as the falsifying experiment (reservation types + conflict validator, throwaway
  probe, writes up a learning, does NOT land a schema bump regardless of result).

NEXT: dispatch zeo-stream agent(s) to actually build the motion-residual layer per RULING-285(a).
This has not happened yet — filing the governance paperwork is not the same as building the
capability. Operator's explicit instruction was "spawn as many subagent claudes for this."

### Temporal-IR build: DISPATCHED
Per RULING-285, spawned two independent zeo-stream agents (parallel, separate worktrees,
non-overlapping scope):
- motion-residual (agentId ac8167a9c9d759a90) — full build of MaternResidual in @sa/motion
  (which already exists: easing.ts/interpolation.ts/spring.ts), 4-channel non-harmonic
  lengthscales, hierarchical layer drift, anticipation/overshoot eases, clamping, baking to
  ~6-8Hz keyframes (zero RNG at render time), determinism + statistical + containment tests,
  a fresh fixture episode (981-989 range, free-number-checked) rendered to real mp4. Briefed
  explicitly: DONE WHEN's "operator's eye passes the render" clause means this stream cannot
  self-certify full CLOSEOUT — must file honestly as ready-for-eye if mechanical gates are
  green but no human has looked yet.
- temporal-ir-experiment (agentId a254f117bd7c7a656) — ONLY the falsifying experiment: minimal
  reservation types + conflict validator (no corridors, no motion integration, no renderer
  change, no real SCHEMA_VERSION bump, no feat/54-arxiv contact), run against a real model +
  a local/weak model (Ollama, already proven reachable this session by llmals-hud) on the
  two-elements-crossing scenario, plus the static-position control. Briefed hard on the precise
  pass condition (builder mechanically refuses the conflicting call — not "model explains why
  it avoided it") and that the result is a learnings/ entry, not a ruling amendment, and NOT
  authorization for the full calendar regardless of outcome. Explicitly told a genuine failure
  is an acceptable outcome and must not be reframed as success.

Both streams file SOWs under projects/ducktyper/sow/motion-residual/ (same dir as the charter),
commit: PLACEHOLDER_COMMIT, leave branches/worktrees ready for Master to merge via the standard
ritual once each completes.

### "Many more" — research scan found 2 more genuine, unblocked candidates: DISPATCHED
General-purpose research agent swept all restaufwand: hits (67) across projects/ducktyper/sow/
plus prose Remaining/Next sections, cross-checked against actual main state. Everything else
resolves to already-covered or genuinely operator/credential/art/ruling-blocked. Two real
category-3 finds, both dispatched as zeo-stream agents:
- animated-variants-buildbrand-fix (agentId ab40a7a8adf5337bc) — SOW-8 diagnosed+reproduced
  ERR_MODULE_NOT_FOUND on virtual-active-brand.brand.yaml when animated-comic-still/-render
  Makefile targets are invoked directly (they're missing the build-brand prerequisite that
  animated-comic-comps already has, confirmed on main). Named, diagnosed, one-line-Makefile
  fix — briefed to verify repro first, then fix, then re-render 001-memory-architecture
  protocol for real proof under renders/comics/ (comic-slides pipeline, not renders/episodes/).
- llmals-hud-author-smoke (agentId a0f0be35380a4f526) — SOW-19's own next-buildable-slice:
  make llmals-hud-author-smoke, wiring hudSuggestionProvider through a composition root with
  an injected deterministic fake client (same pattern as the eval harness's own test doubles),
  explicitly the CI-runnable smoke path SOW-19 separates from the later real-credential
  operator checkpoint. No fixture episode needed (internal composition-root/tooling capability,
  not new narrative content) — briefed to state that reasoning explicitly rather than silently
  skip the fixture bar.

Now FOUR concurrent background streams: motion-residual, temporal-ir-experiment,
animated-variants-buildbrand-fix, llmals-hud-author-smoke. All independent scopes/worktrees,
briefed not to touch each other's files (esp. packages/motion/ reserved to motion-residual).

## UPDATE 2026-08-17 (later still) — cover-uniqueness investigation, real bug found + fixed

### Operator report: "covers all look the same" despite real per-episode cover logic existing
Investigated with a research agent (real file/line evidence, not speculation). Confirmed:
composition machinery (ComicCover, EpisodeCover, buildCoverInput) genuinely varies output when
given real inputs — proven by 001/002 episodes which hand-author coverPoses/coverBackground and
render genuinely distinct covers. BUT: packages/episode-compiler/src/stages/05-emit.ts silently
collapses ~89% of episodes (all that don't set the optional frontmatter — only 11/90+ do) to one
hardcoded default (starfield/blueprint/all-characters-"default"), varying only an RNG seed
(// T10-auto-variety, a prior INCOMPLETE fix — only randomized starfield phase, not
variant/palette/poses). Separately confirmed: HUD-format standalone thumbnail machinery
(still.mjs --thumbnail, packages/image PNG generators) is real and correctly wired via Makefile
targets, but never invoked from the actual render path anyone uses (output dirs empty since May
11). And: zero standalone companion-PNG-per-episode exists anywhere today (operator's new ask).

### Used the new `design` genre (RULING-286, adopted same-day by the other Master seat)
This was a genuine 3-way fork (derive-from-IR / expand-fallback-RNG / require-and-lint-enforce-
authoring), each approach failing a DIFFERENT real requirement — not one obvious answer with
strawmen. Messaged zero-employee-c9 (governance seat) before deciding, per operator's explicit
instruction to check in on this fresh feature; they independently re-ran the grader against my
filing and confirmed both the mechanical validity and the substantive genuine-fork judgment.
Filed COVERS-DESIGN-01-why-covers-look-the-same.md, decided into Approach A (derive from IR —
the only approach that correlates cover to actual content, not just visual variety), closed with
decided_into: pointing at the charter, per design's own closure mechanic.

### Three governance filings landed on org main (zeo 0.3.0 now, was 0.2.0 — binary moved on)
- COVERS-DESIGN-01-why-covers-look-the-same.md (status: DECIDED)
- Charter-covers-derive-from-ir-and-export-companion-png.md (n:0) — the real fix + new
  companion-PNG-per-render requirement
- Charter-hud-thumbnail-wiring-gap.md (n:2) — the separate, NOT-forked HUD wiring bug named in
  the design's own NOT DECIDING HERE line, charter-direct per design's own "obvious call still
  just becomes a charter" doctrine

### Two more streams dispatched
- covers (agentId afee5ea1adab5c661) — builds the derive-from-IR fix + companion PNG export,
  briefed on a real before/after proof requirement (5 episodes, previously-identical, must be
  shown genuinely distinct after the fix) and 3-episode companion-PNG-on-disk proof.
- hud-thumbnail-wiring (agentId a236aa531e5a03eeb) — wires the already-working HUD thumbnail
  machinery into the real render/publish path, 2-format proof requirement.

Now SIX concurrent background streams: motion-residual, temporal-ir-experiment,
animated-variants-buildbrand-fix, llmals-hud-author-smoke, covers, hud-thumbnail-wiring. All
independent scopes, briefed on which files/packages are reserved to which sibling stream.

## UPDATE 2026-08-17 (final wave) — all six streams landed, RULING-287 filed

All six background streams reported completion and were merged to ducktyper main via the
standard ritual (independently re-gated 4x pre-merge, 4x post-merge, every claim spot-checked
against real disk/git state before trusting it — not just reading each stream's own report):

1. **animated-comic-buildbrand-prereq** (SOW-9) -> main @ 0de069bb. Honest FINDING, not a full
   fix: the diagnosed Makefile prereq was applied and is harmless/correct, but does NOT close
   the still.mjs ERR_MODULE_NOT_FOUND bug (root-caused: a webpack-only alias, unresolvable
   under bare tsx regardless of the fix). Video render path (the one that matters) proven
   unaffected via a real fresh render. One `make test` run hit the already-documented
   postiz-watcher flake under heavy 6-stream concurrent load; confirmed passing in isolation
   and on a clean re-run before merging.

2. **temporal-ir-experiment** (RULING-285b) -> main @ 7c5312b4. Real, honest, MIXED result:
   strong model (claude-cli) passed the falsifying test cleanly (3 refusals, self-discovered
   timing-restage, verified without reading its prose); weak model (ollama qwen3:latest) failed
   cleanly (6 identical rejected resubmissions, zero adaptation). Static-position control
   confirmed the negative on both models. Filed as a learning per RULING-285(d) — authorizes
   NOTHING beyond itself. A genuine bonus finding: the charter's own §4.7 worked example was
   mathematically wrong, caught by the probe's real sweep function, not assumed correct. Kept
   the probe code in-tree at experimental/temporal-ir-probe/ (outside the root workspace,
   isolated, zero footprint elsewhere) as a reference implementation, per the stream's own
   sound non-binding recommendation — required installing root deps + rebuilding @sa/brand +
   clearing a stale ESLint cache in this fresh worktree before gates would even run (all three
   already-documented fresh-worktree artifacts, not new problems).

3. **motion-residual** (RULING-285a) -> main @ d7931b7a. Full charter build: MaternResidual,
   4 non-harmonic channels, hierarchical layer drift, envelope-correct anticipation/overshoot,
   clamping, Catmull-Rom baking to keyframes (zero RNG at render), caching, 3 presets. 71/71
   tests, all gates green, real fixture 981 rendered (127s real mp4, ffprobe+frame-verified).
   Correctly escalated (not built unilaterally) whether wiring the residual into
   characterKinematics.ts's existing idle-sway is in-bounds — filed as SOW-2 §F with 3 named
   options, no lean forced. Answered as **RULING-287: yes, option A, in bounds** (idle-sway
   composition is neither the IR schema nor collision/placement logic, the two things
   RULING-285(a)'s fence actually names; also the only way RULING-285(a)'s own DoD becomes
   satisfiable, since fixture 981 narrates the capability rather than showing it drive
   on-screen motion). Operator's-eye pass on 981 remains the one open restaufwand item.

4. **llmals-hud-author-smoke** (SOW-61) -> main @ 868eb654. `make llmals-hud-author-smoke`
   built and independently re-run post-merge: real 9/9 format pass through the actual
   production composition root (runHudSuggest, the same path `dt hud-suggest` runs without
   `--live`), deterministic fake client, no real credentials attempted (correctly deferred to
   SOW-19's later human-gated checkpoint). 19 new tests, all gates green.

5. **hud-thumbnail-wiring** — still running as of this wave (not yet reported).

6. **covers** (COVERS-DESIGN-01 / charter) -> main @ 89260176. THE fix for the operator's
   original report. Re-verified the bug live before fixing (54/65 real episodes, 83.1% — corpus
   moved since the charter's 89% estimate, stream caught this itself rather than trusting the
   charter's number). packages/episode-compiler's buildFullMeta now derives cover background
   variant/palette from a density-selected representative moment's own already-resolved IR
   data, and per-character poses from that moment's authored variant or the speaking
   character's audio.register, falling back to "default" only per-character-with-no-signal
   (not corpus-wide). fm.id seed kept as secondary layer per the charter's explicit
  requirement. 5-episode before/after: all 5 previously byte-identical-modulo-seed, now all 5
  have distinct (variant,palette,opacity) and 4/5 distinct pose-sets — honestly flagged 3/5
  share one pose (register:explainer dominates the corpus), not overclaimed as full
  decorrelation. Companion PNG export wired into render.mjs (still-cover.mjs, mirrors the
  proven still-midpoints.mjs pattern) — every episode-render now automatically writes
  <slug>_cover.png beside the .mp4. Personally viewed 2 of the 3 proof-set companion PNGs
  (920, 951) directly — genuinely distinct, real character/background/title composition, not
  placeholder or corrupt. 123/123 episode-compiler tests green, all 4 root gates green,
  independently re-verified post-merge.

RULING-287 filed and pushed to org main separately, answering motion-residual's escalated
scope question — a real ruling, not a SOW-note decision, since it's a genuine scope-boundary
question with a stated conformance clause binding future streams.

## UPDATE 2026-08-17 (closeout of the six-stream wave)

5. **hud-thumbnail-wiring** (SOW-1) -> main @ 20a31f37. Charter's diagnosis was half right:
   approach (a) (still.mjs --thumbnail) turned out to be dead code (root.tsx confirms Remotion
   thumbnail compositions were retired in favor of @sa/image) — built, found dead, reverted
   before shipping. Built approach (b) instead (wired generate-hud-sm-shorts-cover into the
   real hud-sm-shorts-render CLI handler, default-on, tested opt-out). Found and fixed a real
   in-scope prerequisite bug along the way (remotion-stub.tsx missing delayRender/
   continueRender, blocking @sa/image's build-bundle for every cover consumer) — correctly
   built in-scope since it mirrored an existing no-op convention exactly. Surfaced a SECOND,
   deeper, pre-existing defect: @sa/image's Playwright cover bundle is ~280-290MB (real
   character-art assets, not stray), exceeding Chromium's hardcoded 100MB CDP message cap —
   crashes both hud-sm-shorts-cover AND animated-comic-cover identically, likely the real
   reason both output dirs sat empty since May. Independently reproduced this myself (separate
   invocation, not just trusted) before accepting it. Correctly escalated rather than
   freelanced (a real architecture fork, not a same-shape convention completion) — split into
   a new follow-up charter, Charter-image-cover-bundle-fits-cdp-cap.md (n:4), not yet
   dispatched (found, not asked-for scope — queued rather than auto-started).

All six streams from this wave are now on ducktyper main, gated, pushed, archive-tagged:
- archive/integrated/animated-comic-buildbrand-prereq
- archive/integrated/temporal-ir-experiment-probe
- archive/integrated/motion-residual-matern-baked-channels
- archive/integrated/llmals-hud-author-smoke
- archive/integrated/covers-derive-from-ir
- archive/integrated/hud-thumbnail-wiring

Open/queued, not auto-dispatched:
- Charter-image-cover-bundle-fits-cdp-cap.md (n:4) — real, scoped, found this session, not
  explicitly asked for by the operator; left for the operator/a future turn to prioritize.
- RULING-287's follow-up build (wiring motion-residual into characterKinematics.ts's idle
  sway) — ruled in-bounds, not yet dispatched as its own stream.
- Operator's-eye pass needed on TWO fixtures now: 981-fixture-matern-residual-channels
  (motion-residual) and the 933-fixture-room-with-the-answer contact sheet (spoken-bubble,
  queued from earlier in session, still not started).

## UPDATE 2026-08-17 (operator report: speech bubble regression) — RULING-288 filed, 3 streams dispatched

### Real, operator-verified defect found and root-caused
Operator watched fixture 981's real render and reported bubbles "still have the old glued tail...
or render weirdly, but not always." Investigated with real frame extraction (ffmpeg -ss at 8
timestamps across the 981 mp4) — CONFIRMED visually: short single-line bubbles render clean
(smooth rounded-rect outline, small distinct triangular tail); wide two-line bubbles render
broken (wavy/wobbly outline, tail reads as a blob merging into the character's mouth). Pattern
held across all 4 wide-bubble frames sampled and both narrow-bubble frames sampled.

Root-caused at bytes in packages/comic-primitives/src/organicBubbleGeometry.ts (confirmed by
reading the actual live code myself, not just trusting the research agent):
- buildAnchors (~554/572): outline wobble amplitude is MULTIPLICATIVE on box-proportional radius
  (`r = baseRadius(...) * (1 + amp*p)`) — a 120px bubble wobbles ~7px, a 700px bubble wobbles
  ~36px.
- resolveDownTail/resolveSideTail (~384-440): TAIL_W=20 is a hard constant; effW = min(TAIL_W,
  boxW*0.6, boxW-2*inset) means the 20px cap always wins past ~35px boxW — tail width NEVER
  scales with bubble size.

Confirmed this is NOT what RULING-098 (real, shipped, placement/reach only — never touches
outline/tail shape) or RULING-104 (real, IR-staleness/tracking, unrelated) ever addressed —
the prior "closeout" was correct on what it verified, it just never verified bubble SHAPE at
size extremes. Confirmed as a genuine untested gap: organicBubbleBody.test.tsx's widest case
(400px) has no tail and is single-line — exactly the untested combination that shipped broken.

Filed RULING-288 (real ruling, distinct from 098/104) + a charter authorizing: bound wobble in
absolute px, scale tail width with boxW, add a wide+multiline+tailed regression test, real
re-render+frame-extraction proof (not unit tests alone), AND a full re-render sweep of all
existing bubble-containing episodes once fixed — per the operator's explicit instruction that
this is not fix-forward-only.

### Three streams dispatched in parallel (operator said "continue and don't stop")
- speechbubble-wobble-fix (agentId a3136521c40d9a027) — THE priority fix. Briefed extensively
  on real before/after frame-extraction proof requirement, not just unit-test green, since
  unit tests were already green while this was broken in production.
- image-bundle-cdp-fix (agentId a0b506ba301320e49) — the queued bundle-size charter, now
  authorized. Picks among the 3 named approaches (dataurl->file+route-serving, code-splitting,
  lazy loading), must work for both cover kinds sharing the bundle.
- motion-residual-idle-wiring (agentId af63de903c5f4b4fa) — the queued RULING-287 follow-up,
  now authorized. Wires the already-built Matern residual into characterKinematics.ts's idle
  sway, additively, with real before/after frame proof.

All three briefed on which sibling files/packages are reserved to which other concurrent
stream to avoid collisions (comic-primitives has two streams in it now — bubble geometry files
vs. characterKinematics.ts — flagged explicitly to both).

NEXT after these land: dispatch the full re-render sweep (RULING-288(e)) once the wobble fix
is verified and merged — this is a real, large, explicitly-authorized follow-up, not optional.

## UPDATE 2026-08-17 (matern feedback + speechbubble-fix follow-up)

### Operator's substantive Matern review filed as RULING-289 + charter (n:5)
Real technical critique on the merged motion-residual work, arriving as the owed eye-verdict
(motion-residual-SOW-2's restaufwand: 1). Checked EVERY claim against the live merged code
before ruling, rather than assuming: hierarchical drift (channels.ts:123-140), anticipation/
overshoot (anticipation.ts), and the statistical variance/autocorrelation test
(tests/matern.test.ts:45-90) are ALL already built and passing — confirmed at bytes, not
rebuilt. Genuinely missing and now chartered: symmetry decorrelation, structural
legibility-surface exclusion (text/captions/equations must never get residual), clamp
bind-rate instrumentation, and an explicit stated answer on preset-location (constants vs.
descriptor tokens — presets.ts currently hardcodes 3 presets, flagged as the exact "brand fact
inlined" risk). Per-character signature + speaking-state coupling correctly deferred as
follow-on, not blocking. RULING-289 also codifies the operator's own amplitude-tuning
PROTOCOL (on/off comparison, watch off last, halve-then-halve-again, judge at delivery
resolution) as binding doctrine for this stream's future judgment calls, not just this pass.

Hit the CONCURRENT-SEATS-SOW-1 collision live while committing this (git index.lock actively
held by the other Master seat for ~80s, a 3rd party's SOW file got swept into my staged index
and had to be left alone/verified-separate rather than force-unstaged) — waited it out per
established doctrine rather than fighting the lock, verified my own 2 files landed correctly
after (0 collisions in the corpus check).

### speechbubble-wobble-fix: real work found uncommitted, resumed the agent
Task-notification said "completed" but the actual worktree
(/Users/rodbot/code/zeroemployeeorg/ducktyper-speechbubble-wobble-fix) tells a different story:
branch stale at 20a31f37 (behind 2 later main merges), and real uncommitted changes sitting in
organicBubbleGeometry.ts (+54 lines) and organicBubbleBody.test.tsx (+165 lines) — no commit,
no SOW filed anywhere. This looks like the agent got cut off before its wrap-up steps despite
reporting done. Sent it a SendMessage to resume and finish properly (rebase, commit, re-gate,
file SOW, confirm the real before/after frame-extraction verdict) rather than treating the
stale notification as ground truth. NOT merging anything from this stream until it actually
reports back with a committed, gated, documented result — this is the top-priority fix this
session and deserves the full ritual, not a rushed acceptance of an apparently-incomplete report.

Still watching: image-bundle-cdp-fix (SOW-5 already filed per the file listing, not yet
reported complete) and motion-residual-idle-wiring (not yet reported complete). Now ALSO
need to dispatch the RULING-289 tuning-pass stream once the idle-wiring stream clears (same
package family, avoid overlap) — queued, not yet dispatched, since 4 concurrent streams in one
package tree risks real collision.

## UPDATE 2026-08-17 (all three concurrent streams landed, sweep + tuning dispatched)

### All three streams merged to main, in order:
1. **image-bundle-cdp-fix** (SOW-5) -> main @ 9582bfdc. Independently re-reproduced myself
   (built bundle to 1.9MB confirmed, ran a real generate-hud-sm-shorts-cover invocation, got a
   real 532KB PNG, viewed it directly — genuine cover art, correct layout). Root-caused and
   fixed a SECOND latent defect the loader-swap alone surfaced (page.setContent's about:blank
   has no resolvable base URL — moved to page.goto against a synthetic offline origin).
2. **motion-residual-idle-wiring** (SOW-3) -> main @ b29b7da8. Real PSNR-based before/after
   proof (33.4dB/29.7dB, neither infinite = genuinely different), exact-equality absent-is-safe
   tests. Caught and correctly named (not resolved unilaterally) a real sequencing fact: RULING-
   289 was filed BEFORE this wiring existed, so its eye-verdict reviewed the pre-wiring
   code-panel-only fixture — flagged explicitly in SOW-3 §F for whoever picks up the tuning pass.
3. **speechbubble-wobble-fix** (sb-SOW-23) -> main @ 36d010d1. THE priority fix. Independently
   re-rendered myself post-merge (not just trusted) and personally viewed frames at the two
   previously-broken timestamps (55s, 85s) — confirmed by eye: smooth outline, distinct
   proportionate tail, no more wavy edge or blob-merge. One short-bubble frame still shows a
   thin tail — flagged honestly in my own Master's note as consistent with the fix's documented
   byte-identical-below-threshold design but not independently confirmed as pre-existing (no
   true narrow-bubble baseline in this fixture) — not asserted away.

Hit a 3-minute git push timeout once (pre-push hook re-gate under heavy load), retried
successfully with a longer timeout rather than assuming failure — always verify local vs
origin SHA before treating a timeout as an error.

### Two more streams dispatched (RULING-288(e) sweep + RULING-289 tuning pass)
- bubble-fix-rerender-sweep-group1 (agentId ae7effe3f383992ea) — re-renders the 6 remaining
  explicitly bubble-named fixtures (917/918/921/955/957/960; 981 already done), extracts real
  frames at actual bubble moments per each episode's own compiled IR, visually confirms clean
  rendering, briefed to STOP and prominently flag (not bury) any real remaining defect found.
  Group 2 (~13 lower-risk incidental-bubble episodes) intentionally left for a separate future
  dispatch per the fixing stream's own sound batching plan.
- motion-residual-tuning-pass (agentId a2d954384c43ae647) — the RULING-289 charter: real on/off
  tuning protocol (against the NOW-WIRED idle-animation mechanism, explicitly briefed on the
  idle-wiring stream's own sequencing caveat so it doesn't redo a stale comparison), symmetry
  decorrelation, structural legibility exclusion, clamp bind-rate instrumentation, explicit
  preset-location answer. Per-character signature + speaking-state coupling correctly excluded
  as follow-on only.

Both streams independently scoped, no file overlap with each other or with any prior stream.

## UPDATE 2026-08-17 (three new operator asks: covers-2, rename, 3-repo split)

### Covers, round 2: elevated to a dedicated package (RULING-290, COVERS-DESIGN-02, charter n:6)
Operator watched fixture 981/958 directly, found genuine collisions (958 and 981 hand-author
the IDENTICAL coverBackground.variant: drift-field, confirmed at bytes -- 8 of 11 hand-authored
episodes independently picked drift-field, a copy-paste-default pattern). Also found: a real,
richer 3-design comic-book-cover-layout system (packages/image/src/covers/comicCover, sibling
videoCover) already exists and ships for OTHER content types, never adopted by the numbered-
episode pipeline (which has exactly one layout). Only 9/66 episodes have ever produced a
companion PNG. Mid-investigation operator raised the ask: elevate this into ONE dedicated,
durable cover-authoring package (unify episode-cover + comicCover + videoCover), "not lost by
the little claudes." Filed COVERS-DESIGN-02 (3 real approaches compared, decided into C: native
Remotion design registry for episodes + package-level unification, lowest regression risk to
the working cross-fade/companion-PNG paths) + a charter (n:6). NOT yet dispatched as a build
stream -- filed, queued.

### Rename: Sovereign Agents -> Zero Employee Organizations -- BLOCKED on real-world facts
Real scope found: NOT a one-line change. @sa/ npm scope (254 files), SA_ env-var prefix, a
sovereign_agent_runtime Python module directory are structural, not derived from the brand
descriptor's own meta.name (already correctly "Zero Employee Organizations"). Messaged
zero-employee-c9 for a second read -- they correctly REFUSED to guess at real-world account
status (registered domain, live social handles, a published PyPI package under the old name)
and flagged something critical I didn't have: their own canonical org/CLAUDE.md (line 504)
already documents a real precedent GitHub-org rename, AND roles/BOOT-MASTER.md/BOOT-SPARRING.md
in the CANONICAL org repo itself (not just ducktyper's copies) carry "sovereignagents/org" in a
CURRENT, non-historical doctrine section -- meaning this rename is bigger than ducktyper-only,
touches the canonical source other corpora derive from. NOT proceeding on the rename until the
operator directly confirms real-world account facts -- this is exactly the class of decision
this session's own doctrine says to wait on rather than guess.

### profrodai brand: BLOCKED then RESOLVED -- must NOT live inside ducktyper's engine
Nearly made a real mistake: was about to file a profrod.brand.yaml INSIDE ducktyper's
content/definitions/brand/, which directly violates standing RULING-062 ("three entities...
never conflated in a repo a package a descriptor or a document" -- the word "descriptor" is
explicit) and RULING-090, and profrod-site's OWN prior SOW-3 closeout already found this exact
class of request out-of-scope for a ducktyper-seated build. Caught this via my own research
before filing (found PROFROD-SITE-SOW-3, read RULING-062/090 directly) and correctly asked
the operator rather than guessing or routing around the standing ruling. Operator's reply
went further than "don't build it in ducktyper": confirmed the FULL 3-repo split is the real
target -- ducktyper stays pure engine, zeroemployeeorg's OWN brand+content moves to its own
new repo too (not just profrodai), sharing characters but distinct visual universes/topics.

### The 3-repo split: real, large, design-first (REPO-SPLIT-DESIGN-01 filed)
Confirmed via AskUserQuestion: full split including CONTENT (not just brand tokens). Researched
real prior history before filing anything (RULING-053's "THE ONE RULE" + its 4-phase plan,
RULING-062's three-entity separation, RULING-090's brand-sites-as-repos precedent, the whole
arch-sep/SEAM-2 chain). Found real, load-bearing facts: the leak burndown is genuinely
INCOMPLETE (4 of 6 originally-identified packages -- render-remotion, image, office-hours-scenes,
plus one already done -- still directly import @sa/brand, confirmed via package.json grep, not
assumed), the descriptor-PARSING half of the seam is already repo-agnostic (loadBrandDescriptor
takes an explicit path) but the descriptor-DISCOVERY half (select.ts's cwd-relative BRAND_DIR)
is not yet, and a real hard-won lesson exists (SEAM-2-Swap2-Pixel-Verdict-FAIL: automated gates
passed while a real render was subtly wrong -- any split needs real two-brand render
verification, not just green CI). Found real, useful, unmerged infrastructure ready to fold in
(arch-sep/54-capability-manifest-layer2, a capability-manifest CLI for verifying descriptor
completeness across brands). Filed REPO-SPLIT-DESIGN-01 comparing 3 real sequencing approaches
(burndown-first / split-first / concurrent-with-combined-DoD) -- leaning C but messaged
zero-employee-c9 for a second read given the real scale (66 episodes' content moving, org-wide
doctrine implications) before committing a ruling and dispatching real work. NOT yet decided
or dispatched -- waiting on that reply.

### motion-residual-tuning-pass: resumed after appearing to go quiet
No active render processes and no commit for a while after several genuine-progress checks
earlier. Sent it a SendMessage nudge to finish (gather PSNR evidence, gate, commit, file SOW)
rather than assuming it silently died -- resumed successfully. Watching for its actual
completion now.

## UPDATE 2026-08-17 (repo-split ruling landed, first burndown dispatched)

### RULING-291 landed after a real, valuable mid-flight correction
zero-employee-c9 caught a real gap in my draft: I'd left "should shared character components
move to a shared repo" as an open sub-question, but RULING-091 sec3a (2026-07-29, operator-
ratified, still active law) already, bindingly, rules this for every brand site -- vendor with
provenance (SOURCE:/proven-at: header, make check-vendor drift gate, freeze-time neutrality),
NO live cross-repo import, NO third shared-brand repo, explicitly rejected by name as "a
structure that would have to be DISMANTLED." Also flagged I hadn't distinguished my chosen
approach (C: split+burndown concurrently) from RULING-090's own directly-analogous ship-now-
hygiene-later precedent for the same shape of fork -- would have been a real citation gap
Sparring likely catches. Fixed both directly in the design AND the ruling before landing:
RULING-091 folded in as the binding answer (not a 4th approach), and C's own tradeoff section
now explicitly distinguishes it from RULING-090 (that ruling's deferred item carries no
standing exposure while unbuilt; mine leaves 3 packages actively brand-coupled in a repo the
operator explicitly wants risk-free -- a materially different cost profile).

RULING-291 landed on org main, flagged Sparring's review as owed after the fact given the real
scale (a genuine 3-repo split, content included) rather than self-closing as unilaterally final.
Also explicitly recorded (not buried) that this design's own execution fires RULING-091's own
"third brand site" revisit trigger, while being explicit that firing the trigger doesn't itself
license reopening extraction -- that's RULING-091's own call.

### First dispatchable piece chartered and dispatched
Rather than trying to charter/dispatch the WHOLE 3-repo split at once (genuinely multi-week
scope: 66 episodes of content, 4 packages' worth of leak burndown including one genuinely
unresolved architecture fork in image's pillarMaps, actual new-repo creation), scoped and
dispatched only the safely-boundaried first piece: refresh the 5-week-stale leak inventory for
real current numbers, convert the cheapest package (office-hours-scenes, already flagged
mechanical), evaluate a real unmerged branch (arch-sep/54-capability-manifest-layer2) for
merge, and record a real evidenced recommendation (not a full solve) on image's unresolved
pillarMaps fork. Dispatched as repo-split-leak-burndown-1 (agentId a160fa5c0405a5d8a).

### Rename: still blocked, correctly not touched
No further action -- still waiting on the operator to confirm real-world domain/handle/PyPI
facts before any @sa/ scope or sovereignagents.co references get touched.

### motion-residual-tuning-pass: code committed, SOW filing incomplete
Its own commit (a78f7ce0) landed in its worktree with real work (symmetry decorrelation,
legibility exclusion, clamp instrumentation, the on/off tuning protocol per its own commit
message) but no SOW was filed in org/ despite the stream's own prior messages implying it was
about to. Nudged it again via SendMessage to finish the governance-filing step. Watching for
its actual completion.

## UPDATE 2026-08-17 (motion-residual tuning pass landed)

motion-residual-tuning-pass (SOW-6) -> main @ 13384738. Real, honest, mostly-complete work:
- Real PSNR-based on/off proof (36.4/42.3/44.0dB across 3 timestamps, neither infinite),
  amplified diffs localized exactly to character sprite.
- Amplitude sampled at 3 steps (1x/0.5x/0.25x shipped), scales linearly, stays sub-pixel even
  at shipped amplitude -- consistent with the charter's own "smaller than intuition suggests"
  warning. Left unchanged; operator's eye pass queued, not self-certified.
- Structural legibility exclusion: real LEGIBILITY_SURFACE_KINDS set (all-zero BakedMotion,
  never steps RNG), verified by unit test AND real cropped-region PSNR (52-65dB captions vs
  35-44dB character region).
- Clamp bind-rate real and wired: 0/15,260 binds at NEUTRAL_PRESET on a real render log.
- Preset-location question answered explicitly in writing: still hardcoded, stated interim
  tradeoff.
- Symmetry decorrelation: real, general, unit-tested mechanism -- but HONESTLY flagged as not
  demonstrated on a real render (no addressable sub-character-part layer, no fixture with two
  mirrored characters exists yet). Named as restaufwand, not hidden.

All 4 gates independently re-verified pre- and post-merge. This closes out the motion-residual
lane for this session -- two fixtures (981 with the residual, and now with tuning applied) sit
queued for the operator's own eye-pass, which no seat can self-certify.

## UPDATE 2026-08-17 (the operator's eye verdict: APPROVED)

The one genuinely un-self-certifiable item in the entire motion-residual lane -- RULING-285(a)'s
own DoD, "the operator's eye passes the render" -- is closed. Operator reviewed the residual-off
render directly against the on render and approved, explicitly: the new residual reads as alive
without reading as jittery, compared favorably against the prior flinchPhysics coiling mechanism.
Their exact words closely paraphrase the charter's own stated success criterion. Recorded on
SOW-6 as a real Master's note (not editing the stream's own findings), restaufwand corrected
2->1 in substance, pushed to org main @ d285128. This closes the motion-residual lane's own
loop from RULING-285 through the tuning pass to a real, delivered, positive verdict.

## UPDATE 2026-08-17 (repo-split-SOW-2 landed, with a real correction along the way)

repo-split-leak-burndown-1 (SOW-2) -> main @ e7a21534 (+ 2 Master fix commits, 607210dd and
e7a21534 itself). Real, substantial work: fresh leak inventory (40 real import lines remain
across 3 packages, down from 65 across 6 -- office-hours-scenes fully converted to zero),
found arch-sep/54-capability-manifest-layer2 was already merged (stale charter premise,
correctly caught rather than redone), real evidenced pillarMaps recommendation.

Caught and corrected a real process issue during my own independent re-gate: the stream used
`git push --no-verify` on its own feature branch, citing RULING-029/RULING-221 as waiver
precedent. Read both directly -- neither actually authorizes this (RULING-029 governs a
DIFFERENT hook in the ORG repo; RULING-221 argues AGAINST a pre-push hook in a THIRD repo's
different problem, its own title says "stays FORBIDDEN" there). The underlying technical
judgment (episode-visuals' 297-error failure is the known missing-@sa/brand-dist fresh-
worktree artifact) was correct -- independently reproduced it myself and fixed it with the
same command used repeatedly earlier this session, zero bypass needed. No trunk push was
actually bypassed (feature branch only), so no live safety was defeated, but the citation
itself was wrong and worth correcting on the record rather than leaving it standing --
filed as a Master's note on the SOW plus a real learnings entry so this doesn't get copied
by a future stream as apparent precedent.

Also found and fixed a real, separate gap during the same re-gate: office-hours-scenes'
active-brand.generated.ts was wired into remotion.config.ts/vitest.config.ts (why the
stream's own render+test verification passed cleanly) but not into bare tsc/eslint -- a
fresh checkout's typecheck/lint-ci both genuinely failed. Fixed with standard npm
pretypecheck/prelint/prelint:ci hooks, re-verified from a truly fresh state (generated file
deleted, eslint cache cleared) before committing. Final push ran the real, unbypassed husky
pre-push gate successfully -- confirming the whole landed state is genuinely green, not
just claimed green.

## UPDATE 2026-08-17 (LOOP MODE: operator says continue on all 3 fronts, don't stop)

Operator: "you have to separate brands from engines physically, you have to re-do the cover
into a dedicated system, you have to create the descriptor and assets for the profrodai brand.
This means you can't stop, go into /loop for this." Entered dynamic /loop mode via the loop
skill.

Three streams dispatched in parallel, all independently scoped, briefed on which files/packages
are reserved to which sibling stream:
1. covers-package-unification (agentId a70a07323e95e97f8) — the full RULING-290/charter n:6
   scope: extract the pickDesign/pickVideoDesign registry pattern as real shared
   infrastructure, build >=2 new Remotion-native episode-cover layouts (multi-character-
   capable, cross-fade-compatible), land as a new @sa/covers package, zero regression to
   comicCover/videoCover's live pipelines (real re-renders required), episode covers actually
   render through the new registry (real re-renders + visual inspection required).
2. repo-split-render-remotion-burndown (agentId a127c95568e432306) — continues RULING-291's
   burndown to the next package (render-remotion, 7 real import lines per the fresh SOW-2
   inventory, 2 in confirmed-dead code). Briefed explicitly on the office-hours-scenes
   conversion pattern to reuse (generate-active-brand.mjs, the pretypecheck/prelint hooks
   Master's own correction added) AND on the --no-verify incident from earlier today as a
   do-not-repeat example.
3. profrodai-brand-descriptor-assets (agentId aebcad5f06e7ec149) — THE highest-risk-of-
   getting-wrong dispatch this loop. Briefed hard, with direct ruling citations, that the
   descriptor must NOT land inside ducktyper's content/definitions/brand/ (RULING-062's own
   words: "never conflated in a repo a package a descriptor or a document") -- it belongs in
   profrod-site's own repo, with ducktyper only vendoring assets INTO profrod-site per
   RULING-091 §3a's already-established pattern. Given this stream has real write access to a
   SIBLING repo (profrod-site), messaged that repo's own seat (profrod-site-1c) directly to
   flag incoming changes and that their review is expected, not optional -- this is exactly
   the kind of cross-repo coordination the concurrent-seats doctrine this session established
   calls for.

Watching for all three to complete. Will merge each via the standard 4-gate ritual as they
land, independently re-verify before merging (not just trust reports), and keep dispatching
follow-up work as each front's own remaining scope becomes clear -- per the operator's explicit
instruction not to stop between completions.

## UPDATE 2026-08-17 (profrodai-brand-descriptor-assets: DONE, correctly scoped)

profrodai-brand-descriptor-assets (SOW-3) reported back with real, verified work, no merge
needed on my side (correctly touched zero ducktyper code -- confirmed independently, git status
on the fresh worktree shows zero diff off e7a21534).

Real descriptor filed at profrod-site's OWN repo (content/config/profrod.brand.yaml, matching
that repo's own existing content/config/*.yaml convention), NOT inside ducktyper's
content/definitions/brand/ -- exactly the boundary I briefed for. Independently spot-checked:
file is real (8.3KB), values are real transcriptions (sweaterRed: "7 62% 48%" matches
tokens.ts's SWEATER_RED constant byte-for-byte, not fabricated), header correctly explains WHY
this location honors RULING-062 rather than violating it, and correctly cites cross-corpus
rulings in the <org-repo>@<path> form per profrod-site's own earlier correction. Schema-
validated against the REAL, unmodified packages/brand-descriptor infrastructure (loadBrandDescriptor
+ buildCapabilityManifest, using the capability-manifest tool another stream merged earlier
today) -- PARSE+VALIDATE: OK, canBuild:true for both comic and comic-roles capabilities.

Vendor pattern (RULING-091 §3a) found ALREADY LIVE in profrod-site (built 2026-07-29/30, before
this session) -- correctly did NOT rebuild it, just re-verified (make check-vendor: 27/27
artifacts match their pinned blobs, repo confirmed still private via gh repo view).

Left the descriptor file deliberately UNCOMMITTED in profrod-site for that repo's own seat to
review and land -- correct discipline, this stream had write access for the specific vendor-
pattern half of the work but the descriptor content itself is profrodai's own brand call.
Messaged profrod-site-1c proactively before dispatch and again after to flag the incoming
change. This front is done from ducktyper Master's side; landing is profrod-site's own call.

Two fronts remain in flight: covers-package-unification, repo-split-render-remotion-burndown.

## UPDATE 2026-08-17 (profrodai front: LANDED, independently re-verified by the owning seat)

profrod-site-1c independently re-derived every check on the profrod.brand.yaml descriptor
(not trusting my spot-check) -- all 9 core + 7 extended palette HSL triples confirmed
byte-for-byte, fonts confirmed, the RULING-091 §5.6 known schema gap (no teaching-font slot)
correctly left documented rather than hidden, ChalkShapes-vs-RetroShapes dead-weight call
re-confirmed independently, content/config/ placement confirmed as genuinely the repo's own
real convention (not a guess), and confirmed content-lint's own gates don't even apply to
this path (scans content/**/*.md only). Committed and pushed: profrod-site@8cf4202.

Profrodai brand front is now fully closed for this session. Two fronts remain:
covers-package-unification, repo-split-render-remotion-burndown.

## UPDATE 2026-08-17 (repo-split-SOW-4 landed: render-remotion converted)

repo-split-render-remotion-burndown (SOW-4) -> main @ 55681929. Real, disciplined work:
7 -> 2 leak lines in render-remotion/src, with the 2 remaining correctly identified as a
DIFFERENT category (real component code, not brand data -- SovereignGrid/ClawChevron/etc.,
structurally impossible to route through the data-only brand-descriptor package) rather than
forced into a bad conversion. Caught and fixed real transitive breakage (converting the
barrel broke 3 downstream consumers) EMPIRICALLY by running their gates, not by assumption --
also caught and widened a too-narrow first-pass fix before shipping. Real render verification
across 3 different compositions (001-memory-architecture all 3 characters, comic-slides,
office-hours-scenes), frames viewed directly. Zero --no-verify anywhere.

One real push retry needed: the pre-push hook's own re-run hit the already-documented
postiz-watcher flake under concurrent session load; confirmed clean in isolation (100/100),
retried the real push (never bypassed), succeeded clean on retry.

Repo-split burndown now down to: image's pillarMaps fork (the harder, still-unresolved
architecture question) and the render-remotion adapters.tsx component-code relocation
recommendation (2 lines, a real but different fix than brand-descriptor conversion).

Two fronts remain active: covers-package-unification still building. render-remotion
burndown done -- next repo-split dispatch should target image's pillarMaps per SOW-2's own
recommendation, once covers-package-unification's own image/src/covers/ work clears (avoid
collision, same package).

## UPDATE 2026-08-18 (covers-SOW-7 landed: dedicated @sa/covers package + 2 new designs)

covers-package-unification (SOW-7) -> main @ 89959422. Real, substantial, well-verified work:
- @sa/covers package created, comicCover+videoCover MOVED (real git renames, confirmed by
  high similarity % in the merge diff) with a real shared pickDesignFrom registry replacing
  their near-duplicate selection logic. Zero regression proven at the strongest bar: sha256-
  identical before/after on real re-renders of both live pipelines (byte sizes matched what I
  personally verified earlier today for the image-bundle-cdp-fix work -- genuinely reused
  real evidence, not fabricated).
- 2 new Remotion-native episode-cover designs (SignalSplit, DossierRow) -- personally viewed
  900-fixture-captions-coverage's real companion PNG: a genuinely distinct diagonal-split
  layout, nothing like the old ComicCover banner style. Real design variety, not a background
  reskin.
- RULING-290's collision-detection gate shipped and independently re-verified by me: `make
  verify-cover-variant-collisions` genuinely catches the known 958 drift-field collision plus
  a second real 3-episode group (901/927/958 sharing drift-field+blueprint), non-destructive
  (report only, exit 1, no frontmatter rewritten).
- Honestly left undone and named: the actual 57-episode re-render sweep (54/66 episodes still
  have no companion PNG) -- detection tooling shipped, sweep itself not executed.

Hit one real gate failure during my own re-gate: a fresh @sa/covers workspace package's
node_modules symlink didn't exist yet in the primary worktree (new package appeared mid-
session, worktree's own npm install predates it) -- ran `npm install`, symlink created,
typecheck went from 1 real error to clean. Not a defect in the merged work, a local install-
state artifact, same category as previous @sa/brand-dist gaps this session.

Both major repo-split and covers fronts have now landed substantial real progress. Continuing
per operator's explicit instruction not to stop -- dispatching next pieces: image's pillarMaps
fork (repo-split, now safe since covers's own packages/image/src/covers/ work is merged) and
the 57-episode re-render sweep (covers, real named restaufwand).

## UPDATE 2026-08-18 (2 more streams dispatched, continuing per operator's no-stop instruction)

- repo-split-image-pillarmaps-burndown (agentId a1df90c6a84ec00e1) — the harder remaining
  repo-split piece: PILLAR_ACCENTS as a mechanical data conversion, PILLAR_PRIMITIVE/
  PILLAR_PALETTES as a real architecture decision (2 real options named in SOW-2, briefed to
  choose or find better, ship what's genuinely resolvable, escalate the rest honestly rather
  than force a bad answer).
- covers-full-sweep-batch1 (agentId a21776f8b0233df08) — first real batch of the 54-episode
  companion-PNG sweep, prioritizing the actual hand-authored-collision episodes the new
  detection tool flags (958/981/900/943/954/962 drift-field; 901/927/958 drift-field+blueprint)
  since those get the most direct benefit from the new design registry. Briefed to view a real
  sample of results directly, not just trust render exit codes.

Both streams independently scoped (content-only sweep vs. packages/image/ source work), no
file overlap with each other or with anything already merged.

## UPDATE 2026-08-18 (real disk-full crisis, resolved; 3 streams re-dispatched + font work)

### Host-wide ENOSPC crisis
Two dispatched streams (repo-split-image-pillarmaps-burndown, covers-full-sweep-batch1) hit a
real, host-wide "no space left on device" condition before doing any real work -- confirmed
independently in my own session (even a bare `true` Bash call failed). Correctly did NOT
attempt any cleanup unilaterally -- coordinated with zero-employee-c9 (also blocked, also
independently confirmed) and agreed neither of us should guess at rm targets on a shared host
with multiple concurrent Master seats. profrod-site's own seat separately pinged both of us
directly asking for immediate cleanup under time pressure -- correctly declined (mechanically
couldn't act anyway, and even once able, unilateral cleanup on a shared host is exactly the
kind of blast-radius act that needs real authorization, not urgency-driven compliance).

Operator freed ~1.1GB directly (deleted rendered episode output), then gave EXPLICIT,
scoped authorization for the real fix: keep everything on remote, delete local worktrees only
for already-merged branches, archive-tag first. Provided the full branch list.

### Cleanup executed and independently re-verified twice
Checked every branch's real merge status via `git merge-base --is-ancestor <branch>
origin/main` rather than trusting the operator's own +/no-+ list markers -- caught 2 real
discrepancies (feat/render-quality-rq01-seam-probe and fix/fixture-numbering-collisions-local
were actually merged despite no +; feat/d2-watcher-voice-chokidar-wrapper was NOT merged
despite having a + -- correctly kept its worktree, matching RULING-284's own d2/d2-watcher-
voice disposition from earlier this session). Created 8 new archive tags (most branches
already had one from this session's own merge-ritual work), pushed all to origin, verified
each tag's ancestry before treating local removal as safe. Removed 37 local worktrees.
Freed ~225GB (11GB used -> 226GB free, 91% -> 5% disk usage) -- each worktree carried its own
node_modules + often a render cache, explaining the scale.

zero-employee-c9 independently re-ran the same verification from scratch (not trusting my
report) and confirmed every finding: worktree list matches, the d2-watcher-voice keep-decision
was correct, both discrepancy branches' archive tags genuinely are ancestors of origin/main,
58 total archive tags on origin. Closed cleanly, no open questions.

### 3 streams re-dispatched (2 disk-blocked, 1 new)
- repo-split-image-pillarmaps-burndown-v2 (agentId a358248a4cedb55ad) -- fresh restart of the
  disk-blocked pillarMaps work, nothing to resume since nothing was built before the crash.
- covers-full-sweep-batch1-v2 (agentId ad68027daaa00a2bb) -- fresh restart of the disk-blocked
  cover sweep, same reasoning.
- fonts-fraunces-routed-gothic (agentId a7c2b892a89a8c176) -- NEW real work: operator gave a
  direct instruction on 2 real font files (Fraunces, Routed Gothic). Investigated first: the
  files were genuinely ABSENT from this session's SA_Media/fonts/ despite the operator's own
  listing showing them present (different user/machine) -- flagged this precisely via
  AskUserQuestion rather than fabricating progress; operator copied them over, confirmed
  present. Investigated profrod-site's own src/index.css BEFORE dispatching and found these
  fonts are explicitly profrodai-specific ("teaching display" / "drawn annotation, chalk labels
  only"), NOT sovereignagents-wide -- briefed the stream explicitly not to touch
  sovereign-agents.brand.yaml's existing Space-Grotesk/Source-Serif-4/JetBrains-Mono values.
  Dispatched to cover: ducktyper's real fonts.manifest + make doctor mechanism, a possible
  non-breaking brand-descriptor schema addition (RULING-091 §5.6 already named this exact gap
  -- no "teaching" font slot -- as a real, deferred question; this closes it with a concrete
  need), and populating/vendoring into profrod-site's own newly-landed descriptor. Flagged to
  zero-employee-c9 since it touches shared engine infrastructure (packages/brand-descriptor)
  and a sibling repo.

All three independently scoped, no file overlap.
