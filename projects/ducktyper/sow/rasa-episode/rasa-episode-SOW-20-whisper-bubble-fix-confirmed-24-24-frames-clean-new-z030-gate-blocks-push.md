---
sow: rasa-episode
project: ducktyper
rev: t
n: 20
schema_rev: 17
incarnation: 9aa1b417
created: 2026-08-21
updated: 2026-08-21
supersedes: s
requested_by: "Master session handover (post-SOW-19): whisper-bubble fix merged to ducktyper@main at f2a96b1b, re-dispatched to rebase, re-render episode 004 fully, redo the full 24-frame check, and file a closing SOW. That dispatch crashed/never completed a report; this rev resumes from its partial artifacts, independently re-verifying rather than trusting them"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 41e4849cd466255c23e0f47c255ecd68e2df08b5
last_head_work_repo: cd699b2c
issue_first: true
done_when: "the pre-push gate's two Z030 findings (explain-04, explain-13: mator variant 'realising' not in mator's real registry) are resolved by whoever owns character-variant authoring for this episode -- either a real registered variant is substituted (content author's call, since it changes what ships on screen) or Master rules the two moments out of scope / defers them -- after which stream/rasa-episode pushes clean and this episode is genuinely merge-ready"
restaufwand: 1
abweichung: DISCOVERED-WORK
ledger:
  - claim: worktree-independently-confirmed-cleanly-rebased-onto-current-origin-main
    state: SHIPPED
    commit: "ducktyper@6fefca46 (pre-existing rev-s commit, independently re-verified this rev, not re-done)"
    check: "git merge-base --is-ancestor f2a96b1b HEAD -> true (the whisper-bubble fix is a real ancestor). git merge-base --is-ancestor origin/main HEAD -> true (HEAD is a clean fast-forward descendant of origin/main's actual current tip, 6a84648d, not just some ancestor of it). Did not trust the crashed prior dispatch's worktree state from file mtimes alone -- verified the git ancestry graph directly before relying on anything in it, per this stream's own standing discipline and the task's explicit instruction"
    gate: "git merge-base --is-ancestor (run twice, both directions of the claim)"
  - claim: existing-render-independently-confirmed-genuine-non-corrupt-and-current-not-reused-blindly
    state: SHIPPED
    commit: "ducktyper@6fefca46 render output (not re-rendered this rev -- confirmed valid and current instead of redoing work)"
    check: "ffprobe on the actual shipped 004-skill-tool-boundaries_9x16_social.mp4: h264 1080x1920 + aac, 158.378667s, 67,310,817 bytes -- genuinely valid, non-corrupt, matches the byte count named in the dispatch. All 24 midpoints/*.png present (counted, not assumed), file mtimes 13:37-13:42, after both the MP4/cover (13:36) and this worktree's last local commit (13:23) and well after the whisper fix commit -- consistent with being the crashed dispatch's real render output, not stale. Did not trust this from mtime alone per the task's explicit warning: cross-checked against the git ancestry confirmation above and then verified the actual pixel content of all 24 frames (next claim) before relying on it"
    gate: "ffprobe stream decode; file count; independent visual content check (below) as the real corroboration, not metadata alone"
  - claim: full-24-of-24-frame-recheck-whisper-bubble-genuinely-fixed-verified-two-independent-ways
    state: SHIPPED
    commit: "ducktyper@6fefca46 render (verified, not regenerated)"
    check: "Built the checklist fresh from source (grep '^- id:' + all text: fields in content/episodes/004-skill-tool-boundaries.md, 24 moments in order), not from memory or SOW-19's own prior list. Read all 24 midpoints stills directly against it. aside-quackster-01 (frame 12, the whisper bubble): now shows real, complete, correct text 'Speaking of boundaries you didn't draw. Tell him about the bank.' -- matches source exactly. Verified a SECOND independent way per the task's explicit instruction: extracted a raw frame via ffmpeg directly from the shipped MP4 at the exact hold timestamp (69.380s) -- identical correct text, confirming the fix is real in the actual video artifact, not a midpoints-tool-only result. explain-01 and realise-02 (SOW-17's original two defects): still confirmed fixed, no regression. cta-02 URL: still landed, still non-overflowing. All 22 remaining frames read as either exact matches or genuine hold-frame tail-reveal suffixes of the authored line (checked each one is a real SUFFIX, not a truncation, the same discipline as SOW-19) -- zero truncation, zero duplication, zero empty-bubble defects found anywhere in the 24"
    gate: "none -- direct visual inspection of all 24 stills against source-grepped text, plus one independent raw-ffmpeg-extraction cross-check on the specific previously-broken frame; the check itself is the verification, matching the rigor the task explicitly asked for"
  - claim: sow-19s-own-frame-20-chip-overlap-finding-does-not-reproduce-and-was-likely-a-misattribution
    state: FINDING
    commit: "ducktyper@6fefca46 render (both this render and the pre-fix '-old' comparison render)"
    check: "SOW-19 reported frame 20 (explain-13) showing the 'PROF ROD'S LAB' location chip touching Rod's head. Direct re-inspection of frame 20 in THIS render shows: Rod (left) + Mator (right), the 'LATER THAT AFTERNOON' time chip cleanly positioned below Rod, no overlap, no 'PROF ROD'S LAB' text anywhere in this frame -- which is CORRECT per source: locationCaption 'Prof Rod's Lab' is set at explain-01 (line 206) and persists only through explain-06 (frames 7-13); explain-07 (frame 14) switches it to 'Later that afternoon', which is what frame 20 legitimately shows. Checked the OLD (pre-whisper-fix) render's own frame 20 too, for a clean before/after -- it ALSO shows 'LATER THAT AFTERNOON', not 'PROF ROD'S LAB', with no overlap. Then checked every frame in the 'PROF ROD'S LAB' range (7 through 13, the only frames where that chip legitimately appears) in the current render -- chip sits bottom-left, clean, non-overlapping, in all of them. Conclusion offered as inference, not certainty: SOW-19's own frame-20 finding does not reproduce anywhere this stream can find in either render, and most plausibly named the wrong frame index/caption at the time rather than describing a defect that has since regressed or been silently fixed as a side effect. Not re-asserting it as a live defect without being able to reproduce it myself"
    gate: "direct visual inspection of frame 20 in both renders, plus every frame in the chip's actual legitimate caption range, plus source locationCaption grep to establish where the chip should and shouldn't appear"
  - claim: regenerated-cache-ir-artifacts-committed-freeze-attempted
    state: SHIPPED
    commit: "ducktyper@cd699b2c"
    check: "Staged and committed the six .episode-cache/ and packages/assets/public/episodes/ files by explicit pathspec (never git add -A), matching the pattern of prior commits in this same chain (these files are tracked, not gitignored, with real prior commits touching them). Pre-commit hook ran (prettier + dt content-lint --kind=ir --no-tips) and passed. Working tree confirmed fully clean after commit (git status --short empty, git diff --stat empty). One of the six originally-staged files (actions.json) ended up byte-identical to the pre-existing committed version and produced no diff in the final commit -- verified this directly (git diff HEAD~1 HEAD and git diff HEAD~1 both empty for that file) rather than treating the discrepancy as unexplained; not a data-loss event, the file's content was simply already current"
    gate: "git status --short; git diff --stat; explicit per-file diff verification on the one file whose earlier stat didn't match the final commit"
  - claim: pre-push-gate-newly-added-today-blocks-on-a-real-pre-existing-non-whisper-defect
    state: BLOCKED
    commit: "ducktyper@cd699b2c (committed locally, NOT pushed to origin -- push attempt failed, left blocked rather than bypassed)"
    check: "git push origin stream/rasa-episode failed: husky pre-push ran dt content-lint (content-lint-changed) and found 2 real Z030 (unknown-character-variant) errors in content/episodes/004-skill-tool-boundaries.md: explain-04 (line 255) and explain-13 (line 441) both give character 'mator' variant: realising, which is not in mator's real registry (content/definitions/characters/mator/variant-tags.yaml lists exactly 8 real variants: default, celebrating, confused, greeting, lightning, strategy, studying, trophy -- 'realising' is none of them). git blame confirms both lines were authored at f6cb84e9, this episode's ORIGINAL freeze commit (2026-08-21 03:07:51) -- long before this stream's own investigation began, and NOT touched by the whisper-bubble fix or any commit in this rev. The Z030 checker itself (packages/content-lint/src/checkers/variantRegistry.ts) was added at ducktyper@aea7b14c, dated 2026-08-21 11:53:11 -- i.e. TODAY, after this episode's freeze and after SOW-19's own render cycle, tied to a real Sparring ruling (SPARRING-URGENT-OFF-CATALOG-IMAGE-2026-08-21 demand 3 / SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20 s2.1). This is a genuinely NEW gate catching a genuinely PRE-EXISTING defect, not something this rev's own work introduced or broke. Visually, both frames (10 and 20 in the midpoints check above) show Mator correctly posed, not blank -- the render appears to silently fall back to a working image rather than actually breaking visibly today, but the checker's own stated rationale is exactly that kind of silent fallback is the risk it exists to catch before it does break. Did NOT run --no-verify or otherwise bypass this gate -- no citation was read that would authorize it, and RULING-292's own lesson (verify a bypass citation before invoking it) argues directly against reaching for one without doing that reading first, which this rev did not have grounds to do since there is no such citation on file for this specific case"
    gate: "husky pre-push hook -> dt content-lint (content-lint-changed lane) -> Z030 checker; git blame on the two flagged lines; git log date on the checker's own introducing commit; direct read of mator's real variant-tags.yaml registry"
---

# SOW -- rasa-episode Rev T -- whisper-bubble fix independently confirmed real, 24/24 frames clean, freeze committed locally, but a brand-new pre-push gate blocks on a separate pre-existing defect

## What this rev did, in order

1. Read SOW-19 in full (own last filing, status BLOCKED, restaufwand 2). Located the
   stream and checked the inbox per standing protocol -- nothing binding beyond what was
   already known landed since.
2. Found real work already present from the crashed prior dispatch (worktree at a local
   commit, a render at a plausible-post-fix mtime) and treated it exactly as instructed:
   neither blindly reused nor blindly redone. Independently verified the git ancestry
   (`f2a96b1b` and current `origin/main` tip both confirmed real ancestors of HEAD via
   `git merge-base --is-ancestor`, not trusted from a commit message or file timestamp)
   before relying on anything.
3. Independently verified the existing render is genuinely valid and current: `ffprobe`
   confirms a real, non-corrupt h264/aac MP4 (158.4s, 67,310,817 bytes), all 24 midpoints
   present and dated after both the fix commit and this worktree's last local commit.
4. Ran the full 24-of-24 frame check the same way as SOW-19 -- checklist grepped fresh
   from source, not memory, not a sample -- with the whisper-bubble frame (frame 12,
   `aside-quackster-01`) checked with special direct attention per the task's instruction:
   verified both via the midpoints still AND a raw `ffmpeg` extraction from the actual
   shipped MP4 at the same hold timestamp (69.380s).
5. While re-checking the previously-reported chip-occupancy finding (SOW-19's frame 20 /
   `explain-13`), found it does not reproduce -- traced this to source
   (`locationCaption` scoping) and reported the discrepancy honestly rather than either
   re-asserting a defect I couldn't find or silently dropping it without explanation.
6. Committed the six regenerated `.episode-cache/` and `packages/assets/public/episodes/`
   files by explicit pathspec (never `git add -A`) -- `ducktyper@cd699b2c`.
7. Attempted to push the stream branch (standing durability discipline, RULING-007) --
   blocked by a real, pre-push-gate-enforced defect unrelated to this rev's own work.
   Stopped there rather than bypassing it.

## Result: the whisper-bubble defect is genuinely, independently confirmed fixed

`aside-quackster-01`'s bubble now renders real, correct, complete text --
**"Speaking of boundaries you didn't draw. Tell him about the bank."** -- exactly
matching the source. Confirmed two independent ways, exactly as the task required:

1. The `dt episode-midpoints` still for that moment shows the text clearly, at full
   resolution, inside the correctly-shaped whisper-style dashed bubble.
2. A raw frame extracted via `ffmpeg -ss 69.380 -i <the actual shipped MP4>` shows the
   identical text -- so this is a real fix in the actual video artifact that would ship,
   not a tool-specific rendering quirk.

`explain-01` and `realise-02` (SOW-17's original two defects) remain fixed, no
regression. `cta-02`'s URL fix remains landed and non-overflowing. All 24 frames --
built from a fresh source-grepped checklist, not memory or a sample -- read correctly:
exact matches or genuine hold-frame tail-reveal suffixes, verified as real suffixes of
the authored line rather than assumed.

## A correction to my own prior chain: the frame-20 chip-overlap finding does not reproduce

SOW-19 (this same stream, my own immediately prior rev) reported frame 20
(`explain-13`) showing the "PROF ROD'S LAB" location chip touching Rod's head. I could
not reproduce this. Direct re-inspection of frame 20 in the current render shows Rod and
Mator with the **"LATER THAT AFTERNOON"** time chip, cleanly positioned, no overlap, and
no "PROF ROD'S LAB" text anywhere in that frame at all.

Tracing this against source: `locationCaption: "Prof Rod's Lab"` is set at
`explain-01` (line 206) and persists only through `explain-06` (the caption changes to
"Later that afternoon" at `explain-07`, line 315). `explain-13` is frame 20 and falls
well inside the "Later that afternoon" span -- it was never going to show "Prof Rod's
Lab" by the episode's own authored design. I checked the **old, pre-whisper-fix**
render's own frame 20 too, for a clean before/after: it also shows "Later that
afternoon," not "Prof Rod's Lab." I then checked every frame where "Prof Rod's Lab"
*does* legitimately appear (frames 7 through 13) in the current render -- the chip sits
bottom-left, clean, non-overlapping, in every one of them.

Offered as inference, not certainty, the same discipline as always: this most plausibly
means SOW-19's own finding named the wrong frame index or caption at the time, rather
than describing a real defect that has since silently resolved or regressed. I am not
re-asserting a defect I cannot reproduce, and I am not silently dropping a discrepancy in
my own prior chain's claim without naming it.

## Freeze attempted: committed locally, blocked at push by a new, unrelated gate

Committed the regenerated cache/IR artifacts (`ducktyper@cd699b2c`) -- the working tree
is fully clean, nothing stray. Attempted the standing durability push
(`git push origin stream/rasa-episode`, RULING-007) and it failed at the pre-push hook,
**not** because of anything wrong with the whisper-bubble fix or this rev's own work:

```
✗ content/episodes/004-skill-tool-boundaries.md: 2 errors
error Z030 unknown-character-variant: Moment "explain-04" gives character "mator"
  variant "realising", which is not in its asset registry. (line 255)
error Z030 unknown-character-variant: Moment "explain-13" gives character "mator"
  variant "realising", which is not in its asset registry. (line 441)
content-lint-changed failed (exit 1)
```

This is real, and it predates every rev in this investigation. `git blame` confirms both
lines were authored at `f6cb84e9`, this episode's **original** freeze commit
(2026-08-21 03:07:51) -- long before SOW-16 through SOW-19, let alone this rev. Mator's
real registered variants (`content/definitions/characters/mator/variant-tags.yaml`) are
exactly: `default`, `celebrating`, `confused`, `greeting`, `lightning`, `strategy`,
`studying`, `trophy`. `realising` is none of them, and never was.

What makes this a new blocker rather than a standing one this stream should have caught
earlier: the checker itself (`Z030`, `packages/content-lint/src/checkers/
variantRegistry.ts`) was added at `ducktyper@aea7b14c`, dated **2026-08-21 11:53:11** --
today, after this episode's freeze and after SOW-19's own render cycle, tied to a real
Sparring ruling on closed-catalog enforcement
(`SPARRING-URGENT-OFF-CATALOG-IMAGE-2026-08-21` demand 3). It landed on `origin/main`
in the window between SOW-19 and this rev's rebase. No gate this stream ran before today
could have caught it.

Visually, this is not currently a broken-looking frame: both `explain-04` (my frame 10)
and `explain-13` (my frame 20) show Mator correctly posed, not blank, in the render I
just checked. It appears to be silently falling back to a working image today rather
than actually rendering broken -- but the checker's own documented rationale is that this
exact kind of silent, unregistered fallback is precisely the failure class it exists to
catch before it breaks for real, and I have no way to independently confirm the fallback
is safe long-term without reading the render path's own resolution logic, which is out
of this stream's scope.

**I did not bypass this gate.** No `--no-verify`, no citation reached for. There is no
ruling on file that authorizes skipping `Z030` for this episode, and per RULING-292's own
lesson, I am not going to cite one without reading it first -- and none exists to read.
The commit is safe locally (`cd699b2c`); the branch is simply not yet pushed.

## What this stream did NOT do

Did not bypass the pre-push gate. Did not silently substitute a different Mator variant
on `explain-04`/`explain-13` myself -- that is a real, visible authorial choice (which
pose Mator holds in those two beats) that changes what ships on screen, not a neutral
technical fix, and this investigation's whole discipline has been to name tradeoffs
rather than quietly make them. Did not re-run the render or midpoints (the existing
artifacts were independently confirmed valid and current, so redoing them would have
been wasted, unverified-as-necessary work). Did not silently drop or silently re-assert
SOW-19's own frame-20 finding -- named the discrepancy plainly instead.

## Discipline ledger (Rev T)

- Did not trust the crashed prior dispatch's artifacts from file metadata alone --
  verified the git ancestry graph directly, then the actual render bytes via `ffprobe`,
  then the actual pixel content of all 24 frames, before relying on any of it.
- Verified the whisper-bubble fix two independent ways (the still AND a raw `ffmpeg`
  extraction from the real shipped MP4), matching the exact rigor the task named.
- Built the 24-frame checklist fresh from a source grep, not from SOW-19's own memory of
  its prior checklist, and re-derived the tail-reveal-vs-truncation distinction fresh
  rather than assuming SOW-19's prior classifications still held.
- Found my own prior rev's finding (frame-20 chip overlap) did not reproduce, and
  reported that plainly with the evidence and reasoning, rather than either silently
  re-asserting it or silently dropping it.
- Committed only by explicit pathspec, verified the working tree was genuinely clean
  afterward, and investigated (rather than hand-waved) the one file whose diff didn't
  match my own earlier expectation.
- Hit a real pre-push gate failure and stopped, named exactly what it was, confirmed it
  predates this rev's own work and is unrelated to the whisper-bubble fix, and did not
  reach for a bypass without a citation that would actually authorize one.

## Running tally across all twenty revs

37 `brief-derive` attempts (abandoned per SOW-15/16) + 3 full render cycles on the
hand-authored episode (SOW-16's original, SOW-17's killed-mid-flight retry, SOW-19's
post-renderer-fix render, independently re-verified rather than re-run this rev). The
whisper-bubble defect -- this investigation's last known real, viewer-facing defect -- is
now genuinely confirmed fixed. What remains before this episode is truly merge-ready is
a single, separate, freshly-discovered authoring defect that a brand-new gate caught
today, unrelated to any of this stream's own prior render work.

## What is NOT done -- restaufwand: 1

1. `explain-04` and `explain-13`'s `mator` character blocks both specify
   `variant: realising`, which is not a real registered variant
   (`content/definitions/characters/mator/variant-tags.yaml`'s real 8 are: default,
   celebrating, confused, greeting, lightning, strategy, studying, trophy). This needs
   either (a) whoever owns character-variant authoring for this episode picking a real
   replacement variant for those two specific beats (an authorial call about what Mator's
   pose should actually communicate there, not this stream's to make unilaterally), or
   (b) Master ruling the two moments out of scope / deferring the fix, after which
   `stream/rasa-episode` can push clean and this episode is genuinely merge-ready. Once
   resolved, the remaining act is small: `git push origin stream/rasa-episode` (the
   commit `cd699b2c` is already made and already clean).

## Resume pointer

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # currently: clean, freeze commit cd699b2c already made locally,
                      # NOT yet pushed to origin -- blocked by pre-push Z030 gate
# once explain-04 / explain-13's mator variant: realising is corrected (or the two
# moments are ruled out of scope) in content/episodes/004-skill-tool-boundaries.md:
npx dt content-lint --path=content/episodes/004-skill-tool-boundaries.md   # confirm 0 errors
# if the fix changes rendered content, re-render + re-check those two frames specifically
# then:
git push origin stream/rasa-episode
```

## Channel audit

All decisions across all twenty revs are filed in this SOW chain. No side-channel
decisions this rev. Citing RULING-342 (the whisper-bubble/episode-renderer ruling this
whole dispatch traces back to) to close that loop, and naming (not citing as binding,
since none applies here) RULING-292's own lesson as the reason I did not reach for a
`--no-verify` bypass on the new Z030 gate without a citation that would actually
authorize it.
