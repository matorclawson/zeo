---
sow: rasa-episode
project: ducktyper
rev: u
n: 21
schema_rev: 17
incarnation: 9aa1b417
created: 2026-08-21
updated: 2026-08-21
supersedes: t
requested_by: "Master dispatch (post-SOW-20): operator ruled explain-04/explain-13's mator variant should be `studying` (real registered variant, replacing `realising`). Task: apply the edit, content-lint clean, full real re-render (9x16/social/profrod per RULING-338), regenerate midpoints, verify the two changed frames plus spot-check previously-fixed frames, commit by explicit pathspec, push stream/rasa-episode, file closing SOW with real push output pasted in"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 0665067
last_head_work_repo: ff0c6094
issue_first: true
done_when: "a second, real, pre-existing, ownership-unclear gate failure (dt lint-ci / ESLint, 14 @typescript-eslint/no-unsafe-* errors in packages/covers/src/protocolCarousel/assembleCarouselPdf.ts, a file this stream never touched) is resolved by whoever owns packages/covers -- either fixed for real, or Master rules it out of scope / grants a documented, citable bypass for this specific push -- after which `git push origin stream/rasa-episode` succeeds and this episode is genuinely merge-ready"
restaufwand: 1
abweichung: DISCOVERED-WORK
ledger:
  - claim: operators-studying-ruling-applied-exactly-as-specified-both-locations
    state: SHIPPED
    commit: "ducktyper@ff0c6094"
    check: "git diff on content/episodes/004-skill-tool-boundaries.md shows exactly two changed lines: line 255 (explain-04) and line 441 (explain-13), both `variant: realising` -> `variant: studying`, nothing else touched. Verified `register: realising` at explain-04 (line 249, the audio/delivery field, a separate concern from Z030's visual-variant flag) left untouched by direct read. Verified explain-13's own audio block has `register: reveal` (profrod is the speaker there, not mator), so there was no `register: realising` to accidentally touch at that second location either. grep for `variant: realising` across the file post-edit: zero remaining hits"
    gate: "git diff (exact 2-line diff, both directions verified: added line is `studying`, removed line is `realising`); direct read confirming register: fields untouched"
  - claim: content-lint-zero-errors-both-pre-render-and-post-render
    state: SHIPPED
    commit: "ducktyper@ff0c6094"
    check: "npx dt content-lint --path=content/episodes/004-skill-tool-boundaries.md run twice: once immediately after the edit (before compile/render), once again after the full render cycle completed. Both runs: 'valid (1 tip)', the one tip being the routine next-compile suggestion, zero Z030 or any other errors either time"
    gate: "dt content-lint direct output, run twice at different points in the pipeline, not assumed to still hold from the first run"
  - claim: full-real-re-render-completed-9x16-social-profrod-brand-per-ruling-338
    state: SHIPPED
    commit: "ducktyper@ff0c6094 content + regenerated .episode-cache/ and packages/assets/public/episodes/ IR"
    check: "Ran the three real pipeline stages individually, not the fast path: `dt episode-compile --episode=004-skill-tool-boundaries` (compiled successfully, no diagnostics), `dt episode-materialize --episode=004-skill-tool-boundaries` (23/23 voice events cache-hit -- expected, since dialogue text is unchanged, only the visual variant changed), `dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod` (real render, --crf 18, confirmed via direct `ps` inspection of the actual running remotion render process mid-render, not just trusted from a log line). Never used episode-render-fast. ffprobe on the fresh output: h264 1080x1920 + aac, 158.378667s, 67,313,377 bytes -- genuinely valid, non-corrupt, and a real fresh render (byte count differs from SOW-20's prior 67,310,817-byte render, consistent with genuinely re-encoding two changed frames rather than reusing a stale artifact)"
    gate: "direct ps inspection of the live remotion render process (not just log-reading); ffprobe stream decode on the resulting mp4 after completion"
  - claim: two-changed-frames-verified-studying-pose-renders-correctly-not-blank-not-fallback
    state: SHIPPED
    commit: "ducktyper@ff0c6094 render + regenerated midpoints"
    check: "Ran `dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16` fresh against the new render (24/24 stills regenerated, confirmed via directory listing, all dated after the render completed). Directly viewed frame 10 (explain-04) and frame 20 (explain-13): both show Mator in a real, distinct seated-at-desk writing/studying pose (pencil, open notebook) -- visibly different from his other registered poses (default, confused, etc. seen elsewhere in the same episode), correctly positioned (center/md at explain-04, right/sm at explain-13 alongside profrod/default/left/sm), not blank, not a placeholder, not silently falling back to a different variant. Bubble text on both frames matches source as a correct tail-reveal suffix of the authored line"
    gate: "direct visual inspection of both regenerated stills against source text and against mator's other in-episode poses (to confirm 'studying' is a genuinely distinct, correctly-selected asset, not an accidental fallback to some default)"
  - claim: whisper-bubble-fix-and-other-previously-verified-frames-hold-in-this-fresh-render
    state: SHIPPED
    commit: "ducktyper@ff0c6094 render (fresh artifact, not assumed carried-over from SOW-20)"
    check: "Spot-checked frame 12 (aside-quackster-01, the whisper-bubble moment SOW-19/20 fixed): still shows complete correct text 'Speaking of boundaries you didn't draw. Tell him about the bank.' in the dashed whisper-bubble style. Spot-checked frame 7 (explain-01, one of SOW-17's original two defects): title card 'Local Tools, Global Tools' renders cleanly, no defect. Spot-checked frame 22 (realise-02, SOW-17's other original defect): clean, no truncation. Spot-checked frame 24 (cta-02, the URL fix): 'profrod.ai/classroom/skill-tool-boundaries' fully landed, non-overflowing, matches SOW-19/20's confirmed fix. Did not redo the full 24-of-24 checklist from scratch (task explicitly said this wasn't required since the other 22 moments are unchanged from the already-verified SOW-20 render) but did not assume a fresh render carries over old verification blindly either -- checked 4 specific previously-significant frames directly against this new artifact"
    gate: "direct visual inspection of 4 specific previously-verified/previously-defective frames against the fresh render, not assumed from SOW-20's prior verification of a different render artifact"
  - claim: freeze-committed-locally-by-explicit-pathspec-working-tree-confirmed-clean
    state: SHIPPED
    commit: "ducktyper@ff0c6094"
    check: "git status --short before staging showed exactly 5 modified files (content/episodes/004-skill-tool-boundaries.md, .episode-cache/004-skill-tool-boundaries.ir.json, .episode-cache/skill-tool-boundaries.audio-report.json, packages/assets/public/episodes/004-skill-tool-boundaries.{actions,ir}.json), zero untracked files. Staged all 5 by explicit pathspec (never git add -A). Pre-commit hook (prettier + dt content-lint on both md-kind and ir-kind lanes) ran and passed. Final commit contains only 4 files, not 5 -- investigated rather than hand-waved: `packages/assets/public/episodes/004-skill-tool-boundaries.actions.json` diffed byte-identical against the prior commit (cd699b2c) both before and after staging, confirming the visual-only variant swap genuinely did not change the actions IR (only pose/timing-adjacent IR and audio-report metadata changed) -- not a data-loss event, same pattern SOW-20 documented for a different file in this same chain. git status --short and git diff --stat both empty after commit -- working tree genuinely matches HEAD"
    gate: "git status --short (before and after staging/commit); git diff --stat (empty post-commit); explicit per-file byte diff against the immediately-prior commit on the one file whose count didn't match expectation"
  - claim: push-blocked-by-a-second-real-pre-existing-gate-defect-unrelated-to-this-revs-work
    state: BLOCKED
    commit: "ducktyper@ff0c6094 (committed locally, NOT pushed to origin -- push attempt failed at a later, different gate stage than SOW-20's Z030 blocker, left blocked rather than bypassed)"
    check: "git push origin stream/rasa-episode ran the full husky pre-push chain in order: content-lint-changed (4 paths, all valid -- Z030 is now genuinely clean, confirmed by its own passing output in the push transcript itself, not just my own separate content-lint run), hygiene-check (OK), sfx-enum-check (OK, 34 curated ids match), then lint-ci -- which failed. `npm run lint:ci` cascades to every workspace's own `eslint . --max-warnings=0`; `@sa/covers` failed with 14 `@typescript-eslint/no-unsafe-*` errors (assignment/call/member-access) in `packages/covers/src/protocolCarousel/assembleCarouselPdf.ts` lines 59-76, all five pdf-lib calls (PDFDocument.create, .embedPng, .addPage, .drawImage, .save) resolving to an error-typed / unresolvable-type value -- looks like a missing or broken pdf-lib type declaration, not a real logic bug, but I did not read far enough into pdf-lib's own types to independently confirm the root cause, and fixing another package's type-resolution issue is out of this stream's scope regardless. `git blame` confirms every flagged line was authored at ducktyper@0e327e06 ('feat(comic-slides): carousel cover (S0), outro slide, and PDF export -- RULING-341 SS4 + Master's mid-dispatch scope', 2026-08-21 12:04:05), a commit this rev never touched (confirmed: this file does not appear in `git show --stat ff0c6094`) and that is itself already an ancestor of origin/main (confirmed via `git merge-base --is-ancestor 0e327e06 origin/main`). Checked whether anything relevant changed between 0e327e06 and current origin/main that could explain a newly-introduced failure: `git log --oneline 0e327e06..origin/main -- '**/eslint*' '**/tsconfig*' 'packages/covers/**' 'package.json' 'package-lock.json'` returned zero commits -- nothing touched eslint config, tsconfig, the covers package itself, or dependencies (no pdf-lib version change) in the 10 commits between that introducing commit and today's origin/main tip. Reproduced the failure directly and independently of the git hook: `cd packages/covers && ESLINT_STRICT=1 npx eslint . --max-warnings=0` (matching the gate's own invocation) fails identically, including with `--no-cache` to rule out stale-cache as the cause. A real, filed prior SOW for the introducing commit itself (comic-slides-bubbles SOW-35) claims 'lint:ci across every workspace' was green at push time on this exact commit (0e327e06) -- I cannot reconcile that claim against what I observe today on the same commit with nothing relevant changed since, and I am not asserting which of the two observations is wrong; naming the discrepancy rather than silently picking a side. Did NOT bypass: no --no-verify, no citation reached for -- there is no ruling on file authorizing a bypass for this specific case, and per this same stream's own standing discipline (RULING-292's lesson, already invoked once this chain at SOW-20), I am not citing one without reading it first"
    gate: "husky pre-push hook -> content-lint-changed (passed, confirms Z030 fix is real) -> hygiene-check (passed) -> sfx-enum-check (passed) -> lint-ci (failed here); git blame on the flagged lines; git merge-base --is-ancestor confirming the introducing commit is a real origin/main ancestor; git log path-filtered over the commit range since, to check for an intervening cause; direct reproduction of the eslint failure independent of the git hook, including with --no-cache; cross-check against the introducing commit's own filed SOW claim of a green lint:ci at push time"
---

# SOW -- rasa-episode Rev U -- operator's `studying` ruling shipped and independently verified; push newly blocked by a second, unrelated, real gate defect in `packages/covers`

## What this rev did, in order

1. Read SOW-20 in full (own last filing, status BLOCKED, restaufwand 1) and the dispatch
   naming the operator's ruling: `explain-04`/`explain-13`'s mator `variant: realising`
   becomes `variant: studying`, decided and not open for re-litigation.
2. Located the stream, checked the inbox -- nothing new binding beyond what the dispatch
   already named.
3. Confirmed the worktree state matched SOW-20's resume pointer exactly: clean, local
   freeze commit `cd699b2c` present, not yet pushed.
4. Applied the operator's ruling: edited both flagged lines
   (`content/episodes/004-skill-tool-boundaries.md:255` and `:441`) from
   `variant: realising` to `variant: studying`. Verified the diff touched exactly those
   two lines and nothing else -- in particular, confirmed `register: realising` (a
   separate, unflagged field) was left untouched at explain-04, and that explain-13 never
   had that field to begin with (its speaker there is profrod, not mator).
5. Ran `dt content-lint` -- 0 errors, Z030 clean.
6. Ran the full real pipeline: `dt episode-compile`, `dt episode-materialize` (cache-hit,
   dialogue unchanged), `dt episode-render --ratio=9x16 --quality=social --brand=profrod`
   (confirmed via direct process inspection this was the real render, `--crf 18`, not
   `-fast`), `dt episode-midpoints --ratio=9x16`.
7. Directly verified the two changed frames (explain-04 = frame 10, explain-13 =
   frame 20) show a genuinely distinct, correctly-posed, correctly-positioned `studying`
   Mator -- not blank, not a fallback.
8. Spot-checked four previously-significant frames in this fresh render: the whisper
   bubble (frame 12), SOW-17's original two defects (frames 7 and 22), and the CTA URL
   fix (frame 24) -- all hold correctly.
9. Ran `dt content-lint` a second time post-render to confirm the clean state still held.
10. Committed the five changed files by explicit pathspec (`ducktyper@ff0c6094`),
    verified the working tree was genuinely clean afterward, and investigated (rather
    than hand-waved) the one file whose final commit count didn't match the staged count.
11. Attempted `git push origin stream/rasa-episode` -- this rev's own Z030 fix passed
    cleanly inside the push transcript itself, confirming the fix is real and not just an
    artifact of my own separate `content-lint` runs. The push then failed at a **later**
    stage in the same hook chain: `dt lint-ci`, on a file this rev never touched.
12. Investigated the new blocker to the same standard as SOW-20's Z030 finding before
    reporting it: confirmed it's reproducible, pre-existing, unrelated to nothing this
    rev's own commits changed, and traced it to its introducing commit and that commit's
    own (apparently contradictory) prior SOW claim.

## Result: the operator's `studying` ruling is genuinely, independently shipped and verified

Both `explain-04` and `explain-13` now correctly specify `variant: studying` for mator.
`content-lint` confirms 0 errors both immediately after the edit and again after the full
render cycle. The fresh render (`67,313,377` bytes, `158.378667s`, h264 1080x1920 + aac,
`ffprobe`-confirmed non-corrupt) shows Mator in a real, distinct seated-writing pose at
both changed beats -- visibly different from his other registered poses seen elsewhere in
the same episode, correctly sized and positioned per each moment's own frontmatter
(`center/md` at explain-04, `right/sm` at explain-13). This is not a silent fallback to a
default asset; it is the genuinely selected `studying` variant rendering correctly.

The whisper-bubble fix (frame 12) and the other three previously-significant frames
spot-checked (explain-01, realise-02, cta-02) all hold correctly in this fresh render --
a fresh artifact, not assumed to inherit SOW-20's verification of a byte-different render.

## A second, different, real pre-push gate defect -- newly discovered, not this rev's own work

`git push origin stream/rasa-episode` ran the full husky chain in order. The first three
stages passed clean, in this order: `content-lint-changed` (confirms Z030 is genuinely
fixed, inside the actual push transcript, not just my own separate check), `hygiene-check`,
`sfx-enum-check`. It then failed at `lint-ci`:

```
packages/covers/src/protocolCarousel/assembleCarouselPdf.ts
  59:9   error  Unsafe assignment of an error typed value        @typescript-eslint/no-unsafe-assignment
  59:21  error  Unsafe call of a type that could not be resolved  @typescript-eslint/no-unsafe-call
  59:33  error  Unsafe member access .create on a type ...        @typescript-eslint/no-unsafe-member-access
  ... (14 errors total, same shape, across lines 59, 63, 64, 68, 76 --
       every pdf-lib call: PDFDocument.create, .embedPng, .addPage, .drawImage, .save)
✖ 14 problems (14 errors, 0 warnings)
npm error Lifecycle script `lint:ci` failed ... workspace @sa/covers@0.0.0
```

`git blame` traces every flagged line to `ducktyper@0e327e06`
("feat(comic-slides): carousel cover (S0), outro slide, and PDF export -- RULING-341 §4 +
Master's mid-dispatch scope", 2026-08-21 12:04:05) -- a commit this rev never touched
(the file does not appear anywhere in `git show --stat ff0c6094`) and one that is already
an ancestor of `origin/main`'s current tip (`git merge-base --is-ancestor 0e327e06
origin/main` confirms true). This is not something this rev's own work introduced or
broke.

I checked whether anything relevant changed between `0e327e06` and current `origin/main`
that could explain a lint failure appearing after the fact: `git log --oneline
0e327e06..origin/main` over `**/eslint*`, `**/tsconfig*`, `packages/covers/**`,
`package.json`, and `package-lock.json` returns **zero commits**. Nothing touched eslint
config, tsconfig, the `covers` package itself, or dependencies (no `pdf-lib` version
bump) across the 10 commits between the introducing commit and today's tip.

I reproduced the failure directly and independently of the git hook -- `cd packages/covers
&& ESLINT_STRICT=1 npx eslint . --max-warnings=0` (the gate's own exact invocation) fails
identically, including with `--no-cache` to rule out a stale eslint cache as the cause.

**A discrepancy I am naming plainly, not resolving myself:** the introducing commit's own
prior filing (`comic-slides-bubbles` SOW-35) claims `lint:ci across every workspace` was
green at push time on this exact commit (`0e327e06`), independently re-confirmed a second
time by "the repo's own pre-push git hook during `git push -u origin
stream/comic-slides-carousel-cover` ... all green, branch pushed successfully to origin."
I cannot reconcile that claim against what I observe today, on that same commit, with
nothing relevant changed since. I am not asserting SOW-35's claim was false, and I am not
asserting my own reproduction is somehow wrong -- both are independently checked as far as
this stream's own scope reasonably extends. Something does not add up between the two, and
whoever owns `packages/covers` or has visibility into what else might differ (a global
eslint plugin version outside this diff's own path filters, a node_modules state
divergence, something else this stream cannot see from here) is better positioned to
resolve it than I am.

## What this stream did NOT do

Did not bypass the pre-push gate a second time. Did not attempt to fix
`assembleCarouselPdf.ts` myself -- it is a real type-resolution issue in a package this
stream has no ownership context for, and guessing at a pdf-lib type fix under gate
pressure is exactly the kind of unilateral technical call this chain's whole discipline
has been to avoid. Did not silently drop the SOW-35 discrepancy or silently assert one
side of it was wrong. Did not re-attempt the push after finding this.

## Discipline ledger (Rev U)

- Applied the operator's decided ruling exactly as specified, touching only the two named
  lines, and directly verified the untouched `register:` fields stayed untouched rather
  than assuming a targeted edit couldn't have side effects.
- Verified content-lint clean twice, at two different pipeline points, rather than
  trusting one early check to still hold after a render.
- Confirmed the render was real (not `-fast`) via direct OS process inspection, not just
  by reading a log line that claims it.
- Verified the two changed frames show a genuinely distinct pose (compared against
  Mator's other in-episode variants), not merely "not blank" -- ruling out a silent
  fallback-to-default, the exact risk Z030 exists to catch.
- Treated this as a fresh render artifact requiring its own spot-check, not an automatic
  inheritance of SOW-20's verification of a byte-different prior render.
- Investigated the one committed-file-count discrepancy rather than hand-waving it.
- Found a second real gate blocker, traced it to its exact introducing commit and
  confirmed that commit is a genuine origin/main ancestor, ruled out an intervening
  config/dependency change as the cause, reproduced the failure independently of the git
  hook with cache disabled, and surfaced a genuine discrepancy against that commit's own
  prior SOW claim without picking a side on it.
- Did not bypass a second gate under the same pressure that made the first one worth
  escalating rather than working around.

## What is NOT done -- restaufwand: 1

1. `packages/covers/src/protocolCarousel/assembleCarouselPdf.ts` has 14 real,
   reproducible `@typescript-eslint/no-unsafe-*` ESLint errors (all five pdf-lib calls
   resolving to an error-typed / unresolvable value), blocking `dt lint-ci` and therefore
   the pre-push gate, for a file and package this stream does not own and has no
   standing to fix unilaterally. This needs either (a) whoever owns `packages/covers`
   fixing the real type-resolution issue (most likely a missing or misconfigured
   `pdf-lib` type declaration, though I have not independently confirmed the root cause
   at that depth), or (b) Master ruling this out of scope for `stream/rasa-episode`'s own
   push and granting a specific, documented, citable bypass for this push only. Once
   resolved, the remaining act is small: `git push origin stream/rasa-episode` (the
   commit `ff0c6094` is already made, already clean, already contains the operator's
   `studying` ruling fully shipped and verified).

## Resume pointer

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # currently: clean, ff0c6094 already made locally,
                      # NOT yet pushed to origin -- blocked by lint-ci on an
                      # unrelated pre-existing packages/covers defect
# once packages/covers/src/protocolCarousel/assembleCarouselPdf.ts's ESLint errors
# are fixed (or this push is ruled out of scope / granted a specific bypass):
cd packages/covers && ESLINT_STRICT=1 npx eslint . --max-warnings=0   # confirm 0 errors
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git push origin stream/rasa-episode
```

## Channel audit

All decisions this rev are filed in this SOW. No side-channel decisions. Citing
RULING-338 (real-render-only discipline, followed for this rev's render) and naming (not
citing as binding, since none applies to this specific new blocker) RULING-292's own
lesson as the reason a bypass was not reached for on the second gate either. Naming, not
resolving, the discrepancy against `comic-slides-bubbles` SOW-35's own green-lint-ci claim
on the introducing commit -- a question for whoever has visibility this stream lacks, not
a call this stream is positioned to make.
