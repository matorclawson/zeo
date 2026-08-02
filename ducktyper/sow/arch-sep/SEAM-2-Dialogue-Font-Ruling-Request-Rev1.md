---
sow: arch-sep
project: ducktyper
rev: p
n: 40
schema_rev: 12
created: 2026-07-15
updated: 2026-07-15
supersedes: o
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: c3ef7d5
last_head_work_repo: sovereignagents-platform@3aa60ad3
issue_first: true
ledger:
  - claim: operator-authorised-the-three-pixel-deltas
    state: FINDING
    commit: sovereignagents-platform@3aa60ad3
    check: "operator ruling in-session: caption bg golden->cream, caption text 12->15, metrics hue 220->224 all authorised, with the rationale that centralised brand data makes a colour a one-line revert - cheap to change means cheap to try. rev-o C questions 1-3 answered. PIXEL VERDICT still deferred to the comic-cluster render-verify."
  - claim: swap-1-comic-slides-clean-of-the-bracket-access-blind-spot
    state: FINDING
    commit: sovereignagents-platform@2c788d5d
    check: "grep -rn 'colors\\[|fonts\\[' packages/comic-slides/src -> EMPTY (AS6-RECON-53 [2]); dynamic-access probe [3] EMPTY across both packages. Swap #1's survey blind spot has zero instances - verified by read, not inferred from its green tsc."
  - claim: consumer-swap-2-HELD-at-tsc-red-on-an-undecided-brand-fact
    state: HELD
    commit: none
    check: "none - not committed. 7 files swapped + tokens.ts re-export dropped + Part C = 0, but tsc reds on 10 fonts['animated-comic'] sites: the shim's BrandFonts is a CLOSED type and the descriptor has no dialogue key. Fix requires a ruling (A below), not a force."
---

# SEAM-2 rev p - the dialogue font: one more brand fact to rule (the last blocker)

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** RULING-REQUESTED

> Operator authorised rev-o's three deltas (see ledger). The swap is BUILT and Part-C clean, but
> refuses to compile on a brand fact nobody has declared: the DIALOGUE font. Same class as
> colors.white, same precedent (RULING-001). One question, then this lands.

## A. THE FORK - fonts["animated-comic"], 10 sites, 2 files
Sites: SpeechBubble x7 (bubble/thought/shout/caption body text - EVERY line of comic dialogue),
OutroSlide x3. Current value (packages/brand/src/fonts.ts:14): '"Space Grotesk", system-ui,
sans-serif' - BYTE-IDENTICAL to fonts.display. It is a DUPLICATE KEY for the dialogue face, not a
distinct font. The descriptor's fonts block declares display/serif/mono only - no dialogue key.
Corroboration: comic-episodes already writes `fonts["animated-comic"] ?? fonts.display`
(CaptionsDispatcher:47/68/90 - conv#1 left that file unconverted; E.7 retrofit territory, not mine).

Options:
- (a) map the 10 sites to fonts.display. Byte-identical, zero schema motion, defensible today
  (dialogue IS set in the display face). COST: erases the intent the separate key encoded - that a
  brand MIGHT set dialogue in something other than its display face.
- (b) MY LEAN: descriptor fonts gains a dialogue key (e.g. `dialogue: '"Space Grotesk", system-ui,
  sans-serif'`); BrandFonts gains the field; proof pins the value. Byte-identical for SA, honest
  semantics, preserves per-brand divergence. RELEVANCE: profrodai is the first live brand and does
  BOTH comics and HUDs (operator, this session) - dialogue-vs-display is exactly where a comic brand
  may want to diverge. Same shape as RULING-001's coverChromeText: schema+fill commit, then
  adapter+proof atomic.
- (c) keep a `?? fonts.display` fallback like comic-episodes: rejected - a silent fallback is the
  fail-OPEN idiom this phase removes; the adapter is fail-closed by design.

Request: (a) or (b). If (b), adapter contract change authorisation (fonts surface this time).

## B. Why tsc red is the RIGHT state here
The old barrel was an untyped `as const` object: any key, no check. The shim's BrandFonts is a
CLOSED type, so the swap converted a silent lookup into a compile-time question. The gate did not
break the code - it surfaced an undeclared brand fact that was invisible for as long as the engine
owned the tokens. That is the conversion working. I am not forcing green (no `as any`, no cast, no
fallback) and not reverting (fix-forward, section 5).

## C. Where the swap stands (built, uncommitted, tsc-red BY DESIGN)
7 component files swapped to ./brand/active; PILLAR_ACCENTS + SLIDE_TYPE_ACCENTS literals replaced by
the shim's resolved+completeness-checked maps (M.3 bound to comic-primitives' OWN Pillar/SlideType
unions - rev-o D); ComicCover's 2 chrome sites -> colors.coverChromeText; tokens.ts:1 re-export
dropped (banner comment preserved); Part C grep = 0. REVERSED from rev-o D: SLIDE_TYPE_ACCENTS'
orphaned export is KEPT - it re-exports cleanly from the shim and deleting it is scope creep past
Part C's requirement. Every edit asserted anchor-uniqueness AND a predicted line-delta before
writing (the guard that would have caught this session's duplicate-key defect).

## D. Discipline ledger (this rev)
- MY SURVEY HAD A BLIND SPOT, and the same lesson bit twice in one phase: RECON-21/40 grepped
  `fonts\.[a-zA-Z]+` - DOT ACCESS ONLY. Ten bracket-access sites were invisible, so a brand fact never
  reached the design. "The mapping is a floor not a ceiling" (rev-m C) was the right lesson; my
  INSTRUMENT for applying it was too narrow. Banked: survey BOTH access forms - `x.key` AND `x["key"]`
  AND `x[computed]` - before claiming a consumed-key set is complete.
- Blind-spot audit run RETROSPECTIVELY on shipped work: comic-slides (2c788d5d) checked for the same
  class - EMPTY (ledger claim above). Verified by read, not by "its tsc was green" (that would have
  been an inference from an instrument; the grep is the ground).

## E. Resume pointer
Worktree sovereignagents-seam-2 @ 3aa60ad3; swap 2 in the tree, UNCOMMITTED, tsc red on the 10 sites.
On ruling: apply A's choice, then gate A/A2/B/C + bundle-completes on BOTH hosts (comic-slides +
comic-episodes - comic-primitives has no bundle of its own), read the full diff, one atomic commit,
then re-request push clearance (RULING-001's is void per rev-o). Then the sa-image cover charter
(rev-m F), which gates LLMaLS cover-authoring. Delta audit re-runnable:
`npx tsx as6-delta-probe.scratch.ts` from the worktree root (untracked scratch).
Blocks: AS6-SWAP2-51 .. AS6-SOWFILE-54.
