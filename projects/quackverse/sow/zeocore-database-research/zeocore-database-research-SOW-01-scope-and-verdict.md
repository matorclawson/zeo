---
sow: zeocore-database-research
n: 1
schema_rev: 17
project: quackverse
status: FINDING
lifecycle: RECON
created: '2026-08-20'
updated: '2026-08-20'
genre: sow
resolved_by: null
issue_first: true
requested_by: "Operator, verbatim: 'for database, we need a sow research to
  understand what we should support or do there, what's the point of that
  one.' Explicitly a research stream, not a build stream -- the operator does
  not yet know if/what should be built and wants that question answered
  before any implementation is chartered. No zeocore code changes in scope."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_work_repo: 224d17cb
done_when: |
  A Master ruling on whether/what to charter for zeocore's database
  integration can cite this SOW's evidence directly (file paths + line-level
  findings across zeocore itself and every consuming app, not directory-name
  guesses) to make one of two calls: (a) charter a scoped SQLite-first
  connection/credentials-provider integration now, or (b) hold and route
  profrod-site/quackresearch to keep their existing direct implementations.
  This SOW is the terminal artifact of the investigation -- no code was
  changed, so "done" is "the evidence is filed and citable," not a build
  outcome.
restaufwand: |
  Nothing built. If Master charters the SQLite-first recommendation below,
  the next stream still has to: design the actual protocol surface
  (DatabaseIntegrationProtocol or equivalent, none exists today -- only
  StorageIntegrationProtocol exists as a template to riff off), decide the
  query-envelope shape precisely (this SOW argues for thin
  connection+credentials+typed-envelope, not an ORM, but the literal
  method signatures are unwritten), write the entry-point registration and
  pyproject.toml extras (currently zero mentions of database/sqlite anywhere
  in pyproject.toml), and decide whether quackresearch actually migrates onto
  it or the new integration is validated some other way (quackresearch's
  existing hand-rolled store works today and migration is not free). None of
  that design work happened in this stream.
ledger:
  - claim: database-stub-state-reverified-unchanged-since-prior-investigation
    state: FINDING
    commit: zeocore@224d17cb (same HEAD as zeocore-integrations-gap-SOW-01 and
      zeocore-consumer-survey-SOW-01; nothing landed in the interim)
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && find
      src/zeo_core/integrations/database -type f | xargs wc -l -> four files
      (parent __init__.py + bigquery/sqlite/supabase __init__.py), all 0
      bytes; grep -in 'database\\|bigquery\\|sqlite\\|supabase' pyproject.toml
      -> zero matches (no extras group, no entry-point registration); git log
      --oneline --all -- src/zeo_core/integrations/database/ -> exactly one
      commit, the mechanical quack_core->zeo_core rename, never real content"
    gate: "none -- RECON finding, not a code gate; verified by direct
      find/wc/grep/git-log against zeocore@224d17cb, not make verify"
  - claim: real-app-database-demand-surveyed-across-13-apps-two-real-consumers-found
    state: FINDING
    commit: "quackresearch@(current), profrod-site@(current) -- see per-app
      citations in section 3 below"
    check: "background Explore-style agents grepped
      supabase|postgres|psycopg|sqlite|bigquery|sqlalchemy|prisma|drizzle|
      duckdb|mysql|mongo|redis|alembic|asyncpg against manifests+source of
      all 6 ducktyper-ai apps and all 7 profrodai apps; exactly two hits:
      quackresearch/quackresearch/store/__init__.py (raw sqlite3, no ORM,
      live, wired at cli.py:88) and profrod-site (@supabase/supabase-js +
      @supabase/ssr, real Postgres + Auth + RLS, 4 migrations under
      supabase/migrations/, 7 call-site files); zero BigQuery hits anywhere
      in either survey"
    gate: "none -- RECON finding, not a code gate; verified by direct
      grep/read against each app's own current HEAD across ducktyper-ai/ and
      profrodai/, not make verify"
  - claim: zeocore-house-style-confirmed-thin-wrapper-not-orm-reimplementation
    state: FINDING
    commit: zeocore@224d17cb
    check: "cat src/zeo_core/integrations/core/protocols.py -> IntegrationProtocol/
      AuthProviderProtocol/ConfigProviderProtocol/StorageIntegrationProtocol,
      all @runtime_checkable, no DatabaseIntegrationProtocol exists; cat
      src/zeo_core/integrations/core/results.py -> generic IntegrationResult[T]
      success/error envelope; sed -n '1,60p' src/zeo_core/integrations/github/client.py
      -> thin wrapper over raw `requests`, typed models, operations-as-functions,
      not a reimplementation of a GitHub SDK"
    gate: "none -- RECON finding, not a code gate; verified by direct
      grep/wc/read against zeocore@224d17cb and each consuming app's own HEAD,
      not make verify"
---

## 0 — what this is, and what it isn't

Read-only research, requested directly by the operator ("for database, we need a sow
research to understand what we should support or do there, what's the point of that
one"), into whether/what zeocore should build under `zeo_core/integrations/database/`.
**This is not a build stream. No zeocore code was touched.** The deliverable is a
recommendation a Master ruling can charter directly, not a PR.

Two prior filings covered adjacent ground and are the direct ancestors of this one,
both same project, both 2026-08-20:

- **`zeocore-integrations-gap-SOW-01`** first identified the three 0-byte database
  backend stubs (bigquery/sqlite/supabase) and noted, at manifest/README depth only,
  that `profrod-site` depends directly on `@supabase/supabase-js` with zero zeocore
  involvement (its §1, §5, §6 item 3).
- **`zeocore-consumer-survey-SOW-01`** independently re-confirmed the same stub
  emptiness (its ledger check s2) and, going one step further than the gap SOW, read
  `profrod-site`'s actual stack ("Astro 5 + React 19 + Supabase... editorial
  CMS-shaped, backed by its own Postgres") and stated plainly that zeocore's
  `database/supabase/` stub has "nothing on the zeocore side yet to wrap... even if
  the app wanted it" (its §3).

Neither prior SOW went to source-read depth on **what profrod-site's Supabase usage
actually looks like** (raw SQL? ORM? auth-only? which tables?), neither checked
**quackresearch's own persistence layer** (it turns out to be a live, hand-rolled
SQLite store — a fact neither prior SOW surfaced), and neither made a **build-or-hold
call** on the three intended backends. This SOW closes all three gaps with new,
independently-gathered evidence (two background research agents, full source reads,
not manifest-level skims) and lands a decisive recommendation.

## 1 — current state of `zeo_core/integrations/database/`, re-verified

Re-verified directly against `zeocore@224d17cb` (same HEAD both prior SOWs read —
nothing has landed in the interim):

```
$ find src/zeo_core/integrations/database -type f | xargs wc -l
       0 src/zeo_core/integrations/database/__init__.py
       0 src/zeo_core/integrations/database/bigquery/__init__.py
       0 src/zeo_core/integrations/database/sqlite/__init__.py
       0 src/zeo_core/integrations/database/supabase/__init__.py
       0 total
```

All four files are 0 bytes — the parent package marker plus three backend
sub-packages, each an empty directory with an empty `__init__.py` and nothing else.

Beyond what the prior SOWs checked, this stream additionally confirmed:

- **Zero mentions anywhere in `pyproject.toml`**: `grep -in
  'database\|bigquery\|sqlite\|supabase' pyproject.toml` returns nothing — no
  extras group (contrast `zeocore[llms]`, `zeocore[google,pandoc]`, `zeocore[gmail]`
  which are real, installable extras other apps depend on), no
  `[project.entry-points."zeo_core.integrations"]` row (contrast `github`,
  `google.mail`, `google.drive`, `pandoc`, `llms`, all real rows). Database isn't
  just unimplemented — it is completely disconnected from the packaging and
  discovery machinery every real integration uses.
- **No design history to recover**: `git log --oneline --all -- 
  src/zeo_core/integrations/database/` returns exactly one commit — the mechanical
  `quack_core → zeo_core` rename (`d4e4aef7`). The three-backend choice
  (bigquery/sqlite/supabase) was never accompanied by a design doc, a roadmap entry,
  or even a commit message explaining the choice. No `docs/` or `README.md` mention
  either. This was aspirational scaffolding from day one, not a scoped decision made
  against evidence — which is exactly why the operator is right to ask "what's the
  point of that one" now rather than treating the existing stub shape as a
  commitment.
- **No protocol shape exists to extend**: `integrations/core/protocols.py` defines
  `AuthProviderProtocol`, `ConfigProviderProtocol`, `IntegrationProtocol`, and a
  specialized `StorageIntegrationProtocol` (for file-shaped services — upload/download
  by path). **There is no `DatabaseIntegrationProtocol`.** Any future database
  integration starts from a blank protocol design, not a template with the shape
  already agreed.

## 2 — house style: thin wrapper + envelope, not an ORM reimplementation

Read directly to answer the operator's implicit design question (should this be a
full ORM-style integration, or something thinner):

- **`integrations/core/results.py`**: a single generic `IntegrationResult[T]` with
  `success`/`message`/`error`/`content` fields and `.success_result()`/
  `.error_result()` constructors. This is zeocore's one envelope shape, reused by
  every integration (github, google, pandoc, llms) rather than each integration
  inventing its own return type.
- **`integrations/github/client.py`** (582-line `service.py` behind it): `GitHubClient`
  wraps raw `requests.Session` calls against the GitHub REST API directly — no
  PyGithub, no third-party GitHub SDK. Typed models (`GitHubRepo`, `GitHubUser`,
  `PullRequest`) plus operations-as-functions (`operations/{issues,pull_requests,...}.py`).
- **`integrations/google/`**: same pattern — `mail/operations/*.py`,
  `drive/operations/*.py`, each a thin, typed wrapper around the underlying Google
  API surface, not a reimplementation of the Google client libraries' own
  abstractions.
- **`integrations/pandoc/converter.py`** (473 lines): wraps the `pypandoc` binary
  directly with typed request/result models — again, thin wrapper, not a
  reimplementation of document-conversion logic.

**The house style is unambiguous across all four real integrations: a thin,
typed wrapper around the vendor's own client/REST surface, returning zeocore's own
`IntegrationResult[T]` envelope — never a reimplementation of the underlying SDK's
abstractions.** Applied to database, this rules out zeocore building anything
ORM-shaped (query builders, relationship mapping, migrations, connection pooling
policy) — that would duplicate SQLAlchemy/Prisma/the Supabase client's own query
builder, which is precisely the kind of scope creep the house style avoids
everywhere else. The right-shaped zeocore database integration is a **thin
connection/credentials provider + typed query envelope**: resolve credentials the
same way every other integration does (`BaseConfigProvider`'s 4-location config
discovery), open a connection or client, execute a query, wrap the raw result in
`IntegrationResult[T]`. Nothing more.

## 3 — real app demand: two consumers, two different backends, zero BigQuery

Surveyed via two independent read-only agents (not manifest/README-level — full
source reads with representative snippets) against all 6 ducktyper-ai apps
(quackdistro, quackimage, quackresearch, quackslides, quacktutorial, quackvideo) and
all 7 profrodai apps (brand, claude-code-101, profrod-site, profrodai-website,
transformation-tracker-course, xolo-consulting, zeo), grepping for
supabase/postgres/psycopg/sqlite/bigquery/sqlalchemy/prisma/drizzle/duckdb/mysql/
mongo/redis/alembic/asyncpg in both manifests and source trees.

**Result: exactly two real database consumers in the entire org, one per backend,
and BigQuery has zero consumers anywhere.**

### 3a — quackresearch: live, hand-rolled SQLite (zeocore already a dependency)

`quackresearch/quackresearch/store/__init__.py` — module docstring: `"""SQLite +
filesystem store for QuackResearch artifacts."""`. `import sqlite3` (line 6),
`sqlite3.connect(self.db_path)` with `row_factory = sqlite3.Row` (lines 31-32).
Raw parameterized SQL — `INSERT ... ON CONFLICT DO UPDATE` upsert (lines 60-67),
`SELECT`/`fetchone()`/`fetchall()` (lines 71-84) — no ORM anywhere. Two tables
(`documents`, `content_hashes`) created via hand-written DDL in `_init_schema()`
(lines 38-53), functioning as a JSON-blob document store (Pydantic models serialized
via `model_dump_json()`/`model_validate_json()`) rather than a normalized relational
schema. Backed by a local file at `~/.quackresearch/data/db/quackresearch.sqlite3`
(`config.py:174-176, 184`) — not hosted, not shared.

**Live, not dead code**: `cli.py:88` — `self.store = Store(self.config)`, lazily
instantiated in the CLI's shared `resources()` accessor and used across every
command touching artifacts, dedup (`item_by_hash`, lines 103-108), and the
`NormalizedItem`/`ItemDigest`/`StoryAtom`/`ContentPack`/`Approval`/`PublishReceipt`
lifecycle — this is the core persistence mechanism of the whole ingestion pipeline,
not a side cache.

quackresearch already depends on `zeocore[gmail,pandoc,llms,google]` and uses it
extensively for tool/context/LLM/Gmail integrations (`runtime.py:9`,
`tools/ingest_gmail.py:10-14`, `llm.py:11-12`, etc.) — **but built its own SQLite
store from scratch rather than waiting on zeocore's empty `database/sqlite/` stub.**
This is the same "app duplicates capability zeocore was scaffolded for but never
built" pattern the prior gap SOW flagged for `quackdistro`'s direct `PyDrive2`
usage, just for a different capability.

One archived signal, explicitly not live: `_legacy/quackchat-mdx-generator/uv.lock`
references `sqlalchemy`/`alembic` (a predecessor tool's Postgres+migrations setup),
but this directory is quarantined under `_legacy/` and is not part of the current
build. Not evidence of current demand.

### 3b — profrod-site: real, production-shaped Supabase/Postgres (zero zeocore involvement)

`package.json`: `@supabase/supabase-js@^2.112.3` and `@supabase/ssr@^0.12.4` as
direct dependencies. No zeocore/zeo-core/zeo_core dependency anywhere (the one
`zeocore` string hit in the repo is an unrelated content-fixture filename in a
markdown-lint test).

**Backend**: a real Supabase Cloud project — Postgres + Auth + Row-Level-Security —
managed via versioned Supabase CLI migrations under `supabase/migrations/`:
`20260818000000_rls_gate.sql` (RLS-coverage gate seed), `20260818120000_captures.sql`
(table `captures`), `20260819000000_lesson_progress.sql` (table `lesson_progress`,
FK to `auth.users(id)`), `20260820000000_checkpoint_attempts.sql` (table
`checkpoint_attempts`, FK to `auth.users(id)`). Each migration pairs
`CREATE TABLE` with `ALTER TABLE ... ENABLE ROW LEVEL SECURITY` in the same file,
and the migrations' own comment headers assert a hard rule — **"R1: DATABASE IS
DATA AND ACCESS, NEVER BEHAVIOR"** — mechanically enforced by
`scripts/check-rls-coverage.mjs` wired into `make verify`. No Postgres
functions/triggers exist.

**Usage pattern**: exclusively Supabase's **query builder**
(`.from().select()/.insert()/.update()/.upsert()`), never raw SQL. **Auth is real,
not decorative**: `src/pages/api/auth/callback.ts:66` —
`supabase.auth.exchangeCodeForSession(code)` (OAuth/PKCE flow). **Storage is not
used** — zero hits for `.storage.`/`storage.from(` anywhere in `src/`.

Three purpose-scoped client wrappers, not one generic client: `serverClient.ts`
(service-role key, server-only, bypasses RLS, the only writer for `captures` via
`src/pages/api/capture.ts:143-181`); `browserClient.ts` (anon key,
`@supabase/ssr`'s `createBrowserClient`, cookie session, used by
`lesson_progress`/`checkpoint_attempts` call sites protected purely by RLS);
`ssrServerClient.ts` (anon key + request cookies via `createServerClient`, used
only in the OAuth callback and `resolveSession.ts`). Representative call sites:
`serverCourseProgressStore.ts:100-105,135-141,160-170,212-218,225-235` (select/upsert
on `lesson_progress`), `checkpointAttempts.ts:60-67` (insert-only on
`checkpoint_attempts`, matching the migration's insert-only RLS policy),
`reportCard.ts:245-254` (parallel reads across both tables for aggregation done in
TypeScript, not SQL). 3 tables total, 7 call-site files.

**Verdict on shape**: this is real, production application usage — RLS-gated
per-user data, service-role administrative writes, and a genuine OAuth session
flow — not raw SQL, not an unused import, not storage-only. It is TypeScript/Node,
so it cannot consume a Python zeocore package in-process regardless of what
zeocore builds (see §5).

### 3c — BigQuery: zero consumers, zero justification found anywhere

No hit for `bigquery`/`google-cloud-bigquery` in any of the 13 surveyed apps'
manifests or source. No design doc, roadmap, or SOW anywhere in the org
(`org/projects/quackverse/sow/`) references a BigQuery use case. The stub exists
purely because someone scaffolded three backend names at once, not because a
BigQuery consumer exists or was ever planned against evidence.

### 3d — all other apps: zero database usage of any kind

quackdistro, quackimage, quackslides, quacktutorial, quackvideo (ducktyper-ai) and
brand, claude-code-101, profrodai-website, transformation-tracker-course,
xolo-consulting, zeo (profrodai) show no database usage whatsoever — not even a
test-fixture sqlite file or an unused import. `transformation-tracker-course` uses a
flat append-only `.jsonl` file with plain stdlib I/O; `xolo-consulting` generates
plain CSVs; `xolo-consulting/.gitignore`'s `db.sqlite3` entries are generic
Django/Python boilerplate with no corresponding file or code ever created.

## 4 — the three-backend premise doesn't survive contact with the evidence

The stub's original three-backend shape (bigquery + sqlite + supabase) is not
supported by real demand as a set:

- **BigQuery**: zero consumers, zero design rationale anywhere. Should be dropped
  from the roadmap entirely, not just deprioritized — there is nothing to build
  toward and no evidence one will appear. This is the same call the prior gap SOW
  made for `notion` (drop or finish, no live consumer) — bigquery is a clean
  drop, arguably cleaner, since notion at least has a live-consumer analog in
  jupytext/quackslides and bigquery has no analog anywhere.
- **SQLite**: one real, live consumer (`quackresearch`), which already rolled its
  own rather than wait on zeocore. Justified by evidence, but the evidence is that
  the demand was already met without zeocore — so building this now is a
  **migration/consolidation play**, not filling an active gap. Value is real but
  lower-urgency than the gap SOW's other findings (MCP server, Anthropic client
  currency) which block or duplicate work happening today.
- **Supabase**: one real, production-shaped consumer (`profrod-site`), but that
  consumer is **TypeScript**, and zeocore is a Python SDK consumed in-process. A
  Python `database/supabase/` integration cannot be imported by an Astro/React app
  at all — the only way it could ever help `profrod-site` is via zeocore's HTTP
  adapter surface (`adapters/http`), and `zeocore-consumer-survey-SOW-01` already
  established, independently of this stream, that `adapters/http`'s
  `OperationRegistry` ships **empty by design** (nothing is ever `.register()`ed) and
  that no surveyed app — including profrod-site — currently justifies standing up
  that microservice path (that SOW's §3, explicit "not-a-fit" verdict for
  profrod-site). Building a Python Supabase wrapper today would have **no possible
  consumer**: quackresearch doesn't need it (SQLite, not Postgres), no Python app
  uses Supabase, and profrod-site can't call Python code in-process regardless of
  what gets built.

This is structurally the same shape the operator has called before on other
scoped-out stubs (per this session's own commit history: notion/jupytext-style
"drop what has no consumer, keep what does"): **of three intended backends, one
(sqlite) has a real but already-self-served consumer, one (supabase) has a real
consumer that is architecturally unreachable from a Python package, and one
(bigquery) has no consumer at all.**

## 5 — recommendation: hold on Supabase and BigQuery, do not charter either now; SQLite is buildable but not urgent

Decisive calls, each backed by the evidence above:

1. **Drop BigQuery from the roadmap.** No consumer, no rationale, ever. Either
   delete `integrations/database/bigquery/` outright or leave it as an explicitly
   dispositioned dead stub — but stop counting it as "one of three backends to
   build." Same standard the org has already applied to other unjustified stubs.
2. **Do not build the Supabase backend now.** Its one real-world justification
   (`profrod-site`) is a TypeScript app that cannot consume a Python integration
   in-process, and the one channel that could theoretically bridge that
   (`adapters/http`) is itself empty-by-design with no registered operations and no
   app — profrod-site included — currently justifying standing it up
   (`zeocore-consumer-survey-SOW-01` §3). Building a Python Supabase wrapper today
   would ship a capability with zero possible callers. Revisit only if either (a) a
   Python app starts using Supabase, or (b) Master separately charters the
   `adapters/http`/MCP microservice path from the consumer-survey SOW's gap list —
   at which point a thin Supabase operation could be registered into that surface
   using profrod-site's already-characterized table/call shape (§3b above) as the
   spec.
3. **SQLite is the only backend with a live, real, in-process-reachable consumer**
   (`quackresearch`) **and is buildable to house style** (thin connection provider +
   `IntegrationResult[T]` envelope, per §2) **but is not urgent**, because the one
   consumer already built and shipped its own working store. Recommend: if Master
   wants to spend a chartered stream on `database/` at all, scope it to **SQLite
   only**, as a `StorageIntegrationProtocol`-style thin wrapper (connection +
   credentials resolution via `BaseConfigProvider`'s existing 4-location discovery +
   parameterized-query execution returning `IntegrationResult[T]`) — explicitly
   **not** a query-builder/ORM, matching every other real zeocore integration's
   scope. Do not require `quackresearch` to migrate onto it as a condition of
   building it; offer it as the sanctioned path for the *next* app that needs local
   persistence, so the gap doesn't repeat a third time.
4. **If Master's priority is elsewhere** (the gap SOW's #1/#2 — MCP server capability
   and the Anthropic client currency pass — both have real, larger, already-blocking
   evidence per `zeocore-integrations-gap-SOW-01` §2/§3), **holding all of
   `database/` including SQLite is a defensible call too** — the operator's own
   framing ("what's the point of that one") is best answered as "not much urgency
   right now: one consumer already self-served, one consumer can't reach it, and one
   backend never had a consumer at all." This SOW does not rank database above or
   below the gap SOW's other items; that sequencing call is Master's, made with this
   evidence now on file.

## Channel audit

All findings are filed in this SOW; no charter decision (build SQLite now vs. hold
everything, drop-vs-delete BigQuery, migrate-quackresearch-or-not) was made by this
stream — those are Master/operator-scope calls this investigation surfaces
decisive, evidence-backed recommendations for for, not decisions a read-only
research stream is positioned to make itself. No `RULING-*` in the current inbox
gates this specific question; none are cited as `binds:` because none apply.

— zeocore-database-research, 2026-08-20
