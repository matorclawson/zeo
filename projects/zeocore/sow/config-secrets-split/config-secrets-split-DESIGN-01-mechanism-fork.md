---
design: config-secrets-split
sow: config-secrets-split
project: zeocore
genre: design
created: 2026-08-21
status: DECIDED
decided_into: ruling/RULING-355-config-secrets-carry-vs-point-and-the-credential-mode-floor.md
requested_by: "operator directive 2026-08-21"
---

QUESTION: should zeocore's OWN internal configuration mechanism
(`src/zeo_core/config/` + each integration's `config.py`/`auth.py`) split secrets into
`.env` and settings into YAML, stay as-is, or generalize the reference-not-value shape
Google's integration already uses — given the mechanism today is already a YAML+env
hybrid, not the YAML-only system the operator's question assumed?

APPROACHES:
- name: Approach A — status quo (YAML with env-var fallback, as it already works today)
  evidence: "Fully traced and verified this session
    (config-secrets-split-SOW-01-recon-current-mechanism.md §1-2). The kernel loader
    (src/zeo_core/config/loader.py:180-201, 266-271) already merges os.environ over YAML
    with env winning on collision. Notion/GitHub/LLM config providers already prefer
    NOTION_TOKEN/GITHUB_TOKEN/OPENAI_API_KEY/ANTHROPIC_API_KEY from os.environ whenever
    YAML's token field is empty (notion/config.py:128-193, github/config.py, 7 env call
    sites; llms/config.py:178-273, bidirectional). Zero zeocore config file has EVER been
    committed to git history (git log --all --diff-filter=A, full history, zero
    zeocore-authored hits). No SecretStr, no config-object logging found anywhere in
    config/ or integrations/. 2431 tests pass today with zero live credentials in the
    environment, entirely via mock/monkeypatch fixtures at the auth-provider boundary."
  tradeoff: "Three of four integrations (Notion, GitHub, LLMs) still ACCEPT a literal
    secret value written directly in YAML — the env-var path is a fallback, not the only
    path, so nothing stops an operator from hand-writing a real token into
    config/zeo_config.yaml. That file is not .gitignore'd (checked: git check-ignore
    reports NOT IGNORED for config/zeo_config.yaml, config/google_credentials.json,
    config/google_client_secret.json, zeo_config.yaml — no rule matches any of them).
    This has not happened yet in this repo's history, but nothing in the code enforces
    that it can't. No SecretStr masking exists if a config object is ever logged/dumped
    in a future change (currently nothing does, but nothing guards against a future
    change doing so either)."
- name: Approach B — split: .env for secrets, YAML for settings, secrets removed from YAML entirely
  evidence: "The kernel loader's env-merge seam (loader.py:180-271) already makes this
    CHEAP at the kernel level: adding a .env loader is close to a one-call-site change
    (call load_dotenv() near process start) plus promoting python-dotenv from transitive
    (already in uv.lock via uvicorn[standard]'s optional deps, lines 1776/2329) to a
    direct dependency — no new dependency actually needs adding, only promoting. The
    three token-accepting integrations need ZERO code change to START preferring env,
    since they already do. The real cost is CLOSING the literal-YAML-token path so it
    can't be used at all: roughly 16 call sites across notion/config.py (~5),
    github/config.py (~7), llms/config.py (~4), plus the tests that currently exercise
    the YAML-token path directly (a real subset of the 556 integration tests)."
  tradeoff: "This is real migration work for a risk that has not materialized in this
    repo's history (SOW-01 §2) — it is closing a latent hygiene gap, not fixing an active
    leak. It also does not touch Google's integration at all (already reference-shaped,
    see Approach C) and does not, by itself, add SecretStr masking or a .gitignore rule
    for config/zeo_config.yaml — those would need to be done regardless of A vs B, and
    are cheaper than the full split (a .gitignore line + explicit token-field removal
    is smaller than introducing .env as a second mechanism alongside the env-var
    fallback that already exists)."
- name: Approach C — generalize the reference-shape Google's integration already uses (config holds a path/pointer to a credential file, never the credential itself)
  evidence: "Not hypothetical — already shipped and tested. GoogleBaseConfig
    (google/config.py:18-42) holds client_secrets_file and credentials_file as PATHS,
    resolved via PathService.resolve_project_path (google/config.py:344-383); the actual
    OAuth token material lives in a JSON file elsewhere, written by
    _save_credentials_to_file (google/auth.py:257-296). YAML for this integration never
    holds an interpolated secret value today, for any config source (file or env) — it
    is closer to what 12-factor-style guidance actually recommends (config POINTS at a
    secret; it does not CARRY one) than either A or B as usually framed, and it already
    exists as in-repo precedent for reshaping Notion/GitHub/LLM to match, independent of
    whether a .env mechanism is also added."
  tradeoff: "Not a drop-in fit for Notion/GitHub (single bearer token, no natural
    'credentials file on disk' shape the way OAuth's authorized-user JSON has) or for
    LLM provider API keys (a raw string, not a structured credential Google's SDK writes
    to disk for you) — would require inventing a credentials-file convention for three
    integrations whose upstream SDKs don't already produce one, which is a real design
    cost this filing has not sized. Also does not by itself prevent a literal token being
    written into that credentials file with lax permissions/no gitignore coverage —
    trades one class of exposure (in YAML) for another (an unmanaged JSON file) unless
    paired with the same .gitignore/SecretStr hardening A and B both still need."

NOT DECIDING HERE: which approach to choose (that is Master's act via a charter/ruling,
after Sparring review, per RULING-286); the exact `.env`/`.env.example` key names if B or
a B/C hybrid is chosen; whether to add `SecretStr` and a `.gitignore` rule for
`config/zeo_config.yaml` regardless of which approach wins (both read as clear
independent hardening in the recon, orthogonal to the A/B/C fork, and probably worth
doing no matter what is decided — but that is also not this filing's call to make); the
unresolved sibling question at
`projects/quackverse/sow/quackverse-dogfooding/quackverse-dogfooding-DESIGN-02-secrets-and-config-pattern.md`
(a downstream CONSUMER repo's own secrets pattern — evidence-adjacent, not the same
question as this filing, and still `status: OPEN` as of this session).

---

# DESIGN-01 — config-secrets-split — the real fork, evidence-backed

## 0 — why this filing exists, and why now

Filed per `authoring/design-authoring-SKILL.md` (RULING-286): a genuine fork with
defensible evidence on 2+ sides, not yet decided. The operator's framing ("afaik all
YAML") turned out to be measurably wrong — `config-secrets-split-SOW-01-recon-current-mechanism.md`
traces the actual mechanism end-to-end and finds a hybrid already in place, a
latent-not-materialized risk, and a third shape (Google's reference pattern) already
shipped in-repo. That third shape is exactly the kind of finding this genre exists to
surface BEFORE a charter locks in "split to .env" as if it were the only real move.

## 1 — the honest shape of the answer

None of A/B/C is a clean "obviously right" pick from evidence alone:

- **A costs nothing today** because the risk it tolerates has never materialized, but it
  leaves the literal-YAML-token path open indefinitely with no structural guard.
- **B is cheaper than it sounds** (the kernel seam already exists, `python-dotenv` is
  already a transitive dependency) but the real cost is closing off ~16 call sites' worth
  of literal-token acceptance, not adding `.env` support itself — and it leaves Google
  untouched since Google was never the problem.
- **C is the "already smarter than either option" case named as a possibility in this
  stream's charter** — Google's integration already does the reference-not-value shape
  most security guidance recommends, and it already works and is tested. Generalizing it
  is real design work (no existing credentials-file convention for the other three
  integrations' SDKs), but it is evidence, not speculation, that a third shape is viable
  in this codebase specifically.

A plausible fourth option this filing flags but does not evidence fully: **B and C
combined** — `.env`/env-var as the mechanism for simple bearer tokens (Notion, GitHub,
LLM keys, matching what they already prefer) and the reference-file shape kept/extended
for OAuth-flow credentials (Google). This is close to describing what the codebase
ALREADY does today in practice (§1 of SOW-01), which raises a real question for
Master/Sparring: how much of "the split" is actually about removing the literal-YAML
fallback path (a real, boundable change) versus introducing a wholly new mechanism (an
unnecessary one, since env-var precedence already exists).

## 2 — how this closes

Per the design-authoring skill's closure mechanic: Master converts a `DECIDED` filing
into a charter or ruling whose `requested_by:` cites this file; this filing's `status:`
then moves to `DECIDED` with `decided_into:` naming that successor. This stream does not
rule on the fork itself (RULING-206) — the operator's own message names the next step as
taking this to Sparring before a direction is chosen.

— little-Claude, stream `config-secrets-split`, 2026-08-21
