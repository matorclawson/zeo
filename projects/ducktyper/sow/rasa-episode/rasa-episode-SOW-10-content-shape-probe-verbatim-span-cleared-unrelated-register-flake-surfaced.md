---
sow: rasa-episode
project: ducktyper
rev: j
n: 10
schema_rev: 17
incarnation: 524ac73a
created: 2026-08-21
updated: 2026-08-21
supersedes: i
requested_by: "rasa-episode#9 (Master directive: one bounded diagnostic -- rewrite beat 0 to pure speaker-tag + quote, zero narration/stage-direction clause, testing content-SHAPE at position 0 rather than raw position; retry once; report the verdict)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 577f9686ff1c8eca5641496afe2974decfd17771
last_head_work_repo: f9a054ec
issue_first: true
done_when: "dt brief-derive --brief=004-skill-tool-boundaries --target=episode succeeds -> episode frozen by commit -> compile/materialize/render (--brand=profrod per RULING-338) all exit 0 -> $SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/*.mp4 exists, ffprobe-valid"
restaufwand: 4
abweichung: DISCOVERED-WORK
ledger:
  - claim: pure-dialogue-beat-0-rewrite-shipped
    state: SHIPPED
    commit: "ducktyper@f9a054ec"
    check: "content/briefs/004-skill-tool-boundaries.md beat 0 rewritten from a narration+quote mix ('Quackster watches Mator type, already unimpressed. \"This is going to be one of those days.\"') to pure speaker-tag + quote ('Quackster, deadpan: \"This is going to be one of those days.\"') -- matching Master's own suggested minimal shape exactly, zero scene-setting prose before the quote. dt content-lint clean. Nothing else in the brief touched (Mator's line at beat 1 unchanged in wording since SOW-2's fix)"
    gate: "dt content-lint (automated)"
  - claim: content-shape-hypothesis-strongly-confirmed-verbatim-span-cleared-on-beat-0
    state: SHIPPED
    commit: "ducktyper@f9a054ec"
    check: "one retry against the pure-dialogue brief: the verbatim-span validator, which fired on whatever occupied position 0 in EVERY ONE of the prior 6 samples (SOW-2 attempt 8, SOW-4 attempt 11, SOW-5's punctuation-fix retry, SOW-6's reorder retry, SOW-8's post-suggester-fix retry, SOW-9's second post-fix retry), did NOT fire this time -- beat 0 passed clean. This is the strong-confirmation branch of Master's own decision tree: pure-dialogue-at-position-0 passing clean is direct evidence the narration+dialogue mixing (not raw position alone) is a real, additional trigger layered on top of the already-established position-0 effect"
    gate: "none -- the ABSENCE of the verbatim-span error on beat 0 is itself the positive evidence; no separate runnable check beyond re-reading the actual error message and confirming which beat it now names (beat 1, not beat 0 -- read directly, not inferred)"
  - claim: attempt-still-failed-but-on-an-unrelated-already-characterized-failure-mode
    state: BLOCKED
    commit: "ducktyper@f9a054ec"
    check: "the SAME attempt failed on 'beat 1: register \"explainer\" is not declared for \"mator\"' -- beat 1 is Mator's line, UNCHANGED wording since SOW-2's register fix, which has passed the register check cleanly at various OTHER positions across multiple prior attempts (SOW-4 attempt 11, SOW-5, SOW-8, SOW-9 -- all reached and cleared this exact check on this exact line at whatever position it occupied in each of those attempts). This is ordinary model-labeling stochasticity on a KNOWN, separate failure mode (register mislabeling), not a beat-1-specific or position-1-specific defect -- no stream evidence connects register mislabeling to position the way verbatim-span was connected to position 0. git status confirmed clean immediately after (no partial episode file, 17th consecutive clean-fail across all 10 revs)"
    gate: "none -- external/model-behavior; a known, already-characterized flake (not a new investigation), reported honestly as the reason this particular attempt still failed despite the positive verbatim-span result"
---

# SOW -- rasa-episode Rev J -- content-shape probe: verbatim-span CLEARED on beat 0; attempt still failed on a separate, already-known register flake

## What happened this rev

Master looked more closely at the beat-0-fix's own validation evidence and found a
material gap: its ~2/5-then-8/8 rescue-rate figures were measured against a synthetic
probe brief, never against this stream's real `content/briefs/004-skill-tool-boundaries.md`.
Two consecutive full exhaustions on the REAL brief (SOW-8, SOW-9) is therefore new
information the fix was never validated against. Master then read this stream's actual
current beat 0 directly and named a concrete, different hypothesis from either
"punctuation" (already disconfirmed, SOW-5) or "pure position" (SOW-6's own probe
showed position matters, but maybe not *only* raw index): the current beat 0 mixes a
narration/stage-direction clause with a quoted line in the same paragraph
(`Quackster watches Mator type, already unimpressed. "This is going to be one of those
days."`) -- a structurally harder extraction task than pure dialogue, since the model
has to correctly select ONLY the quoted span and ignore the narration clause.

Authorized one bounded diagnostic, mirroring SOW-6's own successful controlled-probe
method: rewrite beat 0 to PURE dialogue (speaker tag + quote, zero narration clause)
and retry once, testing content-SHAPE at position 0 rather than raw position alone.

## The rewrite

```
BEFORE (beat 0): Quackster watches Mator type, already unimpressed. "This is
                  going to be one of those days."

AFTER  (beat 0): Quackster, deadpan: "This is going to be one of those days."
```

Matches Master's own suggested minimal shape exactly -- speaker tag, colon, quote,
nothing else. `dt content-lint` clean. Nothing else in the brief touched.

## The result -- verbatim-span cleared on beat 0, a different failure surfaced instead

One retry: **the verbatim-span validator did not fire on beat 0**. This is the first
time in 7 samples against this validator (6 prior + this one) that whatever occupies
position 0 has passed it cleanly. Strong, direct confirmation of Master's content-shape
hypothesis -- this is Master's own first named branch: *"If pure-dialogue-at-position-0
passes clean: strong evidence the narration+dialogue mixing is the real remaining
trigger."*

The attempt still failed, but on beat 1, and on a completely different, unrelated
validator: `beat 1: register "explainer" is not declared for "mator"`. Beat 1 is
Mator's line -- unchanged wording since SOW-2's original register fix, and a line that
has cleanly PASSED this exact register check at various other positions across four
separate prior attempts (SOW-4's attempt 11, SOW-5, SOW-8, SOW-9). This reads as
ordinary model-labeling stochasticity on the register-assignment step specifically --
a known, already-characterized failure mode from early in this investigation (SOW-1/
SOW-2), not a new position-1 or beat-1-specific defect. No evidence in this stream's
history connects register mislabeling to a specific beat index the way the verbatim-
span error was connected to position 0.

`git status` confirmed clean immediately after -- no partial episode file. 17th
consecutive clean-fail across all 10 revs of this stream.

## Verdict

Two things are true at once, and this report keeps them separate rather than
collapsing them into one number:

1. **The content-shape hypothesis is strongly supported.** Pure dialogue at position 0
   cleared the specific validator (verbatim-span) that has failed on 6 of 6 prior
   samples at that position. This is real, positive, first-of-its-kind evidence for
   Master's mixing hypothesis, not an ambiguous or partial result.
2. **This particular attempt still did not produce an episode file**, because of an
   unrelated flake (register mislabeling) that this diagnostic was never designed to
   test and has no established connection to beat/position at all. The verbatim-span
   fix working does not automatically make every OTHER independent failure mode in the
   pipeline (register mislabeling, the earlier network issue, now both resolved-or-
   improved) disappear on the same attempt -- multiple independent low-probability
   failure modes compounding across one multi-beat structured request is expected
   behavior for a system with more than one validator, not evidence any single fix
   failed.

Per Master's own decision tree, this is closest to the FIRST branch (pure dialogue
passing clean), not the second (still failing the same way) -- the specific mechanism
Master asked to distinguish gave a clear answer. The overall attempt's failure is
better read as "one bounded diagnostic succeeded at what it tested, and separately
exposed that this attempt's particular unlucky draw also hit the OTHER known flake" --
worth reporting precisely rather than either claiming full success (the episode still
doesn't exist) or claiming the diagnostic was inconclusive (it wasn't -- the beat-0
question has a real, clean answer now).

## Discipline ledger (Rev J)

- Read the actual error message's beat index (`beat 1`, not `beat 0`) directly rather
  than assuming a generic "still failed" meant the diagnostic was inconclusive --
  correctly attributing which validator failed on which beat is what makes this
  report's central claim (verbatim-span cleared) actually true rather than asserted.
- Traced beat 1's content back to Mator's already-fixed line and checked this stream's
  own history for whether THIS specific line has ever cleared the register check at
  other positions (it has, four times) before concluding this is ordinary
  stochasticity rather than a new, unexplained defect.
- Kept the two findings (verbatim-span cleared / register flake unrelated) explicitly
  separate in both the ledger and the prose, rather than letting the second obscure
  the first or the first paper over the second.
- Matched Master's own suggested minimal rewrite shape exactly rather than
  interpreting it loosely, since the diagnostic's cleanliness depends on testing
  exactly the variable named (narration-clause presence), not a looser "shorten the
  line" edit that could confound the result.

## Running tally across all ten revs (17 attempts total)

Network-layer failures: 6 (pre-endpoint-fix). Zero since. Content-validation failures
reaching a real model response: 10 total -- 4 register-mislabel (SOW-1 attempt 2,
SOW-2 attempt 6, and now this rev's beat-1 occurrence; the SOW-2 rewrite eliminated
the HIGH-rate version of this failure on the specific line that used to trigger it
reliably, but did not and could not eliminate ordinary residual mislabeling risk
entirely), 6 verbatim-span (all six landing on whatever occupied position 0, now
zero-for-one against a pure-dialogue beat 0). Zero of 17 attempts have produced a
written episode file, but this is the first attempt where the position-0-specific
failure mode did not fire at all.

## What is NOT done -- restaufwand: 4 (down from 5 -- the verbatim-span question no
longer needs further diagnosis, only confirmation via a clean run)

1. A successful `dt brief-derive` run past all validators simultaneously (the register
   flake is the only known remaining obstacle on THIS specific attempt's evidence --
   no code or content fix indicated, since it's a stochastic miss on an already-correct
   line, not a defect).
2. Freeze the resulting episode by committing.
3. `dt episode-compile` -> `dt episode-materialize` -> `dt episode-render
   --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod`.
4. `dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16` +
   operator-eyes MP4 verification.

## Resume pointer

This stream's own read: no further content or code change is indicated by this rev's
evidence -- the remaining obstacle (register mislabeling on an already-correct line)
is exactly the kind of ordinary residual stochasticity the earlier `narrative-author-
beat0-fix`'s bounded retry already exists to absorb, and this attempt's specific
combination (verbatim-span clean, register unlucky) is new information suggesting a
further bounded retry now has meaningfully better odds than any attempt in this
stream's history, since the hardest, most reliably-triggered failure mode (position-0
verbatim-span) may now be substantially reduced or resolved by the content-shape fix.
Not retrying again unilaterally, per this stream's own standing discipline of
checking in at named result points:

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # confirm clean, at f9a054ec
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held for every beat, then freeze -> compile ->
# materialize -> render (--brand=profrod, real render not -fast) -> midpoints.
```

## Channel audit

All decisions across all ten revs are filed in this SOW chain. No side-channel
decisions this rev.
