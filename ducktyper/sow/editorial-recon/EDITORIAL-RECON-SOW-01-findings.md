---
sow: editorial-recon
project: ducktyper
rev: a
created: 2026-07-10
updated: 2026-07-10
supersedes: none
status: SUPERSEDED       # SUPERSEDED-BY rev-b (EDITORIAL-RECON-SOW-01-findings-rev-b.md) — Master ruled all 5 decisions; rev-b folds them in + FINDING state. rev-a kept unedited-in-body as the artifact that surfaced the FINDING schema-hole (evidence for CLAUDE.md Rev 9).
lifecycle: RECON          # document genre — read-only feasibility study; produces graded findings
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform                   # the repo STUDIED (read-only); no code changed
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: 653f1e0      # sows HEAD this SOW was written against (durability tripwire)
last_head_work_repo: 6614cb9f    # platform HEAD == origin/main, clean tree, this recon read against it
issue_first: true

# RECON-genre ledger: records FINDINGS, not shipped code (this study changed nothing).
# Each finding IS a verified endpoint: commit: = base read against (same for all);
# check: = the read-only grep/read a fresh Claude re-runs to reproduce the GRADE.
# GRADE (READY / NEEDS-SCAFFOLDING / BLOCKED) is carried in the claim text.
ledger:
  - claim: "P5-kinetic-captions — READY — wordTimings ARE in the frozen IR today (map's 'blocked on D2-A' is false)"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "grep -n WordTiming packages/episode-ir/src/schema.ts → WordTimingSchema{word,startMs,endMs} :95; wordTimings:z.array(...) on 3 audio schemas :130,:145,:764; timing.ts:6 'IR speaks MILLISECONDS'. Data in IR; CaptionsDispatcher renderer is a SEPARATE scaffolding item."
  - claim: "P1-verifier-family — MIXED — content checks READY-ish; geometry/animation checks BLOCKED-as-mapped (IR has no pixel geometry or per-element anim windows)"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "sed -n 337,470p+635,680p schema.ts: fontSize optional px int (not %H); PositionSchema/SizeSchema NAMED SLOTS not coords (constants.ts:97, SIZES sm|md|lg); CompiledMoment ms-timed; diagram comment :455 'startFrame NOT authored — dispatcher supplies'. Geometry+animation resolve render-space."
  - claim: "P2-closed-palette — NEEDS-SCAFFOLDING — palette is OPEN not closed: 95 interpolate( + 25 spring( + 5 cubic-bezier scene-local outside @sa/motion"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "grep -rcE 'interpolate\\(|spring\\(' packages apps --include=*.ts(x) excl dist/node_modules/motion/render-remotion → 95 + 25; cubic-bezier → 5. @sa/motion exports 8 named easings + analyticalSpring (easing.ts:3 SINGLE SOURCE OF TRUTH) but NOTHING enforces use."
  - claim: "P3-micro-moment — SPLIT — primitive-mount READY (phase-fx append-a-member + @sa/intent registry); episode-budget lint NEEDS-SCAFFOLDING"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "grep -n phase-fx- schema.ts → 5 mount blocks on CompiledMoment; comment :455 'each APPEND one member + one dispatcher case'; INTENT_REGISTRY as const intent/tags.ts:83. '2-4/episode'+'<=1 wink' need EPISODE-AGGREGATE lint that does not exist."
  - claim: "P7-lint-moments-composition — NEEDS-SCAFFOLDING/WRONG-LAYER — lint-moments validates authored FRONTMATTER not IR/render composition"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "lint-moments/src/lint.mjs:1 'schema-derived daily-post validator' reads DailyPost/DailyVideo schemas from content-collections.ts. Word-density/type-%H are IR/render-frame facts — different layer. Confirmed OUT of D1-B scope."
  - claim: "P6-panel-containment — BLOCKED-AS-MAPPED (premise STALE, non-finding) — panels ALREADY clip"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "grep -nE 'overflow|inset|absolute' PanelCore.tsx → container :171 position:relative w/h:100% (BOUNDED); children :180-185 absolute inset:0 overflow:hidden (CLIPPED). Flooding inset-0 hits were packages/brand DECORATION. No fix to charter."
  - claim: "P4-safe-area-as-format-fact — BLOCKED-AS-MAPPED (wrong layer) — safe-area is an EXISTING render primitive, not a formats-atom question"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "grep safe-area → episode-visuals/src/composition/safeArea.ts:2 'lives in exactly one named constructor (SOW 10.3)', exports safeAreaObstacles(); tests notationReflow.test.ts:113, gridLint PanelRect y:1300. Formats vocab in brand-descriptor/src/schema.ts — SEAM-2 territory, FLAGGED not touched."
  - claim: "CROSS-CUTTING — repo has per-moment (Zod) + per-frontmatter (lint-moments) validation but NO episode-aggregate/cross-instance lint layer; 4 adoptions wait on this ONE missing stream"
    state: SHIPPED
    commit: sovereignagents-platform@6614cb9f
    check: "Derived: P1(frame-resolved word count), P3(budget 2-4/ep), P7(composition), P2(migration audit) all reduce to 'walk CompiledMoment[] and aggregate'. No such pass exists. Highest-leverage scaffolding."
---

# EDITORIAL-RECON — Rev A: Sparring's Remotion adoption map, verified against live platform bytes

> Read-only feasibility recon (charter EDITORIAL-RECON-Charter-Rev1, lifecycle RECON).
> Studied sovereignagents-platform @ 6614cb9f (= origin/main, clean tree). Changed nothing.
> Each of Sparring's seven adoption premises graded READY / NEEDS-SCAFFOLDING / BLOCKED
> against the current repo, per the charter's PREMISE -> CHECK -> GRADE method. The map was
> excellent FILTERING but asserted things about our code it had not verified; five of its
> seven premises turned out partly or wholly false against bytes. That is the SEAM lesson
> working as designed — no editorial adoption should charter on an unread premise.

## The one load-bearing discovery

The IR is a millisecond-timed SEMANTIC INTENT layer. It exposes CONTENT statically (words,
fontSize ints, labels, per-moment ms timing) but GEOMETRY and ANIMATION are render-space —
resolved downstream in comic-episodes dispatchers and episode-visuals composition
(charRectInPanel, placeBubble, safeAreaObstacles, dispatcher-supplied startFrame). This one
fact splits the entire verifier family and recurs in four of the seven premises. Any check
the map assumed an "IR lint" could compute from position or animation-window data CANNOT —
that data does not exist until render.

The single highest-leverage scaffolding: the repo validates per-moment (Zod .strict() on
CompiledMoment) and per-frontmatter (lint-moments), but has NO episode-aggregate /
cross-instance lint layer. Four adoptions (P1 frame-resolved word count, P3 micro-moment
budget, P7 composition rules, P2 palette migration audit) all reduce to "walk
CompiledMoment[] and count/aggregate." Chartering ONE episode-aggregate linter unblocks all
four. Recommend it as Master's FIRST scaffolding charter — highest downstream fan-out.

## Ranked findings

Ranked by readiness-to-land, then the map's own sequencing. A BLOCKED/stale item drops in
priority regardless of the map's order (per charter).

| # | Adoption (Sparring map) | Premise as mapped | Verdict vs bytes | GRADE | Landing shape / blocker |
|---|---|---|---|---|---|
| 1 | P5 kinetic captions | wordTimings "already in the IR"; maybe blocked on D2-A | TRUE | READY | Data present: WordTimingSchema schema.ts:95, on 3 audio schemas. CaptionsDispatcher renderer is a SEPARATE item, not a blocker on the data. |
| 2 | P3 micro-moment primitive (type) | need a mechanism to add a typed primitive category | TRUE | READY | Append-a-member mount (phase-fx-* on CompiledMoment) + @sa/intent INTENT_REGISTRY. Lands as MomentMicroSchema + phase-fx-micro-mount + one MicroDispatcher case. |
| 3 | P1 verifier — content checks | IR exposes words-on-screen, type-size | PARTLY | READY (per-moment) -> NEEDS-SCAFFOLDING (frame-resolved) | Word count + fontSize per moment (schema.ts:337-448). Frame-resolved needs reveal-timing math -> aggregate-lint scaffolding. fontSize optional px int -> needs fontSize->%H resolver. |
| 4 | P2 closed-palette / seeded taste | @sa/motion closed palette; one-offs already a violation class | FALSE (open) | NEEDS-SCAFFOLDING | 95 interpolate( + 25 spring( + 5 cubic-bezier scene-local. 3-step: (a) export EASINGS/SPRINGS registry, (b) lint ban outside motion+render-remotion, (c) migration over ~120 sites (own stream). Fork: atmospherics likely EXEMPT. |
| 5 | P3 micro-moment budget (lint) | budget ≤24f / one element / 2-4·ep / ≤1 wink | PARTLY | NEEDS-SCAFFOLDING | Per-moment rules Zod-expressible. Episode-aggregate rules (2-4/ep, ≤1 wink) need the episode-aggregate linter (cross-cutting). |
| 6 | P7 word-density / type-%H on lint-moments | post-sprint additions to lint-moments | WRONG LAYER | NEEDS-SCAFFOLDING | lint-moments validates authored frontmatter (lint.mjs:1), not IR/render composition. Belongs in aggregate-lint layer. OUT of D1-B scope. |
| 7 | P1 verifier — safe-area membership | do elements carry a position testable vs y=300-1580 | FALSE at IR / EXISTS at render | NEEDS-SCAFFOLDING (not BLOCKED) | No pixel geometry in IR (PositionSchema named slots constants.ts:97). BUT safeArea.ts safeAreaObstacles() exists. Check belongs in episode-visuals composition, NOT an IR lint. |
| 8 | P1 verifier — mid-animation count | IR carries per-element animation windows | FALSE | BLOCKED-as-mapped | IR is ms-timed moments; enter/exit spans dispatcher-materialized (schema.ts:455). enter/exit at :1145/:1225 are AUDIO, not visual. Needs render-frame probe or resolver lifted from renderer. |
| 9 | P1 verifier — scene length + beats | scene length + internal beat changes | PARTLY | READY (duration+narration) / BLOCKED (visual beats) | durationMs + CodeBeatSchema narration beats (:1068) countable. "Visual beats" reduce to the animation-window blocker. |
| 10 | P4 safe-area as a format fact | format vocab must carry a per-format safe-area band | WRONG LAYER (stale) | BLOCKED-as-mapped | Safe-area is render/composition (see #7), not formats-atom. No formats-atom change needed -> SEAM-2 intersection likely moot. |
| 11 | P6 panel containment | every overlap bug from absolute-inset-0 | FALSE (stale) | BLOCKED-as-mapped (non-finding) | PanelCore.tsx:171 container bounded; children clip (inset:0 overflow:hidden :185). inset-0 flood was packages/brand decoration. No fix exists to charter. |

## Sub-finding: the @sa/motion closed-palette audit (charter DoD)

@sa/motion is four files of PURE functions, zero React / zero Remotion: easing.ts (8 named
easings — easeOutCubic/Quint, easeInOutCubic, easeOutBack/Elastic/Bounce/SpringAnticipate,
clamp01), spring.ts (analyticalSpring solver), interpolation.ts (lerp/lerpClamp/remap/
interpolateEased). Header self-describes as the monorepo's "SINGLE SOURCE OF TRUTH for
easings," and each easing carries a provenance comment naming the scene-local file it was
consolidated OUT of — evidence these were once scattered.

But it is a library you MAY import, not a lint that BANS alternatives. Live count of
scene-local motion calls outside @sa/motion+render-remotion (src only, dist/node_modules
excluded, 6614cb9f): 95 interpolate(, 25 spring(, 5 raw cubic-bezier. The palette is
AVAILABLE, not CLOSED. Offenders cluster by domain — episode-visuals (furniture/notation/
infographics, largest), office-hours-scenes/animations (stings/countdown/pulse),
atmospherics (Starfield, DiamondWaveLattice — procedural/ambient), plus scattered voice/
image/comic-slides/hud-sm-shorts singles. The clustering IS the migration plan, and it names
a design fork: atmospherics procedural motion is plausibly a legitimate EXEMPT zone
(generative ambient animation is not taste-tunable pacing) — the allow-list needs a scoped
exemption, which is Master's call, not a blanket ban.

> LIVE PROPOSAL (own callout so a distiller pass does not lose it): charter the
> EPISODE-AGGREGATE LINTER FIRST, before any individual editorial-verifier adoption. It is
> the shared dependency of P1(frame-resolved), P3(budget), P7(composition), and P2(migration
> audit). Building it once converts four NEEDS-SCAFFOLDING items into READY-behind-one-merge.
> Everything else the map wants is either already-present data (P5, P3-type, safe-area
> geometry) or a stale/wrong-layer premise (P4, P6). Net: ONE scaffolding stream unlocks the
> editorial-verifier family; the map's "hard" items were mostly mislocated, not hard.

## Hard-scope compliance (charter fences)

- Read-only, zero mutation. No lint written, no schema changed, no parameter seeded, no
  primitive added. Every finding is a grep/read with file:line, re-runnable.
- SEAM-2 intersection FLAGGED not touched. Formats/aspect vocabulary lives in
  brand-descriptor/src/schema.ts — the domain of the live feat/seam-2-brand-token-data
  worktree (observed at boot). I read only main; I did not read or touch that branch. Per
  the P4 correction, safe-area needs no formats-atom change, so the intersection is likely
  moot — surfaced for the owning stream / Master, not acted on.
- Did NOT re-derive Sparring's adopt/reject filter. Verified premises of adopted items only.
- motion-review protocol (15.1) — not part of this recon (technique over existing renders),
  per charter.

## Resume pointer (for the next Claude / Master's ruling)

All seven premises graded; nothing further to recon on this charter. Master's decisions:
1. Charter the EPISODE-AGGREGATE LINTER (highest fan-out — unblocks 4 items)? Recommend yes, first.
2. Of the READY items — P5 kinetic-captions (data ready; needs CaptionsDispatcher render work),
   P3 micro-moment-type (mount + registry ready), safe-area-check-in-episode-visuals (geometry
   ready) — which charter post-issue-#1, and in what order?
3. P2 closed-palette: approve the 3-step chain (registry -> lint -> migration) and rule on the
   atmospherics exemption fork before the migration stream is scoped.
4. P4/P6 are non-findings (stale premises) — no charter; recorded so they are not re-litigated.

## Open question for Master (schema conformance)

This is a lifecycle: RECON SOW whose ledger records FINDINGS, not shipped code. I used
state: SHIPPED with commit: (the base sha read against) + check: (the reproducing grep),
because each finding IS a verified, evidence-bound endpoint. If the linter (B) expects
SHIPPED to bind a code-landing commit specifically, a RECON genre may want a findings-ledger
variant. Flagging rather than forcing — Master's ruling.
