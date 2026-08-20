---
sow: rasa-episode
project: ducktyper
rev: a
n: 1
schema_rev: 17
incarnation: b89823f2
created: 2026-08-20
updated: 2026-08-20
requested_by: "operator directive 2026-08-20 (Master spawn, stream id rasa-episode)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 0785c2b918d6c6377408fb9f0dcba2d84d8f1e1f
last_head_work_repo: a56d69e941bee707648575c96a2763a6a46ddc6d
issue_first: true
done_when: "dt brief-derive --brief=004-skill-tool-boundaries --target=episode succeeds (writes content/episodes/004-skill-tool-boundaries.md + .labels.json with no throw) -> episode frozen by commit -> dt episode-compile/materialize/render all exit 0 -> $SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/*.mp4 exists, ffprobe-valid, non-trivial duration"
restaufwand: 4
ledger:
  - claim: brief-authored-grounded-in-source-material-content-lint-clean
    state: SHIPPED
    commit: "ducktyper@a56d69e9"
    check: "dt content-lint --path=content/briefs/004-skill-tool-boundaries.md -> valid (0 errors); every fact traces to .master-scratch/rasa-source-material-2026-08-20.md (local-vs-global tool scoping rule, the sensitive-tool-made-global mistake, the bank-department re-authentication anecdote, the authenticated/preferred-language/customer-ID project-memory example, public/private skill-scoped memory) -- no invented facts, cast (mator/profrod/quackster) written against content/definitions/characters/*/bible.md canon (Mator's goldfish-brain/earnest-confusion register, Quackster's deadpan one-liners with no exclamation marks, Rod as the explainer who supplies the rule)"
    gate: "dt content-lint (automated); manual source-grounding + character-voice review (no automated fact-check or voice-fidelity gate exists for briefs)"
  - claim: brief-derive-episode-generation-blocked-external-nebius-fetch-instability
    state: BLOCKED
    commit: "ducktyper@a56d69e9"
    check: "4 real dt brief-derive --brief=004-skill-tool-boundaries --target=episode attempts this session: attempt 1 = 'Episode derive failed (narrative-author generate): fetch failed'; attempt 2 (direct node invocation of the same generateFromBrief/NebiusLlmClient call, to capture the swallowed error.cause the CLI's catch discards) = the network call SUCCEEDED and returned a real model completion, which then failed content validation ('beat 0: register \"explainer\" is not declared for \"mator\" [default, confused, realising, excited]' at packages/narrative-author/src/suggest.ts:254) -- proving the endpoint, the NEBIUS_API_KEY (235 chars, present, not the failure), and the request path all work when the fetch succeeds; attempt 3 = 'fetch failed' again; attempt 4 = 'fetch failed' again. Net: 3-of-4 raw fetch-layer failures against api.studio.nebius.com from this worktree/sandbox, 1-of-4 genuine success-through-to-a-different-real-error. A standalone control fetch to the same endpoint (POST with no body, expecting/getting a 401) succeeded cleanly, ruling out total egress loss -- this reads as intermittent connection-level flakiness (bare 'TypeError: fetch failed', not an LlmHttpError/LlmShapeError/LlmError -- those three have distinguishable messages and none fired) against the live third-party endpoint specifically under the real multi-second POST, not a code defect in this repo and not a missing/invalid credential"
    gate: "none -- external network dependency, not a repo gate. NebiusLlmClient (packages/llm/src/providers/nebius.ts) has no retry/backoff and no AbortController/timeout; the CLI's top-level catch (packages/narrative-author/src/generate/cli.ts:114-118) also discards err.cause, so the stock CLI invocation alone under-reports why a fetch failed -- worth a small follow-up (surface err.cause in the CLI's stderr line) but out of scope for this SOW to fix mid-block"
  - claim: mator-register-content-issue-is-real-and-separate-from-the-network-flake
    state: FINDING
    commit: "ducktyper@a56d69e9"
    check: "content/definitions/characters/mator/voice.yaml declares exactly 4 registers (default, confused, realising, excited) -- grep -n register content/definitions/characters/mator/voice.yaml confirms; the Mator bible (content/definitions/characters/mator/bible.md S8) is explicit Mator is never the explainer ('not a know-it-all... Mator doesn't carry exposition; Rod does'). The suggester's one successful attempt (attempt 2) labeled Mator's first beat with register 'explainer', which the validator correctly rejected. This traces to my brief's Mator opening line reading expository/proud ('My new skill can pull ANY customer's account balance...') in a way the LLM labeler plausibly read as an explainer-shaped beat even though Mator is speaking. Flagging as a FINDING, not fixing yet: the validator did its job (caught an out-of-canon register before it reached a frozen episode); the fix, if the next successful derive reproduces it, is either a brief rewrite (make Mator's opening line unambiguously confused/self-incriminating rather than expository) or accepting the suggester's next honest attempt at a different register -- not a hand-edit of the emitted episode, which would defeat the freeze doctrine (the CLI never mutates content/briefs/, and content/episodes/ is meant to be suggester-derived-then-frozen, not hand-authored around a validator failure)"
    gate: "none -- FINDING, not a landed change; the register-taxonomy conflict is read directly off content/definitions/characters/mator/voice.yaml and bible.md, both cited above"
---

# SOW -- rasa-episode Rev A -- brief authored and lint-clean; brief-derive blocked on intermittent Nebius fetch failures

## What this stream was chartered to do

Produce a brand-new animated comic episode, authored end-to-end via the real LLMaLS
path (`dt brief-derive`), dramatizing two real lessons from the 2026-08-20 Rasa Heroes
office-hours call: (1) local-vs-global tool scoping for agent skills, and (2)
project-memory vs skill-scoped memory, using the bank-department re-authentication
anecdote as the connecting pain point. Full pipeline: brief -> brief-derive -> freeze
by commit -> compile -> materialize -> render -> operator-eyes-verified MP4.

## What actually happened this rev

### 1. Read the real path before guessing (per spawn instruction)

Read `docs/agents/overview.md` (the writers'-room v3 character-agent layer --
bibles/voice/memory/bridge/orchestrator/convergence, sits ABOVE the compile/render
pipeline, catches character-drift and continuity, does NOT catch plotting or visual
taste), `packages/narrative-author/README.md` (LS-05 staging-defaults, a lower layer
than the brief-to-episode suggester), and the `render-episode` skill. Confirmed the
real, already-proven end-to-end LLMaLS path for a brand-new episode is
**brief-authoring + `dt brief-derive`**, not the character-agents-up orchestrator loop
-- `content/briefs/923-fixture-brief-to-episode.md` and
`content/briefs/924-mas-gpt-one-inference.md` are the repo's own worked, already-shipped
examples of exactly this shape (frontmatter + a single `## Story` prose section,
suggester derives a moment-format episode with `intent:` blocks, human freezes it by
committing). The character-agents-up orchestrator loop (`docs/agents/module-6-orchestrator.md`
et al.) is a heavier multi-round *revision* loop over an existing draft, not the
brief-to-episode generation entry point; `dt brief-derive` is the documented, tested,
`dt help`-surfaced command for going from a fresh brief to a fresh episode, so that is
the path this stream used.

### 2. Cast research against real canon

Read `content/definitions/characters/mator/bible.md` and `.../quackster/bible.md` in
full before writing a line. Mator's canonical flaw (goldfish-brain, forgets across
runs, earnest not sarcastic, "wait --" confusion rhythm, never carries exposition) maps
directly onto the Rasa material's own two lessons -- his "wired a sensitive tool
globally" mistake and his "agent re-asks for the same login three times" pain point are
both very Mator failure modes. Quackster gets exactly two short deadpan lines (one
per S5 anti-pattern rule: no exclamation marks, sets up rather than punches). Rod
supplies the two rules as stated fact, not lecture -- kept each of his turns to 2-3
sentences per the moment-format spec's own dos/don'ts (S14).

Confirmed cast-id convention against real (non-fixture) episodes: `content/episodes/002-loops-forever.md`
and `content/episodes/003 (why-meetings.md)` both use `profrod` (not `humanrod`) as
the character id alongside `mator`/`quackster` -- used the same three ids in the brief.

### 3. Brief authored, id/slug collision-checked, lint-clean

`content/briefs/004-skill-tool-boundaries.md` -- id `004` is the next real (non-`9xx`-fixture)
episode id after `001`/`002`/`003` (confirmed via `grep -h '^id: "0' content/episodes/*.md`).
Slug `skill-tool-boundaries` has no collision anywhere under `content/briefs/` or
`content/episodes/` (checked before authoring). `dt content-lint` caught a real defect on
first pass -- Z020, briefs must be named `<id>-<slug>.md` (the same convention protocols/episodes
use), not bare `<slug>.md` -- fixed by rename, then relinted clean.

### 4. `dt brief-derive` -- genuine external blocker, not a code bug in this repo

Ran the real command four times this session (never the fast/estimated iteration path --
brief-derive has no such fast mode; the LLM suggester call is inherently the slow, real
one). Evidence trail is in the ledger above in full; summarized: 3-of-4 attempts died
with a bare `fetch failed` (an unwrapped Node/undici `TypeError`, the network layer never
producing an HTTP response at all), 1-of-4 attempt succeeded through the network call and
died on a real, correctly-caught content-validation error instead (Mator's beat labeled
with an out-of-canon `explainer` register). A standalone control `fetch()` to the same
`api.studio.nebius.com/v1/chat/completions` endpoint from the same worktree succeeded
(got a real 401 on a malformed unauthenticated probe, proving DNS/TLS/routing all work).
`NEBIUS_API_KEY` is present in `.env` (235 chars; verified length only, never printed --
`.env` reads are mechanically denied to this seat regardless). This is intermittent
connection-level flakiness against the live third-party endpoint under the real,
multi-second structured-completion POST specifically -- not a missing credential, not
total egress loss, and not (per the source code read) a client-side timeout/abort (no
`AbortController` exists anywhere in the call chain, so `fetch failed` cannot be a
self-inflicted timeout either).

Per the spawn instruction's own explicit stop condition ("If you hit a genuine
credential/API blocker... STOP and report -- don't blind-retry or silently degrade
quality"), four real attempts (a bounded, evidence-gathering sample, not an indefinite
loop) is where this stream stopped. The `--local` Ollama fallback the CLI itself
documents (`--local[=model]`, no network egress, no API key) was deliberately **not**
used to route around this blocker without a ruling: it would change which model actually
authored the episode, and the spawn instruction was explicit that "end-to-end using
LLMaLS" is a load-bearing constraint of this task, not a detail to relax unilaterally
under a network hiccup.

## Discipline ledger (gaps a gate caught, this rev)

- `dt content-lint` caught the brief filename convention violation (Z020) before any
  derive attempt -- fixed same session.
- `dt brief-derive`'s own schema validator (not a repo gate, but the suggester's
  internal register-taxonomy check) correctly rejected an out-of-canon Mator register
  before it could reach a frozen `content/episodes/` file -- confirms the freeze
  discipline's validation actually holds under a real (if one-off) LLM labeling miss.
- `git push` failed once on the pre-push gate's own `vitest` suite -- `@sa/studio`'s
  `postiz-watcher.test.ts` "independent folders" case timed out waiting on a 3000ms
  filesystem-watcher event. Verified via `git diff HEAD~1 HEAD --stat` that this
  stream's one commit touches only `content/briefs/004-skill-tool-boundaries.md` --
  zero files in `@sa/studio` or anywhere near the watcher. Re-ran the exact same push
  once (a legitimate re-run of a timing-flaky, unrelated test, not a repeat of unverified
  own work) and it passed clean second try, confirming the first failure was a
  pre-existing flake and not something this stream's change caused or should paper over
  silently -- recorded here rather than left unmentioned.
- Caught my own process-management mistake mid-session: per `.claude/WORK-REPO.md`'s
  "LONG-RUNNING JOBS YOU START YOURSELF" section, a stream's own self-started subprocess
  never generates a Master-style completion notification; I initially (wrongly) armed a
  Monitor and ended my turn waiting on it, which would have hung forever. Corrected
  after Master's course-correction: blocked directly on the real OS process / output file
  for every subsequent long-running command in this session (the four `brief-derive`
  attempts, the diagnostic re-run, both `git push` attempts).

## What is NOT done -- restaufwand: 4

1. `dt brief-derive --brief=004-skill-tool-boundaries --target=episode` needs to
   actually succeed once (network-dependent, outside this stream's control to force;
   a fresh attempt on a later session/host may simply work -- the failure rate observed
   was 75%, not 100%).
2. Freeze the resulting `content/episodes/004-skill-tool-boundaries.md` by committing
   it (byte-identical-labels-untouched / differing-labels-fail-loud freeze discipline
   applies automatically per `generateFromBrief`'s own contract -- no extra step needed
   beyond `git add && git commit`).
3. `dt episode-compile` -> `dt episode-materialize` -> `dt episode-render
   --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social` (the real render,
   never `episode-render-fast` for the ship artifact, per spawn instruction). Expect
   real wall-clock time (~2min render alone, plus materialize's real TTS/ASR calls).
4. Operator-eyes verification: confirm the final MP4 exists on disk at
   `$SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/*.mp4` via `ls`, check
   non-trivial size/duration via `ffprobe`, and pull at least one midpoint still via
   `dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16` for a real
   visual check -- none of this can happen before step 1 unblocks.

## Resume pointer for whoever picks this back up (may be this same stream, next session)

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short                              # should be clean, on stream/rasa-episode
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: inspect content/episodes/004-skill-tool-boundaries.md, confirm Mator's
# registers are all in {default, confused, realising, excited} before freezing (the one
# labeling failure already observed), then:
git add content/episodes/004-skill-tool-boundaries.md content/episodes/004-skill-tool-boundaries.labels.json
git commit -m "feat(content): freeze 004-skill-tool-boundaries episode from brief-derive"
npx dt episode-compile --episode=004-skill-tool-boundaries
npx dt episode-materialize --episode=004-skill-tool-boundaries
npx dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social
npx dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16
ls -la "$SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/"
```

If `brief-derive` fails with `fetch failed` again on the next attempt, that is further
evidence toward a real, worth-escalating Nebius-endpoint reliability problem (not
something this stream can fix -- `NebiusLlmClient` has no retry/backoff built in,
noted in the ledger above as a small worthwhile follow-up, out of scope here). If it
fails again with a *different* register-validation error, that is a brief-writing
problem this stream should fix directly (rewrite the offending beat's dialogue to read
less expository for whichever character got mislabeled) rather than a network issue.

## Channel audit

All decisions and this escalation are filed in this SOW; no side-channel chat decisions
this session. The one mid-session correction (self-started-subprocess polling
discipline) came from Master via the coordinator channel and is recorded above in the
discipline ledger, not silently absorbed.

## Merge ritual note

Per spawn instruction: this stream does NOT merge to main. Branch `stream/rasa-episode`
is pushed to origin (`a56d69e9`, confirmed present on `origin/stream/rasa-episode` after
one legitimate retry past an unrelated pre-existing test flake). No merge-back is ready
yet regardless -- the episode itself does not exist on disk past the brief stage, so
there is nothing to gate with `dt verify` as a *ship* artifact yet (the branch's `dt
verify`-shaped pre-push gate already ran twice as a side effect of pushing, both times
clean on this stream's own content).
