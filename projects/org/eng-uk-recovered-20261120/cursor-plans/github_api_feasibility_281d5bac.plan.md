---
name: GitHub API feasibility
overview: Yes for stats, README, and contributors via the official GitHub REST API. No for true github.com/trending — there is no official trending endpoint. The workable API-only path is Search-based discovery by topic/language, then enrich each repo.
todos:
  - id: confirm-categories
    content: Confirm categories = GitHub topics (and optional languages), not exact trending-page languages
    status: completed
  - id: add-github-config
    content: Add GitHubConfig + SourceType.github + example YAML
    status: completed
  - id: ingest-github-tool
    content: "Implement ingest_github: Search discover + repo/readme/contributors enrich"
    status: completed
  - id: wire-pipeline
    content: Wire CLI, run_daily, scoring social_heat, Makefile, tests
    status: completed
isProject: false
---

# GitHub trending repos via API — feasibility

## Verdict

| Need | Via official API? | How |
|------|-------------------|-----|
| True [github.com/trending](https://github.com/trending) list | **No** | Not exposed in REST or GraphQL |
| “Hot” repos in categories | **Approx. yes** | [Search repositories](https://docs.github.com/en/rest/search/search#search-repositories) with `topic:` / `language:` + date window, `sort=stars` |
| Basic stats | **Yes** | `GET /repos/{owner}/{repo}` |
| README | **Yes** | `GET /repos/{owner}/{repo}/readme` |
| Main contributors | **Yes** | `GET /repos/{owner}/{repo}/contributors` |

QuackResearch has **no GitHub ingest today** (`SourceType` is only `gmail` / `x` / `reddit`). A new source would mirror [`ingest_reddit.py`](quackresearch/tools/ingest_reddit.py).

## What the API gives you

```mermaid
flowchart LR
  search["Search API\ntopic/language + window"] --> repos[Repo list]
  repos --> meta["GET /repos/owner/repo\nstars forks topics desc"]
  repos --> readme["GET .../readme\nbase64 markdown"]
  repos --> contrib["GET .../contributors\nlogin + contributions"]
  meta --> normalize[NormalizedItem]
  readme --> normalize
  contrib --> normalize
```

**Discovery (stand-in for trending):**

```http
GET /search/repositories?q=topic:llm created:>2026-08-12&sort=stars&order=desc
```

Useful query knobs: `topic:ai`, `language:Python`, `pushed:>YYYY-MM-DD`, `stars:>=N`, `sort=stars|updated`. This is **not** the same ranking as the Trending page (GitHub’s trending formula is proprietary).

**Enrichment (all official):**

- Stats: `stargazers_count`, `forks_count`, `watchers_count`, `open_issues_count`, `language`, `description`, `topics`, `created_at`, `pushed_at`, `license`
- README: `/readme` returns default README (base64); decode to markdown for compress
- Contributors: `/contributors` returns users sorted by commit count (take top N); anonymous contributors may appear as `type: Anonymous`

**Auth / limits:** Prefer a `GITHUB_TOKEN` (PAT or fine-grained). Authenticated Search is ~30 req/min; unauthenticated is much lower. Per-repo enrich is 2–3 calls × N repos — plan for pagination and caching.

## Categories

Map config “categories” to GitHub **topics** (and optionally **languages**), e.g.:

```yaml
github:
  enabled: true
  token_env: GITHUB_TOKEN
  topics: [llm, generative-ai, rag]
  languages: [Python, TypeScript]   # optional extra filter
  since_days: 7
  min_stars: 50
  max_repos_per_topic: 15
  top_contributors: 5
  fetch_readme: true
```

Trending-page “categories” are mostly **programming languages**, not topics. If you need exact Trending-page lists, that requires scraping `github.com/trending` (or a third-party wrapper), then the same enrich calls above.

## Fit into QuackResearch (when you implement)

Follow the existing ingest pattern:

1. Add `SourceType.github` in [`quackresearch/models/__init__.py`](quackresearch/models/__init__.py)
2. Add `GitHubConfig` in [`quackresearch/config.py`](quackresearch/config.py) + [`config/default.example.yaml`](config/default.example.yaml)
3. New tool `quackresearch/tools/ingest_github.py` (Search → enrich → `RawArtifact` + `NormalizedItem`)
4. Wire CLI / `run_daily` / Makefile like Reddit; extend [`scoring/__init__.py`](quackresearch/scoring/__init__.py) `social_heat` for stars/forks

`NormalizedItem.body` can hold README (token-budget truncated); metrics/metadata for stars, forks, topics, top contributor logins.

## Recommendation

Use the **Search + enrich** path if the requirement is “via the API.” Accept that results are “recently active / highly starred in topic X,” not github.com/trending. Only scrape Trending if matching that page exactly is a hard requirement.

## Out of scope for pure API

- Official trending endpoint
- Guaranteed parity with github.com/trending rankings
- Spoken-language filters as on the Trending UI (Search has different filters)
