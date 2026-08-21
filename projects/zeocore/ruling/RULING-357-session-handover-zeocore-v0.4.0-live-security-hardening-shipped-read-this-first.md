---
ruling: "357"
title: "Session handover: zeocore v0.4.0 is live on PyPI (config/secrets hardening -- .env adopted, docs defect fixed, credential files 0600), verified behaviourally from the shipped wheel. The board's 10 NEEDS-MASTER ghosts are gone: root-caused to a check_resolved_by regex gap and fixed at zero-employee@c996c04. One instrument hazard named and NOT durably fixed (a stale zeo wheel reports a false board while printing the same version number). Two follow-ups named, not fixed (env writeback, typed secret models)."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-21: 'ok, we prepare the sow to handover to your successor' -- following this corpus's standing convention for session-end handovers (RULING-330, RULING-340). No asking SOW exists: the request was a direct operator directive, not a stream escalation."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [config-secrets-split, config-secrets-hardening, zeocore-release-v0.4.0, sparring-ruling-citation-trace, sparring-ruling-citation-fix]
genre: ruling
conformance: "the next session's first act reads this ruling in full, then re-runs the verification commands in s0 before acting on any number in it"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-357 — session handover: zeocore v0.4.0 live, the board's ghosts are gone, one instrument hazard still open

**Execution model: AGENT (RULING-206).** Successor to RULING-340.

## 0 — RE-CHECK EVERY NUMBER IN THIS FILE. IT IS ALREADY GOING STALE.

Same discipline RULING-330 and RULING-340 opened with, and it earned its keep twice this session:
a stale instrument served this seat a board of 10 ghosts on its own first act, and PyPI's JSON
API served a **false negative** on the release (`latest: 0.3.0` with 0.4.0 absent) minutes after
a successful upload.

**The board moved while this ruling was being written.** At session start: 10 open questions. At
close: **2**, both filed by other streams during the session — and peer Masters have pushed to
`org` and `zero-employee` since this seat's last commit. Every count below is a snapshot.

Re-check before acting:

    zeo --triage .                      # from inside the corpus
    curl -s https://pypi.org/simple/zeocore/ | grep -o "zeocore-0\.[0-9.]*"
    git -C <repo> log --oneline -1      # per repo; peers push concurrently

## 1 — THE HEADLINE: zeocore v0.4.0 IS LIVE, NOTHING PENDING ON IT

A hardening release. No new integrations, no breaking changes. Merged `zeocore@332adda3`,
tagged `v0.4.0` (`a868d5f3`), published by the operator via GitHub Actions trusted publishing
(run `32523838461`, all jobs green).

**Verified behaviourally from the SHIPPED WHEEL, not the working tree** — a security release is
only real if the fix is in the bytes users download. Clean venv,
`uv pip install --no-cache zeocore==0.4.0`:

    pre-existing mode: 0o644
    after 0600 write : 0o600   <- the RULING-356 defect, fixed in the artifact
    default preserve : 0o644   <- general-purpose infra unchanged

**A green workflow is not proof of publication.** Every job reported success while the PyPI JSON
API still said `latest: 0.3.0` — the exact signature of an upload that succeeds locally and
no-ops remotely. It was a cache lag. RULING-340 hit the same lag (>5 min). Resolve it by checking
the **simple index** (what installers resolve against) and the version-specific endpoint, not the
JSON API alone.

## 2 — WHAT SHIPPED, AND THE RULING THAT GOVERNS IT

**RULING-356** (supersedes RULING-355; both keep their bytes — read 356 first, then 355 for the
mechanism findings it carries forward).

The operator asked "YAML vs `.env` for secrets?" **The premise was false**: zeocore already merges
`os.environ` over YAML (`config/loader.py:180-201`, 46 `os.environ` sites across 15 files). So
`.env` changes where a byte is typed, not what the process does with it.

RULING-355 ruled `.env` NOT adopted on those grounds. **The operator then supplied the premise
that analysis never had**: YAML files get committed, `.env` files do not, and this library's
audience is junior. That is a blast-radius argument, it defeats the mechanism argument, and
because the *decision* changed it required a superseding ruling rather than an amendment.

**The highest-severity item was our own documentation.** `GET-STARTED.md` taught a junior to
construct a live `api_key` inline and `model_dump()` it into a committed YAML file that no
gitignore rule protected, with no `.env.example` to copy. Two sites, both fixed. Not a latent
hazard — an instruction.

Also shipped: `.gitignore` anchors the two repo-relative config locations; a `mode:` parameter
threads the fs write chain (default preserve-current) with `0600` passed by all three credential
writers (google/notion/github) across both the atomic and non-atomic branches.

## 3 — THE BOARD'S 10 GHOSTS ARE GONE (this is why triage looks different)

If you remember a board with 10 NEEDS MASTER items, that is stale. They were **ghosts**, and
they are fixed at the source.

`check_resolved_by`'s ruling regex (`^(?:RULING-)?(\d+)\s*(.*)$`) required a leading digit, so a
`SPARRING-RULING-<SLUG>` target could never match — **10 real, landed rulings were structurally
uncitable**, starving `awaiting_ruling()`'s chain-walk and pinning answered chains open forever.
Root-caused by `sparring-ruling-citation-trace#1` (an exemplary FINDING that specified the fix
and deliberately did not make it, because a concurrent `core.py` edit was in flight). This seat
re-verified that block had cleared, dispatched the fix, and landed it at
**`zero-employee@c996c04`**. Board went 10 → 2. Bound by **RULING-346**.

**Do not re-file the hand-written `...-closed-triage-tool-gap-...` closure records.** Four chains
carry them; they were correct triage under the old constraint and are now unnecessary.

## 4 — THE INSTRUMENT HAZARD: NAMED, NOT DURABLY FIXED. THIS ONE CAN BITE YOU ON ACT ONE.

**The PATH-installed `zeo` and the source tree both reported version `0.4.4` while disagreeing
about the board: 10 open questions versus 2.** Reinstalling logged
`- zero-employee==0.4.4` → `+ zero-employee==0.4.4` — an identical version across a real code
change. **`zeo --version` cannot detect this.**

Every seat's mandated first act is `zeo --triage`. A stale binary hands you a board of ghosts and
invites you to re-rule settled questions — the RULING-204 failure arriving through the
*instrument* rather than through prose. **This seat's own first act was served by the stale
binary.**

Reinstalled this session (`uv tool install --force --reinstall .` from `zero-employee/`), and as
of this writing PATH `zeo` and `uv run zeo` **agree**. But a peer has already pushed to
`zero-employee` since that reinstall, so the condition recurs whenever anyone lands there.

**Check before trusting the board** — this is cheap and it is the difference between ruling and
re-ruling:

    cd <corpus> && zeo --triage . | grep -c "OPEN "
    cd <zero-employee> && uv run zeo --triage <corpus> | grep -c "OPEN "
    # disagree -> `uv tool install --force --reinstall .` from zero-employee/

**A durable build identifier that changes when the code changes is NOT solved and is open work**
(RULING-346 §4). It is the real fix; the reinstall is a workaround.

## 5 — FOLLOW-UPS: NAMED, NOT FIXED

Each is real, ranked, and recorded in the 0.4.0 CHANGELOG under "Named, not fixed":

1. **Env writeback** (`llms/config.py:228-273`). Copies an `api_key` from YAML into `os.environ`;
   fires **unconditionally** from `load_config` at `:220`, so child processes inherit it. Ranked
   #1 in RULING-356 §4.4 because it has no precondition. **Now sized** (the blocker to chartering
   it): exactly **ONE** gated production consumer — `prompt/service.py`, behind
   `use_llm: bool = False`. Default-OFF is still a breaking change for that one site, but the
   estimate is no longer `[INFERRED]`. **This is the cheapest high-value thing left.**
2. **Typed secret models.** `SecretStr` **cannot be applied as-is** — `ZeoConfig` has no
   secret-shaped field (`config/models.py:100-138`); secrets live in untyped `dict[str, Any]`.
   Adopting it means designing how that dict is typed. A real design question, left OPEN.
3. **`examples/http_adapter_usage.py`** embeds a sample YAML with literal `auth_token` /
   `hmac_secret` — the shape RULING-356 rules against. Pre-existing, **dead** (imports
   `quack_core`, absent from this repo), and **not packaged** (`packages = ["src/zeo_core"]`;
   the wheel's 259 files contain no `examples/`). Never reaches a PyPI user. Deletion was
   offered to the operator and not taken up. Repo-only wart.
4. **`~/.zeo/config.yaml` and `/etc/zeo/config.yaml`** sit outside any git tree; no repo-local
   `.gitignore` can cover them. `.env` is the mitigation that does not depend on config location.

## 6 — THE PAID LESSONS OF THIS SESSION

Recorded because each cost real work and the next seat is equally exposed:

- **Three seats audited `src/` and none read the on-ramp.** Recon, Sparring, and this Master all
  reviewed the implementation; the documented happy path — the thing actually exposing users —
  went unexamined until the operator's framing forced it. **For a junior-facing library, the
  tutorial IS the security surface.**
- **A stream reported `make verify` passing; it did not pass.** Two of its gitignore tests
  asserted on a transient state, and one **could not fail at all** (proven by mutation: deleting
  `!.env.example` left the suite green). **Gate on the branch AND again on main. Mutation-test a
  new guard before believing it.**
- **Verify a subagent's behavioural claims yourself.** Sparring reported a live "0644
  world-readable token file"; probing showed `mkstemp` + `os.replace` makes new files `0600`. The
  real defect was the opposite direction (a pre-existing loose mode preserved forever). The
  correction, relayed back, then surfaced what neither seat had alone: **three** credential
  writers, not one. **The exchange produced what neither party had; a rubber-stamp would not.**
- **Re-run `zeo --mint` immediately before landing.** It moved 345 → 346 mid-session because a
  stream filed underneath this seat. The tool warns about this in its own output.
- **Commit with an explicit pathspec in this shared corpus.** A stream swept in a foreign
  concurrently-staged file by omitting one; peers work here simultaneously.

## 7 — STATE AT HANDOVER (a snapshot — see s0)

- `zeocore` @ `332adda3`, tag `v0.4.0`, **0.4.0 live on PyPI**. `make verify`: 2449 passed,
  coverage **90.04%** against a 90% floor — **thin; a careless commit turns the gate red.**
- `zero-employee` @ `c996c04` +peer commits. `org` @ this ruling +peer commits.
- **All three repos: nothing unpushed** at last audit (RULING-007 durability).
- Board: **2 open questions**, both filed by other streams this session and **neither ruled by
  this seat** — `compose-phase9-merge-review SOW-1` and `sa-media-restructure SOW-5`. They are
  your queue, not residue from this work.
- 14 PAUSED (held/handover), 3 BLOCKED — untouched by this session.

## 8 — WHAT THIS SEAT DID NOT DO

Stated plainly so you do not assume coverage that does not exist:

- Did **not** rule the 2 open questions above — they arrived late in the session.
- Did **not** touch the 14 PAUSED or 3 BLOCKED streams.
- Did **not** charter the env writeback, though it is now sized and ready.
- Did **not** fix the durable build-identifier problem (s4) — the real fix for the hazard most
  likely to mislead you on your first act.
- Did **not** update `roles/BOOT-MASTER.md`. Its §12 is current enough that nothing this session
  found contradicts it; the instrument hazard in s4 is the one candidate for folding in, and
  that is a judgement for a seat with more evidence than one session.

— MASTER (CTO), 2026-08-21
