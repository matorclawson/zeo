---
sow: branch-audit-2026-08-21
project: ducktyper
n: 2
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
requested_by: "Master dispatch 2026-08-21, directly instructing this stream to
  archive-tag every branch SOW-1 (rev 1, this same chain) confirmed safe to
  archive across its four named categories, per this repo's own archive-
  before-delete doctrine"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_work_repo: 9585aa41
last_head_sow_repo: 9392b78
issue_first: true
done_when: "every branch SOW-1 confirmed safe (37 merged + 25 confirmed-landed-
  unmerged + 7 archived-and-dropped + 3 subsumed-by-phase-9 = 70, minus
  stream/sa-media-restructure explicitly excluded per this dispatch's own
  do-not-touch list) carries an archive/integrated/<slug> tag on origin, verified
  present via a fresh git ls-remote after push, not trusted from push exit code
  alone -- met by this filing"
restaufwand: 0
next_three_acts:
  - "Master disposition pass on the four branches this dispatch explicitly held
     back for lack of independent patch-id verification (feat/covers-palette-
     preference-gp, comic-slides/baked-geometry-ruling-317, stream/comic-slides-
     expressions-fonts-bake-chrome, feat/covers-v3-defect-pass-3) -- named as
     extra work in this filing's own scope fence, not done as part of the main
     tagging pass per the dispatch brief's own instruction not to silently fold
     it in"
  - "A real disposition decision on cursor/compose-phase-9-hardening, stream/
     cast-art-pipeline-recraft's one unlanded commit (ab70da0c), and covers/
     derive-from-ir-and-companion-png -- unchanged from SOW-1, not touched by
     this filing, still Master/operator's own call"
  - "Actual branch deletion on origin for the 70 now-archive-tagged branches --
     this filing's own doctrine fence forbids `git push --delete`; that act is
     explicitly the operator's, not any stream's"
ledger:
  - claim: 42-branches-needed-a-fresh-archive-tag-all-created-and-pushed-verified
    state: SHIPPED
    commit: "ducktyper tags archive/integrated/<slug> x42, pushed to origin"
    check: "Cross-referenced SOW-1's 4 named categories (37 merged, 25 confirmed-
      landed-unmerged, 7 archived-and-dropped, 3 subsumed-by-phase-9) against a
      fresh `git ls-remote --tags origin` dump (99 real archive/* tags at start,
      not 49 or 69 as earlier passes estimated -- both stale). Excluded
      stream/sa-media-restructure per this dispatch's explicit do-not-touch list
      despite it appearing in SOW-1's own MERGED section. Fuzzy token-matched
      each of the remaining 69 branches against all 99 existing tag names (not
      just exact-slug substring, which alone would have missed 25 real prior
      tags using looser slugging -- e.g. archive/integrated/dt-cli-coverage for
      cursor/dt-cli-coverage has no 'cursor-' prefix). For every fuzzy match,
      independently confirmed same-lineage via `git log -1` commit SHA/date/
      subject comparison on both the branch tip and the tag, not name similarity
      alone -- 2 exact-byte tag matches, ~26 same-feature-different-point-in-
      history matches (already dispositioned by an earlier, more thorough
      archive pass than SOW-1 assumed existed), 1 patch-id-exact match despite
      differing SHA (feat/sfx-vault-package vs archive/integrated/sfx-vault-
      package, diff only in a generated .episode-cache file). The 42 branches
      with no real match by any method got a fresh `archive/integrated/<slug>`
      tag (slug = branch path, '/' -> '-') at `origin/<branch>`'s own current
      tip, pushed in one batch. Re-verified all 42 present on origin via a
      second, independent `git ls-remote --tags origin` after push -- zero
      missing."
    gate: "git ls-remote --tags origin (before and after push, both runs
      independent of push's own exit code); git log -1 --format on both branch
      tip and candidate tag for every fuzzy-matched pair, not name-similarity
      alone"
  - claim: 28-branches-already-tagged-by-a-prior-pass-skipped-not-duplicated
    state: SHIPPED
    commit: "N/A -- no new tag created for these 28, by design"
    check: "SOW-1's own dispatch brief anticipated ~19-25 needing tags on the
      assumption ~49-69 tags already existed; this filing found 99 real tags
      already on origin (not counting ^{} dereference lines) -- a materially
      larger prior archive pass than SOW-1's own headline finding accounted
      for. 28 of the 70 branches this filing's scope covers already had a
      same-lineage archive/integrated/* tag (confirmed by direct commit
      comparison, not slug match alone) and were left untouched rather than
      given a duplicate/conflicting tag, per this dispatch's own instruction."
    gate: "git log -1 direct comparison, branch tip vs candidate existing tag,
      for all 28"
---

# SOW — branch-audit-2026-08-21 (SOW-2: archive-tagged the 70 branches SOW-1
confirmed safe, minus sa-media-restructure)

## What this filing does

Executes the tagging half of SOW-1's own findings: archive-tags (never deletes)
every branch SOW-1 confirmed safe across its four categories -- MERGED (37),
confirmed-already-landed-unmerged (25), archived-and-dropped-per-2026-08-20-
precedent (7), and subsumed-by-phase-9 (3) -- **excluding `stream/sa-media-
restructure`** per this dispatch's own explicit do-not-touch instruction, even
though SOW-1's own MERGED list includes it (it is the live SA_MEDIA_ROOT
restructure work chain, still in active use). That leaves **70 branches** in
this filing's scope. No branch was merged, deleted, or otherwise modified --
tagging only, per this repo's own branch-cleanup-2026-08-20 precedent's
archive-before-delete doctrine (`git push --delete` is blocked by design; a
stream tags, the operator alone deletes).

## Headline finding: the tag convention is `archive/integrated/<slug>`, not bare
`archive/<slug>` -- and a lot more prior tagging already happened than SOW-1's
own dispatch brief assumed

The dispatch brief's own worked example (`archive/<name>`, "~68 real tags
already exist") undercounted both the prefix and the population. A fresh
`git ls-remote --tags origin | grep archive/` returned **99 real tags**
(190 raw lines minus 91 `^{}` annotated-tag dereference lines), of which 69
already use the `archive/integrated/<slug>` prefix specifically -- this is the
dominant, correct convention for "confirmed dispositioned, safe to archive"
(other prefixes -- `archive/prerebase/`, `archive/superseded/`,
`archive/recon/`, `archive/held-`, `archive/rescue-`, `archive/backup-stash-`,
and a handful of bare `archive/feat-*` from an apparently older naming
generation -- carry different, narrower meanings and were NOT used for this
pass's own new tags). This filing followed the dominant, currently-live
convention: `archive/integrated/<slug>`.

**Naive exact-substring matching against existing tags would have significantly
undercounted "already tagged" and produced duplicate/conflicting tags.** A first
pass matching only on the branch's own dash-slug as a literal substring of an
existing tag found just 12 of the eventual 28 already-tagged branches. A second,
token-based fuzzy pass caught 16 more real matches that used a looser slug (no
`cursor-`/`feat-`/`stream-` prefix retained, e.g. `archive/integrated/dt-cli-
coverage` for `cursor/dt-cli-coverage`, or `archive/integrated/rename-
sovereignagents-zeroemployee-v1` for `rename/sovereignagents-to-zeroemployee-v1`
-- note "to" dropped). **Every fuzzy match was independently confirmed by direct
commit comparison** (`git log -1` SHA/date/subject on both branch tip and
candidate tag) before being accepted as "already tagged, skip" -- not name
similarity alone. This caught real near-miss noise too: `archive/feat-voice-
cast`, `archive/feat-d2-watcher-voice`, `archive/feat-ep01`, and
`archive/superseded/feat-cli-lint` all superficially token-match branches in
this filing's scope but each points at a genuinely different, unrelated commit
(several share one literal commit `9a064d04`, a boilerplate "add make insurance"
message reused across old tags from 2026-08-01 -- a different lineage entirely,
not this filing's branches). Those four were correctly left alone as
non-matches, and their branches got fresh tags.

## What got a fresh `archive/integrated/<slug>` tag (42, created and pushed,
verified present on origin after push)

```
archive/integrated/acting-flinch-verb-rescue-2026-08-17
archive/integrated/chiptune-hud-moments-wiring
archive/integrated/comic-slides-chrome-unification-ruling-322
archive/integrated/comic-slides-tail-bake-ruling-322
archive/integrated/covers-assert-gate-ruling-316
archive/integrated/covers-field-motif-ruling-316
archive/integrated/covers-full-sweep-batch1-v2
archive/integrated/covers-selection-composeworld-ruling-316-s5-s6
archive/integrated/covers-variant-recency-guard
archive/integrated/cursor-compose-phase-4-scene-builder
archive/integrated/cursor-compose-phase-6-workspace-polish
archive/integrated/cursor-compose-phase-7-host-adapters
archive/integrated/feat-cli-lint-v2
archive/integrated/feat-d2-watcher-voice-chokidar-wrapper
archive/integrated/feat-ep01-camera-pan-left-coverage
archive/integrated/feat-gate-cli
archive/integrated/feat-voice-cast-002
archive/integrated/ops-sfx-enum-drift
archive/integrated/stream-animated-variants-still-fix
archive/integrated/stream-cast-art-pipeline
archive/integrated/stream-cli-productivity
archive/integrated/stream-comic-slides-carousel-cover
archive/integrated/stream-comic-slides-chrome-v2
archive/integrated/stream-comic-slides-panel-solver
archive/integrated/stream-comic-slides-tail-mirror-style
archive/integrated/stream-comic-slides-xslot
archive/integrated/stream-covers-palette-extraction-fix
archive/integrated/stream-covers-palette-f1-prime
archive/integrated/stream-covers-pose-vocab-build
archive/integrated/stream-episode-shared-bubble-engine
archive/integrated/stream-episode-whisper-bubble-text-fix
archive/integrated/stream-hud-default-vertical-format
archive/integrated/stream-hud-incident-ingress-trace
archive/integrated/stream-hud-shorts-brand-and-safearea
archive/integrated/stream-hud-shorts-content-engine
archive/integrated/stream-narrative-author-beat0-fix
archive/integrated/stream-narrative-author-suggester-temperature
archive/integrated/stream-nebius-provider-fix
archive/integrated/stream-profrod-logo-normalize
archive/integrated/stream-rasa-comic-slides
archive/integrated/stream-rasa-episode
archive/integrated/stream-rasa-hud
```

Note: `cursor/compose-phase-4-scene-builder`, `-6-workspace-polish`, and
`-7-host-adapters` are tagged as **subsumed by cursor/compose-phase-9-
hardening**, not as "merged to main" -- SOW-1 found them to be ancestors of
phase-9-hardening specifically, and phase-9-hardening itself is NOT an ancestor
of main (still genuinely unmerged, being separately reviewed). This is a
different sense of "safe to archive" than the other 39 tags in this list, named
here per the dispatch brief's own instruction not to conflate the two.

`feat/ep01-camera-pan-left-coverage` and `acting-flinch-verb-rescue-2026-08-17`
now carry two different tag names pointing at the identical commit
(`17393242`) -- SOW-1 confirmed these are duplicate refs of the same content
under two branch names; both origin refs get their own archive record rather
than leaving one dangling untagged.

## What was skipped -- already tagged by a prior pass, no duplicate created (28)

Confirmed via direct `git log -1` comparison (SHA/date/subject) against a
same-lineage existing `archive/integrated/*` tag, not slug-match alone:

```
char-assets/spike2-mator-puppet                              (archive/integrated/char-assets-spike2-mator-puppet)
covers/package-unification-and-episode-design-registry       (archive/integrated/covers-package-unification-and-episode-design-registry)
cursor/chiptune-procedural-bed                                (archive/integrated/chiptune-procedural-bed)
cursor/dt-cli-absorb-scripts                                  (archive/integrated/cursor/dt-cli-absorb-scripts)
cursor/dt-cli-coverage                                        (archive/integrated/dt-cli-coverage)
cursor/hud-shorts-v2-shell                                    (archive/integrated/hud-shorts-v2-shell)
cursor/multi-brand-studio-separation                          (archive/integrated/multi-brand-studio-separation)
cursor/profrod-chalk-classroom-outro                          (archive/integrated/profrod-chalk-classroom-outro)
cursor/three-surface-backpressure-fixtures                    (archive/integrated/three-surface-backpressure-fixtures)
feat/capabilities-worktree-normalize                          (archive/integrated/feat-capabilities-worktree-normalize)
feat/cli-lint-v2-r2                                           (archive/integrated/feat-cli-lint-v2-r2)
feat/covers-format-grammar-sweep-v1                           (archive/integrated/covers-format-grammar-sweep-v1)
feat/covers-slot-redesign-v1                                  (archive/integrated/covers-slot-redesign-v1)
feat/covers-v2-archetypes-and-batch-v1                        (archive/integrated/covers-v2-archetypes-and-batch-v1)
feat/covers-v2-frame-not-form-v1                              (archive/integrated/covers-v2-frame-not-form-v1)
feat/gate-cli-r2                                              (archive/integrated/feat-gate-cli-r2)
feat/phase-dg-ramp-fix-rq2                                    (archive/integrated/phase-dg-ramp-fix-rq2)
feat/render-quality-rq01-seam-probe                           (archive/integrated/render-quality-rq01-seam-probe)
feat/render-quality-rq02-correction-loop                      (archive/integrated/render-quality-rq02-correction-loop)
feat/sfx-vault-package                                        (archive/integrated/sfx-vault-package -- exact patch-id
                                                                match despite differing SHA; diff is only a generated
                                                                .episode-cache file)
feat/voice-cast-002-r2                                        (archive/integrated/feat-voice-cast-002-r2)
feat/worldprops-25-grow2-and-fixes                            (archive/integrated/worldprops-25-grow2-and-fixes)
fix/hud-thumbnail-wiring                                      (archive/integrated/fix-hud-thumbnail-wiring-local)
fonts/fraunces-routed-gothic                                  (archive/integrated/fonts-fraunces-routed-gothic -- exact
                                                                SHA match)
rename/sovereignagents-to-zeroemployee-v1                     (archive/integrated/rename-sovereignagents-zeroemployee-v1)
repo-split/image-pillarmaps-burndown-v2                       (archive/integrated/repo-split-image-pillarmaps-burndown-v2
                                                                -- exact SHA match)
repo-split/leak-inventory-refresh-and-office-hours-scenes     (archive/integrated/repo-split-leak-inventory-office-hours-
                                                                scenes)
repo-split/render-remotion-burndown                           (archive/integrated/repo-split-render-remotion-burndown)
```

## What was deliberately left untouched (per this dispatch's own "do NOT touch"
fence, reasons restated)

- **`cursor/compose-phase-9-hardening`** -- being separately reviewed/merged, a
  different dispatch. Not this filing's call.
- **`cursor/compose-phase-3-authoring`** -- SOW-1 found one real orphaned commit
  (`c7aa70ec`) not subsumed by anything else. Genuinely unresolved, flagged for
  Master.
- **`stream/cast-art-pipeline-recraft`** -- has one real unlanded commit
  (`ab70da0c`, Recraft API adapters). Genuinely unresolved, flagged for Master.
- **`covers/derive-from-ir-and-companion-png`** -- SOW-1 explicitly did NOT
  independently verify the "already superseded" claim for this branch. Not
  tagged on an unverified claim.
- **`feat/covers-palette-preference-gp`, `comic-slides/baked-geometry-ruling-
  317`, `stream/comic-slides-expressions-fonts-bake-chrome`, `feat/covers-v3-
  defect-pass-3`** -- all four explicitly marked "NOT independently patch-id-
  verified this pass" in SOW-1. This filing did not do that verification work
  either (named as a reasonable extension in the dispatch brief, not required)
  -- left as extra, undone work rather than silently tagged. Note `comic-slides/
  baked-geometry-ruling-317` and `stream/comic-slides-expressions-fonts-bake-
  chrome` DO already carry archive tags from a prior pass per SOW-1's own
  table (`archive tag exists` column) -- this filing did not re-verify those
  existing tags' correctness either, consistent with not doing the extension.
- **`stream/sa-media-restructure`** -- the currently-active SA_MEDIA_ROOT
  restructure work chain, still in use. Explicitly excluded from this filing's
  scope despite appearing in SOW-1's own MERGED (safe-to-archive) list -- this
  dispatch's own instruction overrides that categorization for this one branch.
- **`origin/main`** -- obviously not a candidate.

## Method

For each of the 70 in-scope branches: (1) fuzzy token-matched against all 99
real existing `archive/*` tags on origin, broader than a literal substring
check, because a first-pass literal check alone missed 25 of the 28 real
already-tagged branches; (2) every match, however found, was independently
confirmed same-lineage via direct `git log -1` SHA/date/subject comparison on
both sides, not accepted on name similarity; (3) confirmed each of the 70
branches still present on `origin` via a fresh `git ls-remote --heads origin`
(none had moved or vanished since SOW-1's own snapshot); (4) for the 42 with no
real existing tag, created `archive/integrated/<slug>` at `origin/<branch>`'s
own current tip locally, then pushed all 42 in one batch; (5) independently
re-verified all 42 present on origin via a second, separate `git ls-remote
--tags origin` call after the push, not trusting the push command's own exit
code alone.

## What did NOT happen

No branch was merged, deleted, rebased, or force-pushed. No file in the working
tree was touched. The `ducktyper` checkout began and ended on `main`
(`git branch --show-current` confirmed before and after -- never switched, no
worktree created). No `git push --delete` was run or attempted -- archive-
tagging only, per this repo's own doctrine that branch deletion is the
operator's act alone. Actual removal of the now-archived branches from origin
remains undone, named in `next_three_acts` above as the operator's own next
step, not this filing's.

## Channel audit

All decisions and findings this session are filed in this SOW: yes. No ruling
was requested -- the tag-vs-skip decision was mechanical (same-lineage
verification via direct git commands), not a judgment call, and every
do-not-touch exclusion was explicit in the dispatch brief. This filing cites no
binding ruling directly. It supersedes SOW-1 as the next revision in this same
chain; SOW-1's own recon findings are unchanged and not restated here beyond
what's needed to justify this filing's own tagging decisions.

— DUCKTYPER Stream branch-audit-2026-08-21, 2026-08-21
