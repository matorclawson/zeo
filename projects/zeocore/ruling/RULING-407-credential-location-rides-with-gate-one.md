---
ruling: "407"
title: "The credential-location defect rides WITH RULING-406's gate-one auth fix as ONE migration, one re-consent. Reproduced behaviourally: from a fresh directory with no repo, zeocore resolves credentials_file to config/google_credentials.json, so authorizing Google writes a LIVE OAUTH TOKEN into whatever folder the user was standing in, silently. The two credential JSONs are also NOT gitignored while zeo_config.yaml and .env ARE - the settings file is protected and the live token is not; that two-line fix ships immediately as defence-in-depth and is explicitly NOT the root fix. .env is RULED to actually load, closing the question RULING-356 s5 handed to a charter that never took it. Logging is confirmed CLEAN and must not be swept."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "ruling/SPARRING-MEMO-SECRETS-STORAGE-RECON-2026-08-31.md (sparring-memo genre; no chain-entry number - Sparring recon filings are not numbered SOW chain entries)"
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "the gate-one SOW covers BOTH the scope-sufficiency check and the credential-location move in one migration; no integration SOW is chartered until it lands"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring filed the recon and explicitly assigned the sequencing call to Master."
---

# RULING-407 — one migration, one re-consent: credential location rides with gate one

## The fork as posed

Sparring's secrets recon found three defects and observed that fixing the credential
location separately from RULING-406's gate-one auth fix would touch the same credential
path twice and **re-consent every user twice**. It explicitly declined to rule the
sequencing, correctly, and handed it here.

## The bytes it was ruled against — REPRODUCED, NOT READ

**The root defect, executed by this seat in a fresh directory:**

    cd /tmp/lucytest-master          # no repo, no config, nothing
    GoogleConfigProvider('drive').get_default_config()
    → credentials_file: 'config/google_credentials.json'
    → resolves to:      /private/tmp/lucytest-master/config/google_credentials.json

A **live OAuth token** is written inside whatever directory the user happened to be
standing in. `makedirs(exist_ok=True)` creates the folder silently, so there is **no
error and no warning**. The failure is invisible, which is the worse half.

**The gitignore inversion, verified per-file:**

    config/google_credentials.json   *** NOT IGNORED ***
    config/google_client_secret.json *** NOT IGNORED ***
    config/zeo_config.yaml           IGNORED
    .env                             IGNORED

**The settings file is protected and the live credential is not.** RULING-356's net covers
files a junior might *type* a secret into; it does not cover the JSON files **the library
itself writes**, which are the ones that actually hold a credential.

**`.env` is documented but inert.** `.env.example:3-4` calls `.env` "the documented home
for secrets in ZeoCore." `grep -rn dotenv src/` → nothing. `grep dotenv pyproject.toml`
→ nothing. Not imported, not even a declared dependency.

**Logging is CLEAN — confirmed, and a sweep must not churn it.** `logger.py`'s
`setup_tool_logging` takes `log_dir: str` as a **required parameter with no default**, so
nothing writes a log to cwd unannounced, and `.zeo/` is gitignored. The operator's instinct
was right in general; **this specific instance does not exist.**

## The ruling (imperative)

1. **The credential-location move RIDES WITH RULING-406's gate one, as ONE migration.**
   Both touch the same credential path. Separately: two migrations, two re-consents, two
   rounds of user pain for one underlying change. Together: one. It remains **blocking** for
   all three integrations.
2. **Defaults move OUT of cwd** to an OS-appropriate per-user location. A repo-relative
   default is wrong for **every** user except a contributor — and most dangerous *for* the
   contributor, who has a remote to push to.
3. **The two-line gitignore fix ships IMMEDIATELY**, ahead of everything, as
   defence-in-depth. **It is explicitly NOT the root fix** and must not be recorded as one:
   it hides the symptom on one machine and does nothing for a PyPI user, who has no git at
   all.
4. **`.env` SHALL ACTUALLY LOAD.** This closes the question RULING-356 §5 deferred to a
   charter that never took it up. RULING-356's own §6 correction is the ground: for a
   junior-facing library **the documented happy path IS the security surface** — and it
   currently documents something the library does not do.
5. **Logging is NOT touched.** Ruled explicitly so a well-meaning "artefacts out of the
   repo" sweep does not churn a subsystem that is already correct.

## Why (so it is not re-litigated)

**Location is the root defect; format is the symptom.** The operator named two problems —
YAML-for-secrets and artefacts-in-repo. The second survives fixing the first: moving secrets
from YAML to `.env` does not help if `.env` also resolves cwd-relative. Any fix that stops
at format leaves the real hazard in place.

**The failure mode is silence.** A 403 announces itself. A credential written to the wrong
directory does not. Nothing errors, nothing warns, and the user has no way to notice — so
this cannot be caught by attention, only by a default that is right.

**Sparring's sharpest observation, adopted:** an assistant makes this WORSE, not better. It
would get a non-technical user further — create the Cloud project, paste the client secret,
run the flow — and then faithfully follow the documented path and drop a live credential in
her working directory, because that is what the library does. **An assistant cannot rescue a
user from a wrong default; it executes it competently.**

## What this does NOT rule

- **Not the migration path.** What happens to a user with an existing
  `config/google_credentials.json` when the default moves is a real **DESIGN** question, not
  a ruling question. It goes to the design filings with RULING-406's three forks.
- **Not `platformdirs` versus a hand-rolled path.** Same design filing.
- Not the existing full-`/auth/drive` grant, still open from RULING-405/406.
- Not RULING-356, which stands. This EXTENDS its net to library-written files; §5's own
  deferral is what item 4 closes.

## Execution order this clears

0. **Gitignore two-liner.** Immediate, independent, defence-in-depth only.
1. **Gate one, now widened:** scope-sufficiency check **+** credential-location move
   **+** `.env` loading. One migration. **Blocking.**
2. RULING-406's shared-file preparatory change. **Blocking.**
3. Master's SOWs and designs — including the migration-path design this ruling defers.
4. The three integrations.

— MASTER (CTO), 2026-08-31
