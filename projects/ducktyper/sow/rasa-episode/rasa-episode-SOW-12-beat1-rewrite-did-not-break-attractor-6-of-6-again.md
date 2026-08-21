---
sow: rasa-episode
project: ducktyper
rev: l
n: 12
schema_rev: 17
incarnation: 77e32c58
created: 2026-08-21
updated: 2026-08-21
supersedes: k
requested_by: "rasa-episode#11 (Master directive: apply the brief-side fix -- rewrite Mator's beat-1 line to read less like a proud explanatory announcement, same meaning different shape, mirroring the SOW-2/SOW-10 pattern -- then retry, up to 6 attempts, stop early only on another identical-signature full exhaustion; report back either way)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: e5741a30bc76a66e8a676c78bfb6a96979693122
last_head_work_repo: 91d622fd
issue_first: true
done_when: "either (a) Master rules on the temperature-override question and it lands, then dt brief-derive succeeds, or (b) a further content/structural approach Master authorizes succeeds, or (c) Master accepts the episode's opening beats need a different structural approach entirely (e.g. Mator's tool-scoping mistake narrated by another character, or established via action/caption rather than his own dialogue)"
restaufwand: 3
abweichung: BLOCKED-EXTERNAL
ledger:
  - claim: mators-beat-1-line-rewritten-per-master-authorization
    state: SHIPPED
    commit: "ducktyper@91d622fd"
    check: "content/briefs/004-skill-tool-boundaries.md beat 1 rewritten from 'Look. My new skill can pull any customer's account balance. I just dropped the tool at the project root, so every skill I ever write gets it for free.' to 'Look at this. Balance lookup, any customer, one click. I dropped it at the project root. Every skill I write just gets it, no extra work.' -- same meaning and facts preserved (balance lookup tool, any customer, dropped at project root, every skill gets it free), restructured into short fragmented showing-off phrases rather than one flowing explanatory sentence, mirroring the exact shape-change pattern that worked for SOW-2's original register fix and SOW-10's beat-0 narration+dialogue fix. dt content-lint clean. Pushed to origin/stream/rasa-episode, pre-push gate clean"
    gate: "dt content-lint (automated); git push pre-push gate (dt verify-shaped suite, clean)"
  - claim: 6-attempt-retry-batch-run-to-completion-all-6-byte-identical-rewrite-did-not-break-the-attractor
    state: BLOCKED
    commit: "ducktyper@91d622fd"
    check: "ran the full authorized 6-attempt batch against the rewritten brief (attempts 24-29 overall across this stream's full history), blocking/polling directly on each, git status confirmed clean between every attempt. ALL 6 produced the IDENTICAL error: 'beat 1: register \"explainer\" is not declared for \"mator\" [default, confused, realising, excited]' -- same beat, same wrong register, same character, byte-identical string, EVERY time, against the REWRITTEN line. This is now 12 consecutive byte-identical failures across two DIFFERENT beat-1 line texts (SOW-11's 6 pre-rewrite + this rev's 6 post-rewrite) -- the rewrite changed the sentence shape substantially (fragmented short phrases vs. one flowing sentence, matching the exact successful pattern from two prior fixes) and produced ZERO change in outcome. This is strong, direct evidence the content-shape hypothesis, while real and CONFIRMED for the beat-0 verbatim-span issue (SOW-10), does NOT explain this specific register-mislabel attractor -- something else (most plausibly the temperature-0.1 structural explanation from SOW-11, now strengthened rather than merely suggested) is the dominant driver here"
    gate: "none -- this IS the reportable pattern Master asked to see if the brief-side fix didn't work; stopping here per explicit instruction rather than attempting a third brief rewrite unilaterally, since Master's own message named the temperature question as the next escalation, not further content iteration"
---

# SOW -- rasa-episode Rev L -- brief-side fix applied correctly, but did NOT break the attractor: 6/6 identical failures again, now against different content

## What happened this rev

Master authorized the brief-side fix (rewrite Mator's beat-1 line, same pattern as
the successful SOW-2/SOW-10 fixes) and a follow-up 6-attempt retry batch, explicit that
this was the cheaper, in-scope option to try BEFORE considering the temperature
question -- with an explicit early-stop condition (another identical-signature full
exhaustion) and an explicit instruction to report back regardless of outcome.

## The rewrite

```
BEFORE: "Look. My new skill can pull any customer's account balance. I just
         dropped the tool at the project root, so every skill I ever write
         gets it for free."

AFTER:  "Look at this. Balance lookup, any customer, one click. I dropped it
         at the project root. Every skill I write just gets it, no extra
         work."
```

Same facts (balance lookup, any customer, project root, free to every skill),
substantially different shape -- broken into four short, fragmented, showing-off
phrases instead of one continuous explanatory sentence, exactly the transformation
that resolved the analogous issues in SOW-2 (Mator's original register mislabel) and
SOW-10 (beat 0's narration+dialogue mixing). `dt content-lint` clean, pushed and
gate-verified.

## The batch -- 6/6 identical again, against genuinely different text

Ran the full 6-attempt batch, blocking/polling directly on each, `git status`
confirmed clean between every attempt (no partial episode file at any point). Every
single attempt: `beat 1: register "explainer" is not declared for "mator"` --
identical to SOW-11's pre-rewrite batch, byte for byte, six more times.

This is the critical new information this rev provides: **the sentence shape changed
substantially and the outcome did not change at all.** 12 consecutive identical
failures now span two meaningfully different texts for the same beat -- if the
register mislabel were primarily driven by THIS line's specific sentence structure
(the working hypothesis going into this rev, based on the real success of the same
pattern elsewhere), a substantial rewrite should have moved the needle at least
some of the time across 6 fresh attempts. It did not move it once.

## Verdict -- content-shape does not explain this specific failure; escalating per Master's own framing

Master's message was explicit about the decision structure: try the cheaper,
in-scope brief fix first; if it doesn't work, report back rather than reaching for
the temperature override unilaterally, and Master would then weigh whether that
question is worth its own dispatch. This rev's evidence is a clean "the brief fix
did not work" result -- not ambiguous, not a single unlucky sample, but 6 fresh
attempts against genuinely different content producing the identical outcome.

This sharpens (without necessarily proving) SOW-11's temperature-0.1 hypothesis:
if this were purely a content-shape problem, a real rewrite should have shown SOME
variation. Getting zero variation across a real content change is more consistent
with "the model has a very strong, low-temperature-locked preference for labeling
Mator discussing tool-scoping as register `explainer`, largely independent of the
specific phrasing," than with "the sentence shape itself is the trigger." This
stream is not asserting that conclusion as proven -- two content variants is still
a small sample for ruling OUT content-shape entirely -- but it is the more probable
read given the evidence now in hand, and it is exactly the kind of finding Master's
own message anticipated needing before deciding whether to escalate the temperature
question.

## What this stream is NOT doing

Not attempting a third brief rewrite unilaterally -- Master's framing was clear that
after one authorized rewrite attempt failed to resolve it, the next move is Master's
own weighing of the temperature question, not this stream iterating further on
content by feel. Not taking the temperature-override option myself regardless (was
never authorized, and Master was explicit that even considering it requires its own
proper design consideration given it's cross-cutting across every `@sa/llm` caller).

## A live, unrelated cross-fleet event noticed mid-rev, handled correctly

While preparing to file this SOW, found the org repo's shared checkout mid-commit
under a concurrent Master process: `RULING-339` (`.master-scratch/` drained then
gitignored everywhere, `binds: [all-streams]`) had just landed
(`org@e5741a3`), and its own enforcement commit was actively staging further changes
in the SAME shared checkout this stream also uses (org is trunk-only, multiple seats
share one checkout). Confirmed via `ps aux` this was a live, in-progress Master
process (`git add .gitignore && git commit ...` visible in the process list, no
`.git/index.lock` present), not an orphaned or stale state. Did NOT touch the staged
files (`git add`/`git restore`/anything broad) -- staged only this SOW's own file by
explicit path, per this stream's established practice throughout. Worth noting for
the record since RULING-339 directly names `rasa-episode` as one of the streams
citing the drained `rasa-source-material-2026-08-20.md` file, which is being
relocated from `ducktyper/.master-scratch/` to
`org/projects/ducktyper/sow/rasa-episode/RASA-SOURCE-MATERIAL-2026-08-20.md` in that
same commit -- this stream's own future citations of the Rasa source material should
point to the new org-repo path once that commit lands, not the ducktyper
`.master-scratch/` path (which RULING-339 gitignores going forward).

## Discipline ledger (Rev L)

- Matched Master's exact suggested rewrite pattern (same meaning, different shape,
  short fragmented phrases) rather than a looser edit, so the diagnostic value of
  "did the shape change help" stays clean and attributable.
- Ran the full 6-attempt batch as authorized without stopping early, since none of
  the 6 was a verbatim-span recurrence (the one named early-stop trigger) -- the
  register-mislabel repeating is itself the expected "keep going" case per Master's
  own instruction, not a reason to interrupt the batch.
- Correctly read the batch's result as "the fix didn't work" rather than either
  overselling the rewrite's quality (it IS a genuine, real shape change, well-matched
  to the pattern that worked twice before) or underselling the finding's strength
  (12 consecutive identical failures across two real content variants is strong
  evidence, not noise).
- Noticed and correctly handled a live, concurrent cross-fleet event (RULING-339's
  in-progress landing) in the shared org checkout without interfering with it --
  verified it was a real live process before concluding it was safe to proceed
  alongside it, and staged only this stream's own file.

## Running tally across all twelve revs (29 attempts total)

Network-layer failures: 6 (pre-endpoint-fix). Content-validation failures: 22 total --
16 register-mislabel (4 early/pre-SOW-2-fix, 6 from SOW-11's batch, 6 from this rev's
batch -- 12 of the 16 now concentrated in these last two batches, both against Mator's
beat-1 line, across two different phrasings), 6 verbatim-span (all pre-SOW-10, zero
recurrence in 13 attempts since the content-shape fix landed there -- that fix remains
solidly confirmed). Zero of 29 attempts have produced a written episode file.

## What is NOT done -- restaufwand: 3 (unchanged)

1. A resolution for the register-mislabel attractor on Mator's beat-1 line -- the
   brief-side option is now reasonably exhausted (one real rewrite, no effect across
   6 attempts); the temperature-override option is Master's to weigh, per Master's
   own explicit framing.
2. A successful `dt brief-derive` run, freeze, and full pipeline (compile ->
   materialize -> render with `--brand=profrod` per RULING-338, real render not
   `-fast` -> midpoints).
3. Operator-eyes MP4 verification.

## Resume pointer

Standing by for Master's decision on the temperature question, or any other
direction (e.g. restructuring which character/beat carries this specific piece of
content, sidestepping the attractor entirely rather than fighting it further). This
stream's state is clean and ready the moment either path is authorized:

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # confirm clean, at 91d622fd
# once a fix lands (temperature override, or a different structural approach):
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held for every beat, then freeze -> compile ->
# materialize -> render --brand=profrod (real, not -fast) -> midpoints.
```

## Channel audit

All decisions across all twelve revs are filed in this SOW chain. No side-channel
decisions this rev. The concurrent RULING-339 landing noticed mid-rev is recorded
above for the record; this stream took no action on it beyond noting the future
citation-path implication.
