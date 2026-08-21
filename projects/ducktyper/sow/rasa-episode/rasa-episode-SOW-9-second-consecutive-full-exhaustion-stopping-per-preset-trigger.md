---
sow: rasa-episode
project: ducktyper
rev: i
n: 9
schema_rev: 17
incarnation: 96071a8d
created: 2026-08-21
updated: 2026-08-21
supersedes: h
requested_by: "rasa-episode#8 (Master directive: one fresh outer-call retry authorized, giving the 3-attempt internal retry a new independent draw; explicit pre-stated condition that a SECOND consecutive full exhaustion is a real signal worth a closer look at the actual failure rate, and is the stop-and-report trigger)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 82fe26eafe35804b964dfe9095097415bb969ce3
last_head_work_repo: ebd95c06
issue_first: true
done_when: "dt brief-derive --brief=004-skill-tool-boundaries --target=episode succeeds -> episode frozen by commit -> compile/materialize/render (--brand=profrod per RULING-338) all exit 0 -> $SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/*.mp4 exists, ffprobe-valid"
restaufwand: 5
abweichung: BLOCKED-EXTERNAL
ledger:
  - claim: second-consecutive-full-exhaustion-confirmed-stopping-per-preset-trigger
    state: BLOCKED
    commit: "ducktyper@ebd95c06"
    check: "one fresh dt brief-derive outer-call retry (16th attempt this stream overall, 2nd against the deployed narrative-author-beat0-fix, a genuinely independent draw -- no code or content changed since the prior attempt, git status confirmed clean and HEAD unchanged at ebd95c06 before this retry): IDENTICAL failure -- 'beat 0: spokenText is not a verbatim span of the writer's paragraph', all 3 internal retry attempts exhausted again. This is the SECOND CONSECUTIVE full exhaustion post-fix, the exact condition Master pre-stated as the stop-and-report trigger ('If it fails the SAME way a second time in a row: stop and report -- two consecutive full exhaustions would be a real signal worth a closer look at the actual failure rate, not something to keep retrying past'). git status confirmed clean immediately after (no partial episode file, 16th consecutive clean-fail across all 9 revs of this stream)"
    gate: "none -- this IS the reportable pattern Master asked to be told about; stopping here per explicit instruction rather than retrying a third time unilaterally"
---

# SOW -- rasa-episode Rev I -- second consecutive full exhaustion post-fix; stopping per Master's own pre-set trigger

## What happened this rev

Master accepted Rev H's single post-fix failure as ordinary variance (roughly
consistent with the fix's own honestly-disclosed ~2/5 real-sample rescue rate) and
authorized exactly one more fresh outer-call retry -- a new independent draw against
the already-deployed, already-verified-correct fix, no code or brief change -- with an
explicit, precise stop condition stated in advance: a second consecutive full
exhaustion (all 3 internal retry attempts missing again, back to back) would itself be
the reportable signal, not something to keep retrying past.

## The retry

Confirmed clean, unchanged state immediately before retrying (`git status` clean,
`HEAD` still at `ebd95c06`, the same tip Rev H's attempt ran against) -- this really
was a fresh, independent draw against the identical fixed code and identical brief
content, not a retry against something that had silently drifted.

Result: `beat 0: spokenText is not a verbatim span of the writer's paragraph` --
identical failure shape to Rev H's attempt. This is the fix's own designed give-up
behavior firing a second consecutive time: 3 internal model calls, all apparently
unlucky, surfacing the real validator error rather than a synthesized one (same
confirmation as Rev H, re-verified rather than assumed to still hold).

`git status` confirmed clean immediately after -- no partial episode file. 16th
consecutive clean-fail across all 9 revs of this stream; 2nd consecutive full
exhaustion of the post-fix retry mechanism specifically.

## Stopping here, per Master's own pre-stated condition

Master's authorization was explicit and bounded to exactly this outcome: two
consecutive full exhaustions is itself the signal to stop and report, not a data point
to retry past. This SOW does that -- no further attempt was made after this result.

## What this pattern is worth naming plainly, without over-claiming a specific number

Two consecutive full exhaustions (6 total internal model calls across both outer
calls, all 6 apparently missing the verbatim-span check on beat 0) is a real,
noteworthy data point, but this stream is deliberately NOT computing a precise implied
per-attempt failure rate from it -- 2 outer-call samples is too small to responsibly
back out a rate more precise than "meaningfully above whatever the fix's own live-
traffic evidence characterized as normal," and doing the arithmetic anyway would
overstate this stream's evidentiary basis. What IS a fair, evidence-grounded statement:
if the fix's own ~2/5-samples-needed-a-rescue figure reflects the true underlying
per-attempt miss rate reasonably well, back-to-back TOTAL exhaustion of independent
3-attempt outer calls is a less likely outcome than what this stream just observed
twice in a row -- worth Master's own closer look at the real rate (as Master's own
message already anticipated), not this stream re-deriving statistics from an n=2
sample.

## Discipline ledger (Rev I)

- Verified the retry was genuinely independent (clean state, unchanged HEAD) before
  running it, rather than assuming continuity from the prior rev.
- Stopped exactly at the pre-stated trigger rather than either stopping early (Rev H's
  single failure, which Master correctly read as not yet the signal) or continuing
  past it looking for a third data point unilaterally.
- Declined to compute a precise failure-rate estimate from an n=2 sample, naming that
  restraint explicitly rather than presenting a number that would overstate this
  stream's actual evidentiary basis.
- Confirmed `git status` clean, maintaining the same no-partial-artifact verification
  discipline as every prior attempt in this chain (16 for 16 now).

## Running tally across all nine revs (16 attempts total)

Network-layer failures: 6 (all pre-Nebius-endpoint-fix, revs A-C). Zero since. Content-
validation failures reaching a real model response: 9 total -- 3 register-mislabel
(all fixed, non-reproducing since SOW-2's rewrite), 6 verbatim-span (SOW-2 attempt 8,
SOW-4 attempt 11, SOW-5's punctuation-fix retry, SOW-6's reorder retry, SOW-8's
post-suggester-fix retry, this rev's second post-fix retry), every single one landing
on whatever occupied beat/position 0 at the time of that attempt. Zero of 16 attempts
have produced a written episode file.

## What is NOT done -- restaufwand: 5 (unchanged)

1. A successful `dt brief-derive` run.
2. Freeze the resulting episode by committing.
3. `dt episode-compile` -> `dt episode-materialize` -> `dt episode-render
   --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod`.
4. `dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16`.
5. Operator-eyes MP4 verification.

## Resume pointer

Standing by for Master's own closer look at the real failure rate, per Master's own
framing of this exact outcome. This stream's state is unchanged and ready the moment
either (a) a further fix lands (e.g. a larger `maxAttempts`, or a structural change
such as never letting position 0 be a spoken beat at all), or (b) Master judges the
existing fix's real rescue rate is good enough that a further bounded retry batch is
still the right move despite these two data points:

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # confirm still clean, at ebd95c06 (or rebased, if a further fix lands)
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held for every beat, then freeze -> compile ->
# materialize -> render (--brand=profrod, real render not -fast) -> midpoints,
# exactly as staged in every prior rev's resume pointer.
```

## Channel audit

All decisions across all nine revs are filed in this SOW chain. No side-channel
decisions this rev.
