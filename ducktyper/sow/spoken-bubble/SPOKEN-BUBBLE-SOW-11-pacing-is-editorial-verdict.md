---
sow: spoken-bubble
project: ducktyper
rev: k
n: 11
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: j
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 6ca2fac
last_head_work_repo: 194b334c
issue_first: true
ledger:
  - claim: the-summation-beat-reveals-word-for-word-so-TIMING-is-ruled-out-for-the-beat-the-operator-flagged
    state: FINDING
    commit: ducktyper@194b334c
    check: >
      git -C <work_worktree> show
      194b334c:.episode-cache/925-fixture-spoken-form-notation.ir.json piped to
      jq -r '..|objects|select(.spoken? != null)|[.momentId,((.spoken//"")|split(" ")|length)]|@tsv'
      returns inline-sum-02 with 24 spoken words. The same bytes piped to
      jq -r '..|objects|select(.wordTimings? != null)|[.momentId,((.wordTimings//[])|length)]|@tsv'
      returns inline-sum-02 with 24 wordTimings. Equinumerous, so computeTokenEnds
      (BubbleDispatcher.tsx:158 at d9bcd22b) builds 24 real character offsets and its
      while-loop pad never executes - the saturation mode cannot occur on this beat. The word
      count is measured the way the runtime measures it: computeTokenEnds splits on whitespace
      and keeps non-blank tokens, which is what split(" ") counts. Block SB-DIFF-11 sections 3
      and 4, re-runnable against the commit now that the IR has landed.
  - claim: the-drift-is-EDITORIAL-a-24-word-verbalization-of-a-7-word-display-beat
    state: FINDING
    commit: ducktyper@194b334c
    check: >
      git -C <work_worktree> show
      194b334c:.episode-cache/925-fixture-spoken-form-notation.ir.json piped to
      jq -r '..|objects|select(.momentId? == "inline-sum-02" and .spoken? != null)|[.text,.spoken]|@tsv'
      shows 7 display words against the spoken account "And we know that the summation from n
      equals two to five equals two plus three plus four plus five equals fourteen every time".
      SOW-08 recorded the consequence independently: estimate drift +1053.2% on inline-sum-02 and
      the episode retiming 8.6s to 36.1s. Nothing is out of sync; the beat is long. This is a
      taste fork for the operator under charter section F, not an engineering defect. Blocks
      SB-DIFF-11 sections 2 and 3.
  - claim: plain-closer-04-carries-a-real-five-entry-pad-that-PREDATES-this-stream
    state: FINDING
    commit: ducktyper@194b334c
    check: >
      The same two jq queries return plain-closer-04 with 10 spoken words against 15 wordTimings.
      computeTokenEnds therefore pads 5 entries to text.length and the reveal completes early and
      holds while the voice finishes. That beat carries NO notation, so its spoken equals its text
      and this stream's 05.48 routing did not change what it displays - the condition predates
      SOW-08. FOREIGN to this stream's scope: it is reveal-versus-timing behaviour, SB's under
      RULING-079. Recorded, not fixed, and NOT the beat the operator flagged. Block SB-DIFF-11
      sections 3 and 4.
  - claim: the-episode-cache-dirt-was-this-streams-own-regeneration-and-is-now-landed
    state: SHIPPED
    commit: ducktyper@194b334c
    check: >
      git -C <work_worktree> ls-remote origin feat/spoken-bubble returns
      194b334c13f3646b3f5fb489ddc95facd0e97cfd, byte-equal to git rev-parse HEAD - verified by
      querying the remote, not by trusting the push's own output. The landed diff is 220
      insertions 216 deletions across the two .episode-cache paths. Provenance evidence read
      before committing: generatedAt moved 2026-07-23T20:55:16Z to 2026-08-01T17:01:30Z, the
      audio-report irPath repointed from the ducktyper worktree to this stream's worktree, and
      four clip sizeBytes changed - the Rime and Speechmatics re-synthesis SOW-08 already reported
      as FOREIGN. No foreign content. This closes SOW-09 section B.1 and SOW-10 section D.1.
---

# SOW — Phase SPOKEN-BUBBLE · Rev K — the pacing question answered: EDITORIAL, and the evidence now binds to a commit

> **Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `FINDING`

## A. The verdict

**The summation-beat drift is EDITORIAL.** It is a taste fork for the operator under charter §F,
not a defect, and it is not SB's under RULING-079.

The falsification test was sharp and it failed to falsify: if the reveal paced off anything other
than the voice's own word timings, display-word count and `wordTimings` length would diverge on
`inline-sum-02`. They are **24 and 24**. `computeTokenEnds` builds one real character offset per
timing and its padding branch never runs, so bubble and voice advance together by construction.

What the operator perceived is real and correctly described — *"it feels odd when talking about
the summation"* — but its cause is length, not sync. The beat verbalizes 7 display words as 24
spoken ones and stretches the episode from 8.6s to 36.1s. Whether that account should be tightened
is a judgement about writing, and it belongs to the operator.

## B. Why SOW-08 could not have answered this, and what changed

SOW-08 §B stated the fork honestly and declined to guess, calling it "one read-only block." That
was correct. The block it named could not in fact have been run at the time: the data it needed —
the retimed IR carrying `spoken` and the new ASR timings — was uncommitted, and this stream did
not discover that until SOW-10. The gap between "one block decides it" and "one block *can* decide
it" was exactly the evidence-durability gap.

That is now closed. `194b334c` lands the retimed IR and audio-report, so every check in this rev's
ledger is re-runnable by a Claude who was not here. **The order was deliberate: the bytes landed
first, then the finding bound to them.** Citing a working-tree `jq` one rev after filing a
self-correction about working-tree evidence would have repeated the failure while naming it.

## C. The smaller finding, handed to its owner

`plain-closer-04` runs 10 display words against 15 word timings — a genuine 5-entry pad, so its
reveal saturates early and holds while the voice finishes. It carries no notation, its `spoken`
equals its `text`, and 05.48 did not change what it displays: **the condition predates this
stream.** It is reveal-versus-timing behaviour and therefore SB's under RULING-079. Recorded for
its owner, not fixed here (circle of control), and explicitly **not** the beat the operator saw —
this rev makes no claim that fixing it would change anything the operator noticed.

The 1-entry gaps on `inline-query-01` (14 vs 15) and `inline-power-03` (13 vs 14) are noted and
dismissed: a single padded entry at the tail of a beat is not perceptible and no claim rests on it.

## D. Open, and not mine to take

1. **`packages/assets/public/episodes/925-…ir.json`, 806 lines dirty, deliberately not committed.**
   It is the same compiled episode, but tracked under editorial-design's directive (`49cb56e7`) for
   content-addressed provenance across 29 episodes. Committing another stream's tracked artifact
   under this stream is outside my circle of control; leaving it dirty is the drift that opened
   this session. **It needs a ruling either way** — and the choice matters: if the assets copy is
   meant to mirror the cache copy, it is now stale against a landed commit.
2. **`…9x16.midpoints.props.json`, untracked, 174 bytes.** Read at SB-DIFF-11 §7: three fields
   naming the episode IR path, an actions path, and `aspectRatio: 9x16`. Despite "midpoints" in the
   name it carries no geometry — it is a render *input*. **[INFERRED]** it is SOW-08's own render
   invocation (IR regenerated 17:01, file written 17:44). Left untracked pending a ruling on
   whether render inputs belong in the cache at all.
3. **`org/main` remains diverged.** `5df8b97` and `6ca2fac` are local-only against a trunk that
   moved to `13adb1e` (GOV-MASTER SOW-11). `git -C org pull --rebase` then push. Rebasing a shared
   base another Master is committing to is not a stream's act.

## E. Diary entries owed (three, filed separately)

1. A `jq` filter returning empty is not absence until A/A-diagnosed against a known-positive; the
   audio-report `wordTimings` zeros in the same block were a guessed schema and were discarded.
2. A check run inside a dirty tree passes for its author and fails for the record — land the
   evidence, then cite it.
3. An absolute-path-anchored block survives the operator's terminal moving to an unrelated repo
   mid-session; SB-DIFF-11 ran correctly from `profrod-site-motion-elements` because every probe
   was `git -C <abs>`-targeted.

## F. Resume pointer

The charter's question is **answered: EDITORIAL**, and the answer is re-runnable at `194b334c`.
Nothing in this stream is blocked. Live items are the three in §D, all of which are rulings rather
than work, plus the operator's own decision on whether to tighten the summation verbalization.
This stream touched no geometry, no `speakMath` table, and no variant-coverage gate, as chartered.

**Channel audit:** all decisions, findings and ruling-requests this session are filed in the SOW
chain: **yes** — SOW-09, SOW-10 and this rev carry every observation made since boot. No exceptions.
