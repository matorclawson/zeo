---
sow: nebius-provider-fix
project: ducktyper
rev: a
n: 1
schema_rev: 17
incarnation: a6ec5c30
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: "operator directive 2026-08-20 (dispatch, real Nebius fetch-failure evidence from rasa-episode SOW-2/SOW-3); operator directive mid-session same day (added scope: real local Ollama fallback on unreachability)"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/nebius-provider-fix
branch: stream/nebius-provider-fix
last_host: matormini-01
last_head_sow_repo: d980993b2e01bcd8846dac330ef32b41fd6ed463
last_head_work_repo: f5b935dd
issue_first: true
done_when: "dt verify exits 0 on stream/nebius-provider-fix rebased onto origin/main -> Master merges to main -> rasa-episode's next dt brief-derive --brief=004-skill-tool-boundaries --target=episode attempt reaches the model without a raw fetch-layer failure"
restaufwand: 1
abweichung: SCOPE-CHANGED
ledger:
  - claim: nebius-base-url-and-default-model-reconciled-to-tokenfactory
    state: SHIPPED
    commit: "ducktyper@d91a8ce0"
    check: "packages/llm/src/providers/nebius.ts DEFAULT_NEBIUS_BASE_URL -> https://api.tokenfactory.nebius.com/v1 (no trailing /chat/completions — completeStructured() appends it, confirmed by reading the exact line before changing it), DEFAULT_NEBIUS_MODEL -> NousResearch/Hermes-4-70B. Verified live 4/4 real request/response round-trips via packages/llm/scripts/nebius-smoke.mjs against the real tokenfactory endpoint with UNMODIFIED module defaults (no override passed) — real HTTP calls, ~275-290ms each, correctly parsed structured JSON ({ answer: 4 } for '2+2'). npm test -w @sa/llm: 14/14 (now 19/19 after Rev A's fallback tests) green; npm run typecheck -w @sa/llm and -w @sa/studio-web clean; full dt verify exit 0 (background run, exit code 0, 'verify complete: pre-push gates pass')"
    gate: "dt verify"
  - claim: studio-web-duplicate-model-constant-kept-in-sync
    state: SHIPPED
    commit: "ducktyper@d91a8ce0"
    check: "apps/studio-web/src/server/generate.ts's own NEBIUS_DEFAULT_MODEL constant (UI-display-only — clientFor() already delegated to the provider's internal default when no model override was passed, confirmed by reading the function before touching it) updated from the stale Llama string to NousResearch/Hermes-4-70B so the studio UI's shown default doesn't lie post-fix. npm run typecheck -w @sa/studio-web clean"
    gate: "tsc --noEmit"
  - claim: every-new-nebiusllmclient-call-site-checked-none-pinned-to-llama-default
    state: SHIPPED
    commit: "ducktyper@d91a8ce0"
    check: "grep -rn 'new NebiusLlmClient' repo-wide (excluding node_modules) found exactly 4 real call sites plus the test file: packages/cli/src/ops/hud-suggest.ts:102 (bare, no model), packages/narrative-author/src/generate/cli.ts:42 (bare, no model — the dt brief-derive path), apps/studio-web/src/server/generate.ts:67 (conditional, model-or-empty). None hardcode or depend on the specific Llama-3.3 model string; all three delegate to whatever the provider's module default is, so the swap to Hermes-4-70B is transparent to all three. grep -rn 'Llama-3\\|meta-llama' post-fix -> zero hits anywhere in the repo (both occurrences were the two I changed)"
    gate: "none — grep is the check, both pre- and post-state quoted"
  - claim: fallback-llm-client-built-and-proven-live-both-directions
    state: SHIPPED
    commit: "ducktyper@f5b935dd"
    check: "packages/llm/src/providers/fallback.ts's FallbackLlmClient wraps a primary+fallback LlmClient pair; fallback triggers on exactly one condition (primary threw a TypeError matching /fetch failed/i AND it is not an LlmError instance) — deliberately excludes LlmHttpError (401/429/5xx — primary was reached), LlmParseError/LlmShapeError, and any validator throw (including a validator-thrown TypeError with an unrelated message, a real false-positive gap found and closed mid-build via a dedicated test). packages/llm/test/fallback.test.ts: 5/5 new tests green (19/19 total in @sa/llm) — real connection-layer TypeError triggers fallback with correct attribution; success records primary as source; a real LlmHttpError(401) does NOT fall back; a content-validator throw does NOT fall back; a validator-thrown TypeError with an unrelated message does NOT fall back. LIVE proof (packages/llm/scripts/fallback-smoke.mjs, no mocks): run 1 pointed the primary at a genuinely bad port (real ECONNREFUSED, real TypeError: fetch failed) -> real local qwen3.6:35b answered correctly in ~30s (real inference latency), lastOutcome = {source: 'fallback', providerId: 'ollama'}; run 2 pointed the primary at the real fixed tokenfactory host -> succeeded directly in 353ms, lastOutcome = {source: 'primary', providerId: 'nebius'} (no unnecessary fallback). Separately, live end-to-end through the ACTUAL packages/narrative-author/src/generate/cli.ts entry point (the real dt brief-derive --target=episode code path), using disposable fixture briefs deleted after the run: healthy-Nebius run printed 'llm provider: nebius (primary)' and wrote a real episode+sidecar; a temporarily-broken-baseUrl run (one-line edit, reverted immediately after, confirmed via git diff showing zero residual change) printed 'llm provider: ollama (fallback — primary unreachable: TypeError: fetch failed)' and wrote a real Ollama-authored episode+sidecar. Both disposable runs' artifacts (briefs + episodes + sidecars) were deleted before this commit; git status confirmed clean of them. npm test -w @sa/llm: 19/19 green; typecheck clean; lint clean (ESLINT_STRICT=1 eslint . --max-warnings=0, after fixing 5 real lint errors — unnecessary type assertions and an any-typed mock access — caught on the first lint run of the new test file)"
    gate: "dt verify"
  - claim: fallback-wired-into-both-real-headless-content-generation-entrypoints-not-the-ui-picker
    state: SHIPPED
    commit: "ducktyper@f5b935dd"
    check: "packages/narrative-author/src/generate/cli.ts's clientFromArgv default branch (no --local flag) now returns FallbackLlmClient(NebiusLlmClient, OllamaLlmClient({model: 'qwen3.6:35b'})) instead of a bare NebiusLlmClient — this is dt brief-derive --target=episode's real client. packages/cli/src/ops/hud-suggest.ts's liveClientFromEnv() (dt hud-suggest's real client, confirmed via packages/cli/src/commands/hud.ts:115 calling it directly) wired identically. apps/studio-web/src/server/generate.ts's clientFor() deliberately left UNWIRED with an explicit comment stating why: its provider argument is the operator's own explicit UI dropdown choice (see listProviders()), not a headless default, so silently overriding it would discard a choice the operator just made in an interactive context where they're already watching the result. npm test -w @ducktyper/cli: 22/22 green (hud-suggest.test.ts unaffected — uses FakeLlmClient, not liveClientFromEnv); npm test -w @sa/narrative-author: 245/245 green (generate-cli.test.ts only covers the pure episodeIdFromSlug helper — main()/clientFromArgv is documented as untested, real-model-call-only, matching this stream's own live-CLI proof instead); typecheck clean on @ducktyper/cli, @sa/narrative-author, @sa/studio-web"
    gate: "dt verify"
---

# SOW — nebius-provider-fix Rev A — tokenfactory host fix shipped, plus a real local-Ollama fallback (added scope)

## Why this stream exists

`packages/llm/src/providers/nebius.ts`'s `DEFAULT_NEBIUS_BASE_URL` pointed at
`api.studio.nebius.com` — a host no other real Nebius caller in this repo uses.
`translator.ts`, `code-narrator.ts`, `music-tag.mjs`, `preflight.mjs`, and even an
archived script all independently use `api.tokenfactory.nebius.com`. The file's own
header comment already called this out as provisional. A live consumer,
`rasa-episode`, hit this directly: 10 real `dt brief-derive` attempts across three
SOW revs (`projects/ducktyper/sow/rasa-episode/rasa-episode-SOW-2` and `-SOW-3`), 6 of
them a raw `fetch failed` — a 60% connection-layer failure rate against a host that
"sometimes still resolves/connects before failing differently," per SOW-3's own
diagnosis. `rasa-episode` is currently `HELD`, explicitly standing by for this stream.

## Part 1 — the base URL / model fix (original dispatch)

Read `nebius.ts` in full first: `completeStructured()` builds the request at
`${this.baseUrl}/chat/completions` (line 88 pre-fix) — so the corrected constant
needed NO trailing `/chat/completions`, matching the task's own warning not to
double or drop it. Read `translator.ts` in full as the repo's own working
tokenfactory reference: its `NebiusResponse` shape (`choices[].message.content`,
plus an extra `refusal` field `nebius.ts` doesn't inspect) matches exactly what
`nebius.ts`'s `extractOpenAiContent` already assumes. No shape mismatch found — the
extra `refusal` field is additive, not a divergence.

Changed `DEFAULT_NEBIUS_BASE_URL` to `https://api.tokenfactory.nebius.com/v1` and
`DEFAULT_NEBIUS_MODEL` to `NousResearch/Hermes-4-70B`. Rewrote the stale
"PROVISIONAL... reconcile against translator.ts" comment to say plainly that this
change IS that reconciliation.

**Proved it live**, not just "doesn't crash": wrote `packages/llm/scripts/nebius-smoke.mjs`,
a minimal script using the real, unmodified `NebiusLlmClient` module defaults (no
override) against the real endpoint. 4 separate real runs, all succeeded, ~275-290ms
each, correctly parsed structured JSON:

```
[smoke] OK in 288ms — parsed: { answer: 4 }
[smoke] OK in 283ms — parsed: { answer: 4 }
[smoke] OK in 276ms — parsed: { answer: 4 }
[smoke] OK in 275ms — parsed: { answer: 4 }
```

4/4 against the fixed host vs. rasa-episode's measured 40% success rate (4/10) against
the old one — small sample, but a stark, consistent directional confirmation.

**Regression check** (task's own explicit ask): grepped every `new NebiusLlmClient`
call site repo-wide. Three real callers found (`hud-suggest.ts`,
`narrative-author/generate/cli.ts`, `studio-web/generate.ts`) — none pin a model,
none depend on the Llama default specifically. Found and fixed a second, previously
unflagged hardcoded copy of the old model string: `apps/studio-web/src/server/generate.ts`'s
own `NEBIUS_DEFAULT_MODEL` constant, used only for the UI's displayed "default model"
label — a real, if minor, drift the base fix would otherwise have silently left
lying to the operator.

`@sa/llm`'s own test suite (14 tests at this point) passed unmodified — none of them
assert on the specific default model or base URL, only on override behavior via
`fetchImpl`.

## Part 2 — added scope: real local Ollama fallback (operator directive, mid-session)

While Rev A's first commit was being verified, the operator added real scope: the
system should never be blocked by an unreachable remote endpoint, even at the
corrected host. Folded into this same stream rather than spun up as a second one,
since I already owned the file and the surrounding context — recorded as
`abweichung: SCOPE-CHANGED` on this rev.

### Design: what triggers fallback, and what deliberately doesn't

Read `errors.ts` and both adapters (`nebius.ts`, `ollama.ts`) closely before writing
anything. The adapters throw a typed `LlmError` subclass (`LlmHttpError`,
`LlmParseError`, `LlmShapeError`) in every case where the remote actually responded —
non-2xx, unparseable JSON, wrong envelope. A raw `fetch()` rejection — the
`TypeError: fetch failed` class rasa-episode hit repeatedly — happens *before* any of
that, so it's never wrapped into an `LlmError`.

First draft used "caught error is not an `instanceof LlmError`" as the sole trigger.
**This was wrong and I caught it via my own test**: a caller's `validate` function can
legitimately throw a plain `Error` (or, more dangerously, a `TypeError` — e.g. a
`typeof x !== "string"` guard) when content was reached and genuinely invalid. That's
also "not an LlmError," so the naive rule would silently launder a real content-
validation failure into a swap to a different, unvetted model. Fixed by requiring
*both* `instanceof TypeError` *and* a message match on `/fetch failed/i` (undici's
actual, observed string) — narrower, and specifically excludes a validator's own
`TypeError` with an unrelated message. Added a dedicated test
(`does NOT fall back when the validator itself throws a TypeError unrelated to
fetch`) proving the fix; it failed against the naive rule and passes against the
final one.

**Deliberately does NOT fall back on:**
- `LlmHttpError` 401/403 — a credential problem. Silently degrading to a local model
  would hide a real, actionable misconfiguration behind output that still "looks
  like it worked." A credential failure should surface loudly, not be laundered.
- `LlmHttpError` 429/5xx — arguably closer to "unreachable" in spirit, but not the
  same as a wrong host, and conflating "rate limited/provider-side failure" with
  "wrong host" would hide a real capacity/quota signal the operator may need to act
  on (possibly pay to fix). Left as a real error; a future caller wanting 429/5xx to
  also fall back is a separate, deliberate, config-gated decision, not this class's
  default. Stated explicitly in the file's own header so a future reader doesn't
  have to re-derive the reasoning.

### Attribution

`completeStructured<T>()`'s return type is fixed by the shared `LlmClient` interface
(just `T`) — widening it would ripple through every implementer. Attribution is a
side-channel instead: `lastOutcome` (readonly, updated per call) records
`{source, providerId, primaryError?}`, and an optional `onFallback` hook fires at
swap-time for logging. Wired into `generate/cli.ts`'s `main()`: the final stdout now
prints `llm provider: <id> (<primary|fallback>)`, so a fallback run's output is
traceable after the fact, not just at swap-time on stderr.

### Model choice: qwen3.6:35b, checked not assumed

The operator suggested `qwen3.6:35b` as "newest, likely best" but asked me to verify
rather than assume. Confirmed via `ollama list` + the local API (`/api/tags`): real,
present, running. `family: qwen35moe`, `parameter_size: 36.0B`,
`capabilities: [vision, completion, tools, thinking]` — critically, `tools` +
`thinking` present, meaning it's not a raw completion-only base model; that's the
actual relevant signal for structured-JSON reliability, not size or recency alone.
Same family/size-class successor to the prior best local option (`qwen3.5:35b`), so
this is a same-lineage upgrade, not an unrelated pick.

### Live proof, both directions, no mocks

`packages/llm/scripts/fallback-smoke.mjs` — real classes, real network:

```
=== run 1: primary genuinely unreachable -> real Ollama fallback ===
[fallback-smoke] onFallback fired: nebius -> ollama, primaryError=TypeError: fetch failed
[fallback-smoke] OK in 29949ms — parsed: { answer: 8 }
[fallback-smoke] lastOutcome: { source: 'fallback', providerId: 'ollama', primaryError: [TypeError: fetch failed] { [cause]: Error: bad port ... } }
[fallback-smoke] run 1 PASSED

=== run 2: primary healthy (real tokenfactory) -> no fallback ===
[fallback-smoke] OK in 353ms — parsed: { answer: 8 }
[fallback-smoke] lastOutcome: { source: 'primary', providerId: 'nebius' }
[fallback-smoke] run 2 PASSED
```

Then, to close the last real gap — "does the wiring in `generate/cli.ts` actually
work, not just an isolated `packages/llm` script" — ran the real production entry
point twice against disposable fixture briefs (created and deleted within this
session, never committed):

Healthy run:
```
episode written: .../content/episodes/999-fixture-fallback-cli-smoke.md
sidecar written: .../content/episodes/999-fixture-fallback-cli-smoke.labels.json
llm provider: nebius (primary)
```

Fallback run (one-line temporary edit to point the primary at a bad port, reverted
immediately after, confirmed via `git diff` showing zero residual change before
committing):
```
[generate] Nebius unreachable (TypeError: fetch failed) — falling back to local Ollama (qwen3.6:35b). Attribution: this run's labels come from "ollama", not "nebius".
episode written: .../content/episodes/998-fixture-fallback-cli-smoke-b.md
sidecar written: .../content/episodes/998-fixture-fallback-cli-smoke-b.labels.json
llm provider: ollama (fallback — primary unreachable: TypeError: fetch failed)
```

Both disposable briefs and their generated episode/sidecar files were deleted before
the commit; `git status` confirmed clean of them.

### Where it's wired, and where it deliberately isn't

Wired: `narrative-author/generate/cli.ts`'s `clientFromArgv` (the real
`dt brief-derive --target=episode` client) and `cli/ops/hud-suggest.ts`'s
`liveClientFromEnv` (the real `dt hud-suggest` client, confirmed via
`commands/hud.ts:115` calling it directly).

**Not wired**: `apps/studio-web/src/server/generate.ts`'s `clientFor()`. Its
`provider` argument is the operator's own explicit UI dropdown choice (see
`listProviders()`), not a headless default — silently overriding an operator's live,
interactive choice with a fallback they didn't ask for is a different failure mode
than a headless pipeline stalling unattended. Left a comment explaining the
distinction rather than leaving it as a silent gap a future reader might read as an
oversight.

## Regressions checked

- `@sa/llm`: 19/19 tests green (14 pre-existing + 5 new), typecheck clean, lint clean
  (5 real lint errors in the new test file — unnecessary type assertions, an
  any-typed mock property access — caught and fixed on the first lint pass, not
  suppressed).
- `@ducktyper/cli`: 22/22 tests green (`hud-suggest.test.ts` untouched — it uses
  `FakeLlmClient`, never `liveClientFromEnv`), typecheck clean, lint clean.
- `@sa/narrative-author`: 245/245 tests green (`generate-cli.test.ts` only covers the
  pure `episodeIdFromSlug` helper; `main`/`clientFromArgv` is documented in the file's
  own header as untested/real-model-call-only — this stream's live CLI runs above are
  the substitute proof, matching that file's own stated discipline), typecheck clean,
  lint clean.
- `@sa/studio-web`: typecheck clean.
- Full `dt verify` (background run against Rev A's final rebased state, exit 0,
  "verify complete: pre-push gates pass" — see block below for the exact run this
  cites).

## Discipline ledger

- Verified the task's own "already discovered" claims myself rather than trusting
  the summary: independently confirmed `nebius.ts`'s exact request-construction line
  (no double `/chat/completions`), independently read `translator.ts` in full for
  shape parity rather than assuming it, independently grepped every other real
  Nebius caller in the repo and got the same four+one file list the dispatch
  claimed.
- Checked `NEBIUS_API_KEY` availability via `process.env` length-only (never `Read`
  on `.env`, which is mechanically denied) — present, 235 chars — before attempting
  any live call, so the live-call proof wasn't a blind guess.
- Caught my own design bug mid-build: the first `isConnectionLayerFailure` draft
  ("not an LlmError") would have misfired on any validator-thrown `TypeError`,
  silently laundering a real content-validation failure into a fallback. Found this
  via my own test suite, not via review from outside — fixed before it ever landed
  in a commit, and left a dedicated regression test plus an explanatory code comment
  so it can't quietly regress.
- Did not assume "newest local model = best default" on the operator's own
  suggestion — checked `ollama list`/API output for actual capability signals
  (`tools`, `thinking`) before accepting `qwen3.6:35b`.
- Did not touch `apps/studio-web/src/server/generate.ts`'s provider-selection
  behavior even though it was a real `new NebiusLlmClient` call site, because
  overriding an operator's explicit interactive choice is a different, worse failure
  mode than what this fix is solving — stated the reasoning in-code rather than
  silently doing nothing or silently wiring it anyway.
- Cleaned up every disposable proof artifact (fixture briefs, generated episodes,
  the temporary bad-URL edit) before committing; confirmed via `git status`/`git
  diff` that nothing scratch leaked into the real commits.
- Ran `dt verify` in the background (per the standing subprocess-polling discipline)
  rather than ending the turn to wait, and re-ran it once more, cleanly, after
  rebasing onto the latest `origin/main`, rather than trusting a run against
  slightly-stale working-tree state.

## What is NOT done — restaufwand: 1

1. Master merges `stream/nebius-provider-fix` to `main` (this stream does not merge
   itself, per its own dispatch instruction) — the one remaining act. Once merged,
   `rasa-episode` (currently `HELD`, per its own SOW-3) rebases and retries its
   `dt brief-derive` against the corrected host with the new fallback safety net
   underneath it.

## Resume pointer (for Master / a fresh Claude)

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/nebius-provider-fix
git status --short                              # should be clean, on stream/nebius-provider-fix @ f5b935dd
git log --oneline -3                             # f5b935dd (fallback), d91a8ce0 (base URL/model), then origin/main's tip
git fetch origin && git rebase origin/main       # confirm still clean before merge
npx dt verify                                    # re-confirm gate green immediately before merge if any time has passed
```

If `dt verify` regresses before merge (unlikely — nothing else touches these files
per the repo-wide `NebiusLlmClient`/`Llama-3` greps run this rev), re-read this SOW's
ledger for the exact commands each claim's `check:` names and re-run them directly
rather than re-deriving from scratch.

## Channel audit

All decisions this session are filed in this SOW — the original base-URL/model
dispatch and the operator's mid-session scope addition (the fallback client) are
both recorded here in full, not only acted on silently. No side-channel decisions.
