---
sow: branch-audit-2026-08-21
project: ducktyper
n: 3
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 2
requested_by: "Master dispatch 2026-08-21, instructing this stream to close the
  three items SOW-2 explicitly left untouched: stream/cast-art-pipeline-
  recraft's one real unlanded commit (ab70da0c), and independent re-
  verification of the two 'claimed superseded' branches (covers/derive-from-
  ir-and-companion-png, feat/sfx-vault-package) rather than trusting the
  2026-08-20 precedent doc's own unverified claims"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_work_repo: 42d9fd3f
last_head_sow_repo: abc1f2e6
issue_first: true
done_when: "all three items carry an independently byte-verified disposition
  (not a name/message/precedent-doc claim) -- met by this filing: item 1
  tagged after direct diff confirmed zero real content difference from an
  already-landed main commit; items 2 and 3 confirmed byte-identical to
  already-landed main content via patch-id and full-tree diff, no new tag
  needed for either (both already correctly tagged by a prior pass)"
restaufwand: 0
next_three_acts:
  - "Master disposition pass on cursor/compose-phase-9-hardening and cursor/
     compose-phase-3-authoring (c7aa70ec) -- unchanged from SOW-1/SOW-2, not
     this filing's scope, still genuinely live/orphaned work needing a real
     merge or fold-forward decision"
  - "Master disposition pass on the four branches SOW-1/SOW-2 both left as
     'not independently patch-id-verified' (feat/covers-palette-preference-gp,
     comic-slides/baked-geometry-ruling-317, stream/comic-slides-expressions-
     fonts-bake-chrome, feat/covers-v3-defect-pass-3) -- still not this
     chain's own scope per either prior dispatch, named again here only so a
     future reader of this chain sees it's still open"
  - "Operator's own eventual `git push --delete` pass on all now-archive-
     tagged branches (71 total across SOW-2 + this filing) -- explicitly the
     operator's act alone per this repo's own archive-before-delete doctrine,
     not any stream's"
ledger:
  - claim: item-1-ab70da0c-confirmed-already-on-main-tagged-not-merged-fresh
    state: SHIPPED
    commit: "ducktyper tag archive/integrated/stream-cast-art-pipeline-recraft
      @ da3941d6, pushed to origin, re-verified present via independent
      git ls-remote --tags after push"
    check: "git show ab70da0c vs git show b7dba091 (origin/main, same commit
      message/author/timestamp, landed 2026-08-21): direct diff after
      excluding capabilities.generated.json/CAPABILITIES.md shows ZERO
      remaining lines -- the only differences anywhere are blob index hashes
      and two timestamp/repoRoot fields inside the generated capabilities
      census file itself. git diff-tree --name-only confirms identical file
      lists both commits. git merge-base --is-ancestor b7dba091 origin/main
      confirms landed. RULING-352 (read in full) holds bulk Track 2
      GENERATION RUNS on economy grounds -- it does not touch, and does not
      apply to, this adapter/mechanism code, which is exactly the
      'genuinely disciplined engineering' RULING-352 itself credits as
      already built and working. No merge action was needed or taken --
      the content was already on main under a different SHA before this
      filing started; this filing's only real act was confirming that and
      tagging the now-fully-dispositioned branch so it stops looking
      unresolved in future audits."
    gate: "git show + diff (not just patch-id, which differed due to the
      generated-file blobs) on the real commit pair; git diff-tree
      --name-only on both; git merge-base --is-ancestor; git ls-remote
      --tags origin before and after tag push"
  - claim: item-2-covers-derive-from-ir-companion-png-precedent-claim-holds-up-fully-already-tagged
    state: SHIPPED
    commit: "N/A -- no new tag. archive/integrated/covers-derive-from-ir-and-
      companion-png already exists on origin (target d034346d), confirmed
      correct, left untouched."
    check: "The precedent doc named in this dispatch's own brief
      (docs/BRANCH_CONSOLIDATION_2026-08-16.md) does NOT actually mention
      this branch by name (grep, zero hits) -- the real precedent citation
      traces to branch-cleanup-2026-08-20-SOW-1 instead, which claims
      'folded into a documented branch-consolidation pass on 2026-08-16 and
      superseded twice further since' without citing a specific main SHA.
      Independently found the real landing commits by grepping origin/main's
      own log for the branch's two feature-commit subject lines: 88263f24
      ('feat covers derive background and poses from episode IR...') and
      a38e28a9 ('feat episode-render emits a companion cover PNG...'), both
      merged via 89260176 ('merge: covers derive from episode IR + companion
      PNG export (COVERS-DESIGN-01, charter)'), confirmed an ancestor of
      origin/main. git patch-id --stable on all 3 branch commits vs their
      main counterparts (38ae2422 vs 88263f24, 5759b44c vs a38e28a9, abf76f3c
      vs d034346d) -- all three pairs produced IDENTICAL patch-ids, exact
      byte match. Live-checked main's current source too, not just the
      landing commit: packages/episode-compiler/src/stages/05-emit.ts and
      packages/comic-episodes/src/render/still-cover.mjs both exist on main
      today and their own comments explicitly cite this branch's name and a
      COVERS-DESIGN-01 charter doc, confirming this isn't a coincidental
      re-implementation. The precedent doc's claim, while uncited by SHA and
      pointing at the wrong doc, is fully correct in substance. This is a
      real feature, genuinely landed, not a live orphan -- no RULING-REQUESTED
      needed, nothing ambiguous."
    gate: "grep for the branch's own claimed precedent doc (found it doesn't
      mention it -- traced to the real source instead); git log --grep on
      origin/main for the branch's own commit subjects; git patch-id --stable
      on all 3 real commit pairs; git merge-base --is-ancestor on the merge
      commit; direct read of main's current source comments as corroboration"
  - claim: item-3-sfx-vault-package-precedent-claim-was-WRONG-in-characterization-but-tag-still-correct
    state: SHIPPED
    commit: "N/A -- no new tag. archive/integrated/sfx-vault-package already
      exists on origin (target 8d5474c1), confirmed correct, left untouched."
    check: "The 2026-08-20 precedent claimed this was 'archived-and-dropped as
      superseded (deliberate non-merge)'. That characterization does NOT
      hold up: @sa/sfx (packages/sfx/, 8 files) exists on origin/main TODAY,
      confirmed by direct file read (package.json, src/index.ts). git
      patch-id --stable on the branch tip (707a9d42) vs the existing archive
      tag's target (8d5474c1) -- identical patch-id (SOW-2's own finding,
      independently reproduced here). git merge-base --is-ancestor confirms
      8d5474c1 (NOT the branch's own 707a9d42 SHA, a separately-committed
      duplicate with the same author timestamp, 2026-08-17 13:45:53) IS an
      ancestor of origin/main. Full-tree diff (git diff branch..main --
      packages/sfx) shows only ONE hunk of drift since landing: a
      documentation-only comment block added by RULING-354 Phase 1
      (2026-08-21) explaining why this exact function is deliberately NOT
      rerouted through resolveMediaRootSoft() -- explicitly preserving this
      package's existing behavior, not superseding or replacing it.
      File count identical (8 vs 8) both sides. CONCLUSION: this branch's
      content was never actually dropped as superseded -- it landed on main
      (under a sibling commit, same timestamp, different SHA -- the same
      'stale ref, real content landed elsewhere' pattern this whole audit
      chain has repeatedly found) and RULING-354 Phase 1 built directly on
      top of it as a live dependency four days later. The precedent doc's
      OWN CLAIM about this branch was incorrect; SOW-2's TAG was correct
      anyway because it verified by patch-id rather than trusting the
      precedent doc's prose. Reporting this plainly per this dispatch's own
      instruction not to defer to the old claim uncritically -- no action
      needed since the tag already correctly reflects reality, but the
      REASON it's correct is different from what the precedent doc said."
    gate: "direct file read of packages/sfx/package.json and src/index.ts on
      origin/main; git patch-id --stable branch-tip vs tag-target; git
      merge-base --is-ancestor; full package-tree diff branch vs main;
      author-timestamp comparison establishing same-content-different-SHA"
---

# SOW — branch-audit-2026-08-21 (SOW-3: final 3 items closed, zero live work found lost, one branch newly tagged)

## What this filing does

Closes the three items SOW-2 explicitly deferred: a real disposition on
`stream/cast-art-pipeline-recraft`'s one unlanded commit (`ab70da0c`), and
independent byte-level re-verification (not precedent-doc trust) of the two
branches SOW-1 flagged as "claimed superseded but not independently
verified" -- `covers/derive-from-ir-and-companion-png` and
`feat/sfx-vault-package`. All three resolved this filing with **zero
ambiguity requiring a RULING-REQUESTED** -- every disposition settled by
direct diff/patch-id evidence, not a judgment call. One new archive tag
created; two branches confirmed already correctly tagged by a prior pass.

## Headline finding: all three items were already-landed content wearing a
stale-ref disguise -- the same pattern this whole audit chain has now found
repeatedly, and in one case (item 3) the OLD PRECEDENT'S OWN REASONING was
wrong even though its conclusion (tag it, don't merge) was accidentally
right

No live, unlanded, valuable work was found anywhere in this filing's three
items. That is itself the finding worth stating plainly, since RULING-352
and the SA_Media Phase 3 deferral both raised a real possibility that item 1
specifically could be live, contested, or blocked-pending-reconciliation
work -- it is none of those. It is already on main.

## Item 1 — `stream/cast-art-pipeline-recraft`, `ab70da0c`: already on main,
tagged, no merge needed

SOW-1 identified `ab70da0c` (Recraft API adapters, both tracks, 1799
insertions, 4 new test files) as the one genuinely novel commit on this
branch. Read RULING-352 in full first, per this dispatch's own instruction:
it is Master's own ruling on Track 2 *style fidelity* and rules that **bulk/
full-cast Track 2 generation runs** are held on economy grounds pending a
contact-sheet CLI and one operator-eyes style pass. RULING-352 does not
touch, gate, or hold the adapter/mechanism code itself -- it explicitly
credits that code (`recraftImageAdapter.ts`, `recraftVectorizeAdapter.ts`)
as "genuinely disciplined engineering" already responsible for the very
staging output the ruling reviewed. So RULING-352 is not a blocker on
`ab70da0c`'s content by its own terms.

Checked `git log --oneline origin/main -- packages/cast-art-pipeline` per
this dispatch's own instruction and found `b7dba091`
("feat(cast-art-pipeline): Recraft adapters for both tracks -- seeded
generation + real vectorization") already on `origin/main`, same author,
same commit message word-for-word, same timestamp
(2026-08-21 01:34:15 +0100) as `ab70da0c`. `git patch-id --stable`
initially showed DIFFERENT patch-ids for the two commits (unlike items 2/3
below) -- rather than stop there, read the actual diff directly per this
chain's own standing discipline. `diff <(git show ab70da0c) <(git show
b7dba091)` after excluding `capabilities.generated.json` and
`CAPABILITIES.md` produced **zero remaining lines of difference** -- every
real source file (`recraftImageAdapter.ts`, `recraftVectorizeAdapter.ts`,
`vectorizeCache.ts`, `extractCandidateColorProfile.ts`, the three `prove*.ts`
scripts, `.env.example`, `cli.ts`, `credentialCheck.ts`, `stagingPath.ts`)
is byte-identical. `git diff-tree --name-only` on both commits confirms
identical file lists. The only actual bytes that differ are two blob-index
hashes and two timestamp/`repoRoot` metadata fields inside the generated
capabilities census file -- exactly the false-negative pattern
`git patch-id` itself is sensitive to (it hashes the whole diff including
generated noise) that this whole audit chain has repeatedly had to diff
around rather than trust in isolation.

`b7dba091` is a confirmed ancestor of `origin/main`
(`git merge-base --is-ancestor`). **Disposition: (c) confirmed genuinely
redundant, safe to archive** -- not (a) merge, not (b) hold pending
SA_Media Phase 3's cast-art-staging reconciliation, because there is
nothing left to reconcile or merge; the content has been on main since the
same day it was authored. Tagged
`archive/integrated/stream-cast-art-pipeline-recraft` at the branch tip
`da3941d6` (a merge-main commit sitting one commit above `ab70da0c`),
pushed to origin, independently re-verified present via a fresh
`git ls-remote --tags origin` after push (dereferences correctly to
`da3941d6`). No RULING-REQUESTED filed -- this was a verification outcome,
not a design fork; the dispatch brief's own instruction to escalate only
applies "if the right call is genuinely ambiguous," and it was not.

## Item 2 — `covers/derive-from-ir-and-companion-png`: precedent claim holds
up completely under independent verification; already correctly tagged

First surprise: `docs/BRANCH_CONSOLIDATION_2026-08-16.md`, the doc this
dispatch's own brief named as making the "folded into" claim, does **not**
mention this branch at all (`grep -n -i` returns zero hits). The real claim
traces to `branch-cleanup-2026-08-20-SOW-1` instead
(`org/projects/ducktyper/sow/branch-cleanup-2026-08-20/...`), which says
`covers/derive-from-ir-and-companion-png` "was folded into a documented
branch-consolidation pass on 2026-08-16 and superseded twice further
since" -- without citing a specific main SHA, exactly the unverified-claim
gap this dispatch asked to be closed.

Found the real landing commits independently, by grepping
`origin/main`'s own log for the branch's own commit subject lines rather
than trusting the doc's prose: `88263f24` ("feat covers derive background
and poses from episode IR instead of hardcoded fallback") and `a38e28a9`
("feat episode-render emits a companion cover PNG alongside the mp4"), both
landed via merge commit `89260176` ("merge: covers derive from episode IR +
companion PNG export (COVERS-DESIGN-01, charter)"), confirmed an ancestor
of `origin/main`. `git patch-id --stable` on all 3 of the branch's own
commits against their main counterparts (`38ae2422`/`88263f24`,
`5759b44c`/`a38e28a9`, `abf76f3c`/`d034346d`) produced **identical patch-ids
on all three pairs** -- exact byte matches, no generated-file caveat needed
this time. Corroborated live on main's current source, not just the
landing commit: `packages/episode-compiler/src/stages/05-emit.ts` and
`packages/comic-episodes/src/render/still-cover.mjs` both exist on main
today, and their own source comments explicitly cite this branch's name and
a `Charter-covers-derive-from-ir-and-export-companion-png.md` /
`COVERS-DESIGN-01` charter -- this is confirmed the same lineage, not a
coincidental re-implementation with a similar name.

**Disposition: precedent claim CONFIRMED, real feature, genuinely landed.**
Checked for an existing archive tag first per SOW-2's own convention:
`archive/integrated/covers-derive-from-ir-and-companion-png` already exists
on origin, target `d034346d`, which this filing already confirmed is
patch-id identical to the branch's own `abf76f3c`. No new tag created --
this branch was already correctly dispositioned by a prior pass; SOW-1
simply hadn't independently verified it yet. Nothing further needed.

## Item 3 — `feat/sfx-vault-package`: the OLD PRECEDENT'S OWN REASONING was
wrong, but its tag was accidentally correct anyway

This is the one genuinely interesting finding of this filing. The
2026-08-20 precedent claimed this branch was "archived-and-dropped as
superseded (deliberate non-merge)" -- i.e., the claim was that `@sa/sfx`
was NOT built, or was replaced by something else, and this branch's content
was intentionally discarded. **That characterization is wrong.**
`packages/sfx/` exists on `origin/main` today -- confirmed by direct file
read of `package.json` (`"name": "@sa/sfx"`) and `src/index.ts`, 8 files
total in the package tree, matching the branch's own 8-file count exactly.

`git patch-id --stable` on the branch tip (`707a9d42`) against the existing
archive tag's own target (`8d5474c1`) produced an identical patch-id --
reproducing SOW-2's own finding independently. Went further: `git
merge-base --is-ancestor` confirms `8d5474c1` (not `707a9d42` itself -- a
separately-authored duplicate commit, NOT a rebase/cherry-pick child, sharing
the identical author timestamp `2026-08-17 13:45:53 +0100`) IS a real
ancestor of `origin/main`. This is the "stale ref, real content landed
elsewhere under a different SHA" pattern this entire audit chain keeps
finding -- the same shape as item 1 above, and the same shape the
2026-08-20 precedent doc itself named as a recurring risk without
apparently catching this specific instance.

Full package-tree diff (`git diff branch..main -- packages/sfx`) shows
exactly one hunk of drift since the 2026-08-17 landing: a documentation-only
comment block added by RULING-354 Phase 1 (`1c4e17db`, 2026-08-21)
explaining why `manifestPathFromEnv()` is deliberately NOT rerouted through
`resolveMediaRootSoft()` -- explicitly preserving this exact function's
existing behavior as a documented exception in the media-root-lint gate,
not superseding or rewriting it. RULING-354 Phase 1 treats this package as
a live, working dependency four days after this branch's own timestamp, not
as something superseded.

**Disposition: the branch's content is real, valuable, and NOT superseded
-- it is simply already merged, under a sibling SHA the precedent doc never
found.** Reporting this plainly per this dispatch's own instruction not to
defer to the old claim uncritically. No action needed on the tag itself --
`archive/integrated/sfx-vault-package` (target `8d5474c1`) already correctly
reflects "this branch's content is safely on main," which happens to be the
right disposition -- but the REASON given in the 2026-08-20 precedent doc
("superseded, deliberately not merged") is factually wrong and should not
be repeated as true in any future filing that touches this branch or
package.

## Method

Same discipline as SOW-1/SOW-2, extended: `git merge-base --is-ancestor` for
ancestry, `git patch-id --stable` for byte-identity on real commit pairs,
and -- critically for item 1, where patch-id alone gave a false negative
because of generated-file noise -- a direct `diff` of the two `git show`
outputs, with generated files excluded, to confirm zero real content
difference rather than stopping at a patch-id mismatch. For items 2 and 3,
went one step further than a bare SHA-pair comparison: read main's CURRENT
source directly (not just the landing commit) to corroborate lineage via
in-code comments/citations, and diffed the full package/file tree between
branch and main today to characterize exactly what (if anything) has
drifted since landing. Checked for existing archive tags before creating
any new one, per SOW-2's own established convention.

## What did NOT happen

No branch was merged, deleted, rebased, or force-pushed. No file in the
working tree was touched -- read-only git operations only (`git show`,
`git diff`, `git patch-id`, `git merge-base`, `git log`, `git ls-remote`),
plus one `git tag`/`git push` for the single new archive tag (item 1). The
`ducktyper` checkout began and ended on `main`
(confirmed via `git branch --show-current` before and after) -- no worktree
was created; all verification was possible via `git show`/`git diff`
against remote refs without checking anything out. No `git push --delete`
was run or attempted. No RULING-REQUESTED was filed for any of the three
items -- none required a judgment call; all three resolved to a definite,
evidence-backed answer.

## Channel audit

All findings and the one tagging action this session are filed in this SOW.
RULING-352 was read in full before dispositioning item 1, per this
dispatch's own instruction, and is cited above as the reason item 1 needed
no hold-pending-reconciliation treatment (it governs bulk Track 2
generation runs, not this already-landed adapter code). No new ruling was
requested -- every disposition this filing reached was a verification
outcome (byte-identical content already on main), not a design fork or a
genuinely ambiguous call. This filing supersedes SOW-2 as the next revision
in this same chain; SOW-1's and SOW-2's own findings are unchanged and are
not restated here beyond what's needed to justify this filing's own three
dispositions.

— DUCKTYPER Stream branch-audit-2026-08-21, 2026-08-21
