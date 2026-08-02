---
sow: hud-recovery
project: ducktyper
rev: c
n: 1
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: b
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_work_repo: 0ea08294
issue_first: true
# FINDING (rev-c). Supersedes the rev-b FINDING; keeps its located verdict and folds in
# Master's SOW-05 sharpening (the recon target is SCENE-LEVEL, not Main-block-only) plus a
# recoverability-onto-current-main assessment. Also records IN THE CHAIN (per CHANNEL-
# DISCIPLINE) a ruling-relevant fact Master raised in chat: the DRAFT rev-b charter Master
# drafted (re-issuing the hunt against hypotheses 4/1 — a component-boundary overlay/scene
# split) should NOT be filed, because git falsifies its premise. The overlay-modern /
# scene-old state is NOT a split of one effort across two components; it is BIRTH ORDER —
# TweetSpotlight was created (c8b5d0a2, 2026-07-05) AFTER the E2 modernization arc shipped,
# in the pre-E2 idiom, and never recomposed. The chrome reads modern because chrome = the
# shared, already-E2-modernized VideoShell, not a landed half of TweetSpotlight.
ledger:
  - claim: "scene-layout-modernization-located-and-SOW05-reconciled — the TweetSpotlight scene layout (Hook card placement + Main 'What it means for you' distribution) is OLD because TweetSpotlight was authored post-E2 in the retired idiom, never recomposed; the E2 modernization arc (SceneBand + hudScale, chrome via VideoShell + all six original siblings) is fully on origin/main 0ea08294. The overlay-modern/scene-old state is birth-order, NOT a component-boundary partial merge (Master's SOW-05-derived H4/H1). Recovery = forward PORT of the E2 pattern onto TweetSpotlight, onto current main, no cherry-pick/revert involved."
    state: FINDING
    commit: 66dff43
    check: "byte-grounded, re-runnable in sovereignagents-platform @ origin/main 0ea08294, all read-only: (1) BOTH scenes render from ONE file — grep -n 'What it means|HookScene|MainScene' packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx -> Hook card + Main block are both in TweetSpotlight.tsx (so 'overlay vs scene' is NOT a two-component split at the TweetSpotlight layer; the overlay is VideoShell, a separate shared file). (2) TweetSpotlight's ENTIRE history across all refs = two commits — git log --oneline --all -- packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx -> {c8b5d0a2 create, 865bfea6 font-fix}; no scene-layout-modernization commit and no revert exist anywhere -> H1 (unmerged) and H2 (reverted) FALSIFIED. (3) The E2 arc is on main and per-sibling — git log --oneline origin/main -- packages/hud-sm-shorts/src/templates/ shows E2 recomposition commits for ToolOfTheDay/FeatureUpdate/CommunityDigest/ConceptOfTheDay/ArticleSpotlight/Announcement (4fb3a9ef,82fe9ea1,6943a9e7,840f2080,6e7c87ae,d533f89d) and git log origin/main -- packages/hud-sm-shorts/src/brand/ shows b987de39 'E2: VideoShell chrome from hudScale roles' — TweetSpotlight has NO E2 commit -> the modernization SHIPPED (H4-elsewhere) but never had a TweetSpotlight arm. (4) Birth order — git show --format=%ci c8b5d0a2 -> 2026-07-05, after the E2 arc -> TweetSpotlight authored post-E2. (5) Old idiom in main's bytes — git show origin/main:packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx | sed -n '230,293p' -> MainScene flexDirection:COL, fixed padding padTop, NO justifyContent (vs HookScene justifyContent center at L206), literal per-ar fontSize (L124), never SceneBand/hudScale. This is the top-anchored/dead-lower-frame signature across BOTH scenes = SOW-05's sharpened symptom, grounded. BEHAVIOR: git history is dispositive on where the modernization is (everywhere via E2 except this one late-born file) and on the absence of any split/revert/unmerged commit; the byte-read grounds the operator's scene-level perceptual verdict. No render gate run — the operator eye-verdict on 0ea08294 (FONT-INFRA SOW-04/05) is the standing perceptual ground."
---

# HUD-RECOVERY SOW-01 — scene-layout modernization LOCATED (FINDING, rev-c)

> Supersedes rev-b (which located the same truth against the Main-block framing). rev-c folds
> in Master's SOW-05 sharpening — the recon target is the whole TweetSpotlight SCENE layout
> (Hook card placement + Main distribution), not the Main block alone — and confirms the
> located verdict holds under that wider, correct framing. It also records the recoverability
> assessment onto current main, and (per CHANNEL-DISCIPLINE) the in-chain ruling-relevant
> fact that the DRAFT rev-b re-hunt charter should not be filed. Read-only recon; no code
> landed. Answers FONT-INFRA SOW-04/05 Q1.

## A. The located answer, under SOW-05's sharpened (scene-level) target
Master's sharpening is adopted and confirmed: the regression is scene-level — the Hook tweet
card floats mid-frame with large empty margins AND the Main "What it means for you" block is
cramped top-third; only the chrome overlay is modern. Located against that wider target, the
verdict is unchanged and now more firmly grounded: both scenes render from one file,
packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx (origin/main 0ea08294), and that
whole file is in the pre-E2 idiom. The scene-layout modernization the operator remembers is
the E2 recomposition arc (the SceneBand primitive + hudScale vocabulary), which is fully on
main — it modernized the shared VideoShell chrome (b987de39) and re-composed all six original
sibling templates, but it never reached TweetSpotlight, which was created after the arc
(c8b5d0a2, 2026-07-05) and never recomposed.

## B. Reconciling with SOW-05's "overlay landed / scene-layout didn't" split
SOW-05 read the mixed HUD as a split: the overlay modernization reached main, the scene-layout
modernization did not. That symptom description is exactly right. But the split is not two
halves of one effort divided by component boundary (Master's leading H4), and not an unmerged
scene-layout half (H1). The bytes show why:

- The overlay the operator sees on TweetSpotlight's render is VideoShell — a shared chrome
  component that the E2 arc modernized once (b987de39) for every format. It reads modern on
  TweetSpotlight's frame because every format wraps in the same modern VideoShell, not because
  a TweetSpotlight-specific overlay commit landed.
- The scene content (Hook card + Main block) lives inside TweetSpotlight.tsx — one file, both
  scenes. There is no separate "scene-layout component" that could have been split off and left
  unmerged. git log --all on that file is two commits total.

So the overlay/scene split is real as a symptom but its cause is birth order, not a partial
merge: the shared chrome was already modern when TweetSpotlight was born; the per-template
scene recomposition (the E2 arm every sibling got) was never written for a template that did
not yet exist. This is the reconciliation Master's rev-b framing needed — and it is why the
rev-b hypotheses resolve as they do below.

## C. The four hypotheses, resolved (under the scene-level target)
- H1 — scene-layout half on an unmerged branch: FALSIFIED. git log --all -- .../TweetSpotlight.tsx = {c8b5d0a2, 865bfea6}. No scene-layout modernization commit for this file exists on any ref.
- H2 — merged then reverted: FALSIFIED. Two-commit total; a revert would be a third. 865bfea6 is the font loader (byte-identity preserved — cannot move layout).
- H4 — component-boundary split (Master's lead): FALSIFIED at the TweetSpotlight layer, RE-EXPLAINED. Hook + Main are one file, not two components; the only genuine two-component fact is chrome (VideoShell, modern, shared) vs scene body (TweetSpotlight, old) — and that is birth order, not a split of one effort that half-landed.
- H3 — never built: CONFIRMED, refined. Not "never built" for the effort (E2 shipped, on main) — never built for TweetSpotlight, a template authored post-E2 in the retired idiom.

## D. Recoverability onto CURRENT main (Master's point 2)
- Shape: forward PORT, not cherry-pick and not revert-of-revert. There is no modernization
  commit to cherry-pick onto TweetSpotlight and no revert to undo. Recovery recomposes
  TweetSpotlight's Hook + Main scenes onto the E2 SceneBand/hudScale vocabulary — the same
  transform the six sibling E2 commits applied. Those commits (4fb3a9ef ToolOfTheDay,
  82fe9ea1 FeatureUpdate, 6943a9e7 CommunityDigest, 840f2080 ConceptOfTheDay, 6e7c87ae
  ArticleSpotlight, d533f89d Announcement) are the worked precedent.
- Drift/conflict cost against 0ea08294: low, and NOT a merge-conflict question. Because
  recovery is a fresh recomposition of one file (not replaying a month-old commit onto a moved
  base), there is no cherry-pick conflict surface. The cost is authoring effort: port two
  scenes to the current SceneBand/hudScale API as it exists on 0ea08294. The API is live on
  current main (every sibling consumes it), so the port targets present bytes, not a stale
  snapshot — the base having moved since June is a non-issue for a forward port.
- Effort: moderate, one file, self-contained. TweetSpotlight already renders through the
  modern VideoShell; only its scene bodies need recomposition. Operator-eyeball-gated against
  the modern siblings, per the HUD program's inverted-gate + eyeball discipline.
- Not a deliberate exclusion. No SOW records a decision to keep TweetSpotlight old; the old
  idiom is a birth-order accident. There is no revert decision to honor — porting overrides no
  one.

## E. Ruling-relevant, recorded in the chain (CHANNEL-DISCIPLINE)
Master drafted a DRAFT rev-b charter (block HUD-RECOVERY-REV-B-WRITE) to re-issue the hunt
against the scene-level target, leading with H4 (component split) and H1 (unmerged half).
Recommendation: do not file it. Its symptom-framing (scene-level, both scenes) is correct and
is adopted here; its hypotheses are falsified by section C above — a fresh Claude run on it
would spend a session confirming the non-existence of a scene-layout commit and an
overlay/scene component-split that git shows do not exist. The recon is already complete; this
FINDING (and rev-b before it) is the located answer. If Master still wants an independent
re-verification, that is Master's call — but it should be framed as "verify the FINDING," not
"locate the modernization," which is done. (Filing the DRAFT rev-b alongside this FINDING would
also collide on rev b / supersedes a and re-open a closed target — a section-5 append-don't-revert hazard.)

## F. Scope honored (section 7)
No code landed. Did not recover/re-land, did not touch the font fix (landed 865bfea6 -> 0ea08294),
did not edit any HUD component. Read-only git + SOW recon only.

## G. Resume pointer
FINDING filed (rev-c supersedes rev-b; both locate the same truth, rev-c under SOW-05's
sharpened scene-level target + recoverability assessment). Answers FONT-INFRA SOW-04/05 Q1.
Q2 (recovery owner) is Master's to route. If routed: forward-port the E2 SceneBand/hudScale
recomposition onto packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx (Hook + Main scenes),
modelled on the six E2 sibling commits, onto current origin/main (0ea08294 at recon; use live),
operator-eyeball-gated against the modern siblings. No revert, no cherry-pick. Likely owner:
LLMaLS-HUD (owns TweetSpotlight per sow/llmals + sow/arch-sep) or the HUD-surface stream (owns
the E2 pattern). Nothing further for hud-recovery to LOCATE.

HUD-RECOVERY-SOW-01 (rev-c, FINDING)
