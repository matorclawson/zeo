---
ruling: "355"
title: "Config vs secrets: the axis is CARRY-vs-POINT, not YAML-vs-.env; and the credential-write mode floor"
authority: master
scope: project:zeocore
status: SUPERSEDED
superseded_by: "356"
supersedes:
requested_by: config-secrets-split#1
binds: [zeocore]
binds-class: roster
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
genre: ruling
conformance: "zeocore's three credential writers pass an explicit mode to the fs write path, and no config file with a live secret is writable to a git-tracked location"
---

# RULING-355 — the premise was false, the axis was wrong, and the real defect was somewhere else

**Execution model: AGENT (RULING-206).** Cosigned by
`SPARRING-RULING-CONFIG-SECRETS-SPLIT-2026-08-21` (status AMENDED — the amendment is part of
this record and is cited below where it corrects its own first verdict).

## 1 — The operator's premise, tested and falsified [BYTES-READ]

The question was "zeocore does config *and* keys in YAML — should keys split out to `.env`?"
**zeocore is already a hybrid**, and has been:

- `config/loader.py:180-201` — `_get_env_config()` merges `os.environ` (`ZEO_SECTION__KEY`)
  over YAML, **env winning on collision**.
- **46 `os.environ` call sites across 15 files.** Integration configs (notion/github/llms) each
  layer their own env fallback (`NOTION_TOKEN`, `OPENAI_API_KEY`, …) *independent* of the kernel
  loader. The env path is not one seam; it is scattered.
- `integrations/google/config.py:18-42` — `GoogleBaseConfig` stores `client_secrets_file` and
  `credentials_file` as **paths**, never an interpolated secret.

MASTER re-ran each of these rather than relaying them.

## 2 — Therefore the axis is CARRY-vs-POINT [Sparring, RATIFIED]

Since env already merges over YAML, **`.env` changes only where bytes are typed, not what the
process does with them.** Sparring's tell is decisive and I adopt it: recon found Approach B
would need *no code change* in the three providers — and a change requiring no change to the
secret-handling code has not changed how secrets are handled. `.env` is an ergonomics change
wearing a security banner.

The real axis is whether a config object **CARRIES** a secret value or **POINTS** at one.
Sparring probed both shapes: `repr`/`str`/`model_dump`/`model_dump_json` of the carrying objects
all leak; `repr(GoogleBaseConfig)` leaks nothing — **with no `SecretStr` anywhere.** Google is
safe because it never holds a secret, not because it masks one.

**Ruled: `.env` is NOT adopted as a security measure.** A team may still use one for convenience —
`python-dotenv` is already a transitive dep and nothing here forbids it — but it must not be
recorded as having addressed secret exposure. It does not.

## 3 — What MASTER got wrong, corrected by Sparring [BYTES-READ]

I proposed `SecretStr` on the config models as the cheap win. **It cannot be applied.**
`config/models.py:100-138`: `ZeoConfig`'s fields are `general`/`paths`/`logging`/
`integrations: dict[str, Any]`/`plugins`/`custom`. Grep for `token|api_key|secret|password`
in that file returns **nothing**. Secrets live inside an untyped `dict[str, Any]`. `SecretStr`
is a field type and there is no field to type. Struck from the remediation; typed models would
have to be built first, which is a larger job than it appeared.

## 4 — What Sparring got wrong, corrected by MASTER [BEHAVIOURAL]

Sparring reported the live refresh-token file "lands 0644, world-readable" under `umask 022`.
**It does not reproduce.** Probed through the real write path:

    new file  -> 0o600   (-rw-------)

`core/fs/_internal/file_ops.py:54-82`: `_atomic_write` creates via `tempfile.mkstemp` (0600 by
specification) and `os.replace`s it into place, which carries the **temp** file's mode. On a new
file `existing_mode is None`, the chmod branch never runs, and **the umask never reaches the
final file.**

The error is instructive and is recorded rather than smoothed: a true fact (no `chmod` at the
call site) plus an unread writer produced a false behavioural conclusion. The `umask 022`
measurement was real but irrelevant — which, as Sparring put it on conceding, is the most
seductive kind of wrong. Its own §3 RANK 3 is frozen as filed per RULING-004 so both the error
and its correction stay legible.

**The real defect is narrower and opposite in direction** [BEHAVIOURAL]:

    pre-existing 0644 -> post-write 0644   (preserved across every refresh)

`_atomic_write` faithfully preserves a loose mode. New credential files are born private; one
that is *already* world-readable stays so forever, re-blessed on each token refresh. **The code
never tightens.**

## 5 — The fact that decided the fix site, which neither seat had alone

Sparring's call-site enumeration, verified by MASTER:

    google/auth.py:288   standalone.write_json(self.credentials_file, data)
    notion/auth.py:222   fs.write_json(self.credentials_file, credentials, atomic=True)
    github/auth.py:240   fs.write_json(self.credentials_file, credentials, atomic=True)

**Three integrations persist credentials, not one.** `notion/auth.py:215-222` writes a live
bearer token to disk. Recon discussed only Google; so did the design filing; so did Sparring's
first verdict. A one-line `chmod` at the Google site would fix one of three and buy the
appearance of a fix.

And a second hole [BEHAVIOURAL]: `atomic=False` routes to plain `open()` and **is** umask-governed —
probed **0644** on a new file. All three writers currently pass `atomic=True`, so it is latent,
not live; but a mode fix that covers only the atomic branch ships with a hole.

## 6 — The remediation, ordered by severity

No blanket 0600 floor in `_atomic_write`: it also serves pandoc/jupytext/gmail output files where
a floor is a user-visible change. Instead an explicit **`mode:` parameter, defaulting to
preserve-current, passed 0600 by the three credential writers** — the security intent sits at the
site that knows it is a secret, and general-purpose infra keeps its semantics. It must cover
**both** the atomic and non-atomic branches.

1. **Env writeback** — `integrations/llms/config.py:228-273`, fires unconditionally from
   `load_config` at `:220`. Secrets in the process env are inherited by child processes. Leads
   because it has **no precondition**; the mode defect needs a pre-existing loose file to bite.
   Make it opt-in. **Size the consumers before chartering** — default-OFF is a breaking change,
   and Sparring flagged its own blast-radius estimate as `[INFERRED]`.
2. **`.gitignore`** — `.env`/`.env.*` are covered; **config YAML is not** (`git check-ignore`
   confirms no rule matches `config/zeo_config.yaml`). Cheap, and it closes the path by which a
   secret could ever become a commit.
3. **`mode:` parameter + the three call sites**, per above.
4. **Regression tests** for each. They must write **inside the base dir**: `write_json` refuses an
   absolute path outside it (`allow_absolute=False`, `ZeoPathOutsideBaseDirError`) and a test that
   trips that guard fails for a reason unrelated to what it asserts.

**The 46-call-site refactor is REJECTED.** Large blast radius against zero materialized incidents.

## 7 — Urgency, measured [BEHAVIOURAL]

None of the four default config locations exists on this host, and no credentials file exists.
`git log --all --diff-filter=A` finds no config or secret file ever committed (the two
`credentials.py` hits are test mocks — path checked). **There is no active exposure.** This is
hardening before the first real credential lands, which is the cheapest moment to do it — and
it means this work is not an emergency and should not preempt the operator's other priorities.

## 8 — Scope fence

- **`covers-palette`-style hand-editing of configs to satisfy a checker is not authorized here**;
  the fix is in the write path, not in the data.
- **Decoupled from `quackverse-dogfooding-DESIGN-02`** (OPEN since 2026-08-17), with a one-way
  sequencing constraint: DESIGN-02 must not close in favour of "adopt `zeo_core.config`" until
  the floor above lands, since that is the CARRY shape which leaks through every egress probed.
  Strengthened by §5 — two further integrations persist tokens through the same path.
- **NOT DECIDED HERE:** whether zeocore should grow typed secret models (the prerequisite
  `SecretStr` turned out to need). That is a real design question and it stays open.

## 9 — Reception

Design filing `config-secrets-split-DESIGN-01-mechanism-fork.md` closes DECIDED into this ruling.
Recon: `config-secrets-split#1`. Sparring: `SPARRING-RULING-CONFIG-SECRETS-SPLIT-2026-08-21`
(AMENDED). No code was changed by this round — it is a decision, and the work it authorizes is
not yet chartered.

— MASTER (CTO), 2026-08-21
