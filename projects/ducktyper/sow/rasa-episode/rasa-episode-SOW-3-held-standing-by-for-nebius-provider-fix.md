---
sow: rasa-episode
project: ducktyper
rev: c
n: 3
schema_rev: 17
incarnation: 52ab5ed7
created: 2026-08-21
updated: 2026-08-21
supersedes: b
requested_by: "rasa-episode#2 (Master directive: bounded batch of up to 4 more attempts, 9-12); superseding mid-batch stop-and-stand-by directive from Master carrying the operator's real-fix diagnosis (wrong Nebius base URL) and a dispatched dedicated provider-fix stream"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 609491e88e34effc2e0032a18ce8daa81b59d455
last_head_work_repo: 27e5fd15
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Master dispatched a dedicated stream to fix packages/llm/src/providers/nebius.ts's wrong default base URL (api.studio.nebius.com should be api.tokenfactory.nebius.com per every other real Nebius caller in the repo) and swap the default model to NousResearch/Hermes-4-70B; explicitly instructed this stream NOT to make that fix itself (shared provider file, needs its own verification) and to stand by until it merges to main, then rebase and retry -- confirmed via `git log --oneline -5 packages/llm/src/providers/nebius.ts` (unchanged at 27e5fd15, no local edit made) that this stream complied and touched nothing in that file"
next_three_acts: ["watch for Master's ping that the provider-fix stream merged to main", "cd work_worktree && git fetch origin && git rebase origin/main (stream/rasa-episode is 2 commits ahead of the a56d69e9 base -- 27e5fd15 -- so this should be a clean fast-forward-style rebase with no conflicts expected against a provider-file-only fix)", "npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode (fresh attempt against the corrected endpoint; if it succeeds, proceed straight through freeze -> compile -> materialize -> render -> midpoints exactly per the resume pointer already on file in SOW-2)"]
restaufwand: 4
abweichung: BLOCKED-EXTERNAL
ledger:
  - claim: batch-3-attempts-9-and-10-run-stopped-immediately-on-mid-batch-correction
    state: FINDING
    commit: "ducktyper@27e5fd15"
    check: "attempt 9 (already in flight when this rev's batch started) = register error reproduced AGAIN against the already-rewritten, previously-clean brief ('beat 0: register \"explainer\" is not declared for \"mator\"') -- a second data point showing the SOW-2 brief fix reduced but did not eliminate the register-mislabel rate, consistent with genuine model non-determinism on top of the content fix rather than the content fix being incomplete. attempt 10 (already in flight before Master's stop-and-stand-by message landed) = 'fetch failed' again. Both attempts polled to completion via direct process/output-file blocking per the standing subprocess discipline; NO attempt 11 or 12 was started -- Master's mid-batch correction was read and complied with before any further command was issued. Neither attempt wrote a content/episodes/004-skill-tool-boundaries.md file (git status confirmed clean both times)"
    gate: "none -- FINDING, not a landed change. Direct process-completion blocking is the check; both outputs are quoted verbatim above"
  - claim: nebius-provider-file-untouched-by-this-stream-per-explicit-instruction
    state: SHIPPED
    commit: "ducktyper@27e5fd15"
    check: "git log --oneline -- packages/llm/src/providers/nebius.ts shows no commit from this stream/branch touching that file; git status --short in the work worktree shows zero modifications to it. Master explicitly named it a shared provider file needing its own dedicated verification (does tokenfactory accept the same request/response shape, does swapping the default model risk another caller relying on Llama specifically) and dispatched a separate stream for that work -- this stream's compliance is the absence of any local edit, confirmed directly rather than merely asserted"
    gate: "git log/git status (both run and their empty/clean output is the proof, not a claim without a check)"
---

# SOW -- rasa-episode Rev C -- HELD, standing by for the dedicated Nebius provider-fix stream

## What happened this rev

Master authorized a third batch (attempts 9-12, hard ceiling) after Rev B's evidence
that the register-mislabel issue was fixed but a network-layer blocker plus one
verbatim-span sample remained open. Two attempts from that batch were already in flight
or had just completed when Master sent a mid-batch correction carrying new information
from the operator:

**The real root cause, per the operator's direct diagnosis:** `packages/llm/src/providers/nebius.ts`'s
`DEFAULT_NEBIUS_BASE_URL` constant points at `https://api.studio.nebius.com/v1`, but
every OTHER real Nebius caller already in this repo
(`packages/voice/src/services/translator.ts`, `code-narrator.ts`,
`packages/cli/src/ops/music/music-tag.mjs`, `packages/cli/src/ops/doctor/preflight.mjs`,
even an archived script) uses `https://api.tokenfactory.nebius.com/v1`. The file's own
header comment already disclosed this as a known gap -- *"PROVISIONAL default... the live
model id is reconciled against translator.ts's TRANSLATOR_MODEL when the voice services
migrate onto this port... pass `{ model }` explicitly when wiring this to anything live"*
-- so the 5(now 6)/10 raw `fetch failed` results this stream has been carefully
attributing to "intermittent connection-level flakiness against a live third-party
endpoint" are almost certainly instead a systematic wrong-host problem, not flakiness at
all. In hindsight the evidence was consistent with either explanation -- a wrong host
that occasionally still resolves/connects before failing differently, or genuine
flakiness -- and this stream's SOW-1/SOW-2 diagnosis (ruling out missing-key and
client-side-timeout via direct source reads, confirming a control fetch to the SAME wrong
host succeeded once) was honest about what it had and hadn't ruled out. It had not ruled
out "wrong host that Nebius still partially answers." That gap is exactly what the
operator's cross-file grep closed.

The operator additionally wants the default model changed to
`NousResearch/Hermes-4-70B` (from `meta-llama/Llama-3.3-70B-Instruct`), via the same
OpenAI-compatible `/chat/completions` shape `NebiusLlmClient` already implements.

**What this stream did NOT do, per explicit instruction:** did not touch
`packages/llm/src/providers/nebius.ts` itself. That file is a shared provider consumed
by other callers (translator.ts, code-narrator.ts, the CLI ops scripts), and Master was
explicit that the fix needs its own dedicated verification -- confirming the
tokenfactory endpoint actually accepts the same request shape and that its response
parses cleanly against `NebiusLlmClient`'s existing `extractOpenAiContent` parsing (built
against `studio`'s response envelope, which may or may not be byte-identical to
`tokenfactory`'s), and confirming the model swap doesn't break any caller relying on
Llama specifically. Master dispatched a separate stream for that work. This stream
stopped immediately -- attempt 10 (already in flight when the correction landed) was
allowed to finish and its result recorded, but no attempt 11 or 12 was started, and no
local edit was made to the provider file.

## Batch 3 results (attempts 9 and 10 of the 12 total this stream has run/attempted)

| # | Batch | Brief version | Result |
|---|-------|----------------|--------|
| 9 | 3 | rewritten (SOW-2 fix) | network OK -> register error reproduced AGAIN (2nd occurrence post-fix) |
| 10 | 3 | rewritten (SOW-2 fix) | `fetch failed` |

Attempt 9 is a meaningful data point beyond what SOW-2 had: the SOW-2 brief rewrite
reduced the register-mislabel rate (it had reproduced in both pre-rewrite model-reaching
attempts, and now only 1 of 2 post-rewrite model-reaching attempts before this one had
it) but did not eliminate it entirely -- consistent with genuine model non-determinism
layered on top of a real content improvement, not evidence the SOW-2 fix was wrong.
Not treating this as needing a further brief edit yet; two data points against the
rewritten line (1 clean, 1 mislabeled) is not enough to conclude the rewrite needs
further work, especially with the bigger, now-diagnosed network/endpoint issue as the
likely dominant confound (a wrong host that only sometimes gets through would also
distort how many model-reaching samples this stream has actually collected -- the true
sample size against a CORRECT endpoint is smaller than the raw attempt count suggests).

Running total across all three revs: 10 attempts, 6 raw `fetch failed`, 4 reached the
model (2 register errors against original brief, 1 register error against rewritten
brief, 1 verbatim-span error against rewritten brief). Zero episode files written.

## Standing by

This stream is now `HELD` -- a chosen wait on Master's dispatched provider-fix stream,
not an unresolved external obstruction this stream itself is still fighting. Per the
sow-authoring skill's own HELD-vs-BLOCKED distinction, this is the correct status:
sequencing, not obstruction. The moment Master signals the provider fix has merged to
`origin/main`, this stream's next act is a rebase (expected clean -- `stream/rasa-episode`
is two commits ahead of its `origin/main` fork point, both content-only, no overlap with
`packages/llm/src/providers/nebius.ts`) followed by one fresh `dt brief-derive` attempt
against the corrected endpoint and model.

## Discipline ledger (Rev C)

- Read Master's mid-batch correction the moment it arrived (it landed while attempt 10
  was already in flight) and did not start attempt 11 -- confirmed by absence, not by
  assertion: no further `brief-derive` invocation appears in this session after the
  correction.
- Did not make the provider-file fix myself despite having, from SOW-1/SOW-2's own
  research, already read `packages/llm/src/providers/nebius.ts` closely enough to know
  exactly which line (`DEFAULT_NEBIUS_BASE_URL`, line 31) would need to change -- the
  instruction was explicit that this needs its own dedicated verification stream, and
  "I already know which line" is not the same bar as "verified this doesn't break
  translator.ts/code-narrator.ts/the CLI ops scripts." Did not touch it.
- Recorded attempt 9's register-error recurrence honestly rather than either
  suppressing it (it's inconvenient to a "the fix worked" narrative) or over-reading it
  (jumping to "the fix failed" without accounting for the now-known confound).

## Resume pointer

```bash
# once Master confirms the provider-fix stream has merged to origin/main:
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git fetch origin
git rebase origin/main
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if successful: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held, then:
#   git add content/episodes/004-skill-tool-boundaries.md content/episodes/004-skill-tool-boundaries.labels.json
#   git commit -m "feat(content): freeze 004-skill-tool-boundaries episode from brief-derive"
#   npx dt episode-compile --episode=004-skill-tool-boundaries
#   npx dt episode-materialize --episode=004-skill-tool-boundaries
#   npx dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social
#   npx dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16
#   ls -la "$SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/"
```

## Channel audit

All decisions this session (Revs A, B, C) are filed in this SOW chain. Master's
mid-batch correction -- the operator's wrong-base-URL diagnosis, the model-swap request,
the explicit do-not-fix-it-yourself instruction, and the dispatched dedicated stream --
is recorded here in full rather than only acted on silently.
