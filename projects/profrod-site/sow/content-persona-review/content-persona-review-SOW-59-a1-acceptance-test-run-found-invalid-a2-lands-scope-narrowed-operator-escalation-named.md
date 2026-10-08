---
sow: content-persona-review
project: profrod-site
rev: a
n: 59
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 58
status: SHIPPED
lifecycle: WORK
issue_first: false
requested_by: "the operator, live in this session: after RULING-212 Amendment A1 landed (SOW-58),
  asked 'so what now for us? are we doing another rewrite now with the new calibrated personas?'
  -- answered that A1's own acceptance test (>=8/10 reproduction of the operator's real votes)
  needed to run FIRST, before trusting the recalibration for anything. Operator approved running
  it via AskUserQuestion."
resolved_by: "self -- the acceptance test ran, failed (2/10, 5/10), Sparring was convened a
  second time before drawing conclusions from that failure, and Sparring's audit found the TEST
  itself invalid rather than confirming the gates were still broken. Implemented as RULING-212
  Amendment A2, landed org@d85eb4c; mechanism changes landed profrod-site@63a30c7."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 63a30c7
last_head_sow_repo: d85eb4c
standdown_cause: N/A
standdown_ground: "Not a handover -- normal work filing, closing this session's persona-
  validation thread."
done_when: "satisfied by this filing's own record: the acceptance test ran and its real numbers
  are on record (not hidden because they were bad); Sparring's second independent audit is filed
  and its correction to Master's own framing is preserved rather than smoothed over; RULING-212
  Amendment A2 landed and pushed to origin/main in both repos, re-verified by direct re-fetch."
restaufwand: "THE REAL NEXT STEP NEEDS THE OPERATOR'S OWN HANDS, NOT MORE AGENT WORK: per A2 s4
  item 5 / SKILL.md's rebuilt M3 section, the persona-review system's calibration control set
  cannot be honestly validated until the operator casts ~10 more compare-vote ballots where
  'current' is WITHHELD from the choice entirely (forced choice between two non-incumbent
  candidates). Until that exists, no acceptance test on this corpus can pass or fail honestly,
  and per A2's own posture, no persona finding on pack:'full' content should be trusted to
  justify a refactor beyond the advisory-only default RULING-212 s5 always required. This is
  named, not silently deferred -- the compare-vote tool (scripts/compare-vote.mjs) already
  supports building such a ballot; a future stream's task is generating 2-candidate-only ballots
  (no 'current' column) for the operator to vote on."
ledger:
  - claim: a1-acceptance-test-actually-run-not-assumed-to-pass
    state: SHIPPED
    commit: "n/a -- a real, behavioural validation run this session, no code/content changed by
      the run itself"
    check: "Built a properly blinded validation set from the 10 real votes.json entries and their
      candidate JSONs (columns anonymized to letters A/B/C, shuffled per-item with a fixed random
      seed, answer key held separately from the graded material). Spawned 20 isolated agents (2
      recalibrated personas x 10 items), each reading ONLY the persona profile and the blinded
      item, per the skill's own M2 mechanism -- no cross-contamination, no access to the answer
      key. Decoded results against the key and scored: rigor-checker matched the operator's real
      vote on 2/10, first-screen-reader on 5/10. Reported this honestly to the operator rather
      than treating the recalibration as validated by construction."
    gate: "20 real isolated Agent-tool grading passes, each returning its own reasoning; decoding
      and scoring done in Python against the real votes.json and candidate JSON bytes, this
      session"
  - claim: sparring-convened-second-time-before-drawing-conclusions
    state: SHIPPED
    commit: "org@d85eb4c (SPARRING-RESPONSE-PERSONA-VALIDATION-FAILURE-2026-08-21.md)"
    check: "Rather than accepting the 2/10 and 5/10 failure at face value, or unilaterally
      rewriting gates a third time, Master convened a fresh Sparring round with the full 20-item
      transcript and two hypothesized failure patterns, asking Sparring to verify or reject each
      independently. Sparring recomputed the vote distribution, word counts, and byte-identity of
      candidate columns directly from votes.json and the candidate JSONs -- did not accept
      Master's report as ground truth. Found: the acceptance test's own bar (>=8/10) sat BELOW
      the 9/10 no-information baseline (the operator picked 'current' 9 of 10 times, so a
      constant-current-guessing strategy beats the bar the calibrated system was held to); M2's
      correct blinding hid the dominant predictor from the graders while scoring them against
      non-blind ground truth; 2 of 10 items had byte-identical columns wrongly tie-credited as
      matches (first-screen-reader's real score on discriminable items: 3/10, not 5/10); 3 of 10
      graded an isolated CTA fragment against gates defined for a whole piece. Of Master's two
      hypothesized failure patterns, Sparring confirmed one as a real (if overstated) mechanism
      and rejected the other as a diagnosis, explicitly withholding co-sign on any further gate
      rewrite this round."
    gate: "direct read of SPARRING-RESPONSE-PERSONA-VALIDATION-FAILURE-2026-08-21.md in full by
      Master before acting on it; Sparring's own attestation section names what it verified
      (arithmetic, bytes, gate text, doctrine) and what it did not (observing the 20 grading
      passes actually execute)"
  - claim: ruling-212-amendment-a2-landed-both-repos-behaviourally-consistent
    state: SHIPPED
    commit: "org@d85eb4c (ruling amendment, conformance field updated), profrod-site@63a30c7
      (SKILL.md: scope fence to pack:\"full\" only, form-contract clause reframed to require
      external enforcement if scope ever reopens, A1's invalid acceptance test withdrawn and
      replaced with a rebuilt-test spec, operator escalation named)"
    check: "Fixed a real defect caught mid-edit: the ruling amendment's first draft duplicated the
      frontmatter 'conformance' YAML key rather than updating the existing one -- caught by
      re-reading the file before commit, not assumed clean from the edit tool's own success
      report; re-parsed the frontmatter with a real YAML parser after the fix to confirm a single
      valid key. Both pushes re-verified against origin/main by direct re-fetch after push, not
      trusted from git's own output alone. Ran make check-scripts and make lint-content on the
      profrod-site diff before commit (both clean, single-file scoped diff)."
    gate: "python3 yaml.safe_load re-parse of the ruling frontmatter after fix; git fetch + git
      log origin/main -1 + git rev-list --left-right --count in both repos after each push, this
      session"
---

# CONTENT-PERSONA-REVIEW SOW-59 — A1's own acceptance test ran and failed; Sparring's second audit found the test itself invalid; A2 lands with a narrowed scope and a named operator escalation

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat, direct act, Sparring convened twice.**

## 0 — WHY THIS FILING EXISTS

The operator asked, after `RULING-212` Amendment A1 landed (`SOW-58`): "so what now for us? are we
doing another rewrite now with the new calibrated personas?" The honest answer was not yet — A1's
own text specifies an acceptance test (recalibrated personas must reproduce ≥8 of the operator's
10 real votes) that had not been run. This filing is that test's real result, the second Sparring
round it triggered, and the amendment that resulted.

## 1 — WHAT ACTUALLY HAPPENED, IN ORDER

1. Explained to the operator why "run another rewrite pass" was premature: A1's acceptance test
   was unvalidated, and running new content through an unvalidated recalibration would repeat the
   same "trusted because it reads right" mistake at one remove. Operator approved running the
   validation first.
2. Built a properly blinded validation harness: the 10 real `votes.json` items, columns
   anonymized and shuffled per-item, answer key held separately so no grading pass could see it.
   Spawned 20 isolated agents (2 recalibrated personas × 10 items) per the skill's own M2
   mechanism. Decoded and scored against the operator's real votes.
3. **Result: `rigor-checker` matched 2/10, `first-screen-reader` matched 5/10 — both below A1's
   own ≥8/10 bar.** Reported this honestly rather than treating the recalibration as validated.
4. Rather than unilaterally diagnosing the failure or rewriting gates a third time, convened a
   fresh Sparring round with the complete transcript and two hypothesized failure patterns,
   explicitly asked for an independent read that might reject Master's own framing.
5. **Sparring found the acceptance test itself was invalid** — a bar below the no-information
   baseline (9/10 for "always guess current"), blind graders scored against non-blind ground
   truth, byte-identical columns wrongly tie-credited, and fragment-grading with whole-piece
   gates. Confirmed one of Master's two hypothesized patterns as a real (if overstated) mechanism
   and rejected the other, explicitly withholding co-sign on any further gate-text rewrite.
6. Implemented Sparring's co-signed fixes as `RULING-212` Amendment A2: scope narrowed to
   `pack: "full"` content only, A1's word-count check reframed to require external/mechanical
   enforcement rather than persona self-certification (should short-form scope ever reopen), A1's
   invalid acceptance test withdrawn and replaced with a rebuilt-test spec, and a genuine operator
   escalation named (≥10 more compare-vote ballots withholding "current," needed before any
   future acceptance test can be honestly valid).
7. Caught and fixed a real editing defect before commit: a duplicated `conformance` YAML frontmatter
   key in the ruling amendment, caught by re-reading the file rather than trusting the edit tool's
   success report; re-parsed with a real YAML library to confirm the fix.
8. Both changes landed, pushed, and re-verified against `origin/main` by direct re-fetch in both
   repos.

## 2 — WHAT IS DONE

- `org@d85eb4c`: `RULING-212` Amendment A2, `SPARRING-RESPONSE-PERSONA-VALIDATION-FAILURE-2026-08-21.md`.
- `profrod-site@63a30c7`: `.claude/skills/persona-review/SKILL.md` (scope fence, reframed form
  contract, rebuilt M3/calibration section).

## 3 — WHAT IS NOT DONE, AND WHOSE ACT IT IS

The persona-review system's calibration control set cannot be honestly rebuilt without the
operator casting real votes on ballots where "current" is withheld — this is not agent work, it is
named in `restaufwand` above and in the SKILL.md file itself as a genuine s8-class escalation.
Until it exists, no future acceptance test on this corpus's `pack: "full"` content can be validly
scored, and per A2's own posture, persona findings stay advisory-only in the stricter sense (no
score-based refactor justification), on top of `RULING-212` s5's always-standing advisory-only
fence.

## 4 — THE HONEST LEDGER FOR THIS THREAD, STATED PLAINLY

Two corpus-wide runs, roughly 110+ persona grading calls, two Sparring rounds, two ruling
amendments. One rewrite has shipped: `content/notes/hooks-beat-instructions.md`, a flip toward a
*shorter* candidate. Both amendments found real defects in the system Master built or ran, caught
by Sparring rather than by Master's own review, and both times the advisory-only fence meant
nothing incorrect shipped without the operator's own click. That is the system working as
`RULING-212` s5 designed it to — not a flattering thread, but an honest one.

## CHANNEL AUDIT

Every claim checked against real files and real command output this session: the 20 grading
passes' own returned reasoning (not summarized before scoring), the real `votes.json` bytes, a
real YAML re-parse after fixing a frontmatter defect, and both pushes re-verified against
`origin/main` by direct re-fetch. Sparring's second-round correction of Master's own framing
(the test being invalid, not just the gates) is preserved here rather than smoothed into "the
gates were still broken."

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
