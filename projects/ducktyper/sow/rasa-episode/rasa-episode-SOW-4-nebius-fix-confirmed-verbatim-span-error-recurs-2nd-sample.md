---
sow: rasa-episode
project: ducktyper
rev: d
n: 4
schema_rev: 17
incarnation: 53586db8
created: 2026-08-21
updated: 2026-08-21
supersedes: c
requested_by: "rasa-episode#3 (Master directive: rebase onto the merged Nebius provider-fix, dfc8e9ab, and retry fresh); Master's earlier-stated pre-condition in rasa-episode#2 that a second spokenText-verbatim-span sample is a stop-and-report trigger, not a brief-authoring fix"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 23e744f8b1dc2faa2cbb34a37dd35fa650600fb3
last_head_work_repo: a2decd9d
issue_first: true
done_when: "dt brief-derive --brief=004-skill-tool-boundaries --target=episode succeeds (writes content/episodes/004-skill-tool-boundaries.md + .labels.json, all beats register-in-canon, spokenText verbatim-verified) -> episode frozen by commit -> compile/materialize/render all exit 0 -> $SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/*.mp4 exists, ffprobe-valid"
restaufwand: 4
abweichung: DISCOVERED-WORK
ledger:
  - claim: rebase-onto-nebius-fix-clean-no-conflicts
    state: SHIPPED
    commit: "ducktyper@a2decd9d"
    check: "git rebase origin/main against dfc8e9ab (the merged nebius-provider-fix: d91a8ce0 host/model reconcile + f5b935dd FallbackLlmClient) -> 'Successfully rebased and updated refs/heads/stream/rasa-episode.', git log --oneline -5 confirms dfc8e9ab as the new base with this stream's 2 content commits replayed cleanly on top, zero conflicts (expected: this stream never touched packages/llm/**)"
    gate: "git rebase (exit 0, no conflict markers, verified by reading the post-rebase log directly)"
  - claim: nebius-endpoint-fix-confirmed-working-this-attempt-reached-the-model-directly-no-fallback
    state: FINDING
    commit: "ducktyper@a2decd9d"
    check: "one fresh dt brief-derive attempt post-rebase (11th attempt this stream overall, 1st against the corrected tokenfactory host): NO 'fetch failed' error, and critically NO '[generate] Nebius unreachable... falling back to local Ollama' line (that line is UNCONDITIONAL on FallbackLlmClient.onFallback firing, which per packages/llm/src/providers/fallback.ts:154-180 only happens when isConnectionLayerFailure(err) matches /fetch failed/i on the primary's thrown error -- a validator-thrown error message ('beat 0: spokenText is not a verbatim span...') does NOT match that regex, so the catch block's else-branch (line 165: 'throw err') rethrows immediately WITHOUT ever calling the fallback or the onFallback hook). This is a control-flow-level proof, not an inference from absence of logging: the error this attempt produced is structurally incapable of having come from the fallback path, because only connection-layer errors ever reach the fallback branch at all. Net: Nebius was reached directly, responded, and NebiusLlmClient's own req.validate(parsed) call (packages/llm/src/providers/nebius.ts:104-105) is what threw -- this attempt is unambiguously Nebius-authored, confirming the endpoint fix itself works as intended"
    gate: "none -- FINDING; the proof is a direct read of packages/llm/src/providers/fallback.ts's own control flow (quoted above), not a runtime instrumentation this stream added"
  - claim: spokenText-verbatim-span-error-recurred-2nd-independent-sample-stopping-per-preset-condition
    state: BLOCKED
    commit: "ducktyper@a2decd9d"
    check: "'beat 0: spokenText is not a verbatim span of the writer's paragraph' (packages/narrative-author/src/suggest.ts:301), on Mator's REWRITTEN opening beat (the SOW-2 register fix), same beat index as the first occurrence (rasa-episode SOW-2's attempt 8). This is the SECOND independent occurrence of this specific validator failure -- both against a real Nebius round-trip (attempt 8 pre-endpoint-fix, this attempt post-endpoint-fix), both on the same beat. Per Master's own pre-stated condition in rasa-episode#2 ('If the verbatim-span error recurs on a second sample, treat it as a real, reportable pattern... likely means the model itself is drifting on that instruction, which isn't something you can fix by rewriting the brief) and stop to report rather than guess at a workaround'), this stream is stopping here rather than attempting a further brief edit or a further retry. git status confirmed clean (no partial content/episodes/004-skill-tool-boundaries.md written) immediately after the failure"
    gate: "none -- external/model-behavior pattern, not a repo gate this stream can satisfy by further local action without a ruling on what to try next"
---

# SOW -- rasa-episode Rev D -- Nebius endpoint fix confirmed working; spokenText verbatim-span error recurs on 2nd sample, stopping per Master's pre-stated condition

## What happened this rev

Master confirmed the dedicated Nebius provider-fix stream landed and merged
(`ducktyper@dfc8e9ab`): the correct `api.tokenfactory.nebius.com` host,
`NousResearch/Hermes-4-70B` as default model, and a new `FallbackLlmClient` wired
into `dt brief-derive`'s real CLI path that auto-falls-back to local Ollama
(`qwen3.6:35b`) on a genuine connection-layer failure while still surfacing a real
HTTP/validation error normally (not swallowing it into a silent model swap).

## 1. Rebase -- clean

`git rebase origin/main` from `stream/rasa-episode`'s prior tip (`27e5fd15`, one
commit behind `origin/main`'s new base at `dfc8e9ab`) replayed both of this stream's
content-only commits (the brief authoring, the register-fix rewrite) cleanly with zero
conflicts, exactly as expected since this stream has never touched `packages/llm/**`.
New tip: `a2decd9d`.

## 2. One fresh attempt -- Nebius reached directly, no fallback triggered, endpoint fix confirmed working

Ran `dt brief-derive --brief=004-skill-tool-boundaries --target=episode` once
(11th attempt this stream has made across all four revs). Two things are now
confirmed together:

- **No `fetch failed`.** The specific symptom every prior network-layer failure in
  this stream's history (6 of the first 10 attempts) produced did not occur.
- **No fallback triggered.** Read `packages/llm/src/providers/fallback.ts`'s own
  control flow directly rather than inferring from log absence: `onFallback` and the
  fallback client are only ever invoked when the primary's thrown error message
  matches `/fetch failed/i` (`isConnectionLayerFailure`, line ~130-134). Any other
  error -- including the caller's own `req.validate(parsed)` throwing inside
  `NebiusLlmClient.completeStructured` -- hits the `else` branch and rethrows
  immediately, untouched by the fallback machinery. Since this attempt's actual
  error was a validator-thrown message (`"beat 0: spokenText is not a verbatim
  span..."`), it is structurally impossible for that error to have come from the
  Ollama fallback path -- the fallback is never reached for a non-connection-layer
  error. This attempt is therefore unambiguously **Nebius-authored**: the primary
  was reached, it responded with a real completion, and validation on that real
  completion is what failed.

This is a clean, positive confirmation the endpoint fix itself works as intended --
worth stating plainly since it's easy to read "still failed" as "the fix didn't
help." It helped exactly where it was supposed to.

## 3. The verbatim-span error recurred -- second independent sample, stopping per Master's own pre-set condition

The failure this attempt hit is `beat 0: spokenText is not a verbatim span of the
writer's paragraph` -- the identical error class SOW-2's attempt 8 hit (also a
Nebius-direct, non-fallback run, also on Mator's beat 0, the same rewritten opening
line from the SOW-2 register fix). Two independent real-model samples on the same
beat, both against a genuine primary round-trip, both hitting the same validator.

Master's own message after SOW-2 stated the threshold in advance: *"If the
verbatim-span error recurs on a second sample, treat it as a real, reportable
pattern (not a brief-authoring fix this time -- that validator's job is checking the
model didn't paraphrase/invent the spoken span, so a repeat likely means the model
itself is drifting on that instruction, which isn't something you can fix by
rewriting the brief) and stop to report rather than guess at a workaround."* This is
that second sample. Stopping here, filing this SOW, rather than attempting a third
brief edit or a further retry unilaterally.

`git status` confirmed clean immediately after the failure -- no partial
`content/episodes/004-skill-tool-boundaries.md` or sidecar was written; the
validator's fail-loud-before-write behavior held on this 11th attempt exactly as it
had on the previous 10.

## What I am NOT concluding, to keep the report honest

- I am not concluding the brief itself is now unfixable-by-editing. It's plausible
  the specific line (with its em-dash and two exclamation marks from the SOW-2
  rewrite) is harder for the model to copy verbatim than plainer punctuation would
  be -- but Master's own framing is that a SECOND sample shifts the likely
  explanation toward model behavior rather than brief content, and I'm deferring to
  that read rather than re-litigating it from one additional data point of my own.
- I am not concluding this is now a permanently-blocking defect in the suggester.
  Two samples out of what would be many independent episodes authored over time is
  not yet strong evidence of a HIGH recurrence rate on this specific validator --
  it's evidence worth a ruling on how to proceed (retry-until-clean is one option;
  loosening the validator's strictness is another and not this stream's call;
  simplifying the brief's punctuation is a third and IS this stream's call if
  authorized), not evidence any specific one of those is clearly correct.

## Running tally across all four revs (11 attempts total)

| # | Rev | Endpoint | Brief version | Result |
|---|-----|----------|----------------|--------|
| 1 | A | studio (wrong) | original | `fetch failed` |
| 2 | A | studio (wrong) | original | register error (mator/explainer) |
| 3 | A | studio (wrong) | original | `fetch failed` |
| 4 | A | studio (wrong) | original | `fetch failed` |
| 5 | B | studio (wrong) | original | `fetch failed` |
| 6 | B | studio (wrong) | original | register error (2nd, confirmed reproducible) |
| 7 | B | studio (wrong) | rewritten | `fetch failed` |
| 8 | B | studio (wrong) | rewritten | register error GONE; verbatim-span error (1st sample) |
| 9 | C | studio (wrong) | rewritten | register error (recurred once more) |
| 10 | C | studio (wrong) | rewritten | `fetch failed` |
| 11 | D | **tokenfactory (fixed)** | rewritten | **no fetch failed, no fallback triggered** -> verbatim-span error (2nd sample) |

Zero of 11 attempts have produced a written episode file.

## Resume pointer

This stream is standing by for Master's ruling on how to proceed given the
now-2-sample verbatim-span pattern against a confirmed-working endpoint. Plausible
next steps this stream has NOT taken unilaterally:

```bash
# Option A (if Master authorizes a further bounded retry batch): straight retry,
# no brief change -- if the model gets it right on a 3rd sample, that's evidence
# toward "occasional model drift, not a hard failure" rather than "structural".
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode

# Option B (if Master reads this as brief-side after all, e.g. the em-dash/
# exclamation-mark punctuation specifically): simplify Mator's rewritten beat's
# punctuation and retry -- NOT done without direction, since Master's own framing
# leaned away from "brief-authoring fix" for a second sample.

# Option C (if Master judges this a suggester-validator issue outside this
# stream's scope): escalate similarly to how the Nebius endpoint issue was
# escalated -- a dedicated look at packages/narrative-author/src/suggest.ts's
# spokenText verbatim-matching logic and/or its system-prompt instruction
# strength, analogous to the dedicated Nebius provider-fix stream.
```

## Discipline ledger (Rev D)

- Did not assume "no fetch failed" meant success -- read the actual error, and
  before writing anything down about which provider produced it, read
  `fallback.ts`'s control flow line-by-line to establish attribution from code
  structure rather than inference from the absence of a log line (log-line absence
  alone would have been a weaker claim than what I could actually prove).
- Recorded the Nebius-endpoint-fix-works finding as its own explicit, positive
  claim rather than letting it get lost inside "but it still failed" -- the fix
  genuinely worked at the layer it targeted; a different, independent problem is
  what's now visible now that the first one is gone.
- Stopped at exactly the threshold Master pre-stated (2nd verbatim-span sample) and
  did not attempt a workaround edit on my own initiative, per the explicit "not a
  brief-authoring fix this time" framing in the authorizing message.
- Confirmed via `git status` (not assumed) that no partial artifact was written.

## Channel audit

All decisions this session across all four revs are filed in this SOW chain, including
this rev's specific finding that the verbatim-span failure is provably NOT a fallback
artifact. No side-channel decisions.
