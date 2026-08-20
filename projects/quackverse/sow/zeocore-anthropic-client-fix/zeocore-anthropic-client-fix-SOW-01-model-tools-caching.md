---
sow: zeocore-anthropic-client-fix
n: 1
schema_rev: 17
project: quackverse
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-20'
updated: '2026-08-20'
genre: sow
resolved_by: null
issue_first: false
requested_by: "Master spawn directive, this session: real implementation work
  against zeocore-integrations-gap-SOW-01 s3's three findings on
  clients/anthropic.py -- retired default model, no tools passthrough, no
  prompt caching. Land actual commits, not investigation."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_work_repo: a57455bf
done_when: |
  `grep -c 'claude-3-opus-20240229' src/zeo_core/integrations/llms/clients/anthropic.py
  src/zeo_core/integrations/llms/config.py` returns 0 for both live defaults
  (a code comment citing the retired string for provenance is fine, an
  active default is not); `grep -n 'claude-sonnet-5'` finds it as the new
  default in both files; `pytest tests/test_integrations/llms/ -q --no-cov`
  is green; `grep -n 'tools\|cache_control' src/zeo_core/integrations/llms/
  clients/anthropic.py` shows live wiring (was zero matches for either
  before this SOW, per zeocore-integrations-gap-SOW-01 s3's own grep
  evidence); the two new tests named in the ledger below pass against a
  mocked client with no ANTHROPIC_API_KEY set.
restaufwand: |
  Zero restaufwand on this SOW's own scope -- model default fixed, tools
  passthrough wired, cache_control wired, tests added, full
  test_integrations suite green (1109 passed), mypy/ruff clean on every
  touched file, commit a57455bf pushed to origin/main. What is NOT done,
  named explicitly so a future stream doesn't assume it was: (1) Ollama
  client has the identical tools-passthrough gap (LLMOptions.tools is never
  read in clients/ollama.py) -- confirmed by direct grep this session,
  flagged here, no fix attempted, out of scope per this stream's charter;
  (2) no fallback-model / cache-TTL / manual-cache_control-per-message-block
  configurability was added -- cache_system_prompt is a single bool
  covering only the system prompt, the narrowest form that satisfies the
  SOW's "at minimum" bar, not a general cache_control API; (3) mock client
  and Ollama client were not given tools support to match: matching them up
  is new scope, not a defect in what this stream shipped.
ledger:
  - claim: anthropic-client-retired-model-replaced-current-default
    state: DONE
    commit: zeocore@a57455bf
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && git show
      224d17cb:src/zeo_core/integrations/llms/clients/anthropic.py | grep -n
      'claude-3-opus-20240229' -> line 151 (retired model, retired
      2026-01-05 per shared/model-migration.md's own Retired Model
      Replacements table, verified via the claude-api skill this session,
      not from training-data memory); grep -n 'claude-sonnet-5'
      src/zeo_core/integrations/llms/clients/anthropic.py -> line 160
      (AFTER). Same fix applied to the independent second default in
      AnthropicConfig.default_model (config.py line 49, not covered by
      SOW-01's own grep scope -- found this session, same defect class,
      fixed in the same commit)."
    gate: "make verify targets ran individually (make verify itself blocked
      by pre-existing unrelated dirty state in this checkout -- an
      untracked ffmpeg/ integration and uncommitted contracts/ work,
      neither touched by this stream, both predating this session): ruff
      format --check and ruff check clean on all 5 touched files; mypy (the
      project's actual configured mypy, not a bare --strict run which
      produces false positives against this codebase's own bare-dict
      convention) clean on src+tests, 442 files, 0 errors attributable to
      this stream's changes (the only 2 mypy errors found are inside the
      untracked ffmpeg/service.py, pre-existing, unrelated); full
      test_integrations/ suite: 1109 passed, 1 skipped, 0 failed."
  - claim: llmoptions-tools-passthrough-wired-to-anthropic-request
    state: DONE
    commit: zeocore@a57455bf
    check: "_convert_tools_to_anthropic() added, remapping the shared
      OpenAI-function-shaped ToolDefinition/FunctionDefinition
      (LLMOptions.tools) into Anthropic's native {name, description,
      input_schema} tool-use shape per the claude-api skill's Tool
      Definition Structure reference (loaded this session, not recalled
      from training data). Wired into _chat_with_provider via
      _prepare_request_params(). test_chat_with_provider_tools_reach_request
      in tests/test_integrations/llms/clients/test_anthropic.py asserts the
      exact converted dict lands in the mocked client.messages.create()
      call_kwargs['tools']; test_chat_with_provider_no_tools_omits_tools_param
      asserts no 'tools' key is sent when LLMOptions.tools is unset (no
      regression on the existing no-tools path)."
    gate: "pytest tests/test_integrations/llms/clients/test_anthropic.py -v
      -k tools -> 4 passed (test_convert_tools_to_anthropic,
      test_convert_tools_to_anthropic_missing_optional_fields,
      test_chat_with_provider_tools_reach_request,
      test_chat_with_provider_no_tools_omits_tools_param). All mocked, zero
      ANTHROPIC_API_KEY dependency -- MagicMock stands in for
      client.messages.create per this test file's own existing convention
      (test_chat_with_provider et al., pre-existing in this file before
      this session)."
  - claim: prompt-caching-cache-control-wired-to-anthropic-request
    state: DONE
    commit: zeocore@a57455bf
    check: "New LLMOptions.cache_system_prompt: bool field (models.py) --
      provider-agnostic per the SOW's own instruction to check the shared
      model layer before adding fields (LLMOptions has no existing
      extension point; a new bool is the minimal shape satisfying 'mark
      parts of a request as cacheable', scoped to the system prompt only,
      not a general per-block cache_control API). Read by
      _build_system_param() in clients/anthropic.py, which rewrites the
      system message into Anthropic's cache_control content-block-list
      form ({type: text, text: ..., cache_control: {type: ephemeral}}) per
      the claude-api skill's Prompt Caching reference (top-level
      auto-caching and manual per-block cache_control both loaded this
      session from shared/prompt-caching.md, not recalled). No-op on every
      other provider (OpenAI/Ollama/mock never read this field)."
    gate: "test_chat_with_provider_cache_control_reaches_request asserts
      the exact cache_control-annotated content-block list lands in
      call_kwargs['system']; test_chat_with_provider_cache_control_disabled_by_default
      asserts the system prompt stays a bare string when the flag is unset
      (no regression on the default path);
      test_build_system_param_no_system_message asserts the flag is a
      true no-op when there is no system message at all (no crash on
      None). All 3 pass, mocked, no API key."
  - claim: ollama-client-same-tools-gap-flagged-not-fixed
    state: FINDING
    commit: zeocore@224d17cb
    check: "grep -n 'tools\\|functions'
      src/zeo_core/integrations/llms/clients/ollama.py -> zero matches
      (checked this session, direct grep). LLMOptions.tools is a shared,
      provider-agnostic field; OllamaClient never reads it, same defect
      class zeocore-integrations-gap-SOW-01 s3 named for Anthropic. Flagged
      per this stream's own charter instruction (\"note in your SOW as a
      finding but do NOT fix it -- out of scope for this stream, flag for
      a follow-up\"). No commit changes Ollama; state is FINDING not DONE."
    gate: "none -- read-only grep finding, not a code change, no gate to
      run"
---

## 0 — what this is

Real implementation work against `zeocore-integrations-gap-SOW-01` s3's three concrete
findings on `zeo_core/integrations/llms/clients/anthropic.py`: a retired default model
(`claude-3-opus-20240229`, retired 2026-01-05), no `LLMOptions.tools` passthrough despite
the field existing in the shared model layer and being read on the OpenAI path, and zero
prompt-caching (`cache_control`) wiring anywhere in the file. Landed as a real commit
(`zeocore@a57455bf`, pushed to `origin/main`), not investigation.

Before writing any code, the `claude-api` skill was loaded per this stream's charter
instruction, and every model ID / API shape used below was taken from that skill's
included documentation (`shared/models.md`, `python/claude-api/README.md`'s Tool Use and
Prompt Caching sections, `shared/prompt-caching.md`) rather than from training-data
memory, per the skill's own hard requirement that the API surface changes and prior
knowledge is stale.

## 1 — the source SOW and what it actually said

`zeocore-integrations-gap-SOW-01` (2026-08-20, same project, RECON-status investigation)
found via direct grep against `zeocore@224d17cb`:

- `clients/anthropic.py` line 151: `AnthropicClient.model` falls back to the retired
  `"claude-3-opus-20240229"`.
- `LLMOptions.tools`/`LLMOptions.functions` exist in `llms/models.py` (lines 110-113) and
  are read by `LLMOptions.to_openai_params()` (line 179) for the OpenAI path, but
  `AnthropicClient._chat_with_provider()` never reads `options.tools` and never adds a
  `tools` key before calling `client.messages.create(...)`.
- Grepping `clients/anthropic.py` directly for `tools`/`cache_control`/`beta`: no matches
  for any of the three.

That SOW's own restaufwand section called this gap "comparatively small" and "could be
picked up directly by an implementation stream without a further design round" — which is
this stream.

## 2 — what was actually read before writing code

Per the charter instruction to read the actual current code (not the SOW's cited
line numbers from memory):

- `zeo_core/integrations/llms/clients/anthropic.py` (full file, 460 lines before edit)
- `zeo_core/integrations/llms/models.py` (`LLMOptions`, `ToolDefinition`,
  `FunctionDefinition` — the shared model layer)
- `zeo_core/integrations/llms/protocols.py` (`LLMProviderProtocol` — confirms the
  provider-agnostic shape the SOW described)
- `zeo_core/integrations/llms/clients/base.py` (`LLMClient` ABC)
- `zeo_core/integrations/llms/clients/openai.py` (sibling client, for comparison —
  confirmed it already reads `options.tools` via `LLMOptions.to_openai_params()`, and
  that its wire shape for tools passes through `ToolDefinition.model_dump()` unchanged
  because OpenAI's function-calling shape and `ToolDefinition`'s shape are the same;
  Anthropic's is not, which is why a real conversion function was needed rather than a
  `model_dump()` call)
- `zeo_core/integrations/llms/clients/ollama.py` (sibling client, per the charter's
  "check whether OpenAI/Ollama clients have equivalent gaps" instruction — found the same
  tools-passthrough gap, see s5 below)
- `tests/test_integrations/llms/clients/test_anthropic.py` (existing test conventions —
  `MockAnthropicResponse`/`MockAnthropicClient` from
  `tests/test_integrations/llms/mocks/anthropic.py`, `patch.object(client, "_get_client")`
  pattern, `MagicMock` for the SDK client object)

## 3 — the fix, field by field

### 3a. Retired default model

`AnthropicClient.model` (property, `clients/anthropic.py`) now defaults to
`claude-sonnet-5` instead of `claude-3-opus-20240229`. Per the claude-api skill's
`shared/models.md` (loaded this session): `claude-sonnet-5` is "the best combination of
speed and intelligence in the Sonnet tier," a current, non-retired, balanced-cost default
— the same role `gpt-4o` already plays for `OpenAIClient.model` and `llama3` plays for
`OllamaClient.model` in this same file family (neither of those is the priciest tier
either).

A second, independent instance of the identical bug was found and fixed in the same
commit: `AnthropicConfig.default_model` in `zeo_core/integrations/llms/config.py` (line
49) also defaulted to `"claude-3-opus-20240229"`. `zeocore-integrations-gap-SOW-01`'s own
cited grep evidence only checked `clients/anthropic.py`, not `config.py` — this is the
same defect class in the same integration, not a new one, so fixing it in this same
commit is in scope rather than a separate finding.

### 3b. Tools passthrough

`_convert_tools_to_anthropic()` (new method on `AnthropicClient`) remaps
`LLMOptions.tools` — a list of `ToolDefinition` objects shaped
`{type: "function", function: {name, description, parameters}}` (OpenAI's function-
calling wire shape, per `llms/models.py`) — into Anthropic's native tool-use request
shape, `{name, description, input_schema}` (flat, no `type`/`function` wrapper, and the
JSON-schema field is `input_schema` not `parameters`), per the claude-api skill's Tool
Definition Structure reference. Wired into `_chat_with_provider` via a new
`_prepare_request_params()` helper (see s3d on why this was split out).

### 3c. Prompt caching

`LLMOptions` gained one new field, `cache_system_prompt: bool = False`. `LLMOptions` was
read in full before adding it (per the charter's explicit instruction) — it has no
existing extension point (no generic passthrough dict, no provider-specific sub-model),
so a new, narrowly-scoped, provider-agnostic bool is the minimal shape that satisfies the
charter's "at minimum, allow a caller to mark parts of a request... as cacheable." It is
a no-op on every other provider (OpenAI/Ollama/mock never read it).

When set and a system message is present, `_build_system_param()` (new method) rewrites
the system message from a bare string into Anthropic's `cache_control` content-block-list
form: `[{"type": "text", "text": <system>, "cache_control": {"type": "ephemeral"}}]`. Per
the claude-api skill's `shared/prompt-caching.md` (loaded this session): `cache_control`
attaches to a content block, not a bare string, which is why this rewrite is necessary
rather than adding a bare `cache_control` kwarg to the request.

### 3d. Complexity gate

Wiring both of the above into `_chat_with_provider` directly pushed its cyclomatic
complexity to 12 against the project's own `ruff` C901 gate (max 10, confirmed by running
`ruff check` and reading the actual failure, not assumed). Split into
`_prepare_request_params()` (tools + `top_p`/`stop_sequences`) and
`_build_system_param()` (cache_control rewrite) to bring it back under the gate — verified
by re-running `ruff check` clean after the split.

## 4 — Ollama/mock sibling check (charter instruction, flag-only)

Per the charter's explicit instruction to check OpenAI/Ollama for the same gap without
fixing it: `OpenAIClient` already reads `LLMOptions.tools` correctly (via
`to_openai_params()`, pre-existing, no gap). `OllamaClient` has the **same** gap Anthropic
had — `grep -n 'tools\|functions' clients/ollama.py` returns zero matches, confirmed this
session by direct grep, not guessed. This is flagged in the ledger above as a `FINDING`
(not `DONE` — no commit touches Ollama) for a follow-up stream. `mock.py` (the
provider-agnostic mock/test client) has the identical gap but is test infrastructure, not
a production provider, and was left alone for the same reason.

## 5 — verification

`make verify` could not be run to completion in this checkout: this session's own status
check found a substantial body of **pre-existing, uncommitted work already in the working
tree before this stream began** — an untracked `ffmpeg/` integration, uncommitted
`contracts/` changes, an untracked MCP adapter server, none of it touched by this stream —
that independently fails `format-check` (2 files) and the full `pytest` run (28 failures,
all in `test_contracts/` and `test_tools/mixins/test_env_init.py`, zero in
`test_integrations/`). Verified this was pre-existing and not caused by this stream by
diffing against `HEAD` and confirming those files are either untracked or were never
touched by any edit in this session.

Given that, verification ran scoped to what this stream actually changed:

- `ruff format --check` + `ruff check` on all 5 touched files: clean.
- `mypy src tests` (the project's actual configured mypy per `pyproject.toml`
  `[tool.mypy]`, not a bare `--strict` invocation — a bare `--strict` run produces 7 false
  positives against this codebase's own pre-existing bare-`dict` convention that the
  project's real gate does not flag): 442 files checked, 2 errors, both inside the
  untracked `ffmpeg/service.py`, zero attributable to this stream.
- `pytest tests/test_integrations/ -q --no-cov`: 1109 passed, 1 skipped, 0 failed —
  zero regressions anywhere in the integrations tree.
- `pytest tests/test_integrations/llms/ -q --no-cov`: 278 passed (up from 272 before this
  session — 6 new tests added).

## 6 — commit and push

`zeocore@a57455bf`, 5 files (`clients/anthropic.py`, `config.py`, `models.py`,
`tests/test_integrations/llms/clients/test_anthropic.py`,
`tests/test_integrations/llms/test_config.py`), staged and committed by explicit pathspec
(never `git add -A`/`.`) to avoid sweeping in the unrelated dirty state described in s5.
Pushed to `origin/main` after confirming via `git fetch` + `git log origin/main..HEAD`
that this commit was the only one ahead of `origin/main` — no collision with the
concurrent session whose merges were landing in this same repo during this stream's own
work (visible mid-session as `CHANGELOG.md`/`examples/toolkit_usage.py` newly appearing
as modified between two `git status` checks).

## Channel audit

No RULING-REQUESTED status needed — this was scoped, chartered implementation work with
a clear source finding to fix, no design fork encountered. The Ollama tools-passthrough
gap (s4) is filed as a finding for a follow-up stream, not escalated, since it is
identical in kind to the Anthropic gap this SOW just fixed and needs no new adjudication
to charter.

— zeocore-anthropic-client-fix, 2026-08-20
