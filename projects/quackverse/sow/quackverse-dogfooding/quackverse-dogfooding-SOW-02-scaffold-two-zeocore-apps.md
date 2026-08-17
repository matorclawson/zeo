---
sow: quackverse-dogfooding
n: 2
schema_rev: 17
project: quackverse
created: '2026-08-17'
updated: '2026-08-17'
supersedes: 1
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
genre: sow
issue_first: true
requested_by: "ruling: 279"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore-examples
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-examples
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 7a7bd97b2c0c3f984c56d82f87c7dbcf3daa5058
done_when: |
  zeroemployeeorg/zeocore-examples exists as a real, public GitHub repo
  (confirmed via gh api) with a pyproject.toml per app depending on real
  published zeocore>=0.1.0 (not a local path dependency), two app
  scaffolds each with at least one real runnable BaseZeoTool-based tool
  producing real CapabilityResult output against real dummy data (proven
  by running it from a genuinely fresh clone + fresh venv, not merely
  importing), a README, a .env.example with zero real secrets, and a
  grep -ri secret sweep clean before every commit -- ALL true as of this
  filing, independently re-verifiable by Master via the exact commands in
  this SOW's own ledger.
restaufwand: |
  0 on this SOW's own chartered scope (charter items 1-7, all shipped and
  independently re-verified from a fresh clone this same session). What
  remains for the CHAIN, named explicitly: (1) the two design forks
  (DESIGN-01 repo structure, DESIGN-02 secrets/config pattern) both still
  OPEN -- this SOW's own §2 states the provisional choice made for each
  and the reasoning, per the charter's own scope item 5 instruction not to
  block on them, but neither fork itself is closed by this filing; (2) a
  real zeocore API friction finding (§4 below) worth a future round's
  attention, not blocking; (3) the original agency-data-onboarding-kit's
  own Postgres/Supabase storage layer was NOT rebuilt (out of this
  charter's own stated minimum scope -- CSV in/out only) -- named so a
  future reader doesn't mistake this rebuild as feature-complete against
  the original.
ledger:
  - claim: repo-created-public-mit-real-published-zeocore-dependency
    state: SHIPPED
    commit: zeocore-examples@6f8be12 (repo init) through 7a7bd97 (final app commit)
    gate: "gh api repos/zeroemployeeorg/zeocore-examples immediately before
      creation (confirmed still 404, this charter's own snapshot was
      already hours old), gh repo create with --license mit, gh api again
      after creation to confirm public/MIT/default-branch-main"
    check: "gh api repos/zeroemployeeorg/zeocore-examples --jq
      '{name,private,license:.license.spdx_id,default_branch}' ->
      {\"default_branch\":\"main\",\"license\":\"MIT\",
      \"name\":\"zeocore-examples\",\"private\":false}. Both
      apps/data_cleaning/pyproject.toml and
      apps/metrics_tracker/pyproject.toml declare zeocore>=0.1.0 as a
      normal PyPI dependency (no path=/editable= entry anywhere in either
      file); confirmed by installing into a genuinely FRESH venv (not the
      building session's own scratch venv) and checking
      zeo_core.__file__ resolves to that fresh venv's own site-packages,
      not any local zeocore source checkout:
      /Users/rodbot/code/zeroemployeeorg/zeocore-examples-verify-clone/.venv-verify/lib/python3.14/site-packages/zeo_core/__init__.py"
  - claim: data-cleaning-app-five-real-tools-run-against-real-dummy-data
    state: SHIPPED
    commit: zeocore-examples@bd4b10b
    gate: "pip install -e apps/data_cleaning into a genuinely fresh clone
      + fresh venv (not the venv used while writing the code), then
      python run_demo.py, actual stdout captured and read, not assumed
      from the code"
    check: "From /Users/rodbot/code/zeroemployeeorg/zeocore-examples-verify-clone
      (fresh git clone) + .venv-verify (fresh venv): CleanContactsTool ->
      status=CapabilityStatus.success, 15 rows in / 11 clean out (2
      invalid emails filtered, 2 duplicates removed, 73.3% retained).
      CleanAccountsTool -> status=CapabilityStatus.success, 14 rows in /
      11 clean out (1 invalid filtered, 2 duplicates removed, 78.6%
      retained). CleanEmailTool/NormalizeCountryTool/ExtractDomainTool
      each returned correct typed output
      ({'cleaned_email': 'sarah.demo@acme-demo.test', 'is_valid': True},
      {'normalized_country': 'United Kingdom'},
      {'domain': 'acme-demo.test'}). Two real cleaned CSVs written to a
      temp dir, confirmed present. Output from the fresh-clone run is
      byte-identical to the local-dev-venv run that preceded it."
  - claim: metrics-tracker-app-real-bug-reproduced-then-genuinely-closed-by-pydantic
    state: SHIPPED
    commit: zeocore-examples@7a7bd97
    gate: "the original bug independently reproduced in isolation BEFORE
      writing the rebuild (not assumed from RULING-279's own research
      summary), then the rebuilt tool's request model exercised against
      both the happy path and both bad-input paths from a genuinely fresh
      clone + fresh venv"
    check: "Bug reproduction (isolated, before any rebuild code existed):
      revenue_efficiency_multiple = (revenue_ratio_to_baseline /
      total_hours_worked) / (baseline_revenue / baseline_hours) with
      total_hours_worked=0, baseline_hours=0 -> real
      ZeroDivisionError: division by zero. Separately: total_hours_worked=10,
      automated_hours=50 -> original formula yields manual_hours=-40,
      automation_index=500.0% (%), silently accepted, no validation
      anywhere in the original. Rebuild verification (fresh clone/venv,
      apps/metrics_tracker, python run_demo.py): 8 weeks of fake
      progression all ACCEPTED with correct calculated output
      (automation_index climbing 20.0% -> 76.3%, revenue_efficiency and
      client_capacity multiples all in plausible 1.0x-1.82x range). Bad
      input #1 (total_hours_worked=0) -> pydantic.ValidationError,
      message 'Input should be greater than 0', printed and confirmed
      REJECTED, not merely absent from output. Bad input #2
      (automated_hours=50 > total_hours_worked=10) -> pydantic.ValidationError
      via the custom model_validator, message names the exact original-
      code consequence it prevents, confirmed REJECTED."
  - claim: secret-sweep-clean-before-every-commit-and-before-push
    state: SHIPPED
    commit: zeocore-examples@c0b7f40, bd4b10b, 7a7bd97 (swept before each)
    gate: "grep -ri sweep for API-key/secret/password/token/AKIA/sk-/ghp_/
      PEM-header patterns across the whole tracked tree, run before every
      commit and once more as git grep across the final tracked tree
      before push -- not a single sweep at the end trusted retroactively"
    check: "Every sweep before every commit: grep exit 1 (no matches).
      Final sweep, git grep -riE across the whole tracked tree at HEAD
      (7a7bd97): exit 1, zero matches. Broader manual-review sweep for
      bare 'key'/'secret'/'password'/'token'/'credential' (looking for
      anything a narrower pattern might miss): every hit is either the
      SQL keyword 'PRIMARY KEY', prose stating 'zero real credentials
      needed', or an explicit placeholder value
      (DATA_CLEANING_SUPABASE_KEY=your-supabase-service-role-key-here) --
      manually read, none is a real or real-looking secret."
genre: sow
---

# SOW — quackverse-dogfooding — Rev 2 (n:2) — zeocore-examples scaffolded, both apps shipped and independently re-verified

**Created:** 2026-08-17 · **Status:** SHIPPED · **Lifecycle:** CLOSEOUT-RECORD

## 0 — what this closes

`quackverse-dogfooding-CHARTER-01` (n:1, this chain's own genesis filing) assigned:
create `zeroemployeeorg/zeocore-examples`, depend on the real published `zeocore` package
from PyPI, rebuild both `agency-data-onboarding-kit` and `business-transformation-tracker`
as zeocore-powered example apps with real dummy data, ship a README and `.env.example`,
and never commit anything resembling a real secret. This SOW records that work done, this
session, end to end — repo creation through independently-re-verified-from-a-fresh-clone
tool execution — not a report of intent.

## 1 — recon done before any code was written

Per the charter's own first-act instruction, read fresh rather than trusted secondhand:

- **RULING-279** in full (the chartering ruling, its own verified research).
- **zeocore's real README** (`gh api repos/zeroemployeeorg/zeocore/readme`) and
  **GET-STARTED.md** — the real, current API: `BaseZeoTool`, `ToolContext`,
  `CapabilityResult` (actually `zeo_core.contracts.envelopes.CapabilityResult`, re-exported
  at `zeo_core.contracts` — the `capabilities.contract` path RULING-279's own research
  cited is a documented DEPRECATED shim), the `IntegrationEnabledMixin`/`LifecycleMixin`
  mixins, `.ok()`/`.fail()`/`.fail_from_exc()`/`.skip()` result constructors.
- **All three real zeocore examples** (`minimal_tool.py`, `toolkit_usage.py`,
  `error_handling.py`) — read as source, not summary.
- **Both source repos' real current content**: `agency-data-onboarding-kit`'s
  `scripts/utils.py`, `scripts/clean_contacts.py`, `scripts/clean_accounts.py`, and both
  `samples/*.csv`; `business-transformation-tracker`'s `billion_tracker.py` in full.
- **Installed real `zeocore==0.1.0` into a scratch venv** and interactively inspected the
  real `CapabilityResult`/`ToolContext` field/method signatures via `inspect.signature`
  and `.model_fields` rather than trusting the README's own code samples to be
  byte-exact — this caught the actual field set early (`ToolContext` has no generic
  app-config slot beyond `services`/`metadata`, informing §4's friction finding below).
- **Confirmed the original `submit_weekly_metrics` bug independently**, in isolation,
  before writing a single line of the rebuild — see the ledger's own bug-reproduction
  entry for the exact repro. RULING-279's research named the bug class correctly; this
  session re-derived the actual failure (a real `ZeroDivisionError`, and separately a real
  silently-accepted `automation_index=500%`) rather than trusting the citation alone.

## 2 — the two design forks: provisional choices made, and why

Both `DESIGN-01` and `DESIGN-02` remain genuinely OPEN — this SOW does not decide either,
per the charter's own scope item 5 instruction. The choices below are this stream's own
provisional pick, made so real implementation experience exists for whoever eventually
resolves each fork — not a vote, a data point.

**DESIGN-01 (repo structure): chose "two fully independent top-level app directories."**
`apps/data_cleaning/` and `apps/metrics_tracker/`, each its own installable package (own
`pyproject.toml`, own README, own `src/<pkg>/` layout, own dummy-data directory). Reasoning,
grounded in what actually happened building both apps, not speculation: the two apps'
real capability shapes turned out exactly as different as `DESIGN-01`'s own tradeoff note
anticipated — `data_cleaning` is polars-over-CSV with five small validation-heavy tools,
`metrics_tracker` is one write-heavy tool over a single DuckDB table with a completely
different storage layer (`duckdb` vs `polars`, different dependency sets entirely). Zero
code ended up wanting to be shared between them during the actual build — no dummy-data
loader helper, no `CapabilityResult`-printing helper, no `ToolContext`-construction helper
turned out common to both beyond what each app's own `run_demo.py` trivially inlines. This
is real evidence for the "two apps' real needs have little in common" branch `DESIGN-01`'s
own second-approach tradeoff flagged as plausible — a future resolution round now has an
actual data point instead of a guess.

**DESIGN-02 (secrets/config pattern): chose the plain `.env`/`.env.example` pattern,
independent of `zeo_core.config`.** Reasoning: neither app's dummy-data demo path needs any
YAML/env-var-driven configuration at all — `CleanContactsTool`/`CleanAccountsTool` take
file paths directly in their pydantic request, `SubmitWeeklyMetricsTool` takes a `db_path`
at construction. Introducing `zeo_core.config.load_config()` for a repo whose real, present
config surface is "zero required values for the dummy path, two placeholder values for a
hypothetical future live-testing path" would have been the exact premature-abstraction risk
`DESIGN-01`'s own sibling tradeoff warns about, just relocated to config instead of
directory structure. **Named explicitly as a real gap, not swept under "chose the simpler
option and moved on":** this choice means `zeo_core.config`'s own real-world ergonomics
remain unexercised by this dogfooding initiative, exactly the gap `DESIGN-02`'s own first
approach's evidence section names as valuable to close. A future round adding the
Postgres/Supabase layer to `data_cleaning` (this SOW's own restaufwand item 3) would be a
natural, non-speculative place to actually exercise `zeo_core.config` for real, since that
layer would have a genuine multi-value config surface (connection string, pool size,
schema name) unlike either app's current dummy-only path.

## 3 — what was built, and the real verification behind each claim

**`apps/data_cleaning/`** (rebuild of `agency-data-onboarding-kit`): `CleanContactsTool`
and `CleanAccountsTool` (`src/data_cleaning/pipeline_tools.py`) port the original's own
polars-based column-normalize / field-clean / invalid-filter / completeness-dedup pipeline
step-for-step, with a typed `CleaningStats` response replacing the original's bare `dict`.
`CleanEmailTool`, `NormalizeCountryTool`, `ExtractDomainTool`
(`src/data_cleaning/small_tools.py`) wrap three of the original's smaller reusable
utilities as their own tools. `data/contacts_messy.csv` (15 rows) and
`data/accounts_messy.csv` (14 rows) are fresh synthetic records in the same messy shape as
the original's own `samples/*.csv` (duplicate rows, inconsistent casing, a `test@` junk
row, missing fields) — every email/website domain uses `*-demo.test` (`.test` is the
IANA-reserved TLD for exactly this purpose, RFC 2606), adapted not copied. `run_demo.py`
actually runs all five tools — see the ledger's own entry for the real output, captured
from a genuinely fresh clone.

**`apps/metrics_tracker/`** (rebuild of `business-transformation-tracker`):
`SubmitWeeklyMetricsTool` (`src/metrics_tracker/submit_tool.py`) rebuilds
`submit_weekly_metrics()`. `storage.py` ports the original's DuckDB schema/query logic
unchanged. The real value here is `WeeklyMetricsRequest`'s own validation — see the
ledger's own bug-reproduction-then-closure entry, and the module's own extensive docstring
naming the exact original-code lines and the exact fix. `run_demo.py` submits eight weeks
of plausible fake automation-progression data (no fixture file needed — the original's own
"Privacy First" design already stores only ratios, never absolute revenue, so fabricating
this data is safe by construction) and then demonstrates both original bugs are now
genuinely rejected, not merely worked around.

## 4 — real zeocore API friction found (per the charter's own explicit invitation)

Two real, precise findings from actually building against the framework, not vague
dissatisfaction:

1. **`BaseZeoTool` has no documented extension point for instance-level config beyond
   `name`/`version`.** `SubmitWeeklyMetricsTool` needs a `db_path` at construction time —
   `ToolContext` (the only other thing a tool receives) has no generic "app config" slot,
   only `services: Mapping[str, Any]` (clearly meant for runner-provided integration
   handles, per `toolkit_usage.py`'s own Google Drive example) and
   `metadata: Mapping[str, Any]` (read-only-feeling, attached to the run not the tool).
   Overriding `__init__` to accept `db_path` directly works, and is not forbidden by
   anything in the docs, but sits awkwardly next to `BaseZeoTool`'s own frozen-identity
   contract (`__setattr__` is overridden specifically to protect `name`/`version` — the
   docstring's own "Identity Contract" section documents exactly two constructor
   parameters, no mention of tool-specific config). A documented pattern for "a tool that
   needs its own config beyond identity" would remove real ambiguity a first-time zeocore
   application author (exactly this dogfooding project's own stated audience) will hit
   immediately on anything beyond the toy examples.

2. **`ToolContext.logger` is typed `Any`, not `logging.Logger | None`.** Every tool in both
   apps calls `ctx.require_logger()` and then null-checks the result
   (`if logger is not None:`) before using it, because the type system gives no guarantee
   either way. Given zeocore's own README leads with "mypy checks it end to end" as a
   headline quality claim, the one service every single tool in this dogfooding project
   reached for (logging) is exactly where that guarantee is weakest — a real, narrow gap
   between the typed-framework pitch and this particular cross-cutting piece of it.

Neither finding blocked this SOW's own scope — both were worked around cleanly and are
named here, per the charter's own instruction, as real findings for zeocore's own next
round rather than silently absorbed.

## 5 — the discipline held, named explicitly

Every claim in this SOW's own ledger was verified by actually running the real command and
reading the real output — not asserted from having written the code. Specifically: the
original bug was reproduced in isolation, independently, before the rebuild existed, rather
than trusted from RULING-279's own research summary. Both apps were re-installed and re-run
from a **genuinely fresh `git clone`** (`zeocore-examples-verify-clone/`, a separate
checkout from the one used while writing the code) into a **genuinely fresh venv**
(`.venv-verify/`, never touched by any `pip install -e` run during authoring) — output
confirmed byte-identical to the authoring-session run, and `zeo_core.__file__` confirmed to
resolve inside that fresh venv's own `site-packages/`, not any local zeocore source tree,
closing the loop on "is this actually depending on the real published package" rather than
trusting the `pyproject.toml` text alone. The secret sweep ran before every single commit,
not once at the end.

## 6 — channel audit

All decisions/ruling-requests this session are filed in the SOW chain: yes — this SOW is
the complete record. No decision was left in chat alone. No `RULING-REQUESTED` was raised;
the two design forks were handled per the charter's own explicit non-blocking instruction
(§2 above), not escalated, since neither rose to a genuine ambiguity beyond what the
charter/ruling already resolved.

## 7 — resume pointer for whoever picks up next

- The two design forks (`DESIGN-01`, `DESIGN-02`) are ripe for resolution now — this SOW's
  own §2 gives real implementation evidence for both, where before only speculation existed.
- The Postgres/Supabase storage layer from the original `agency-data-onboarding-kit` was
  deliberately not rebuilt (charter's own minimum scope was CSV in/out); adding it would be
  the natural place to also resolve `DESIGN-02` for real, per §2's own reasoning.
- §4's two zeocore API friction findings are real, precise, and worth a zeocore-side look —
  not urgent, not blocking, but genuine.
- Both apps' own `run_demo.py` is the fastest way for a fresh reader (human or Claude) to
  confirm this SOW's own claims independently: `cd apps/<app> && pip install -e . && python
  run_demo.py`, zero credentials required.

— quackverse-dogfooding, 2026-08-17
