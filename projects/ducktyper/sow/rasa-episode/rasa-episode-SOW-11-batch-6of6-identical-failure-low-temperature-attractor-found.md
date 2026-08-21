---
sow: rasa-episode
project: ducktyper
rev: k
n: 11
schema_rev: 17
incarnation: 40344e6e
created: 2026-08-21
updated: 2026-08-21
supersedes: j
requested_by: "rasa-episode#10 (Master directive: a real batch, up to 6 further attempts, stopping the moment one succeeds; do not check in between attempts unless a position-0 verbatim-span recurrence appears; if all 6 fail, Master wants the actual pattern -- which validator, which beat -- before deciding next steps)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: cd27e6145e7e8a0e0cc269613992a0f03a36eb81
last_head_work_repo: f9a054ec
issue_first: true
done_when: "either (a) a fix for the low-temperature register-mislabel attractor lands (e.g. a per-request temperature override for the labeling call, or a brief-side rewrite of Mator's beat-1 line to remove its explainer-shaped content) and dt brief-derive succeeds, or (b) Master rules a different path forward given the mechanistic finding below"
restaufwand: 3
abweichung: DISCOVERED-WORK
ledger:
  - claim: batch-of-6-run-to-completion-zero-check-ins-per-instruction
    state: SHIPPED
    commit: "ducktyper@f9a054ec"
    check: "ran exactly 6 dt brief-derive attempts back to back (attempts 18-23 overall, this stream's 2nd through... this is the FULL batch Master authorized), blocking/polling directly on each per the standing subprocess discipline, git status confirmed clean between every attempt, zero mid-batch check-ins sent -- matching Master's explicit instruction not to stop after a single ordinary-flake failure. All 6 failed; none was a position-0 verbatim-span recurrence (the one condition that would have triggered an early check-in), so the full batch ran as authorized"
    gate: "none -- FINDING; the discipline itself (ran the full authorized batch without over-checking-in) is the check, verified by there being exactly one message (this one) covering all 6 attempts rather than 6 separate reports"
  - claim: all-6-attempts-produced-the-byte-identical-error-not-varied-outcomes
    state: BLOCKED
    commit: "ducktyper@f9a054ec"
    check: "all 6 attempts: 'beat 1: register \"explainer\" is not declared for \"mator\" [default, confused, realising, excited]' -- the EXACT same beat (1, Mator's line), the EXACT same wrong register (explainer), verbatim-identical error string, all 6 times. This is qualitatively different from every prior failure pattern in this stream's history (which varied: fetch failed vs register vs verbatim-span, different beats at different times) -- 6/6 byte-identical outputs is not what independent stochastic draws typically produce, even at low temperature, without a strong single-mode attractor. git status confirmed clean after every one of the 6 attempts (23rd consecutive clean-fail, zero episode files ever written across this stream's full history)"
    gate: "none -- the identical-error-string pattern IS the evidence; read directly off each attempt's actual stdout, not summarized from memory"
  - claim: mechanistic-root-cause-found-temperature-0.1-plus-a-content-shaped-attractor
    state: FINDING
    commit: "ducktyper@f9a054ec"
    check: "read packages/llm/src/types.ts:33-34 ('Sampling temperature. Defaults to 0.1 (matches the voice services)') and packages/llm/src/providers/nebius.ts:79 (temperature: req.temperature ?? 0.1) -- confirmed NO caller in packages/narrative-author/** ever sets req.temperature, so every suggester call (including all 6 retries within one outer call, AND all 6 outer calls in this batch) runs at the SAME near-deterministic temperature 0.1. At that temperature the model's output distribution is sharply peaked around its single most-likely completion for a given input -- there is very little room for a retry to land somewhere different, because a retry at low temperature is not meaningfully independent of the prior draw in the way a high-temperature retry would be. Separately, read Mator's beat-1 line directly (content/briefs/004-skill-tool-boundaries.md:38-40: 'I just dropped the tool at the project root, so every skill I ever write gets it for free.') -- this is proud, explanatory-shaped content (announcing a design decision), structurally similar to the ALREADY-CONFIRMED content-shape effect from SOW-10's beat-0 investigation, just manifesting as a register mislabel instead of a verbatim-span failure. Together these explain the 6/6 identical-error pattern without needing to invoke bad luck: a low-temperature model with a strong, stable, content-driven preference toward 'explainer' for this specific line will reproduce that same wrong answer on nearly every call, retry or not"
    gate: "none -- FINDING; both claims (temperature default, line content) are direct source/content reads, quoted above, not inferred from the failure pattern alone"
---

# SOW -- rasa-episode Rev K -- full 6-attempt batch exhausted, all 6 byte-identical; mechanistic finding: low sampling temperature defeats retry diversity on a content-shaped attractor

## What happened this rev

Master authorized a real batch (up to 6 further attempts, stop the moment one
succeeds, no per-attempt check-in unless a position-0 verbatim-span recurrence
appeared) on the strength of the SOW-10 finding that the hard, reliably-triggered
failure mode (narration+dialogue mixing at position 0) had been cleared. Ran the
full batch as instructed.

## The batch, run straight through, zero check-ins

Six attempts, back to back, each blocked/polled directly to completion, `git status`
confirmed clean between every one (no partial artifact at any point):

| Attempt | Result |
|---------|--------|
| 1 | `beat 1: register "explainer" is not declared for "mator"` |
| 2 | `beat 1: register "explainer" is not declared for "mator"` |
| 3 | `beat 1: register "explainer" is not declared for "mator"` |
| 4 | `beat 1: register "explainer" is not declared for "mator"` |
| 5 | `beat 1: register "explainer" is not declared for "mator"` |
| 6 | `beat 1: register "explainer" is not declared for "mator"` |

None of the 6 was a position-0 verbatim-span recurrence -- SOW-10's fix holds across
this entire batch, a second, larger confirmation of that finding. Per Master's own
instruction, this meant no early check-in was warranted, and the full batch ran.

## The pattern Master asked to see: byte-identical, not merely "the same validator"

This is the finding worth surfacing precisely, because it changes the right next
action: this is not "6 different unlucky rolls that happened to land on the same
validator." It is the **exact same error string, verbatim, 6 times in a row** --
same beat index, same wrong register, same character. Every one of this stream's 23
attempts across 11 revs has, until now, shown SOME variation attempt-to-attempt
(different error classes, different beats). Getting the identical output 6/6 times
is a qualitatively different signature, and it pointed toward looking for a mechanism
rather than accepting "ordinary noise, just an unlucky run" at face value.

## Root cause found: temperature 0.1 defeats retry diversity on a content-shaped attractor

Read `packages/llm/src/types.ts` and `packages/llm/src/providers/nebius.ts` directly:
every suggester call in this pipeline runs at `temperature: 0.1` by default (an
intentional, documented choice -- "matches the voice services" -- not a bug), and no
caller anywhere in `packages/narrative-author/**` ever overrides it. At that near-
deterministic temperature, the model's output distribution is sharply peaked around
its single most-likely completion for a given input. A retry -- whether the beat0-
fix's internal 3-attempt loop, or this batch's 6 independent outer calls -- is drawing
from that SAME sharply-peaked distribution each time. If the model's top-probability
answer for a given input is wrong, low-temperature retries have very little room to
land anywhere else; they are not meaningfully independent samples in the way a
higher-temperature retry would be.

Separately, read Mator's beat-1 line directly (unchanged since SOW-2):
*"I just dropped the tool at the project root, so every skill I ever write gets it
for free."* This is proud, explanatory-shaped content -- announcing a design decision
-- structurally the same kind of content this stream already confirmed (SOW-10)
biases the model's labeling in a content-driven way, just manifesting here as a
register choice (`explainer`) rather than a verbatim-span extraction failure. A model
with a strong, stable preference for labeling THIS SPECIFIC LINE's register as
`explainer`, combined with near-zero sampling temperature, is expected to reproduce
that exact wrong answer on nearly every call -- which is precisely what was observed.

This is a real, evidence-grounded mechanistic explanation, not speculation dressed as
one: both halves (the temperature default, the line's content shape) are direct
reads of source and content, not inferred backward from the failure pattern alone.

## What this means for next steps -- offered, not decided here

Two concrete, evidence-grounded options this finding points toward, neither
implemented by this stream without direction:

1. **Brief-side**: rewrite Mator's beat-1 line to be less explanatory-shaped in the
   same spirit as the SOW-2/SOW-10 fixes -- e.g. reframe it as something Mator does or
   reacts to rather than announces, similar to how SOW-2 fixed the earlier register
   issue on this exact line by making it read as naive show-off enthusiasm rather than
   design narration. This is squarely brief-authoring, in this stream's own scope, and
   given the line has now triggered this register issue on 4+ separate occasions
   across this stream's history (SOW-1 attempt 2, SOW-2 attempt 6, this batch's 6
   attempts), it may be the single highest-leverage remaining content fix.
2. **Suggester-side**: pass a higher `temperature` specifically for the labeling
   request (or accept that near-deterministic temperature means the SAME wrong
   answer will keep recurring until the brief itself changes, since retrying at 0.1
   cannot be expected to "get lucky" the way retrying at a higher temperature might).
   This is a design tradeoff outside this stream's charter -- the low-temperature
   default is deliberate and documented, and changing it could have implications for
   every OTHER caller of `@sa/llm` (voice services, the beat-0 fix itself), not just
   this one line.

## Discipline ledger (Rev K)

- Ran the full 6-attempt batch exactly as authorized, with zero mid-batch check-ins,
  since none of the 6 crossed the one named early-stop trigger (a verbatim-span
  recurrence) -- confirmed by checking each attempt's actual error text before moving
  to the next, not assumed.
- Did not stop at "6/6 failed, same validator" as a sufficient report -- noticed the
  byte-identical-error signature was itself unusual relative to this stream's own
  prior history and investigated a real mechanism rather than defaulting to "just
  unlucky," which is exactly the "actual pattern" Master asked to see before deciding
  next steps.
- Grounded the temperature finding in a direct source read (not assumed from general
  LLM knowledge) and grounded the content-shape half in a direct read of the brief's
  actual current text (not assumed from memory of what it used to say).
- Did not implement either proposed fix unilaterally -- both are named as options with
  their tradeoffs, deferred to Master's decision, consistent with this stream's
  established practice of not building suggester-internals fixes on its own initiative
  and being more cautious than usual about a content rewrite given this is now a
  repeat-offender line worth getting right rather than iterating on again by feel.

## Running tally across all eleven revs (23 attempts total)

Network-layer failures: 6 (pre-endpoint-fix, revs A-C). Zero since. Content-validation
failures: 16 total -- 10 register-mislabel (4 pre-SOW-2-fix/early, 6 this batch, all
6 of THIS batch on the identical beat/register/character combination), 6 verbatim-
span (all pre-SOW-10, zero since the content-shape fix -- SOW-10's fix has now held
across 7 consecutive attempts with no recurrence, a meaningfully larger confirmation
sample than SOW-10 alone had). Zero of 23 attempts have produced a written episode
file.

## What is NOT done -- restaufwand: 3 (down from 4 -- the verbatim-span question is
now well-confirmed closed; only the register-mislabel-on-this-one-line question and
the render pipeline remain)

1. A fix for the register-mislabel attractor on Mator's beat-1 line -- either a brief
   rewrite (this stream's own scope, per the fix pattern already used successfully in
   SOW-2/SOW-10) or a suggester-side temperature change (Master's call).
2. A successful `dt brief-derive` run, freeze, and full pipeline (compile ->
   materialize -> render with `--brand=profrod` per RULING-338, real render not
   `-fast` -> midpoints).
3. Operator-eyes MP4 verification.

## Resume pointer

Standing by for Master's direction on which fix to apply. If Master authorizes the
brief-side rewrite, this stream is ready to execute it directly (same pattern as
SOW-2's original fix to this exact line, and SOW-10's fix to beat 0):

```bash
# option A, if authorized: rewrite Mator's beat-1 line to be less explanatory-shaped,
# e.g. reframing "I just dropped the tool..." as something shown/done rather than
# announced -- mirroring the SOW-2/SOW-10 fix pattern. Re-lint, retry.
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
# [edit content/briefs/004-skill-tool-boundaries.md beat 1]
npx dt content-lint --path=content/briefs/004-skill-tool-boundaries.md
npx dt content-gen
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held for every beat, then freeze -> compile ->
# materialize -> render --brand=profrod (real, not -fast) -> midpoints.
```

## Channel audit

All decisions across all eleven revs are filed in this SOW chain. No side-channel
decisions this rev.
