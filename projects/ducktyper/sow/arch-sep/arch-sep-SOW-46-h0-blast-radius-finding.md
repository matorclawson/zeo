---
sow: arch-sep
project: ducktyper
rev: v
n: 46
schema_rev: 14
created: 2026-07-21
updated: 2026-07-21
supersedes: u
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
  - claim: H0-blast-radius-CANDIDATE-53-over700-request-sites-across-7-packages
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "git grep against live origin/main tip 5cfe8ea4 (read live via git rev-parse, block AS7-H0-09). fontWeight 3-digit histogram: 700x61, 800x47, 600x25, 500x18, 400x11, 300x3, 900x2 -> literal >700 = 49; plus FONT_WEIGHT_HEAVY=900 (comic-primitives/src/ComicCover.tsx:73) used 4x (:210/:336/:462/:635) = 53 request sites. Packages: comic-episodes, comic-primitives, episode-visuals, hud-sm-shorts, image/covers, office-hours-scenes. Reproduce: cd ducktyper && git grep -hoE 'fontWeight[^A-Za-z0-9]{0,6}[0-9]{3}' origin/main -- '*.ts' '*.tsx' '*.css' | grep -oE '[0-9]{3}$' | sort | uniq -c | sort -rn"
  - claim: CONFIRMED-CLAMP-is-a-SUBSET-of-the-53-face-per-site-trace-NOT-run-presence-not-behavior
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "none - deliberately not run this session (presence-vs-behavior, section 6). The grep proves the >700 REQUEST exists; it does NOT prove each site RENDERS clamped. H0's 700-max clamp is proven ONLY for the SpaceGrotesk BrandFont variable face (rev-t/rev-s @08bd3fd1, fvar wght max=700). Sites rendering on a different face (a static Black/Bold, a non-brand family) do NOT clamp. Confirmed-clamp set = of the 53, those resolving to the SpaceGrotesk brand face, and is a strict subset. The face-per-site trace is a one-block next act if Master rules or the operator wants it pre-render."
  - claim: EP01-render-path-clamp-candidates-flagged-to-operator-before-verdict
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "ep01 pipeline is episode-render -> comic-episodes (compile/materialize/render, rev-t F), so all three episode packages are on the imminent render surface. Candidate clamp sites: comic-episodes/CaptionsDispatcher.tsx:48/69/91 (captions @800); comic-primitives ComicFrame.tsx:79, OutroSlide.tsx (x8 @800), SfxNode.tsx:45 (@900), SpeechBubble.tsx:116/528 (@800), ComicCover.tsx FONT_WEIGHT_HEAVY=900 (x4); episode-visuals NoOpDiagram.tsx:119, infographics/primitives.tsx (x6, incl :212 @900), notation/DefinitionBox.tsx:94. Flagged to the operator in chat this turn. Best-effort-before-verdict, NEVER blocking: ducktyper/RULING-033 critical-path primacy governs (Master update 2) + RULING-038 s2c EP01 duty. If unfiled when the operator judges frames, the verdict proceeds and this files anyway."
---

# SOW - arch-sep rev v - FINDING (RECON): the H0 blast-radius grep, and it is fleet-wide

**Created:** 2026-07-21 - **Last-updated:** 2026-07-21 - **Status:** FINDING

> Master's Option-4 first act (RULING-038 s1), executed: the never-run repo-wide fontWeight
> 800/900 grep, against LIVE ducktyper main tip 5cfe8ea4 (read live per RULING-031's
> discipline, never a doc's SHA). Result: ~53 >700 request sites across 7 packages - the
> blast radius rev-t could only estimate is fleet-wide, and it materially enlarges the rev-s
> font-fix fork (b)/(c)/(e), which Master rules on this output. This SOW carries the finding,
> the two corrections RULING-038 s3 ordered, and the non-blocking reading of the EP01 duty.
> READ-ONLY throughout - no fix applied (RULING-038 s2b).

## A. What the grep found (ledger entry 1)
Full 3-digit fontWeight histogram at 5cfe8ea4: 700x61, 800x47, 600x25, 500x18, 400x11, 300x3, 900x2. Everything <=700 renders as authored; the 800 (47) and 900 (2) literals, plus FONT_WEIGHT_HEAVY=900 (ComicCover.tsx:73) used 4x, = ~53 request sites are the candidates. They span seven packages: comic-episodes, comic-primitives, episode-visuals, hud-sm-shorts, image/covers, office-hours-scenes. rev-t section B's "ComicCover constants" picture is SUPERSEDED: the pattern is org-wide, present in every render surface the fleet ships.

## B. The boundary that keeps this a finding and not an overclaim (ledger entry 2)
The grep proves the REQUEST exists (presence). It does NOT prove each site RENDERS clamped (behavior - section 6, the presence-vs-behavior line). H0's 700-max is proven ONLY for the SpaceGrotesk BrandFont variable face (rev-t/rev-s, fvar wght max=700). A site rendering on a different face - a static Black/Bold, a non-brand family - with an 800/900 ask does NOT clamp. So:

> Confirmed-clamp set = of the 53 candidates, those that resolve to the SpaceGrotesk brand face - a strict subset.

The face-per-site trace was deliberately NOT run this session. It is a one-block read (resolve each site's active fontFamily -> its registered axis) and is the natural next act - offered to Master / the operator, prioritised on the ep01 path (section C) if wanted before the imminent render.

## C. EP01 render-path priority + the operator heads-up (ledger entry 3)
ep01 renders episode-render -> comic-episodes -> comic-primitives / episode-visuals (rev-t F), so all three episode packages are on the render surface hours away. Candidate clamp sites there: captions @800 (CaptionsDispatcher.tsx:48/69/91), SFX @900 (SfxNode.tsx:45), infographic headings @900 (infographics/primitives.tsx:212) and @800 (x5), the cover title @900 (ComicCover HEAVY), OutroSlide x8 @800, SpeechBubble, ComicFrame, NoOpDiagram, DefinitionBox. Whichever of these render on the brand face come out at 700 - one to two weight-steps lighter than authored. Flagged to the operator in chat so a weak-looking-bold frame is read as the pre-existing H0 clamp (DG-D24), not the render or the swap - the verdict-burn rev-t warned of.

## D. The non-blocking reading (Master update 2, recorded as ordered)
Per ducktyper/RULING-033 critical-path primacy and RULING-038 s2c: the EP01 brand-surface audit is best-effort-before-verdict, NEVER blocking. If this finding is not landed when the operator sits down to judge frames, the verdict proceeds and arch-sep files anyway. RULING-033 governs; the audit yields to it.

## E. The two corrections RULING-038 s3 ordered into this rev
1. sb's fix queue is HELD, not blocked - a chosen wait on RULING-031 step 5's sequencing, healthy by definition. rev-u section E's coupling watch stands; the one word is corrected here.
2. The boot-doc drift flag is resolved AT DISK - Master confirmed (RULING-038 s3b) roles/BOOT-*.md were re-synced to Rev 14 on 2026-07-18 and verified at bytes 2026-07-20; the sow-lint run this session independently shows all six governance docs current at Rev 14. The Rev-13 staleness I flagged lived in the SPAWN PAYLOAD, not on disk - already routed to whoever assembles spawn prompts. My raise-against-the-copy / confirm-at-disk framing was the right instrument-honest shape; nothing outstanding on arch-sep's side beyond this record.

## F. What this SOW does NOT do
- No fix. RULING-038 s2b: the auditor is read-only. The 53 sites are reported, not touched; the constants/registration change is the rev-s fork, Master's to rule on this finding.
- No face trace yet (section B) - presence established, behavior deliberately deferred to a scoped next block.
- No claim that all 53 clamp - only the SpaceGrotesk-brand-face subset does, and that subset is not yet enumerated.
- Asserts nothing about another stream from a board row.

## G. Recommendation to Master (auditor advises up; Master binds)
The fork is now materially heavier than rev-s framed it: option (c) "correct the consumers" is no longer a handful of ComicCover constants but ~53 sites across 7 packages, and option (e) "heavy = 700 on this brand" would re-home a fleet-wide weight vocabulary into the descriptor. Suggested next act, one read-only block, ep01-path first: trace the active face at the comic-episodes / comic-primitives / episode-visuals candidate sites, so the fork is ruled on the confirmed-clamp subset, not the candidate 53. If the operator's render is imminent, that trace is also the cheapest protection of the verdict. Master rules; this is advice, not a directive.

## H. Channel audit (section 9)
The finding, the non-blocking reading, and both corrections are filed HERE, not in chat. The chat heads-up to the operator (section C) is a real-time verdict protection; its durable form is this SOW. Every ledger claim is reproducible from its check against ducktyper@5cfe8ea4.

## I. Resume pointer
- Next act (pending Master / operator): the ep01-path face trace (section G) - resolves candidate -> confirmed clamp, feeds the rev-s fork.
- Standing: the auditor role (RULING-038 s2) is live and read-only until R-G4 revival; the EP01 duty re-fires on ep01's next green compile.
- Citations: RULING-038 (bare, unique integer), ducktyper/RULING-033 (critical-path primacy). Duplicate-integer hygiene noted (ducktyper/RULING-036, ducktyper/RULING-037 per ducktyper/RULING-035 s5) - not cited here.
- Chain, newest-first: rev-v (this) -> rev-u (occupation request, RULING-038's requested_by) -> rev-t -> rev-s -> rev-r -> rev-q -> rev-l.

- ARCH-SEP-7, 2026-07-21
