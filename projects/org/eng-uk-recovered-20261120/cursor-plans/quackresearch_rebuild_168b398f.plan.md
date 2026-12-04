---
name: QuackResearch Rebuild
overview: Greenfield QuackResearch research hub dogfooding zeocore — Gmail label Newsletters plus X/Reddit conversation ingest, Pandoc token compression, local Ollama qwen3.6:35b (app and Ollama colocated), Pydantic end-to-end, and approve-then-post to X/LinkedIn with long-form outbox.
todos:
  - id: skeleton
    content: "Greenfield root package on zeocore: pyproject (zeocore[gmail,pandoc,llms]), BaseZeoTool CLI, Pydantic config, quarantine legacy, scrub leaked secrets"
    status: completed
  - id: store-schemas
    content: Pydantic domain models + SQLite/fs store for RawArtifact, NormalizedItem, StoryAtom, ContentPack, Approval, PublishReceipt
    status: completed
  - id: ingest-gmail
    content: Gmail ingest via zeocore GoogleMailService filtered by label Newsletters; Pandoc HTML→MD; artifact store
    status: completed
  - id: ingest-social
    content: X + Reddit connectors for curated accounts/subreddits/search; conversation thread normalization
    status: completed
  - id: text-budget
    content: "Large-text pipeline: compress, chunk, map-reduce extract, budgeted prompts for Qwen context window"
    status: completed
  - id: analyze-plan
    content: Scoring, clustering, angle engine, ContentPack generation via zeocore OllamaClient (qwen3.6:35b @ localhost:11434)
    status: completed
  - id: review-cli
    content: "Interactive review: edit/approve/reject per surface"
    status: completed
  - id: publish-adapters
    content: Outbox writer + X and LinkedIn publish adapters (dry-run default)
    status: completed
  - id: daily-runbook
    content: quackresearch run daily + README/runbook + focused unit tests for schema/normalize/compress/score
    status: completed
isProject: false
---

# QuackResearch Rebuild — Research Hub + Approve-Then-Post

## Decisions locked

- **v1 product:** Research hub — ingest, score, cluster, emit multi-format briefs (blog, newsletter, X, LinkedIn, YouTube/Shorts outline).
- **Publishing:** Approve-then-post — review CLI, then X/LinkedIn APIs; long-form to versioned outbox.
- **LLM:** Local **Ollama** only (no Anthropic in the critical path), via **zeocore** `OllamaClient`. App and Ollama are **colocated** on the machine that runs QuackResearch (matormini-01), so `api_base` is `http://localhost:11434`. Model: **`qwen3.6:35b`**.
- **Platform kernel:** Dogfood **[zeocore](https://pypi.org/project/zeocore/)** (`zeo_core`) — `BaseZeoTool` / `CapabilityResult`, Gmail, Pandoc, LLM clients, Pydantic configs, FS helpers.
- **Pydantic:** All requests, domain objects, configs, and LLM structured outputs are Pydantic v2 models.
- **Approach:** Greenfield package. Do not repair legacy scrapers; quarantine or ignore `_legacy/`.

## Original intent (what we honor)

Legacy code was a QuackChat daily AI-news factory (newsletter scrape → Claude → MDX). The real product is a **frontline-signal research hub**: curated newsletter pool + live social conversations → scored story atoms → multi-surface packs → human approve → post.

## Product thesis (influencer edge)

Newsletters alone make you a delayed aggregator. The edge is **being early on conversations that matter on X and Reddit**, then cross-checking them against your newsletter pool and publishing a differentiated angle across surfaces before the topic is saturated.

1. **Story atoms** with provenance across Gmail + X + Reddit.
2. **Conversation velocity** — rising threads/comments, not just article headlines.
3. **Cross-source confirmation** — social buzz validated (or contradicted) by newsletter/primary sources.
4. **Whitespace / saturation** vs competitor AI accounts.
5. **Angle engine** + **claim ledger**.
6. **One approve → surface fan-out**.

```mermaid
flowchart TB
  subgraph sources [Sources]
    Gmail[Gmail_label_newsletter]
    Xsrc[X_lists_search]
    Reddit[Reddit_subs_search]
  end
  subgraph compress [TokenCompression]
    Raw[RawArtifacts]
    Pandoc[zeocore_Pandoc_HTML_to_MD]
    Chunk[Chunk_MapReduce]
    Digest[ItemDigests]
  end
  subgraph intel [Intelligence]
    Atoms[StoryAtoms]
    Scores[Scores_Clusters]
    Angles[AngleProposals]
    Pack[ContentPack]
  end
  subgraph gate [ApproveThenPost]
    Review[ReviewCLI]
    Xpost[X_API]
    LI[LinkedIn_API]
    Outbox[Longform_Outbox]
  end
  Gmail --> Raw
  Xsrc --> Raw
  Reddit --> Raw
  Raw --> Pandoc --> Chunk --> Digest
  Digest --> Atoms --> Scores --> Angles --> Pack --> Review
  Review --> Xpost
  Review --> LI
  Review --> Outbox
```

## Zeocore dogfooding (concrete)

Depend on `zeocore` extras: `gmail`, `pandoc`, `llms` (and `google` auth as needed).

| Concern | Use from zeocore |
|---------|------------------|
| Tool shape | `BaseZeoTool`, `ToolContext`, `CapabilityResult` for every pipeline step (ingest, compress, analyze, plan, publish) |
| Gmail | `GoogleMailService` + `build_query(days_back, labels=[...])` / `list_emails` / `download_email` → HTML on disk |
| HTML→MD | `PandocIntegration` / `html_to_md` — cut token footprint before any LLM call |
| LLM | `OllamaClient` + `LLMConfig.ollama` (`api_base`, `default_model`) |
| Config | zeocore YAML/env loaders + our Pydantic `QuackResearchConfig` |
| FS / errors | `zeo_core.core.fs`, `ZeoError` hierarchy |
| Prompts | `zeo_core.prompt` where it fits; otherwise Jinja + Pydantic output schemas |

QuackResearch is the **application/runner** that wires tools; it does not reimplement Gmail OAuth, Pandoc conversion, or Ollama HTTP.

**Ollama + Gmail config (locked):**

```yaml
gmail:
  labels: ["Newsletters"]   # exact Gmail label
  days_back: 7

llm:
  default_provider: ollama
  ollama:
    api_base: "http://localhost:11434"   # app runs where Ollama runs (matormini-01)
    default_model: "qwen3.6:35b"
  timeout: 180
```

Available on matormini-01 for later tuning (not v1 default): `qwen3:latest`, `qwen3.5:35b`, `ministral-3:14b`, `glm-4.7-flash:latest`.

## Information sourcing (where + how)

### Tier A — Newsletter pool (authoritative depth)

- **Source:** Gmail label **`Newsletters`** (exact name; config `gmail.labels: ["Newsletters"]`).
- **How:** zeocore Gmail — `build_query(days_back=N, labels=["Newsletters"])` → list → download each message as HTML artifact under `data/raw/gmail/{date}/{msg_id}.html`.
- **Why:** You already subscribe to the curated pool; this replaces brittle Beehiiv/Buttondown scrapers as the primary depth layer.

### Tier B — Frontline conversations (earliness / edge)

**X (x.com)**

- **What:** Curated **lists / account watchlists** (top researchers, lab accounts, breakout builders) + optional **saved searches** (keywords: model releases, evals, paper drops).
- **How (v1):** Official **X API v2** read: user timeline / list timeline / recent search (whichever credentials allow). Normalize each post + reply-tree stub into `NormalizedItem(source_type=x, conversation_id=...)`.
- **Signal:** Like/repost/reply velocity, author authority weight (config table), novelty vs last N days.
- **Out of v1:** Scraping logged-in x.com HTML (fragile, ToS risk).

**Reddit**

- **What:** Configured subreddits (e.g. `MachineLearning`, `LocalLLaMA`, `singularity`, plus niche ones you care about) + search queries.
- **How (v1):** Reddit API (PRAW or httpx against OAuth) — hot/rising + comment threads for posts above a score/comment threshold.
- **Signal:** Rising rank, comment burst, cross-posting; treat top comments as part of the conversation artifact (compressed).

### Tier C — Optional secondary (not required for first daily run)

- RSS for lab blogs (Anthropic, OpenAI, HF) as backup when Gmail misses a send.
- Legacy archive scrapers stay discarded.

### Normalization

Every source becomes a Pydantic `NormalizedItem`:

- `id`, `source_type` (`gmail` | `x` | `reddit`), `source_ref`, `url`, `author`, `published_at`, `title`, `body_md`, `conversation_id`, `metrics`, `raw_artifact_path`, `content_hash`

Dedupe: URL + content hash + near-duplicate title/simhash across sources → one cluster → promote to `StoryAtom`.

## Handling large amounts of text

Local Qwen has a finite context window; newsletters + Reddit threads will blow it if naively concatenated. Pipeline is **store full, send small**:

1. **Persist raw forever** (HTML/JSON) as artifacts — never only keep LLM summaries.
2. **Pandoc HTML→Markdown** (zeocore) for Gmail bodies — strip layout junk, shrink tokens.
3. **Deterministic cleanup** — remove tracking URLs, duplicate footers, unsubscribe blocks, image-only noise; keep link list as citation candidates.
4. **Budget accounting** — estimate tokens (tiktoken via `zeocore[llms]` where useful, or char/4 heuristic) per item; enforce per-stage budgets in config (`max_tokens_per_item`, `max_tokens_per_map_batch`, `max_tokens_plan_prompt`).
5. **Chunking** — split long MD by headings/paragraphs into chunks ≤ budget.
6. **Map-reduce extract (Ollama)** — per chunk: extract `CandidateClaim[]` / bullet digests (Pydantic). Reduce: merge claims → `ItemDigest` (short summary + entities + links + “why it matters”).
7. **Only digests enter clustering / scoring / pack generation.** Full MD is retrieved on demand for the winning atom (optional second-pass deep read with a tight quote window).
8. **Social threads** — store full thread JSON; for LLM, send post + top-K comments by score, truncated; remainder referenced by id only.
9. **Daily cap** — process newest unlabeled mail + rising social first; backfill is a separate command so the daily flywheel stays bounded.

This is the productivity unlock: **high recall in storage, high precision in prompts**.

## Target architecture

```
quackresearch/                 # application package
  tools/                       # BaseZeoTool implementations
    ingest_gmail.py
    ingest_x.py
    ingest_reddit.py
    compress.py
    analyze.py
    plan.py
    review.py
    publish.py
  models/                      # Pydantic domain + LLM I/O schemas
  store/                       # SQLite + artifact paths
  scoring/
  publish/
  cli.py
pyproject.toml                 # depends on zeocore[...]
config/default.example.yaml
prompts/
data/                          # gitignored
_legacy/                       # old trees, not imported
tests/
```

**Runtime defaults**

- Python 3.10+ (zeocore floor) / prefer 3.12.
- SQLite + filesystem artifacts under `data/`.
- Secrets: Gmail OAuth files, `X_*`, `LINKEDIN_*`, Reddit OAuth — env / `~/.quackresearch/`; never commit. Scrub legacy Anthropic key on first pass.
- Orchestration: CLI + cron; no Dagster in v1.

**CLI**

- `quackresearch init`
- `quackresearch ingest` (gmail | x | reddit | all)
- `quackresearch compress` (pandoc + map-reduce digests)
- `quackresearch analyze` / `plan` / `review` / `publish`
- `quackresearch run daily` — ingest → compress → analyze → plan (stop before publish)

## v1 content model (Pydantic)

- `RawArtifact`, `NormalizedItem`, `ItemDigest`, `CandidateClaim`
- `StoryAtom` — sources[], digests[], scores{novelty, velocity, authority, fit, controversy, social_heat}, status
- `ContentPack` — angle + surfaces{blog_outline, newsletter_blurb, x_thread[], linkedin_post, youtube_shorts_outline}, citations[]
- `Approval`, `PublishReceipt`
- All LLM structured outputs validated with Pydantic (JSON schema / constrained parse; retry once on validation failure)

## Intelligence layer

- **Novelty:** digest embedding or lexical distance vs recent atoms + claim ledger.
- **Velocity / social_heat:** X + Reddit metrics; boost when same topic appears in ≥2 source types within 24h.
- **Whitespace:** overlap vs competitor watchlist (seed from X accounts you track).
- **Angles:** 2–3 ranked takes from Ollama; human picks in review.
- **Top-K packs/day** (default 3).

## Generate + review + publish

- Generate via Ollama + templates; blog/newsletter are briefs in v1.
- Review CLI: edit → approve per surface.
- Publish: X thread + LinkedIn post APIs; blog/newsletter/YouTube outline → `outbox/{date}/{pack-id}/`.

## Ambition roadmap (designed-in)

- Engagement feedback → reweight scores.
- QuackVideo handoff from shorts outline.
- Beehiiv/Ghost draft on approve.
- Live whitespace from broader social firehose.
- Multi-persona voice profiles.

## Implementation sequence

1. Skeleton + zeocore dependency + Pydantic config + scrub secrets.
2. Store + domain models.
3. Gmail label ingest + Pandoc compress + digest map-reduce on Ollama/Qwen.
4. X + Reddit ingest + conversation normalization.
5. Analyze/plan/scoring + ContentPack generation.
6. Review CLI + publish adapters (dry-run default).
7. `run daily` + runbook + unit tests for normalize/compress/budget/score.

## Governance note

Org corpus owns ZEO; capture via `zeo intake` when execution starts if you want the rebuild governed. Product design does not block on finishing the cold-start SOW.

## Success criteria for v1

- Daily run pulls **Gmail newsletter-label** mail and at least one of **X or Reddit**, compresses with Pandoc, and never dumps raw multi-newsletter corpora into a single Qwen prompt.
- ≥1 ContentPack/day with citations back to source artifacts.
- Approve posts to X and LinkedIn (or dry-run with receipts).
- All pipeline steps are `BaseZeoTool`s returning `CapabilityResult`; domain types are Pydantic.
- No Anthropic dependency on the happy path; local Ollama `qwen3.6:35b` is the sole generator.
- Gmail ingest uses label `Newsletters` only (plus `days_back`).
- Legacy trees are off the critical path.
