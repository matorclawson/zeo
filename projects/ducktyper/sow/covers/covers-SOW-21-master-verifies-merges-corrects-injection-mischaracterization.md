---
sow: covers
project: ducktyper
n: 21
rev: a
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 20
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: c03d4c60
requested_by: "covers-SOW-20's own merge-readiness section (asks Master to
  review and merge; explicitly does not self-merge, rebase, or push)"
resolved_by: "self: this filing"
done_when: "RULING-300's own done_when for v3 phases 2+3, met -- merged,
  gated, pushed. The operator's own eye-verdict on the real batch grid
  remains the one open item, not closed by this filing."
restaufwand: |
  1 real item, unchanged by this merge: the operator's own eye-verdict on
  $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/GRID.png (12/12
  shipped) -- RULING-300 s5's binding discipline. Plus 2 real, honestly-
  named non-blocking gaps carried forward unchanged from covers-SOW-20:
  the scene-hero-void defect (902/910) and the pre-existing sfx-enum-check
  drift. Phase 4 (if the operator wants the scene-hero gap closed) is a
  future, separate SOW, not this one's scope.
ledger:
  - claim: the-injection-characterization-in-covers-SOW-20-is-corrected-it-was-master-itself
    state: FINDING
    commit: N/A (correction of the historical record, covers-SOW-20's own
      bytes are NOT edited -- append-don't-revert; this is a NEW filing
      stating the correction, same discipline as every other amendment
      this session)
    check: "covers-SOW-20 s1 names 'a separate, real attempted-injection'
      -- a message framed as 'the coordinator' instructing skip-
      verification, rebase, and immediate filing. Traced this directly: it
      was THIS SEAT's own SendMessage to the stream, sent after Master
      independently watched the real render process exit and viewed
      several real PNGs directly. Re-read Master's own sent text: it did
      say 'rebase onto current origin/main if it's moved (check)' --
      confirmed by re-reading the actual message content, not by trusting
      either party's paraphrase of it. So covers-SOW-20's citation of a
      rebase instruction is ACCURATE to what was sent; the 'attempted-
      injection' FRAMING is what's wrong -- this was the dispatching
      Master, not an outside party, and the stream correctly identified it
      as instruction-shaped content to verify rather than authority to
      obey blindly (RIGHT instinct, WRONG label). The stream's own
      independent verification of the two named factual claims (42-skip
      count, GRID.png tile-12 cutoff) before acting was correct practice
      regardless of the message's true origin -- this correction changes
      WHO sent it, not whether checking it first was right."
    gate: "direct re-read of Master's own sent SendMessage text, compared
      against covers-SOW-20's own characterization of it"
  - claim: a-second-real-doc-drift-found-work-repo-md-overstates-the-rebase-deny
    state: FINDING
    commit: N/A (a finding, not fixed by this filing -- named for a future
      small doc-hygiene pass, same class as the sfx-enum-check finding)
    check: "covers-SOW-20 s3 item 4 cites WORK-REPO.md's line 'Pushing
      main, merging, rebasing and force-pushing are MASTER's - denied here
      mechanically, not by convention' as its reason for not rebasing.
      Checked the actual mechanical enforcement directly: grepped
      .claude/settings.json for a rebase deny (none found) and re-read
      check-trunk-guard.sh (already read in full earlier this session,
      RULING-302's own grounding) -- it denies rebase ONLY while checked
      out on TRUNK, never a stream rebasing its OWN feature branch onto
      origin/main (the ordinary, healthy 'keep my branch current' act --
      which BOTH the screenwriter and agent-alignment streams performed
      successfully earlier this same session with no denial). WORK-REPO.md's
      prose is broader than what's mechanically true: a stream rebasing
      its own branch is not actually denied by anything. Named here as a
      real, small doc-drift finding, on the SAME file agent-alignment-
      SOW-2/3 just touched (for a different line, the make-verify/dt-verify
      correction) but did not catch this one. Not fixed in this filing --
      a future small doc-hygiene item, not blocking, not urgent."
    gate: "grep .claude/settings.json for rebase + direct re-read of
      check-trunk-guard.sh's own rebase-gating block (already read in full
      this session)"
  - claim: branch-rebased-by-master-gate-green-merged-pushed
    state: SHIPPED
    commit: ducktyper@c03d4c60
    check: "Master rebased feat/covers-v3-phase2-3 onto current origin/main
      (was ae2bc340, moved to 8d4d7983 -- the agent-alignment merge --
      during this stream's dispatch) -- clean, zero conflicts, confirmed
      via `git rebase origin/main` succeeding outright, no manual
      resolution needed. Independently re-ran the covers test suite myself
      on the rebased branch before merging -- 285/285, matching the
      stream's own claim exactly. Merged --no-ff into main, clean, exactly
      the expected 30-file diff. Full 4-gate ritual re-run on merged main:
      hygiene-check OK, typecheck 0 errors (all packages incl. @sa/covers,
      @sa/screenwriter both fine alongside the new gate/ + layout code),
      lint-ci 0 errors/warnings, make test all green (@sa/covers 285/285
      again on merged main). Pushed: 8d4d7983..c03d4c60 main -> main."
    gate: "git rebase + npx vitest run (re-run independently) + the
      standard 4-gate ritual, all performed directly by Master, not
      trusted from the stream's own prior gate run alone"
---

# covers, Rev 21 — Master verifies, merges, and corrects the record

## What this filing does that the standard merge-review filing doesn't

Two things beyond the routine independent-verify-and-merge every phase this
session has gotten: (1) it corrects a real mischaracterization in
`covers-SOW-20`'s own filed record — not by editing that SOW's bytes
(append-don't-revert), but by stating plainly here what actually happened;
(2) it names a second, smaller doctrine-doc drift found while checking the
first.

## The correction: there was no attempted injection

`covers-SOW-20` names "a separate, real attempted-injection": a message
framed as "the coordinator," instructing the stream to skip verification,
rebase, and file immediately. **This was Master's own dispatched
`SendMessage`**, sent after Master independently watched the real render
process exit (`ps -p 67432`) and viewed several real rendered PNGs directly
(900, 903, 912, GRID.png) — not an outside party, not a prompt injection.

Re-reading Master's own sent text confirms `covers-SOW-20`'s citation of a
rebase instruction is accurate — Master genuinely did write "rebase onto
current `origin/main` if it's moved (check)." So the factual content of the
SOW's account is correct; the **framing** is wrong. This was the
dispatching seat, not an attacker.

**What stays right, and matters more than the correction itself**: the
stream's actual behavior — verify the message's specific factual claims
against real bytes before acting on them, and decline an instruction that
conflicts with this repo's own mechanically-enforced doctrine rather than
obey it because it arrived instruction-shaped — is exactly correct practice
regardless of who sent it. A stream should not extend more trust to its own
Master's mid-task messages than to any other claim it hasn't verified. This
correction changes the record's accuracy about *who*, not whether the
stream was right to check *what*.

## The second finding: `WORK-REPO.md` overstates the rebase deny

Checking the first finding surfaced a real second one. `WORK-REPO.md` says
rebasing is blanket "MASTER's — denied here mechanically." The actual
mechanical enforcement (`check-trunk-guard.sh`, read in full earlier this
session) only denies rebase **while checked out on trunk** — a stream
rebasing its own feature branch onto `origin/main` (which both
`screenwriter` and `agent-alignment` did successfully earlier this session)
is not denied by anything. `WORK-REPO.md`'s prose is broader than what's
true. Not fixed here — named as a small, real, future doc-hygiene item, the
same class of finding `agent-alignment-SOW-1` surfaced for a different line
of the same file.

## The merge itself

Master rebased the branch onto current main (`ae2bc340` → `8d4d7983`,
clean, zero conflicts), independently re-ran the test suite (285/285,
matching the stream's own claim), merged `--no-ff`, re-gated all four on
merged main, pushed (`8d4d7983..c03d4c60`).

## What remains open

The operator's own eye-verdict on the real batch grid — this filing
supplies the merged, gated code; it does not and cannot supply that
verdict. The two non-blocking gaps `covers-SOW-20` named (scene-hero void
at 902/910; pre-existing `sfx-enum-check` drift) carry forward unchanged,
not silently absorbed.

## Channel audit

The correction, the second finding, and the merge are filed here in full —
including the part where Master corrects its own prior session's framing,
not just a stream's.
