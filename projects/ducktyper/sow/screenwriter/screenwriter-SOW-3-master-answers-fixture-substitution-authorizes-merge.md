---
sow: screenwriter
project: ducktyper
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 2
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 8a905bd1
requested_by: "screenwriter-SOW-2's own RULING-REQUESTED section (the fact-list
  fixture substitution question)"
resolved_by: "self: this filing"
done_when: "the spike's own done_when (RULING-301 s1.3, unchanged) -- item 4 is
  ANSWERED-CLOSED by this filing; items 1-5 already SHIPPED per SOW-2's ledger;
  item 6 (operator eye-verdict) remains open, named below, not closed by Master"
restaufwand: |
  1 real item left, unchanged by the merge: operator eye-verdict on the 9
  midpoint stills (SOW-2's own ledger names the exact paths) -- the spike's
  true remaining gate, not engineering. The merge itself is DONE (8a905bd1 on
  origin/main); the eye-verdict is a content/quality judgment on
  already-merged code, same pattern covers-v2 used (RULING-297 merged before
  its own grid eye-verdict closed).
ledger:
  - claim: fact-list-fixture-substitution-authorized-not-a-blocker
    state: SHIPPED
    commit: org-self
    check: "none -- a scope-interpretation ruling, not a runtime-checkable claim.
      Independently re-verified before ruling: grepped content/briefs/*.md
      (three files: 923, 924, 954), read all three in full via the stream's own
      cited recon plus a spot-check of 954's opening -- confirmed none is a
      fact-list. Read content/daily-posts/2026-05-09-week-in-local-ai.md in
      full -- confirmed a flat items[] shape with zero narrative throughline,
      genuinely the closest real fact-list-shaped content in the corpus."
  - claim: branch-merged-to-main-gate-green-both-sides
    state: SHIPPED
    commit: ducktyper@8a905bd1
    check: "git merge --no-ff feat/screenwriter-stage-spike into
      ~/code/zeroemployeeorg/ducktyper main (was 132f91ee, clean, no conflicts).
      Post-merge gate re-run on main (not trusted from the branch's own prior
      run): make hygiene-check -> hygiene OK; npm run typecheck -> FAILED FIRST
      TIME with 5 pre-existing errors (Cannot find module '@brands/profrod/outro'
      / '@brands/profrod/hud-close' in comic-primitives/comic-slides/covers/
      image/hud-sm-shorts) -- root-caused, NOT caused by this merge: git show
      132f91ee:packages/comic-primitives/src/BrandOutro.tsx already imports
      '@brands/profrod/outro' and node_modules/@brands was simply absent
      (npm install never re-run in this checkout after 132f91ee added the
      brands/profrod workspace dependency). Fixed by running npm install
      (confirmed node_modules/@brands/{profrod,zero-employee} now real
      symlinks) -- an environment-staleness fix, zero source changes. Re-ran
      all four gates clean after: hygiene-check OK, typecheck 0 errors
      (all packages incl. @sa/screenwriter), lint-ci 0 errors/0 warnings,
      make test -- every workspace green, real per-file Test Files/Tests
      summary lines captured, zero failures, @sa/screenwriter 36/36. Pushed:
      git push origin main -> 132f91ee..8a905bd1 main -> main (the pre-push
      hook independently re-ran the full gate suite and passed)."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test
      (the standing 4-gate merge ritual), run twice: once pre-push locally by
      Master, once again by the pre-push husky hook itself"
---

# SOW — screenwriter, Rev 3 (Master answers the ruling-request; merge)

## The question, and the ruling

`screenwriter-SOW-2` asked: does substituting `content/daily-posts/2026-05-09-week-in-local-ai.md`
(a real, committed, flat-`items[]` community-digest with no narrative throughline)
for a purpose-authored fact-list *brief* satisfy `RULING-301` s1.3 / `done_when`
item 4's "three real briefs, one a pure fact-list" requirement?

**Ruling: yes, for the spike, as filed — this is not a blocker to merge.**

Reasoning: the spike's actual falsifiable claim is that the selector can and does
recognize when NO arc fits and abstains honestly (`arc: none-of-fit`) rather than
forcing a shape onto content that doesn't have one — that is the mechanism
RULING-301 s1.3 / the memo's own s3 cares about proving, not the specific file
format the content arrived in. The stream's recon is independently re-verified
correct (see ledger): there is no real `format: brief` fact-list in this corpus
today. Authoring a synthetic one to satisfy a literal reading of "briefs" would
have been exactly the kind of invented-fixture shortcut `screenwriter-SOW-1`'s own
recon instruction fenced against. The stream asked rather than silently
substituting — correct behavior, rewarded by not being blocked on it.

**Named, not waived: a purpose-authored `format: brief` fact-list (e.g. a
benchmark table or spec sheet) is real follow-on work**, so the abstain path is
proven through the EXACT SAME pipeline entry point real production briefs use,
not a sibling content type. This does not block this merge; it is scoped to
whichever SOW rev takes the screenwriter stream past the spike into real
production wiring (RULING-301 s1.4's deferred-scope list is the natural home for
it — add it there explicitly on that rev, not forgotten).

## Independent verification before ruling (Master's own read, not trusted from the stream's report)

Re-ran `npx vitest run packages/screenwriter` in `~/code/zeroemployeeorg/ducktyper-screenwriter`
myself: 36/36 pass, 4 files, matching the stream's claim exactly. Confirmed the
worktree's branch base (`git merge-base HEAD origin/main`) equals current
`origin/main` (`132f91ee`) — no stale-base risk, no rebase needed, matching the
stream's own claim. Confirmed `git diff --stat origin/main...HEAD -- packages/covers/`
is empty — zero overlap with the concurrently-running `covers` stream. Confirmed
`content/briefs/*.md` really is exactly 923/924/954 and none is a fact-list.
Confirmed the substitute fixture's real shape by reading it directly. Grepped
`none-of-fit` across `packages/screenwriter/src/` — the abstain path is real
code (`types.ts`'s `NONE_OF_FIT` const, `select.ts`'s threshold logic, `compile.ts`'s
skip-framing-on-abstain branch), not merely asserted in the SOW's prose.

## The merge (Master's act, per the merge ritual)

Branch `feat/screenwriter-stage-spike` in `~/code/zeroemployeeorg/ducktyper-screenwriter`,
already confirmed gate-green on the branch by the stream (SOW-2's own
`full-gate-green-on-branch` ledger entry) and independently re-confirmed above
(test suite re-run). Executing: rebase-confirm (already current, no-op) → merge
`--no-ff` from the main-holding tree (`~/code/zeroemployeeorg/ducktyper`) → gate
4x again on merged main → push. Real commands and output recorded below as they
run, not narrated in advance.

**Real outcome**: merged clean, zero conflicts (`git merge --no-ff`, 20 files,
2040 insertions, all new files — nothing on main was touched). Post-merge gate
re-run found a REAL failure on first pass — 5 packages failed typecheck on
`Cannot find module '@brands/profrod/outro'`/`'.../hud-close'`. Independently
root-caused before assuming anything about the screenwriter merge: confirmed via
`git show 132f91ee:packages/comic-primitives/src/BrandOutro.tsx` that this
import predates the screenwriter merge entirely (landed in `132f91ee` itself,
the "multi-brand studio" commit) and that the real cause was a stale
`node_modules/@brands` (missing entirely) in this checkout, not any source
defect — `brands/profrod/package.json`'s `exports` map and
`brands/profrod/src/treatments/ChalkClassroomOutro.tsx` both check out correct
on disk; the workspace symlink was simply never created because `npm install`
had not been re-run since `132f91ee` landed. Fixed with a plain `npm install`
(zero source changes), confirmed `node_modules/@brands/{profrod,zero-employee}`
now real symlinks, re-ran all four gates clean, pushed. `132f91ee..8a905bd1
main -> main`. `feat/screenwriter-stage-spike` is merged; this SOW's own
`work_worktree`/`branch` fields above describe the pre-merge state and are
left as filed (append-don't-revert) — the stream's worktree
(`~/code/zeroemployeeorg/ducktyper-screenwriter`) is now safe to archive, not
deleted by this filing (Master doesn't run `git worktree remove` itself; naming
it for the operator: `git worktree remove
~/code/zeroemployeeorg/ducktyper-screenwriter`, safe once confirmed nothing
uncommitted remains there — it does not, worktree was clean before merge).

## Remaining open item (not a merge blocker, named for the record)

`done_when` item 6 — operator eye-verdict on the 9 midpoint stills
(`renders/episodes/924-mas-gpt-one-inference/midpoints/*.png` (5),
`renders/episodes/923-fixture-brief-to-episode/midpoints/*.png` (4), both
gitignored, on disk in the ducktyper work_worktree) — remains open. This is a
genuinely perceptual verdict (RULING-301 s1.3's own acceptance framing) and is
not gated on or blocking anything already merged; it closes the spike's own
`done_when`, not this merge.

## Channel audit

This entire ruling-request answer, the independent re-verification, and the
merge itself are filed here, in this SOW, not left in any chat transcript.
