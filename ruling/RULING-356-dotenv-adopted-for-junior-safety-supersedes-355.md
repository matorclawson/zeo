---
ruling: "356"
title: ".env IS adopted, on blast-radius and audience grounds; and our own docs teach the unsafe pattern"
authority: master
scope: project:zeocore
status: ACTIVE
supersedes: "355"
requested_by: config-secrets-split#2
binds: [zeocore]
binds-class: roster
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
genre: ruling
conformance: "a junior following GET-STARTED.md end to end never types a secret into a YAML file, and a secret typed into the wrong file is refused by a gitignore rule rather than by the user's attention"
---

# RULING-356 — the mechanism argument was right and answered the wrong question

**Execution model: AGENT (RULING-206).** Supersedes RULING-355, which keeps its bytes.

## 1 — What changed, and why this supersedes rather than amends

RULING-355 §2 ruled that **".env is NOT adopted as a security measure"** on the ground that
zeocore already merges env over YAML, so `.env` changes only where bytes are typed and not what
the process does with them.

**That mechanism analysis was correct and remains correct.** It is not retracted. What it got
wrong is the question it answered. It reasoned about the runtime and never asked **who is
holding the file, and what happens when they push.** The operator supplied the missing premise:

> "Most yaml files tend to be committed and nobody thinks about excluding yaml from the
> gitignore… our users are very junior and we want to provide best in class security for them."

That is a **blast-radius** argument, not an ergonomics one, and it defeats §2. The decision
itself changes, so doctrine requires a successor, not an in-place amendment
(`ruling-authoring-SKILL.md`, "Amending vs superseding"). RULING-355's body stands unedited so a
future reader can see why the narrower shape existed.

## 2 — The asymmetry that decides it [BYTES-READ]

A secret's exposure is not set by how the process reads it. It is set by **what happens on
`git add .`** — and the two file types are not symmetric:

- `.env` is ignored **by this repo already** (`.gitignore:40-42`: `.env`, `.env.*`,
  `!.env.example`), by essentially every framework template, and by every tutorial a junior will
  read. It arrives **pre-defended by convention**.
- Config YAML is matched by **no rule** in this repo — `git check-ignore config/zeo_config.yaml`
  returns nothing (verified, RULING-355 §6.2). It arrives **naked**.

For a senior who reads `loader.py` before typing a key, the two are equivalent, which is what
RULING-355 measured. For a junior who types a key where the docs point and then commits, they
are not remotely equivalent. **Defaults are the whole product for this audience.**

## 3 — The finding that makes this urgent: our own docs teach the unsafe pattern [BYTES-READ]

Found while testing the operator's claim, and neither recon, Sparring, nor RULING-355 caught it —
all three examined the library and none read the on-ramp a junior actually follows:

- **`GET-STARTED.md:690`** hands the user a config model with a plain `api_key: str` field.
- **`GET-STARTED.md:696`** then calls **`.model_dump()`** on it — precisely the egress Sparring
  proved leaks in cleartext.
- **There is no `.env.example`** in the repo (verified absent). Nothing offers the safe path.

So the documented, copy-pasteable happy path teaches a junior to put a live secret into a config
object whose own serializer leaks it, in a file no `.gitignore` rule protects. This is not a
latent hazard. It is an **instruction**.

**This is the highest-severity item in the round** and it reorders RULING-355 §6. A leak here
needs no attacker, no misconfiguration, and no pre-existing loose file — only a junior doing
exactly what we told them.

## 4 — What is now ruled

**§4.1 `.env` IS adopted as the documented home for secrets in zeocore.** Not because it changes
runtime behaviour (it does not — RULING-355 §1 stands), but because it changes what a mistake
costs. Secrets go in `.env`; settings go in YAML; the docs teach only that split.

**§4.2 The gitignore rule is defence in depth, not the fix, and it is still required.** Add
config-YAML patterns per RULING-355 §6.2. A junior who ignores the docs and types a key into
`config/zeo_config.yaml` must be stopped by a **rule**, not by their own attention. Convention
protects the user who follows it; the rule protects the one who does not.

**§4.3 `GET-STARTED.md:685-700` is a defect and is fixed as part of this work**, not deferred to
a docs pass. Ship a `.env.example`. The worked example must read a secret from the environment,
never construct one inline. This now leads the remediation order.

**§4.4 RULING-355 §6's ordering is revised.** New order:

1. **Docs + `.env.example`** (§3) — the only item that is actively instructing users today.
2. **`.gitignore` config-YAML patterns** (§4.2) — near-free, closes the commit path.
3. **Env writeback opt-in** (RULING-355 §6.1) — still requires its consumers sized before
   chartering; default-OFF remains a breaking change and that estimate is still `[INFERRED]`.
4. **`mode:` parameter + the three credential writers** (RULING-355 §5) — google/notion/github,
   covering the `atomic=False` branch.
5. **Regression tests**, writing inside the base dir (`allow_absolute=False`).

**§4.5 The 46-call-site refactor stays REJECTED.** Unchanged from RULING-355. Adopting `.env` as
the documented home does not require rewriting how 46 sites read config; the scattered env
fallbacks already resolve from the environment, which is exactly where `.env` lands.

## 5 — What is still NOT decided

- **Typed secret models** (`SecretStr` and its prerequisite) remain open, per RULING-355 §8.
  §3's `model_dump()` leak strengthens the case but does not decide it, and nothing here should
  be read as pre-empting that design.
- **Whether `.env` loading is wired into the library or left to the user's shell/tooling.**
  `python-dotenv` is already a transitive dependency but is **not** an app-level dep, and adding
  a load-on-import is a behavioural change with its own blast radius. The charter must decide
  this explicitly rather than letting an implementer pick.

## 6 — Standing correction to how this round was run

Recon, Sparring, and this seat all reasoned about `src/`. **None of us read the on-ramp** until
the operator's framing forced the question. For a library whose stated audience is junior, the
documented happy path IS the security surface, and reviewing the implementation while skipping
the tutorial measures the wrong artifact. Recorded here because the next seat will be tempted
the same way.

## 7 — Reception

Supersedes RULING-355 (status SUPERSEDED, superseded_by 356; body unedited). Its mechanism
findings (§1 the hybrid, §4/§5 the mode behaviour and three credential writers, §7 the measured
absence of active exposure) all survive and are carried forward. Sparring's
`SPARRING-RULING-CONFIG-SECRETS-SPLIT-2026-08-21` (AMENDED) stands; its CARRY-vs-POINT reframe is
reinforced by §3, which is a live instance of CARRY leaking through `model_dump()`.

— MASTER (CTO), 2026-08-21
