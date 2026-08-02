---
sow: rebase-coord
project: ducktyper
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: none
schema_rev: 12
status: DRAFT
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: multiple-see-body
branch: multiple-see-body
last_host: riverar
issue_first: true
# COORDINATION SOW. The three active feature branches have diverged from origin/main
# (676924e9). Divergence read off disk (DIVERGENCE-RECON, 2026-07-12): SEAM-2 ahead 7
# behind 13; EDITORIAL-DESIGN ahead 0 behind 6; LLMaLS-HUD ahead 0 behind 1 (merged).
# Both landmarks (lint-moments 531b2896, hud-provider 881970e0) are ON main. This SOW
# serializes the rebases onto the FONT-INCLUSIVE main (after FONT-INFRA-SOW-01 merges),
# so no stream builds on a stale base and no two streams touch shared infra at once.
# ORDER: font fix lands FIRST, then EDITORIAL-DESIGN ff, then LLMaLS-HUD ff, then SEAM-2
# rebases AT ITS NEXT COMMITTED PAUSE (ahead 7 = real replay, not a ff).
ledger:
  - claim: "serialized-rebase-order — the three streams rebase onto font-inclusive main in a fixed order, each verified green before the next, chain-integrity respected"
    state: PLANNED
    check: "per stream: git merge-base --is-ancestor <font-inclusive-main-tip> <branch> -> rc 0 AND make verify green on the rebased branch (attributable-clean). Order enforced by this SOW; each stream files its own rebase-done SOW."
---

# REBASE-COORD SOW-01 - serialized rebase onto font-inclusive main (charter)

> The operator flagged the real risk: branches have diverged, and without a rebase
> discipline little Claudes will fix what another already fixed, or build on a stale
> base. Divergence is read off disk (below). This SOW serializes the rebases so the
> risk is structurally prevented: one stream rebases at a time, onto the font-inclusive
> main, each verified green, SEAM-2 (the only real replay) last and at a committed pause.

## A. The divergence (read off disk, DIVERGENCE-RECON 2026-07-12 - live-reconfirm)
- origin/main @ 676924e9 (pre-font-fix). Carries lint-moments 531b2896 + hud-provider
  881970e0 (both confirmed ON main).
- SEAM-2 feat/seam-2-brand-token-data @ 9d94078c: ahead 7 / behind 13. REAL rebase
  (7 commits replayed over trunk). Mid-schema-authoring (rev-d). Rebase = risk if done
  mid-uncommitted-work.
- EDITORIAL-DESIGN feat/editorial-design-artifact-linter @ 36187fe0: ahead 0 / behind 6.
  Pure fast-forward, zero commits, pre-build. Trivial.
- LLMaLS-HUD feat/llmals-hud @ 881970e0: ahead 0 / behind 1. Merged; ff to main tip picks
  up the merged state. Trivial, and a prerequisite for its render retry.

## B. The order (serialized - one at a time, never simultaneous, section 10 one-active-location)
0. **FONT-INFRA-SOW-01 lands on main FIRST** (Master merges the font fix via a
   MASTER-MERGE block with a verified ancestor-check). This defines the FONT-INCLUSIVE
   main tip that all three streams rebase onto. Do NOT begin any rebase until Master
   confirms the font fix is on origin/main (verified, not asserted). Call this tip
   MAIN_FONT (live-read it: git rev-parse origin/main after the font merge).
1. **EDITORIAL-DESIGN rebases FIRST** (trivial, do it as soon as MAIN_FONT exists):
   fetch, git rebase MAIN_FONT (a fast-forward - zero commits, no conflict), re-baseline
   make verify green, then build its rev-f linter charter on the fresh base. Files a
   rebase-done note in its own chain.
2. **LLMaLS-HUD rebases SECOND** (trivial): fetch, ff feat/llmals-hud to MAIN_FONT (picks
   up the font fix). Then it can run the full HUD render (SOW-11's blocked DoD) - the
   font fix clears frame 585. Present the mp4 -> operator eye-verdict -> SOW-12.
3. **SEAM-2 rebases LAST, AT ITS NEXT COMMITTED PAUSE** (the only real replay - ahead 7):
   - It is mid-schema-authoring (rev-d). It does NOT rebase now. It first LANDS its
     schema commit (roles + comic bubbleText + pillar/slide map, SA-filled), reaching a
     committed pause.
   - THEN it rebases its 7 commits onto MAIN_FONT: fetch, git rebase MAIN_FONT. This WILL
     replay 7 commits over 13 of trunk and MAY conflict (it touches brand-descriptor +
     comic packages; the trunk moved). Resolve conflicts by CONTENT (never blind), verify
     each replayed commit, re-baseline make verify green. If a conflict is non-trivial or
     crosses into another stream's merged work, STOP and escalate to Master - do not
     force-resolve across an unclear boundary.
   - THEN it continues conversion #2 on the fresh, font-inclusive, rebased base.

## C. The rules (each rebase)
- **One at a time.** No two streams rebase simultaneously (section 10 one-active-location;
  simultaneous edits on a shared .git are how collisions happen).
- **Verify the base by ancestor-check BEFORE building** (durability tripwire): a stream
  treats itself as rebased only when git merge-base --is-ancestor MAIN_FONT <branch> -> rc
  0 AND make verify is green. Not "I ran rebase" - the bytes.
- **Chain-integrity (Sparring B3).** A stream rebases at a committed pause, never
  mid-uncommitted-work. SEAM-2 lands its schema commit first for exactly this reason.
- **Live-read MAIN_FONT.** Never trust a SHA written in this SOW; git rev-parse origin/main
  after the font merge is the ground (section SHARED-MAIN). The font fix moves main; read it.
- **Conflicts resolved by content, never blind** (section 4); escalate non-trivial or
  cross-stream conflicts to Master rather than force-resolving.

## D. Why this order (grounded in the numbers)
- Font fix first: it touches shared infra (fonts.manifest / vault) that all streams read;
  landing it first means all three pick it up in ONE rebase each, not two.
- EDITORIAL + LLMaLS before SEAM-2: they are ahead-0 fast-forwards (zero risk), so they
  clear the queue instantly and unblock their own work (EDITORIAL builds, LLMaLS renders).
- SEAM-2 last and paused: it is the ONLY branch with commits to replay (ahead 7) and the
  MOST behind (13), so its rebase is the only one that can conflict. Doing it last (after
  the trivial ones clear) and at a committed pause (not mid-schema-work) minimizes the
  blast radius. Its 7 commits replay onto a main that already has the font fix + the two
  landmarks, so it rebases ONCE, not twice.

## E. Not in scope
- No stream force-pushes. No stream rebases another stream's branch. No stream rebases
  before Master confirms the font fix is on main (verified).
- The font fix itself is FONT-INFRA-SOW-01's charter, not this SOW's.

## F. Resume pointer
Cursor REBASE-COORD-01 (DRAFT). Sequence: (0) Master merges FONT-INFRA-SOW-01 -> MAIN_FONT
defined; (1) EDITORIAL-DESIGN ff-rebase + build; (2) LLMaLS-HUD ff-rebase + full render +
operator verdict; (3) SEAM-2 lands schema commit -> rebase 7 commits onto MAIN_FONT ->
continue conversion. Each verified green by ancestor-check before building. Divergence
numbers are DIVERGENCE-RECON 2026-07-12; live-reconfirm at each rebase.

REBASE-COORD-SOW-01
