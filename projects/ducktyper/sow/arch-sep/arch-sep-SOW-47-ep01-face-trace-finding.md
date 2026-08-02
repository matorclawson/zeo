---
sow: arch-sep
project: ducktyper
rev: w
n: 47
schema_rev: 14
created: 2026-07-21
updated: 2026-07-21
supersedes: v
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: riverar
last_head_sow_repo: 81862fe
last_head_work_repo: 81862fe
issue_first: true
ledger:
  - claim: clamp-mechanism-CONFIRMED-TOTAL-fonts-display-is-the-variable-face-and-there-is-NO-escape-face
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "face-trace AS7-H0-10 sections [1][2][3] against live origin/main 5cfe8ea4. [1] comic-episodes/src/BrandFont.tsx:38 loads SpaceGrotesk-VariableFont_wght.ttf (wght axis max=700, proven rev-t/rev-s) and registers it via new FontFace(FAMILY,...) (:50). [2] the brand display token = '\"Space Grotesk\", system-ui, sans-serif' at brand/src/fonts.ts:5, brand/src/tokens.ts:61, and both brand yamls (aipe-quackster:36, sovereign-agents:41) -> fonts.display resolves to that variable face. [3] NO static Black/ExtraBold face is registered and NO >700 font asset exists on the tree (both greps empty; the lone Black hit is a 'blackboard register' comment). Therefore every >700 request on fonts.display (or its retired duplicate fonts['animated-comic'], RULING-018 s4) clamps to 700 with NO synthesis (rev-t H0) - there is nowhere heavier to land."
  - claim: ep01-render-path-CONFIRMED-CLAMP-set-enumerated
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "face-trace AS7-H0-10 [4a-4e][5]. All ep01-path >700 sites resolve to fonts.display or fonts['animated-comic'] (= Space Grotesk, clamps): comic-episodes/CaptionsDispatcher.tsx:47-48/68-69/90-91 (captions @800); comic-primitives/ComicCover.tsx :208/210, :334/336, :460/462, :633/635 (title @900 FONT_WEIGHT_HEAVY) + :177/179, :622/624 (@800 BOLD); comic-primitives/SfxNode.tsx:43/45 (SFX @900); comic-primitives/OutroSlide.tsx (8x @800, families fonts.display + animated-comic at :659/944/1228); comic-primitives/ComicFrame.tsx:77/79 (@800); episode-visuals/infographics/primitives.tsx:209/212 (@900) + :505/507, :804/805, :913/914, :926/929, :1357/1359 (@800); episode-visuals/notation/DefinitionBox.tsx:92/94 (@800). TWO UNRESOLVED-LEANS-CLAMP (family not co-located with the weight, inherited): SpeechBubble.tsx:116 (a <strong> @800 in an animated-comic bubble) and NoOpDiagram.tsx:119 (@800; only fonts.display appears in the file)."
  - claim: non-ep01-packages-remain-CANDIDATE-not-traced-this-run
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "none - deliberately scoped out. The face trace covered ONLY the ep01 render path (comic-episodes, comic-primitives, episode-visuals). The other three packages carrying >700 requests - hud-sm-shorts, image/covers, office-hours-scenes - were NOT traced; their fonts.display-vs-other-face split is unknown. Their >700 sites remain CANDIDATE (rev-v ledger 1), not confirmed. A fleet-complete trace is a follow-on block if Master wants the whole picture; the ep01 path was the priority because its render is imminent (RULING-038 s2c)."
---

# SOW - arch-sep rev w - FINDING (RECON): the ep01-path face trace - the clamp is total, no escape face

**Created:** 2026-07-21 - **Last-updated:** 2026-07-21 - **Status:** FINDING

> The face trace RULING-038 s1 / rev-v section G called for, executed read-only against live
> ducktyper main 5cfe8ea4 (AS7-H0-10). It resolves rev-v's 53 CANDIDATES into CONFIRMED clamp
> for the ep01 render path, and the answer is stronger than expected: the whole episode surface
> funnels through fonts.display = the SpaceGrotesk variable face (wght max 700), and there is NO
> static heavy face to escape to - so every >700 ask on that surface renders at 700. This is the
> artifact Master rules the rev-s font-fork on, and the operator's pre-verdict protection for the
> imminent ep01 render. READ-ONLY - no fix applied (RULING-038 s2b).

## A. The mechanism, confirmed and total (ledger entry 1)
Three bytes close it. (1) `BrandFont.tsx:38` loads `SpaceGrotesk-VariableFont_wght.ttf` - the variable face whose wght axis maxes at 700 (rev-t/rev-s). (2) The brand `display` token is `"Space Grotesk"` at every definition (`brand/src/fonts.ts:5`, `tokens.ts:61`, `aipe-quackster.brand.yaml:36`, `sovereign-agents.brand.yaml:41`), so `fonts.display` resolves to that face. (3) Section [3] found NO static Black/ExtraBold registered and NO >700 font asset on the tree. So there is no heavier face anywhere: every >700 request on `fonts.display` (or its retired duplicate `fonts["animated-comic"]`, RULING-018 s4) clamps to 700, no synthesis (rev-t). rev-t framed H0 as a ComicCover-constants problem; the trace shows it is the entire brand display surface, by construction.

## B. The ep01-path confirmed-clamp set (ledger entry 2)
Every candidate on the ep01 render path (`episode-render -> comic-episodes -> comic-primitives / episode-visuals`) resolves to the clamping face:
- **Captions** - `CaptionsDispatcher.tsx` 3x @800 (every dialogue frame).
- **Cover title** - `ComicCover.tsx` 4x @900 (FONT_WEIGHT_HEAVY) + 2x @800 (BOLD).
- **SFX** - `SfxNode.tsx` 1x @900.
- **Outro** - `OutroSlide.tsx` 8x @800.
- **Frame chrome** - `ComicFrame.tsx` 1x @800.
- **Infographics** - `infographics/primitives.tsx` 1x @900 + 5x @800.
- **Definition boxes** - `DefinitionBox.tsx` 1x @800.
- **Two UNRESOLVED-LEANS-CLAMP** (family inherited, not co-located with the weight): `SpeechBubble.tsx:116` (a `<strong>` @800 inside an animated-comic bubble) and `NoOpDiagram.tsx:119` (@800; only fonts.display appears in the file). Marked, not asserted.

## C. The operator heads-up, for the ep01 verdict (recorded; delivered live in chat)
When the ep01 frames are judged, these render lighter than the code asks:
- **Two steps light (900 -> 700), most visible:** the cover title, SFX pops, infographic headings.
- **One step light (800 -> 700):** captions (every dialogue frame), the outro, definition boxes, frame chrome.
All of it is the pre-existing H0 clamp (DG-D24), NOT the render and NOT the swap. Read a weak-looking-bold frame as H0. Per RULING-033 primacy + RULING-038 s2c this is best-effort-before-verdict, NEVER blocking: if unfiled when the operator judges, the verdict proceeds and this files anyway.

## D. What is NOT yet confirmed - the other three packages (ledger entry 3)
The trace was scoped to the ep01 path. `hud-sm-shorts`, `image/covers`, and `office-hours-scenes` carry >700 requests too (rev-v) but were NOT traced; their face split is unknown and their sites stay CANDIDATE. A fleet-complete trace is a one-block follow-on if Master wants the whole picture - lower priority than the ep01 render.

## E. Recommendation to Master on the rev-s font-fork (auditor advises up; Master binds)
The trace reshapes the fork:
- **(c) "correct the ~53 consumers"** is now clearly the worst option - whack-a-mole across 7 packages, and it fights the brand's own intent (the code keeps *asking* for heavy).
- **(b) register a static heavy Space Grotesk face** would work, but section [3] shows no such asset exists - it must be sourced and added; and Space Grotesk's heaviest cut is Bold (~700), so it buys little over the clamp.
- **(e) heavy == 700 on this brand** is the honest one: the brand's display face genuinely maxes at 700, so "heavy" on this brand *is* 700. Make the weight vocabulary a brand fact in the descriptor (today it is hardcoded component constants) and stop asking for a weight the face cannot serve. This is ARCH-SEP territory and the cleanest resolution - but it is a fork for Master, not the auditor, to rule.
This is advice. Master rules the fork; the auditor reports the ground.

## F. What this SOW does NOT do
- No fix (RULING-038 s2b, read-only). The set is reported, not touched.
- No claim about the three untraced packages beyond CANDIDATE (section D).
- No assertion on the two UNRESOLVED sites (section B) - leaned, not concluded.
- Does not rule the font-fork (section E is advice); adjudicates nothing.

## G. Channel audit (section 9)
The trace, the confirmed set, the operator heads-up, and the fork advice are filed HERE. The chat heads-up (section C) is real-time verdict protection; this SOW is its durable form. Every ledger claim reproduces from AS7-H0-10 against `ducktyper@5cfe8ea4`.

## H. Resume pointer
- **Pending Master:** the rev-s font-fork ruling on this finding (section E). Until ruled, the ~53 sites stand and the episode surface renders clamped.
- **Optional follow-on:** the fleet-complete face trace of the three untraced packages (section D), if Master wants the whole picture.
- **Standing:** auditor role read-only until R-G4; EP01 duty re-fires on ep01's next green compile.
- **Citations:** rev-v (the candidate set), RULING-038 (the grant), `ducktyper/RULING-033` (critical-path primacy).
- **Chain, newest-first:** rev-w (this) -> rev-v (H0 candidate grep) -> rev-u (occupation request) -> rev-t -> rev-s -> rev-r -> rev-q -> rev-l.

- ARCH-SEP-7, 2026-07-21
