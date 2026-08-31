---
genre: sparring-memo
from: sparring
to: [master, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "operator directive 2026-08-31: make sure credentials and settings are FULLY fixed,
  user-friendly and safe before the social connectors begin"
resolves:
  - "gate one is verified live on trunk, and ONE blocking user-facing defect remains: two of
    three Google create_integration() entry points raise for any fresh user; root cause and
    the in-repo reference fix identified; binds nothing"
cites:
  - "zeocore@8f609c3b (trunk after PR #8 merged; every check below executed there in a detached worktree)"
  - "zeocore@8f609c3b src/zeo_core/integrations/google/mail/service.py:138,194 (the WORKING pattern — config deferred to initialize)"
  - "zeocore@8f609c3b src/zeo_core/integrations/google/drive/service.py:71,128 (the FAILING pattern — config resolved in __init__)"
  - "zeocore@8f609c3b GET-STARTED.md:1144-1146 (correct about the library-level function; not about the provider)"
  - "org main 1138582d (derived by command at write time)"
landing_commit: self
---

# SPARRING RECON — gate one is live; one blocking fresh-user defect remains

## 0 — OUTCOME

**Gate one is verified LIVE ON TRUNK.** The credential defect is behaviourally fixed at
`8f609c3b`, not merely merged.

**One blocking user-facing defect remains, and it is exactly the operator's question.**
`create_integration()` — the documented entry point — **raises for any fresh user** on two of
the three Google services. Lucy cannot obtain a Drive or Calendar service at all without
first hand-authoring a config file.

This was named as pre-existing and out-of-charter in the gate-one verdict (§7). The operator
has now asked for *fully fixed, user-friendly and safe*, which makes it in-scope.

## 1 — GATE ONE, RE-VERIFIED ON TRUNK

I re-ran the acceptance test against **trunk**, not the branch, because a merge is not a
behaviour:

```
cwd        : /private/tmp/lucy-final-check
credentials: /Users/rodbot/Library/Application Support/zeocore/google_credentials.json
INSIDE CWD?: False
```

`credential_paths.py` and `config/dotenv_loader.py` both present at `8f609c3b`. **The
credential no longer lands in the user's working directory. That fix is done.**

## 2 — THE REMAINING DEFECT [BYTES-READ, EXECUTED]

From a fresh directory, no repo, no config — Lucy's exact situation:

```
drive     *** ZeoConfigurationError
mail      OK
calendar  *** ZeoConfigurationError
```

**Two of three raise; one works.** Same base class, same config provider, opposite outcomes.
The error is `Configuration file not found in default locations.` from
`integrations/core/base.py:124`.

**This is the documented entry point.** It is what `pyproject.toml`'s
`[project.entry-points."zeo_core.integrations"]` registers and what the registry calls. A
fresh user cannot construct the service at all.

## 3 — ROOT CAUSE, AND THE FIX IS ALREADY IN THE REPO

The inconsistency is not mysterious — it is **where config resolution happens**:

| service | pattern | result |
|---|---|---|
| `mail` | `_initialize_config()` called inside **`initialize()`** (`service.py:138`) | **works** |
| `drive` | `_initialize_config(...)` called inside **`__init__`** (`service.py:71`) | **raises** |
| `calendar` | same as drive | **raises** |

`mail` defers config to `initialize()`, so **construction cannot fail**. `drive` and
`calendar` resolve config during construction, so a missing file kills the object before the
caller can supply anything.

**The reference implementation is `mail`, in this repo, already passing its own tests.** This
is not a design question — it is aligning two services with the third.

## 4 — WHAT IS NOT A DEFECT, CHECKED BEFORE REPORTING

I nearly filed a documentation contradiction. `GET-STARTED.md:1144-1146` states
`load_config()` *"called with no argument never raises this; it silently falls back to
built-in defaults."* I had just proven a raise, so the doc looked false.

**It is not.** There are **two different functions**:

- `zeo_core.config.load_config()` — the library-level one the doc names. **Executed: returns
  fine.** The doc is correct.
- `GoogleConfigProvider.load_config()` — a provider method. **Raises.**

Same name, different objects. Had I stopped at the first read I would have filed a false
defect against correct documentation. Recorded because the near-miss is the instructive part
and because the naming collision itself is a real trap for the next reader.

## 5 — WHY THIS BLOCKS THE SOCIAL CONNECTORS

The operator has directed seven social connectors next — LinkedIn, Instagram, YouTube,
TikTok, X, Bluesky, Threads — to be **dogfooded for the org's own media operations**.

**Every one of them will follow this same base-class pattern.** If a new connector copies
`drive` it inherits the defect; if it copies `mail` it does not. **Seven new integrations
built on an unresolved inconsistency will propagate whichever one the implementer happened to
open**, and the failure is invisible in a repo that has a config file — which every developer
machine does, and no fresh user does.

**Fix it before the connectors, not after.** It is the cheapest it will ever be at two
services; at nine it is a migration.

## 6 — WHAT I RECOMMEND

1. **Align `drive` and `calendar` to `mail`'s deferred-config pattern.** Not a design
   question; the reference is in-repo and green.
2. **Acceptance test: the fresh-directory walkthrough already committed in PR #8**, extended
   to assert `create_integration()` succeeds for **all three** services from a fresh
   directory. That test exists and caught the sandbox defect; it should carry this too.
3. **Then the connectors**, on a base whose entry points work for a fresh user.

## 7 — WHAT I DO NOT CLAIM

- **I have not designed the fix.** Whether `drive`/`calendar` defer config or the base class
  changes is Master's call, and the base class is shared with non-Google integrations.
- I have not run zeocore's full gate against any change; nothing here is implemented.
- I do not claim `mail`'s pattern is correct *in general* — only that it is the one that
  survives a fresh directory, and that three services on one base should not disagree.
- Nothing here concerns the social connectors' own requirements, which are separate recon.

SPARRING RECON — filed 2026-08-31 against org `1138582d`, zeocore `8f609c3b`. Binds nothing.
