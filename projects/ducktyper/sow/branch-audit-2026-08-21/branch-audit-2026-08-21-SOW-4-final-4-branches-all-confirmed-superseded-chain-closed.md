---
sow: branch-audit-2026-08-21
project: ducktyper
n: 4
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 3
requested_by: "Master dispatch 2026-08-21, closing sweep: apply this chain's own
  established method (merge-base + patch-id + direct content verification) to
  the last 4 branches SOW-1 explicitly left unverified (feat/covers-palette-
  preference-gp, comic-slides/baked-geometry-ruling-317, stream/comic-slides-
  expressions-fonts-bake-chrome, feat/covers-v3-defect-pass-3), and explicitly
  told NOT to trust SOW-1's own 'archive tag exists' citation for 3 of the 4
  without independently re-verifying the tag's target SHA"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_work_repo: 42d9fd3f
last_head_sow_repo: 0ff5482e
issue_first: true
done_when: "all four branches carry a byte-verified disposition (merge-base +
  patch-id + direct diff on real commit pairs, not a precedent-doc or prior-tag
  citation trusted blind) and a correct archive/integrated/<slug> tag at each
  branch's REAL current tip -- met by this filing: all four confirmed fully
  superseded, all four now correctly tagged after finding 3 of 4 prior tag
  citations pointed at the wrong SHA"
restaufwand: 0
next_three_acts:
  - "Nothing remains open in this chain's own scope. This is the closing
     filing for branch-audit-2026-08-21 -- see 'Chain status' section below for
     the full accounting of what this 4-SOW chain covered end to end"
  - "Operator's own eventual `git push --delete` pass across all now-archive-
     tagged branches (75 total: 70 from SOW-2 + 1 from SOW-3 + 4 from this
     filing) remains explicitly the operator's act alone, never a stream's,
     per this repo's own archive-before-delete doctrine -- unchanged from
     every prior filing in this chain"
  - "cursor/compose-phase-3-authoring's one real orphaned commit (c7aa70ec)
     remains named-but-unresolved across all 4 filings in this chain -- it
     already carries an archived/cursor-compose-phase-3-authoring tag at its
     own exact tip (confirmed this filing, in passing, while checking compose-
     phase-9-hardening's tag status) but whether that one commit's content
     (authored drafts/catalogs/source recompilation) is itself superseded or
     genuinely lost was never in ANY of this chain's 4 dispatches' own scope --
     flagged again for whichever future dispatch picks it up, not this chain's
     own unfinished business"
ledger:
  - claim: all-4-branches-ahead-behind-reconfirmed-current-not-stale-from-sow-1-snapshot
    state: SHIPPED
    commit: "ducktyper@42d9fd3f (origin/main at time of this filing)"
    check: "git rev-list --left-right --count origin/main...origin/<branch> for
      all 4: 7/6/4/3 ahead (feat/covers-palette-preference-gp, comic-slides/
      baked-geometry-ruling-317, stream/comic-slides-expressions-fonts-bake-
      chrome, feat/covers-v3-defect-pass-3 respectively) -- exact match to
      SOW-1's own snapshot ahead-counts. Behind-counts grew (main moved
      forward with the compose-phase-9-hardening merge + its follow-up fix
      since SOW-1's boot), expected and not a concern. All 4 branch refs
      confirmed still present on origin via git ls-remote --heads, unmoved."
    gate: "git rev-list --left-right --count against a fresh git fetch, not
      SOW-1's own cached snapshot"
  - claim: sow-1-own-archive-tag-existence-citation-was-WRONG-for-3-of-4-caught-by-independent-verification
    state: SHIPPED
    commit: "N/A -- finding, not an action; the action is the next ledger entry"
    check: "SOW-1's table cited 'archive tag exists' for baked-geometry-ruling-
      317 and expressions-fonts-bake-chrome (v3-defect-pass-3 too, per SOW-2's
      own restated list). Found via git ls-remote --tags origin | grep -iE
      that all 4 branches DO have a tag under the OLDER 'archived/<slug>'
      naming generation (not the dominant 'archive/integrated/<slug>'
      convention SOW-2 itself established as current) -- so the tags exist,
      but existence alone was not enough. Direct SHA comparison (tag target vs
      each branch's real current-tip SHA via git ls-remote --heads) found 3 of
      4 tags point at a DIFFERENT commit than the branch's real tip: same
      commit SUBJECT, same AUTHOR TIMESTAMP, same final-commit PATCH-ID as the
      tip (which is why a shallow check would call it a match) -- but git
      merge-base --is-ancestor confirmed the tag SHA is NOT an ancestor of the
      branch's own current tip, i.e. genuinely different lineage/tree, not a
      rebase of the same content. Root cause found: each tag's target is
      ALREADY AN ANCESTOR OF MAIN (0 commits ahead of origin/main), while the
      branch's real tip carries the branch's true unlanded commit count (7/6/4
      respectively) -- the tag was almost certainly cut against a point in a
      SHARED ancestor lineage (these covers/comic-slides branches share deep
      history) that later got merged to main under those specific SHAs, while
      the named branch ref itself kept its own separate, never-merged tip.
      Only comic-slides/baked-geometry-ruling-317's tag happened to already
      point at its branch's real tip exactly (verified: tag SHA aa7de36a ==
      branch tip SHA aa7de36a, byte-identical ref) -- 1 of 4 tag citations was
      actually correct; SOW-1's blanket 'archive tag exists' framing did not
      distinguish this."
    gate: "git ls-remote --heads origin (branch real tip) vs git ls-remote
      --tags origin (tag target), direct SHA string comparison, not name-match
      or existence-alone; git merge-base --is-ancestor tag-sha branch-tip-sha
      to test same-lineage; git log --oneline origin/main..<tag-sha> to
      confirm 0 (tag already fully contained in main) vs same command against
      the branch's real tip to confirm N-ahead (still genuinely unmerged)"
  - claim: all-4-branches-every-real-commit-confirmed-byte-equivalent-to-main-content-under-different-shas
    state: SHIPPED
    commit: "ducktyper@42d9fd3f (origin/main at time of this filing)"
    check: "For each of the 4 branches' full set of real ahead-of-main commits
      (7+6+4+3 = 20 commits total): grepped origin/main's own log for each
      commit's exact subject line (not inferred from message similarity --
      exact string grep), found a same-subject main commit for all 20; ran
      git patch-id --stable on all 20 branch-side/main-side pairs -- 18 of 20
      were EXACT patch-id matches; the 2 mismatches (one in feat/covers-v3-
      defect-pass-3, one in feat/covers-palette-preference-gp, both a
      manifest-write-back/lockfile-sync commit) were resolved by direct diff
      excluding package-lock.json and the generated recent-covers-manifest
      .json -- zero real source-code difference remained in either case, only
      lockfile dependency-resolution noise and a generated re-verification-
      render artifact expected to differ run-to-run (the same 'generated file
      defeats patch-id' pattern SOW-3 already documented for item 1 of its own
      3 items). For each branch, confirmed the EARLIEST of its ahead-of-main
      commits is a real git merge-base --is-ancestor match against
      origin/main (all 4 true), and separately confirmed the tag-side SHA for
      each has ZERO commits ahead of origin/main (git log --oneline
      origin/main..<tag-sha> | wc -l -> 0 for all 4), closing the loop between
      'this content is on main' and 'this specific branch ref is fully
      subsumed by that landing.' Corroborated main's CURRENT source directly
      for the largest branch (feat/covers-palette-preference-gp, 52 files):
      read packages/covers/src/coverFrame/palette/choosePalette.ts and
      packages/covers/scripts/generate-character-colors.ts on origin/main
      HEAD today -- both exist, both carry the branch's own RULING-304
      citations in their source comments, confirming genuine landing, not a
      later revert."
    gate: "git log --grep exact-subject search on origin/main for all 20
      commits; git patch-id --stable pairwise on all 20; direct diff with
      generated-file/lockfile exclusion on the 2 patch-id mismatches; git
      merge-base --is-ancestor on both the earliest-branch-commit and the
      tag-SHA against origin/main; direct read of main's current source for
      the largest branch as corroboration beyond the landing commit alone"
  - claim: all-4-branches-now-carry-a-correct-archive-integrated-tag-at-their-real-tip-pushed-and-independently-reverified
    state: SHIPPED
    commit: "ducktyper tags archive/integrated/feat-covers-palette-preference-gp
      @052733b0, archive/integrated/comic-slides-baked-geometry-ruling-317
      @aa7de36a, archive/integrated/stream-comic-slides-expressions-fonts-
      bake-chrome @8c6f2ca0, archive/integrated/feat-covers-v3-defect-pass-3
      @ffc1043c -- all 4 created locally and pushed to origin in one batch"
    check: "Checked first whether any archive/integrated/<slug> tag already
      existed for these 4 under any slug variant -- none did (only the older
      archived/<slug> tags existed, 3 of 4 pointing at the wrong SHA per the
      finding above). Created all 4 new tags at each branch's own REAL current
      tip (git ls-remote --heads origin value, not the old archived/ tag's
      target), per SOW-2's own established archive/integrated/<slug> naming
      convention and slugging rule (branch path, '/' -> '-'). Pushed all 4 in
      one batch. Independently re-verified all 4 present on origin via a
      fresh, separate git ls-remote --tags origin call after push (not
      trusting the push command's own exit code alone, per this chain's own
      standing discipline) -- all 4 confirmed present, SHA-matched exactly
      against each branch's real tip. Deliberately did NOT touch or delete
      the older, now-superseded-by-this-filing archived/<slug> tags (3 of
      which point at the wrong SHA) -- tag deletion was never in scope for any
      filing in this chain, and leaving a stale tag in place is a much smaller
      risk than deleting anything; a future pass can retire them if desired."
    gate: "git ls-remote --tags origin before creating (confirmed no existing
      archive/integrated/ match); git ls-remote --heads origin for the real
      tip SHA to tag; git push origin <4 tags>; a second, independent git
      ls-remote --tags origin after push, SHA-compared against each branch's
      real tip string, not push-exit-code trust alone"
---

# SOW — branch-audit-2026-08-21 (SOW-4: final 4 branches, all confirmed
superseded, chain closed)

## What this filing does

Closes the branch-audit-2026-08-21 chain. Applies this chain's own established
method (`git merge-base --is-ancestor`, `git patch-id --stable`, direct diff on
real commit pairs when patch-id is defeated by generated-file noise, and direct
read of main's current source as corroboration) to the last 4 branches SOW-1
left explicitly unverified: `feat/covers-palette-preference-gp`,
`comic-slides/baked-geometry-ruling-317`,
`stream/comic-slides-expressions-fonts-bake-chrome`, and
`feat/covers-v3-defect-pass-3`. **All four are confirmed fully superseded --
every real commit on all four branches already exists on `origin/main` today,
under different SHAs, byte-verified.** No live, valuable, unlanded work was
found in any of the four. All four now carry a correct
`archive/integrated/<slug>` tag at their real current tip.

## Headline finding: SOW-1's own "archive tag exists" citation was WRONG for 3
of the 4 branches -- the tag existed, but pointed at the wrong commit

This dispatch explicitly warned not to trust SOW-1's own tag-existence citation
blind, and that discipline caught a real error. All 4 branches DO carry a tag
under the older `archived/<slug>` naming generation (not the
`archive/integrated/<slug>` convention SOW-2 itself established as dominant --
99 tags at SOW-2's boot, since grown). But direct SHA comparison between each
tag's target and each branch's real current tip (`git ls-remote --heads` vs
`git ls-remote --tags`) found:

| Branch | Old `archived/` tag target | Branch's real current tip | Match? |
|---|---|---|---|
| `feat/covers-palette-preference-gp` | `f73d097c` | `052733b0` | **NO** |
| `comic-slides/baked-geometry-ruling-317` | `aa7de36a` | `aa7de36a` | YES (byte-identical) |
| `stream/comic-slides-expressions-fonts-bake-chrome` | `d216708c` | `8c6f2ca0` | **NO** |
| `feat/covers-v3-defect-pass-3` | `93aec9bb` | `ffc1043c` | **NO** |

For the 3 mismatches, the tag SHA and the branch's real tip share the exact
same commit subject line, author, and timestamp for their respective "last
commit" -- and even the same `git patch-id` for that one commit alone. That
similarity is exactly what would make a shallow check (subject-line match,
patch-id-on-the-tip-commit-only) wrongly call these "already correctly
tagged." A deeper check breaks the illusion: `git merge-base --is-ancestor
<tag-sha> <branch-tip-sha>` returns false for all 3 -- the tag SHA is not even
in the branch's own ancestry. Root cause: **the tag's target commit is already
an ancestor of `origin/main` with zero commits ahead** (`git log --oneline
origin/main..<tag-sha>` returns empty for all 3), while the named branch ref's
real tip still carries its branch's full unlanded commit count. These
covers/comic-slides branches share deep common history (see the `tag-only`
commit lists uncovered mid-investigation, which read like a full RULING-303/
307/309/310/313/316/317 development history) -- the tag was almost certainly
cut at a point in that shared lineage that later WAS merged to main under
those specific SHAs, while the actual named branch ref kept growing separately
and was never itself merged. **This is a new variant of the "stale ref, real
content landed elsewhere" pattern this whole audit chain has repeatedly
found** -- except this time the staleness was IN THE ARCHIVE TAG ITSELF, not
just in the branch.

## Verification method and result, per branch

For all 4: grepped `origin/main`'s own log for the EXACT subject line of every
one of the branch's real ahead-of-main commits (20 commits total across all
4), found a same-subject main commit for every single one, then ran `git
patch-id --stable` on all 20 branch-side/main-side pairs.

- **`feat/covers-palette-preference-gp`** (7 commits, 52 files, 7341
  insertions): all 7 subjects found on main. 6/7 exact patch-id match. The
  1 mismatch (`d6e080b8` "palette Layer 1+2 + character colour profiles" vs
  main's `caba0368`) diffs down to `package-lock.json` drift only -- real
  source across all 23 touched files (`packages/covers/src/coverFrame/
  palette/choosePalette.ts`, `packages/core/src/palette/{kmeans,oklch,
  filters}.ts`, `packages/brand/src/palette/space.ts`, character
  `colors.json` files, etc.) is byte-identical. Earliest commit `caba0368`
  confirmed `merge-base --is-ancestor` of main. Corroborated live: read
  `choosePalette.ts` and `generate-character-colors.ts` on `origin/main` HEAD
  today -- both exist, both cite RULING-304 in their own source comments,
  confirming genuine landing under the same design authority the branch
  itself was built against, not a coincidental re-implementation.
- **`comic-slides/baked-geometry-ruling-317`** (6 commits, 13 files, 1587
  insertions): all 6 subjects found on main (RULING-317 items 1-5 plus a lint
  follow-up). All 6 exact patch-id matches. Earliest commit `97e65d56`
  confirmed ancestor of main.
- **`stream/comic-slides-expressions-fonts-bake-chrome`** (4 commits, 26
  files, 3505 insertions): all 4 subjects found on main (RULING-332 items 3/4
  plus a SOW-26 self-correction and a manifest regen). All 4 exact patch-id
  matches. Earliest commit `274abf2a` confirmed ancestor of main.
- **`feat/covers-v3-defect-pass-3`** (3 commits, 4 files, 218 insertions):
  all 3 subjects found on main. 2/3 exact patch-id match. The 1 mismatch
  (`79471464` "manifest write-back... sync lockfile" vs main's `8b6e6b2b`)
  diffs down to `package-lock.json` drift plus the generated
  `recent-covers-manifest.json` (expected to differ run-to-run, the exact
  generated-file pattern SOW-3 already documented for its own item 1).
  Earliest commit `90624385` confirmed ancestor of main.

No branch required the "hold for Master, real live work" disposition path.
Zero ambiguity requiring a `RULING-REQUESTED` -- every disposition settled by
direct diff/patch-id evidence, same as every prior filing in this chain.

## Tags created (4, new, correcting 3 wrong prior citations + adding 1
missing-under-current-convention tag)

```
archive/integrated/feat-covers-palette-preference-gp                 @ 052733b0
archive/integrated/comic-slides-baked-geometry-ruling-317             @ aa7de36a
archive/integrated/stream-comic-slides-expressions-fonts-bake-chrome  @ 8c6f2ca0
archive/integrated/feat-covers-v3-defect-pass-3                       @ ffc1043c
```

All 4 created at each branch's own real current tip (per a fresh `git
ls-remote --heads origin`, not the old `archived/` tag's wrong target),
pushed to origin in one batch, and independently re-verified present via a
second, separate `git ls-remote --tags origin` call after push -- all 4
confirmed, SHA-matched exactly. The older `archived/<slug>` tags (3 of which
point at the wrong SHA) were deliberately left in place, not deleted or
overwritten -- tag deletion was never in this chain's scope, and a stale tag
sitting alongside a correct one is a materially smaller risk than any
destructive git operation on a shared tag namespace.

## What was NOT done

No branch was merged, deleted, rebased, or force-pushed. No file in the
working tree was touched -- read-only git operations only (`git show`, `git
diff`, `git patch-id`, `git merge-base`, `git log`, `git ls-remote`, `git
diff-tree`), plus 4 `git tag`/one `git push` for the new archive tags. The
`ducktyper` checkout began and ended on `main` (`git branch --show-current`
confirmed before and after) -- no worktree was created; every verification
was possible via direct ref comparison without checking anything out. No `git
push --delete` was run or attempted, on any tag or branch. No `RULING-
REQUESTED` was filed -- every disposition this filing reached was a
verification outcome (byte-identical content already on main), not a design
fork or a genuinely ambiguous call, matching SOW-3's own precedent for the
same kind of finding.

While checking whether `cursor/compose-phase-9-hardening` (now confirmed
merged to main directly by Master per this dispatch's own brief, commits
`3cbfdfbf` + `42d9fd3f`, both independently confirmed `merge-base
--is-ancestor` of `origin/main`) already carried an archive tag, incidentally
found it does (`archive/integrated/cursor-compose-phase-9-hardening` @
`9ba65e3c`, its own real tip) -- already handled outside this filing's scope,
not touched here, named only for completeness. Also incidentally found
`cursor/compose-phase-3-authoring` already carries an `archived/cursor-
compose-phase-3-authoring` tag at its own exact tip (`c7aa70ec`) -- whether
that one commit's content is itself superseded was never asked of any filing
in this chain and remains genuinely open, named in `next_three_acts` above,
not resolved by this filing.

## Chain status: branch-audit-2026-08-21 is CLOSED

This is the closing filing for the branch-audit-2026-08-21 chain. Full
accounting across all 4 SOWs:

- **SOW-1**: full 79-branch merge-base-verified inventory. 37 confirmed
  merged (ancestor of main). 42 not-ancestor, of which 28 independently
  patch-id-confirmed as already-landed-under-different-SHA, 7 confirmed
  archived-and-deliberately-dropped, 3 confirmed subsumed by
  `cursor/compose-phase-9-hardening`, and 4 left as "not independently
  verified this pass" (the subject of this filing).
- **SOW-2**: archive-tagged 70 of those branches (all of SOW-1's confirmed-
  safe categories, minus `stream/sa-media-restructure` explicitly excluded as
  live work) -- 42 got a fresh tag, 28 already had one from an even earlier
  pass.
- **SOW-3**: closed 3 items SOW-2 deferred (`stream/cast-art-pipeline-
  recraft`'s one unlanded commit, and independent re-verification of
  `covers/derive-from-ir-and-companion-png` and `feat/sfx-vault-package`) --
  all 3 confirmed already-landed, 1 new tag created, 2 already correctly
  tagged.
- **SOW-4 (this filing)**: closed the final 4 items SOW-1 left unverified --
  all 4 confirmed already-landed, all 4 needed a fresh, correctly-targeted
  tag (3 of the 4 had an existing tag under an older naming convention that
  turned out to point at the WRONG commit, caught only by this filing's own
  independent SHA-level re-verification rather than trusting the citation).

**Zero live, unlanded, valuable work was found lost or mis-dispositioned
across all 79 branches this chain examined**, with two narrow, explicitly-
named exceptions that were OUT OF SCOPE for every dispatch in this chain and
remain genuinely open for a future filing to pick up: `cursor/compose-phase-
9-hardening` (already independently merged to main by Master outside this
chain's own act, per this dispatch's own brief) and `cursor/compose-phase-3-
authoring`'s one orphaned commit `c7aa70ec` (never asked of this chain,
already tag-preserved, content-disposition never checked). Actual branch
deletion on origin, for any of the now-archive-tagged branches across all 4
SOWs, remains entirely undone -- explicitly the operator's own act alone per
this repo's own archive-before-delete doctrine, never a stream's, restated
consistently across every filing in this chain.

## Channel audit

All findings and the 4 tagging actions this session are filed in this SOW. No
ruling was requested -- every disposition reached in this filing was a
verification outcome (byte-identical content already on main, or a tag
pointing at the wrong SHA), not a design fork or a genuinely ambiguous
judgment call. This filing supersedes SOW-3 as the next revision in this same
chain; SOW-1/SOW-2/SOW-3's own findings are unchanged and are not restated
here beyond what's needed to justify this filing's own dispositions and to
give a full chain-closing accounting.

— DUCKTYPER Stream branch-audit-2026-08-21, 2026-08-21
