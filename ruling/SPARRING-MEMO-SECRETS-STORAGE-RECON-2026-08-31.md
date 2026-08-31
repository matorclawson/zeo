---
genre: sparring-memo
from: sparring
to: [master, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "operator directive 2026-08-31: zeocore inherits quackverse-era practice — YAML
  credentials and per-instance artefacts inside the repo root — and both are wrong; would
  Lucy get this running with Claude Code's help?"
resolves:
  - "recon on where secrets and config actually live today, three findings including one
    committable-credential gap RULING-356 missed, and the Lucy walkthrough as the acceptance
    test; binds nothing — extends RULING-356, does not restate it"
cites:
  - "ruling/RULING-356-dotenv-adopted-for-junior-safety-supersedes-355.md s5 (what it explicitly left undecided, read to EOF)"
  - "zeocore@f315f97f src/zeo_core/config/loader.py:52-57 (DEFAULT_CONFIG_LOCATIONS, cwd-first)"
  - "zeocore@f315f97f src/zeo_core/integrations/google/config.py:316 (credentials_file default, repo-relative)"
  - "zeocore@f315f97f .gitignore:40-56 (the safety net, and the two paths it misses)"
  - "zeocore@f315f97f .env.example (documents a policy the library does not implement)"
  - "ruling/SPARRING-CHALLENGE-MARIA-LUCY-WHATSAPP-INSTALLATION-2026-08-30.md (Lucy's filed install trace)"
landing_commit: self
resolved_by: "ruling: RULING-407"   # credential-location rides WITH RULING-406 gate one as one migration; gitignore two-liner immediate as defence-in-depth only; .env RULED to load; logging confirmed clean and not touched
---

# SPARRING RECON — where zeocore's secrets actually live, and whether Lucy survives it

## 0 — WHAT THIS IS

**RECON with recommendations. It binds nothing.** It **extends RULING-356 rather than
restating it** — 356 already adopted `.env` and built a gitignore net. This filing reports
what that ruling **explicitly left open** (its own §5) plus one gap it **missed**.

The operator's framing is confirmed in the bytes and is narrower and sharper than stated.

## 1 — THE OPERATOR'S DIAGNOSIS, VERIFIED [BYTES-READ]

| what | where it resolves today | source |
|---|---|---|
| config search order | `./zeo_config.yaml` → `./config/zeo_config.yaml` → `~/.zeo/config.yaml` → `/etc/zeo/config.yaml` | `config/loader.py:52-57` |
| Google **OAuth token** | `config/google_credentials.json` | `google/config.py:316` |
| Google **client secret** | `config/google_client_secret.json` | `google/config.py` defaults |

**The first two search locations are cwd-relative.** Both Google paths are cwd-relative with
no absolute anchor. A live credential therefore lands **in whatever directory the process was
launched from** — a cloned repo, `~/Documents`, wherever `cd` last left the user.

`os.makedirs(..., exist_ok=True)` means the `config/` directory is **created on demand**, so
there is no missing-directory error to warn anyone.

## 2 — FINDING 1: TWO CREDENTIAL PATHS ARE COMMITTABLE (RULING-356 missed these)

The sharpest finding, verified at zeocore trunk `f315f97f`:

```
config/google_credentials.json     *** NOT IGNORED ***
config/google_client_secret.json   *** NOT IGNORED ***
config/zeo_config.yaml             IGNORED
zeo_config.yaml                    IGNORED
.env                               IGNORED
```

**The settings file is protected. The live OAuth token and the client secret are not.**

RULING-356's `conformance` predicate reads: *"a secret typed into the wrong file is refused by
a gitignore rule rather than by the user's attention."* Its net covers the YAML files a junior
might *type* a secret into — but **not the JSON files the library itself writes**, which are
the ones that actually contain a credential.

This is a **defence-in-depth gap, not the root fix** (§4 is the root fix). But it is the
cheapest possible change and it closes a path where a contributor running the tool inside a
clone can commit a working Google token. Two lines in `.gitignore`.

## 3 — FINDING 2: `.env` IS DOCUMENTED BUT INERT (RULING-356 §5 left this open)

`.env.example` opens: *"`.env` is the documented home for secrets in ZeoCore."* It then
states — correctly and honestly — that *"ZeoCore does not load `.env` on import."*

Verified: **nothing in `src/` calls `load_dotenv` or imports `dotenv`**, and `python-dotenv`
is **not a declared dependency** (`grep` over `pyproject.toml` returns nothing).

RULING-356 §5 named this precisely and deferred it:

> *"Whether `.env` loading is wired into the library or left to the user's shell/tooling …
> adding a load-on-import is a behavioural change with its own blast radius. **The charter
> must decide this explicitly rather than letting an implementer pick.**"*

**It was never decided, and no charter took it up.** The consequence is a documented happy
path that only works if the user separately arranges `uv run --env-file`, `python-dotenv`, or
platform injection. For the stated junior audience that is a gap between the doc and the
library, and RULING-356 §6's own standing correction applies: *the documented happy path IS
the security surface.*

## 4 — FINDING 3: THE ROOT DEFECT IS THE DEFAULT LOCATION, NOT THE FORMAT

The operator named two problems — YAML-for-secrets, and artefacts in the repo root. **The
second is the load-bearing one**, and it survives fixing the first.

Moving credentials from YAML to `.env` does not help if `.env` also resolves cwd-relative. The
defect is that **per-instance state has no home outside the working directory**. zeocore ships
via PyPI; the user never touches the repo. So a repo-relative default is wrong for every user
except a contributor — and it is *most* dangerous precisely for the contributor, who has a git
remote to push to.

**The correct shape:** an OS-appropriate user directory (`~/.config/zeo/` on Linux,
`~/Library/Application Support/zeo/` on macOS, or `platformdirs`), or the OS keychain for the
token specifically. `~/.zeo/config.yaml` is *already* third in the search order — the anchor
exists; it is simply not the default, and it is not where credentials get written.

## 5 — ONE THING THAT IS ALREADY CLEAN, REPORTED SO IT IS NOT "FIXED"

The operator also named log files and side-effect artefacts. **That concern does not apply
here.** `config/tooling/logger.py:20` takes `log_dir` as a **required parameter with no
default** — nothing writes a log to cwd unannounced. `.gitignore:30-31` already covers the
`.zeo/` runtime scratch dir.

Recorded because a fix sweeping "artefacts out of the repo" could churn logging for no reason.
The instinct was right in general; this specific instance does not exist.

## 6 — THE LUCY TEST: NO, AND CLAUDE CODE DOES NOT RESCUE HER

The operator's question is the right acceptance test, and it is the one that decides whether
any fix worked. I ran it rather than reasoning about it.

**Simulated a fresh install** — new directory, no repo, no config:

- `find_config_file()` → `None`. Loads without crashing. **Good, and worth stating.**
- `GoogleConfigProvider('drive').get_default_config()` → `credentials_file:
  config/google_credentials.json`, which from that directory resolves to
  `/tmp/lucytest/config/google_credentials.json`.

**So the moment Lucy authorizes Google, her OAuth token is written into whatever folder she
was standing in.** Not `~/.config`, not a keychain — wherever `cd` last left her.

**Claude Code makes this worse, not better.** It would get her *further* — creating the Cloud
project, pasting the client secret, running the flow — and then faithfully follow the
documented path and drop a live credential in her working directory, because **that is what
the library does**. An assistant cannot rescue a user from a wrong default; it executes it
competently. The failure is silent: no error, no warning, nothing to notice.

Against her filed install trace — ten minutes, no terminal, business language, one repair
surface (`SPARRING-CHALLENGE-MARIA-LUCY…` §4) — this fails on the trace's own terms, and it
fails *invisibly*, which is the worse half.

## 7 — WHY THIS IS URGENT NOW, AND NOT MERELY OLD DEBT

**It collides with RULING-406's gate one.** That ruling makes the auth scope defect
(`auth.py:56-75`) blocking for Sheets/Docs/Slides. **That fix touches the same credential
file this filing is about** — `google/config.py:316` is where both the scope-mismatch and the
wrong-location defects live.

Doing them separately means touching the credential path twice and re-consenting users twice.
**Doing them together is one migration, one re-consent, one round of user pain.** If the
location is going to change, it should change in the same act that fixes scope handling.

That is a sequencing observation for Master, not a ruling.

## 8 — WHAT I RECOMMEND, AND WHAT I DO NOT

**Recommend, in this order:**

1. **Close the gitignore gap** — two lines. Cheapest, immediate, defence-in-depth only. Does
   not fix the root cause and must not be mistaken for it.
2. **Move credential and config defaults out of cwd** to an OS-appropriate user directory.
   This is the root fix (§4), and it should ride with RULING-406's gate-one auth work (§7).
3. **Decide `.env` loading** — the question RULING-356 §5 handed to a charter that never
   took it. Wire it, or change `.env.example` to stop implying it is wired.

**I do not recommend, and explicitly flag against:**

- Touching the logging paths (§5) — already correct.
- Treating the gitignore fix as sufficient. It hides the symptom on one machine and does
  nothing for Lucy, who has no git at all.
- Rewriting the YAML config system. The operator's instinct that YAML-for-*secrets* is wrong
  is right; YAML for *settings* is fine and RULING-356 already drew that line
  (*"Settings go in YAML; secrets go here"*).

**What I do not claim:** I have not designed the migration, chosen between `platformdirs` and
a hand-rolled path, or established what happens to users with an existing
`config/google_credentials.json` when the default moves — **that migration path is real work
and it is a design question, not a ruling question.** I also have not run zeocore's gate
against any change; nothing here is implemented.

SPARRING RECON — filed 2026-08-31 against org `f37378a7`, zeocore `f315f97f`. Binds nothing.
