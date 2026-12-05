# SOW — Module 5: `feat/duckdb-observability`

> **Read `WORKING_AGREEMENT.md` first.** Module 5 is the **only** v0.3
> module allowed to introduce a third-party dependency (`duckdb`), and only
> as an *extras*. Read §1 of the working agreement carefully.

## Scope summary

A query layer over the file-system traces, **without changing the file
system being the source of truth.** DuckDB reads the existing `trace.jsonl`
files; nothing new gets written that isn't already in JSONL. The result:
operators can `SELECT ... FROM traces WHERE ...` against an always-on agent
deployment without standing up a separate observability stack.

## Didactic frame

The README celebrates "debug by `cat`." M5 doesn't contradict that — it
*deepens* it. Three lines of trace JSONL is still how you debug a specific
failure. SQL over millions of trace JSONL files across hundreds of sessions
is how you debug **patterns**: "why does this tool fail 8% of the time when
called after `web_lookup`?"

The lesson: **the file system is the source of truth, but a database can
be a derived view.** DuckDB reads JSONL natively — no ETL job, no schema
migration. Restart the database; the data is intact, because it was never
in the database to begin with.

This is what "files are source of truth" looks like at observability scale.

## Design decisions

- **DuckDB read-only, no write side.** The agent writes JSONL exactly as
  it does today. DuckDB queries against `sessions/*/logs/trace.jsonl` via
  `read_json_auto` or a view.
- **Optional extra**, not a hard dep. `pip install sovereign-agent[duckdb]`
  installs it; otherwise the new CLI subcommand prints
  `"install with [duckdb] extra"`.
- **One CLI subcommand**, not a Python API gunked into `__init__.py`.
  `sovereign-agent observe query "SELECT ..."` is the user surface. Python
  API is `from sovereign_agent.observability.duckdb_view import open_view`
  but it's a thin wrapper.
- **Schema is implicit.** No `CREATE TABLE` migrations. The schema is
  whatever shape `trace.jsonl` has. New event types just show up in
  queries naturally.

## Files to deliver

### New files

| Path | Purpose | LoC |
|---|---|---|
| `src/sovereign_agent/observability/duckdb_view.py` | `open_view(sessions_dir)` — returns a connected DuckDB connection with views over traces | ~150 |
| `src/sovereign_agent/cli/observe.py` | `sovereign-agent observe query`, `observe stats`, `observe schema` | ~200 |
| `tests/test_duckdb_observability.py` | Query a known fixture; assert results. Gated on `duckdb` import. | ~250 |
| `examples/observability_queries/README.md` + 5 example SQL files | Operator-facing cookbook | docs |

### Modified files

| Path | Patches | Notes |
|---|---|---|
| `pyproject.toml` | **Manual** — instructions in README, not patched | Add `duckdb` to `[project.optional-dependencies]` |
| `src/sovereign_agent/cli/__init__.py` | 1 | Register the `observe` subcommand |

## Views the connection exposes

```sql
-- Every event ever written, across every session
CREATE VIEW trace_events AS
  SELECT
    regexp_extract(filename, 'sess_[a-f0-9]+', 0) AS session_id,
    *
  FROM read_json_auto(
    '${sessions_dir}/sess_*/logs/trace.jsonl',
    filename = true,
    union_by_name = true
  );

-- A per-session summary
CREATE VIEW sessions AS
  SELECT
    session_id,
    min(timestamp) AS started_at,
    max(timestamp) AS last_event_at,
    count(*) AS event_count,
    arg_max(payload, timestamp) FILTER (
      WHERE event_type = 'session.state_changed'
    ) AS final_state_payload
  FROM trace_events
  GROUP BY session_id;

-- Every tool call, with success/failure derived
CREATE VIEW tool_calls AS
  SELECT
    session_id, timestamp,
    payload->>'tool' AS tool,
    payload->>'success' AS success,
    payload->>'summary' AS summary
  FROM trace_events
  WHERE event_type = 'executor.tool_called';
```

(These are illustrative; the actual SQL depends on the JSONL shape M2 and
M4a/M4b are leaving behind. The patcher confirms the shapes against fixture
files in `tests/fixtures/`.)

## CLI surface

```bash
# Run an ad-hoc query
sovereign-agent observe query "SELECT tool, count(*) FROM tool_calls GROUP BY tool"

# Print a pre-canned summary
sovereign-agent observe stats

# Print the schema of the views available
sovereign-agent observe schema

# Find the 10 sessions with the most failures in the last 24h
sovereign-agent observe top-failures --since 24h --limit 10
```

All output is **plain text tables by default**, with `--json` and `--csv`
flags for programmatic use.

## Tests

### `test_duckdb_observability.py` (~250 LoC)
- `@pytest.importorskip("duckdb")`
- A fixture sessions tree with three sessions, two completed, one failed
- `open_view(fixture_dir).execute("SELECT COUNT(*) FROM sessions").fetchone()`
  returns `(3,)`
- Tool-call view counts match hand-counted JSONL
- Time-range filters work
- Bad sessions dir: useful error message

### Example SQL files in `examples/observability_queries/`
- `sessions_by_status.sql`
- `tool_call_durations.sql`
- `failure_rate_by_tool.sql`
- `engage_mode_distribution.sql`
- `liveness_stall_history.sql`

Each is self-contained and runnable via `sovereign-agent observe query
"$(cat examples/observability_queries/sessions_by_status.sql)"`.

## What `make ci` will check

- Lint + tests as usual.
- The test that uses `duckdb` is skipped if duckdb isn't installed — `make
  ci` doesn't require it.
- `make ci-with-duckdb` (a new target) actually installs the extra and runs
  the gated tests. **Add this target in the same module** as a Makefile
  patch fragment Rod merges by hand (no Makefile string-replace from a
  patcher — see WORKING_AGREEMENT §4).

## What this DOES NOT do

- **Write to DuckDB from the agent.** Agent writes only JSONL. DuckDB is
  read-only against that.
- **Materialize tables.** Views only. No ETL. Restart-safe by construction.
- **Replace OpenTelemetry / Evidently / Langfuse.** Those backends were
  declared in v0.2 as skeleton; M5 doesn't fill them in. DuckDB is a
  separate, complementary, **local-first** observability path.
- **Network egress.** DuckDB is in-process and file-local. No remote
  connections.
- **Cross-host federation.** The views read local JSONL. For multi-host
  deployments, `rsync` the trace files; the views work.

## Acceptance criteria

1. `pip install sovereign-agent[duckdb]` installs DuckDB without conflicts.
2. `pip install sovereign-agent` (no extra) leaves DuckDB uninstalled and
   the CLI subcommand prints a clear "install with [duckdb]" message.
3. `make ci` passes.
4. With DuckDB installed: `sovereign-agent observe query "SELECT COUNT(*)
   FROM sessions"` against a real sessions dir produces a useful number.
5. Documentation: `docs/observability.md` (new) covers the views and 5
   example queries.

## Files Rod needs to provide

- `src/sovereign_agent/observability/__init__.py` (current shape — which
  judges and events exist)
- `src/sovereign_agent/cli/__init__.py` (to add the `observe` subcommand)
- `pyproject.toml` (Rod merges the extra by hand; we just provide the
  snippet)
- A representative `trace.jsonl` from a real session — so the view SQL
  matches the actual event shape.

## Branch + commit

- Branch: `feat/duckdb-observability`
- Base: `feat/liveness-monitor` (after M4b) or main

Suggested commit:
```
feat(observability): DuckDB views over trace JSONL

Add an optional duckdb-backed query layer over the existing trace.jsonl
files. The agent writes nothing new; DuckDB reads what's already there.
A `sovereign-agent observe` CLI subcommand exposes queries, pre-canned
stats, and a schema browser.

Files remain the source of truth. The database is a derived view that
disappears and reappears on restart — by design.

Refs: v0.3 SOW Module 5.
```

End of Module 5 SOW.
