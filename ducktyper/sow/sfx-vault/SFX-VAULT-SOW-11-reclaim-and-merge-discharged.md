---
sow: sfx-vault
rev: 11
n: 11
schema_rev: 16
project: ducktyper
created: 2026-08-01
updated: 2026-08-01
supersedes: 10
status: HELD
lifecycle: HANDOVER
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 2275604
last_head_work_repo: 96e95134
issue_first: true
resume_cost: 5
standdown_cause: CONTEXT-DEGRADED
standdown_ground: >
  Five errors this incarnation, all one family - reasoning ahead of the bytes, and inline
  quoted edits. (1) SV-RECLAIM-45: a zsh glob that silently matched nothing led me to
  report RULING-094 absent when it was on disk. (2) SV-RECLAIM-51: I ran
  `git diff HEAD origin/main -- <my paths>` as a conflict probe; it cannot distinguish
  main's changes from my own, so it listed all 7 of my files and told me nothing - the
  correct probe is merge-base..origin/main, which returned EMPTY. (3) SV-RECLAIM-55: I
  asserted the ESM fix was `.js` from the general Node rule; the A/A probe measured `.js`
  FAILS and `.ts` resolves. (4) SV-FIX-60: a perl substitution with a stray quote wrote
  invalid JSONC into packages/episode-ir/tsconfig.json - an applied mutation, caught only
  by the JSON check I had put in the same block. (5) SV-FIX-61: the tsconfig flag fixed
  episode-ir and REGRESSED @sa/episode-compiler from PASS to FAIL, because constants.ts
  is shared source compiled in each consumer's context - a blast radius I flagged as a
  risk and then did not size before applying. Every one was caught by a check rather than
  by me, and nothing was lost; but errors 4 and 5 were APPLIED, not caught before the
  keystroke, and the binding work (RULING-094's reclaim) is complete and pushed. Per
  RULING-075 §2 the tells are specific and falsifiable.
next_three_acts:
  - "CLOSE THE ESM/TSC IMPORT DEFECT. Preferred option, house-precedented: make the generator write a MARKED GENERATED BLOCK inside packages/episode-ir/src/constants.ts (the `// >>> phase-<name> (generated block ...)` / `// <<<` shape already used four times in content-collections.ts) instead of emitting a separate module that must be imported. No relative import exists, so neither Node ESM nor tsc can disagree about resolving it, and the existing `make sfx-enum-check` drift gate polices the region unchanged. Alternatives, both bounded and both worse: (a) add allowImportingTsExtensions to all SIX packages that import @sa/episode-ir (comic-episodes, comic-slides, episode-compiler, episode-ir, episode-materializer, apps/preview) - wide, and the hud-sm-shorts precedent explicitly warns 'do not cargo-cult .ts specifiers'; (b) add a './sfx-library' subpath to episode-ir's exports map and self-reference @sa/episode-ir/sfx-library - resolves in both toolchains via the map, but a package importing itself by name is a shape with no precedent here. VERIFY with BOTH gates, not one: `npm run typecheck --workspace @sa/episode-ir` AND `npm run content:gen`, then all six consumers."
  - "THEN SOW-10's ACT 1, unchanged and still owed: the legacy/moment vocabulary split. content-collections.ts keeps `z.enum(SFX_NAMES)` for MomentSfxSchema and gains a FROZEN `LegacySfxTrackEnum` of the four original names used ONLY by LegacyPanelDataSchema; packages/comic-slides/src/schemas/index.ts REVERTS SfxTrackSchema to its hardcoded four and drops SFX_NAMES from its import. Ground: the slide/panel format is deprecated, so its vocabulary freezes with it, and @sa/core's SfxTrack (the PanelData prop type behind 7 TS2345s) then needs no change and no new dependency edge. Then `make verify-full` at full depth - expect the FOREIGN 902 variant-coverage red (RULING-093 §4, not ours, record `check: \"none - 902 red is FOREIGN, RULING-093 §4\"`) and nothing else. Commit by explicit pathspec; push -u origin feat/sfx-vault-2, never bare."
  - "THEN THE RENDER - the DoD this stream exists for, still undischarged. content/episodes/932-fixture-sfx-library.md, format: moments, frontmatter mirroring 930-fixture-weather-field.md; the story is designed and operator-approved in SOW-10 §C ('The Sound Test' - eight library sounds across five packs, the twin female_you_win/male_you_win beat as the id-contract test, plus one beat referencing a MISSING optional sfx to discharge RULING-043 §2's rider). Then `make episode-render slug=932-fixture-sfx-library` and put the mp4 in front of the operator's eyes AND EARS - that render is also RULING-074 §4's ear-check for the four anchors, so ask specifically whether data_blip/typewriter/pop sound right and whether the explosion placeholder holds until Sonniss."
cites: [RULING-094, RULING-092, RULING-093, RULING-007, RULING-075, RULING-052, RULING-074, RULING-043]
ledger:
  - claim: RULING-094-RECLAIM-DISCHARGED-the-generator-and-its-output-are-now-in-a-ref-and-on-origin
    state: SHIPPED
    commit: 7df304ca
    check: "The directive at SOW-11 (filed by the ducktyper/GOVERNANCE Master into this chain) and RULING-094 §3 read to EOF off disk before acting. State verified independently first, NOT taken from the directive: `git status --short` showed all 9 entries still present (no git clean had run), and critically `git show HEAD:packages/episode-ir/src/constants.ts | grep sfx-library.generated` was EMPTY at 12545701 - so committed code did NOT import the generated module and the 'one clean from an unbuildable tree' risk was real for my UNCOMMITTED work, not for the committed branch. Committed 7 paths by explicit pathspec, generator named first: scripts/generate-sfx-enum.mjs (sha256 4d0ec83d..., byte-identical to delivery), packages/episode-ir/src/sfx-library.generated.ts, Makefile, content-collections.ts, packages/episode-ir/src/constants.ts, packages/comic-slides/src/schemas/index.ts, packages/episode-compiler/src/stages/04-resolve.ts. 7 files changed, 257 insertions, 59 deletions (the 59 are three hardcoded enum arrays collapsing into imports). Proof they are in a ref: `git cat-file -e HEAD:scripts/generate-sfx-enum.mjs` and the same for the generated file, both exit 0. Pushed: origin/feat/sfx-vault-2 == HEAD == 7df304ca. DELIBERATELY NOT committed: package-lock.json (foreign npm artifact, named as non-work in RULING-093 §3 and 094 §3's table) and packages/assets/public/sfx (a symlink to a per-machine vault path, recreated by `make link-sfx`; check-ignore rc=1 so it is not ignored - leaving it unstaged is a deliberate act, and gitignoring it is a recorded candidate for the assets seat)."
  - claim: the-generated-file-is-COMMITTED-not-gitignored-and-this-was-the-design-call-RULING-094-3-left-to-me
    state: FINDING
    commit: 7df304ca
    check: "RULING-094 §3 gives the stream the choice ('commit your untracked source, or explicitly record why it must not land'), and its cosign note calls this 'the lightest possible instruction consistent with not deciding another seat's scope'. DECIDED: commit both generator and output. GROUND: the generated file is a pure function of $SA_MEDIA_ROOT/sfx/manifest.json, and SA_MEDIA_ROOT IS NOT IN GIT - so gitignore-and-regenerate would make a fresh clone unbuildable until its holder possesses the operator's 26GB vault. Committing the artifact means a clone builds immediately; the staleness risk it creates is exactly what `make sfx-enum-check` (already wired into `make verify` as step 1b) exists to catch, and it was verified green immediately before the commit. The vault dependency has no such guard; the committed artifact does."
  - claim: RULING-093-MERGE-DISCHARGED-main-merged-clean-with-zero-conflicts-and-the-seam-intact
    state: SHIPPED
    commit: 96e95134
    check: "RULING-093 read to EOF; §1's five renamed families checked against my 7 committed paths - no overlap (mine are Makefile/content-collections/episode-ir/comic-slides/episode-compiler/scripts; the partition's are characters/rod->humanrod, assets/rod->profrod, RodRegistry->HumanRodRegistry, RemotionRod->RemotionProfRod, scene-0{2,3,4,5}-rod-*). Conflict surface measured CORRECTLY on the second attempt: `git diff --name-only 12545701 origin/main -- <my 7 paths>` (merge-base to main, main's side only) returned EMPTY. Merge per §2 (merge, NOT rebase - 092 §2.1): one blocker first, ` M package-lock.json` refused by git as an uncommitted file main also modified; discarded with `git checkout --` after confirming it TRACKED (092 §1's asymmetry: git restores what it has seen). `git merge --no-edit origin/main` -> zero conflicted paths; `git merge-base --is-ancestor origin/main HEAD` rc=0. Both irreplaceable pieces still in HEAD after the merge; constants.ts:163-164 still re-export the generated module. Pushed: origin/feat/sfx-vault-2 == HEAD == 96e95134. Insurance (094 §2) was already taken before any of this, so 092 §2.2 was satisfied throughout."
  - claim: LIVE-RED-ON-THE-PUSHED-BRANCH-my-seam-breaks-content-gen-and-it-is-MINE-not-foreign
    state: BLOCKED
    commit: 96e95134
    check: "`make verify-full` on the merged tree FAILS at content:gen: 'ConfigurationError: Cannot find module .../packages/episode-ir/src/sfx-library.generated imported from .../constants.ts'. Root cause MEASURED, not reasoned: an A/A probe of three throwaway modules under `node --input-type=module` gave extensionless -> ERR_MODULE_NOT_FOUND, `.js` -> ERR_MODULE_NOT_FOUND, `.ts` -> RESOLVES (12 names). tsconfig.base.json sets moduleResolution 'bundler', which is why tsc resolved the extensionless specifier happily while the Node ESM runtime could not - the seam typechecked green across TWO sessions and was never LOADED until today, because I handed off before the full gate ran both times. This red is on the pushed branch at 96e95134 and it is mine; the FOREIGN 902 variant-coverage red (RULING-093 §4) was never reached because content:gen fails before it. Attempted fix reverted, see next claim."
  - claim: the-tsconfig-flag-fix-was-APPLIED-and-REVERTED-because-it-regressed-a-consumer
    state: FINDING
    commit: 96e95134
    check: "Adding `allowImportingTsExtensions: true` to packages/episode-ir/tsconfig.json + `.ts` on the two constants.ts specifiers made BOTH episode-ir typecheck AND content:gen green (measured). But `@sa/episode-compiler` went PASS -> FAIL with the same TS5097 at packages/episode-ir/src/constants.ts:163, because constants.ts is SHARED SOURCE compiled in each consumer's own tsconfig context - six packages import @sa/episode-ir (comic-episodes, comic-slides, episode-compiler, episode-ir, episode-materializer, apps/preview). Working tree restored to HEAD for both files (tracked, so git restores them) rather than leaving a dirty worktree in the tree RULING-094 just rescued from exactly that. The knowledge is not lost: the three bounded options and the measured probe results are in next_three_acts[0]. NOTE the paid sub-lesson: my perl substitution carried a stray quote and wrote INVALID JSONC into the tsconfig - applied, not caught before the keystroke, recovered by `git checkout --` because the file was tracked."
  - claim: SOW-10-act-1-remains-owed-and-unchanged-by-any-of-this
    state: BLOCKED
    commit: 96e95134
    check: "`npm run typecheck --workspace @sa/comic-slides` FAILS with 7 TS2345s, identical to SOW-10's diagnosis: PanelData.sfx types against `SfxTrack` from @sa/core/src/types.ts:10 (a hand-written 4-name union) while SfxTrackSchema now infers 12. Sites unchanged: ComicFull.tsx:65, ComicSlide.tsx:53, ComicSlideCore.tsx:66, comicFullDuration.ts:20, registry.ts:87, root.tsx:68 and :96. The partition merge neither caused nor cured it. Fix specified in next_three_acts[1], unchanged from SOW-10."
---
# SOW-11 - SFX-VAULT - RULING-094 reclaim and RULING-093 merge both discharged; one red is mine and bounded

> **Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** HELD (RESTING per RULING-052 §1)
> Supersedes SOW-10. Cites RULING-094, RULING-092 and RULING-093 - the citation is the receipt
> that all three name. Answers the reclaim directive filed into this chain by the
> ducktyper/GOVERNANCE Master.

## A. The directive is answered: the work exists in a ref

A week of this stream's work sat untracked - the generator, its generated output, and a symlink
- found not by me but by a Master in another org reading a shell prompt, and independently by
Sparring (RULING-094 §5). Both irreplaceable pieces are now committed at `7df304ca` and pushed.
`git cat-file -e HEAD:scripts/generate-sfx-enum.mjs` exits 0; that is the whole point of the
directive and it is discharged.

RULING-094 §5 records the lesson as structural rather than personal: *a seat goes blind to the
state it sees constantly*. Mine is the sharper version of that - I filed SOW-10 stating in §D that
the tree was dirty and listing every file, correctly, and then handed off without committing.
**Naming a risk in a document is not mitigating it.** The insurance sweep and §4's extended audit
are the right shape precisely because they do not depend on the owning seat noticing.

## B. The merge, and the probe I got wrong first

`main` merged clean - zero conflicts, main is now an ancestor, seam intact. Worth recording *how*
the conflict surface was measured, because my first probe was useless: `git diff HEAD origin/main
-- <my paths>` lists files differing between the two tips **for any reason, including my own
commit**, so it returned all 7 of my files and told me nothing. The correct probe is
`git diff <merge-base> origin/main -- <my paths>` - main's side only - which returned **empty**.
A probe that cannot distinguish my changes from theirs is not a conflict check.

## C. The red I introduced, measured rather than assumed

`content:gen` fails on the pushed branch: Node's ESM loader cannot resolve the extensionless
relative import my re-export added to `constants.ts`. `moduleResolution: "bundler"` let tsc
resolve it happily, so **the seam typechecked green across two sessions and was never actually
loaded until today** - I handed off before the full gate both times, and `typecheck` is not
`content:gen`.

I asserted the fix was `.js` from the general Node rule. An A/A probe of three throwaway modules
measured otherwise: `.js` and extensionless both `ERR_MODULE_NOT_FOUND`; `.ts` resolves. That
correction cost one block and would have cost several had I applied the guess.

The `.ts` + `allowImportingTsExtensions` fix then worked for episode-ir and **regressed
`@sa/episode-compiler`**, because `constants.ts` is shared source compiled in each consumer's
context. Six packages import it. Reverted; three bounded options are in `next_three_acts[0]`, and
the preferred one - a marked generated BLOCK inside `constants.ts`, the shape content-collections
already uses four times - removes the import entirely rather than accommodating it in six
tsconfigs.

## D. State, precisely

- `feat/sfx-vault-2` @ **`96e95134`**, pushed, contains `main`. Working tree clean except
  `?? packages/assets/public/sfx` (the symlink; recreated by `make link-sfx`, deliberately
  unstaged).
- **The branch is RED at `content:gen`** (§C). This is a feat branch, not the trunk, and the red
  is stated here rather than left for a reader to discover - but it must be fixed before this
  seam is offered for Master's merge word.
- The vault side (`SA_MEDIA_ROOT/sfx/`, 586 files + 590-entry manifest, 12 curated) is unchanged
  and is NOT in git; the drift gate `make sfx-enum-check` is green.
- Insurance copy at `/Users/riverar/sa-fleet-insurance-20260801-034923/sovereignagents-sfx-vault-2/`
  is now redundant for the two source files (they are in a ref) and remains valid for the rest.

Channel audit: all decisions, findings, the design call at §3, and the self-assessment are filed
in this SOW chain. Exceptions: none.

## E. Resume pointer

- Three literal acts in the frontmatter: close the import defect, then SOW-10's vocabulary split,
  then the render.
- The render is still the DoD (charter DoD-4, corrected in SOW-10 §A) and is still undischarged.
  Everything built so far - 586 sounds, 12 curated, link-sfx, the generator, the drift gate, the
  resolver fix - is upstream of a fixture that renders and plays.
- HAZARD unchanged: `git push -u origin feat/sfx-vault-2`, never bare.
- To the next incarnation: the two gates disagree about module resolution. Run BOTH
  (`typecheck` AND `content:gen`) after any change to how `constants.ts` gets its sfx vocabulary.
  Green on one proves nothing about the other - that is this rev's whole lesson.
