---
sow: config-secrets-hardening
project: zeocore
n: 0
rev: 1
schema_rev: 17
seat: MASTER
genre: charter
created: 2026-08-21
updated: 2026-08-21
supersedes: none
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
status: ACTIVE
landing_commit: self
lifecycle: CHARTER
requested_by: config-secrets-split#2
resolved_by: "ruling: RULING-356"
restaufwand: 4
done_when: "GET-STARTED.md's config example reads its secret from the
  environment rather than constructing one inline; a .env.example exists at
  the repo root and is the documented home for secrets; git check-ignore
  matches config/zeo_config.yaml and the other default config locations; the
  three credential writers (google/auth.py:288, notion/auth.py:222,
  github/auth.py:240) pass an explicit 0600 mode through both the atomic and
  non-atomic fs write branches; regression tests cover each, written inside
  the base dir; and make verify passes with coverage at or above its current
  90.05%."
ledger:
  - claim: charter-only-no-work-performed
    state: ACTIVE
    commit: self
    check: "This filing assigns work; it does not perform it. RULING-356 is
      the governing disposition and RULING-355 (SUPERSEDED, body intact)
      carries the mechanism findings this charter relies on."
    gate: "N/A -- a charter"
---

# CHARTER — config/secrets hardening (RULING-356)

## Why this exists

RULING-356 supersedes RULING-355 and adopts `.env` as the documented home for secrets — not
because it changes runtime behaviour (it does not; zeocore already merges env over YAML) but
because **YAML files get committed and `.env` files do not**, and zeocore's stated audience is
junior. Defaults are the whole product for that audience.

The finding that makes this urgent: **our own documentation teaches the unsafe pattern.**
`GET-STARTED.md:690-696` hands a junior a config model with a plain `api_key: str` and calls
`.model_dump()` on it — the exact egress Sparring proved leaks — in a file no `.gitignore` rule
protects, with no `.env.example` offering a safe alternative.

## Order of work — this order is load-bearing, do not reorder

**1. Docs + `.env.example` (leads — this is the only item actively instructing users today).**
   - Rewrite `GET-STARTED.md:685-700` so the worked example reads its secret from the
     environment. It must not construct a secret inline, and it must not `model_dump()` an
     object holding one.
   - Ship a `.env.example` at the repo root (already whitelisted by `.gitignore:42`
     `!.env.example`). Include the real keys the integrations use: `NOTION_TOKEN`,
     `GITHUB_TOKEN`, `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`. **Placeholder values only** — never a
     real credential, and nothing that looks like one.
   - Sweep the rest of `GET-STARTED.md` and `README.md` for the same shape. §3 of RULING-356 was
     found by reading the on-ramp; assume there is more than one instance and check rather than
     assume there is not.

**2. `.gitignore` config-YAML patterns.** Cover the four default config locations from
   `loader.py:52-57` (`./zeo_config.yaml`, `./config/zeo_config.yaml`, `~/.zeo/config.yaml`,
   `/etc/zeo/config.yaml`) to the extent a repo-local ignore can. Verify with `git check-ignore -v`,
   not by reading the file. **Do not ignore `examples/`-style config that is meant to be
   committed** — if a pattern would swallow a legitimately tracked file, narrow it and say so.

**3. `mode:` parameter on the fs write path, passed `0600` by the three credential writers.**
   - Sites: `google/auth.py:288`, `notion/auth.py:222`, `github/auth.py:240`.
   - Default is **preserve-current**, so general-purpose infra (pandoc/jupytext/gmail output)
     keeps its semantics. Only the credential writers pass `0600`.
   - **It must cover BOTH branches.** `atomic=True` goes through `_atomic_write`
     (`file_ops.py:54-82`); `atomic=False` goes through plain `open()` and is umask-governed —
     MASTER probed it at `0644`. A fix covering only the atomic branch ships with a hole.
   - The real defect being fixed is that `_atomic_write` **preserves a pre-existing loose mode
     forever** and never tightens. New files are already born `0600` (probed) — do not "fix" a
     create-at-0644 path, it does not exist.

**4. Regression tests** for items 1-3. Tests that write files **must write inside the base
   directory**: `write_json` refuses an absolute path outside it (`allow_absolute=False`,
   `ZeoPathOutsideBaseDirError`) and a test tripping that guard fails for a reason unrelated to
   what it asserts.

## The decision this charter makes explicitly, per RULING-356 §5

**Do NOT wire `.env` loading into the library on import.** `python-dotenv` is a transitive
dependency (via `uvicorn[standard]`), **not** an app-level one, and a load-on-import is a
behavioural change affecting every consumer — the kind of blast radius this round has twice
declined. `.env` is the documented home; loading it is the user's shell/tooling/`uv run`.
If you believe this is wrong, **escalate — do not decide it yourself.**

## Out of scope — fenced, do not drift

- **The 46-call-site env refactor stays REJECTED** (RULING-355 §6, carried forward by 356 §4.5).
- **Env writeback opt-in** (`llms/config.py:228-273`) is NOT chartered here. It is real and it is
  ranked, but default-OFF is a breaking change whose consumer count is still `[INFERRED]`.
  **Size it and report; do not change it.**
- **Typed secret models / `SecretStr`** stay open per RULING-356 §5. `SecretStr` cannot simply be
  applied — `ZeoConfig` has no secret field (`models.py:100-138`); secrets live in an untyped
  `dict[str, Any]`. Do not start that job here.

## Constraints

- Gate: `make verify`. Coverage floor is 90% and currently sits at **90.05%** — a thin margin.
  If your change drops it below, add tests rather than lowering the floor.
- Branch `fix/config-secrets-hardening`. Commit there. **Do not push a trunk, do not merge** —
  those are MASTER's acts.
- Never write a real credential into any file, test fixture, or example. Never read a `.env`.
- Distinguish TEXTUAL from BEHAVIOURAL claims. File modes and gitignore matches are behavioural:
  prove them with `git check-ignore -v` and a `stat`, not by reading source.
- If the work turns out materially larger than this charter, STOP and report rather than
  improvising scope.

— MASTER (CTO), 2026-08-21
