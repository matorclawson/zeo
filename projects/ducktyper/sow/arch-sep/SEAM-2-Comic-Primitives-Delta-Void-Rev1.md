---
sow: arch-sep
project: ducktyper
rev: o
n: 39
schema_rev: 12
created: 2026-07-15
updated: 2026-07-15
supersedes: n
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 4535241
last_head_work_repo: sovereignagents-platform@3aa60ad3
issue_first: true
ledger:
  - claim: schema-plus-SA-fill-coverChromeText-10th-ref
    state: SHIPPED
    commit: sovereignagents-platform@82b53ac6
    check: "on 82b53ac6: brand-descriptor tsc rc0 + adapter proof STILL 9/9 GREEN + resolve-matrix GREEN - schema motion proven non-breaking while no consumer reads the field (AS6-C1EDIT-32). Schema-first per bubbleText precedent."
  - claim: adapter-plus-proof-coverChromeText-per-RULING-001
    state: SHIPPED
    commit: sovereignagents-platform@3aa60ad3
    check: "on 3aa60ad3: proof 10/10 GREEN with a VALUE PIN asserting coverChromeText === hsl(40 40% 98%) (fails loudly on drift) + AIPE still fail-closes + tsc rc0 + resolve-matrix GREEN + eslint file-scoped rc0 (AS6-C2FIX-38). Diff read before commit: adapter +2, proof +10/-2."
  - claim: consumer-swap-HALTED-on-undocumented-delta
    state: BLOCKED
    commit: none
    check: "none - not built. AS6-DELTA-49 delta audit found captionText 12%->15% undocumented; RULING-001's void clause fires before any consumer commit."
---

# SEAM-2 rev o - swap HALTED: an undocumented pixel delta voids the push clearance

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** RULING-REQUESTED

> Adapter side of RULING-001 is SHIPPED and green (two commits). The consumer swap is NOT built:
> a pre-build delta audit found a pixel delta on no one's list. Per RULING-001's own void clause,
> clearance is void and this returns to Master. Cite RULING-001; this rev asks the follow-on.

## A. THE DELTA TABLE (AS6-DELTA-49, byte-grounded, value-normalised)
Baseline = packages/brand/src/colors.ts (what the hosts' webpack alias actually lands on, and what
the components render TODAY). Compare = the descriptor via the adapter. Presentation normalised
(colors.ts writes "hsl(a, b%, c%)", presentColor writes "hsl(a b% c%)" - CSS-identical).

| site | old (renders today) | new (descriptor) | status |
|---|---|---|---|
| pillar.metrics | hsl(220 35% 25%) | hsl(224 35% 25%) | ON MY PINNED LIST (rev-n B.4) - descriptor names 220 the FORK-COLORS drift |
| captionBg | hsl(45 70% 50%) GOLDEN | hsl(40 25% 95%) CREAM | pinned in the SA yaml + adapter proof (f91cbef1 era) - NOT on my rev-n list |
| captionText | hsl(30 10% 12%) | hsl(30 10% 15%) | **UNDOCUMENTED** - yaml maps captionText: foreground (30 10% 15%); the 12->15 drift is named nowhere |
| ALL OTHER 24 sites | - | - | SAME, incl. white->coverChromeText = hsl(40 40% 98%) (RULING-001 byte-identity independently confirmed) |

## B. Why this halts rather than proceeds
RULING-001's clearance: "full gate green + zero deltas beyond your pinned list -> batched push
cleared; any red or unexpected delta voids it and returns to me." captionText is an unexpected
delta; captionBg is a documented-elsewhere delta outside the list the clearance was scoped to.
Both are PIXEL changes on the comic caption surface. Building the swap would bake them into a
render before anyone ruled they are correct. So: no consumer commit exists, the tree is clean at
3aa60ad3, and the fork is yours.

## C. Questions for ruling
1. captionText 12->15: is the descriptor (foreground, 15%) canon and colors.ts's 12% a drift to
   correct (like navy/foregroundDim) - or is 12% intentional (caption text deliberately darker than
   base foreground) and the descriptor's `captionText: foreground` mapping the error?
2. captionBg golden->cream: confirm this pre-existing pinned delta rides conversion #2 (it is
   already canon in the yaml + proof; I flag only that it was outside MY list, so the clearance
   condition is ambiguous, not the value).
3. On answers: do the swaps land with the three deltas pinned + recorded for the comic-cluster
   D-verdict, or does a descriptor correction land first?

## D. What IS shipped and green (adapter side of RULING-001, complete)
82b53ac6 schema+fill (schema-first, proof still 9/9 = non-breaking); 3aa60ad3 adapter+proof atomic
(10/10 with a value pin). Both fully gated. Swap design unchanged from rev-n B, with one recon-driven
correction: M.3 binds to comic-primitives' OWN Pillar/SlideType unions (rendering-types.ts /
tokens.ts), NOT episode-ir - the package deliberately duplicates that vocabulary to avoid the
dependency (rendering-types.ts:154 states this), so rev-n B's "vs episode-ir PILLARS" would have
added a dep and inverted a taxonomy arrow. Shim src/brand/active.ts authored + tsc/eslint green
(uncommitted, held with the swap). SLIDE_TYPE_ACCENTS' export is orphaned (zero external consumers)
like tokens.ts:1 - both slated for deletion in the swap commit.

## E. Discipline ledger (this rev - four paid, all mine)
- Instrument lied twice before it told the truth: probe v1 imported @sa/brand (the barrel) instead of
  @sa/brand/colors -> 9 phantom deltas (undefined comic keys, wrong foregroundMid, navy already 224).
  Probe v2 hit node's exports field (the hosts resolve via webpack ALIAS, node does not) -> repointed
  at packages/brand/src/colors.ts by path. Lesson: the baseline must be the file the BUNDLER lands on,
  and a delta table from the wrong baseline would have shipped a false clearance.
- $ in a paste is a hazard in every costume: $(...) hung the terminal (rev-n C), ${...} inside a
  double-quoted sed threw 'bad substitution' AND the failed chain still applied sed #1 - a partial
  mutation from a "failed" block. I then STATED the block was a no-op while my own VERIFY output
  (grep -c = 1, file listed M) said otherwise: an instrument-vs-ground miss on my own tree.
- Non-idempotent anchor: my sed's old_keys was a PREFIX SUBSTRING of new_keys, so the re-run appended
  a duplicate "coverChromeText" into the proof's keys array. Gates stayed GREEN (a duplicate key in a
  resolve-loop is harmless) - green over sloppy bytes, caught only by reading the diff. Now standing
  practice: read the full diff before every commit, not just the gate verdict.
- Long-paste mangling ate the '<' from a multi-line generic (as Record<Pillar, string>); tsc caught it
  at once. Fix: single-line generics in authored files.

## F. Resume pointer
Worktree sovereignagents-seam-2 @ 3aa60ad3, clean (shim + scratch probe untracked). On ruling:
finish the swap per rev-n B + this rev D, gate A/A2/B/C + bundle-completes on BOTH hosts, one atomic
commit, then push clearance (re-requested - RULING-001's is void). Then the sa-image cover charter.
Scratch: as6-delta-probe.scratch.ts (untracked, never staged) - the delta audit is re-runnable.
Blocks: AS6-RECON-40 .. AS6-SOWFILE-50.
