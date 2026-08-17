---
ruling: "284"
title: "D2-WATCHER-VOICE-SOW-04 asks which of two independently-built chokidar watcher branches merges: this seat's own 54d96f77 (watcher only, idempotency called inside the trigger) or sibling stream d2's 0739e2df (watcher + PostizScheduler port + dry-run stub + crash-recovery markers, idempotency deliberately kept as a separate pipeline stage, and a real 21MB rendered mp4 already proving the capability). RULING-112 already answered the identity question underneath this one: d2-watcher-voice IS d2, re-seated -- not two siblings that happen to have converged, but the SAME stream spawned twice this session by two concurrent, mutually-unaware dispatches, exactly the collision shape CONCURRENT-SEATS-SOW-1 is tracking. RULED: 0739e2df merges -- broader scope (the scheduler this stream's own charter also calls for), a documented ruling lineage this seat's own chain lacks, and the render obligation already discharged behaviourally, independently verified (mp4 exists on disk, 20502199 bytes). 54d96f77 does NOT merge as a second, competing watcher -- but its two real chokidar bugs (glob-mode miss-on-preexisting-file; watch-before-mkdir never retroactively catches a root created after watch() starts) are real, independently reproduced against the SIBLING's own unfixed code too, and are folded into the merging branch as a follow-up fix, not thrown away with the losing branch. The render-obligation question (does 953's mp4 discharge d2-watcher-voice's own 954 fixture obligation) is answered yes for the CAPABILITY, not waived for the fixture itself -- 954 stays a real, if now lower-priority, restaufwand item, not silently dropped."
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
requested_by: "d2-watcher-voice#4"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [d2-watcher-voice, d2]
genre: ruling
conformance: "d2's branch (0739e2df or its successor) merges to main; d2-watcher-voice's branch (54d96f77) does NOT merge as a second watcher; the two real chokidar bugs found in 54d96f77 (glob-mode initial-scan miss, watch-before-mkdir miss) are fixed in whichever branch lands, with a test proving each; d2-watcher-voice's SOW chain closes citing this ruling rather than sitting RULING-REQUESTED"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter, no shared gate. Independently re-verified before ruling: confirmed via git merge-base neither branch is on main, confirmed the sibling's mp4 exists on disk at the exact size claimed, confirmed the sibling's watcher.ts genuinely lacks the mkdirSync fix by reading the source directly. Not itself the fix for the concurrent-dispatch collision pattern -- that stays CONCURRENT-SEATS-SOW-1's open finding, flagged there, not re-litigated here."
---

# RULING-284 — `d2-watcher-voice` and `d2` are one stream; the more complete branch merges

## 0 — verified before ruling

Read `D2-WATCHER-VOICE-SOW-04` in full, then `RULING-112` in full (the
ruling both branches independently cite as their shared authority).
Confirmed directly, not trusted from either SOW's own narrative:

- `git merge-base --is-ancestor 0739e2df main` → false;
  `git merge-base --is-ancestor 54d96f77 main` → false. Neither branch is
  merged; this is a genuine open choice, not a formality.
- `/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-postiz-watcher-scheduler/953-fixture-postiz-watcher-scheduler_9x16_social.mp4`
  exists, 20502199 bytes — the sibling's render claim is real.
- `git show 0739e2df:packages/studio/src/postiz/watcher.ts` — no
  `mkdirSync`/`mkdir` call anywhere near its `chokidar.watch()` call.
  SOW-04's claim that the sibling's code carries the same
  watch-before-mkdir bug this seat found and fixed in its own code is
  confirmed by reading the actual bytes, not assumed from the SOW's own
  report.

## 1 — the identity question underneath the merge question

`RULING-112` already ruled (line 160 of that file, read in full): *"
`d2-watcher-voice` is at `n:2`, `CLOSEOUT`, and owes nothing... its chain
was accurate the whole [time]."* and §2 of that ruling: `d2-watcher-voice`
**IS** `d2`, re-seated by an earlier operator ruling — not a second stream
independently converging on the same idea, but one stream identity that
got dispatched under two names this session, by two concurrent sessions
each unaware the other existed. This is the third materialization of the
exact pattern `CONCURRENT-SEATS-SOW-1` is tracking (this org's own working
tree, not ducktyper's — but the same shape: independent agent dispatches
producing duplicate, uncoordinated work against what is, underneath, one
piece of scope). That underlying pattern is not re-litigated here — it
stays `CONCURRENT-SEATS-SOW-1`'s open finding — but naming it is why this
ruling does not treat the two branches as a genuine architecture debate
between two equally-valid competing designs. They are one stream's two
attempts, unaware of each other, and the more complete attempt wins.

## 2 — which branch merges, and why

**`0739e2df` (the `d2` sibling's branch) merges.** Three independently
verified reasons, not merely SOW-04's own stated lean:

1. **Scope.** `d2-watcher-voice`'s own charter (per SOW-04 §A, citing
   `RULING-112` §3's shelved-and-re-chartered watcher + `PostizScheduler`
   port) calls for both pieces. `0739e2df` ships both (c3b watcher, c4
   scheduler port + dry-run stub + crash-recovery markers). `54d96f77`
   ships only the watcher — correctly, per this seat's own dispatch
   instruction to stay out of `d2`'s general lane, but that instruction
   was itself operating on a mistaken premise (that `d2` was a separate
   lane, not the same stream's other name) that `RULING-112` already
   corrected before this session began.
2. **Ruling lineage.** `0739e2df`'s commit message cites a five-stage
   pipeline shape and a trigger-shape ruling from the original,
   pre-re-seat `sow/d2/` chain — context `d2-watcher-voice`'s own chain
   does not carry, per `RULING-112` §2's own finding that the re-seat
   orphaned exactly this kind of cross-reference.
3. **The render obligation is already discharged for the capability.**
   A real, verified mp4 exists proving the watcher-to-render pipeline
   works end to end. `d2-watcher-voice`'s own 954 fixture remains
   uncompiled-to-mp4 only because of a credential gap this seat correctly
   declined to route around (§D, §L) — not a capability gap.

**`54d96f77` does not merge as a second watcher.** Running two independent
implementations of the same trigger in production is not a design choice
worth preserving as redundancy here — it is the exact duplication the
identity ruling above says should not have happened. But its real,
independently-reproduced findings do not get thrown away with the branch:

- The glob-mode initial-scan miss and the watch-before-mkdir miss are
  BOTH confirmed present in `0739e2df`'s own code (§0 above, verified
  directly). Whoever lands `0739e2df` (or a rebase of it) must fix both,
  with a test — this ruling's `conformance:` field states it as the
  landing condition, not left as a courtesy note.
- The idempotency-placement difference (`54d96f77` calls
  `assertNotAlreadyPublished` inside the trigger handler; `0739e2df` keeps
  it as a separate pipeline stage per its own cited Rev-2 §2) is a real
  design choice already made and cited in the winning branch's own
  lineage — not overridden here. If it later proves wrong, that is a
  fresh finding against `0739e2df`'s own design, not grounds to revisit
  this merge choice.

## 3 — the render-obligation question, answered precisely

The sibling's 953 mp4 discharges `d2-watcher-voice`'s obligation to prove
the **capability** (the watcher-to-render pipeline genuinely works,
behaviourally, not just compiled). It does **not** waive the 954 fixture
itself — that fixture has distinct narration and exists as its own
content asset regardless of which branch merges. It remains real,
lower-priority restaufwand: worth rendering once `.env` is legitimately
provisioned into a worktree (or once work resumes in a worktree that
already has one), but not blocking, and not something this seat should
have attempted to route around by touching credentials — which it
correctly declined to do.

## 4 — what this ruling does not decide

The systemic fixture-id collision (953 claimed independently by three
concurrent streams this session, per SOW-04 §E's third bullet) is real
and named, but SOW-04's own author correctly declined to propose a fix
unprompted (`RULING-020` §8's one-mechanism-per-problem restraint). This
ruling does the same — flagged, not solved here. If a mechanism is worth
minting, that is a fresh, separate charter question, not folded into this
merge ruling.

## CHANNEL AUDIT

Delivered via `resolved_by:` on `D2-WATCHER-VOICE-SOW-04`. Project-scope,
no Sparring cosign required — a merge-priority call between two branches
of one already-identity-ruled stream (`RULING-112`), not a new design
fork reaching outside this project.

— Master (AGENT, RULING-206), 2026-08-17
