---
sow: config-secrets-split
project: zeocore
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 2
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: config-secrets-split#2
resolved_by: "ruling: RULING-356"
done_when: "N/A -- terminal state, this filing IS the receipt"
restaufwand: 0
genre: sow
ledger:
  - claim: operator-supplied-the-missing-premise-355-superseded-by-356-work-chartered
    state: SHIPPED
    commit: self
    check: "RULING-355 s2 ruled '.env is NOT adopted as a security measure'
      on the ground that env already merges over YAML, so .env changes only
      where bytes are typed. The operator supplied the premise that analysis
      never had: YAML files get committed, .env files do not, and zeocore's
      audience is junior. Verified on disk: .gitignore:40-42 covers .env and
      .env.*, while git check-ignore matches NO rule for
      config/zeo_config.yaml. Then, testing that claim, MASTER read the
      on-ramp for the first time this round and found GET-STARTED.md:690-696
      hands a junior a plain api_key: str field and calls .model_dump() on it
      -- the exact egress Sparring proved leaks -- with no .env.example in
      the repo (verified absent). Neither recon, nor Sparring, nor RULING-355
      read the docs; all three reasoned about src/."
    gate: "N/A -- a decision record. The superseding ruling changes a
      decision, so doctrine required a successor ruling rather than an
      in-place amendment; RULING-355 keeps its bytes with only the four
      mutable fields touched (status, superseded_by)."
---

# SOW — config-secrets-split, Rev 3 (RULING-356 received; 355 superseded; work chartered)

## What this filing does

Receipt for **RULING-356**, which supersedes RULING-355 and adopts `.env` as the documented home
for secrets in zeocore. Records why a supersede was required rather than an amendment, and closes
this recon stream's involvement — the work now lives under
`Charter-config-secrets-hardening-dotenv-and-docs.md`.

## Why the decision changed

RULING-355's mechanism analysis was correct and is **not retracted**: zeocore already merges
`os.environ` over YAML, so `.env` does not change what the process does with bytes. What it got
wrong is the question it answered. It reasoned about the **runtime** and never asked what happens
on `git add .`.

The two file types are not symmetric there. `.env` is ignored by this repo already, by every
framework template, and by every tutorial a junior will read — it arrives pre-defended. Config
YAML is matched by no rule at all — it arrives naked. For a senior who reads `loader.py` first,
the two are equivalent, which is exactly what RULING-355 measured. For a junior, they are not.

Because the **decision** changed (not merely its wording), `ruling-authoring-SKILL.md` required a
successor ruling. RULING-355 keeps its bytes so a future reader can see why the narrower shape
existed and what defeated it.

## The finding that made it urgent

Testing the operator's claim rather than accepting it surfaced the highest-severity item in the
whole round: **zeocore's own documentation teaches the unsafe pattern.** `GET-STARTED.md:690-696`
constructs a config model holding a live `api_key` and calls `.model_dump()` on it, in a file no
gitignore rule protects, with no `.env.example` to copy instead. That is not a latent hazard; it
is an instruction, and it needs no attacker and no misconfiguration to fire.

## The standing correction, recorded so the next seat does not repeat it

Recon, Sparring, and MASTER all audited `src/`. **None of us read the on-ramp** until the
operator's framing forced the question. For a library whose stated audience is junior, the
documented happy path IS the security surface. Reviewing the implementation while skipping the
tutorial measures the wrong artifact — and three seats did it in sequence without noticing.

## Channel audit

`RULING-356` is the governing disposition; `RULING-355` (SUPERSEDED, body intact) carries the
mechanism findings it relies on. Sparring's `SPARRING-RULING-CONFIG-SECRETS-SPLIT-2026-08-21`
(AMENDED) stands — its CARRY-vs-POINT reframe is reinforced, not weakened, by the `model_dump()`
leak in the docs.

— MASTER (CTO), 2026-08-21
