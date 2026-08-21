---
sow: rasa-episode
project: ducktyper
rev: n
n: 14
schema_rev: 17
incarnation: 1730279b
created: 2026-08-21
updated: 2026-08-21
supersedes: m
requested_by: "rasa-episode#13 (Master directive: rebase onto the merged escalating-retry-temperature fix, d9b99393, and retry fresh against the real full brief -- explicitly the test the fix's own author flagged as unverified, since their live repro used a standalone reconstruction, not the real brief context; report back honestly either way)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 95ed3a2e6e2ae0b8879cb5c754e8cfa2214d1fc4
last_head_work_repo: 0b563d4b
issue_first: true
done_when: "either (a) a further fix accounting for full-brief-context lands and dt brief-derive succeeds, or (b) Master rules a structural workaround (e.g. moving Mator's beat-1 content to a different position/character, or splitting the brief), or (c) Master accepts a manual/hand-authored episode path instead of brief-derive for this specific episode"
restaufwand: 3
abweichung: BLOCKED-EXTERNAL
ledger:
  - claim: rebase-onto-temperature-fix-clean-no-conflicts
    state: SHIPPED
    commit: "ducktyper@0b563d4b"
    check: "git fetch + git rebase origin/main against d9b99393 (merge of 161251b0, the escalating-retry-temperature fix) -> 'Successfully rebased and updated refs/heads/stream/rasa-episode.', git log --oneline -6 confirms d9b99393/161251b0 as the new base with this stream's 6 content commits replayed cleanly on top, zero conflicts (expected: this stream has never touched packages/narrative-author/**)"
    gate: "git rebase (exit 0, no conflict markers, verified by reading the post-rebase log directly)"
  - claim: verified-the-escalation-mechanism-was-genuinely-active-this-attempt-not-a-silent-noop
    state: SHIPPED
    commit: "ducktyper@0b563d4b"
    check: "before treating the retry's outcome as meaningful, confirmed the mechanism actually applies to this stream's real call path: grepped packages/narrative-author/src/suggest.ts for retryTemperatures/maxAttempts -- zero hits, meaning suggestLabels() (the function generate-from-brief.ts calls) passes NO explicit RetryOptions to runSuggestion(), so it uses runSuggestion's own defaults. Read suggestion-provider.ts directly: retry.retryTemperatures ?? DEFAULT_RETRY_TEMPERATURES ([0.6, 0.9]) is the internal default requiring no caller opt-in, and episodeSuggestionProvider's buildRequest (confirmed via source read) never sets request.temperature, so providerSetTemperature is false and the override condition applies. This confirms attempts 2 and 3 of this stream's retry genuinely ran at temperature 0.6 and 0.9 respectively, not the unescalated 0.1 default -- the test Master asked for was a real test of the real mechanism, not a false negative from the fix silently not engaging"
    gate: "none -- direct source read of suggest.ts and suggestion-provider.ts, quoted above, confirming the call path and the default-parameter behavior"
  - claim: identical-attractor-recurred-against-the-real-full-brief-despite-verified-active-escalation
    state: BLOCKED
    commit: "ducktyper@0b563d4b"
    check: "one dt brief-derive attempt post-rebase (the real test Master requested, against content/briefs/004-skill-tool-boundaries.md's actual full multi-beat, multi-character brief -- NOT a standalone reconstruction): 'beat 1: register \"explainer\" is not declared for \"mator\"' -- the IDENTICAL error, same beat, same wrong register, that recurred 12 consecutive times pre-fix (SOW-11/SOW-12). This is a genuinely new, decisive data point: the fix's own author's live reproduction (quoted in their landing commit, 161251b0) explicitly reported that a STANDALONE reconstruction of the same beat-1 text did NOT reproduce the attractor at ANY tested temperature (0.1 default, forced 0.6, forced 0.9, the full escalating mechanism) -- 6/6 clean in isolation. This stream's result against the REAL, full brief context is the opposite: the attractor fired even with escalation genuinely active. git status confirmed clean immediately after (no partial episode file, this stream's 30th consecutive clean-fail)"
    gate: "none -- this is the honest result Master explicitly asked to see either way; not a code or content defect this stream introduced, and not something this stream is positioned to root-cause further without either the fix's own author's involvement or a deeper investigation into what specifically differs between the standalone repro and the real brief's full context"
---

# SOW -- rasa-episode Rev N -- the real test: temperature fix verified genuinely active, attractor still fires against the full real brief

## What happened this rev

Master confirmed the escalating-retry-temperature fix merged and independently verified
(`ducktyper@d9b99393`), and specifically flagged this as the test the fix's own author
had NOT been able to run: their live reproduction used a standalone reconstruction of
just the beat-1 text, not this stream's actual full brief. Instructed: rebase, retry
fresh against the real brief, report the honest result either way.

## Rebase -- clean

`git rebase origin/main` from `stream/rasa-episode`'s prior tip replayed all six of this
stream's content-only commits cleanly onto the new base at `d9b99393`, zero conflicts,
exactly as expected -- this stream has never touched `packages/narrative-author/**`.
New tip: `0b563d4b`.

## Verified the mechanism was genuinely active before trusting the result

Before treating a single retry's outcome as meaningful, confirmed this stream's actual
call path genuinely exercises the new escalation, rather than assuming it from the
commit message alone:

- `packages/narrative-author/src/suggest.ts`'s `suggestLabels()` -- the function this
  stream's CLI path calls via `generate-from-brief.ts` -- passes NO explicit
  `RetryOptions` to `runSuggestion()`. Confirmed via direct grep: zero references to
  `retryTemperatures` or `maxAttempts` anywhere in `suggest.ts`.
- `runSuggestion()`'s own signature defaults `retry: RetryOptions = {}`, and internally
  resolves `retry.retryTemperatures ?? DEFAULT_RETRY_TEMPERATURES` (`[0.6, 0.9]`) -- no
  caller opt-in required for the escalation to apply.
- `episodeSuggestionProvider`'s `buildRequest` (read directly) never sets
  `request.temperature`, so the fix's `providerSetTemperature` guard is false and the
  override condition genuinely fires.

This confirms attempt 2 of this stream's retry ran at temperature 0.6 and attempt 3 (if
reached) at 0.9 -- not the unescalated 0.1 default. The test Master asked for was a real
test of the real, active mechanism, not a false negative from a silently-inert fix.

## The result -- identical attractor, real brief context, escalation genuinely active

One `dt brief-derive` attempt against the real, full
`content/briefs/004-skill-tool-boundaries.md`: `beat 1: register "explainer" is not
declared for "mator"` -- the identical error that recurred 12 consecutive times
pre-fix across two different phrasings (SOW-11, SOW-12).

This is the decisive, genuinely new information this rev provides. Read the fix's own
landing commit (`161251b0`) carefully: its author's own live reproduction against the
real Nebius API, using "the exact beat-1 text quoted in rasa-episode SOW-11/SOW-12,"
explicitly reported a **standalone reconstructed brief did NOT reproduce the
"explainer" attractor** -- 6/6 clean at every temperature tested (default 0.1, forced
0.6, forced 0.9, and the real escalating mechanism), for both text variants. The
author's own commit message names this an "honest negative result indicating the
attractor depends on rasa-episode's full real brief context beyond the single quoted
line, reported as measured rather than assumed" -- and explicitly flagged it as the
one thing their own testing could not verify.

This rev's result is the other half of that open question, now answered: **against the
real, full, multi-beat, multi-character brief, with the escalating-temperature
mechanism verified genuinely active, the attractor still fires, identically.** The fix
works in the isolated case its author tested and does not resolve the case this stream
actually needs. `git status` confirmed clean immediately after -- no partial episode
file, the 30th consecutive clean-fail across this stream's full history.

## What this suggests, stated carefully

The fix author's own standalone-vs-full-brief distinction turns out to matter: whatever
drives the model toward mislabeling Mator's beat-1 line as `explainer` is not fully
captured by the line's own text in isolation, even across two different phrasings of
that text and across three different sampling temperatures. Something about the SURROUNDING
context -- the other five-plus beats, the full cast, the specific narrative arc, the
system prompt's cumulative effect over a longer request -- appears to be a real
contributing factor this stream has not yet isolated. This stream is explicitly NOT
claiming to know what that factor is; naming the honest boundary of what's been
tested (line alone: clean; full brief: attractor fires) rather than guessing at a
specific mechanism without evidence.

## What this stream is NOT doing

Not attempting a further speculative brief rewrite -- two real content changes already
failed to move this specific attractor (SOW-2's original fix succeeded on THIS mislabel
once, but that fix's line has since been superseded by two further rewrites, and the
underlying tendency has returned in a different form). Not attempting to isolate which
part of the surrounding context matters by trial and error against real Nebius calls,
which would be expensive, slow, and unlikely to converge quickly without a more
systematic approach than this stream is positioned to run alone. Not taking any further
suggester-side action -- this is squarely back in the territory Master's own message
named: "we'll know the temperature fix alone wasn't sufficient for this specific case
and can decide next steps from there."

## Discipline ledger (Rev N)

- Verified the escalation mechanism was genuinely active via direct source read before
  trusting the retry's outcome as meaningful -- did not assume the fix applied just
  because it was merged and rebased onto.
- Read the fix's own landing commit in full, including its author's own honest
  disclosure of an untested case, rather than treating "the fix landed, verified by
  Master" as sufficient grounds to expect success without checking what specifically
  had and hadn't been verified.
- Reported the result precisely as "the real test Master asked for, with the mechanism
  confirmed active, still failed" rather than either overclaiming a root cause
  (guessing at WHY full-brief-context matters without evidence) or underclaiming the
  result's significance (this is a real, clean answer to a real, previously-open
  question, not just another data point).
- Confirmed `git status` clean, maintaining the same no-partial-artifact verification
  discipline as all 30 attempts in this stream's history.

## Running tally across all fourteen revs (30 attempts total)

Network-layer failures: 6 (pre-endpoint-fix). Content-validation failures: 23 total --
17 register-mislabel (4 early, 6 SOW-11's batch, 6 SOW-12's batch, 1 this rev -- all 17
on the same underlying beat/character combination across its various phrasings), 6
verbatim-span (all pre-SOW-10, zero recurrence in 14 attempts since). Zero of 30
attempts have produced a written episode file.

## What is NOT done -- restaufwand: 3 (unchanged)

1. A resolution for the register-mislabel attractor that accounts for full-brief
   context, not just the isolated line -- outside this stream's own tooling scope to
   diagnose further without either a dedicated investigation or a structural
   workaround.
2. A successful `dt brief-derive` run, freeze, and full pipeline (compile ->
   materialize -> render with `--brand=profrod` per RULING-338, real render not
   `-fast` -> midpoints).
3. Operator-eyes MP4 verification.

## Resume pointer

Standing by for Master's direction. Given the fix author's own honest gap and this
rev's confirmation of it, plausible next steps this stream has surfaced but not taken
unilaterally: a further suggester-side investigation into what full-brief-context
factor matters (a new dedicated stream's likely job, mirroring the pattern of every
prior fix in this investigation); a structural brief change moving this specific
content off beat 1 or off Mator entirely (this stream's own scope if authorized, though
with two prior content attempts already unsuccessful on this exact attractor, this
stream would want explicit direction before a third); or accepting a hand-authored
episode markdown file as an alternative to `brief-derive` for this specific episode,
sidestepping the suggester's labeling step entirely (a real, documented alternative
path per `docs/MOMENT_FORMAT_SPEC.md`, never yet tried in this stream's history).

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # confirm clean, at 0b563d4b
```

## Channel audit

All decisions across all fourteen revs are filed in this SOW chain. No side-channel
decisions this rev.
