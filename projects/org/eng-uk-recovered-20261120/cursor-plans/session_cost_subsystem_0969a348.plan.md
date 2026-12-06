---
name: Session Cost Subsystem
overview: "Build a first-class sow-lint cost subsystem: ahead-of-work repo/corpus token×rate estimates, and after-run session usage→USD — with dated model rates, honest proxy labeling, and an optional free Anthropic count_tokens path for better Claude fidelity."
todos:
  - id: cost-module
    content: Add cost.py + dated model_rates.toml (load rates, USD math, tokenizer labels)
    status: completed
  - id: tokenizers
    content: Local tiktoken proxy + chars fallback; optional Anthropic count_tokens calibrate path
    status: completed
  - id: repo-cost
    content: Implement repo/corpus walk + --repo-cost CLI; rewire --kosten to shared estimator + USD
    status: completed
  - id: session-cost
    content: Implement --session-cost from transcript usage and/or session-costs.jsonl
    status: completed
  - id: tests
    content: Fixture tests for rates, local estimate, session parse; mock Anthropic; no network in CI
    status: completed
isProject: false
---

# Session cost subsystem for sow-lint

## Why this first

[`kosten`](src/sow_lint/core.py) today only sizes **corpus markdown** via `CHARS_PER_TOKEN = 3.6` and documents the gap: **session tokens are not measured**. Org Stop hooks paper over that with a dated rate table + transcript parse; digest only tails `tools/stream-instruments/session-costs.jsonl`. Cost is load-bearing for SOW work and is the least developed surface — ahead of `--resync-apply` / hooks install.

## Two products (same math)

```mermaid
flowchart LR
  subgraph ahead [Ahead of work]
    RepoFiles[repo or corpus files]
    TokLocal[local token proxy]
    Rates[model_rates.toml]
    RepoFiles --> TokLocal --> EstUSD[estimated USD floor]
    Rates --> EstUSD
  end
  subgraph after [After agent run]
    Transcript[transcript or session-costs.jsonl]
    Usage[input/output/cache tokens]
    Transcript --> Usage --> ActualUSD[session USD]
    Rates --> ActualUSD
  end
```

1. **Ahead:** “this tree is already ~N tokens / ~$X at model M before anyone starts.”
2. **After:** “this session used N_in / N_out (and cache if known) → ~$Y.”

Neither claims exact vendor billing; both print `ESTIMATE` / `DERIVED` and the rate `as_of` date.

## Locked design choices

- **Rates live in package data**, not code: e.g. [`src/sow_lint/data/model_rates.toml`](src/sow_lint/data/model_rates.toml) with `as_of`, per-model `input_per_mtok`, `output_per_mtok`, optional `cache_read_per_mtok` / `cache_write_per_mtok`. CLI `--model` selects a row; missing model fails closed with the known list.
- **Offline tokenizer default = tiktoken** (`cl100k_base`) as a **labeled OpenAI-BPE proxy** (replaces chars/3.6 as the primary estimator). Keep chars fallback if tiktoken is unavailable so the tool still works with zero extras. Surface in output: `tokenizer=tiktoken:cl100k_base (proxy; not Claude)`.
- **Optional Anthropic path** when `ANTHROPIC_API_KEY` is set and `--count-via anthropic`: call free [`POST /v1/messages/count_tokens`](https://platform.claude.com/docs/en/api/messages-count-tokens) for **calibration / critical files**, not a naive every-file blast on a 1M-token tree (rate limits). First cut: sample or fixed-tax files (CLAUDE.md, roles, authoring) + optional `--calibrate` that derives a `claude/tiktoken` ratio and applies it to the local walk. Full-tree Anthropic counting is out of v1.
- **Repo walk** for ahead-of-work: git-tracked text when inside a git repo (else walk with ignores: `.git`, `node_modules`, `__pycache__`, binaries by extension/null-byte). Report totals + top-N heaviest paths. Corpus mode keeps today’s stream/ruling/fixed-tax breakdown and plugs in the new estimator + USD.
- **Session after-run:** prefer **usage fields already in the transcript / cost log** (ground truth from the product) over re-tokenizing. Parse Claude Code transcript JSONL for `usage` / token fields when present; else read `tools/stream-instruments/session-costs.jsonl`. Multiply by the same rate table. Do **not** invent a second pricing formula in a bash Stop hook — hooks become thin wrappers that call sow-lint.
- **CLI:** keep `--kosten` (corpus artifact economy) but wire it to the shared estimator + optional `$` line. Add:
  - `--repo-cost [PATH]` — ahead-of-work tree estimate (tokens + USD for `--model`)
  - `--session-cost [--transcript PATH | --cost-log PATH]` — after-run USD
  - Shared flags: `--model`, `--count-via local|anthropic`, `--json` for machine use
- **Deps:** add optional/extra `tiktoken` (and `anthropic` only if we call the SDK; otherwise stdlib `urllib` for count_tokens to avoid hard dependency). Prefer `tiktoken` as an install extra or direct dep if we want it always-on for accuracy of the proxy.
- **Honesty in copy:** never say “count” for local estimates; never hide that Anthropic’s own docs say third-party tokenizers mis-estimate Claude. Session path that uses vendor usage fields may say `usage (from transcript)`.

## What we are not doing in this slice

- Auto commit/push, full org scaffold, `--resync-apply`, hooks install templates (next slice can thin-wrap `--session-cost` into Stop).
- Live billing account APIs / invoice reconciliation.
- Treating proxy USD as a budget enforcer or gate (report only).

## Implementation sketch

| Piece | Where |
| --- | --- |
| Rate load + USD math | new `src/sow_lint/cost.py` (or `pricing.py`) |
| Tokenizers | `estimate_tokens_local`, `estimate_tokens_anthropic_sample` |
| Repo walker | `repo_token_report(root, …)` |
| Wire `--kosten` | reuse estimator; add USD + tokenizer label in [`cli.py`](src/sow_lint/cli.py) |
| New verbs | `--repo-cost`, `--session-cost` in CLI |
| Tests | unit tests with tiny fixtures + fake rate table; no network in default CI; anthropic path mocked |
| Digest | optional one-liner that prefers `--session-cost` summary over raw jsonl tail |

## Suggested follow-on (not this PR)

`--resync-apply` + `sow-lint hooks install` (Stop → `--session-cost`, SessionStart digest, PreToolUse → commit-check), once cost verbs exist so hooks do not reimplement rates.
