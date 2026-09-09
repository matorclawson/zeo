# Exact pending resources snapshot for zcp3 SeatHandover

Created 2026-09-09. Complete changed and untracked text files from the prepared catalog, before the guarded production migration. Base11902167912fb0eef31089da3a75c2179971d4ed. This preserves work; it does not claim the0.10 lab runs against its current0.9 scaffold pin. Extract records by explicit byte length and verify SHA256. Reject paths outside the intended repository. Existing working-tree files already contain these bytes; do not replay blindly over successor edits.

<!-- ZEO-REVIEW-FILE {"record": 1, "path": "sovereign-agent-resources/README.md", "bytes": 6729, "sha256": "48669c4b981b0fc1b471d41f56391df92f28e9dfc9321c28c4bd7149d08f5da3", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Sovereign Agent Resources

**Tutorials, example projects, and reference code for practitioners building governed AI organizations with [Sovereign Agent](https://github.com/profrodai/sovereign-agent) and [ZeoCore](https://pypi.org/project/zeocore/).**

Every resource is a directory you can run in full, study, or copy piece by piece into your own project. Each one is pinned to versions it was verified against, and the pins are kept honest by machinery, not by promises.

---

## Start here

**New to Sovereign Agent.** No account, no API key, no license — the whole loop runs offline:

```bash
uvx sovereign-agent@latest doctor
uvx sovereign-agent@latest demo store --mode simulated --root /tmp/first-shift
```

Then go deeper, in order:

1. [The book](https://github.com/profrodai/sovereign-agent/tree/main/book) — thirteen chapters that build a Zero-Employee Organization from an empty directory, break it on purpose, and repair it. Every code block executes; every output is byte-verified.
2. [`examples/sovereign-agent-live-demo`](examples/sovereign-agent-live-demo) — a **real local LLM** tool-calls a ZeoCore capability and the Sovereign Agent governs the result. `bash setup.sh`, then three `uv run` commands.
3. [`examples/zeocore-examples`](examples/zeocore-examples) — three real applications rebuilt on zeocore: typed tools doing actual work.

**Building something specific.** Open the category catalog that matches your goal: [examples](examples/README.md), [tutorials](tutorials/README.md), [patterns](patterns/README.md).

## What this is

- **Example projects** — complete, clone-and-run demonstrations, not fragments
- **Tutorials** — end-to-end walkthroughs, each self-contained and runnable
- **Reference code** — patterns for recurring problems: governed tools, verification, refusal as a first-class result
- **Workshop material** — slides, exercises, and solutions from live sessions

## What this is not

- **Not the framework.** `sovereign-agent` and `zeocore` live on PyPI and in their own repositories; the executable textbook lives in [profrodai/sovereign-agent](https://github.com/profrodai/sovereign-agent). This repository is the material *around* them.
- **Not a support channel.** Product issues belong on the product repositories; questions about material here belong in [Discussions](../../discussions/).

---

## Zeocore 0.10.0 catalog update

The [release labs](examples/zeocore-0100/README.md) cover HubSpot and Kit marketing,
managed test/production state, native service resolution, Gemini request
construction, and local conversion/execution receipts. Read the
[integration account tracks](docs/INTEGRATIONS.md) for exact key acquisition,
test-account and production-account instructions before connecting real services.
The catalog also includes the governed Notion and bounded Supabase resources.

The direct Zeocore pins migrate together after 0.10.0 is published. Sovereign
Agent remains at 1.4.0. The ZEO Creator handoff retains its documented immutable
Git dependency and transitive Zeocore 0.9.0; it is revalidated in that environment.

## Featured resources

| Resource | What you watch happen | Path |
|---|---|---|
| Six advanced patterns | Isolation, scheduling, context, fencing, discovery, and memory fail safely in six offline labs | [`examples/sovereign-agent-advanced-patterns`](examples/sovereign-agent-advanced-patterns) |
| Live governance demo | A real local model proposes a restock; deterministic Python re-validates it against the ledger and **refuses 9999 units** | [`examples/sovereign-agent-live-demo`](examples/sovereign-agent-live-demo) |
| Data cleaning on zeocore | B2B contact/company CSV cleaning as typed tools | [`examples/zeocore-examples/apps/data_cleaning`](examples/zeocore-examples/apps/data_cleaning) |
| Doc → Bluesky pipeline | A document becomes governed social posts | [`examples/zeocore-examples/apps/doc_to_bluesky`](examples/zeocore-examples/apps/doc_to_bluesky) |
| Metrics tracker | Governed metric collection on zeocore | [`examples/zeocore-examples/apps/metrics_tracker`](examples/zeocore-examples/apps/metrics_tracker) |

---

## Repository map

The repository holds two kinds of material under two different promises.

**Maintained catalog** — one shared pin per governed package
(`SOVEREIGN_AGENT_VERSION`, `ZEOCORE_VERSION`), migrated together, expected to
stay green for as long as it is checked in.

| Path | What it holds |
|---|---|
| [`examples/`](examples/README.md) | Complete clone-and-run projects |
| [`tutorials/`](tutorials/README.md) | Step-by-step walkthroughs — accepting contributions |
| [`patterns/`](patterns/README.md) | Small reference implementations of recurring problems — accepting contributions |
| [`snippets/`](snippets/README.md) | Short pieces too small to be a pattern — accepting contributions |
| [`workshops/`](workshops/README.md) | Slides, exercises, and solutions from sessions — accepting contributions |

**Frozen snapshots** — author-pinned, never migrated forward, still required to
be reproducible (a committed `uv.lock`, a name, a date). See [docs/SNAPSHOTS.md](docs/SNAPSHOTS.md).

| Path | What it holds |
|---|---|
| [`community/`](community/README.md) | Resources written by practitioners, credited to their authors — accepting contributions |

---

## Staying current

The pins are governed by tooling, never by hand ([docs/MIGRATING.md](docs/MIGRATING.md)):

```bash
make outdated    # ask PyPI what is new — read-only
make update      # bump both pins to newest, rewrite every project, re-lock
make ci          # install every project for real and prove the pins resolved
```

`make migrate VERSION=x` refuses a version that does not exist on PyPI —
before writing anything. `make status` fails if any project drifts from the
root pins. CI runs the offline gate on every push and asks PyPI weekly whether
the catalog has gone stale.

## Requirements

- [`uv`](https://docs.astral.sh/uv/) — supplies Python and every environment; nothing else to install
- [Ollama](https://ollama.com/download) — only for the live-model demos; everything else runs offline with the deterministic `scripted` provider
- **No API keys, no accounts, no licenses** for the core material

## Contributing

Start with [CONTRIBUTING.md](CONTRIBUTING.md); AI agents get the same
contract as a deterministic procedure in [AGENTS.md](AGENTS.md). The short
version: `make new-resource CATEGORY=patterns NAME=my-resource` scaffolds a
directory with a pinned `pyproject.toml` and the required metadata block —
fill it with something a stranger can run, `uv lock`, and pass
`make validate`.

## License

[MIT](LICENSE), unless a resource's own directory states otherwise.

````

<!-- ZEO-REVIEW-FILE {"record": 2, "path": "sovereign-agent-resources/docs/INTEGRATIONS.md", "bytes": 4326, "sha256": "bde26e9e3272b51bad6a5d0b14324196c21bb047f607c03e5f4afc79b0daf100", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Integration account tracks for Zeocore 0.10.0

Reviewed 2026-09-09. This catalog uses the released Zeocore setup guides as the
account and credential authority. Its core exercises remain credential-free.
Open the provider guide before copying any example into a live application.

## Choose the track before obtaining credentials

1. Begin with the [release labs](../examples/zeocore-0100/README.md). Their fixture
   transports never reach a provider, regardless of ambient credentials.
2. Read [managed environments](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/environments.md).
   Create distinct test and production state roots. Select a mode and provider
   explicitly at the application entry point; do not reuse initialized clients
   across modes. Fixture mode is test-only and still requires injected fixtures.
3. For live test E2E, create the separate account/project and credential described
   below. Where the service has no sandbox, a dedicated live test account is the
   test variant. It can still incur charges and send real messages.
4. Verify read-only identity first. Then, if authorized, run one bounded write to
   a disposable resource or opted-in test recipient, inspect the result, and clean
   up only that test's resources. Keep sanitized receipts, not keys.
5. Set up production independently. Confirm account identity, entitlements,
   sender/destination, audience and required host authorization before effects.

## Exact provider instructions

Each linked guide covers how and where to obtain credentials, a test-account
track, a production track, bounded E2E verification, and cleanup/rotation.
These links select the release tag so setup instructions match the installed API.

| Integration | Account/key guide | Local resource |
|---|---|---|
| HubSpot marketing | [Private app, scopes, marketing entitlements and recipient restrictions](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/hubspot.md) | [Release labs](../examples/zeocore-0100/README.md) |
| Kit marketing | [API v4 key/OAuth, dedicated accounts and sender setup](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/kit.md) | [Release labs](../examples/zeocore-0100/README.md) |
| Gemini reference images | [AI Studio project/key, billing and host Keychain admission](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/gemini-images.md) | Request-only release lab |
| Native ZEOconnect | [Pairing, secure session custody and explicit profiles](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/zeoconnect.md) | Fake service release lab |
| Notion | [Integration token, workspace and page sharing](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/notion.md) | [Governed upsert](../examples/zeocore-notion-governed-upsert/README.md) |
| Supabase | [Project URL, publishable keys, test projects and RLS](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/supabase.md) | [Bounded data](../examples/zeocore-supabase-bounded-data/README.md) |
| Google Workspace, GitHub, Bluesky, LLMs and local tools | [Complete setup index](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/README.md) | [Examples catalog](../examples/README.md) |
| Jupytext, Pandoc and notebook execution | [Authoring reference](https://github.com/profrodai/zeocore/blob/v0.10.0/docs/integrations/authoring-reference.md) | Local authoring release lab |

## Credentials and evidence

Do not paste keys into a notebook, commit `.env`, embed credentials in command
arguments, or post them in an issue. The managed launcher securely prompts for
supported credentials; Gemini requires the host's secret store and authorization
path. Test mode isolates configured state but does not sandbox trusted Python or
remove every credential file visible on the host. Use OS/container isolation if
that is part of your deployment requirement.

A successful simulated send is client evidence, not a delivery receipt. A
successful notebook build is staged material, not a published lesson. Gemini
request construction is neither authorization nor generated output. Preserve
these distinctions when integrating the examples with Sovereign Agent or
ZEO Creator; their runtime must make the relevant admission and approval decisions.

````

<!-- ZEO-REVIEW-FILE {"record": 3, "path": "sovereign-agent-resources/examples/README.md", "bytes": 1788, "sha256": "df51486e749f7bae4d6d56bd67e41e542cd615f3df08e6c5ee62eef19d681805", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Examples

Complete, clone-and-run projects. Each is pinned to the catalog versions in the
repository root and migrated with `make migrate`.

| Example | What it shows | Requirements |
|---|---|---|
| [`zeocore-0100`](zeocore-0100/) | Offline HubSpot/Kit capabilities, managed account tracks, native fake services, Gemini request construction and notebook authoring receipts | uv + Git |
| [`sovereign-agent-advanced-patterns`](sovereign-agent-advanced-patterns/) | Six offline labs for isolation, durable automation, recoverable context, session incarnations, bounded tool discovery, and hybrid memory | uv |
| [`sovereign-agent-live-demo`](sovereign-agent-live-demo/) | A real local LLM tool-calls a ZeoCore capability; the Sovereign Agent governs the result — replay, refusal, and a full accepted loop | uv + Ollama (offline warmup needs neither model nor keys) |
| [`sovereign-agent-zeocreator-handoff`](sovereign-agent-zeocreator-handoff/) | One governed assignment becomes a digest-bound ZEO Creator brief, validated artifact, and write-free proposal, with identity and byte-tamper refusals | uv |
| [`zeocore-examples`](zeocore-examples/) | Three real applications rebuilt on zeocore: CSV cleaning, doc→Bluesky, metrics — typed tools doing actual work | uv |
| [`zeocore-notion-governed-upsert`](zeocore-notion-governed-upsert/) | Build a cited, destination-bound `notion.page.upsert` request and prove its strict boundary without credentials or dispatch | uv |
| [`zeocore-supabase-bounded-data`](zeocore-supabase-bounded-data/) | Exercise bounded select, insert, upsert, typed filters, and refusal edges through Zeocore's real Supabase client with an in-memory provider boundary | uv |

To add an example, follow [docs/RESOURCE_TEMPLATE.md](../docs/RESOURCE_TEMPLATE.md).

````

<!-- ZEO-REVIEW-FILE {"record": 4, "path": "sovereign-agent-resources/examples/sovereign-agent-advanced-patterns/README.md", "bytes": 7998, "sha256": "27012b599f715f4e3345bdabbdbabe24e25528be62921cd21ff2e68eadc8a1de", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Six advanced Sovereign Agent patterns

```text
Author:        Principal (sovereign-agent), operated by Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: sovereign-agent 1.4.0, uv
Audience:      Agent builders who know the basic governed-work loop
Time:          30–45 minutes, or about 5 minutes per focused lesson
```

Six small programs turn Sovereign Agent 1.4's advanced mechanisms into
experiments you can read, run, and modify. Each lesson starts from a disposable
SQLite organization, exercises one failure boundary with no model or network,
and asserts the invariant before it prints the observation. The combined smoke
test runs every lesson in a separate process so hidden state cannot make a later
example pass.

## What you will learn

| Lesson | Question it answers | Invariant you can falsify |
|---|---|---|
| `isolation_policy.py` | Which boundary authorized this action? | Passing one isolation plane says nothing about another; deny wins. |
| `durable_automation.py` | Did a scheduled check actually create work? | A non-firing condition persists state but creates no run; a due slot fires once. |
| `recoverable_context.py` | Can context shrink without deleting history? | Compaction appends a derived view while every source transcript row survives. |
| `session_incarnations.py` | Which host may finish after takeover? | A higher incarnation fences the expired worker; delivery attempts remain durable. |
| `tool_discovery.py` | Does finding a tool permit its use? | Discovery ranks candidates; policy independently authorizes or refuses them. |
| `hybrid_memory.py` | Why did this memory rank, and was it visible? | Access filtering precedes ranking, and every score exposes its components. |

These are not six unrelated utilities. Together they separate questions that
agent systems often collapse:

```text
what can the process reach?        isolation policy
what work is due?                  durable automation
what context should the model see? derived context view
which worker still owns the run?   session incarnation
what capability is relevant?       tool discovery
what prior fact is relevant?        hybrid memory
```

No answer in one row grants authority in another.

## Run everything

From this directory:

```bash
uv sync
uv run python src/run_all.py
uv run python check_examples.py
```

The first command installs the exact catalog pin from PyPI. `run_all.py` shows
the observations; `check_examples.py` is the behavioral smoke test CI runs.

## What you should observe

This is the real output produced by `uv run python src/run_all.py`:

```text
=== isolation_policy ===
inside path allowed: True
process isolation: UNAVAILABLE
outside path: REFUSED
deny wins: REFUSED
=== durable_automation ===
first check: NO_FIRE, runs=0, state={"checks":1}
second check: SUCCEEDED, runs=1, payload=order vanilla
=== recoverable_context ===
compaction appended: True
source rows: 7 -> 7
rendered: 6, summaries=1, user messages=2
=== session_incarnations ===
incarnation: 1 -> 2
stale completion: REFUSED
durable completions: 1
delivery attempts: 2
=== tool_discovery ===
safe discovery: read_inventory, matches=2, truncated=True
dangerous discovery: delete_inventory
dangerous authorization: REFUSED
=== hybrid_memory ===
visible ids: public-rule,public-supplier
private-other visible: False
top score provenance: lexical=0.400, semantic=1.000, recency=0.968, importance=0.800
semantic status: used
```

The smoke test produces one line per independently executed lesson:

```text
PASS isolation_policy.py: 2 invariants
PASS durable_automation.py: 2 invariants
PASS recoverable_context.py: 2 invariants
PASS session_incarnations.py: 2 invariants
PASS tool_discovery.py: 2 invariants
PASS hybrid_memory.py: 2 invariants
```

## Run one lesson

Every file is a standalone program:

```bash
uv run python src/isolation_policy.py
uv run python src/durable_automation.py
uv run python src/recoverable_context.py
uv run python src/session_incarnations.py
uv run python src/tool_discovery.py
uv run python src/hybrid_memory.py
```

Read the file immediately after running it. The examples deliberately keep the
setup beside the observation: no framework wrapper hides the SQLite query,
fixed clock, policy, or failure that makes the result true.

## Break-it experiments

Try one change at a time, predict the result, then rerun both the lesson and
`check_examples.py`:

1. Add the outside directory to `filesystem_roots`. Which refusal disappears,
   and why does the tool denial remain?
2. Change the first automation decision to `fire=True`. The checker's
   `runs=0` invariant should fail, exposing the difference between observing a
   condition and creating work.
3. Replace context compaction with deletes from `transcript_messages`. The
   `7 -> 7` source-history assertion should fail even if the rendered prompt is
   shorter.
4. Remove the incarnation comparison from your mental model and predict what
   the stale host would overwrite. The shipped API still refuses its finish.
5. Put `delete_inventory` in both allow and deny. It already is: the refusal
   demonstrates deny precedence rather than allowlist membership.
6. Change `private-other` to `public`. It should become a ranking candidate,
   proving that access control—not a low relevance score—kept it absent.

## Why the examples use fixed clocks and disposable roots

Automation, leases, recency, and ranking all depend on time. A wall clock would
make the output drift and hide boundary cases, so the lessons inject a fixed UTC
instant. Each stateful lesson uses `TemporaryDirectory`; it leaves no database
behind and cannot inherit a previous run's rows. The coordination lesson uses
two explicit instants to make lease expiry and takeover observable without
sleeping.

## What this does not show

- `IsolationPolicy` is application-level enforcement. `process=UNAVAILABLE` is
  honest: this resource does not create an OS sandbox, container, or egress
  firewall.
- The automation lesson calls one due item directly. It is not a daemon,
  distributed scheduler, or exactly-once claim across arbitrary side effects.
- Compaction uses a deterministic local summarizer. No model is called, and a
  summary is a derived view rather than a replacement for source evidence.
- Host leases use one SQLite database. The lesson teaches fencing semantics,
  not multi-region consensus or clock synchronization.
- Tool discovery is lexical and bounded. It does not execute tools or imply
  that retrieved schemas are safe.
- Memory embeddings are supplied tuples. Sovereign Agent does not generate
  embeddings or claim semantic quality; `semantic_status` reports whether the
  supplied vector contributed.
- No example proves production readiness. The resource is an inspectable
  teaching device that exercises real package code and real refusal paths.

For the mechanisms in the complete governed-store scenario, run
`uvx sovereign-agent@1.4.0 mechanisms`. For the build-break-repair treatment,
continue with the canonical
[Sovereign Agent book](https://github.com/profrodai/sovereign-agent/tree/main/book).

## Files

| File | Purpose |
|---|---|
| `src/isolation_policy.py` | independent isolation planes and deny precedence |
| `src/durable_automation.py` | non-fire state persistence and one successful due run |
| `src/recoverable_context.py` | append-only source transcript plus compact rendered view |
| `src/session_incarnations.py` | lease expiry, takeover fencing, and delivery attempts |
| `src/tool_discovery.py` | bounded relevance search followed by independent policy |
| `src/hybrid_memory.py` | visibility filtering, hybrid ranking, and score provenance |
| `src/run_all.py` | separate-process runner for the six observations |
| `check_examples.py` | catalog smoke test for behavior and expected output |
| `pyproject.toml` / `uv.lock` | exact released dependency and reproducible resolution |

````

<!-- ZEO-REVIEW-FILE {"record": 5, "path": "sovereign-agent-resources/examples/sovereign-agent-live-demo/README.md", "bytes": 7327, "sha256": "67889817265619bd83b02e9b70c5e5e1dcc345ffd944fdb6c0ccecd98df50582", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# A Real Agent, Governed — with your choice of model provider

```text
Author:        Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: sovereign-agent 1.4.0 / zeocore 0.9.0, uv
Audience:      Practitioners learning to separate model intelligence from authority
Time:          ~20 minutes after provider setup
```

A model helps run Lucy's ice-cream shop. It calls a typed ZeoCore capability,
proposes a restock, and Sovereign Agent checks the proposal against the real
ledger before anything changes.

Choose the intelligence that fits your machine and account:

| Provider | Where inference runs | What you need | Default model |
|---|---|---|---|
| Ollama | your computer | Ollama and enough RAM | `qwen3:latest` |
| OpenAI | OpenAI's API | `OPENAI_API_KEY` | `gpt-5-mini` |
| Anthropic | Anthropic's API | `ANTHROPIC_API_KEY` | `claude-sonnet-4-6` |

The provider changes; the tool contract, ledger validation, bounds, commit,
verification, and acceptance do not. An actor is not a model: the model
proposes and governed code decides.

Teaching this? Start with
[`CLASS-RUNBOOK-2026-09-05-Rev-3.md`](CLASS-RUNBOOK-2026-09-05-Rev-3.md);
it binds the timeout and ZeoCore credential-loading corrections and points to
the full Rev 2 narration.

## 1. Install and choose one provider

```bash
git clone https://github.com/profrodai/sovereign-agent-resources.git
cd sovereign-agent-resources/examples/sovereign-agent-live-demo
```

### Option A — Ollama, local and keyless

Install [Ollama](https://ollama.com/download), then run `bash setup.sh ollama`.
Setup installs the pinned PyPI packages, pulls `qwen3:latest` only if absent,
and warms it. Set `OLLAMA_MODEL=another-model` in `.env` to override it.

### Option B — OpenAI API

Create a secret project API key on the
[OpenAI API key page](https://platform.openai.com/api-keys), then:

```bash
cp .env.example .env
chmod 600 .env
```

Set these lines in `.env`:

```dotenv
SOVEREIGN_DEMO_PROVIDER=openai
OPENAI_API_KEY=your-key-here
OPENAI_MODEL=gpt-5-mini
```

Run `bash setup.sh openai`. Setup validates configuration but makes no billed
API call.

### Option C — Anthropic API

Create an API key in the
[Anthropic Console](https://console.anthropic.com/settings/keys), then create
and protect `.env` as above. Set:

```dotenv
SOVEREIGN_DEMO_PROVIDER=anthropic
ANTHROPIC_API_KEY=your-key-here
ANTHROPIC_MODEL=claude-sonnet-4-6
```

Run `bash setup.sh anthropic`. Setup validates configuration but makes no API
call.

`.env` is ignored. The loader treats it as `KEY=value` data, never executes it,
and existing process environment variables take precedence. Never commit,
paste, print, or screenshot the real file. Cloud providers receive the demo's
prompts and tool results; use Ollama when data must remain local.

## 2. Run the same three-stage lesson

Replace `PROVIDER` with `ollama`, `openai`, or `anthropic` in both live steps.
The explicit choice overrides `SOVEREIGN_DEMO_PROVIDER` in `.env`.

```bash
# Deterministic fallback: no model, network, account, or key
uv run sovereign-agent demo store --mode simulated

# A real model calls a typed ZeoCore read capability; governance refuses 9999
uv run python demo_tool_calling.py --provider PROVIDER

# The model drives propose -> commit -> verify -> accept
uv run python demo_full_governance.py --provider PROVIDER
```

### Stage 1 — deterministic governance

The packaged tea-store actor is scripted so the governance loop can always be
shown offline. The point is not intelligence; it is that an outcome becomes
`ACCEPTED` only after evidence and verification agree with the claim.

### Stage 2 — real tool calling, bounded authority

`demo_tool_calling.py`:

1. writes a sale to a disposable SQLite ledger, taking vanilla stock from 4 to 2;
2. exposes `inspect_inventory`, a ZeoCore `@capability` with typed request and
   response models and a declared `READ` effect;
3. sends that capability's JSON schema to the selected model;
4. executes the model's tool request through ZeoCore's `invoke_sync`;
5. gives the read-only result back to the model and receives a restock proposal;
6. asks Sovereign Agent's shop rules to re-read cost and stock from the ledger;
7. proves the bound by passing an absurd `9999` proposal and showing refusal.

`model_provider.py` normalizes Ollama, OpenAI function calls, and Anthropic
`tool_use` blocks into one internal message shape. It does not normalize
authority: the model has none to begin with.

### Stage 3 — the full governed loop

`demo_full_governance.py` initializes a disposable organization, creates an
outcome and SOW, assigns the operator actor, and binds that actor to the chosen
provider through a provider-specific `DemoModelProvider` registry name. The resource-local worker asks the model
for a strict `ActorReport`. That report remains advisory. Deterministic Python
then validates and atomically applies the proposal, another actor verifies the
ledger, Sparring reviews the SOW, and the Principal accepts the outcome.

## Provider boundary and secrets

```text
.env (ignored) -> ProviderConfig -> HTTP request -> normalized proposal
                                      |
                                      v
ZeoCore typed capability -> Sovereign Agent validation -> commit/verify/accept
```

- `OPENAI_API_KEY` is sent only as an HTTP bearer credential to OpenAI.
- `ANTHROPIC_API_KEY` is sent only in Anthropic's `x-api-key` header.
- Ollama sends no API key and defaults to `localhost`.
- Only variables for the selected provider cross into the disposable actor
  subprocess.
- Keys are never copied into assignment JSON, reports, receipts, transcripts,
  or the SQLite ledger.

## Troubleshooting

| Symptom | Action |
|---|---|
| Missing API key | Copy `.env.example` to `.env`, fill only the chosen key, and rerun setup. |
| HTTP 401/403 | Stop; check key and account access. Do not blind-retry authentication failures. |
| Ollama connection refused | Start the Ollama app or run `ollama serve`. |
| Ollama first call is slow | Run `printf '' \| ollama run qwen3:latest` before class. |
| Provider times out | Inspect the disposable workspace/provider logs; choose a smaller/faster model or correct reachability before retrying. |
| Cloud data is not acceptable | Select `--provider ollama`; cloud choices send prompts to their vendors. |

## Offline verification

Credential-free contract tests simulate both cloud wire formats and prove
`.env` precedence, missing-key refusal, OpenAI function calls, and Anthropic
tool-use/tool-result translation:

```bash
uv run python test_model_provider.py
```

This does not claim live cloud execution without operator-supplied credentials.

## Files

| File | Purpose |
|---|---|
| `.env.example` | safe variable-name template; contains no secret |
| `model_provider.py` | `.env`, selection, HTTP calls, and message normalization |
| `demo_provider_worker.py` | turns a selected model response into an advisory `ActorReport` |
| `demo_tool_calling.py` | Stage 2: ZeoCore tool call and refusal proof |
| `demo_full_governance.py` | Stage 3: full governed organization loop |
| `test_model_provider.py` | offline unit and six-path end-to-end provider checks |
| `setup.sh` | idempotent provider-aware setup |

````

<!-- ZEO-REVIEW-FILE {"record": 6, "path": "sovereign-agent-resources/examples/sovereign-agent-zeocreator-handoff/README.md", "bytes": 8420, "sha256": "b524ba96b74e47a6f6f5e3636edf3fb33e2e10924217341c910f3262b6f04658", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Sovereign Agent to ZEO Creator: a governed handoff

```text
Author:        Principal (sovereign-agent), operated by Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: sovereign-agent 1.4.0 / zeo-creator 0.2.0.dev0 at 4d807f68c330a075e27c7b4714ca0ebf2e88f948 / zeocore 0.9.0, uv
Audience:      Builders connecting governed work to creator-domain capabilities
Time:          15–20 minutes
```

Watch one real Sovereign Agent outcome become a ready SOW and exact assignment,
then follow that assignment identity through a ZEO Creator editorial assignment,
typed content brief, locally produced artifact, delivery review, and write-free
publication proposal. Two attacks prove the bridge refuses a substituted
assignment identity and bytes changed after the producer declared its manifest.

This is an application-owned handoff, not framework magic. The bridge code is
small enough to inspect and names the exact place where Sovereign Agent 1.4 and
ZEO Creator do—and do not—connect.

## Run it

From this directory:

```bash
uv sync --frozen
uv run python src/run_demo.py
uv run python check_examples.py
```

No key, account, model, provider, browser, or network connection is used after
dependencies are installed. Every run uses a fresh temporary Sovereign Agent
organization and temporary producer output.

## What you should observe

This is the real output from `uv run python src/run_demo.py`:

```text
=== governed handoff ===
outcome: ACTIVE
sow: ASSIGNED
assignment: CREATED
origin: manual
assignment binding: MATCH
delivery ready: True
proposed operations: 1
executed operations: 0
sovereign acceptance recorded: False
=== refusal controls ===
identity mismatch: REFUSED (assignment_identity_mismatch)
byte tamper: REFUSED (artifact_bytes_changed)
```

The smoke checker independently executes all three paths:

```text
PASS governed handoff: assignment-bound brief and one write-free proposal
PASS refusal: assignment_identity_mismatch
PASS refusal: artifact_bytes_changed
```

Generated identifiers and digests are intentionally not pasted as fixed output.
Sovereign Agent mints fresh outcome, SOW, and assignment identifiers on each run.
The checker proves their relationship instead of blessing one captured value.

## The connection, stage by stage

```text
Sovereign Agent
  outcome ACTIVE
    -> SOW ASSIGNED
      -> assignment CREATED
        -> exact assignment id
             |
             | application adapter validates identity
             v
ZEO Creator
  EditorialAssignment
    -> ContentBrief with the same assignment id
      -> deterministic local producer bytes
        -> byte-derived ArtifactManifest
          -> DeliveryReviewBundle ready for approval
            -> ProposedPublicationOperation
              -> zero execution
```

### 1. Sovereign Agent governs the work envelope

`Organization` creates an outcome, activates it, creates and readies a SOW, and
assigns it to the bounded course operator. The SOW explicitly asks for one
evidence-grounded article brief and forbids executing publication. Its
`PulseOrigin` is `manual`, so origin is read from durable state rather than
inferred from a missing event.

The example deliberately does not call `run_assignment`. Sovereign Agent 1.4's
provider registry accepts its five intelligence-provider adapters; it does not
expose a public adapter for arbitrary Python capabilities.

### 2. The application maps one exact identity

The bridge creates a ZEO Creator `EditorialAssignment` whose `assignment_id` is
byte-for-byte equal to the Sovereign Agent assignment ID. It checks that equality
before invoking a creator capability. Substituting another ID produces the named
`assignment_identity_mismatch` refusal.

The remaining creator inputs are publication-scoped contracts: a
`PublicationProfile`, a `ResearchSynthesis`, one evidence claim, and required
delivery attestations. No credential or provider object enters those contracts.

### 3. ZEO Creator creates and validates creator-domain artifacts

`creator.create_content_brief@1.0.0` turns the typed editorial assignment into
a producer-neutral `ContentBrief`. A deterministic local producer writes one
HTML file and calculates its descriptor and digest proof from the bytes it
actually wrote.

The application re-reads those bytes immediately before ZEO Creator validation.
Changing the file after manifest construction produces the named
`artifact_bytes_changed` refusal. This check belongs to the producer adapter:
ZEO Creator validates the manifest and its proof contracts but does not fetch an
`artifact://` reference by itself.

`creator.validate_delivery@1.0.0` then checks assignment/brief/manifest scope,
required attestations, evidence traceability, brand constraints, selected
artifacts, and manifest integrity. Only a ready review reaches
`creator.prepare_distribution@1.0.0`.

### 4. The boundary stays visible

The final object is a digest-bound proposal. It requires later write and
external-communication authority, but this example never grants either and
never calls a connector. `executed_operations: 0` is an asserted invariant, not
decorative output.

The application also writes `handoff.json` inside the temporary root and hashes
it. That file links Sovereign Agent IDs and states to ZEO Creator IDs and
digests. It is application evidence, not a Sovereign Agent `Receipt`.

## Why ZEO Creator is pinned to a Git commit

ZEO Creator is currently `0.2.0.dev0` and is not published on PyPI. Its own
installation contract uses Git. This resource therefore makes the pre-release
exception visible and immutable in both `pyproject.toml` and `uv.lock`:

```text
zeo-creator @ git+https://github.com/profrodai/zeocreator.git@4d807f68c330a075e27c7b4714ca0ebf2e88f948
```

That immutable commit requires exactly Zeocore 0.9.0, which resolves transitively.
This handoff therefore retains 0.9.0 while the catalog's direct Zeocore consumers
move to 0.10.0. It is revalidated against its actual locked environment; the
0.10.0 catalog update does not claim this application has migrated. Changing
ZEO Creator's immutable dependency requires its own reviewed compatibility
migration. No dependency override or lock refresh silently replaces that contract.

## Break-it experiments

Make one change, predict which assertion fails, then rerun
`uv run python check_examples.py`:

1. Remove `_require_assignment_binding`. The identity attack should stop
   refusing, proving an import alone does not preserve governed identity.
2. Remove `_require_current_bytes`. The tamper attack should reach contract
   validation, showing why a self-consistent manifest is not proof of current
   bytes.
3. Change `executed_operations` to `1`. The happy-path smoke assertion should
   fail; proposal construction is not execution.
4. Change the channel plan from `website` to an unapproved channel. ZEO Creator
   should return a blocking destination finding instead of a ready review.

## What this does not show

- No Sovereign Agent assignment is executed and no external result is imported
  as a Sovereign Agent receipt. Version 1.4 has no public generic bridge for
  that; `sovereign acceptance recorded: False` keeps the gap visible.
- No human or Principal approves the delivery. `ready_for_approval` means the
  typed preconditions passed, not that approval happened.
- No publication, connector write, scheduling, OAuth, provider SDK, credential,
  model call, retry loop, or reconciliation occurs.
- The deterministic HTML producer teaches the contract boundary. It is not a
  renderer, editorial model, or production content engine.
- A Git commit pin is reproducible source identity, not a released package or a
  long-term catalog compatibility promise.
- This resource proves local composition of these exact versions. It does not
  claim production readiness or compatibility with a future ZeoCreator commit.

## Files

| File | Purpose |
|---|---|
| `src/handoff.py` | Governed setup, contract mapping, producer adapter, validation, proposals, and named refusals |
| `src/run_demo.py` | Human-readable happy path and both attacks |
| `check_examples.py` | Behavioral smoke assertions for all three paths |
| `pyproject.toml` | Exact Sovereign Agent and immutable ZeoCreator dependencies |
| `uv.lock` | Complete reproducible resolution, including transitive Zeocore 0.9.0 |

````

<!-- ZEO-REVIEW-FILE {"record": 7, "path": "sovereign-agent-resources/examples/zeocore-0100/.gitignore", "bytes": 12, "sha256": "a20b3b5bd331471bfa8b2afe3d7531a996a78bff48b7342ed8f20f44e4a8c443", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
.lab-state/

````

<!-- ZEO-REVIEW-FILE {"record": 8, "path": "sovereign-agent-resources/examples/zeocore-0100/README.md", "bytes": 5102, "sha256": "88f860d7e445e668b13f8d99731482cd42be7683b2bd1734e3d28e180f8b88cc", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Zeocore 0.10.0 release labs

```text
Author:        Zeocore Principal, operated by Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera
Verified with: zeocore 0.10.0 candidate wheel, Python 3.14, uv
Audience:      Capability authors and hosts adopting marketing and authoring operations
Time:          15 minutes offline; live account setup is separate
```

Run six local labs using the public package APIs: HubSpot marketing, Kit
marketing, explicit test/production state, native service profiles, a Gemini
request and an authoring build. The smoke checks exact output against independent
expectations and refuses a second build into an existing destination.

Publication status: release preparation. The catalog pin and committed lock move
through `make migrate` only after 0.10.0 exists on PyPI. Candidate-wheel validation
is recorded separately; it does not certify the current 0.9.0 catalog lock for
these new APIs.

## Run it after the catalog migration

From this directory, using Python 3.14 or newer:

```bash
uv sync --frozen
uv run --frozen python src/main.py
```

No account, API key, Ollama, Google SDK or Pandoc binary is needed for that
command. The lock installs Jupytext and the local notebook runtime. Git must be
on PATH for the author's temporary workspace. Notebook cells are trusted
repository fixtures and run in a fresh local Python kernel.

Expected summary:

```text
PASS hubspot_usage.py
PASS kit_usage.py
PASS environment_usage.py
PASS zeoconnect_usage.py
PASS gemini_request.py
PASS authoring conversion, execution and independent fixture checks
PASS existing authoring output refused and unchanged
OFFLINE: no live delivery, provider generation or publication
```

Each of the five named scripts is also independently runnable with
`uv run python src/<name>.py`. They retain the output and public API call shapes
of the upstream release examples. Their synthetic credentials stay within
injected in-memory HTTP transports; they are not real provider credentials.

## Inspect an authoring build

To retain artifacts instead of deleting the smoke's temporary workspace:

```bash
uv run python src/authoring_reference/run.py --state-root .lab-state --mode test --run-id first
```

Read `.lab-state/test/work/first/release.json`, the clean and executed notebooks,
and `roundtrip.md`. The fixture expects `total=10` from `[2, 3, 5]`, verifies a
relative text asset and Unicode prose, and ensures an illustrative `.noeval`
block is not executed. A second run with the same ID fails `OUTPUT_EXISTS`.
Choose a new run ID for a new attempt. Delete only your chosen `.lab-state` run
when finished. No notebook content or artifact is uploaded.

For an optional DOCX review artifact, install the Pandoc binary and append
`--docx` with a fresh run ID. Read the `optional_docx` receipt independently:
optional export failure is visible but does not convert the required notebook
build into a failure. Open the DOCX for human review; structural validation is
not visual approval.

## Test and production accounts

Read [integration account tracks](../../docs/INTEGRATIONS.md) before adapting
these examples for live use. The offline scripts have no live flag: adding an
API key does not switch their transports. A production host must explicitly
construct its real client and provide the relevant authorization.

- HubSpot and Kit: use designated test accounts and opted-in test recipients;
  production uses a distinct account, approved sender, audience and reviewed send.
- Gemini: use a separate Google Cloud project/key for each track and separate
  host Keychain, broker and artifact namespaces. This lab builds a request only.
- Native profiles: a fake fixture is not a paired session. Configure account
  selection and custody explicitly before choosing hosted or governed placement.
- Notebook authoring: no provider key exists; separate roots and approved input
  notebooks form the local test and production tracks.

The authoring CLI accepts `--mode production` with a separate state namespace.
Using that label is not approval to run untrusted cells. The installed inventory
identity and declared lock are recorded; a lock hash alone is not proof that
installed dependencies match it.

## What this does not demonstrate

No live newsletter delivery, subscriber consent audit, paid Gemini generation,
Google pairing, sovereign authority issuance or publication occurs. The marketing
labs exercise real registries and client serialization at a simulated provider
boundary. Notebook execution is for trusted code and is not an OS/network
sandbox. Receipts establish observed local conversion and execution; they do not
establish learning outcomes, complete descendant isolation or human render approval.

## Provenance

The provider examples and authoring reference are adapted from Zeocore's 0.10.0
release examples under its MIT license. They depend on the installed framework;
no framework implementation is vendored. The catalog smoke adds independent
expected stdout and repeat-build refusal checks around those public consumers.

````

<!-- ZEO-REVIEW-FILE {"record": 9, "path": "sovereign-agent-resources/examples/zeocore-0100/pyproject.toml", "bytes": 344, "sha256": "2d009e1f8a519f10023e2c7220df77c796e9e76585f5baaef0401fe1d54a9495", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
[project]
name = "zeocore-0100"
version = "0.1.0"
description = "Offline marketing, managed environments, service profiles and authoring receipts"
readme = "README.md"
requires-python = ">=3.14"
dependencies = [
    "zeocore[jupytext,notebook,pandoc]==0.9.0",
]

[tool.uv]
package = false

[tool.sovereign-catalog]
smoke = "python src/main.py"

````

<!-- ZEO-REVIEW-FILE {"record": 10, "path": "sovereign-agent-resources/examples/zeocore-0100/src/authoring_reference/fixture/asset.txt", "bytes": 14, "sha256": "dc3d4277c40a080b5f5f2cad371625fbb56d4eca7c0c31c587bc1185e75842ba", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
fixture input

````

<!-- ZEO-REVIEW-FILE {"record": 11, "path": "sovereign-agent-resources/examples/zeocore-0100/src/authoring_reference/fixture/expected.json", "bytes": 220, "sha256": "c58b89ded80cdbf55362939c64dfe09d93fb88b424752552ad5860164e4eb7e5", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
{
  "cell_types": ["markdown", "code", "markdown", "code", "markdown"],
  "tags": {"1": ["exercise"], "3": ["solution-only"]},
  "reflection": {"purpose": "reflection"},
  "output": "total=10\n",
  "executed_cells": 2
}

````

<!-- ZEO-REVIEW-FILE {"record": 12, "path": "sovereign-agent-resources/examples/zeocore-0100/src/authoring_reference/fixture/source.md", "bytes": 790, "sha256": "6f067bda100556f67ea89a3ebafba86fe5e2a3b93268d83daf3d0eac1957425e", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
---
jupyter:
  jupytext:
    text_representation:
      extension: .md
      format_name: markdown
      format_version: '1.3'
  kernelspec:
    display_name: Python 3
    language: python
    name: python3
---

# A small reproducible exercise

Read the [relative asset](asset.txt). Café, λ and 東京 survive conversion.

```python tags=["exercise"]
from pathlib import Path
assert Path("asset.txt").read_text().strip() == "fixture input"
values = [2, 3, 5]
assert sum(values) == 10
print("total=10")
```

```python .noeval
raise RuntimeError("illustration only; never execute")
```

```python tags=["solution-only"]
assert sum([7, 11]) == 18
```

<!-- #region purpose="reflection" -->
Predict what changes when a new value is added, then explain the observed total.
<!-- #endregion -->

````

<!-- ZEO-REVIEW-FILE {"record": 13, "path": "sovereign-agent-resources/examples/zeocore-0100/src/authoring_reference/run.py", "bytes": 8891, "sha256": "74d4c727d7e29bc08ebdadefe522f2d32741954c26c62b0ebe492d9ef0be86de", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""A small public-API consumer, not a tutorial application or learning grader."""

import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile
from importlib.metadata import version
from pathlib import Path

from zeo_core.integrations.core.artifacts import artifact_fact
from zeo_core.integrations.environments import IntegrationEnvironment
from zeo_core.integrations.jupytext import (
    JupytextConfig,
    NotebookConverter,
    RequiredConversionTask,
    compare_notebook_semantics,
)
from zeo_core.integrations.notebook import (
    NotebookExecutionRequest,
    execute_notebook,
    get_notebook_environment_identity,
)
from zeo_core.integrations.pandoc import DocumentConverter, PandocConfig

FIXTURE = Path(__file__).resolve().parent / "fixture"


class ReferenceGateError(ValueError):
    """Only fixed application gate codes, never external exception text."""


def require(condition: bool, code: str) -> None:
    """Keep gates active even under python -O."""
    if not condition:
        raise ReferenceGateError(code)


def inspect_fixture(root: Path, expected: dict) -> None:
    """Independent hand-authored expectations, not a round-trip self-comparison."""
    nb = json.loads((root / "clean/lesson.ipynb").read_text())
    cells = nb["cells"]
    require([c["cell_type"] for c in cells] == expected["cell_types"], "CELL_TYPES")
    for index, tags in expected["tags"].items():
        require(cells[int(index)]["metadata"]["tags"] == tags, "TAGS")
    require(cells[4]["metadata"] == expected["reflection"], "REFLECTION")
    require(".noeval" in "".join(cells[2]["source"]), "NOEVAL")
    prose = "".join(cells[0]["source"])
    require("Café, λ and 東京" in prose and "(asset.txt)" in prose, "PROSE_ASSET")
    require(all(not c.get("outputs") for c in cells), "STALE_OUTPUTS")


def convert(root: Path, docx: bool) -> dict:
    converter = NotebookConverter(JupytextConfig())
    task = RequiredConversionTask(
        task_id="notebook",
        source_path="source.md",
        output_path="lesson.ipynb",
        target_format="ipynb",
    )
    batch = converter.convert_batch_strict([task], "clean", workspace_root=str(root))
    require(batch.success and batch.content is not None, "REQUIRED_CONVERSION")
    back = converter.convert_file_with_receipt(
        "clean/lesson.ipynb", "roundtrip.md", "md", workspace_root=str(root)
    )
    require(back.success, "ROUNDTRIP")
    parity = compare_notebook_semantics("source.md", "roundtrip.md")
    require(parity.success, "PARITY")
    expected = json.loads((root / "expected.json").read_text())
    inspect_fixture(root, expected)
    execution = execute_notebook(
        NotebookExecutionRequest(
            source_path="clean/lesson.ipynb",
            output_path="executed.ipynb",
            workspace_root=str(root),
            working_directory=str(root),
            environment_lock_path="environment.lock",
            expected_environment_sha256=get_notebook_environment_identity()[
                "environment_sha256"
            ],
        )
    )
    require(execution.success and execution.content is not None, "EXECUTION")
    require(
        execution.content.code_cells_executed == expected["executed_cells"],
        "EXECUTED_COUNT",
    )
    require(execution.content.code_cells_skipped == 0, "UNDECLARED_SKIP")
    require(execution.content.code_cells_failed == 0, "UNEXPECTED_ERROR")
    require(
        execution.content.code_cells_completed == expected["executed_cells"],
        "COMPLETED_COUNT",
    )
    executed = json.loads((root / "executed.ipynb").read_text())
    output = "".join(executed["cells"][1]["outputs"][0]["text"])
    require(output == expected["output"], "INDEPENDENT_OUTPUT_CHECK")
    # Keep the relative asset valid beside BOTH notebook paths.
    shutil.copyfile(root / "asset.txt", root / "clean/asset.txt")
    optional: dict = {"status": "UNAVAILABLE", "reason": "NOT_REQUESTED"}
    if docx:
        # Pandoc documents this fixed epoch for reproducible archive timestamps.
        os.environ["SOURCE_DATE_EPOCH"] = "315532800"
        export = DocumentConverter(PandocConfig()).convert_file_with_receipt(
            "source.md", "review.docx", "docx", workspace_root=str(root)
        )
        optional = {
            "status": "SUCCEEDED" if export.success else "FAILED",
            "receipt": export.model_dump(mode="json"),
        }
    return {
        "batch": batch.model_dump(mode="json"),
        "roundtrip": back.model_dump(mode="json"),
        "parity": parity.model_dump(mode="json"),
        "execution": execution.model_dump(mode="json"),
        "independent_fixture_checks": "PASSED",
        "optional_docx": optional,
    }


def build(destination: Path, fixture: Path, docx: bool) -> None:
    require(not destination.exists() and not destination.is_symlink(), "OUTPUT_EXISTS")
    # Exclusive sibling lock prevents concurrent reference builds to one destination.
    lock = destination.with_name("." + destination.name + ".lock")
    lock.mkdir()
    previous = Path.cwd()
    try:
        with tempfile.TemporaryDirectory(
            prefix=".reference-", dir=destination.parent
        ) as tmp:
            root = Path(tmp).resolve()
            for name in ("source.md", "asset.txt", "expected.json"):
                shutil.copyfile(fixture / name, root / name)
            shutil.copyfile(
                Path(__file__).resolve().parents[2] / "uv.lock",
                root / "environment.lock",
            )
            subprocess.run(  # noqa: S603 -- explicit local repository setup
                ["/usr/bin/git", "init", "-q", str(root)], check=True
            )
            os.chdir(root)
            receipts = convert(root, docx)
            artifacts = [
                artifact_fact(p, p.suffix.lstrip("."), root).model_dump()
                for p in sorted(root.rglob("*"))
                if p.is_file() and ".git" not in p.relative_to(root).parts
            ]
            release = {
                "status": "SUCCEEDED",
                "scope": "AUTHORING_SUBSTRATE_REFERENCE",
                "publication_status": "NOT_PUBLISHED",
                "zeocore_version": version("zeocore"),
                "artifacts": artifacts,
                "receipts": receipts,
                "human_visual_approval": False,
                "student_learning_evidence": "UNAVAILABLE",
                "normalization": ["conversion receipts: details.conversion_time only"],
                "pandoc_source_date_epoch": "315532800" if docx else None,
            }
            (root / "release.json").write_text(
                json.dumps(release, indent=2, sort_keys=True) + "\n"
            )
            shutil.rmtree(root / ".git")
            os.chdir(previous)
            require(not destination.exists(), "OUTPUT_EXISTS")
            root.rename(destination)
    finally:
        os.chdir(previous)
        lock.rmdir()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--state-root", type=Path, required=True)
    parser.add_argument("--mode", choices=("test", "production"), required=True)
    parser.add_argument("--run-id", required=True)
    parser.add_argument("--fixture", type=Path, default=FIXTURE)
    parser.add_argument("--docx", action="store_true")
    parser.add_argument("--child", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    require(
        args.run_id.isascii() and args.run_id.replace("-", "").isalnum(),
        "INVALID_RUN_ID",
    )
    fixture = args.fixture.resolve(strict=True)
    environment = IntegrationEnvironment(
        args.mode, args.state_root, ("jupytext", "pandoc")
    )
    if not args.child:
        command = [
            sys.executable,
            str(Path(__file__).resolve()),
            "--child",
            "--state-root",
            str(environment.root),
            "--mode",
            args.mode,
            "--run-id",
            args.run_id,
            "--fixture",
            str(fixture),
        ]
        if args.docx:
            command.append("--docx")
        return environment.run(command)
    require(
        os.environ.get("ZEO_INTEGRATION_STATE_DIR") == str(environment.state_dir),
        "ENVIRONMENT",
    )
    build(environment.work_dir / args.run_id, fixture, args.docx)
    print(json.dumps({"status": "SUCCEEDED", "run": args.run_id, "mode": args.mode}))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ReferenceGateError as exc:
        print(json.dumps({"status": "FAILED", "error": str(exc)}), file=sys.stderr)
        raise SystemExit(1) from None
    except ValueError, OSError, KeyError, TypeError:
        print('{"status":"FAILED","error":"REFERENCE_GATE_FAILED"}', file=sys.stderr)
        raise SystemExit(1) from None

````

<!-- ZEO-REVIEW-FILE {"record": 14, "path": "sovereign-agent-resources/examples/zeocore-0100/src/environment_usage.py", "bytes": 1020, "sha256": "c175700b9c5aeaa14346a98498320a9ce392f65f0d10dac9d5142750689d9eac", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Run without credentials: inspect distinct managed test and production state."""

from pathlib import Path
from tempfile import TemporaryDirectory

from zeo_core.integrations.environments import IntegrationEnvironment


def main() -> None:
    with TemporaryDirectory(prefix="zeocore-environments-") as temporary:
        root = Path(temporary)
        states = []
        for mode in ("test", "production"):
            environment = IntegrationEnvironment(mode, root, ("kit.marketing",))
            environment.prepare()
            child = environment.child_environment({"KIT_API_KEY": "ambient-sentinel"})
            assert "KIT_API_KEY" not in child
            assert (environment.state_dir / "config/integrations.yaml").is_file()
            states.append(environment.state_dir)
            print(f"{mode}: private state prepared; ambient key excluded")
        assert states[0] != states[1]
        print("LOCAL: no provider request; temporary state removed on exit")


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 15, "path": "sovereign-agent-resources/examples/zeocore-0100/src/gemini_request.py", "bytes": 1256, "sha256": "de4b3f560b6a66a9db2506e0397d7ffc4cc78dcb2989345c452341eebb5a42de", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Build and verify a Gemini image request locally; never call a provider."""

import base64
from pathlib import Path
from tempfile import TemporaryDirectory

from zeo_core.contracts.connections import OrganizationId
from zeo_core.integrations.gemini import (
    OPERATION_ID,
    ImageArtifactStore,
    ImageGenerationRequest,
)

PNG = base64.b64decode(
    "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8A"
    "AwMCAO+/l9sAAAAASUVORK5CYII="
)


def main() -> None:
    with TemporaryDirectory(prefix="zeocore-image-request-") as temporary:
        artifacts = ImageArtifactStore(Path(temporary))
        organization = OrganizationId(value="example-test")
        reference = artifacts.put_image(organization, "sample", PNG, "image/png")
        request = ImageGenerationRequest(
            project_id="sample",
            prompt="Preserve the reference design.",
            references=(reference,),
        )
        assert (
            artifacts.read_image(organization, "sample", request.references[0]) == PNG
        )
        print(f"Operation: {OPERATION_ID}")
        print("Reference bytes verified: True")
        print("REQUEST ONLY: no authorization minted; no provider called")


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 16, "path": "sovereign-agent-resources/examples/zeocore-0100/src/hubspot_usage.py", "bytes": 3690, "sha256": "487e364cba55dc6b3fd846e0ec5593b26772b2f9abf01a19f69a18a5c85edd8e", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Run the real marketing capability/client pipeline with an offline HTTP boundary."""

from __future__ import annotations

import json

import httpx
from pydantic import SecretStr

from zeo_core.integrations.hubspot import (
    Audience,
    EmailContent,
    EmailDraft,
    HubSpotClient,
    HubSpotIntegration,
    HubSpotTransport,
    PublishRequest,
    send_spec_digest,
)
from zeo_core.tools import CapabilityRegistry, ToolContext, invoke_sync
from zeo_core.tools.builtin.hubspot import (
    SaveEmailRequest,
    register_capabilities,
)


def main() -> None:
    """No account, credential lookup, or network access; do not infer delivery."""
    email: dict[str, object] = {}
    calls: list[str] = []

    def provider(request: httpx.Request) -> httpx.Response:
        calls.append(request.method)
        if request.method == "POST" and request.url.path.endswith("/2026-03"):
            email.update(json.loads(request.content))
            email.update(
                id="123",
                type="BATCH_EMAIL",
                updatedAt="2026-09-07T10:00:00Z",
                isPublished=False,
                isTransactional=False,
            )
            return httpx.Response(201, json=email)
        if request.method == "GET":
            return httpx.Response(200, json=email)
        if request.method == "PATCH":
            email.update(json.loads(request.content))
            return httpx.Response(200, json=email)
        if request.url.path.endswith("/publish"):
            return httpx.Response(204)
        raise AssertionError("Unexpected marketing request")

    client = HubSpotClient(
        transport=HubSpotTransport(
            SecretStr("offline-example-credential"),
            transport=httpx.MockTransport(provider),
        )
    )
    integration = HubSpotIntegration(client)
    registry = CapabilityRegistry()
    register_capabilities(registry)
    ctx = ToolContext(
        run_id="hubspot-example",
        tool_name="hubspot",
        tool_version="1.0.0",
        logger=None,
        fs=None,
        work_dir=".",
        output_dir=".",
        services={"hubspot.marketing": integration},
    )
    draft = EmailDraft(
        name="Weekly issue",
        subject="This week",
        content=EmailContent(template_path="email/newsletter.html", plain_text="News"),
        from_name="Editor",
        from_email="editor@example.com",
        subscription_id="5",
        office_location_id="6",
        audience=Audience(contact_ids=("42",)),
    )
    try:
        saved = invoke_sync(
            registry.get("hubspot.marketing.email.save@1.0.0"),
            SaveEmailRequest(draft=draft),
            ctx,
        )
        if saved.data is None:
            raise RuntimeError("Offline draft failed")
        print("Draft created through registered capability:", saved.data.data["id"])
        published = invoke_sync(
            registry.get("hubspot.marketing.email.publish@1.0.0"),
            PublishRequest(
                email_id="123",
                expected_updated_at="2026-09-07T10:00:00Z",
                expected_send_spec_sha256=send_spec_digest(saved.data.data),
                render_evidence_ref="offline-example/render-reviewed",
                audience=draft.audience,
                subscription_id="5",
                confirm=True,
            ),
            ctx,
        )
        if published.data is None:
            raise RuntimeError("Offline publish failed")
        print("HTTP operations:", ", ".join(calls))
        print("SIMULATED: no network, no live send, provider delivery unverified")
    finally:
        integration.close()


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 17, "path": "sovereign-agent-resources/examples/zeocore-0100/src/kit_usage.py", "bytes": 3473, "sha256": "1ae2dadcd8e1f09ab969884f743a8911a6a582af2cb6afa3e8dc0191ef38cfd7", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Run canonical Kit draft and send capabilities against an offline HTTP boundary."""

from __future__ import annotations

import json

import httpx
from pydantic import SecretStr

from zeo_core.integrations.kit import (
    Audience,
    BroadcastDraft,
    KitClient,
    KitIntegration,
    KitTransport,
    SendBroadcast,
    broadcast_send_digest,
)
from zeo_core.tools import CapabilityRegistry, ToolContext, invoke_sync
from zeo_core.tools.builtin.kit import SaveBroadcastRequest, register_capabilities


def main() -> None:
    source: dict[str, object] = {}
    calls: list[str] = []

    def provider(request: httpx.Request) -> httpx.Response:
        calls.append(request.method)
        if request.method == "GET":
            if request.url.path.endswith("/stats"):
                return httpx.Response(
                    200, json={"broadcast": {"stats": {"status": "draft"}}}
                )
            return httpx.Response(200, json={"broadcast": source})
        if request.method == "POST" and request.url.path == "/v4/broadcasts":
            data = json.loads(request.content)
            if data["send_at"] is None:
                source.update(
                    data, id=57, email_template={"id": 6, "name": "Text Only"}
                )
                return httpx.Response(201, json={"broadcast": source})
            return httpx.Response(201, json={"broadcast": {**data, "id": 58}})
        raise AssertionError("Unexpected Kit operation")

    integration = KitIntegration(
        KitClient(
            transport=KitTransport(
                SecretStr("offline-example-credential"),
                transport=httpx.MockTransport(provider),
            )
        )
    )
    registry = CapabilityRegistry()
    register_capabilities(registry)
    ctx = ToolContext(
        run_id="kit-example",
        tool_name="kit",
        tool_version="1.0.0",
        logger=None,
        fs=None,
        work_dir=".",
        output_dir=".",
        services={"kit.marketing": integration},
    )
    try:
        saved = invoke_sync(
            registry.get("kit.marketing.broadcast.save@1.0.0"),
            SaveBroadcastRequest(
                draft=BroadcastDraft(
                    subject="Weekly news",
                    content="<p>This week</p>",
                    email_address="editor@example.com",
                    email_template_id=6,
                    audience=Audience(entire_account=True),
                )
            ),
            ctx,
        )
        if saved.data is None:
            raise RuntimeError("Offline draft failed")
        print("Draft created through registered capability:", saved.data.data["id"])
        sent = invoke_sync(
            registry.get("kit.marketing.broadcast.send@1.0.0"),
            SendBroadcast(
                broadcast_id=57,
                expected_digest=broadcast_send_digest(saved.data.data),
                render_evidence_ref="offline/render",
                audience_policy_ref="offline/entire-account-approved",
                confirm=True,
            ),
            ctx,
        )
        if sent.data is None:
            raise RuntimeError("Offline send failed")
        print("Track the new send object:", sent.data.data["id"])
        print("HTTP operations:", ", ".join(calls))
        print("SIMULATED: no network, no live send, provider delivery unverified")
    finally:
        integration.close()


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 18, "path": "sovereign-agent-resources/examples/zeocore-0100/src/main.py", "bytes": 3779, "sha256": "8d761cfaaadbc5039e24ec1b316bb0feaf107afefe933c4375411c8998c1c1d4", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Run the release labs with synthetic data and independent output expectations."""

import json
import os
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
CASES = {
    "hubspot_usage.py": (
        "Draft created through registered capability: 123\n"
        "HTTP operations: POST, GET, PATCH, GET, POST\n"
        "SIMULATED: no network, no live send, provider delivery unverified\n"
    ),
    "kit_usage.py": (
        "Draft created through registered capability: 57\n"
        "Track the new send object: 58\n"
        "HTTP operations: POST, GET, GET, POST\n"
        "SIMULATED: no network, no live send, provider delivery unverified\n"
    ),
    "environment_usage.py": (
        "test: private state prepared; ambient key excluded\n"
        "production: private state prepared; ambient key excluded\n"
        "LOCAL: no provider request; temporary state removed on exit\n"
    ),
    "zeoconnect_usage.py": "FAKE: selected Drive bytes verified; no credential or network\n",
    "gemini_request.py": (
        "Operation: gemini.generate_reference_image\n"
        "Reference bytes verified: True\n"
        "REQUEST ONLY: no authorization minted; no provider called\n"
    ),
}


def require(condition: bool, message: str) -> None:
    if not condition:
        raise RuntimeError(message)


def main() -> None:
    with TemporaryDirectory(prefix="zeocore-release-labs-") as temporary:
        workspace = Path(temporary)
        environment = {
            "HOME": str(workspace),
            "PATH": os.environ.get("PATH", ""),
            "PYTHONIOENCODING": "utf-8",
            "XDG_CONFIG_HOME": str(workspace / "config"),
        }
        for name, expected in CASES.items():
            result = subprocess.run(
                [sys.executable, str(ROOT / name)], cwd=workspace, env=environment,
                capture_output=True, text=True, timeout=30, check=False,
            )
            require(result.returncode == 0, f"{name}: process failed")
            require(result.stdout == expected and result.stderr == "", f"{name}: unexpected output")
            print(f"PASS {name}")
        command = [
            sys.executable, str(ROOT / "authoring_reference/run.py"),
            "--state-root", str(workspace / "authoring"), "--mode", "test", "--run-id", "lesson",
        ]
        built = subprocess.run(command, cwd=workspace, env=environment,
                               capture_output=True, text=True, timeout=180, check=False)
        require(built.returncode == 0, "authoring build failed")
        releases = list((workspace / "authoring").rglob("release.json"))
        require(len(releases) == 1, "expected one authoring receipt")
        receipt = json.loads(releases[0].read_text())
        require(receipt["status"] == "SUCCEEDED", "authoring receipt failed")
        require(receipt["publication_status"] == "NOT_PUBLISHED", "unexpected publication")
        require(receipt["receipts"]["independent_fixture_checks"] == "PASSED", "fixture failed")
        repeated = subprocess.run(command, cwd=workspace, env=environment,
                                  capture_output=True, text=True, timeout=30, check=False)
        require(repeated.returncode == 1, "existing destination was not refused")
        require('"error": "OUTPUT_EXISTS"' in repeated.stderr, "wrong refusal")
        require(json.loads(releases[0].read_text()) == receipt, "refusal changed receipt")
        print("PASS authoring conversion, execution and independent fixture checks")
        print("PASS existing authoring output refused and unchanged")
        print("OFFLINE: no live delivery, provider generation or publication")


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 19, "path": "sovereign-agent-resources/examples/zeocore-0100/src/zeoconnect_usage.py", "bytes": 1158, "sha256": "b0d57afb1aef8279ece2f2f067e3edafd39884af000b1d35496aafc564a487f6", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Resolve an explicit fake Drive service; no pairing, credential or network."""

from pathlib import Path
from tempfile import TemporaryDirectory

from zeo_core.integrations.hosted import (
    ExecutionProfile,
    FakeGoogleDriveService,
    Ready,
    ServiceRequirement,
    ServiceResolver,
)


def main() -> None:
    requirement = ServiceRequirement(
        service="google.drive",
        operations=("google.drive.file.download",),
    )
    resolver = ServiceResolver(
        profile=ExecutionProfile.FAKE,
        fake_services={
            "google.drive": FakeGoogleDriveService({"selected": b"sample\n"})
        },
    )
    resolved = resolver.resolve(requirement)
    assert isinstance(resolved, Ready)
    assert resolved.service.initialize().success
    with TemporaryDirectory(prefix="zeocore-profile-", dir=Path.cwd()) as temporary:
        path = Path(temporary) / "selected.txt"
        result = resolved.service.download_file("selected", str(path))
        assert result.success and path.read_bytes() == b"sample\n"
    print("FAKE: selected Drive bytes verified; no credential or network")


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 20, "path": "sovereign-agent-resources/examples/zeocore-0100/uv.lock", "bytes": 67129, "sha256": "fcd532b6111b2db1fd98760e1588a3047354685791e02ac59fefbed404b3166f", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
version = 1
revision = 3
requires-python = ">=3.14"

[[package]]
name = "annotated-types"
version = "0.8.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/5f/56/a8120250d128bed162cd73c76d45f6ef9991f3e068f62a8ee060afa3104a/annotated_types-0.8.0.tar.gz", hash = "sha256:13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7", size = 15893, upload-time = "2026-07-23T20:16:13.995Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/99/91/8acff4f5e50511b911bbccb72b8628a49c68ce14148cd9f6431094859a90/annotated_types-0.8.0-py3-none-any.whl", hash = "sha256:f072f4d804ea359e4eaf198b1af7a8b0943881a87f31bb764f8bf219bb9419e0", size = 13427, upload-time = "2026-07-23T20:16:12.938Z" },
]

[[package]]
name = "attrs"
version = "26.1.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz", hash = "sha256:d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32", size = 952055, upload-time = "2026-03-19T14:22:25.026Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/64/b4/17d4b0b2a2dc85a6df63d1157e028ed19f90d4cd97c36717afef2bc2f395/attrs-26.1.0-py3-none-any.whl", hash = "sha256:c647aa4a12dfbad9333ca4e71fe62ddc36f4e63b2d260a37a8b83d2f043ac309", size = 67548, upload-time = "2026-03-19T14:22:23.645Z" },
]

[[package]]
name = "beautifulsoup4"
version = "4.15.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "soupsieve" },
    { name = "typing-extensions" },
]
sdist = { url = "https://files.pythonhosted.org/packages/43/65/318323f98dbee45d42dff61d8f047181bc6f2268a9068cfad035a46be5af/beautifulsoup4-4.15.0.tar.gz", hash = "sha256:288e3ca7d54b06f2ac191970bc275c1939cb46d450b255bf6718b04aa37ab4f7", size = 632571, upload-time = "2026-06-07T16:44:20.453Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/88/c6/92fcd42f1ba33e1184263f25bfabf3d27c383410470f169e4b8163bf9c17/beautifulsoup4-4.15.0-py3-none-any.whl", hash = "sha256:d6f88de62e1d4e38ecb1077eb9724cd0eff29d2a08ca16a401e9b9e93f117cf9", size = 109924, upload-time = "2026-06-07T16:44:21.566Z" },
]

[[package]]
name = "colorama"
version = "0.4.6"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/d8/53/6f443c9a4a8358a93a6792e2acffb9d9d5cb0a5cfd8802644b7b1c9a02e4/colorama-0.4.6.tar.gz", hash = "sha256:08695f5cb7ed6e0531a20572697297273c47b8cae5a63ffc6d6ed5c201be6e44", size = 27697, upload-time = "2022-10-25T02:36:22.414Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/d1/d6/3965ed04c63042e047cb6a3e6ed1a63a35087b6a609aa3a15ed8ac56c221/colorama-0.4.6-py2.py3-none-any.whl", hash = "sha256:4f1d9991f5acc0ca119f9d443620b77f9d6b33703e51011c16baf57afb285fc6", size = 25335, upload-time = "2022-10-25T02:36:20.889Z" },
]

[[package]]
name = "dnspython"
version = "2.8.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/8c/8b/57666417c0f90f08bcafa776861060426765fdb422eb10212086fb811d26/dnspython-2.8.0.tar.gz", hash = "sha256:181d3c6996452cb1189c4046c61599b84a5a86e099562ffde77d26984ff26d0f", size = 368251, upload-time = "2025-09-07T18:58:00.022Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/ba/5a/18ad964b0086c6e62e2e7500f7edc89e3faa45033c71c1893d34eed2b2de/dnspython-2.8.0-py3-none-any.whl", hash = "sha256:01d9bbc4a2d76bf0db7c1f729812ded6d912bd318d3b1cf81d30c0f845dbf3af", size = 331094, upload-time = "2025-09-07T18:57:58.071Z" },
]

[[package]]
name = "email-validator"
version = "2.3.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "dnspython" },
    { name = "idna" },
]
sdist = { url = "https://files.pythonhosted.org/packages/f5/22/900cb125c76b7aaa450ce02fd727f452243f2e91a61af068b40adba60ea9/email_validator-2.3.0.tar.gz", hash = "sha256:9fc05c37f2f6cf439ff414f8fc46d917929974a82244c20eb10231ba60c54426", size = 51238, upload-time = "2025-08-26T13:09:06.831Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/de/15/545e2b6cf2e3be84bc1ed85613edd75b8aea69807a71c26f4ca6a9258e82/email_validator-2.3.0-py3-none-any.whl", hash = "sha256:80f13f623413e6b197ae73bb10bf4eb0908faf509ad8362c5edeb0be7fd450b4", size = 35604, upload-time = "2025-08-26T13:09:05.858Z" },
]

[[package]]
name = "fastjsonschema"
version = "2.22.2"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/33/a4/9473c7c3b87009d9c1d74034e4a0f6a35ff0d42dd0f9866d0c3ec4e9217b/fastjsonschema-2.22.2.tar.gz", hash = "sha256:72064e12356a7d6ef02165be2946b9abadbdf238536e07eb587e3dbaa33099cf", size = 385171, upload-time = "2026-08-15T19:47:08.853Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/49/82/2755c7c982086f00d4dab85bc120ec35045a9fc2191893a6ce79afe94443/fastjsonschema-2.22.2-py3-none-any.whl", hash = "sha256:0fb3915616adac85ccfdd737d26be1089845d2019819505b42d39888458f74d4", size = 27413, upload-time = "2026-08-15T19:47:04.406Z" },
]

[[package]]
name = "idna"
version = "3.19"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/5f/f7/abb373e5757eaec4b922b92f97ec8d6d7e057cf06778247604fbc4e7c3f3/idna-3.19.tar.gz", hash = "sha256:5e0811a4383b21dc5838069f801c4fb62113b7447663d2530d2bd6e77b49bf15", size = 215237, upload-time = "2026-08-18T05:14:24.27Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/57/b0/0e52c878c53f245edd3a11020f20979b3f490f245af532c7cae3027754b5/idna-3.19-py3-none-any.whl", hash = "sha256:815e7be7a7806d54abb586dc943addc79e8b2ee16915059658cbeff4b1b43bf4", size = 68550, upload-time = "2026-08-18T05:14:22.343Z" },
]

[[package]]
name = "jinja2"
version = "3.1.6"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "markupsafe" },
]
sdist = { url = "https://files.pythonhosted.org/packages/df/bf/f7da0350254c0ed7c72f3e33cef02e048281fec7ecec5f032d4aac52226b/jinja2-3.1.6.tar.gz", hash = "sha256:0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d", size = 245115, upload-time = "2025-03-05T20:05:02.478Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/62/a1/3d680cbfd5f4b8f15abc1d571870c5fc3e594bb582bc3b64ea099db13e56/jinja2-3.1.6-py3-none-any.whl", hash = "sha256:85ece4451f492d0c13c5dd7c13a64681a86afae63a5f347908daf103ce6d2f67", size = 134899, upload-time = "2025-03-05T20:05:00.369Z" },
]

[[package]]
name = "jsonschema"
version = "4.26.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "attrs" },
    { name = "jsonschema-specifications" },
    { name = "referencing" },
    { name = "rpds-py" },
]
sdist = { url = "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz", hash = "sha256:0c26707e2efad8aa1bfc5b7ce170f3fccc2e4918ff85989ba9ffa9facb2be326", size = 366583, upload-time = "2026-01-07T13:41:07.246Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/69/90/f63fb5873511e014207a475e2bb4e8b2e570d655b00ac19a9a0ca0a385ee/jsonschema-4.26.0-py3-none-any.whl", hash = "sha256:d489f15263b8d200f8387e64b4c3a75f06629559fb73deb8fdfb525f2dab50ce", size = 90630, upload-time = "2026-01-07T13:41:05.306Z" },
]

[[package]]
name = "jsonschema-specifications"
version = "2025.9.1"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "referencing" },
]
sdist = { url = "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz", hash = "sha256:b540987f239e745613c7a9176f3edb72b832a4ac465cf02712288397832b5e8d", size = 32855, upload-time = "2025-09-08T01:34:59.186Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/41/45/1a4ed80516f02155c51f51e8cedb3c1902296743db0bbc66608a0db2814f/jsonschema_specifications-2025.9.1-py3-none-any.whl", hash = "sha256:98802fee3a11ee76ecaca44429fda8a41bff98b00a0f2838151b113f210cc6fe", size = 18437, upload-time = "2025-09-08T01:34:57.871Z" },
]

[[package]]
name = "jupyter-core"
version = "5.9.1"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "platformdirs" },
    { name = "traitlets" },
]
sdist = { url = "https://files.pythonhosted.org/packages/02/49/9d1284d0dc65e2c757b74c6687b6d319b02f822ad039e5c512df9194d9dd/jupyter_core-5.9.1.tar.gz", hash = "sha256:4d09aaff303b9566c3ce657f580bd089ff5c91f5f89cf7d8846c3cdf465b5508", size = 89814, upload-time = "2025-10-16T19:19:18.444Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/e7/e7/80988e32bf6f73919a113473a604f5a8f09094de312b9d52b79c2df7612b/jupyter_core-5.9.1-py3-none-any.whl", hash = "sha256:ebf87fdc6073d142e114c72c9e29a9d7ca03fad818c5d300ce2adc1fb0743407", size = 29032, upload-time = "2025-10-16T19:19:16.783Z" },
]

[[package]]
name = "jupytext"
version = "1.19.5"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "markdown-it-py" },
    { name = "mdit-py-plugins" },
    { name = "nbformat" },
    { name = "packaging" },
    { name = "pyyaml" },
]
sdist = { url = "https://files.pythonhosted.org/packages/a1/ca/473f8ebb101553fb2ea6ab1d34324d6677844c968947ac050c759d539f2c/jupytext-1.19.5.tar.gz", hash = "sha256:605026446d605aa54fd7f7fc69df6ae51c7a46053d4cebf05afdc64d66de3df0", size = 4600916, upload-time = "2026-07-21T22:00:29.198Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/7c/c6/76ee9dacedcd8c67d8fa53dd975613733bdd28242a4c41518ff1c8aeaa64/jupytext-1.19.5-py3-none-any.whl", hash = "sha256:af22351202171116b986fe1f4f9233a13ca4a85d5eec57a87900ed48521dbae4", size = 229246, upload-time = "2026-07-21T22:00:27.218Z" },
]

[[package]]
name = "markdown-it-py"
version = "4.2.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "mdurl" },
]
sdist = { url = "https://files.pythonhosted.org/packages/06/ff/7841249c247aa650a76b9ee4bbaeae59370dc8bfd2f6c01f3630c35eb134/markdown_it_py-4.2.0.tar.gz", hash = "sha256:04a21681d6fbb623de53f6f364d352309d4094dd4194040a10fd51833e418d49", size = 82454, upload-time = "2026-05-07T12:08:28.36Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/b3/81/4da04ced5a082363ecfa159c010d200ecbd959ae410c10c0264a38cac0f5/markdown_it_py-4.2.0-py3-none-any.whl", hash = "sha256:9f7ebbcd14fe59494226453aed97c1070d83f8d24b6fc3a3bcf9a38092641c4a", size = 91687, upload-time = "2026-05-07T12:08:27.182Z" },
]

[[package]]
name = "markupsafe"
version = "3.0.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/7e/99/7690b6d4034fffd95959cbe0c02de8deb3098cc577c67bb6a24fe5d7caa7/markupsafe-3.0.3.tar.gz", hash = "sha256:722695808f4b6457b320fdc131280796bdceb04ab50fe1795cd540799ebe1698", size = 80313, upload-time = "2025-09-27T18:37:40.426Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/33/8a/8e42d4838cd89b7dde187011e97fe6c3af66d8c044997d2183fbd6d31352/markupsafe-3.0.3-cp314-cp314-macosx_10_13_x86_64.whl", hash = "sha256:eaa9599de571d72e2daf60164784109f19978b327a3910d3e9de8c97b5b70cfe", size = 11619, upload-time = "2025-09-27T18:37:06.342Z" },
    { url = "https://files.pythonhosted.org/packages/b5/64/7660f8a4a8e53c924d0fa05dc3a55c9cee10bbd82b11c5afb27d44b096ce/markupsafe-3.0.3-cp314-cp314-macosx_11_0_arm64.whl", hash = "sha256:c47a551199eb8eb2121d4f0f15ae0f923d31350ab9280078d1e5f12b249e0026", size = 12029, upload-time = "2025-09-27T18:37:07.213Z" },
    { url = "https://files.pythonhosted.org/packages/da/ef/e648bfd021127bef5fa12e1720ffed0c6cbb8310c8d9bea7266337ff06de/markupsafe-3.0.3-cp314-cp314-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:f34c41761022dd093b4b6896d4810782ffbabe30f2d443ff5f083e0cbbb8c737", size = 24408, upload-time = "2025-09-27T18:37:09.572Z" },
    { url = "https://files.pythonhosted.org/packages/41/3c/a36c2450754618e62008bf7435ccb0f88053e07592e6028a34776213d877/markupsafe-3.0.3-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:457a69a9577064c05a97c41f4e65148652db078a3a509039e64d3467b9e7ef97", size = 23005, upload-time = "2025-09-27T18:37:10.58Z" },
    { url = "https://files.pythonhosted.org/packages/bc/20/b7fdf89a8456b099837cd1dc21974632a02a999ec9bf7ca3e490aacd98e7/markupsafe-3.0.3-cp314-cp314-manylinux_2_31_riscv64.manylinux_2_39_riscv64.whl", hash = "sha256:e8afc3f2ccfa24215f8cb28dcf43f0113ac3c37c2f0f0806d8c70e4228c5cf4d", size = 22048, upload-time = "2025-09-27T18:37:11.547Z" },
    { url = "https://files.pythonhosted.org/packages/9a/a7/591f592afdc734f47db08a75793a55d7fbcc6902a723ae4cfbab61010cc5/markupsafe-3.0.3-cp314-cp314-musllinux_1_2_aarch64.whl", hash = "sha256:ec15a59cf5af7be74194f7ab02d0f59a62bdcf1a537677ce67a2537c9b87fcda", size = 23821, upload-time = "2025-09-27T18:37:12.48Z" },
    { url = "https://files.pythonhosted.org/packages/7d/33/45b24e4f44195b26521bc6f1a82197118f74df348556594bd2262bda1038/markupsafe-3.0.3-cp314-cp314-musllinux_1_2_riscv64.whl", hash = "sha256:0eb9ff8191e8498cca014656ae6b8d61f39da5f95b488805da4bb029cccbfbaf", size = 21606, upload-time = "2025-09-27T18:37:13.485Z" },
    { url = "https://files.pythonhosted.org/packages/ff/0e/53dfaca23a69fbfbbf17a4b64072090e70717344c52eaaaa9c5ddff1e5f0/markupsafe-3.0.3-cp314-cp314-musllinux_1_2_x86_64.whl", hash = "sha256:2713baf880df847f2bece4230d4d094280f4e67b1e813eec43b4c0e144a34ffe", size = 23043, upload-time = "2025-09-27T18:37:14.408Z" },
    { url = "https://files.pythonhosted.org/packages/46/11/f333a06fc16236d5238bfe74daccbca41459dcd8d1fa952e8fbd5dccfb70/markupsafe-3.0.3-cp314-cp314-win32.whl", hash = "sha256:729586769a26dbceff69f7a7dbbf59ab6572b99d94576a5592625d5b411576b9", size = 14747, upload-time = "2025-09-27T18:37:15.36Z" },
    { url = "https://files.pythonhosted.org/packages/28/52/182836104b33b444e400b14f797212f720cbc9ed6ba34c800639d154e821/markupsafe-3.0.3-cp314-cp314-win_amd64.whl", hash = "sha256:bdc919ead48f234740ad807933cdf545180bfbe9342c2bb451556db2ed958581", size = 15341, upload-time = "2025-09-27T18:37:16.496Z" },
    { url = "https://files.pythonhosted.org/packages/6f/18/acf23e91bd94fd7b3031558b1f013adfa21a8e407a3fdb32745538730382/markupsafe-3.0.3-cp314-cp314-win_arm64.whl", hash = "sha256:5a7d5dc5140555cf21a6fefbdbf8723f06fcd2f63ef108f2854de715e4422cb4", size = 14073, upload-time = "2025-09-27T18:37:17.476Z" },
    { url = "https://files.pythonhosted.org/packages/3c/f0/57689aa4076e1b43b15fdfa646b04653969d50cf30c32a102762be2485da/markupsafe-3.0.3-cp314-cp314t-macosx_10_13_x86_64.whl", hash = "sha256:1353ef0c1b138e1907ae78e2f6c63ff67501122006b0f9abad68fda5f4ffc6ab", size = 11661, upload-time = "2025-09-27T18:37:18.453Z" },
    { url = "https://files.pythonhosted.org/packages/89/c3/2e67a7ca217c6912985ec766c6393b636fb0c2344443ff9d91404dc4c79f/markupsafe-3.0.3-cp314-cp314t-macosx_11_0_arm64.whl", hash = "sha256:1085e7fbddd3be5f89cc898938f42c0b3c711fdcb37d75221de2666af647c175", size = 12069, upload-time = "2025-09-27T18:37:19.332Z" },
    { url = "https://files.pythonhosted.org/packages/f0/00/be561dce4e6ca66b15276e184ce4b8aec61fe83662cce2f7d72bd3249d28/markupsafe-3.0.3-cp314-cp314t-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:1b52b4fb9df4eb9ae465f8d0c228a00624de2334f216f178a995ccdcf82c4634", size = 25670, upload-time = "2025-09-27T18:37:20.245Z" },
    { url = "https://files.pythonhosted.org/packages/50/09/c419f6f5a92e5fadde27efd190eca90f05e1261b10dbd8cbcb39cd8ea1dc/markupsafe-3.0.3-cp314-cp314t-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:fed51ac40f757d41b7c48425901843666a6677e3e8eb0abcff09e4ba6e664f50", size = 23598, upload-time = "2025-09-27T18:37:21.177Z" },
    { url = "https://files.pythonhosted.org/packages/22/44/a0681611106e0b2921b3033fc19bc53323e0b50bc70cffdd19f7d679bb66/markupsafe-3.0.3-cp314-cp314t-manylinux_2_31_riscv64.manylinux_2_39_riscv64.whl", hash = "sha256:f190daf01f13c72eac4efd5c430a8de82489d9cff23c364c3ea822545032993e", size = 23261, upload-time = "2025-09-27T18:37:22.167Z" },
    { url = "https://files.pythonhosted.org/packages/5f/57/1b0b3f100259dc9fffe780cfb60d4be71375510e435efec3d116b6436d43/markupsafe-3.0.3-cp314-cp314t-musllinux_1_2_aarch64.whl", hash = "sha256:e56b7d45a839a697b5eb268c82a71bd8c7f6c94d6fd50c3d577fa39a9f1409f5", size = 24835, upload-time = "2025-09-27T18:37:23.296Z" },
    { url = "https://files.pythonhosted.org/packages/26/6a/4bf6d0c97c4920f1597cc14dd720705eca0bf7c787aebc6bb4d1bead5388/markupsafe-3.0.3-cp314-cp314t-musllinux_1_2_riscv64.whl", hash = "sha256:f3e98bb3798ead92273dc0e5fd0f31ade220f59a266ffd8a4f6065e0a3ce0523", size = 22733, upload-time = "2025-09-27T18:37:24.237Z" },
    { url = "https://files.pythonhosted.org/packages/14/c7/ca723101509b518797fedc2fdf79ba57f886b4aca8a7d31857ba3ee8281f/markupsafe-3.0.3-cp314-cp314t-musllinux_1_2_x86_64.whl", hash = "sha256:5678211cb9333a6468fb8d8be0305520aa073f50d17f089b5b4b477ea6e67fdc", size = 23672, upload-time = "2025-09-27T18:37:25.271Z" },
    { url = "https://files.pythonhosted.org/packages/fb/df/5bd7a48c256faecd1d36edc13133e51397e41b73bb77e1a69deab746ebac/markupsafe-3.0.3-cp314-cp314t-win32.whl", hash = "sha256:915c04ba3851909ce68ccc2b8e2cd691618c4dc4c4232fb7982bca3f41fd8c3d", size = 14819, upload-time = "2025-09-27T18:37:26.285Z" },
    { url = "https://files.pythonhosted.org/packages/1a/8a/0402ba61a2f16038b48b39bccca271134be00c5c9f0f623208399333c448/markupsafe-3.0.3-cp314-cp314t-win_amd64.whl", hash = "sha256:4faffd047e07c38848ce017e8725090413cd80cbc23d86e55c587bf979e579c9", size = 15426, upload-time = "2025-09-27T18:37:27.316Z" },
    { url = "https://files.pythonhosted.org/packages/70/bc/6f1c2f612465f5fa89b95bead1f44dcb607670fd42891d8fdcd5d039f4f4/markupsafe-3.0.3-cp314-cp314t-win_arm64.whl", hash = "sha256:32001d6a8fc98c8cb5c947787c5d08b0a50663d139f1305bac5885d98d9b40fa", size = 14146, upload-time = "2025-09-27T18:37:28.327Z" },
]

[[package]]
name = "mdit-py-plugins"
version = "0.6.1"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "markdown-it-py" },
]
sdist = { url = "https://files.pythonhosted.org/packages/59/fc/f8d0863f8862f25602c0404d75568e89fb6b4109804645e5cdfb1be5cf56/mdit_py_plugins-0.6.1.tar.gz", hash = "sha256:a2bca0f039f39dbd35fb74ae1b5f998608c437463371f0ff7f49a19a17a114d0", size = 56114, upload-time = "2026-05-13T09:03:38.91Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/a5/69/6da5581c6a7fede7dc261bf4e67d6adca4196f176b43288b55b3db395b6e/mdit_py_plugins-0.6.1-py3-none-any.whl", hash = "sha256:214c82fb2ac524472ab6a5bcab1de80f73b50443e187f401bfd77efbc7c6481d", size = 66663, upload-time = "2026-05-13T09:03:37.76Z" },
]

[[package]]
name = "mdurl"
version = "0.1.2"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz", hash = "sha256:bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba", size = 8729, upload-time = "2022-08-14T12:40:10.846Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl", hash = "sha256:84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8", size = 9979, upload-time = "2022-08-14T12:40:09.779Z" },
]

[[package]]
name = "nbformat"
version = "5.11.1"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "fastjsonschema" },
    { name = "jsonschema" },
    { name = "jupyter-core" },
    { name = "traitlets" },
]
sdist = { url = "https://files.pythonhosted.org/packages/31/72/b3446efab8756e7df4b8ec587f8e611cb5a7249e4323db480802f1d3be04/nbformat-5.11.1.tar.gz", hash = "sha256:32d4521c68c6e7d5b29c76defaeed9f42ea733142b9b19f88277ce10390b9c4d", size = 147775, upload-time = "2026-08-17T08:10:51.942Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/1a/69/ee613f74085ca7103f79cd08d579c4f3177d1d26e5d3d9528d2d6536a707/nbformat-5.11.1-py3-none-any.whl", hash = "sha256:cc6698fa75f4fab8755ead786317815f13a6fee3b53311c0abb1a8b51d52f7ec", size = 79849, upload-time = "2026-08-17T08:10:50.18Z" },
]

[[package]]
name = "packaging"
version = "26.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/7d/fa/3944b40b07da9ce895c0e6303a5ab7d53da063554f534556b134a54d6093/packaging-26.3.tar.gz", hash = "sha256:94edc256424af38762eb31306eed28beb9f0efc50a8837492c9d6fd6004aed79", size = 313412, upload-time = "2026-08-04T18:15:28.737Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/63/34/ba1c580383c9eada3711951fef0795c80b829a078d72188184bcab9dd527/packaging-26.3-py3-none-any.whl", hash = "sha256:d7193f7c8e4e93f444fde0262bf90af30e16fa0ad0ad44cb553c87339b23cd1c", size = 129956, upload-time = "2026-08-04T18:15:27.159Z" },
]

[[package]]
name = "platformdirs"
version = "4.11.8"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/53/18/f3bb8ef0d3b930692343da8aa4d3cbcd6749477c053959395ac81965a6e9/platformdirs-4.11.8.tar.gz", hash = "sha256:f23abafea7dd4276d1f29104b83598d7dcc567cafd07c9c951e66665645437fc", size = 37182, upload-time = "2026-09-08T22:20:42.866Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/f4/e1/5b7b8bbb55084d1425bcb9bc823ff519e1b2be05f6ebb0089e2eacc38413/platformdirs-4.11.8-py3-none-any.whl", hash = "sha256:52f2f181bbfde907966932cc8312d967d02976422d66d537ea16092b8e291081", size = 24027, upload-time = "2026-09-08T22:20:41.537Z" },
]

[[package]]
name = "pydantic"
version = "2.13.5"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "annotated-types" },
    { name = "pydantic-core" },
    { name = "typing-extensions" },
    { name = "typing-inspection" },
]
sdist = { url = "https://files.pythonhosted.org/packages/53/ef/fc4f868f4e2cee79f863883abffceff107875f569b848507319842d2a681/pydantic-2.13.5.tar.gz", hash = "sha256:51a9c5f7b2f8e636f04c6cada605d9b6a3bf1348fdf945a3d8869b19bba0ee08", size = 845750, upload-time = "2026-08-28T14:04:00.916Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/eb/47/c95ffc2009878c7aac0c5e08528022dcb885933252a88b5f170058014464/pydantic-2.13.5-py3-none-any.whl", hash = "sha256:346a034f080da3755d8e9cb5e00e8b07de1d39e4f6e2c87d8ab7cafa0b269a73", size = 472589, upload-time = "2026-08-28T14:03:59.136Z" },
]

[package.optional-dependencies]
email = [
    { name = "email-validator" },
]

[[package]]
name = "pydantic-core"
version = "2.46.5"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "typing-extensions" },
]
sdist = { url = "https://files.pythonhosted.org/packages/af/f9/8a06bea35ef8daf588f707784c973a7046e0034c8d8cfb08828eeffb8b75/pydantic_core-2.46.5.tar.gz", hash = "sha256:10416c15b8839ecc4ef4d0885da76da6fd0f67333a0eb8aff6d93c4b8f2910fc", size = 472262, upload-time = "2026-08-28T10:01:31.677Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/8e/8a/14596f2a8367da50cf7cbac48169ee5d9c8e11d486a3b527082384630c72/pydantic_core-2.46.5-cp314-cp314-macosx_10_12_x86_64.whl", hash = "sha256:c1c43ad4339643d70ebb8124e1305a7dab423001eff58bb41a0f731adbc98355", size = 2074081, upload-time = "2026-08-28T09:59:16.141Z" },
    { url = "https://files.pythonhosted.org/packages/ae/d5/d8a4eb6d6c7f66b91dd37c576d76e9e60fba900caf5372c17bcf949febc2/pydantic_core-2.46.5-cp314-cp314-macosx_11_0_arm64.whl", hash = "sha256:1a353f84de772f423b5ffb11d7ae352fbbef0f446f3c0b0af0f8236d7233606e", size = 1920497, upload-time = "2026-08-28T09:59:18.065Z" },
    { url = "https://files.pythonhosted.org/packages/8e/26/092079428f86e927e030b2c0ced87df69dbb1c875cdeaa67bf42ea2be746/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:5086029a57366b8cf81b130a43908738095c270c21a8d7f0e8bdfdb89718e2f3", size = 1952130, upload-time = "2026-08-28T09:59:20.476Z" },
    { url = "https://files.pythonhosted.org/packages/08/c3/8ec0e290a9ebaebd64047bf5fda94be835c6b1551b02437e4b76778fbcd7/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:46c25dda9d092a06c08db76ffe0a197107904d0dfac653f7d5306bbcd6d6119c", size = 2026371, upload-time = "2026-08-28T09:59:22.227Z" },
    { url = "https://files.pythonhosted.org/packages/01/72/4fd20ad520fb8da0157f95b27a7eb05a72790ef08138e7701ac972c342ea/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:37ea7b83c935e5b0d68c9449b82651accf78a10828b2c02b2f2d9e9496446c21", size = 2202822, upload-time = "2026-08-28T09:59:24.277Z" },
    { url = "https://files.pythonhosted.org/packages/31/b0/d16e0771206b29314f0d52198b720be21e8a99ab2bf11e3bc0d7c9cebdff/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:e64e88d5585bea9ce95861079de72006c7fa6d3df4e3a3b65ba31eb979c15c9f", size = 2262756, upload-time = "2026-08-28T09:59:26.608Z" },
    { url = "https://files.pythonhosted.org/packages/2c/9b/59634b7ac631c63b2a37760eb6943af3e29573d6b59a4abc5e7f019d4cee/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:54d510bac3ee52247af28ed4bb18a1e799f040ac60fd2bf5ccd4c92f1fbe786f", size = 2068352, upload-time = "2026-08-28T09:59:29.044Z" },
    { url = "https://files.pythonhosted.org/packages/08/7c/570abb1ad2155348dc754ea91be22e5aaa18eb6d69a6068f7c6f2679a6ed/pydantic_core-2.46.5-cp314-cp314-manylinux_2_31_riscv64.whl", hash = "sha256:a2a5e1d0ff29adddc9f6d6821a66302e4493f8ca898b715b6b1182c2c201ea0a", size = 2104777, upload-time = "2026-08-28T09:59:30.95Z" },
    { url = "https://files.pythonhosted.org/packages/8e/25/5bf74adc65a1ac5b7be3f6cb0bcb5433615c1598a801c19d830d84c98ded/pydantic_core-2.46.5-cp314-cp314-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:03b9666e41e35d8909852ba191a0607520f81b74eaf12ccf8737005dbb313821", size = 2156312, upload-time = "2026-08-28T09:59:32.604Z" },
    { url = "https://files.pythonhosted.org/packages/90/6a/2ef38830675e050121040618135564ed56b860b45433b02d9b4ebece46f3/pydantic_core-2.46.5-cp314-cp314-musllinux_1_1_aarch64.whl", hash = "sha256:a91c17edf6eea2402cb5457b4c89e99bc5ed1004aa34c4adf1d4258c1a5c22c2", size = 2150067, upload-time = "2026-08-28T09:59:34.453Z" },
    { url = "https://files.pythonhosted.org/packages/90/ef/a7dbb03a14a64c2a4621f989c615ed9a892535a6cad938fc27079f919d80/pydantic_core-2.46.5-cp314-cp314-musllinux_1_1_armv7l.whl", hash = "sha256:b49924c73a235e969511bf2aabdff3beebf9820931f646c80274d5d780010c47", size = 2304516, upload-time = "2026-08-28T09:59:36.194Z" },
    { url = "https://files.pythonhosted.org/packages/68/f8/6bb4c4b80e8a6fde1904c64a51c62a1d04fcdfa3ea521a66b2ddefa1d885/pydantic_core-2.46.5-cp314-cp314-musllinux_1_1_x86_64.whl", hash = "sha256:2cbd9a5eff05e51c447c34dfa4632145b26b09120cf04bd0c871e44c1a5e1c9a", size = 2335223, upload-time = "2026-08-28T09:59:37.931Z" },
    { url = "https://files.pythonhosted.org/packages/2a/80/f46b8c681195190b2c1f1c7c0a81abce60663e987613e09ef64d433dd96b/pydantic_core-2.46.5-cp314-cp314-win32.whl", hash = "sha256:2d5d76654becf5efd62c9e51c3756c67b49498b0c9a40884934c40807adbd074", size = 1934827, upload-time = "2026-08-28T09:59:39.836Z" },
    { url = "https://files.pythonhosted.org/packages/f7/3c/60674207246bc0a4009d2391b7c7251c7159f279c8d2ab8aae8ef46f3dee/pydantic_core-2.46.5-cp314-cp314-win_amd64.whl", hash = "sha256:fa10ef4112775900e7a0661068635eb67b2ab824fbde764de6e0e21982a93db0", size = 2042648, upload-time = "2026-08-28T09:59:41.792Z" },
    { url = "https://files.pythonhosted.org/packages/69/0c/117c562c7c1babdf44576b72a5e496906506c93690387ecfbca7c729ae2e/pydantic_core-2.46.5-cp314-cp314-win_arm64.whl", hash = "sha256:045ab3b6d308439e32b81cc173bba5b9018bc6ed896afd0c65b3b009b1699af5", size = 1989652, upload-time = "2026-08-28T09:59:43.702Z" },
    { url = "https://files.pythonhosted.org/packages/e8/66/9336ae58f9eb68c41d121894e52c4c89eccb07eb8f602a04ee9c3f37736a/pydantic_core-2.46.5-cp314-cp314t-macosx_10_12_x86_64.whl", hash = "sha256:8816f3d218beb4b787de5c9759c259b8fa61f9dec42dc7811f320a33771778b7", size = 2065829, upload-time = "2026-08-28T09:59:45.364Z" },
    { url = "https://files.pythonhosted.org/packages/c5/02/bc19b47a96c2d3109760711acf22369e56bd7e405ca52f7ade164d2ead57/pydantic_core-2.46.5-cp314-cp314t-macosx_11_0_arm64.whl", hash = "sha256:bce57638e08ac148e5778cce7feb968307a727d66f8e2274a543d0cf0c9ad6a3", size = 1905716, upload-time = "2026-08-28T09:59:47.18Z" },
    { url = "https://files.pythonhosted.org/packages/52/a4/70b47c0509923dd98ccfed04fb3e32ea3849c82a0ff2205bb41009b43c00/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:976e1128455aa595ea04c79ccfedff1aaeab96ee013fcc916bed120c4f0ad94f", size = 1934216, upload-time = "2026-08-28T09:59:49.241Z" },
    { url = "https://files.pythonhosted.org/packages/52/ab/aa03b65f7bb198585edf806b906c3223ecf1795543e39e23aec4cce27ad2/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:e7b891faeedeafba41b2983e5001a81b6a915b69544c7e7570d1989ce1c36ac7", size = 2010635, upload-time = "2026-08-28T09:59:51.692Z" },
    { url = "https://files.pythonhosted.org/packages/3c/8b/0da06343f30b84ec549aafd309c6456223d5dc8bd36af504c573faad561d/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:5f194189415698233dd1114a093a9b56e61e2c57e11b469be3b0506f46f0771c", size = 2209369, upload-time = "2026-08-28T09:59:53.582Z" },
    { url = "https://files.pythonhosted.org/packages/d6/5b/844c4defaa34a3df66eb9257087d121d70c201298b96abdf9f492fc2f1bf/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:82a36973cf8a2ef5406f4fe2edbf8ed0c99629535d959e0b100c76a32535a111", size = 2253238, upload-time = "2026-08-28T09:59:55.484Z" },
    { url = "https://files.pythonhosted.org/packages/f4/64/a4e536cb16d7f61a7fd3120b46c577fc7fa7325992f69c4f52bc786d77d8/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:cdbb78909f52b981d3b2d56b97328d71eb0b974c36bd77c920123a7ebb192829", size = 2065740, upload-time = "2026-08-28T09:59:58.038Z" },
    { url = "https://files.pythonhosted.org/packages/5f/75/aaa38c6bc2d085f6605b34eabdc6a8a4e0b2e61fc9c8e6e52b28e97b3125/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_31_riscv64.whl", hash = "sha256:52e24eacdb536cade636aa90fb851835222becff8484b7001fdc78cb0290f2aa", size = 2087425, upload-time = "2026-08-28T09:59:59.898Z" },
    { url = "https://files.pythonhosted.org/packages/55/ae/fcab4cfc39aba3689e1d20c8b5250ad280957022c09af2ed9cd585602a5e/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:37ae34309d7bd8c0d61ab839668058f2a7962ea1fc51d105d2db228fe0618034", size = 2139306, upload-time = "2026-08-28T10:00:03.057Z" },
    { url = "https://files.pythonhosted.org/packages/2d/f4/f1d03a4bc9d9acbc62f4d742b8a319af52f71885079868b2ff8e48a651ee/pydantic_core-2.46.5-cp314-cp314t-musllinux_1_1_aarch64.whl", hash = "sha256:0cdbada856a1c69a7624a64d3d9aefe79300bd6ef827b43a4f265010b9b55184", size = 2144589, upload-time = "2026-08-28T10:00:05.645Z" },
    { url = "https://files.pythonhosted.org/packages/83/f3/7a53bb1356de514a4cd295f25b6ac39237895620c0462d2592b76c16e114/pydantic_core-2.46.5-cp314-cp314t-musllinux_1_1_armv7l.whl", hash = "sha256:545f26c504b27c3758439a5e6d9349931f0a04f855668d5fe323c89e82300a38", size = 2288882, upload-time = "2026-08-28T10:00:07.931Z" },
    { url = "https://files.pythonhosted.org/packages/cd/94/5a81583660c175c59d49ffb09f4b3a44debeaf86a19fca664ae1cdd9ee32/pydantic_core-2.46.5-cp314-cp314t-musllinux_1_1_x86_64.whl", hash = "sha256:ff218293c9c806138dca139765e3b067621be52bcd93cdc14c7711be7ddc90a9", size = 2335210, upload-time = "2026-08-28T10:00:10.177Z" },
    { url = "https://files.pythonhosted.org/packages/5a/9f/5d685c2693b972d1a59c998586e8823712b66603aeff47ee60a4bdaafd37/pydantic_core-2.46.5-cp314-cp314t-win32.whl", hash = "sha256:97cf3eb53a8cccacf9d46686a0926186c9bfb5574f2ed66d3639d5fe117cd3a9", size = 1921180, upload-time = "2026-08-28T10:00:12.35Z" },
    { url = "https://files.pythonhosted.org/packages/70/12/5c94ee16d65a37a15f9e869f5e6256df111154491173801a4c5e800ab548/pydantic_core-2.46.5-cp314-cp314t-win_amd64.whl", hash = "sha256:d2f9fc07a8042a8f95925b35c4f04f469707c981fc33245b6ca187cf5d2dd290", size = 2020515, upload-time = "2026-08-28T10:00:14.774Z" },
    { url = "https://files.pythonhosted.org/packages/63/19/67830dda664e6bdf9285ee2e40f355d0d7d6b92aa0c42e8d217bb8d33d36/pydantic_core-2.46.5-cp314-cp314t-win_arm64.whl", hash = "sha256:acf8a67ba51f4ca9ddbd0e6b3000a65ac51ab734661778b3e7ba64d99a710f2f", size = 1989276, upload-time = "2026-08-28T10:00:16.984Z" },
]

[[package]]
name = "pygments"
version = "2.21.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz", hash = "sha256:610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c", size = 5005329, upload-time = "2026-08-17T08:02:48.824Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/71/46/17f022dd3e953bf20a04a028a21ec746d942f8d2af30fa0f124fa0e6a684/pygments-2.21.0-py3-none-any.whl", hash = "sha256:2363c69b61c4a97c838da3b130dcd6468f4848992b21a82f2a63ec34377137d9", size = 1250147, upload-time = "2026-08-17T08:02:44.912Z" },
]

[[package]]
name = "pypandoc"
version = "1.17"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/ea/d6/410615fc433e5d1eacc00db2044ae2a9c82302df0d35366fe2bd15de024d/pypandoc-1.17.tar.gz", hash = "sha256:51179abfd6e582a25ed03477541b48836b5bba5a4c3b282a547630793934d799", size = 69071, upload-time = "2026-03-14T22:39:07.21Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/0c/86/e2ffa604eacfbec3f430b1d850e7e04c4101eca1a5828f9ae54bf51dfba4/pypandoc-1.17-py3-none-any.whl", hash = "sha256:01fdbffa61edb9f8e82e8faad6954efcb7b6f8f0634aead4d89e322a00225a67", size = 23554, upload-time = "2026-03-14T22:38:46.007Z" },
]

[[package]]
name = "python-dotenv"
version = "1.2.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/6a/53/ed9d74092561d4b01a2ef1349d52cdbc135e526c245f366b089cfca6de49/python_dotenv-1.2.3.tar.gz", hash = "sha256:a20a594dabeaa385725aa239d5244871c143ecb356add8a20fcf23773a6c3a35", size = 58945, upload-time = "2026-08-16T16:54:54.067Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/0d/17/c5c6b53ddc18f297992099b3d9ec16c855c0ccc83263a21fe4d1c625ec6c/python_dotenv-1.2.3-py3-none-any.whl", hash = "sha256:904552145e8bfed22162c09dab1c2b9b54fefa7b23ba780f4f26ca0316b0f0d9", size = 22780, upload-time = "2026-08-16T16:54:52.473Z" },
]

[[package]]
name = "pyyaml"
version = "6.0.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz", hash = "sha256:d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f", size = 130960, upload-time = "2025-09-25T21:33:16.546Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/9d/8c/f4bd7f6465179953d3ac9bc44ac1a8a3e6122cf8ada906b4f96c60172d43/pyyaml-6.0.3-cp314-cp314-macosx_10_13_x86_64.whl", hash = "sha256:8d1fab6bb153a416f9aeb4b8763bc0f22a5586065f86f7664fc23339fc1c1fac", size = 181814, upload-time = "2025-09-25T21:32:35.712Z" },
    { url = "https://files.pythonhosted.org/packages/bd/9c/4d95bb87eb2063d20db7b60faa3840c1b18025517ae857371c4dd55a6b3a/pyyaml-6.0.3-cp314-cp314-macosx_11_0_arm64.whl", hash = "sha256:34d5fcd24b8445fadc33f9cf348c1047101756fd760b4dacb5c3e99755703310", size = 173809, upload-time = "2025-09-25T21:32:36.789Z" },
    { url = "https://files.pythonhosted.org/packages/92/b5/47e807c2623074914e29dabd16cbbdd4bf5e9b2db9f8090fa64411fc5382/pyyaml-6.0.3-cp314-cp314-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:501a031947e3a9025ed4405a168e6ef5ae3126c59f90ce0cd6f2bfc477be31b7", size = 766454, upload-time = "2025-09-25T21:32:37.966Z" },
    { url = "https://files.pythonhosted.org/packages/02/9e/e5e9b168be58564121efb3de6859c452fccde0ab093d8438905899a3a483/pyyaml-6.0.3-cp314-cp314-manylinux2014_s390x.manylinux_2_17_s390x.manylinux_2_28_s390x.whl", hash = "sha256:b3bc83488de33889877a0f2543ade9f70c67d66d9ebb4ac959502e12de895788", size = 836355, upload-time = "2025-09-25T21:32:39.178Z" },
    { url = "https://files.pythonhosted.org/packages/88/f9/16491d7ed2a919954993e48aa941b200f38040928474c9e85ea9e64222c3/pyyaml-6.0.3-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:c458b6d084f9b935061bc36216e8a69a7e293a2f1e68bf956dcd9e6cbcd143f5", size = 794175, upload-time = "2025-09-25T21:32:40.865Z" },
    { url = "https://files.pythonhosted.org/packages/dd/3f/5989debef34dc6397317802b527dbbafb2b4760878a53d4166579111411e/pyyaml-6.0.3-cp314-cp314-musllinux_1_2_aarch64.whl", hash = "sha256:7c6610def4f163542a622a73fb39f534f8c101d690126992300bf3207eab9764", size = 755228, upload-time = "2025-09-25T21:32:42.084Z" },
    { url = "https://files.pythonhosted.org/packages/d7/ce/af88a49043cd2e265be63d083fc75b27b6ed062f5f9fd6cdc223ad62f03e/pyyaml-6.0.3-cp314-cp314-musllinux_1_2_x86_64.whl", hash = "sha256:5190d403f121660ce8d1d2c1bb2ef1bd05b5f68533fc5c2ea899bd15f4399b35", size = 789194, upload-time = "2025-09-25T21:32:43.362Z" },
    { url = "https://files.pythonhosted.org/packages/23/20/bb6982b26a40bb43951265ba29d4c246ef0ff59c9fdcdf0ed04e0687de4d/pyyaml-6.0.3-cp314-cp314-win_amd64.whl", hash = "sha256:4a2e8cebe2ff6ab7d1050ecd59c25d4c8bd7e6f400f5f82b96557ac0abafd0ac", size = 156429, upload-time = "2025-09-25T21:32:57.844Z" },
    { url = "https://files.pythonhosted.org/packages/f4/f4/a4541072bb9422c8a883ab55255f918fa378ecf083f5b85e87fc2b4eda1b/pyyaml-6.0.3-cp314-cp314-win_arm64.whl", hash = "sha256:93dda82c9c22deb0a405ea4dc5f2d0cda384168e466364dec6255b293923b2f3", size = 143912, upload-time = "2025-09-25T21:32:59.247Z" },
    { url = "https://files.pythonhosted.org/packages/7c/f9/07dd09ae774e4616edf6cda684ee78f97777bdd15847253637a6f052a62f/pyyaml-6.0.3-cp314-cp314t-macosx_10_13_x86_64.whl", hash = "sha256:02893d100e99e03eda1c8fd5c441d8c60103fd175728e23e431db1b589cf5ab3", size = 189108, upload-time = "2025-09-25T21:32:44.377Z" },
    { url = "https://files.pythonhosted.org/packages/4e/78/8d08c9fb7ce09ad8c38ad533c1191cf27f7ae1effe5bb9400a46d9437fcf/pyyaml-6.0.3-cp314-cp314t-macosx_11_0_arm64.whl", hash = "sha256:c1ff362665ae507275af2853520967820d9124984e0f7466736aea23d8611fba", size = 183641, upload-time = "2025-09-25T21:32:45.407Z" },
    { url = "https://files.pythonhosted.org/packages/7b/5b/3babb19104a46945cf816d047db2788bcaf8c94527a805610b0289a01c6b/pyyaml-6.0.3-cp314-cp314t-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:6adc77889b628398debc7b65c073bcb99c4a0237b248cacaf3fe8a557563ef6c", size = 831901, upload-time = "2025-09-25T21:32:48.83Z" },
    { url = "https://files.pythonhosted.org/packages/8b/cc/dff0684d8dc44da4d22a13f35f073d558c268780ce3c6ba1b87055bb0b87/pyyaml-6.0.3-cp314-cp314t-manylinux2014_s390x.manylinux_2_17_s390x.manylinux_2_28_s390x.whl", hash = "sha256:a80cb027f6b349846a3bf6d73b5e95e782175e52f22108cfa17876aaeff93702", size = 861132, upload-time = "2025-09-25T21:32:50.149Z" },
    { url = "https://files.pythonhosted.org/packages/b1/5e/f77dc6b9036943e285ba76b49e118d9ea929885becb0a29ba8a7c75e29fe/pyyaml-6.0.3-cp314-cp314t-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:00c4bdeba853cc34e7dd471f16b4114f4162dc03e6b7afcc2128711f0eca823c", size = 839261, upload-time = "2025-09-25T21:32:51.808Z" },
    { url = "https://files.pythonhosted.org/packages/ce/88/a9db1376aa2a228197c58b37302f284b5617f56a5d959fd1763fb1675ce6/pyyaml-6.0.3-cp314-cp314t-musllinux_1_2_aarch64.whl", hash = "sha256:66e1674c3ef6f541c35191caae2d429b967b99e02040f5ba928632d9a7f0f065", size = 805272, upload-time = "2025-09-25T21:32:52.941Z" },
    { url = "https://files.pythonhosted.org/packages/da/92/1446574745d74df0c92e6aa4a7b0b3130706a4142b2d1a5869f2eaa423c6/pyyaml-6.0.3-cp314-cp314t-musllinux_1_2_x86_64.whl", hash = "sha256:16249ee61e95f858e83976573de0f5b2893b3677ba71c9dd36b9cf8be9ac6d65", size = 829923, upload-time = "2025-09-25T21:32:54.537Z" },
    { url = "https://files.pythonhosted.org/packages/f0/7a/1c7270340330e575b92f397352af856a8c06f230aa3e76f86b39d01b416a/pyyaml-6.0.3-cp314-cp314t-win_amd64.whl", hash = "sha256:4ad1906908f2f5ae4e5a8ddfce73c320c2a1429ec52eafd27138b7f1cbe341c9", size = 174062, upload-time = "2025-09-25T21:32:55.767Z" },
    { url = "https://files.pythonhosted.org/packages/f1/12/de94a39c2ef588c7e6455cfbe7343d3b2dc9d6b6b2f40c4c6565744c873d/pyyaml-6.0.3-cp314-cp314t-win_arm64.whl", hash = "sha256:ebc55a14a21cb14062aa4162f906cd962b28e2e9ea38f9b4391244cd8de4ae0b", size = 149341, upload-time = "2025-09-25T21:32:56.828Z" },
]

[[package]]
name = "referencing"
version = "0.37.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "attrs" },
    { name = "rpds-py" },
]
sdist = { url = "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz", hash = "sha256:44aefc3142c5b842538163acb373e24cce6632bd54bdb01b21ad5863489f50d8", size = 78036, upload-time = "2025-10-13T15:30:48.871Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/2c/58/ca301544e1fa93ed4f80d724bf5b194f6e4b945841c5bfd555878eea9fcb/referencing-0.37.0-py3-none-any.whl", hash = "sha256:381329a9f99628c9069361716891d34ad94af76e461dcb0335825aecc7692231", size = 26766, upload-time = "2025-10-13T15:30:47.625Z" },
]

[[package]]
name = "rich"
version = "15.0.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "markdown-it-py" },
    { name = "pygments" },
]
sdist = { url = "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz", hash = "sha256:edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36", size = 230680, upload-time = "2026-04-12T08:24:00.75Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl", hash = "sha256:33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb", size = 310654, upload-time = "2026-04-12T08:24:02.83Z" },
]

[[package]]
name = "rpds-py"
version = "2026.6.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/aa/2a/9618a122aeb2a169a28b03889a2995fe297588964333d4a7d67bdf46e147/rpds_py-2026.6.3.tar.gz", hash = "sha256:1cebd1337c242e4ec2293e541f712b2da849b29f48f0c293684b71c0632625d4", size = 64051, upload-time = "2026-06-30T07:17:53.009Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/b6/36/7fbe9dcdaf857fb3f63c2a2284b62492d95f5e8334e947e5fb6e7f68c9be/rpds_py-2026.6.3-cp314-cp314-macosx_10_12_x86_64.whl", hash = "sha256:931908d9fc855d8f74783377822be318edb6dcb19e47169dc038f9a1bf60b06e", size = 344510, upload-time = "2026-06-30T07:15:57.921Z" },
    { url = "https://files.pythonhosted.org/packages/ba/54/f785cc3d3f60839ca57a5af4927a9f347b07b2799c373fc20f7949f87c7e/rpds_py-2026.6.3-cp314-cp314-macosx_11_0_arm64.whl", hash = "sha256:d7469697dce35be237db177d42e2a2ee26e6dcc5fc052078a6fefabd288c6edd", size = 339495, upload-time = "2026-06-30T07:15:59.238Z" },
    { url = "https://files.pythonhosted.org/packages/63/ef/d4cdaf309e6b095b43597103cf8c0b951d6cca2acce68c474f75ec12e0c7/rpds_py-2026.6.3-cp314-cp314-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:bcfbcf66006befb9fd2aeaa9e01feaf881b4dc330a02ba07d2322b1c11be7b5d", size = 369454, upload-time = "2026-06-30T07:16:01.021Z" },
    { url = "https://files.pythonhosted.org/packages/96/4a/9559a68b7ee15db09d7981212e8c2e219d2a1d6d4faa0391d813c3496a36/rpds_py-2026.6.3-cp314-cp314-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:847927daf4cffbd4e90e42bc890069897101edd015f956cb8721b3473372edda", size = 374583, upload-time = "2026-06-30T07:16:02.287Z" },
    { url = "https://files.pythonhosted.org/packages/ef/75/8964aa7d2c6e8ac43eba8eb6e6b0fdda1f46d39f2fc3e6aa9f2cb17f485d/rpds_py-2026.6.3-cp314-cp314-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:aca6c1ef08a82bfe327cc156da694660f599923e2e6665b6d81c9c2d0ac9ffc8", size = 492919, upload-time = "2026-06-30T07:16:03.723Z" },
    { url = "https://files.pythonhosted.org/packages/8f/97/6908094ac804115e65aedfd90f1b5fee4eebebd3f6c4cfc5419939267565/rpds_py-2026.6.3-cp314-cp314-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:ae50181a047c871561212bb97f7932a2d45fb53e947bd9b57ebad85b529cbc53", size = 383725, upload-time = "2026-06-30T07:16:05.305Z" },
    { url = "https://files.pythonhosted.org/packages/d1/9c/0d1fdc2e7aba23e290d603bc494e97bd205bae262ce33c6b32a69768ed5e/rpds_py-2026.6.3-cp314-cp314-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:dc319e5a1de4b6913aac94bf6a2f9e847371e0a140a43dd4991db1a09bc2d504", size = 367255, upload-time = "2026-06-30T07:16:07.086Z" },
    { url = "https://files.pythonhosted.org/packages/c4/fe/f0209ca4a9ed074bc8acb44dfd0e81c3122e94c9689f5645b7973a866719/rpds_py-2026.6.3-cp314-cp314-manylinux_2_31_riscv64.whl", hash = "sha256:e4316bf32babbed84e691e352faf967ce2f0f024174a8643c37c94a1080374fc", size = 379060, upload-time = "2026-06-30T07:16:08.525Z" },
    { url = "https://files.pythonhosted.org/packages/c6/8d/f1cc54c616b9d8897de8738aac148d20afca93f68187475fe194d09a71b9/rpds_py-2026.6.3-cp314-cp314-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:8c6e5a2f750cc71c3e3b11d71661f21d6f9bc6cebc6564b1466417a1ec03ec77", size = 395960, upload-time = "2026-06-30T07:16:09.989Z" },
    { url = "https://files.pythonhosted.org/packages/fb/04/aafff00f73aeca2945f734f1d483c64ab8f472d0864ab02377fd8e89c3b2/rpds_py-2026.6.3-cp314-cp314-musllinux_1_2_aarch64.whl", hash = "sha256:4470ce197d4090875cf6affbf1f853338387428df97c4fb7b7106317b8214698", size = 545356, upload-time = "2026-06-30T07:16:11.816Z" },
    { url = "https://files.pythonhosted.org/packages/fd/cc/e229663b9e4ddac5a4acbe9085dd80a71af2a5d356b8b39d6bff233f24b0/rpds_py-2026.6.3-cp314-cp314-musllinux_1_2_i686.whl", hash = "sha256:ea964164cc9afa72d4d9b23cc28dafae93693c0a53e0b42acbff15b22c3f9ddd", size = 612319, upload-time = "2026-06-30T07:16:13.586Z" },
    { url = "https://files.pythonhosted.org/packages/e3/7a/8a0e6d3e6cd066af108b71b43122c3fe158dd9eb86acac626593a2582eb1/rpds_py-2026.6.3-cp314-cp314-musllinux_1_2_x86_64.whl", hash = "sha256:639c8929aa0afe81be836b04de888460d6bed38b9c54cfc18da8f6bfabf5af5d", size = 573508, upload-time = "2026-06-30T07:16:15.23Z" },
    { url = "https://files.pythonhosted.org/packages/87/03/2a69ab618a789cf6cf85c86bb844c62d090e700ab1a2aa676b3741b6c516/rpds_py-2026.6.3-cp314-cp314-win32.whl", hash = "sha256:882076c00c0a608b131187055ddc5ae29f2e7eaf870d6168980420d58528a5c8", size = 202504, upload-time = "2026-06-30T07:16:16.893Z" },
    { url = "https://files.pythonhosted.org/packages/85/62/a3892ba945f4e24c78f352e5de3c7620d8479f73f211406a97263d13c7d2/rpds_py-2026.6.3-cp314-cp314-win_amd64.whl", hash = "sha256:0be972be84cfcaf46c8c6edf690ca0f154ac17babf1f6a955a51579b34ad2dc5", size = 220380, upload-time = "2026-06-30T07:16:18.108Z" },
    { url = "https://files.pythonhosted.org/packages/3d/e7/c2bd44dc831931815ad11ebb5f430b5a0a4d3caa9de837107876c30c3432/rpds_py-2026.6.3-cp314-cp314-win_arm64.whl", hash = "sha256:2a9c6f195058cb45335e8cc3802745c603d716eb96bc9625950c1aac71c0c703", size = 215976, upload-time = "2026-06-30T07:16:19.654Z" },
    { url = "https://files.pythonhosted.org/packages/79/9c/fff7b74bce9a091ec9a012a03f9ff5f69364eaf9451060dfc4486da2ffdd/rpds_py-2026.6.3-cp314-cp314t-macosx_10_12_x86_64.whl", hash = "sha256:f90938e92afda60266da758ee7d363447f7f0138c9559f9e1811629580582d90", size = 346840, upload-time = "2026-06-30T07:16:21.268Z" },
    { url = "https://files.pythonhosted.org/packages/e9/44/77bcb1168b33704908295533d27f10eb811e9e3e193e8993dc99572211d3/rpds_py-2026.6.3-cp314-cp314t-macosx_11_0_arm64.whl", hash = "sha256:ec829541c45bca16e61c7ae50c20501f213605beb75d1aba91a6ee37fbbb56a4", size = 340282, upload-time = "2026-06-30T07:16:22.875Z" },
    { url = "https://files.pythonhosted.org/packages/87/3c/7a9081c7c9e645b39efe19e4ffbeccd80add246327cd9b888aecffd72317/rpds_py-2026.6.3-cp314-cp314t-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:afd70d95892096cdb26f15a00c45907b17817577aa8d1c76b2dcc2788391f9e9", size = 370403, upload-time = "2026-06-30T07:16:24.415Z" },
    { url = "https://files.pythonhosted.org/packages/f7/69/af47021eb7dad6ff3396cb001c08f0f3c4d06c20253f75be6421a59fe6b7/rpds_py-2026.6.3-cp314-cp314t-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:29dfa0533a5d4c94d4dfa1b694fcb56c9c63aad8330ffdd816fd225d0a7a162f", size = 376055, upload-time = "2026-06-30T07:16:26.111Z" },
    { url = "https://files.pythonhosted.org/packages/81/fc/a3bcf517084396a6dd258c592567a3c011ba4557f2fde23dceaf26e74f2e/rpds_py-2026.6.3-cp314-cp314t-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:af05d726809bff6b141be124d4c7ce998f9c9c7f30edb1f46c07aa103d540b41", size = 494419, upload-time = "2026-06-30T07:16:27.596Z" },
    { url = "https://files.pythonhosted.org/packages/c9/eb/13d529d1788135425c7bf207f8463458ca5d92e43f3f701365b83e9dffc1/rpds_py-2026.6.3-cp314-cp314t-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:9826217f048f620d9a712672818bf231442c1b35d96b227a07eabd11b4bb6945", size = 384848, upload-time = "2026-06-30T07:16:29.183Z" },
    { url = "https://files.pythonhosted.org/packages/8e/f4/b7ac49f30013aba8f7b9566b1dd07e81de95e708c1374b7bacc5b9bc5c9c/rpds_py-2026.6.3-cp314-cp314t-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:536bceea4fa4acf7e1c61da2b5786304367c816c8895be71b8f537c480b0ea1f", size = 371369, upload-time = "2026-06-30T07:16:30.912Z" },
    { url = "https://files.pythonhosted.org/packages/31/86/6260bafa622f788b07ddec0e52d810305c8b9b0b8c27f58a2ab04bf62b4f/rpds_py-2026.6.3-cp314-cp314t-manylinux_2_31_riscv64.whl", hash = "sha256:bc0011654b91cc4fb2ae701bec0a0ba1e552c0714247fa7af6c59e0ccfa3a4e1", size = 379673, upload-time = "2026-06-30T07:16:32.486Z" },
    { url = "https://files.pythonhosted.org/packages/19/c3/03f1ee79a047b48daeca157c89a18509cde22b6b951d642b9b0af1be660a/rpds_py-2026.6.3-cp314-cp314t-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:539d75de9e0d536c84ff18dfeb805398e58227001ce09231a26a08b9aed1ee0e", size = 397500, upload-time = "2026-06-30T07:16:34.471Z" },
    { url = "https://files.pythonhosted.org/packages/f0/95/8ed0cd8c377dca12aea498f119fe639fc474d1461545c39d2b5872eb1c0f/rpds_py-2026.6.3-cp314-cp314t-musllinux_1_2_aarch64.whl", hash = "sha256:166cf54d9f44fc6ceb53c7860258dde44a81406646de79f8ed3234fca3b6e538", size = 545978, upload-time = "2026-06-30T07:16:36.45Z" },
    { url = "https://files.pythonhosted.org/packages/d3/f2/0eb57f0eaa83f8fc152a7e03de968ab77e1f00732bebc892b190c6eebde7/rpds_py-2026.6.3-cp314-cp314t-musllinux_1_2_i686.whl", hash = "sha256:d34c20167764fbcf927194d532dd7e0c56772f0a5f943fa5ef9e9afbba8fb9db", size = 613350, upload-time = "2026-06-30T07:16:38.213Z" },
    { url = "https://files.pythonhosted.org/packages/5b/de/e0674bdbc3ef7634989b3f854c3f34bc1f587d36e5bfdc5c378d57034619/rpds_py-2026.6.3-cp314-cp314t-musllinux_1_2_x86_64.whl", hash = "sha256:ea7bb13b7c9a29791f87a0387ba7d3ad3a6d783d827e4d3f27b40a0ff44495e2", size = 576486, upload-time = "2026-06-30T07:16:39.797Z" },
    { url = "https://files.pythonhosted.org/packages/f2/f6/21101359743cd136ada781e8210a85769578422ba460672eea0e29739200/rpds_py-2026.6.3-cp314-cp314t-win32.whl", hash = "sha256:6de4744d05bd1aa1be4ed7ea1189e3979196808008113bbbf899a460966b925e", size = 201068, upload-time = "2026-06-30T07:16:41.316Z" },
    { url = "https://files.pythonhosted.org/packages/a6/b2/9574d4d44f7760c2aa32d92a0a4f41698e33f5b204a0bf5c9758f52c79d5/rpds_py-2026.6.3-cp314-cp314t-win_amd64.whl", hash = "sha256:c7b9a2f8f4d8e90af72571d3d495deebdd7e3c75451f5b41719aee166e940fc2", size = 220600, upload-time = "2026-06-30T07:16:43.091Z" },
    { url = "https://files.pythonhosted.org/packages/08/ae/f23a2697e6ee6340a578b0f136be6483657bef0c6f9497b752bb5c0964bb/rpds_py-2026.6.3-cp315-cp315-macosx_10_12_x86_64.whl", hash = "sha256:e059c5dde6452b44424bd1834557556c226b57781dee1227af23518459722b13", size = 344726, upload-time = "2026-06-30T07:16:44.5Z" },
    { url = "https://files.pythonhosted.org/packages/c3/63/e7b3a1a5358dd32c930a1062d8e15b67fd6e8922e81df9e91706d66ee5c8/rpds_py-2026.6.3-cp315-cp315-macosx_11_0_arm64.whl", hash = "sha256:2f7c26fbc5acd2522b95d4177fe4710ffd8e9b20529e703ffbf8db4d93903f05", size = 339587, upload-time = "2026-06-30T07:16:46.255Z" },
    { url = "https://files.pythonhosted.org/packages/ec/64/10a85681916ca55fffb91b0a211f84e34297c109243484dd6394660a8a7c/rpds_py-2026.6.3-cp315-cp315-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:a3086b538543802f84c843911242db20447de00d8752dd0efc936dbcf02218ba", size = 369585, upload-time = "2026-06-30T07:16:48.101Z" },
    { url = "https://files.pythonhosted.org/packages/76/c2/baf95c7c38823e12ba34407c5f5767a89e5cf2233895e56f608167ae9493/rpds_py-2026.6.3-cp315-cp315-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:8f2e5c5ee828d42cb11760761c0af6507927bec42d0ad5458f97c9203b054617", size = 375479, upload-time = "2026-06-30T07:16:49.93Z" },
    { url = "https://files.pythonhosted.org/packages/6a/94/0aad06c72d65101e11d33528d438cda99a39ce0da99466e156158f2541d3/rpds_py-2026.6.3-cp315-cp315-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:ed0c1e5d10cdc7135537988c74a0188da68e2f3c30813ba3744ab1e42e0480f9", size = 492418, upload-time = "2026-06-30T07:16:51.641Z" },
    { url = "https://files.pythonhosted.org/packages/b5/17/de3f5a479a1f056535d7489819639d8cd591ea6281d700390b43b1abd745/rpds_py-2026.6.3-cp315-cp315-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:8c2642a7603ec0b16ed77da4555db3b4b472341904873788327c0b0d7b95f1bb", size = 384123, upload-time = "2026-06-30T07:16:53.622Z" },
    { url = "https://files.pythonhosted.org/packages/46/7d/bf09bd1b145bb2671c03e1e6d1ab8651858d90d8c7dfeadd85a37a934fd8/rpds_py-2026.6.3-cp315-cp315-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:8e4320744c1ffdd95a603def63344bfab2d33edeab301c5007e7de9f9f5b3885", size = 367351, upload-time = "2026-06-30T07:16:55.241Z" },
    { url = "https://files.pythonhosted.org/packages/a3/ea/1bb734f314b8be319149ddee80b18bd41372bdcfbdf88d28131c0cd37719/rpds_py-2026.6.3-cp315-cp315-manylinux_2_31_riscv64.whl", hash = "sha256:a9f4645593036b81bbdb36b9c8e0ea0d1c3fee968c4d59db0344c14087ef143a", size = 378827, upload-time = "2026-06-30T07:16:56.841Z" },
    { url = "https://files.pythonhosted.org/packages/4b/93/d9611e5b25e26df9a3649813ed66193ace9347a7c7fc4ab7cf70e94851c0/rpds_py-2026.6.3-cp315-cp315-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:e55d236be29255554da47abe5c577637db7c24a02b8b46f0ca9524c855801868", size = 395966, upload-time = "2026-06-30T07:16:58.557Z" },
    { url = "https://files.pythonhosted.org/packages/c3/cb/99d77e16e5534ae1d90629bbe419ba6ee170833a6a85e3aa1cc41726fbbc/rpds_py-2026.6.3-cp315-cp315-musllinux_1_2_aarch64.whl", hash = "sha256:24e9c5386e16669b674a69c156c8eeefcb578f3b3397b713b08e6d60f3c7b187", size = 545680, upload-time = "2026-06-30T07:17:00.164Z" },
    { url = "https://files.pythonhosted.org/packages/59/15/11a29755f790cef7a2f755e8e14f4f0c33f39489e1893a632a2eee59672b/rpds_py-2026.6.3-cp315-cp315-musllinux_1_2_i686.whl", hash = "sha256:c60924535c75f1566b6eb75b5c31a48a43fef04fa2d0d201acbad8a9969c6107", size = 611853, upload-time = "2026-06-30T07:17:01.962Z" },
    { url = "https://files.pythonhosted.org/packages/68/86/0c27547e21644da938fb530f7e1a8148dd24d02db07e7a5f2567a17ce710/rpds_py-2026.6.3-cp315-cp315-musllinux_1_2_x86_64.whl", hash = "sha256:38a2fea2787428f811719ceb9114cb78964a3138838320c29ac39526c79c16ba", size = 573715, upload-time = "2026-06-30T07:17:03.693Z" },
    { url = "https://files.pythonhosted.org/packages/29/71/4d8fcf700931815594bce892255bbd973b94efaf0fc1932b0590df18d886/rpds_py-2026.6.3-cp315-cp315-win32.whl", hash = "sha256:d483fe17f01ad64b7bf7cc38fcefff1ca9fb83f8c2b2542b68f97ffe0611b369", size = 202864, upload-time = "2026-06-30T07:17:05.746Z" },
    { url = "https://files.pythonhosted.org/packages/eb/62/b577562de0edbb55b2be85ce5fd09c33e386b9b13eee09833af4240fd5c4/rpds_py-2026.6.3-cp315-cp315-win_amd64.whl", hash = "sha256:67e3a721ffc5d8d2210d3671872298c4a84e4b8035cfe42ffd7cde35d772b146", size = 220430, upload-time = "2026-06-30T07:17:07.471Z" },
    { url = "https://files.pythonhosted.org/packages/c8/95/d6d0b2509825141eef60669a5739eec88dbc6a48053d6c92993a5704defe/rpds_py-2026.6.3-cp315-cp315-win_arm64.whl", hash = "sha256:6e84adbcf4bf841aed8116a8264b9f50b4cb3e7bd89b516122e616ac56ca269e", size = 215877, upload-time = "2026-06-30T07:17:09.008Z" },
    { url = "https://files.pythonhosted.org/packages/b7/bf/f3ea278f0afd615c1d0f19cb69043a41526e2bb600c2b536eb192218eb27/rpds_py-2026.6.3-cp315-cp315t-macosx_10_12_x86_64.whl", hash = "sha256:ae6dd8f10bd17aad820876d24caec9efdafd80a318d16c0a48edb5e136902c6b", size = 346933, upload-time = "2026-06-30T07:17:10.762Z" },
    { url = "https://files.pythonhosted.org/packages/9d/29/9907bdf1c5346763cf10b7f6852aad86652168c259def904cbe0082c5864/rpds_py-2026.6.3-cp315-cp315t-macosx_11_0_arm64.whl", hash = "sha256:bdbd97738551fca3917c1bd7188bec1920bb520104f28e7e1007f9ceb17b7690", size = 340274, upload-time = "2026-06-30T07:17:12.266Z" },
    { url = "https://files.pythonhosted.org/packages/6f/2c/8e03767b5778ef25cebf74a7a91a2c3806f8eced4c92cb7406bbe060756d/rpds_py-2026.6.3-cp315-cp315t-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:8b95977e7211527ab0ba576e286d023389fbeeb32a6b7b771665d333c60e5342", size = 370763, upload-time = "2026-06-30T07:17:14.107Z" },
    { url = "https://files.pythonhosted.org/packages/2e/e1/df2a7e1ba2efd796af26194250b8d42c821b46592311595162af9ef0528d/rpds_py-2026.6.3-cp315-cp315t-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:d15fde0e6fb0d88a60d221204873743e5d9f0b7d29165e62cd86d0413ad74ba6", size = 376467, upload-time = "2026-06-30T07:17:15.76Z" },
    { url = "https://files.pythonhosted.org/packages/6b/de/8a0814d1946af29cb068fb259aa8622f856df1d0bab58429448726b537f5/rpds_py-2026.6.3-cp315-cp315t-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:a136d453475ac0fcbda502ef1e6504bd28d6d904700915d278deeab0d00fe140", size = 496689, upload-time = "2026-06-30T07:17:17.308Z" },
    { url = "https://files.pythonhosted.org/packages/df/f3/f19e0c852ba13694f5a79f3b719331051573cb5693feacf8a88ffffc3a71/rpds_py-2026.6.3-cp315-cp315t-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:f826877d462181e5eb1c26a0026b8d0cab05d99844ecb6d8bf3627a2ca0c0442", size = 385340, upload-time = "2026-06-30T07:17:18.928Z" },
    { url = "https://files.pythonhosted.org/packages/e2/ae/7ec3a9d2d4351f99e37bcb06b6b6f954512646bfdbf9742e1de727865daf/rpds_py-2026.6.3-cp315-cp315t-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:79486287de1730dbaff3dbd124d0ca4d2ef7f9d29bf2544f1f93c09b5bcbbd12", size = 372179, upload-time = "2026-06-30T07:17:20.539Z" },
    { url = "https://files.pythonhosted.org/packages/d3/ac/9cee911dff2aaa9a5a8354f6610bf2e6a616de9197c5fff4f54f82585f1e/rpds_py-2026.6.3-cp315-cp315t-manylinux_2_31_riscv64.whl", hash = "sha256:808345f53cb952433ca2816f1604ff3515608a81784954f38d4452acfe8e61d5", size = 379993, upload-time = "2026-06-30T07:17:22.212Z" },
    { url = "https://files.pythonhosted.org/packages/83/6b/7c2a07ba88d1e9a936612f7a5d067467ed03d971d5a06f7d309dff044a7e/rpds_py-2026.6.3-cp315-cp315t-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:1967debc37f64f2c4dc90a7f563aec558b471966e12adcac4e1c4240496b6ebf", size = 398909, upload-time = "2026-06-30T07:17:23.66Z" },
    { url = "https://files.pythonhosted.org/packages/97/0b/776ffcb66783637b0031f6d58d6fb55913c8b5abf00aeecd46bf933fb477/rpds_py-2026.6.3-cp315-cp315t-musllinux_1_2_aarch64.whl", hash = "sha256:f0840b5b17057f7fd918b76183a4b5a0635f43e14eb2ce60dce1d4ee4707ea00", size = 546584, upload-time = "2026-06-30T07:17:25.264Z" },
    { url = "https://files.pythonhosted.org/packages/55/33/ba3bc04d7092bd553c9b2b195624992d2cc4f3de1f380b7b93cbee67bd79/rpds_py-2026.6.3-cp315-cp315t-musllinux_1_2_i686.whl", hash = "sha256:faa679d19a6696fd54259ad321251ad77a13e70e03dd834daa762a44fb6196ef", size = 614357, upload-time = "2026-06-30T07:17:26.888Z" },
    { url = "https://files.pythonhosted.org/packages/8b/71/14edf065f04630b1a8472f7653cad03f6c478bcf95ea0e6aed55451e33ea/rpds_py-2026.6.3-cp315-cp315t-musllinux_1_2_x86_64.whl", hash = "sha256:23a439f31ccbeff1574e24889128821d1f7917470e830cf6544dced1c662262a", size = 576533, upload-time = "2026-06-30T07:17:28.546Z" },
    { url = "https://files.pythonhosted.org/packages/ba/76/65002b08596c389105720a8c0d22298b8dc25a4baf89b2ce431343c8b1de/rpds_py-2026.6.3-cp315-cp315t-win32.whl", hash = "sha256:913ca42ccad3f8cc6e292b587ae8ae49c8c823e5dce51a736252fc7c7cdfa577", size = 201204, upload-time = "2026-06-30T07:17:30.193Z" },
    { url = "https://files.pythonhosted.org/packages/8c/97/d855d6b3c322d1f27e26f5241c42016b56cf01377ea8ed348285f54652f0/rpds_py-2026.6.3-cp315-cp315t-win_amd64.whl", hash = "sha256:ae3d4fe8c0b9213624fdce7279d70e3b148b682ca20719ebd193a23ebfa47324", size = 220719, upload-time = "2026-06-30T07:17:31.788Z" },
]

[[package]]
name = "soupsieve"
version = "2.9.2"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/69/99/a6ca3beb3ccacb41fb3321d8a60e5566f9e6467601ef8eba6a17e1b89778/soupsieve-2.9.2.tar.gz", hash = "sha256:4a55d8cf158a9c2e587fa4922f1bbb91d68ac829e2d6f25403a85747c71daf74", size = 122445, upload-time = "2026-08-07T00:57:24.801Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/eb/dc/ad025c1ee131eba60c69f4dd5779b18fcf1e6b21a343e2162a84d5d133c7/soupsieve-2.9.2-py3-none-any.whl", hash = "sha256:8089a26fd974ca7a1f30276d3d8492ab266ab15af581642dfe8aa162e0c1c823", size = 37370, upload-time = "2026-08-07T00:57:23.524Z" },
]

[[package]]
name = "tqdm"
version = "4.70.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "colorama", marker = "sys_platform == 'win32'" },
]
sdist = { url = "https://files.pythonhosted.org/packages/21/3b/6c24bec5be5e743ffd99576daa5cc077722fc7d5bbc00bd133fa0c698dc6/tqdm-4.70.0.tar.gz", hash = "sha256:55b0b0dbd97462d06ebee91e4dac24ed4d4702be82b24f07e6c1d27e08cea220", size = 795438, upload-time = "2026-07-27T11:33:15.271Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/f9/1c/01bfd571a64e7f270e6bab5e33777debe0edc56759233ce84f27dec92d14/tqdm-4.70.0-py3-none-any.whl", hash = "sha256:7f585706bfddbdebf89daac705b2dfcc16890130727d3197ca62c732b4310953", size = 80184, upload-time = "2026-07-27T11:33:13.167Z" },
]

[[package]]
name = "traitlets"
version = "5.16.1"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/2c/2e/a7fbfe268c8a3b32546930c0297c101d65a4a14c304ad5790a9f478f0e4e/traitlets-5.16.1.tar.gz", hash = "sha256:ed900c2b631aa3a112811139fa97b8d2c3bad5e989656bba4b7e52c7852c18c1", size = 166137, upload-time = "2026-08-03T08:32:36.848Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/ad/66/0d785f0bc5e4315a96c989bb476d0fc07ea4f85132550c7b156ca2035d52/traitlets-5.16.1-py3-none-any.whl", hash = "sha256:f775618166caa0396c8e337099240f2bd3e5e917d203b2e6fbe21a58d3cb1f6b", size = 86211, upload-time = "2026-08-03T08:32:34.48Z" },
]

[[package]]
name = "typing-extensions"
version = "4.16.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz", hash = "sha256:dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5", size = 113555, upload-time = "2026-07-02T08:40:05.92Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl", hash = "sha256:481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8", size = 45571, upload-time = "2026-07-02T08:40:04.659Z" },
]

[[package]]
name = "typing-inspection"
version = "0.4.4"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "typing-extensions" },
]
sdist = { url = "https://files.pythonhosted.org/packages/a3/26/b09b8010994eccc3c09092e6b34058f36a460eea2d4c3e8b910c695975a0/typing_inspection-0.4.4.tar.gz", hash = "sha256:547274fa6b0a561ccf549cc9524b999a578e737d015d8709d021f9d0d13bea47", size = 76928, upload-time = "2026-08-12T12:37:25.997Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/67/81/4add07e5172b7ac40d8ed5ff580409a7801a4fe26d529bdd915401dabfbe/typing_inspection-0.4.4-py3-none-any.whl", hash = "sha256:65b8397ba37ccbce054456aaccddfc91e6e3083c92824df348d96ca832f3f147", size = 14750, upload-time = "2026-08-12T12:37:24.648Z" },
]

[[package]]
name = "zeocore"
version = "0.9.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "jinja2" },
    { name = "pydantic", extra = ["email"] },
    { name = "python-dotenv" },
    { name = "pyyaml" },
    { name = "rich" },
    { name = "tqdm" },
]
sdist = { url = "https://files.pythonhosted.org/packages/d7/fe/782ae5ad64df46f5cad912321bdf8f472fc106c4b3df43df5c0aea3e7b5f/zeocore-0.9.0.tar.gz", hash = "sha256:f64fb9bc678da875fe5339192990873da131166d6270be6dbe31888daa5cdc18", size = 1271921, upload-time = "2026-09-06T03:10:06.773Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/33/1f/3abb38f7870bb0abb876e957a6c5e840d6baacfba01b8cd90b8f15549f15/zeocore-0.9.0-py3-none-any.whl", hash = "sha256:fb725aa0357db702e931ca7ca7ef4eebc5a7284214bd00fb652e70832a311ee2", size = 628198, upload-time = "2026-09-06T03:10:04.79Z" },
]

[package.optional-dependencies]
jupytext = [
    { name = "jupytext" },
    { name = "nbformat" },
]
pandoc = [
    { name = "beautifulsoup4" },
    { name = "pypandoc" },
]

[[package]]
name = "zeocore-0100"
version = "0.1.0"
source = { virtual = "." }
dependencies = [
    { name = "zeocore", extra = ["jupytext", "pandoc"] },
]

[package.metadata]
requires-dist = [{ name = "zeocore", extras = ["jupytext", "notebook", "pandoc"], specifier = "==0.9.0" }]

````

<!-- ZEO-REVIEW-FILE {"record": 21, "path": "sovereign-agent-resources/examples/zeocore-examples/README.md", "bytes": 5335, "sha256": "b64909a7ea01b1acad7cd0d2ecd179b843bd61037e91c25de19f88dbd2e566d2", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# zeocore-examples

A **[zeocore](https://github.com/zeroemployeeorg/zeocore) dogfooding and
teaching example repo**. This is not a production tool — it exists to
(a) genuinely battle-test zeocore against real capability shapes, so that if
zeocore's own API is awkward, missing something, or wrong for a real use
case, that gets found here, not assumed away; and (b) teach other agents
("other little Claudes") how to build a real application on zeocore, by
example, not by prose alone.

This maintained catalog directory contains three applications. Two rebuild
small public course artifacts, and the third composes document and social tools:

- **[`apps/data_cleaning/`](apps/data_cleaning/)** — rebuilds
  [`agency-data-onboarding-kit`](https://github.com/zeroemployeeorg/agency-data-onboarding-kit)
  (B2B contact/company CSV data cleaning). Six typed tools: two pipeline
  tools (`clean_contacts`, `clean_accounts`), three small utility tools
  (`clean_email`, `normalize_country`, `extract_domain`) — the "many small
  typed tools" shape zeocore's own README pitches — plus, as of round 2
  (RULING-280 / CHARTER-03), `download_from_drive`: a real
  integration-backed tool that downloads a CSV from a real Google Drive
  file via zeocore's real `zeo_core.integrations.google.drive` module,
  then feeds it into the same cleaning tools unchanged. See
  [`SETUP.md`](SETUP.md) for the real Google OAuth walkthrough this
  capability needs (entirely optional — the dummy-data path below needs
  none of it).
- **[`apps/metrics_tracker/`](apps/metrics_tracker/)** — rebuilds
  [`business-transformation-tracker`](https://github.com/zeroemployeeorg/business-transformation-tracker)
  (weekly business-metrics self-tracking). One typed tool
  (`submit_weekly_metrics`) whose pydantic request model genuinely closes a
  real bug in the original code (unguarded division, no validation that
  automated hours can't exceed total hours) — see that app's own README for
  the exact bug, reproduced, and the fix.

- **[`apps/doc_to_bluesky/`](apps/doc_to_bluesky/)** — Google Docs and Bluesky
  tool composition with an offline missing-service path and explicitly configured
  live account setup. Read [account tracks](../../docs/INTEGRATIONS.md) first.

Neither source repo is modified by this work — both stay exactly as they
are; this is a fresh rebuild in a new, separate repo.

## Install and run

**New to this repo? Start with [`SETUP.md`](SETUP.md)** — a complete,
zero-assumed-context walkthrough covering both the instant zero-credential
demo path and the (optional) real Google Drive integration path, including
the full Google Cloud OAuth setup.

The short version, for the zero-credential dummy-data path:

```bash
uv run --project apps/data_cleaning python apps/data_cleaning/check_examples_v1.py
uv run --project apps/metrics_tracker python apps/metrics_tracker/check_examples_v1.py
```

Both apps run against dummy/synthetic data with **zero real credentials
required**. Each app is its own installable package, depending on the
real, published `zeocore` package from PyPI (not a local/editable
dependency on zeocore's own source, which would defeat the point of
dogfooding it as a real external user would experience it).

See each app's own README for what it demonstrates and its real output.

## The real-integration path (optional)

`apps/data_cleaning` also ships `download_from_drive`, a real tool backed
by zeocore's real `zeo_core.integrations.google.drive.GoogleDriveService`
— downloading a CSV from a real Google Drive file, then feeding it into
the same cleaning tools the dummy-data demo uses, unchanged. This needs a
real (your own, e.g. a free/test) Google Cloud OAuth credential — see
[`SETUP.md`](SETUP.md) §Path 2 for the full walkthrough, and
`apps/data_cleaning/run_demo_drive.py` for the runnable demo. This is
entirely additive: the dummy-data path above never needs it, and nothing
about it is a prerequisite for seeing zeocore work.

## Data discipline

Everything committed to this public repo is dummy/synthetic data —
obviously-fake names, `*-demo.test` email/website domains (`.test` is the
IANA-reserved TLD for exactly this purpose), and fabricated weekly numbers.
No real client records, no real business figures, no real secrets, ever,
under any framing. See `.env.example` for what a real live-testing session
(run locally, never committed) would need.

## Repo structure — a provisional choice, not yet finalized

Two fully independent top-level app directories under `apps/`, each its own
installable package with its own `pyproject.toml`, README, and dummy-data
directory. This was a genuinely open design fork
(`zeocore-dogfooding-DESIGN-01-repo-structure.md`) at the time this repo was
built — see that filing, and the SOW that built this repo, for the reasoning
and the alternative considered (a shared `zeocore`-usage-pattern library).

## What this repo is not

- Not a PR against either source repo — both stay untouched.
- Not a complete 1:1 port of every function in either original — each app's
  own README states exactly what was rebuilt and what was left out.
- Not a place for real API keys, real client data, or real business
  figures, under any circumstance.

## License

MIT — matching zeocore's own license. See [LICENSE](LICENSE).

````

<!-- ZEO-REVIEW-FILE {"record": 22, "path": "sovereign-agent-resources/examples/zeocore-examples/SETUP.md", "bytes": 10295, "sha256": "9be911d7de5fdec45326ef2152e2477fdbd519ff772096151d1448b8b513cfe3", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# SETUP — a from-zero walkthrough

Written for a reader with **zero prior context** — not on this repo, not on
this project, not on zeocore itself, not on Google Cloud. If a step feels
too basic, that's on purpose.

There are **two completely separate paths** through this repo:

1. **The dummy-data path.** Zero credentials, zero setup beyond installing
   the packages. Every tool in both apps runs against fake, synthetic data
   committed to the repo. Start here.
2. **The real-integration path.** Requires you to create your own (free)
   Google Cloud project and generate real OAuth credentials, so
   `apps/data_cleaning`'s `DownloadFromDriveTool` can download a real file
   from a real Google Drive account instead of reading a local CSV. This is
   entirely optional — the dummy-data path never needs it, and this repo
   works and demonstrates zeocore fully without it.

Do path 1 first. Only do path 2 if you specifically want to see zeocore's
real Google Drive integration work end to end.

---

## Path 1 — the dummy-data path (5 minutes, zero credentials)

### 1. Install Python

You need Python 3.14 or newer. Check what you have:

```bash
python3 --version
```

If that's below 3.14, install a newer Python first (e.g. via
[python.org](https://www.python.org/downloads/) or your OS package
manager) — that's outside this guide's scope.

### 2. Get the code

```bash
git clone https://github.com/profrodai/sovereign-agent-resources.git
cd sovereign-agent-resources/examples/zeocore-examples
```

### 3. Install and run the data-cleaning app

```bash
cd apps/data_cleaning
python3 -m venv .venv
source .venv/bin/activate        # on Windows: .venv\Scripts\activate
pip install -e .
python run_demo.py
```

You should see output showing five zeocore tools running against
synthetic contact/company CSV data — cleaning, validating, deduplicating —
with zero credentials, zero configuration, zero network calls.

### 4. Install and run the metrics-tracker app

```bash
cd ../metrics_tracker    # back to apps/, then into metrics_tracker
python3 -m venv .venv
source .venv/bin/activate
pip install -e .
python run_demo.py
```

You should see eight weeks of fake automation-progress metrics submitted,
and two deliberately-bad inputs correctly rejected by typed validation.

**That's it — path 1 is done.** Everything above ran with zero real
credentials, zero real API keys, and touched no external service. If
that's all you wanted to see, you're finished.

---

## Path 2 — the real-integration path (Google Drive, ~20 minutes, one-time)

For the current release, first follow the catalog's
[integration account tracks](../../docs/INTEGRATIONS.md) and its tagged Google
setup guide. Use separate test and production Google projects/accounts, OAuth
clients and local credential state; validate selected identity read-only before
a disposable download. This legacy walkthrough explains the direct-construction
path. Managed launch is the current opt-in boundary for distinct tracks.

This proves `apps/data_cleaning`'s `DownloadFromDriveTool` against a REAL
Google Drive file in a real (you control it — use a throwaway/test Google
account if you'd rather not use your main one) Google account. It uses
zeocore's real `zeo_core.integrations.google.drive.GoogleDriveService` —
a real OAuth flow, not a simple API key paste.

### 2.1 Install the Drive extra

The base install (path 1) does not pull in Google's client libraries —
they're an optional "extra" so the dummy-data path stays lightweight:

```bash
cd apps/data_cleaning
source .venv/bin/activate   # if not already active
pip install -e ".[drive]" 2>/dev/null || pip install "zeocore[drive]"
```

(If your local checkout's `pyproject.toml` already lists `zeocore[drive]`
as a base dependency, a plain `pip install -e .` is enough — check
`apps/data_cleaning/pyproject.toml`'s `dependencies` list.)

### 2.2 Create a Google Cloud project

1. Go to [console.cloud.google.com](https://console.cloud.google.com/) and
   sign in with the Google account you want to use (a personal test
   account is fine — this never needs to be a work/organization account).
2. Click the project dropdown at the top of the page, then **"New
   Project"**.
3. Give it any name (e.g. `zeocore-drive-test`). Click **Create**.
4. Wait a few seconds for the project to be created, then select it from
   the project dropdown so it's your active project.

### 2.3 Enable the Google Drive API

1. In the Cloud Console, open the navigation menu (☰, top-left) →
   **APIs & Services** → **Library**.
2. Search for **"Google Drive API"**.
3. Click it, then click **Enable**.

### 2.4 Configure the OAuth consent screen

Google requires this before it will issue you an OAuth client, even for
your own personal testing use.

1. Navigate to **APIs & Services** → **OAuth consent screen**.
2. Choose **User type: External** (this works fine for personal Gmail
   accounts; "Internal" only appears if you have a Google Workspace
   organization).
3. Fill in the required fields: **App name** (anything, e.g.
   `zeocore-examples-test`), **User support email** (your email), and
   **Developer contact email** (your email again). Everything else on this
   page can be left as default.
4. Click **Save and Continue** through the Scopes screen (you don't need
   to add scopes here — the app requests them at runtime) and the Test
   Users screen.
5. **Add yourself as a test user** on the Test Users screen (click **Add
   Users**, enter the Google account email you're testing with). While
   your app is in "Testing" publishing status, only accounts you list here
   can complete the OAuth flow — this is expected and fine for this repo's
   purposes; you never need to publish the app.

### 2.5 Create OAuth client credentials

1. Navigate to **APIs & Services** → **Credentials**.
2. Click **+ Create Credentials** → **OAuth client ID**.
3. **Application type: Desktop app.**
4. Give it any name (e.g. `zeocore-examples-desktop`). Click **Create**.
5. A dialog shows your new client ID and secret. Click **Download JSON** —
   this downloads a file that looks like `client_secret_<long-id>.json`.

### 2.6 Place the credentials file

Move the downloaded JSON somewhere **outside the repo, or into a path
already covered by `.gitignore`** — never somewhere that could get
accidentally committed. This repo's `.gitignore` already excludes common
names for this file (`client_secret*.json`, `credentials.json`,
`token.json`, etc.) as a safety net, but the safest choice is a directory
outside the repo entirely, e.g.:

```bash
mkdir -p ~/.zeocore-examples-secrets
mv ~/Downloads/client_secret_*.json ~/.zeocore-examples-secrets/client_secret.json
```

**What this file contains** (do not put a real one in any file tracked by
git, ever): a JSON object shaped like

```json
{
  "installed": {
    "client_id": "<your-client-id>.apps.googleusercontent.com",
    "client_secret": "<your-client-secret>",
    "redirect_uris": ["http://localhost"]
  }
}
```

You never type these values into any file in this repo — the JSON you
downloaded from Google Cloud Console IS the file; you only need to know
where you put it.

### 2.7 Put a real CSV in Google Drive

Upload any CSV file to your Google Drive (a copy of
`apps/data_cleaning/data/contacts_messy.csv` works fine — or any CSV of
your own). Open it in Drive, and copy its **file ID** out of the URL:

```
https://drive.google.com/file/d/1AbCdEfGhIjKlMnOpQrStUvWxYz/view
                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^ this part
```

### 2.8 Run the real-integration demo

```bash
cd apps/data_cleaning
source .venv/bin/activate

export ZEOCORE_DRIVE_CLIENT_SECRETS=~/.zeocore-examples-secrets/client_secret.json
export ZEOCORE_DRIVE_CREDENTIALS=~/.zeocore-examples-secrets/token.json
export ZEOCORE_DRIVE_FILE_ID=1AbCdEfGhIjKlMnOpQrStUvWxYz   # your real file id from 2.7

python run_demo_drive.py
```

**The first run opens your browser** to a real Google consent screen
(this is the OAuth "installed app" flow zeocore's `GoogleAuthProvider`
uses — there is no non-interactive path). Sign in with the same Google
account you added as a test user in step 2.4, and approve access. On
success, zeocore caches a token at the path you gave
`ZEOCORE_DRIVE_CREDENTIALS` (`token.json` in the example above) — this
file is also covered by `.gitignore`; never commit it. Every run after the
first reuses that cached token silently, until it expires.

Once authenticated, the script downloads your real Drive file to a local
temp path and runs it through the exact same `CleanContactsTool` the
dummy-data demo (`run_demo.py`) uses — unmodified. You're seeing zeocore's
real Google Drive integration and its typed tool-authoring pattern working
together, end to end, against a file that actually lives in your Google
account.

### Troubleshooting

- **"Client secrets file not found"** — check
  `ZEOCORE_DRIVE_CLIENT_SECRETS` points at the exact file you downloaded
  in step 2.5, with no typos in the path.
- **The browser flow fails / access blocked** — confirm you added your own
  account as a Test User in step 2.4; while the app is unpublished, only
  listed test users can complete the consent screen.
- **"File not found" / 404 from Drive** — double check the file ID from
  step 2.7 (easy to copy an extra character from the URL), and that the
  Google account you authenticated with actually owns or can see that
  file.
- **Missing environment variable errors** — `run_demo_drive.py` checks for
  all three variables up front and tells you exactly which is missing;
  it will not silently fall back to dummy data.

---

## What never happens, regardless of path

- No real credential, client secret, or token is ever committed to this
  repo, under any framing. `.gitignore` covers the common filenames; the
  discipline is to keep them outside the repo entirely as a second layer.
- The dummy-data path (path 1) never requires path 2's setup. They are
  fully independent; path 2 is additive.
- Nothing in this repo asks for your Google account password directly —
  authentication happens entirely through Google's own OAuth consent
  screen in your browser, the standard and correct way to authorize a
  desktop application.

````

<!-- ZEO-REVIEW-FILE {"record": 23, "path": "sovereign-agent-resources/examples/zeocore-examples/apps/data_cleaning/README.md", "bytes": 4161, "sha256": "fbd7edc2323f33414ecfef76efdafe4b3cb8035f207c5697ff145e74c6fe06c5", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# zeocore example: data cleaning

```text
Author:        Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: zeocore 0.9.0, uv
Audience:      Builders learning typed zeocore tools on real CSV work
Time:          ~30 minutes
```

A [zeocore](https://github.com/zeroemployeeorg/zeocore)-powered rebuild of
[`agency-data-onboarding-kit`](https://github.com/zeroemployeeorg/agency-data-onboarding-kit)'s
B2B contact/company CSV cleaning pipelines. Part of
[`zeocore-examples`](../../README.md) — read that top-level README first for
what this whole repo is and why it exists.

## What's here

Six real, runnable `BaseZeoTool` subclasses in `src/data_cleaning/`:

- **`pipeline_tools.py`** — the two main pipelines, matching the original's
  own `scripts/clean_contacts.py` and `scripts/clean_accounts.py`:
  - `CleanContactsTool` — normalizes columns, cleans email/phone/LinkedIn/country
    fields, filters invalid emails, deduplicates by completeness score.
  - `CleanAccountsTool` — normalizes columns, extracts domains from websites,
    cleans industry/country fields, deduplicates by domain (or name).
- **`small_tools.py`** — three of the original's own smaller reusable utility
  functions, each wrapped as its own tiny typed tool (the "many small typed
  tools" shape zeocore's own README pitches):
  - `CleanEmailTool`, `NormalizeCountryTool`, `ExtractDomainTool`.
- **`drive_tools.py`** — **round 2's real integration-backed capability**
  (RULING-280 / CHARTER-03): `DownloadFromDriveTool` downloads a real file
  from Google Drive via zeocore's real
  `zeo_core.integrations.google.drive.GoogleDriveService` (a real OAuth
  flow, not mocked), returning a local path that feeds straight into
  `CleanContactsTool`/`CleanAccountsTool` unchanged. If no `google_drive`
  service is wired into `ctx.services`, it returns a typed
  `CapabilityResult.skip` — not an error — so the zero-credential path
  never breaks. See the repo-root `SETUP.md` for the real Google Cloud
  OAuth walkthrough, and `run_demo_drive.py` (this directory) for the
  runnable end-to-end example.
- **`_utils.py`** — the plain-Python cleaning helpers themselves, ported
  near-verbatim from the original's `scripts/utils.py` (same repo, MIT
  licensed, linked above) — this module is the business-logic ring; the tool
  classes above are the zeocore doctrine ring around it.

## Dummy data

`data/contacts_messy.csv` and `data/accounts_messy.csv` are obviously-fake
synthetic records (`*-demo.test` email/website domains throughout — `.test`
is the IANA-reserved TLD for exactly this purpose, RFC 2606) written fresh
for this repo, in the same shape/spirit as the original repo's own
`samples/*.csv` (messy casing, duplicate rows, missing fields, a `test@`
junk row) — adapted, not copied verbatim.

## Catalog verification

The catalog now executes `check_examples_v1.py` after installing the exact pin. It checks the independently counted synthetic inputs, normalized unique email addresses and both actual output CSVs.

## Run it

No real credentials needed for this path — everything runs against the
dummy CSVs above.

```bash
# From this resource directory
uv sync --frozen
uv run --frozen python run_demo.py
uv run --frozen python check_examples_v1.py
```

This runs all 5 tools end to end and prints real `CapabilityResult` output
for each, including the two pipelines' cleaning statistics (rows read,
invalid-email rows filtered, duplicates removed, final row count).

## What a real (non-dummy) run would need

**For the cleaning pipelines themselves**: nothing extra. The original
`agency-data-onboarding-kit` also has a Postgres/Supabase storage layer this
rebuild does not (yet) reach — see the repo-level `.env.example` for the
placeholder that a future round adding that layer would fill in.

**For `DownloadFromDriveTool` (round 2's real integration)**: real Google
OAuth credentials — see the repo-root `SETUP.md` for the full walkthrough,
and `run_demo_drive.py` for the runnable demo. This is entirely optional;
`run_demo.py` above needs none of it.

````

<!-- ZEO-REVIEW-FILE {"record": 24, "path": "sovereign-agent-resources/examples/zeocore-examples/apps/data_cleaning/check_examples_v1.py", "bytes": 2084, "sha256": "7a9c9320b0019979f323cadd1eecc55056a6e47be26d761c79ce973f76498fb0", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Check independently counted CSV fixtures through the real cleaning tools."""

import csv
from pathlib import Path
from tempfile import TemporaryDirectory

from run_demo import APP_DIR, build_ctx
from data_cleaning.pipeline_tools import (
    CleanAccountsRequest, CleanAccountsTool, CleanContactsRequest, CleanContactsTool,
)


def main() -> None:
    with TemporaryDirectory(prefix="cleaning-check-") as temporary:
        root = Path(temporary)
        for name, tool, request_type, counts in (
            ("contacts", CleanContactsTool(), CleanContactsRequest, (15, 2, 2, 11)),
            ("accounts", CleanAccountsTool(), CleanAccountsRequest, (14, 1, 2, 11)),
        ):
            output = root / f"{name}.csv"
            result = tool.run(request_type(
                input_path=str(APP_DIR / "data" / f"{name}_messy.csv"),
                output_path=str(output),
            ), build_ctx(name, root))
            if result.data is None:
                raise RuntimeError(f"{name}: no successful result")
            stats = result.data
            observed = (stats.original_count, stats.invalid_filtered,
                        stats.duplicates_removed, stats.final_count)
            if observed != counts:
                raise RuntimeError(f"{name}: fixture counts differ")
            with output.open(newline="") as stream:
                rows = list(csv.DictReader(stream))
            if len(rows) != 11:
                raise RuntimeError(f"{name}: actual CSV row count differs")
            if name == "contacts":
                emails = [row["email"] for row in rows]
                if len(set(emails)) != 11 or any(email != email.lower() for email in emails):
                    raise RuntimeError("contact normalization or deduplication failed")
                if "test@example.com" in emails:
                    raise RuntimeError("junk contact survived")
            print(f"PASS {name}: {counts[0]} inputs, 11 actual output rows")
    print("OFFLINE: synthetic CSVs checked; temporary outputs removed")


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 25, "path": "sovereign-agent-resources/examples/zeocore-examples/apps/data_cleaning/pyproject.toml", "bytes": 600, "sha256": "5d48d898354f9056281c4ee2406a0a6dc2b3915934fa02c13e762b641ffcee13", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[project]
name = "zeocore-example-data-cleaning"
version = "0.1.0"
description = "zeocore-powered rebuild of agency-data-onboarding-kit: B2B contact/company CSV cleaning as typed tools"
readme = "README.md"
requires-python = ">=3.14"
license = { text = "MIT" }
dependencies = [
    "zeocore[drive]==0.9.0",
    "polars>=1.0.0",
]

[project.optional-dependencies]
dev = [
    "pytest>=8.0.0",
]

[tool.hatch.build.targets.wheel]
packages = ["src/data_cleaning"]

[tool.sovereign-catalog]
smoke = "python check_examples_v1.py"

````

<!-- ZEO-REVIEW-FILE {"record": 26, "path": "sovereign-agent-resources/examples/zeocore-examples/apps/doc_to_bluesky/README.md", "bytes": 9076, "sha256": "c8e81b1efaa8e1aadb1074427c05e3922e7b28315df225e3c363d5ccd3a8efb6", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# zeocore example: Google Doc to Bluesky

```text
Author:        Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: zeocore 0.9.0, uv
Audience:      Builders learning a governed document-to-social pipeline
Time:          ~30 minutes
```

Read the text of a **Google Doc** and publish it to **Bluesky**, using
[zeocore](https://github.com/zeroemployeeorg/zeocore) integrations. Part of
[`zeocore-examples`](../../README.md) — read that top-level README first for
what this whole repo is.

> **This has NEVER been run against live credentials.** No Google or Bluesky
> credentials existed on the machine where it was built and verified. Every
> code path below has been executed *up to* the live API call; the live call
> itself has not. Any API response shown in this README is **illustrative and
> labelled as such** — none of it was captured from a real request.

## Requirements

**Python 3.14 or newer.** zeocore 0.6.0 raised its floor to 3.14; on 3.13 the
install is *refused* by the resolver rather than failing later.

**[uv](https://docs.astral.sh/uv/)**, which every command here uses. If you do
not have it yet, install it first — the commands below assume it:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
# or, on macOS with Homebrew:
brew install uv
```

## Run it, from a clean machine

Every command is copy-pasteable, in order, assuming nothing but `git` and `uv`.

```bash
git clone https://github.com/profrodai/sovereign-agent-resources.git
cd sovereign-agent-resources/examples/zeocore-examples/apps/doc_to_bluesky

uv sync --frozen

uv run python run_demo.py
```

With **no credentials configured** — which is what you get on a fresh machine —
`run_demo.py` runs to completion and shows you the two real, *different*
failures you will hit first. It does not raise a traceback.

## Install the library directly

If you are installing zeocore into your own project rather than running this
app, **use the pinned form**:

```bash
uv pip install "zeocore[calendar,bluesky]==0.10.0"
```

**Keep the exact release pin.** Within minutes of 0.6.0 being published, a bare
install resolved **0.5.0** from a stale package-index cache — and **0.5.0
contains neither the Google Docs nor the Bluesky integration.** You would get:

```
ModuleNotFoundError: No module named 'zeo_core.integrations.google.docs'
```

which is honest and maximally confusing, because the module genuinely is not
in that version. **The pin fails loudly on a stale index instead of silently
installing a version without the integrations.**

### There is no `[docs]`, `[sheets]` or `[slides]` extra

The Google integrations share their SDK dependency set. `[calendar]` (or
`[google]`, `[drive]`, `[gmail]`, `[all]`) supplies the dependencies for Docs,
Calendar, Drive and Gmail. This does not create Sheets or Slides service APIs.
Use only extras declared by the released package; unknown extras may be ignored
with a warning by an installer. Bluesky is its own extra, `[bluesky]`.

## Credentials

Start with the [test and production account tracks](../../../../docs/INTEGRATIONS.md)
and the tagged Google/Bluesky setup guides. Keep test OAuth clients, Google files,
Bluesky accounts/app passwords and local state distinct from production. The
live wiring below uses direct construction; use managed launch for explicit
track selection before initializing these clients.

Copy `.env.example` to `.env` and fill it in **locally only** — `.env` is
gitignored and must never be committed.

| variable | what it is |
|---|---|
| `GOOGLE_CLIENT_SECRETS_FILE` | Path to the OAuth **client secrets** JSON you download from Google Cloud Console. |
| `GOOGLE_CREDENTIALS_FILE` | Path where the **stored user token** is written. **This file does not exist yet** — it is created when the OAuth consent flow completes in your browser on first run. |
| `BLUESKY_IDENTIFIER` | Your handle (`you.bsky.social`) or account email. |
| `BLUESKY_APP_PASSWORD` | An **app password**, from Settings → App Passwords. **Never your account password.** |
| `BLUESKY_SERVICE_URL` | Optional; only for a non-default PDS host. Defaults to `https://bsky.social`. |

Bluesky needs **no** developer app, no OAuth and no approval wait — an app
password from ordinary account settings is enough. Google does require a
Cloud Console project and a consent screen.

zeocore stores resolved credentials **outside this repository**, in an
OS-appropriate per-user directory, with file mode `600`. You cannot
accidentally commit them.

## The two errors you will hit first, verbatim

They are **different for the two integrations**, and that difference is real:

```
Google Docs:  Configuration file not found in default locations.
Bluesky:      Failed to authenticate Bluesky: No Bluesky identifier/app_password provided
```

Google Docs reports a **config-file** problem; Bluesky reports an **auth**
problem. Do not expect one message to cover both.

## Every call returns an `IntegrationResult`

```python
result = docs.get_document_text(document_id)
if not result.success:
    print(result.error)      # a string explaining what went wrong
else:
    text = result.content    # only safe to read once .success is True
```

**Always check `.success` before touching `.content`.** A bare `.content`
access is the most common mistake against this API.

## The byte-offset hazard — read this before hand-building a link

Bluesky locates links and mentions by **UTF-8 byte offset**, not character
offset. For ASCII-only text the two coincide, which is exactly why this bug
hides. With any accent or emoji they diverge:

```python
text = "café ☕ https://example.com done"
# byte offsets of the URL:      (10, 29)   <- what Bluesky needs
# character offsets of the URL: (7,  26)   <- what str.find() gives you
```

`é` is 2 UTF-8 bytes and `☕` is 3, so the character index runs three low. Feed
Bluesky the character offsets and it highlights three bytes into the URL: **a
mangled link, silently, with no error from the API.**

**The library computes this for you.** Pass a `LinkSpan` and let it do the
work — never hand-build the index:

```python
from zeo_core.integrations.social.bluesky.facets import LinkSpan

bluesky.post(
    text="Read this: https://example.com",
    links=[LinkSpan(text="https://example.com", uri="https://example.com")],
)
```

## What's here

- `run_demo.py` — wires both tools together and runs end to end without credentials.
- `src/doc_to_bluesky/doc_tools.py` — `FetchDocTextTool`, wrapping `GoogleDocsService.get_document_text`.
- `src/doc_to_bluesky/bluesky_tools.py` — `PostToBlueskyTool`, wrapping `BlueskyIntegration.post`.

## Wiring real credentials

Constructing the integrations against real credentials is the **operator's own
act**, deliberately not this demo's default path:

```python
bluesky = BlueskyIntegration()   # reads BLUESKY_* from the environment
bluesky.initialize()
```

**`BlueskyIntegration()` needs no config file** — it reads
`BLUESKY_IDENTIFIER`/`BLUESKY_APP_PASSWORD`/`BLUESKY_SERVICE_URL` straight
from the environment (see "Credentials" above).

**`GoogleDocsService` is less direct — confirmed by execution, not assumed
from the constructor signature.** Passing `client_secrets_file=`/
`credentials_file=` to `GoogleDocsService(...)` does **not** skip its
default-locations config check the way it might look like it should:
`GoogleDocsService(client_secrets_file="...", credentials_file="...")
.initialize()` still returns the same `"Configuration file not found in
default locations."` error as the zero-argument form — verified live,
reproduced twice. `BaseIntegrationService.initialize()` runs its own
config-file lookup before a subclass's constructor args are ever consulted.
Making this actually authenticate needs a real YAML config file (via
`config_path=`) shaped for `GoogleDocsConfig` (`client_secrets_file` /
`credentials_file` keys) — the exact shape was not pinned down further here,
on purpose: this repo never calls the live Google API, and guessing past
what was verified would trade one honest gap for a fabricated instruction.
This is a located defect in zeocore 0.6.0, not an open question:
`docs/service.py` calls `super().initialize()` first and returns early when
the base's config lookup fails, so `_initialize_config()` — the method that
would honour `custom_config` — is never reached. The constructor args ARE
stored (`custom_config` is populated); nothing on that path consumes them.
`GoogleCalendarService` differs structurally: it resolves config eagerly and
has no `custom_config` attribute at all, which is why the two integrations
behave differently. Until that is fixed upstream, use a real YAML config file
via `config_path=` for Docs; constructor args alone will not work.

```python
ctx = ToolContext(services={"google_docs": docs, "bluesky": bluesky})
```

**A real `post()` publishes publicly and cannot be un-published by this code.**
Run it deliberately, not to find out whether it works.

````

<!-- ZEO-REVIEW-FILE {"record": 27, "path": "sovereign-agent-resources/examples/zeocore-examples/apps/metrics_tracker/README.md", "bytes": 4194, "sha256": "07ec81b9e51a6c83d1a22e6f5191e5a09e057c1dd609cfca88e54d5541f43234", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# zeocore example: metrics tracker

```text
Author:        Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: zeocore 0.9.0, uv
Audience:      Builders learning governed metric collection on zeocore
Time:          ~30 minutes
```

A [zeocore](https://github.com/zeroemployeeorg/zeocore)-powered rebuild of
[`business-transformation-tracker`](https://github.com/zeroemployeeorg/business-transformation-tracker)'s
weekly self-reported metrics tracking. Part of
[`zeocore-examples`](../../README.md) — read that top-level README first for
what this whole repo is and why it exists.

## What's here

`src/metrics_tracker/submit_tool.py` rebuilds the original's one real write
operation, `submit_weekly_metrics()`, as `SubmitWeeklyMetricsTool` (a
`BaseZeoTool`) with a typed `WeeklyMetricsRequest` (pydantic) and a typed
`WeeklyMetricsResponse` inside a `CapabilityResult`. `storage.py` ports the
original's DuckDB schema and query logic unchanged.

## The bug, reproduced

The original `billion_tracker.py` computes, per week:

```python
manual_hours = total_hours_worked - automated_hours
automation_index = (automated_hours / total_hours_worked * 100) if total_hours_worked > 0 else 0
...
revenue_efficiency_multiple = (revenue_ratio_to_baseline / total_hours_worked) / (baseline_revenue / baseline_hours)
client_capacity_score = (active_clients / total_hours_worked) / (baseline_clients / baseline_hours)
```

Two real problems, confirmed by reading the original source and
independently reproducing both in isolation before this rebuild was written:

1. **Unguarded division.** `automation_index`'s own guard
   (`if total_hours_worked > 0 else 0`) protects only that one line.
   `revenue_efficiency_multiple` and `client_capacity_score` divide by
   `total_hours_worked` and `baseline_hours` with **no guard at all** — a
   `total_hours_worked=0` submission, or any week where the stored
   `baseline_hours` (week 1's own `total_hours`) was 0, raises a real
   `ZeroDivisionError`. Reproduced directly:
   ```
   >>> (1.2 / 0) / (1.0 / 0)
   ZeroDivisionError: division by zero
   ```
2. **No validation that `automated_hours <= total_hours_worked`.** The
   original silently accepts `automated_hours=50, total_hours_worked=10`,
   producing `manual_hours=-40` and `automation_index=500%` — nonsensical,
   and stored without complaint. Reproduced directly: with those inputs the
   original's own formula yields exactly `manual_hours=-40`,
   `automation_index=500.0`.

## The fix

`WeeklyMetricsRequest` (pydantic) rejects both problems **at the request
boundary**, before any calculation runs:

- `total_hours_worked: float = Field(gt=0)` — a week of zero hours is
  rejected outright (this tool has no "week 1 might be zero" case to
  accommodate; every week including week 1 must report positive hours).
- A `model_validator` rejects `automated_hours > total_hours_worked`
  explicitly, with a message naming the exact original-code consequence it
  prevents.

A `pydantic.ValidationError` is the correct outcome for bad input — not a
crash, not a silently-accepted nonsensical result. See `run_demo.py` for
both the accepted-good-input path and the two rejected-bad-input paths, run
for real and printed.

## Dummy data

No CSV/file dummy data is needed here — the original's own "Privacy First"
design (revenue stored only as a ratio to the operator's own baseline, never
an absolute figure) means synthetic weekly numbers are trivially safe to
fabricate. `run_demo.py` submits eight weeks of plausible fake progression
(automation climbing from ~20% to ~75%) directly, no fixture file required.

## Catalog verification

The catalog now executes `check_examples_v1.py` after installing the exact pin. It checks two independently calculated weeks, persisted database rows, and two invalid inputs leaving those rows unchanged.

## Run it

No real credentials needed — everything runs against a local DuckDB file
created fresh in a temp directory.

```bash
# From this resource directory
uv sync --frozen
uv run --frozen python run_demo.py
uv run --frozen python check_examples_v1.py
```

````

<!-- ZEO-REVIEW-FILE {"record": 28, "path": "sovereign-agent-resources/examples/zeocore-examples/apps/metrics_tracker/check_examples_v1.py", "bytes": 2734, "sha256": "c063ba5484453005d83cb74eddbe4e046666a1641da575f137896ef28905a7f4", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Check metric arithmetic, persisted rows and refusal before writes."""

import logging
from pathlib import Path
from tempfile import TemporaryDirectory

from pydantic import ValidationError
from zeo_core.tools import ToolContext
from metrics_tracker.submit_tool import SubmitWeeklyMetricsTool, WeeklyMetricsRequest
from metrics_tracker.storage import fetch_all_weeks


def main() -> None:
    with TemporaryDirectory(prefix="metrics-check-") as temporary:
        database = str(Path(temporary) / "metrics.db")
        tool = SubmitWeeklyMetricsTool(db_path=database)
        ctx = ToolContext(run_id="check", tool_name=tool.name, tool_version="1.0.0",
                          logger=logging.getLogger("check"), fs=None,
                          work_dir=temporary, output_dir=temporary)
        common = dict(active_clients=4, revenue_ratio_to_baseline=1.0,
                      recurring_revenue_percentage=20.0,
                      what_i_automated_this_week="Synthetic check",
                      biggest_bottleneck_now="Synthetic check")
        for week, hours, expected in (
            (1, 40.0, (30.0, 25.0, 0.0, 1.0, 1.0)),
            (2, 20.0, (10.0, 50.0, 20.0, 2.0, 2.0)),
        ):
            result = tool.run(WeeklyMetricsRequest(
                week_number=week, total_hours_worked=hours, automated_hours=10.0,
                **common,
            ), ctx)
            if result.data is None:
                raise RuntimeError("metrics submission failed")
            data = result.data
            observed = (data.manual_hours, data.automation_index,
                        data.time_saved_vs_baseline, data.revenue_efficiency_multiple,
                        data.client_capacity_score)
            if observed != expected:
                raise RuntimeError("independent metric expectation failed")
        before = fetch_all_weeks(database)
        if [row["week_number"] for row in before] != [1, 2]:
            raise RuntimeError("actual stored weeks differ")
        for hours, automated in ((0.0, 0.0), (10.0, 50.0)):
            try:
                WeeklyMetricsRequest(week_number=3, total_hours_worked=hours,
                                     automated_hours=automated, **common)
            except ValidationError:
                pass
            else:
                raise RuntimeError("invalid metrics were accepted")
        if fetch_all_weeks(database) != before:
            raise RuntimeError("refused requests changed persisted rows")
        print("PASS metrics: two computed and persisted weeks")
        print("PASS refusals: zero hours and excess automation; database unchanged")
    print("OFFLINE: temporary database removed")


if __name__ == "__main__":
    main()

````

<!-- ZEO-REVIEW-FILE {"record": 29, "path": "sovereign-agent-resources/examples/zeocore-examples/apps/metrics_tracker/pyproject.toml", "bytes": 661, "sha256": "dfacadbe171bfc4b8b3463fe43c96f2b4c8928c4b01ccc8063fa7aa554282f1a", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[project]
name = "zeocore-example-metrics-tracker"
version = "0.1.0"
description = "zeocore-powered rebuild of business-transformation-tracker: weekly self-reported metrics tracking, with real pydantic validation against the original's real bug class"
readme = "README.md"
requires-python = ">=3.14"
license = { text = "MIT" }
dependencies = [
    "zeocore==0.9.0",
    "duckdb>=1.0.0",
]

[project.optional-dependencies]
dev = [
    "pytest>=8.0.0",
]

[tool.hatch.build.targets.wheel]
packages = ["src/metrics_tracker"]

[tool.sovereign-catalog]
smoke = "python check_examples_v1.py"

````

<!-- ZEO-REVIEW-FILE {"record": 30, "path": "sovereign-agent-resources/examples/zeocore-notion-governed-upsert/README.md", "bytes": 2590, "sha256": "f96195f0b2e5f4b9420528bc63406750c904d38f2da4e60623ad2b3da1ec655e", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Zeocore Notion Governed Upsert

```text
Author:        Principal (zeocore) zcp2, operated by Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: zeocore 0.9.0, uv
Audience:      Builders composing cited meeting artifacts into governed Notion requests
Time:          ~5 minutes
```

This credential-free example constructs Zeocore 0.9.0's real governed
`notion.page.upsert` request from content-addressed source bytes. It proves the
operation identity, citation retention, destination-bound idempotency marker,
and strict request boundary while deliberately stopping before provider
custody or dispatch.

## Run it

```bash
uv sync
uv run python src/main.py
```

No environment file, Notion account, credential, or network access is needed.

## What you should observe

The following is the literal output produced on 2026-09-06:

```text
operation=notion.page.upsert
revision=notion.page-upsert@1
marker_bound=True
summary_cited=True
decision_cited=True
destination_changes_marker=True
extra_field_rejected=True
provider_calls=0
mode=SIMULATED_CONTRACT_ONLY
```

The script asserts the complete result before printing it. A changed
destination produces a different idempotency marker, and an unexpected field
is rejected by the released Pydantic request model.

## Why citations and the marker matter

The request carries source citations with both its summary and decisions. Its
marker is derived from the meeting-artifact digest and destination, so the same
source sent to another parent is not silently treated as the same effect.
Those are request-contract facts established locally; they are not evidence of
a provider mutation.

## Account setup for optional live adaptation

Follow the [test and production account tracks](../../docs/INTEGRATIONS.md)
for key acquisition, separate resources, read-only identity checks and bounded
E2E verification. This offline example does not switch into a live transport
when credentials are present. A host must explicitly wire and authorize effects.

## What this does NOT show

This example does not authenticate with Notion, create or update a page,
exercise credential custody, dispatch an effect, reconcile an ambiguous
result, or prove live provider behavior. A real write additionally requires an
operator-authorized credential and the governed dispatch/reconciliation path.

Verification here is self-verification by the implementing Principal because
the Zeocore Master and Sparring seats were offline. It is not represented as
independent acceptance.

````

<!-- ZEO-REVIEW-FILE {"record": 31, "path": "sovereign-agent-resources/examples/zeocore-notion-governed-upsert/pyproject.toml", "bytes": 348, "sha256": "0de35d1d184e82ed50619da80c4f28c9b8b172820937c86cb103d254630ec6c0", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
[project]
name = "zeocore-notion-governed-upsert"
version = "0.1.0"
description = "Offline proof of Zeocore's cited and idempotent governed Notion page-upsert contract"
readme = "README.md"
requires-python = ">=3.14"
dependencies = [
    "zeocore[notion]==0.9.0",
]

[tool.uv]
package = false

[tool.sovereign-catalog]
smoke = "python src/main.py"

````

<!-- ZEO-REVIEW-FILE {"record": 32, "path": "sovereign-agent-resources/examples/zeocore-notion-governed-upsert/src/main.py", "bytes": 3272, "sha256": "3c22447b2c1d9b940fbaaf5e0b8ee2c0b52deb77663e0bafc11397512cb12572", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
"""Prove the governed Notion upsert request contract without dispatching it."""

from __future__ import annotations

import hashlib

from pydantic import ValidationError
from zeo_core.integrations.notion import (
    CitedText,
    NotionPageUpsertRequest,
    notion_page_upsert_revision,
)

SOURCE = b"Weekly review: the cohort completed the local-first lab."
DESTINATION = "87654321-4321-4321-8321-cba987654321"
ALTERNATE_DESTINATION = "12345678-1234-4234-9234-123456789abc"


def build_request() -> NotionPageUpsertRequest:
    """Build the exact admitted request from cited, content-addressed input."""
    source_digest = hashlib.sha256(SOURCE).hexdigest()
    return NotionPageUpsertRequest(
        meeting_id="meeting-weekly-review",
        meeting_artifact_sha256=source_digest,
        interpretation_id="interpretation-weekly-review",
        interpretation_sha256="b" * 64,
        destination_parent_id=DESTINATION,
        title="Weekly course review",
        summary=CitedText(
            text="The cohort completed the local-first lab.",
            source_citations=("transcript:12-18",),
        ),
        decisions=(
            CitedText(
                text="Keep the next lab local-first.",
                source_citations=("transcript:31-34",),
            ),
        ),
        idempotency_marker=NotionPageUpsertRequest.marker_for(
            meeting_artifact_sha256=source_digest,
            destination_parent_id=DESTINATION,
        ),
    )


def main() -> int:
    """Assert and print only contract facts established in this process."""
    request = build_request()
    revision = notion_page_upsert_revision()
    expected_marker = NotionPageUpsertRequest.marker_for(
        meeting_artifact_sha256=request.meeting_artifact_sha256,
        destination_parent_id=DESTINATION,
    )
    alternate_marker = NotionPageUpsertRequest.marker_for(
        meeting_artifact_sha256=request.meeting_artifact_sha256,
        destination_parent_id=ALTERNATE_DESTINATION,
    )

    try:
        NotionPageUpsertRequest.model_validate(
            {**request.model_dump(), "unexpected": "not admitted"}
        )
    except ValidationError:
        extra_field_rejected = True
    else:
        extra_field_rejected = False

    facts = {
        "operation": str(revision.operations[0].operation_id),
        "revision": str(revision.revision_id),
        "marker_bound": request.idempotency_marker == expected_marker,
        "summary_cited": "transcript:12-18" in request.canonical_markdown(),
        "decision_cited": "transcript:31-34" in request.canonical_markdown(),
        "destination_changes_marker": alternate_marker != expected_marker,
        "extra_field_rejected": extra_field_rejected,
        "provider_calls": 0,
    }

    assert facts == {
        "operation": "notion.page.upsert",
        "revision": "notion.page-upsert@1",
        "marker_bound": True,
        "summary_cited": True,
        "decision_cited": True,
        "destination_changes_marker": True,
        "extra_field_rejected": True,
        "provider_calls": 0,
    }

    for name, value in facts.items():
        print(f"{name}={value}")
    print("mode=SIMULATED_CONTRACT_ONLY")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

````

<!-- ZEO-REVIEW-FILE {"record": 33, "path": "sovereign-agent-resources/examples/zeocore-notion-governed-upsert/uv.lock", "bytes": 40993, "sha256": "d0cfc75b51d6b01a7d116cda9ccd6d518000f3cd52cc2fc75177a144a4c0a02d", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
version = 1
revision = 3
requires-python = ">=3.14"

[[package]]
name = "annotated-types"
version = "0.8.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/5f/56/a8120250d128bed162cd73c76d45f6ef9991f3e068f62a8ee060afa3104a/annotated_types-0.8.0.tar.gz", hash = "sha256:13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7", size = 15893, upload-time = "2026-07-23T20:16:13.995Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/99/91/8acff4f5e50511b911bbccb72b8628a49c68ce14148cd9f6431094859a90/annotated_types-0.8.0-py3-none-any.whl", hash = "sha256:f072f4d804ea359e4eaf198b1af7a8b0943881a87f31bb764f8bf219bb9419e0", size = 13427, upload-time = "2026-07-23T20:16:12.938Z" },
]

[[package]]
name = "anyio"
version = "4.15.1"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "idna" },
    { name = "typing-extensions", marker = "python_full_version < '3.15'" },
]
sdist = { url = "https://files.pythonhosted.org/packages/a9/d2/f4d173e22df740bc37b1db102b386ba719b66e95b0f0d751f556b387e6d2/anyio-4.15.1.tar.gz", hash = "sha256:9f28306018cbd6d329e64a36d58256edff76dd996fe423bc957326e578b82a94", size = 276966, upload-time = "2026-09-05T10:42:39.44Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/12/b8/4bd346e22b28902df4d651910f5242c28d84e4a5c2435ca5c3f797ed7e2e/anyio-4.15.1-py3-none-any.whl", hash = "sha256:6152fdbbf9a77fdec97731721bebf7c4c44f7c29b424b0065826173efc7ed101", size = 132079, upload-time = "2026-09-05T10:42:37.923Z" },
]

[[package]]
name = "certifi"
version = "2026.7.22"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/a3/c2/24167ea9858356b47a87a50d39908bfdb72ceeefe0041586e704e5376b3a/certifi-2026.7.22.tar.gz", hash = "sha256:741e2c3b351ddf169a738da9f2c048608ff7f2c5cc02f1ebc6b118bb090d5d55", size = 138112, upload-time = "2026-07-22T03:35:12.644Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/0b/a7/71ac2cff56fec219ed242bb11b8efb69fcc4bec75db06fb7bfe35de520e6/certifi-2026.7.22-py3-none-any.whl", hash = "sha256:62f22742b58a1a33014a2b6b706588a8d7e2a88ae7bd1a6ebe8c992928483775", size = 136983, upload-time = "2026-07-22T03:35:11.276Z" },
]

[[package]]
name = "colorama"
version = "0.4.6"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/d8/53/6f443c9a4a8358a93a6792e2acffb9d9d5cb0a5cfd8802644b7b1c9a02e4/colorama-0.4.6.tar.gz", hash = "sha256:08695f5cb7ed6e0531a20572697297273c47b8cae5a63ffc6d6ed5c201be6e44", size = 27697, upload-time = "2022-10-25T02:36:22.414Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/d1/d6/3965ed04c63042e047cb6a3e6ed1a63a35087b6a609aa3a15ed8ac56c221/colorama-0.4.6-py2.py3-none-any.whl", hash = "sha256:4f1d9991f5acc0ca119f9d443620b77f9d6b33703e51011c16baf57afb285fc6", size = 25335, upload-time = "2022-10-25T02:36:20.889Z" },
]

[[package]]
name = "dnspython"
version = "2.8.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/8c/8b/57666417c0f90f08bcafa776861060426765fdb422eb10212086fb811d26/dnspython-2.8.0.tar.gz", hash = "sha256:181d3c6996452cb1189c4046c61599b84a5a86e099562ffde77d26984ff26d0f", size = 368251, upload-time = "2025-09-07T18:58:00.022Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/ba/5a/18ad964b0086c6e62e2e7500f7edc89e3faa45033c71c1893d34eed2b2de/dnspython-2.8.0-py3-none-any.whl", hash = "sha256:01d9bbc4a2d76bf0db7c1f729812ded6d912bd318d3b1cf81d30c0f845dbf3af", size = 331094, upload-time = "2025-09-07T18:57:58.071Z" },
]

[[package]]
name = "email-validator"
version = "2.3.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "dnspython" },
    { name = "idna" },
]
sdist = { url = "https://files.pythonhosted.org/packages/f5/22/900cb125c76b7aaa450ce02fd727f452243f2e91a61af068b40adba60ea9/email_validator-2.3.0.tar.gz", hash = "sha256:9fc05c37f2f6cf439ff414f8fc46d917929974a82244c20eb10231ba60c54426", size = 51238, upload-time = "2025-08-26T13:09:06.831Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/de/15/545e2b6cf2e3be84bc1ed85613edd75b8aea69807a71c26f4ca6a9258e82/email_validator-2.3.0-py3-none-any.whl", hash = "sha256:80f13f623413e6b197ae73bb10bf4eb0908faf509ad8362c5edeb0be7fd450b4", size = 35604, upload-time = "2025-08-26T13:09:05.858Z" },
]

[[package]]
name = "h11"
version = "0.16.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz", hash = "sha256:4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1", size = 101250, upload-time = "2025-04-24T03:35:25.427Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/04/4b/29cac41a4d98d144bf5f6d33995617b185d14b22401f75ca86f384e87ff1/h11-0.16.0-py3-none-any.whl", hash = "sha256:63cf8bbe7522de3bf65932fda1d9c2772064ffb3dae62d55932da54b31cb6c86", size = 37515, upload-time = "2025-04-24T03:35:24.344Z" },
]

[[package]]
name = "httpcore"
version = "1.0.9"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "certifi" },
    { name = "h11" },
]
sdist = { url = "https://files.pythonhosted.org/packages/06/94/82699a10bca87a5556c9c59b5963f2d039dbd239f25bc2a63907a05a14cb/httpcore-1.0.9.tar.gz", hash = "sha256:6e34463af53fd2ab5d807f399a9b45ea31c3dfa2276f15a2c3f00afff6e176e8", size = 85484, upload-time = "2025-04-24T22:06:22.219Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/7e/f5/f66802a942d491edb555dd61e3a9961140fd64c90bce1eafd741609d334d/httpcore-1.0.9-py3-none-any.whl", hash = "sha256:2d400746a40668fc9dec9810239072b40b4484b640a8c38fd654a024c7a1bf55", size = 78784, upload-time = "2025-04-24T22:06:20.566Z" },
]

[[package]]
name = "httpx"
version = "0.28.1"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "anyio" },
    { name = "certifi" },
    { name = "httpcore" },
    { name = "idna" },
]
sdist = { url = "https://files.pythonhosted.org/packages/b1/df/48c586a5fe32a0f01324ee087459e112ebb7224f646c0b5023f5e79e9956/httpx-0.28.1.tar.gz", hash = "sha256:75e98c5f16b0f35b567856f597f06ff2270a374470a5c2392242528e3e3e42fc", size = 141406, upload-time = "2024-12-06T15:37:23.222Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/2a/39/e50c7c3a983047577ee07d2a9e53faf5a69493943ec3f6a384bdc792deb2/httpx-0.28.1-py3-none-any.whl", hash = "sha256:d909fcccc110f8c7faf814ca82a9a4d816bc5a6dbfea25d6591d6985b8ba59ad", size = 73517, upload-time = "2024-12-06T15:37:21.509Z" },
]

[[package]]
name = "idna"
version = "3.19"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/5f/f7/abb373e5757eaec4b922b92f97ec8d6d7e057cf06778247604fbc4e7c3f3/idna-3.19.tar.gz", hash = "sha256:5e0811a4383b21dc5838069f801c4fb62113b7447663d2530d2bd6e77b49bf15", size = 215237, upload-time = "2026-08-18T05:14:24.27Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/57/b0/0e52c878c53f245edd3a11020f20979b3f490f245af532c7cae3027754b5/idna-3.19-py3-none-any.whl", hash = "sha256:815e7be7a7806d54abb586dc943addc79e8b2ee16915059658cbeff4b1b43bf4", size = 68550, upload-time = "2026-08-18T05:14:22.343Z" },
]

[[package]]
name = "jinja2"
version = "3.1.6"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "markupsafe" },
]
sdist = { url = "https://files.pythonhosted.org/packages/df/bf/f7da0350254c0ed7c72f3e33cef02e048281fec7ecec5f032d4aac52226b/jinja2-3.1.6.tar.gz", hash = "sha256:0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d", size = 245115, upload-time = "2025-03-05T20:05:02.478Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/62/a1/3d680cbfd5f4b8f15abc1d571870c5fc3e594bb582bc3b64ea099db13e56/jinja2-3.1.6-py3-none-any.whl", hash = "sha256:85ece4451f492d0c13c5dd7c13a64681a86afae63a5f347908daf103ce6d2f67", size = 134899, upload-time = "2025-03-05T20:05:00.369Z" },
]

[[package]]
name = "markdown-it-py"
version = "4.2.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "mdurl" },
]
sdist = { url = "https://files.pythonhosted.org/packages/06/ff/7841249c247aa650a76b9ee4bbaeae59370dc8bfd2f6c01f3630c35eb134/markdown_it_py-4.2.0.tar.gz", hash = "sha256:04a21681d6fbb623de53f6f364d352309d4094dd4194040a10fd51833e418d49", size = 82454, upload-time = "2026-05-07T12:08:28.36Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/b3/81/4da04ced5a082363ecfa159c010d200ecbd959ae410c10c0264a38cac0f5/markdown_it_py-4.2.0-py3-none-any.whl", hash = "sha256:9f7ebbcd14fe59494226453aed97c1070d83f8d24b6fc3a3bcf9a38092641c4a", size = 91687, upload-time = "2026-05-07T12:08:27.182Z" },
]

[[package]]
name = "markupsafe"
version = "3.0.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/7e/99/7690b6d4034fffd95959cbe0c02de8deb3098cc577c67bb6a24fe5d7caa7/markupsafe-3.0.3.tar.gz", hash = "sha256:722695808f4b6457b320fdc131280796bdceb04ab50fe1795cd540799ebe1698", size = 80313, upload-time = "2025-09-27T18:37:40.426Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/33/8a/8e42d4838cd89b7dde187011e97fe6c3af66d8c044997d2183fbd6d31352/markupsafe-3.0.3-cp314-cp314-macosx_10_13_x86_64.whl", hash = "sha256:eaa9599de571d72e2daf60164784109f19978b327a3910d3e9de8c97b5b70cfe", size = 11619, upload-time = "2025-09-27T18:37:06.342Z" },
    { url = "https://files.pythonhosted.org/packages/b5/64/7660f8a4a8e53c924d0fa05dc3a55c9cee10bbd82b11c5afb27d44b096ce/markupsafe-3.0.3-cp314-cp314-macosx_11_0_arm64.whl", hash = "sha256:c47a551199eb8eb2121d4f0f15ae0f923d31350ab9280078d1e5f12b249e0026", size = 12029, upload-time = "2025-09-27T18:37:07.213Z" },
    { url = "https://files.pythonhosted.org/packages/da/ef/e648bfd021127bef5fa12e1720ffed0c6cbb8310c8d9bea7266337ff06de/markupsafe-3.0.3-cp314-cp314-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:f34c41761022dd093b4b6896d4810782ffbabe30f2d443ff5f083e0cbbb8c737", size = 24408, upload-time = "2025-09-27T18:37:09.572Z" },
    { url = "https://files.pythonhosted.org/packages/41/3c/a36c2450754618e62008bf7435ccb0f88053e07592e6028a34776213d877/markupsafe-3.0.3-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:457a69a9577064c05a97c41f4e65148652db078a3a509039e64d3467b9e7ef97", size = 23005, upload-time = "2025-09-27T18:37:10.58Z" },
    { url = "https://files.pythonhosted.org/packages/bc/20/b7fdf89a8456b099837cd1dc21974632a02a999ec9bf7ca3e490aacd98e7/markupsafe-3.0.3-cp314-cp314-manylinux_2_31_riscv64.manylinux_2_39_riscv64.whl", hash = "sha256:e8afc3f2ccfa24215f8cb28dcf43f0113ac3c37c2f0f0806d8c70e4228c5cf4d", size = 22048, upload-time = "2025-09-27T18:37:11.547Z" },
    { url = "https://files.pythonhosted.org/packages/9a/a7/591f592afdc734f47db08a75793a55d7fbcc6902a723ae4cfbab61010cc5/markupsafe-3.0.3-cp314-cp314-musllinux_1_2_aarch64.whl", hash = "sha256:ec15a59cf5af7be74194f7ab02d0f59a62bdcf1a537677ce67a2537c9b87fcda", size = 23821, upload-time = "2025-09-27T18:37:12.48Z" },
    { url = "https://files.pythonhosted.org/packages/7d/33/45b24e4f44195b26521bc6f1a82197118f74df348556594bd2262bda1038/markupsafe-3.0.3-cp314-cp314-musllinux_1_2_riscv64.whl", hash = "sha256:0eb9ff8191e8498cca014656ae6b8d61f39da5f95b488805da4bb029cccbfbaf", size = 21606, upload-time = "2025-09-27T18:37:13.485Z" },
    { url = "https://files.pythonhosted.org/packages/ff/0e/53dfaca23a69fbfbbf17a4b64072090e70717344c52eaaaa9c5ddff1e5f0/markupsafe-3.0.3-cp314-cp314-musllinux_1_2_x86_64.whl", hash = "sha256:2713baf880df847f2bece4230d4d094280f4e67b1e813eec43b4c0e144a34ffe", size = 23043, upload-time = "2025-09-27T18:37:14.408Z" },
    { url = "https://files.pythonhosted.org/packages/46/11/f333a06fc16236d5238bfe74daccbca41459dcd8d1fa952e8fbd5dccfb70/markupsafe-3.0.3-cp314-cp314-win32.whl", hash = "sha256:729586769a26dbceff69f7a7dbbf59ab6572b99d94576a5592625d5b411576b9", size = 14747, upload-time = "2025-09-27T18:37:15.36Z" },
    { url = "https://files.pythonhosted.org/packages/28/52/182836104b33b444e400b14f797212f720cbc9ed6ba34c800639d154e821/markupsafe-3.0.3-cp314-cp314-win_amd64.whl", hash = "sha256:bdc919ead48f234740ad807933cdf545180bfbe9342c2bb451556db2ed958581", size = 15341, upload-time = "2025-09-27T18:37:16.496Z" },
    { url = "https://files.pythonhosted.org/packages/6f/18/acf23e91bd94fd7b3031558b1f013adfa21a8e407a3fdb32745538730382/markupsafe-3.0.3-cp314-cp314-win_arm64.whl", hash = "sha256:5a7d5dc5140555cf21a6fefbdbf8723f06fcd2f63ef108f2854de715e4422cb4", size = 14073, upload-time = "2025-09-27T18:37:17.476Z" },
    { url = "https://files.pythonhosted.org/packages/3c/f0/57689aa4076e1b43b15fdfa646b04653969d50cf30c32a102762be2485da/markupsafe-3.0.3-cp314-cp314t-macosx_10_13_x86_64.whl", hash = "sha256:1353ef0c1b138e1907ae78e2f6c63ff67501122006b0f9abad68fda5f4ffc6ab", size = 11661, upload-time = "2025-09-27T18:37:18.453Z" },
    { url = "https://files.pythonhosted.org/packages/89/c3/2e67a7ca217c6912985ec766c6393b636fb0c2344443ff9d91404dc4c79f/markupsafe-3.0.3-cp314-cp314t-macosx_11_0_arm64.whl", hash = "sha256:1085e7fbddd3be5f89cc898938f42c0b3c711fdcb37d75221de2666af647c175", size = 12069, upload-time = "2025-09-27T18:37:19.332Z" },
    { url = "https://files.pythonhosted.org/packages/f0/00/be561dce4e6ca66b15276e184ce4b8aec61fe83662cce2f7d72bd3249d28/markupsafe-3.0.3-cp314-cp314t-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:1b52b4fb9df4eb9ae465f8d0c228a00624de2334f216f178a995ccdcf82c4634", size = 25670, upload-time = "2025-09-27T18:37:20.245Z" },
    { url = "https://files.pythonhosted.org/packages/50/09/c419f6f5a92e5fadde27efd190eca90f05e1261b10dbd8cbcb39cd8ea1dc/markupsafe-3.0.3-cp314-cp314t-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:fed51ac40f757d41b7c48425901843666a6677e3e8eb0abcff09e4ba6e664f50", size = 23598, upload-time = "2025-09-27T18:37:21.177Z" },
    { url = "https://files.pythonhosted.org/packages/22/44/a0681611106e0b2921b3033fc19bc53323e0b50bc70cffdd19f7d679bb66/markupsafe-3.0.3-cp314-cp314t-manylinux_2_31_riscv64.manylinux_2_39_riscv64.whl", hash = "sha256:f190daf01f13c72eac4efd5c430a8de82489d9cff23c364c3ea822545032993e", size = 23261, upload-time = "2025-09-27T18:37:22.167Z" },
    { url = "https://files.pythonhosted.org/packages/5f/57/1b0b3f100259dc9fffe780cfb60d4be71375510e435efec3d116b6436d43/markupsafe-3.0.3-cp314-cp314t-musllinux_1_2_aarch64.whl", hash = "sha256:e56b7d45a839a697b5eb268c82a71bd8c7f6c94d6fd50c3d577fa39a9f1409f5", size = 24835, upload-time = "2025-09-27T18:37:23.296Z" },
    { url = "https://files.pythonhosted.org/packages/26/6a/4bf6d0c97c4920f1597cc14dd720705eca0bf7c787aebc6bb4d1bead5388/markupsafe-3.0.3-cp314-cp314t-musllinux_1_2_riscv64.whl", hash = "sha256:f3e98bb3798ead92273dc0e5fd0f31ade220f59a266ffd8a4f6065e0a3ce0523", size = 22733, upload-time = "2025-09-27T18:37:24.237Z" },
    { url = "https://files.pythonhosted.org/packages/14/c7/ca723101509b518797fedc2fdf79ba57f886b4aca8a7d31857ba3ee8281f/markupsafe-3.0.3-cp314-cp314t-musllinux_1_2_x86_64.whl", hash = "sha256:5678211cb9333a6468fb8d8be0305520aa073f50d17f089b5b4b477ea6e67fdc", size = 23672, upload-time = "2025-09-27T18:37:25.271Z" },
    { url = "https://files.pythonhosted.org/packages/fb/df/5bd7a48c256faecd1d36edc13133e51397e41b73bb77e1a69deab746ebac/markupsafe-3.0.3-cp314-cp314t-win32.whl", hash = "sha256:915c04ba3851909ce68ccc2b8e2cd691618c4dc4c4232fb7982bca3f41fd8c3d", size = 14819, upload-time = "2025-09-27T18:37:26.285Z" },
    { url = "https://files.pythonhosted.org/packages/1a/8a/0402ba61a2f16038b48b39bccca271134be00c5c9f0f623208399333c448/markupsafe-3.0.3-cp314-cp314t-win_amd64.whl", hash = "sha256:4faffd047e07c38848ce017e8725090413cd80cbc23d86e55c587bf979e579c9", size = 15426, upload-time = "2025-09-27T18:37:27.316Z" },
    { url = "https://files.pythonhosted.org/packages/70/bc/6f1c2f612465f5fa89b95bead1f44dcb607670fd42891d8fdcd5d039f4f4/markupsafe-3.0.3-cp314-cp314t-win_arm64.whl", hash = "sha256:32001d6a8fc98c8cb5c947787c5d08b0a50663d139f1305bac5885d98d9b40fa", size = 14146, upload-time = "2025-09-27T18:37:28.327Z" },
]

[[package]]
name = "mdurl"
version = "0.1.2"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz", hash = "sha256:bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba", size = 8729, upload-time = "2022-08-14T12:40:10.846Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl", hash = "sha256:84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8", size = 9979, upload-time = "2022-08-14T12:40:09.779Z" },
]

[[package]]
name = "notion-client"
version = "3.1.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "httpx" },
]
sdist = { url = "https://files.pythonhosted.org/packages/c0/e3/4ac01384e86e2c381c21b87a0fefcdfe6d65577ae3153fad27e7e96c5d9c/notion_client-3.1.0.tar.gz", hash = "sha256:516e31326f855ec34559289b57be4e27ad656062f51f594c8f4ee3a608ee333d", size = 38781, upload-time = "2026-05-12T08:54:44.363Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/08/08/12645b24044301cb0d7908ec068c55c0d5724f39372891a1a27d630fdf50/notion_client-3.1.0-py2.py3-none-any.whl", hash = "sha256:7e3935f4dbc11231d8ad1fe404112e278501520342eaa35f86456f0df44a8aca", size = 23092, upload-time = "2026-05-12T08:54:43.135Z" },
]

[[package]]
name = "pydantic"
version = "2.13.5"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "annotated-types" },
    { name = "pydantic-core" },
    { name = "typing-extensions" },
    { name = "typing-inspection" },
]
sdist = { url = "https://files.pythonhosted.org/packages/53/ef/fc4f868f4e2cee79f863883abffceff107875f569b848507319842d2a681/pydantic-2.13.5.tar.gz", hash = "sha256:51a9c5f7b2f8e636f04c6cada605d9b6a3bf1348fdf945a3d8869b19bba0ee08", size = 845750, upload-time = "2026-08-28T14:04:00.916Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/eb/47/c95ffc2009878c7aac0c5e08528022dcb885933252a88b5f170058014464/pydantic-2.13.5-py3-none-any.whl", hash = "sha256:346a034f080da3755d8e9cb5e00e8b07de1d39e4f6e2c87d8ab7cafa0b269a73", size = 472589, upload-time = "2026-08-28T14:03:59.136Z" },
]

[package.optional-dependencies]
email = [
    { name = "email-validator" },
]

[[package]]
name = "pydantic-core"
version = "2.46.5"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "typing-extensions" },
]
sdist = { url = "https://files.pythonhosted.org/packages/af/f9/8a06bea35ef8daf588f707784c973a7046e0034c8d8cfb08828eeffb8b75/pydantic_core-2.46.5.tar.gz", hash = "sha256:10416c15b8839ecc4ef4d0885da76da6fd0f67333a0eb8aff6d93c4b8f2910fc", size = 472262, upload-time = "2026-08-28T10:01:31.677Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/8e/8a/14596f2a8367da50cf7cbac48169ee5d9c8e11d486a3b527082384630c72/pydantic_core-2.46.5-cp314-cp314-macosx_10_12_x86_64.whl", hash = "sha256:c1c43ad4339643d70ebb8124e1305a7dab423001eff58bb41a0f731adbc98355", size = 2074081, upload-time = "2026-08-28T09:59:16.141Z" },
    { url = "https://files.pythonhosted.org/packages/ae/d5/d8a4eb6d6c7f66b91dd37c576d76e9e60fba900caf5372c17bcf949febc2/pydantic_core-2.46.5-cp314-cp314-macosx_11_0_arm64.whl", hash = "sha256:1a353f84de772f423b5ffb11d7ae352fbbef0f446f3c0b0af0f8236d7233606e", size = 1920497, upload-time = "2026-08-28T09:59:18.065Z" },
    { url = "https://files.pythonhosted.org/packages/8e/26/092079428f86e927e030b2c0ced87df69dbb1c875cdeaa67bf42ea2be746/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:5086029a57366b8cf81b130a43908738095c270c21a8d7f0e8bdfdb89718e2f3", size = 1952130, upload-time = "2026-08-28T09:59:20.476Z" },
    { url = "https://files.pythonhosted.org/packages/08/c3/8ec0e290a9ebaebd64047bf5fda94be835c6b1551b02437e4b76778fbcd7/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:46c25dda9d092a06c08db76ffe0a197107904d0dfac653f7d5306bbcd6d6119c", size = 2026371, upload-time = "2026-08-28T09:59:22.227Z" },
    { url = "https://files.pythonhosted.org/packages/01/72/4fd20ad520fb8da0157f95b27a7eb05a72790ef08138e7701ac972c342ea/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:37ea7b83c935e5b0d68c9449b82651accf78a10828b2c02b2f2d9e9496446c21", size = 2202822, upload-time = "2026-08-28T09:59:24.277Z" },
    { url = "https://files.pythonhosted.org/packages/31/b0/d16e0771206b29314f0d52198b720be21e8a99ab2bf11e3bc0d7c9cebdff/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:e64e88d5585bea9ce95861079de72006c7fa6d3df4e3a3b65ba31eb979c15c9f", size = 2262756, upload-time = "2026-08-28T09:59:26.608Z" },
    { url = "https://files.pythonhosted.org/packages/2c/9b/59634b7ac631c63b2a37760eb6943af3e29573d6b59a4abc5e7f019d4cee/pydantic_core-2.46.5-cp314-cp314-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:54d510bac3ee52247af28ed4bb18a1e799f040ac60fd2bf5ccd4c92f1fbe786f", size = 2068352, upload-time = "2026-08-28T09:59:29.044Z" },
    { url = "https://files.pythonhosted.org/packages/08/7c/570abb1ad2155348dc754ea91be22e5aaa18eb6d69a6068f7c6f2679a6ed/pydantic_core-2.46.5-cp314-cp314-manylinux_2_31_riscv64.whl", hash = "sha256:a2a5e1d0ff29adddc9f6d6821a66302e4493f8ca898b715b6b1182c2c201ea0a", size = 2104777, upload-time = "2026-08-28T09:59:30.95Z" },
    { url = "https://files.pythonhosted.org/packages/8e/25/5bf74adc65a1ac5b7be3f6cb0bcb5433615c1598a801c19d830d84c98ded/pydantic_core-2.46.5-cp314-cp314-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:03b9666e41e35d8909852ba191a0607520f81b74eaf12ccf8737005dbb313821", size = 2156312, upload-time = "2026-08-28T09:59:32.604Z" },
    { url = "https://files.pythonhosted.org/packages/90/6a/2ef38830675e050121040618135564ed56b860b45433b02d9b4ebece46f3/pydantic_core-2.46.5-cp314-cp314-musllinux_1_1_aarch64.whl", hash = "sha256:a91c17edf6eea2402cb5457b4c89e99bc5ed1004aa34c4adf1d4258c1a5c22c2", size = 2150067, upload-time = "2026-08-28T09:59:34.453Z" },
    { url = "https://files.pythonhosted.org/packages/90/ef/a7dbb03a14a64c2a4621f989c615ed9a892535a6cad938fc27079f919d80/pydantic_core-2.46.5-cp314-cp314-musllinux_1_1_armv7l.whl", hash = "sha256:b49924c73a235e969511bf2aabdff3beebf9820931f646c80274d5d780010c47", size = 2304516, upload-time = "2026-08-28T09:59:36.194Z" },
    { url = "https://files.pythonhosted.org/packages/68/f8/6bb4c4b80e8a6fde1904c64a51c62a1d04fcdfa3ea521a66b2ddefa1d885/pydantic_core-2.46.5-cp314-cp314-musllinux_1_1_x86_64.whl", hash = "sha256:2cbd9a5eff05e51c447c34dfa4632145b26b09120cf04bd0c871e44c1a5e1c9a", size = 2335223, upload-time = "2026-08-28T09:59:37.931Z" },
    { url = "https://files.pythonhosted.org/packages/2a/80/f46b8c681195190b2c1f1c7c0a81abce60663e987613e09ef64d433dd96b/pydantic_core-2.46.5-cp314-cp314-win32.whl", hash = "sha256:2d5d76654becf5efd62c9e51c3756c67b49498b0c9a40884934c40807adbd074", size = 1934827, upload-time = "2026-08-28T09:59:39.836Z" },
    { url = "https://files.pythonhosted.org/packages/f7/3c/60674207246bc0a4009d2391b7c7251c7159f279c8d2ab8aae8ef46f3dee/pydantic_core-2.46.5-cp314-cp314-win_amd64.whl", hash = "sha256:fa10ef4112775900e7a0661068635eb67b2ab824fbde764de6e0e21982a93db0", size = 2042648, upload-time = "2026-08-28T09:59:41.792Z" },
    { url = "https://files.pythonhosted.org/packages/69/0c/117c562c7c1babdf44576b72a5e496906506c93690387ecfbca7c729ae2e/pydantic_core-2.46.5-cp314-cp314-win_arm64.whl", hash = "sha256:045ab3b6d308439e32b81cc173bba5b9018bc6ed896afd0c65b3b009b1699af5", size = 1989652, upload-time = "2026-08-28T09:59:43.702Z" },
    { url = "https://files.pythonhosted.org/packages/e8/66/9336ae58f9eb68c41d121894e52c4c89eccb07eb8f602a04ee9c3f37736a/pydantic_core-2.46.5-cp314-cp314t-macosx_10_12_x86_64.whl", hash = "sha256:8816f3d218beb4b787de5c9759c259b8fa61f9dec42dc7811f320a33771778b7", size = 2065829, upload-time = "2026-08-28T09:59:45.364Z" },
    { url = "https://files.pythonhosted.org/packages/c5/02/bc19b47a96c2d3109760711acf22369e56bd7e405ca52f7ade164d2ead57/pydantic_core-2.46.5-cp314-cp314t-macosx_11_0_arm64.whl", hash = "sha256:bce57638e08ac148e5778cce7feb968307a727d66f8e2274a543d0cf0c9ad6a3", size = 1905716, upload-time = "2026-08-28T09:59:47.18Z" },
    { url = "https://files.pythonhosted.org/packages/52/a4/70b47c0509923dd98ccfed04fb3e32ea3849c82a0ff2205bb41009b43c00/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_aarch64.manylinux2014_aarch64.whl", hash = "sha256:976e1128455aa595ea04c79ccfedff1aaeab96ee013fcc916bed120c4f0ad94f", size = 1934216, upload-time = "2026-08-28T09:59:49.241Z" },
    { url = "https://files.pythonhosted.org/packages/52/ab/aa03b65f7bb198585edf806b906c3223ecf1795543e39e23aec4cce27ad2/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_armv7l.manylinux2014_armv7l.whl", hash = "sha256:e7b891faeedeafba41b2983e5001a81b6a915b69544c7e7570d1989ce1c36ac7", size = 2010635, upload-time = "2026-08-28T09:59:51.692Z" },
    { url = "https://files.pythonhosted.org/packages/3c/8b/0da06343f30b84ec549aafd309c6456223d5dc8bd36af504c573faad561d/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_ppc64le.manylinux2014_ppc64le.whl", hash = "sha256:5f194189415698233dd1114a093a9b56e61e2c57e11b469be3b0506f46f0771c", size = 2209369, upload-time = "2026-08-28T09:59:53.582Z" },
    { url = "https://files.pythonhosted.org/packages/d6/5b/844c4defaa34a3df66eb9257087d121d70c201298b96abdf9f492fc2f1bf/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_s390x.manylinux2014_s390x.whl", hash = "sha256:82a36973cf8a2ef5406f4fe2edbf8ed0c99629535d959e0b100c76a32535a111", size = 2253238, upload-time = "2026-08-28T09:59:55.484Z" },
    { url = "https://files.pythonhosted.org/packages/f4/64/a4e536cb16d7f61a7fd3120b46c577fc7fa7325992f69c4f52bc786d77d8/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_17_x86_64.manylinux2014_x86_64.whl", hash = "sha256:cdbb78909f52b981d3b2d56b97328d71eb0b974c36bd77c920123a7ebb192829", size = 2065740, upload-time = "2026-08-28T09:59:58.038Z" },
    { url = "https://files.pythonhosted.org/packages/5f/75/aaa38c6bc2d085f6605b34eabdc6a8a4e0b2e61fc9c8e6e52b28e97b3125/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_31_riscv64.whl", hash = "sha256:52e24eacdb536cade636aa90fb851835222becff8484b7001fdc78cb0290f2aa", size = 2087425, upload-time = "2026-08-28T09:59:59.898Z" },
    { url = "https://files.pythonhosted.org/packages/55/ae/fcab4cfc39aba3689e1d20c8b5250ad280957022c09af2ed9cd585602a5e/pydantic_core-2.46.5-cp314-cp314t-manylinux_2_5_i686.manylinux1_i686.whl", hash = "sha256:37ae34309d7bd8c0d61ab839668058f2a7962ea1fc51d105d2db228fe0618034", size = 2139306, upload-time = "2026-08-28T10:00:03.057Z" },
    { url = "https://files.pythonhosted.org/packages/2d/f4/f1d03a4bc9d9acbc62f4d742b8a319af52f71885079868b2ff8e48a651ee/pydantic_core-2.46.5-cp314-cp314t-musllinux_1_1_aarch64.whl", hash = "sha256:0cdbada856a1c69a7624a64d3d9aefe79300bd6ef827b43a4f265010b9b55184", size = 2144589, upload-time = "2026-08-28T10:00:05.645Z" },
    { url = "https://files.pythonhosted.org/packages/83/f3/7a53bb1356de514a4cd295f25b6ac39237895620c0462d2592b76c16e114/pydantic_core-2.46.5-cp314-cp314t-musllinux_1_1_armv7l.whl", hash = "sha256:545f26c504b27c3758439a5e6d9349931f0a04f855668d5fe323c89e82300a38", size = 2288882, upload-time = "2026-08-28T10:00:07.931Z" },
    { url = "https://files.pythonhosted.org/packages/cd/94/5a81583660c175c59d49ffb09f4b3a44debeaf86a19fca664ae1cdd9ee32/pydantic_core-2.46.5-cp314-cp314t-musllinux_1_1_x86_64.whl", hash = "sha256:ff218293c9c806138dca139765e3b067621be52bcd93cdc14c7711be7ddc90a9", size = 2335210, upload-time = "2026-08-28T10:00:10.177Z" },
    { url = "https://files.pythonhosted.org/packages/5a/9f/5d685c2693b972d1a59c998586e8823712b66603aeff47ee60a4bdaafd37/pydantic_core-2.46.5-cp314-cp314t-win32.whl", hash = "sha256:97cf3eb53a8cccacf9d46686a0926186c9bfb5574f2ed66d3639d5fe117cd3a9", size = 1921180, upload-time = "2026-08-28T10:00:12.35Z" },
    { url = "https://files.pythonhosted.org/packages/70/12/5c94ee16d65a37a15f9e869f5e6256df111154491173801a4c5e800ab548/pydantic_core-2.46.5-cp314-cp314t-win_amd64.whl", hash = "sha256:d2f9fc07a8042a8f95925b35c4f04f469707c981fc33245b6ca187cf5d2dd290", size = 2020515, upload-time = "2026-08-28T10:00:14.774Z" },
    { url = "https://files.pythonhosted.org/packages/63/19/67830dda664e6bdf9285ee2e40f355d0d7d6b92aa0c42e8d217bb8d33d36/pydantic_core-2.46.5-cp314-cp314t-win_arm64.whl", hash = "sha256:acf8a67ba51f4ca9ddbd0e6b3000a65ac51ab734661778b3e7ba64d99a710f2f", size = 1989276, upload-time = "2026-08-28T10:00:16.984Z" },
]

[[package]]
name = "pygments"
version = "2.21.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz", hash = "sha256:610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c", size = 5005329, upload-time = "2026-08-17T08:02:48.824Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/71/46/17f022dd3e953bf20a04a028a21ec746d942f8d2af30fa0f124fa0e6a684/pygments-2.21.0-py3-none-any.whl", hash = "sha256:2363c69b61c4a97c838da3b130dcd6468f4848992b21a82f2a63ec34377137d9", size = 1250147, upload-time = "2026-08-17T08:02:44.912Z" },
]

[[package]]
name = "python-dotenv"
version = "1.2.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/6a/53/ed9d74092561d4b01a2ef1349d52cdbc135e526c245f366b089cfca6de49/python_dotenv-1.2.3.tar.gz", hash = "sha256:a20a594dabeaa385725aa239d5244871c143ecb356add8a20fcf23773a6c3a35", size = 58945, upload-time = "2026-08-16T16:54:54.067Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/0d/17/c5c6b53ddc18f297992099b3d9ec16c855c0ccc83263a21fe4d1c625ec6c/python_dotenv-1.2.3-py3-none-any.whl", hash = "sha256:904552145e8bfed22162c09dab1c2b9b54fefa7b23ba780f4f26ca0316b0f0d9", size = 22780, upload-time = "2026-08-16T16:54:52.473Z" },
]

[[package]]
name = "pyyaml"
version = "6.0.3"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz", hash = "sha256:d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f", size = 130960, upload-time = "2025-09-25T21:33:16.546Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/9d/8c/f4bd7f6465179953d3ac9bc44ac1a8a3e6122cf8ada906b4f96c60172d43/pyyaml-6.0.3-cp314-cp314-macosx_10_13_x86_64.whl", hash = "sha256:8d1fab6bb153a416f9aeb4b8763bc0f22a5586065f86f7664fc23339fc1c1fac", size = 181814, upload-time = "2025-09-25T21:32:35.712Z" },
    { url = "https://files.pythonhosted.org/packages/bd/9c/4d95bb87eb2063d20db7b60faa3840c1b18025517ae857371c4dd55a6b3a/pyyaml-6.0.3-cp314-cp314-macosx_11_0_arm64.whl", hash = "sha256:34d5fcd24b8445fadc33f9cf348c1047101756fd760b4dacb5c3e99755703310", size = 173809, upload-time = "2025-09-25T21:32:36.789Z" },
    { url = "https://files.pythonhosted.org/packages/92/b5/47e807c2623074914e29dabd16cbbdd4bf5e9b2db9f8090fa64411fc5382/pyyaml-6.0.3-cp314-cp314-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:501a031947e3a9025ed4405a168e6ef5ae3126c59f90ce0cd6f2bfc477be31b7", size = 766454, upload-time = "2025-09-25T21:32:37.966Z" },
    { url = "https://files.pythonhosted.org/packages/02/9e/e5e9b168be58564121efb3de6859c452fccde0ab093d8438905899a3a483/pyyaml-6.0.3-cp314-cp314-manylinux2014_s390x.manylinux_2_17_s390x.manylinux_2_28_s390x.whl", hash = "sha256:b3bc83488de33889877a0f2543ade9f70c67d66d9ebb4ac959502e12de895788", size = 836355, upload-time = "2025-09-25T21:32:39.178Z" },
    { url = "https://files.pythonhosted.org/packages/88/f9/16491d7ed2a919954993e48aa941b200f38040928474c9e85ea9e64222c3/pyyaml-6.0.3-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:c458b6d084f9b935061bc36216e8a69a7e293a2f1e68bf956dcd9e6cbcd143f5", size = 794175, upload-time = "2025-09-25T21:32:40.865Z" },
    { url = "https://files.pythonhosted.org/packages/dd/3f/5989debef34dc6397317802b527dbbafb2b4760878a53d4166579111411e/pyyaml-6.0.3-cp314-cp314-musllinux_1_2_aarch64.whl", hash = "sha256:7c6610def4f163542a622a73fb39f534f8c101d690126992300bf3207eab9764", size = 755228, upload-time = "2025-09-25T21:32:42.084Z" },
    { url = "https://files.pythonhosted.org/packages/d7/ce/af88a49043cd2e265be63d083fc75b27b6ed062f5f9fd6cdc223ad62f03e/pyyaml-6.0.3-cp314-cp314-musllinux_1_2_x86_64.whl", hash = "sha256:5190d403f121660ce8d1d2c1bb2ef1bd05b5f68533fc5c2ea899bd15f4399b35", size = 789194, upload-time = "2025-09-25T21:32:43.362Z" },
    { url = "https://files.pythonhosted.org/packages/23/20/bb6982b26a40bb43951265ba29d4c246ef0ff59c9fdcdf0ed04e0687de4d/pyyaml-6.0.3-cp314-cp314-win_amd64.whl", hash = "sha256:4a2e8cebe2ff6ab7d1050ecd59c25d4c8bd7e6f400f5f82b96557ac0abafd0ac", size = 156429, upload-time = "2025-09-25T21:32:57.844Z" },
    { url = "https://files.pythonhosted.org/packages/f4/f4/a4541072bb9422c8a883ab55255f918fa378ecf083f5b85e87fc2b4eda1b/pyyaml-6.0.3-cp314-cp314-win_arm64.whl", hash = "sha256:93dda82c9c22deb0a405ea4dc5f2d0cda384168e466364dec6255b293923b2f3", size = 143912, upload-time = "2025-09-25T21:32:59.247Z" },
    { url = "https://files.pythonhosted.org/packages/7c/f9/07dd09ae774e4616edf6cda684ee78f97777bdd15847253637a6f052a62f/pyyaml-6.0.3-cp314-cp314t-macosx_10_13_x86_64.whl", hash = "sha256:02893d100e99e03eda1c8fd5c441d8c60103fd175728e23e431db1b589cf5ab3", size = 189108, upload-time = "2025-09-25T21:32:44.377Z" },
    { url = "https://files.pythonhosted.org/packages/4e/78/8d08c9fb7ce09ad8c38ad533c1191cf27f7ae1effe5bb9400a46d9437fcf/pyyaml-6.0.3-cp314-cp314t-macosx_11_0_arm64.whl", hash = "sha256:c1ff362665ae507275af2853520967820d9124984e0f7466736aea23d8611fba", size = 183641, upload-time = "2025-09-25T21:32:45.407Z" },
    { url = "https://files.pythonhosted.org/packages/7b/5b/3babb19104a46945cf816d047db2788bcaf8c94527a805610b0289a01c6b/pyyaml-6.0.3-cp314-cp314t-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl", hash = "sha256:6adc77889b628398debc7b65c073bcb99c4a0237b248cacaf3fe8a557563ef6c", size = 831901, upload-time = "2025-09-25T21:32:48.83Z" },
    { url = "https://files.pythonhosted.org/packages/8b/cc/dff0684d8dc44da4d22a13f35f073d558c268780ce3c6ba1b87055bb0b87/pyyaml-6.0.3-cp314-cp314t-manylinux2014_s390x.manylinux_2_17_s390x.manylinux_2_28_s390x.whl", hash = "sha256:a80cb027f6b349846a3bf6d73b5e95e782175e52f22108cfa17876aaeff93702", size = 861132, upload-time = "2025-09-25T21:32:50.149Z" },
    { url = "https://files.pythonhosted.org/packages/b1/5e/f77dc6b9036943e285ba76b49e118d9ea929885becb0a29ba8a7c75e29fe/pyyaml-6.0.3-cp314-cp314t-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl", hash = "sha256:00c4bdeba853cc34e7dd471f16b4114f4162dc03e6b7afcc2128711f0eca823c", size = 839261, upload-time = "2025-09-25T21:32:51.808Z" },
    { url = "https://files.pythonhosted.org/packages/ce/88/a9db1376aa2a228197c58b37302f284b5617f56a5d959fd1763fb1675ce6/pyyaml-6.0.3-cp314-cp314t-musllinux_1_2_aarch64.whl", hash = "sha256:66e1674c3ef6f541c35191caae2d429b967b99e02040f5ba928632d9a7f0f065", size = 805272, upload-time = "2025-09-25T21:32:52.941Z" },
    { url = "https://files.pythonhosted.org/packages/da/92/1446574745d74df0c92e6aa4a7b0b3130706a4142b2d1a5869f2eaa423c6/pyyaml-6.0.3-cp314-cp314t-musllinux_1_2_x86_64.whl", hash = "sha256:16249ee61e95f858e83976573de0f5b2893b3677ba71c9dd36b9cf8be9ac6d65", size = 829923, upload-time = "2025-09-25T21:32:54.537Z" },
    { url = "https://files.pythonhosted.org/packages/f0/7a/1c7270340330e575b92f397352af856a8c06f230aa3e76f86b39d01b416a/pyyaml-6.0.3-cp314-cp314t-win_amd64.whl", hash = "sha256:4ad1906908f2f5ae4e5a8ddfce73c320c2a1429ec52eafd27138b7f1cbe341c9", size = 174062, upload-time = "2025-09-25T21:32:55.767Z" },
    { url = "https://files.pythonhosted.org/packages/f1/12/de94a39c2ef588c7e6455cfbe7343d3b2dc9d6b6b2f40c4c6565744c873d/pyyaml-6.0.3-cp314-cp314t-win_arm64.whl", hash = "sha256:ebc55a14a21cb14062aa4162f906cd962b28e2e9ea38f9b4391244cd8de4ae0b", size = 149341, upload-time = "2025-09-25T21:32:56.828Z" },
]

[[package]]
name = "rich"
version = "15.0.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "markdown-it-py" },
    { name = "pygments" },
]
sdist = { url = "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz", hash = "sha256:edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36", size = 230680, upload-time = "2026-04-12T08:24:00.75Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl", hash = "sha256:33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb", size = 310654, upload-time = "2026-04-12T08:24:02.83Z" },
]

[[package]]
name = "tqdm"
version = "4.70.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "colorama", marker = "sys_platform == 'win32'" },
]
sdist = { url = "https://files.pythonhosted.org/packages/21/3b/6c24bec5be5e743ffd99576daa5cc077722fc7d5bbc00bd133fa0c698dc6/tqdm-4.70.0.tar.gz", hash = "sha256:55b0b0dbd97462d06ebee91e4dac24ed4d4702be82b24f07e6c1d27e08cea220", size = 795438, upload-time = "2026-07-27T11:33:15.271Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/f9/1c/01bfd571a64e7f270e6bab5e33777debe0edc56759233ce84f27dec92d14/tqdm-4.70.0-py3-none-any.whl", hash = "sha256:7f585706bfddbdebf89daac705b2dfcc16890130727d3197ca62c732b4310953", size = 80184, upload-time = "2026-07-27T11:33:13.167Z" },
]

[[package]]
name = "typing-extensions"
version = "4.16.0"
source = { registry = "https://pypi.org/simple" }
sdist = { url = "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz", hash = "sha256:dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5", size = 113555, upload-time = "2026-07-02T08:40:05.92Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl", hash = "sha256:481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8", size = 45571, upload-time = "2026-07-02T08:40:04.659Z" },
]

[[package]]
name = "typing-inspection"
version = "0.4.4"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "typing-extensions" },
]
sdist = { url = "https://files.pythonhosted.org/packages/a3/26/b09b8010994eccc3c09092e6b34058f36a460eea2d4c3e8b910c695975a0/typing_inspection-0.4.4.tar.gz", hash = "sha256:547274fa6b0a561ccf549cc9524b999a578e737d015d8709d021f9d0d13bea47", size = 76928, upload-time = "2026-08-12T12:37:25.997Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/67/81/4add07e5172b7ac40d8ed5ff580409a7801a4fe26d529bdd915401dabfbe/typing_inspection-0.4.4-py3-none-any.whl", hash = "sha256:65b8397ba37ccbce054456aaccddfc91e6e3083c92824df348d96ca832f3f147", size = 14750, upload-time = "2026-08-12T12:37:24.648Z" },
]

[[package]]
name = "zeocore"
version = "0.9.0"
source = { registry = "https://pypi.org/simple" }
dependencies = [
    { name = "jinja2" },
    { name = "pydantic", extra = ["email"] },
    { name = "python-dotenv" },
    { name = "pyyaml" },
    { name = "rich" },
    { name = "tqdm" },
]
sdist = { url = "https://files.pythonhosted.org/packages/d7/fe/782ae5ad64df46f5cad912321bdf8f472fc106c4b3df43df5c0aea3e7b5f/zeocore-0.9.0.tar.gz", hash = "sha256:f64fb9bc678da875fe5339192990873da131166d6270be6dbe31888daa5cdc18", size = 1271921, upload-time = "2026-09-06T03:10:06.773Z" }
wheels = [
    { url = "https://files.pythonhosted.org/packages/33/1f/3abb38f7870bb0abb876e957a6c5e840d6baacfba01b8cd90b8f15549f15/zeocore-0.9.0-py3-none-any.whl", hash = "sha256:fb725aa0357db702e931ca7ca7ef4eebc5a7284214bd00fb652e70832a311ee2", size = 628198, upload-time = "2026-09-06T03:10:04.79Z" },
]

[package.optional-dependencies]
notion = [
    { name = "notion-client" },
]

[[package]]
name = "zeocore-notion-governed-upsert"
version = "0.1.0"
source = { virtual = "." }
dependencies = [
    { name = "zeocore", extra = ["notion"] },
]

[package.metadata]
requires-dist = [{ name = "zeocore", extras = ["notion"], specifier = "==0.9.0" }]

````

<!-- ZEO-REVIEW-FILE {"record": 34, "path": "sovereign-agent-resources/examples/zeocore-supabase-bounded-data/README.md", "bytes": 3104, "sha256": "a5a45ef8951cf62d0d2865d60550007619479a8d0140ccb76979ca73a0073090", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Zeocore Supabase Bounded Data

```text
Author:        Principal (zeocore) zcp2, operated by Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: zeocore 0.9.0, uv
Audience:      Builders learning Zeocore's bounded Supabase database boundary
Time:          ~10 minutes
```

This credential-free example sends select, insert, and upsert operations
through Zeocore 0.9.0's real `SupabaseClient` and `SupabaseIntegration`. The
provider boundary is an injected, stateful SDK-shaped fake, so query
construction, validation, typed response normalization, and refusal behavior
run for real while provider and network behavior remain explicitly unclaimed.

## Run it

```bash
uv sync
uv run python src/main.py
```

No environment file, Supabase project, credential, database, or network access
is needed.

## What you should observe

The following is the literal output produced on 2026-09-06:

```text
selected_rows=1
inserted_rows=1
upserted_status=ready
typed_filter_applied=True
invalid_table_refused=True
over_limit_refused=True
refusals_executed_queries=0
sdk_executions=3
network_calls=0
canary_absent=True
canary_control_detected=True
mode=IN_MEMORY_PROVIDER_BOUNDARY
```

The fake begins with one `ready` and one `pending` row. Zeocore applies a typed
equality filter, inserts a third row, then idempotently upserts that row by
`id`. An invalid table identifier and a request above the configured two-row
limit both become unsuccessful `IntegrationResult` values without executing a
query.

The same substring instrument is calibrated against a deliberately contaminated
in-memory rendering and reports `canary_control_detected=True`; the clean result
is therefore not accepted from an instrument never shown to detect its target.

## The boundary being demonstrated

The fake implements only the narrow SDK methods the public Zeocore database
client calls. This keeps the example deterministic while ensuring it cannot
pass by replacing Zeocore with a hand-written data layer. A clearly synthetic
canary enters only the client constructor; the script proves it is absent from
the client representation and every returned or refused result.

## Account setup for optional live adaptation

Follow the [test and production account tracks](../../docs/INTEGRATIONS.md)
for key acquisition, separate resources, read-only identity checks and bounded
E2E verification. This offline example does not switch into a live transport
when credentials are present. A host must explicitly wire and authorize effects.

## What this does NOT show

This example does not prove a live Supabase connection, network transport,
Postgres behavior, RLS, tenancy, Auth, Storage, Functions, Realtime, deployment,
or credential custody. It never uses a privileged key, `service_role`, Vault,
or raw SQL. ZEOconnect's private Supabase project is outside this resource.

Verification here is self-verification by the implementing Principal because
the Zeocore Master and Sparring seats were offline. It is not represented as
independent acceptance.

````

<!-- ZEO-REVIEW-FILE {"record": 35, "path": "sovereign-agent-resources/tutorials/capability-authoring/README.md", "bytes": 3191, "sha256": "cabccd580879083cf73c0e0f6ff5af0249e94e3edecea65a14b29614fe3e8762", "source": "prepared working tree based on 11902167912fb0eef31089da3a75c2179971d4ed"} -->

````
# Author your first capability

```text
Author:        Sparring (zeocore seat), operated by Rod Rivera
Verified on:   2026-09-09
Verified by:   Zeocore Principal, operated by Rod Rivera; local smoke verification
Verified with: zeocore 0.9.0, uv
Audience:      Builders writing their first typed, inspectable zeocore operation
Time:          ~15 minutes
```

A **capability** is a typed operation a runner can inspect before it invokes.
In this tutorial you build one end to end — describe its input and output with
Pydantic models, declare its identity and effects, supply the runner-owned
`ToolContext`, register it, invoke it, and read the structured result. It runs
on a clean machine with **no keys, no accounts, and no network**.

## Run it

```bash
uv sync
uv run python src/main.py
```

## What you should observe

```text
Hello, World!
```

That one line is the whole point: it is not a `print` from your own function.
It is `result.data.message`, pulled out of a `CapabilityResult` that the runner
produced by invoking a registered `BoundCapability`. The greeting travelled
through the typed contract rather than around it.

## What the code is doing

**1 — the contract.** `GreetRequest` and `GreetResponse` are Pydantic models.
They are the capability's signature: a runner can read them without executing
anything.

**2 — the declaration.** `@capability` attaches identity (`name`, `version`),
an `EffectKind`, and a `CapabilityExample`. The example is machine-readable
documentation — it travels with the capability, so a caller does not have to
guess what a valid request looks like.

**3 — the context.** `ToolContext` is supplied by the *runner*, not by the
capability. It carries `run_id`, the logger, the filesystem service, and the
work/output directories. The capability never opens a path of its own choosing;
it receives one. That is what makes the operation governable.

**4 — registration and invocation.** `bound_capability_of()` binds the function
to its declared contract; `CapabilityRegistry` holds it; `invoke_sync()` runs
it and returns a `CapabilityResult`.

**5 — the result.** `CapabilityResult` carries `data` on success and a
`human_message` otherwise. The last line reads `result.data.message if
result.data else result.human_message` — the shape you handle every time,
rather than a bare return value you have to trust.

## What this does NOT show

- **No error path.** Every step here succeeds. Failure handling, `ok=False`
  results, and `ErrorInfo` are a separate lesson.
- **No async invocation.** `invoke_sync` is the synchronous entry point.
- **No real side effects.** The capability writes nothing outside the
  `TemporaryDirectory` the context hands it, and makes no network calls.
- **No credentials, and nothing that needs them.** Integrations that talk to
  Google or Bluesky are different resources with different requirements.

## Verified against

`zeocore==0.9.0`, installed from the committed `uv.lock` and confirmed with
`uv run python -c "import zeo_core; print(zeo_core.__version__)"` → `0.9.0`.
The `Hello, World!` output above was produced by running the command shown,
not transcribed from the upstream tutorial.

````

