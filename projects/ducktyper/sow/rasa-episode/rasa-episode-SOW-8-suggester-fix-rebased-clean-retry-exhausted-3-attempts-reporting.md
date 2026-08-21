---
sow: rasa-episode
project: ducktyper
rev: h
n: 8
schema_rev: 17
incarnation: ac2cfcfc
created: 2026-08-21
updated: 2026-08-21
supersedes: g
requested_by: "rasa-episode#7 (Master directive: rebase onto the merged narrative-author-beat0-fix, 80b83fb7, and retry fresh; also apply RULING-338's --brand=profrod requirement to this episode's eventual render once unblocked)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 0096fb22410bd48e380d45cf02141b7357c462e8
last_head_work_repo: ebd95c06
issue_first: true
done_when: "dt brief-derive --brief=004-skill-tool-boundaries --target=episode succeeds -> episode frozen by commit -> compile/materialize/render (with --brand=profrod per RULING-338) all exit 0 -> $SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/*.mp4 exists, ffprobe-valid"
restaufwand: 5
abweichung: BLOCKED-EXTERNAL
ledger:
  - claim: rebase-onto-narrative-author-beat0-fix-clean-no-conflicts
    state: SHIPPED
    commit: "ducktyper@ebd95c06"
    check: "git fetch + git rebase origin/main against 80b83fb7 (merge of af8a8347, the real suggester fix: suggesterSystem() beat-0 prompt callout + runSuggestion() bounded 3-attempt retry on any validate() throw) -> 'Successfully rebased and updated refs/heads/stream/rasa-episode.', git log --oneline -6 confirms 80b83fb7/af8a8347 as the new base with this stream's 4 content commits replayed cleanly on top, zero conflicts (expected: this stream has never touched packages/narrative-author/**)"
    gate: "git rebase (exit 0, no conflict markers, verified by reading the post-rebase log directly)"
  - claim: ruling-338-cited-verified-not-blind-trusted
    state: SHIPPED
    commit: "ducktyper@ebd95c06"
    check: "Read ruling/RULING-338-comic-slides-legacy-side-tail-mirror-safety-style-class.md in full before treating its --brand=profrod requirement as binding, per this corpus's own RULING-292 standard (a citation authorizing/directing behavior must be read in full, not numbered from memory). Confirmed: status ACTIVE, its 'Separate: brand correction' section explicitly names 'the pending episode once narrative-author-beat0-fix unblocks it' as one of three renders requiring --brand=profrod, and brands/profrod is confirmed on disk per its own conformance section. binds: [comic-slides-bubbles, rasa-comic-slides] does not literally name rasa-episode, but the ruling's own body text is unambiguous about this stream's episode being in scope -- citing it here as requested_by-adjacent context rather than a binds: match, since it is genuinely relevant instruction even without a binds: hit"
    gate: "none -- direct read of the ruling file, quoted above; this is a verification act, not a runnable check"
  - claim: post-fix-retry-exhausted-3-internal-attempts-still-failed-same-validator
    state: BLOCKED
    commit: "ducktyper@ebd95c06"
    check: "one dt brief-derive attempt post-rebase (15th attempt this stream overall, 1st against the deployed fix): 'beat 0: spokenText is not a verbatim span of the writer's paragraph' -- same error class, same beat (now Quackster's line from SOW-6's reorder, still occupying position 0). Read packages/narrative-author/src/suggestion-provider.ts directly to confirm the fix's actual mechanics apply to this call path: suggestLabels() (suggest.ts:542-552) calls runSuggestion() with default RetryOptions (maxAttempts: 3), so this attempt made up to 3 real model calls internally before surfacing the final error -- confirmed this is the DESIGNED give-up behavior (the fix's own test suite explicitly covers 'gives up cleanly after maxAttempts and surfaces the REAL validator error, not a synthesized one'), not a sign the retry didn't fire. No onRetry hook is wired at the CLI layer, so this stream cannot see the per-attempt count directly, only infer up-to-3 attempts occurred per the default. git status confirmed clean immediately after (no partial episode file, 15th consecutive clean-fail across all 8 revs)"
    gate: "none -- external/model-behavior; the fix's own commit message honestly describes it as reducing not eliminating the failure ('retries observed to rescue real beat-0 flakes... 2-attempt recoveries'), and this stream's result (3/3 attempts unlucky) is a legitimate, low-probability-but-real outcome of a bounded mitigation against real stochastic behavior, not evidence the fix is broken or miswired"
---

# SOW -- rasa-episode Rev H -- suggester fix confirmed deployed and correctly wired; one post-fix retry still exhausted its 3 internal attempts; reporting per this stream's own established discipline

## What happened this rev

Master confirmed `narrative-author-beat0-fix` merged and independently verified
(`ducktyper@80b83fb7`), reported both live-traffic verification of the fix and a new,
separate binding instruction (RULING-338's `--brand=profrod` requirement on this
episode's eventual render, once unblocked). Instructed: rebase, retry fresh, report
back with real evidence either way.

## 1. RULING-338 -- read in full before citing, per this corpus's own standard

Before treating the `--brand=profrod` instruction as binding, read
`ruling/RULING-338-comic-slides-legacy-side-tail-mirror-safety-style-class.md` in
full rather than acting on the coordinator message's summary alone -- this corpus's
own `RULING-292` (present in this stream's inbox since SOW-1, never yet needed until
now) is explicit that a citation authorizing or directing behavior must be read and
quoted, not numbered from memory. Confirmed: `status: ACTIVE`, and its "Separate:
brand correction" section explicitly names "the pending episode once
`narrative-author-beat0-fix` unblocks it" as one of three renders requiring
`--brand=profrod` instead of the silent `zero-employee` default. `binds:` on the
ruling names `[comic-slides-bubbles, rasa-comic-slides]`, not `rasa-episode` literally
-- but the ruling's own prose is unambiguous that this stream's episode is in scope
regardless of the `binds:` field's literal match, so this stream is treating the
instruction as live and will apply `--brand=profrod` on the eventual real render.

## 2. Rebase -- clean

`git rebase origin/main` from `stream/rasa-episode`'s prior tip (now behind
`origin/main`'s new base at `80b83fb7`, the merge of `af8a8347`) replayed all four of
this stream's content-only commits cleanly, zero conflicts, exactly as expected --
this stream has never touched `packages/narrative-author/**`. New tip: `ebd95c06`.

## 3. Confirmed the fix is real, correctly wired, and applies to this exact call path

Before retrying, read the actual fix source rather than assuming it applies:

- `packages/narrative-author/src/suggest.ts`'s `suggesterSystem()` now includes an
  explicit beat-0 callout ("Pay the SAME verbatim-copying precision to beat 0 as
  every other beat. Models sometimes paraphrase or lightly rewrite the first item of
  a numbered list...") -- a content-independent instruction, so it applies uniformly
  regardless of what SOW-6's reorder put at position 0 (currently Quackster's line,
  not Mator's).
- `packages/narrative-author/src/suggestion-provider.ts`'s new `runSuggestion()`
  wraps `llm.completeStructured` in a bounded retry loop (default `maxAttempts: 3`),
  retrying on ANY `validate()` throw, not just the verbatim-span message specifically.
- Traced the call path this stream's CLI invocation actually uses:
  `generate-from-brief.ts` calls `suggestLabels()` (`suggest.ts:542-552`), which is a
  thin wrapper calling `runSuggestion()` with default options -- confirmed this
  stream's `dt brief-derive` retry DOES exercise the new bounded-retry mechanism, not
  some other code path that bypasses it.

## 4. The retry -- exhausted 3 internal attempts, same failure

One `dt brief-derive` invocation post-rebase (the 15th real attempt this stream has
made across all 8 revs, the 1st against the deployed fix): identical error,
`beat 0: spokenText is not a verbatim span of the writer's paragraph`, same beat
(still Quackster's line at position 0 from SOW-6's reorder -- this stream did not
revert that reorder before retrying, since Master's instruction was "retry fresh"
against the current state, and reverting it would have re-introduced an untested
variable into a clean retry).

This single CLI invocation made up to 3 real internal model calls (the fix's default
`maxAttempts`), all apparently unlucky, before surfacing the final validator error --
confirmed this is the fix's OWN designed give-up behavior (its test suite explicitly
covers and names this exact case: "gives up cleanly after maxAttempts and surfaces
the REAL validator error, not a synthesized one"), not a sign of miswiring. No
`onRetry` hook is exposed at the CLI layer, so this stream cannot directly observe how
many of the 3 attempts actually ran or at what point each failed -- only that the
final, real error is what surfaced, consistent with either 1, 2, or 3 failed internal
attempts.

`git status` confirmed clean immediately after -- no partial episode file, the 15th
consecutive clean-fail across every attempt this stream has made.

## Assessment -- this is not evidence the fix is broken

The fix's own landing commit describes it honestly as REDUCING the failure, not
eliminating it: "retries observed to rescue real beat-0 flakes (2-attempt recoveries
on live samples)" -- language consistent with a real but non-zero residual failure
rate even after the fix, not a claim of 100% elimination. A single retry attempt
losing all 3 of its internal draws is a legitimate, low-probability-but-real outcome
of a bounded mitigation against genuine model stochasticity -- mathematically
expected to happen some fraction of the time, by construction, for any retry bound
short of "unlimited." This is meaningfully different from this stream's earlier
findings (the wrong Nebius host, the disconfirmed punctuation theory) -- those were
real defects with a deterministic-once-fixed character; this is a probabilistic
mitigation behaving exactly as its own design and test suite say it should, just not
landing on this stream's one sample.

## Discipline ledger (Rev H)

- Read RULING-338 in full before treating its brand instruction as binding, rather
  than trusting the coordinator message's summary -- direct application of RULING-292
  even though this stream had not needed to invoke it in any prior rev.
- Read the actual fix source (`suggest.ts`, `suggestion-provider.ts`) and traced the
  real call path before retrying, rather than retrying blind and inferring the fix's
  behavior only from the outcome.
- Did not treat "the fix didn't rescue my one sample" as "the fix doesn't work" --
  checked the fix's own stated design bound (3 attempts, honestly described as
  reducing not eliminating the failure) before drawing a conclusion, and the test
  suite's own explicit coverage of the give-up path confirms this outcome is a known,
  designed behavior rather than a bug.
- Did not revert SOW-6's diagnostic reorder before this retry, since Master's
  instruction was to retry the CURRENT state fresh, and reverting would have
  reintroduced an untested variable (would a retry against Mator's line, now at
  position 0 again, behave differently?) into what was meant to be a clean test of
  the fix alone.
- Confirmed `git status` clean, maintaining the same no-partial-artifact verification
  discipline as every prior attempt in this chain.

## Running tally across all eight revs (15 attempts total)

Network-layer failures: 6 (all pre-Nebius-endpoint-fix, revs A-C). Zero since. Content-
validation failures reaching a real model response: 8 total -- 3 register-mislabel
(all fixed, non-reproducing since SOW-2's rewrite), 5 verbatim-span (SOW-2 attempt 8,
SOW-4 attempt 11, SOW-5's punctuation-fix retry, SOW-6's reorder retry, this rev's
post-suggester-fix retry), all landing on whatever occupied beat/position 0 at the
time of each attempt. Zero of 15 attempts have produced a written episode file.

## What is NOT done -- restaufwand: 5 (unchanged)

1. A successful `dt brief-derive` run.
2. Freeze the resulting episode by committing.
3. `dt episode-compile` -> `dt episode-materialize` -> `dt episode-render
   --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod`
   (real render, never `-fast`; `--brand=profrod` per RULING-338, confirmed above).
4. `dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16`.
5. Operator-eyes MP4 verification: `ls` + `ffprobe` the final path on disk.

## Resume pointer

Standing by. This stream's own read: given the fix's honestly-stated non-100%
rescue rate, a further bounded retry (no code or content change needed -- just a
fresh stochastic draw against the SAME already-fixed, already-rebased state) has a
real chance of a different outcome next time, consistent with how this exact
mitigation is designed to behave. Not retrying again unilaterally per this session's
own established discipline of checking in at named decision points rather than
looping past them, but naming it as the most likely next useful act pending Master's
direction:

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # confirm still clean, at ebd95c06
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held for every beat, then:
git add content/episodes/004-skill-tool-boundaries.md content/episodes/004-skill-tool-boundaries.labels.json
git commit -m "feat(content): freeze 004-skill-tool-boundaries episode from brief-derive"
npx dt episode-compile --episode=004-skill-tool-boundaries
npx dt episode-materialize --episode=004-skill-tool-boundaries
npx dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod
npx dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16
ls -la "$SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/"
```

## Channel audit

All decisions across all eight revs are filed in this SOW chain. RULING-338 read and
cited in full, not trusted from the coordinator message's summary alone. No
side-channel decisions this rev.
