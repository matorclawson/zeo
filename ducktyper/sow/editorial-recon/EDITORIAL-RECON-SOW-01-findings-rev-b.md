---
sow: editorial-recon
project: ducktyper
rev: b
created: 2026-07-10
updated: 2026-07-10
supersedes: a
status: SUPERSEDED       # SUPERSEDED-BY rev-c (reframe: feasibility-vs-frozen-IR was the wrong question; rev-c asks how to MAKE the 7 happen). rev-b kept unedited-in-body — its FINDING ledger is the corpus instance + the decided-plan record.
lifecycle: SELF-CORRECTION # rev-b corrects rev-a's PRE-RULING prose ("Open question for Master…") now that Master has ruled
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: 08bb83d      # rev-a's own commit (this rev chains from it)
last_head_work_repo: 6614cb9f    # platform tree the findings were read against (unchanged)
issue_first: true

# rev-b changes vs rev-a (SELF-CORRECTION):
#   1. ledger state SHIPPED -> FINDING on all 8 entries. Master ruled FINDING into
#      the enum for lifecycle: RECON (a finding is a verified OBSERVATION, not a
#      landed CHANGE — SHIPPED must mean code landed). FINDING is ruled but not yet
#      mechanized: no linter B exists yet (verified F4), and the CLAUDE.md §14 fold
#      is Rev 9 (triggered by this recon's honest schema-hole). The ruling is the
#      authority; an absent linter cannot reject it. B, when built, treats FINDING
#      like SHIPPED for the keystone rule (must have commit + non-empty check) but
#      does NOT expect a code-landing commit.
#   2. rev-a's "Open question for Master" prose is now ANSWERED (see §Rulings).
ledger:
  - claim: "P5-kinetic-captions — READY — wordTimings ARE in the frozen IR today (map's 'blocked on D2-A' is FALSE); Master: chartered 2nd of READY items, READY-behind-a-renderer (CaptionsDispatcher), does NOT wait on D2-A"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "grep -n WordTiming packages/episode-ir/src/schema.ts → WordTimingSchema{word,startMs,endMs} :95; wordTimings:z.array(...) on 3 audio schemas :130,:145,:764; timing.ts:6 'IR speaks MILLISECONDS'."
  - claim: "P1-verifier-family — MIXED — content checks READY-ish; geometry/animation checks BLOCKED-as-mapped (IR has no pixel geometry or per-element anim windows). Master: the load-bearing discovery — IR is semantic-intent, geometry+animation are render-space; map's 'hard' items were MISLOCATED not hard"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "sed -n 337,470p+635,680p schema.ts: fontSize optional px int (not %H); PositionSchema/SizeSchema NAMED SLOTS not coords (constants.ts:97, SIZES sm|md|lg); diagram comment :455 'startFrame NOT authored — dispatcher supplies'."
  - claim: "P2-closed-palette — NEEDS-SCAFFOLDING — palette is OPEN not closed: 95 interpolate( + 25 spring( + 5 cubic-bezier scene-local outside @sa/motion. Master: 3-step chain APPROVED; atmospherics EXEMPT (procedural ambient ≠ editorial pacing, named-with-reason); migration scoped minus atmospherics"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "grep -rcE 'interpolate\\(|spring\\(' packages apps --include=*.ts(x) excl dist/node_modules/motion/render-remotion → 95 + 25; cubic-bezier → 5. @sa/motion easing.ts:3 SINGLE SOURCE OF TRUTH but nothing enforces use."
  - claim: "P3-micro-moment — SPLIT — primitive-mount READY; budget-lint NEEDS-SCAFFOLDING. Master: chartered FIRST of READY items (cleanest landing, §6 anti-sameness cure made structural); budget-lint rides the aggregate linter"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "grep -n phase-fx- schema.ts → 5 mount blocks on CompiledMoment; comment :455 'each APPEND one member + one dispatcher case'; INTENT_REGISTRY as const intent/tags.ts:83."
  - claim: "P7-lint-moments-composition — NEEDS-SCAFFOLDING/WRONG-LAYER — lint-moments validates authored FRONTMATTER not IR/render composition; folds into the aggregate linter"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "lint-moments/src/lint.mjs:1 'schema-derived daily-post validator' reads DailyPost/DailyVideo schemas from content-collections.ts. Confirmed OUT of D1-B scope."
  - claim: "P6-panel-containment — BLOCKED-AS-MAPPED (stale, non-finding) — panels ALREADY clip. Master: confirmed non-finding, NO charter, recorded so not re-litigated"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "grep -nE 'overflow|inset|absolute' PanelCore.tsx → container :171 position:relative w/h:100% (BOUNDED); children :180-185 absolute inset:0 overflow:hidden (CLIPPED). inset-0 flood was packages/brand DECORATION."
  - claim: "P4-safe-area-as-format-fact — BLOCKED-AS-MAPPED (wrong layer) — safe-area is an EXISTING render primitive. Master: non-finding + SEAM-2 intersection cleared as MOOT (no formats-atom change needed)"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "grep safe-area → episode-visuals/src/composition/safeArea.ts:2 'lives in exactly one named constructor', exports safeAreaObstacles(); tests notationReflow.test.ts:113, gridLint PanelRect y:1300."
  - claim: "CROSS-CUTTING — repo has per-moment (Zod) + per-frontmatter (lint-moments) validation but NO episode-aggregate/cross-instance lint layer. Master: RATIFIED as the FIRST scaffolding charter — highest fan-out, unblocks P1/P3/P7/P2; becomes the spine the editorial-verifier family folds into, a permanent capability"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "Derived: P1(frame-resolved word count), P3(budget 2-4/ep), P7(composition), P2(migration audit) all reduce to 'walk CompiledMoment[] and aggregate'. No such pass exists."
---

# EDITORIAL-RECON — Rev B: findings + Master's rulings folded (SELF-CORRECTION)

> rev-b supersedes rev-a. rev-a graded seven Sparring-map premises against live platform
> bytes @ 6614cb9f (five turned out partly/wholly false) and raised one open schema question.
> Master has since ruled on all four adoption decisions AND the schema question. rev-b folds
> those rulings into the record so the chain reads DECIDED, not pending — and corrects rev-a's
> "Open question for Master" prose, which is now answered. The findings themselves are
> unchanged (same bytes, same grades); what changed is (a) ledger state SHIPPED -> FINDING
> per Master's enum ruling, and (b) the rulings are now recorded here as the decided plan.

## Master's rulings (the decided plan)

**1. Episode-aggregate linter — CHARTERED FIRST (ratified, highest fan-out).** The repo
validates per-moment (Zod .strict() on CompiledMoment) and per-frontmatter (lint-moments) but
has NO episode-aggregate / cross-instance lint layer. Four adoptions (P1 frame-resolved word
count, P3 budget, P7 composition, P2 migration audit) all reduce to "walk CompiledMoment[] and
aggregate." One stream unblocks four. Ruled the first scaffolding charter (post-issue-#1,
ratchet-gated); it becomes the spine the editorial-verifier family folds into, and generalizes
as a permanent capability (any future "check across all moments in an episode" rule lands there).

**2. READY items, ordered (post-issue-#1):**
- P3 micro-moment primitive (TYPE) — FIRST. Cleanest landing (phase-fx-* append-a-member mount
  + @sa/intent INTENT_REGISTRY + one MicroDispatcher case); the §6 anti-sameness cure made
  structural (highest content-value — directly fights sameness). Budget-lint half rides the
  aggregate linter (charter 1).
- P5 kinetic captions — SECOND. Data is present in the frozen IR (map's "blocked on D2-A" is
  FALSE); what's needed is the CaptionsDispatcher renderer — a scaffolding item, not a data
  blocker. READY-behind-a-renderer, does NOT wait on D2-A.
- safe-area-check-in-episode-visuals — THIRD, low priority. Belongs in episode-visuals
  composition consuming the existing safeArea.ts, NOT an IR lint. Real check, not urgent.

**3. P2 closed-palette — 3-step chain APPROVED, atmospherics exemption RULED.** Palette is open
(95 interpolate( + 25 spring( + 5 cubic-bezier). Chain: (a) export EASINGS/SPRINGS registry from
@sa/motion, (b) lint-ban alternatives outside motion+render-remotion, (c) migrate ~120 sites
(own stream, clustered-by-domain). Ruling on the fork: @sa/atmospherics procedural motion IS an
exempt zone — same value-vs-mechanism distinction SEAM-2 draws for brand tokens. Generative
ambient motion (Starfield, DiamondWaveLattice) is NOT taste-tunable editorial pacing; the closed
palette governs editorial pacing, not texture. Falsifiable test: "would tuning this as editorial
pacing make sense?" — countdown sting yes (governed), starfield drift no (exempt). The lint-ban
allow-list carries the atmospherics exemption NAMED-WITH-ITS-REASON (procedural ambient ≠
editorial pacing) so it is not a loophole anyone can widen. Migration scoped as ~120-minus-atmospherics.

**4. P4 & P6 — NON-FINDINGS, no charter, recorded so not re-litigated (valuable negative info).**
P6: panels already clip (PanelCore.tsx:171 bounded; children inset:0 overflow:hidden) — the
"every overlap bug from absolute-inset-0" premise is stale; the flood was packages/brand
decoration. P4: safe-area is render/composition, not a formats-atom fact — so NO formats-atom
change is needed, which means the flagged SEAM-2 intersection is MOOT. Recorded as
resolved-not-colliding: the safe-area work does not touch the formats atom SEAM-2 is converting.
Two premises correctly killed saves two mis-chartered streams.

**5. Schema-conformance — RULED: `state: FINDING` for RECON-genre ledgers.** rev-a's open
question is answered. A RECON finding is {claim, state: FINDING, commit: <base-read-against>,
check: <reproducing-grep>}. FINDING is distinct from SHIPPED because SHIPPED means "code landed"
and a finding is a verified OBSERVATION, not a landed CHANGE — conflating them is the
presence-vs-behavior blur the schema fights. B treats FINDING like SHIPPED for the keystone rule
(must carry commit + non-empty check) but does not expect a code-landing commit. Folds into
CLAUDE.md §14 as Rev 9, triggered by this recon's honest schema-hole (harvest-by-use). rev-b's
ledger adopts FINDING; the ruling is the authority (no linter exists yet to object — verified F4).

## The through-line (Master)

None of this is issue #1 — it is the engine getting sharper and the adoption getting CORRECTLY
SCOPED instead of chartered on false premises. The number moves only on S1 -> P1. But when the
ratchet unlocks, the org now charters the RIGHT one stream (the aggregate linter) instead of
seven mislocated ones. The map was good filtering; the recon was the verification filtering
can't do — correcting the map against the ground, turning "adopt seven things" into "build one
linter, land three ready items, migrate one palette, and two of the seven were never real."

## Carry-forward (open threads, dated 2026-07-10)

- **rev-a is SUPERSEDED-BY rev-b** (this file). rev-a stays in place, unedited — it is the
  artifact that surfaced the FINDING schema-hole; its diff is the evidence for CLAUDE.md Rev 9.
- **CLAUDE.md Rev 9** folds `state: FINDING` into the §14 enum (scoped to lifecycle: RECON),
  triggered by this recon. Owned by the CLAUDE.md maintainer, not this stream.
- **Linter B** does not exist yet (verified F4: only linter *proposals/SOWs* present). When B
  ships, it must accept FINDING under the keystone rule. rev-b needs no further change on that
  account — the ruling already defines B's expected behavior.
- **Push:** rev-a (08bb83d) + rev-b are unpushed local commits; gap was `ahead 1` before rev-b.
  Never push without Master (§4). Push awaits Master's clearance; the commits are durable locally
  meanwhile.

## Resume pointer

Recon fully closed and ruled. All seven premises graded, all five Master decisions recorded as
the decided plan. Nothing further to recon or decide on this charter. Next actions belong to
OTHER streams on the ratchet unlock: (1) episode-aggregate linter chartered first, (2) P3->P5->
safe-area in order, (3) P2 3-step chain minus atmospherics. This stream's remaining act is
administrative only: the push, on Master's clearance.
