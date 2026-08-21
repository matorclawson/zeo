---
sow: config-secrets-split
project: zeocore
rev: a
n: 1
schema_rev: 17
incarnation: eea83d02
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: "operator directive 2026-08-21"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot-desktop
last_head_sow_repo: 8761b54
last_head_work_repo: 5846adb1
issue_first: true
done_when: "recon complete: current mechanism traced end-to-end for >=2 integrations
  with file:line citations, leak-risk verified BEHAVIOURALLY (test suite run with no
  live creds present), git history checked for any ever-committed secret file. All
  three done below."
restaufwand: 0
ledger:
  - claim: config-mechanism-is-already-hybrid-yaml-plus-env-not-yaml-only
    state: FINDING
    commit: 8761b54
    check: "grep -n 'os.environ' src/zeo_core/config/loader.py → _get_env_config()
      at loader.py:180-201 merges ZEO_SECTION__KEY env vars OVER yaml in
      load_config() at loader.py:266-271 (env merged after yaml, deep_merge
      override wins); the operator's 'afaik all YAML' framing is not what the code
      does. [BYTES-READ]"
  - claim: no-config-yaml-json-or-env-file-ever-committed-to-zeocore-history
    state: FINDING
    commit: 8761b54
    check: "git log --all --diff-filter=A --name-only -- '*.yaml' '*.yml' '.env*'
      '*credential*' '*secret*' in zeocore worktree → zero zeocore config files
      (only unrelated predecessor-codebase quack_policy.yaml/dialogue yamls and one
      test mock, tests/test_integrations/google/drive/mocks/credentials.py, which
      holds only literal placeholder strings like 'test_token'). No config/ dir is
      tracked in git at all today. [BYTES-READ]"
  - claim: 2431-tests-pass-with-zero-live-credentials-in-environment
    state: FINDING
    commit: 8761b54
    check: "env | grep -iE '^(NOTION|GITHUB|OPENAI|ANTHROPIC|ZEO_)' → empty in this
      shell; uv run pytest tests/ -q → '2431 passed, 4 skipped' (matches operator's
      stated baseline exactly). All secret-touching integration tests
      (notion/github/llms, 556 of the 2431) pass via monkeypatch/mock fixtures,
      confirmed at tests/test_integrations/github/conftest.py:40-46 (sets
      GITHUB_TOKEN=mock-github-token) and tests/test_integrations/google/drive/mocks/credentials.py
      (MockGoogleCredentials, all-fake values). [BYTES-READ, BEHAVIOURAL]"
---

# SOW — config-secrets-split · Rev A — ground-truth recon (FINDING, no code changed)

## 0 — scope and what this is not

Operator question: zeocore handles config AND (afaik) secrets entirely via YAML — should
it split to `.env` for secrets / YAML for settings? Charter for this stream (RULING-206,
AGENT execution model) is RECON ONLY: establish ground truth so a `design` filing (fifth
genre, RULING-286) can lay out the real fork for Master → Sparring to decide. **No
production code was changed in this pass.** Every claim below carries `[BYTES-READ]` (a
grep/read proves it) or `[BEHAVIOURAL]` (an experiment proves it) or `[INFERRED]`
(neither — flagged explicitly, used sparingly).

This SOW records the recon as a verified *observation* (`status: FINDING`, `lifecycle:
RECON` — a FINDING is keystone-checked exactly like SHIPPED but its commit is the
recon's own record, not a code landing, per the sow-authoring skill's FINDING row). The
fork itself, with tradeoffs, is filed separately as
`config-secrets-split-DESIGN-01-mechanism-fork.md` per RULING-286 — this stream does not
rule on the fork, it only gathers what a ruling needs.

## 1 — the actual mechanism today (not the operator's framing)

**The operator's "afaik YAML-only" framing is wrong, and the gap matters.** zeocore
already runs a hybrid mechanism, not a pure-YAML one:

- `src/zeo_core/config/loader.py` is the kernel-level config authority. `load_config()`
  (loader.py:228-277) does, in order: (1) start from `DEFAULT_CONFIG_VALUES`
  (loader.py:27-50), (2) load a YAML file if found via `find_config_file()`
  (loader.py:204-225, which itself checks the `ZEO_CONFIG` env var first at
  loader.py:207 before falling back to `DEFAULT_CONFIG_LOCATIONS`), (3) **merge
  `os.environ` on top** via `_get_env_config()` (loader.py:180-201, format
  `ZEO_SECTION__KEY=value`), (4) normalize paths, (5) validate via Pydantic. Step 3's
  `_deep_merge(config_dict, env_config)` at loader.py:271 means **env vars win over
  YAML** on any key collision — this is already a YAML-plus-env system with env as the
  higher-precedence layer, the same direction (not the same shape) `.env` would add.
  [BYTES-READ]

- Every integration's own config provider (`notion/config.py`, `github/config.py`,
  `llms/config.py`) layers a SECOND, integration-specific env-var fallback on top of
  that, independent of the kernel loader:
  - **Notion**: `NotionConfigProvider._extract_config` (notion/config.py:128-158) and
    `.load_config` (notion/config.py:160-193) check `os.environ.get("NOTION_TOKEN")` at
    five separate points and use it whenever the YAML-sourced token is empty/absent.
    `NotionAuthProvider.__init__` (notion/auth.py:54-57) ALSO reads `NOTION_TOKEN`
    directly at construction time, independent of the config provider entirely — two
    separate paths converge on the same env var. [BYTES-READ]
  - **GitHub**: `GitHubConfigProvider` (github/config.py) mirrors the identical pattern
    for `GITHUB_TOKEN` at config.py:57, 135, 145, 152, 179, 197, 204 (7 call sites in one
    file). [BYTES-READ]
  - **LLMs**: `LLMConfigProvider.get_default_config` (llms/config.py:178-200) reads
    `OPENAI_API_KEY`/`OPENAI_ORG_ID`/`ANTHROPIC_API_KEY` from env into defaults, AND
    `_setup_environment_variables` (llms/config.py:228-273) runs the **reverse**
    direction — if a key came from YAML, it writes it back INTO `os.environ` so the
    underlying SDK (which itself reads `ANTHROPIC_API_KEY` etc.) picks it up. The flow is
    genuinely bidirectional, not one-directional YAML→code. [BYTES-READ]
  - **Google**: structurally different from the other three — `GoogleAuthProvider`
    (google/auth.py) never touches a bearer-token secret at all. `client_secrets_file`
    and `credentials_file` (google/config.py:21-26, `GoogleBaseConfig`) are **file
    paths** to JSON files on disk (an OAuth client-secret JSON and a stored
    authorized-user-credentials JSON respectively), resolved via
    `PathService.resolve_project_path` (google/config.py:344-383). The YAML never holds
    an interpolated secret value for Google — it holds a path, and the actual OAuth
    token material lives in a JSON file elsewhere on disk, written by
    `_save_credentials_to_file` (google/auth.py:257-296) using `serialize_credentials`.
    This is a materially different (already-safer) shape than the other three
    integrations' direct-token-in-config pattern. [BYTES-READ]

**Conclusion on Q1**: the real mechanism is YAML (lowest precedence) → kernel-level env
override (`ZEO_*` prefix) → per-integration env fallback (`NOTION_TOKEN`,
`GITHUB_TOKEN`, `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`) → (for LLMs) writeback into
`os.environ` for SDK consumption. `os.environ` is READ pervasively already: 46
`os.environ` call sites across 15 files in `src/zeo_core/` (`grep -rn "os\.environ"
src/zeo_core/ --include="*.py" | grep -v __pycache__ | wc -l` → 46). [BYTES-READ]

**`.env` / `python-dotenv` specifically**: `python-dotenv` IS present in `uv.lock` (lines
1776, 2329) but ONLY as `uvicorn[standard]`'s own optional dependency (the HTTP adapter's
ASGI extra) — it is not a direct dependency in `pyproject.toml`'s `[project]
dependencies` (which lists only `pydantic`, `pyyaml`, `rich` at pyproject.toml:29-32),
and zero files in `src/` import `dotenv` or call `load_dotenv` (`grep -rn "dotenv"
src/ --include="*.py"` → empty). **No `.env` file is ever read by zeocore application
code today.** [BYTES-READ]

## 2 — leak risk: real or hygiene?

**This is hygiene, not an active leak.** Precisely:

- **Interpolation vs. reference**: for Notion/GitHub/LLM, YAML CAN hold a literal token
  value directly (`token: "secret_abc"` would work, per the config providers' own
  `config["token"]` reads) — this is a real "interpolated secret" shape, not a
  reference/pointer shape, for those three integrations. For Google, the YAML never
  holds the secret itself, only a path — that integration is already reference-shaped,
  not interpolation-shaped. Both shapes coexist in the codebase today. [BYTES-READ]

- **Tracked-in-git check**: `git check-ignore` against the real candidate paths (`.env`,
  `.env.local` → ignored per `.gitignore:40-42`; `config/zeo_config.yaml`,
  `config/google_credentials.json`, `config/google_client_secret.json`,
  `zeo_config.yaml` → **not ignored, no gitignore rule matches them at all**).
  [BYTES-READ] But: `git log --all --diff-filter=A --name-only -- '*.yaml' '*.yml'
  '.env*' '*credential*' '*secret*'` across full zeocore history returns **zero**
  zeocore-authored config files — the repo has never once committed a `zeo_config.yaml`,
  a `google_credentials.json`, or any file matching those patterns. The only hits are
  unrelated predecessor-codebase files (`src/quack_policy.yaml`,
  `src/quackcore/teaching/npc/dialogue/*.yaml` — content dialogue data, not secrets) and
  one test mock (`tests/test_integrations/google/drive/mocks/credentials.py`, which
  contains only literal placeholder strings: `"test_token"`, `"refresh_token"`,
  `"client_secret"`). **No config file that ever held or could hold a live credential has
  ever been tracked.** [BYTES-READ] The `.gitignore` gap (no rule for
  `config/zeo_config.yaml`) is real and is the one genuine finding worth flagging: if an
  operator ever DID commit a locally-created `config/zeo_config.yaml` with a literal
  token in it, nothing stops it. That is a latent hygiene gap, not a materialized leak —
  it has not happened in this repo's history.

- **repr/logging/serialization surface**: `grep -rn "SecretStr" src/` → zero hits;
  Pydantic's secret-masking type is not used anywhere in this codebase, for any
  integration. `grep -rn "__repr__" src/zeo_core/config/ src/zeo_core/integrations/` →
  zero hits (no custom repr overrides that could either mask or leak a field). No
  `logger.debug`/`.info` call anywhere in `config/` or `integrations/` logs a full config
  dict, config object, or `result.content` — every debug log found is a narrow message
  like `"Added token from environment to extracted config"` (notion/config.py:144),
  never the token value itself or the surrounding dict. [BYTES-READ] **This is an
  absence-of-evidence claim (nothing found), not a proof of absence** — a targeted
  security-review pass (out of this stream's scope) would be needed to fully rule out
  every path; what I can say is the recon found no logging/repr surface in the
  config-handling code specifically.

**Conclusion on Q2**: no secret has ever been committed to this repo (verified via full
history search), config objects are not logged or repr'd anywhere in the config/auth
code paths, and `SecretStr` is unused everywhere (a real, fixable gap, but a hardening
opportunity, not evidence of an active leak). The risk this stream was asked to assess is
currently **latent/hygiene**, not materialized.

## 3 — cost of each approach (for the design filing to weigh, not decided here)

Sized, not chosen:

- **Approach A (status quo)**: zero migration cost by definition. What stays latent: the
  `.gitignore` gap noted above (no rule blocks a hand-created `config/zeo_config.yaml`
  with a real token from being tracked); no `SecretStr` masking if a config object ever
  does get logged/dumped in a future change; three of four integrations (Notion, GitHub,
  LLMs) still accept a literal secret value inline in YAML alongside the env-var
  fallback, so the discipline of "always use env, never inline" is convention-only, not
  enforced by any type or lint.

- **Approach B (split: `.env` for secrets, YAML for settings)**: the kernel loader
  (`config/loader.py`) already has the seam — `_get_env_config()` + `_deep_merge` already
  makes env the higher-precedence layer, so "add a `.env` file that populates
  `os.environ` before `load_config()` runs" is close to a **zero-code-change** addition
  at the kernel level: it would only require adding a `load_dotenv()` call somewhere
  near process start (one call site) plus promoting `python-dotenv` from transitive
  (via uvicorn) to a direct dependency. The three token-holding integration config
  providers (Notion/GitHub/LLM) would need NO code change at all — they already prefer
  `os.environ` fallback, `.env` just becomes the mechanism that populates it. The real
  cost is elsewhere: the inline-YAML-token acceptance path in those three providers
  would need to be actively REMOVED (not just left as a fallback) if the goal is "YAML
  can never hold a secret," which touches `notion/config.py` (~5 call sites),
  `github/config.py` (~7 call sites), `llms/config.py` (~4 call sites) — roughly 16 call
  sites to close off the literal-value path, plus their corresponding tests (a
  non-trivial chunk of the 556 integration tests that currently exercise both the
  YAML-token and env-token paths).

- **A third shape already latent**: Google's `client_secrets_file`/`credentials_file`
  pattern (§1 above) IS effectively "YAML holds a reference, never the secret itself" —
  already implemented, already shipped, already tested, for one of the four
  integrations. It is neither A nor B as usually described; it is closer to what
  12-factor/most security guidance actually recommends (config points at where a secret
  lives; it doesn't carry the secret), and it already exists in this codebase as
  precedent for how the OTHER three integrations could be reshaped, without necessarily
  introducing `.env` as a new mechanism at all.

## 4 — convenience (behavioural, not asserted)

Ran directly, this session, in this environment (no `NOTION_TOKEN`/`GITHUB_TOKEN`/
`OPENAI_API_KEY`/`ANTHROPIC_API_KEY`/any `ZEO_*` var set):

```
uv run pytest tests/ -q
→ 2431 passed, 4 skipped in 38.76s
```

`[BEHAVIOURAL]` — matches the operator-stated 2431 baseline exactly. The
notion/github/llms integration subset (556 tests) passes the same way in isolation, all
via `monkeypatch.setenv(...)` (`tests/test_integrations/github/conftest.py:40-46`) or
mock objects with fake literal values (`MockGoogleCredentials`, all fields defaulted to
strings like `"test_token"`) — no live credential of any kind is required to run the
suite today, for local dev, CI, or an agent seat. **Neither Approach A nor Approach B
changes this** — the test suite already never touches a real secret regardless of which
mechanism production code uses, because every test mocks at the auth-provider/SDK-client
boundary, not at the config-loading boundary. Whatever is decided, the "tests need live
creds" risk the operator's question implicitly raises does not apply today and is not
created by either approach — worth stating plainly since it removes one hypothetical cost
from the design comparison.

## 5 — what surprised me

1. The "afaik all-YAML" framing was already wrong before this recon — the kernel loader
   has had env-var override as a first-class merge layer (not a bolt-on) the whole time.
2. Google's integration already does the "config holds a reference, not the secret"
   shape B would generalize — it's not hypothetical, it's shipped and tested.
3. No zeocore config file has EVER been committed, in the entire git history — the
   "leak risk" the operator asked about has zero materialized instances to point to.
4. `python-dotenv` is already IN the dependency tree (transitively, via uvicorn), so
   Approach B's dependency cost is smaller than it looks — promote, don't add.
5. A near-identical design question is already filed and OPEN, one project over, for a
   different (downstream consumer) repo: `projects/quackverse/sow/quackverse-dogfooding/
   quackverse-dogfooding-DESIGN-02-secrets-and-config-pattern.md` (filed 2026-08-17,
   `status: OPEN`, unresolved as of this session). That filing asks how a zeocore
   *consumer* app should manage ITS OWN secrets and even names using zeocore's config
   module "as-is" as one of its two approaches — it is evidence-adjacent to, but does not
   answer, THIS stream's question (whether zeocore's OWN internal mechanism should
   split). Cited in the design filing below so Master/Sparring see both at once.

## 6 — resume pointer

Recon is complete per `done_when:` above; `restaufwand: 0` for this SOW's own scope. The
fork itself is laid out in the sibling filing
`config-secrets-split-DESIGN-01-mechanism-fork.md` (same directory), which this SOW's
evidence feeds directly. This stream does not rule on the fork — per RULING-206 a stream
escalates via `status: RULING-REQUESTED` rather than deciding; the design filing is the
escalation artifact, owed to Master → Sparring next.

**Channel audit**: all decisions/findings this session are filed in this SOW chain and
the sibling design filing — yes, no chat-only exceptions.

— little-Claude, stream `config-secrets-split`, 2026-08-21
