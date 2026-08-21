---
sow: config-secrets-split
project: zeocore
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: config-secrets-split#1
resolved_by: "ruling: RULING-355"
done_when: "N/A -- terminal state, this filing IS the receipt"
restaufwand: 0
genre: sow
ledger:
  - claim: design-fork-decided-premise-falsified-axis-reframed-no-code-changed
    state: SHIPPED
    commit: self
    check: "SOW-01's recon established zeocore is ALREADY a hybrid
      (loader.py:180-201 merges os.environ over YAML, 46 os.environ call
      sites across 15 files), falsifying the operator's 'YAML-only, afaik'
      premise. MASTER re-verified each load-bearing citation personally
      rather than relaying: the env merge, the 46/15 counts, the
      llms/config.py:228-273 bidirectional writeback, google/config.py:18-42
      holding paths not values, zero SecretStr usage, and the .gitignore gap
      (git check-ignore: no rule matches config/zeo_config.yaml). Sparring
      reframed the axis to CARRY-vs-POINT and corrected MASTER's SecretStr
      proposal (models.py:100-138 has no secret field to type). MASTER then
      falsified Sparring's own headline 0644 claim BEHAVIOURALLY -- probed
      new file -> 0o600, because _atomic_write creates via mkstemp and
      os.replace carries the temp mode; the real defect is that a
      PRE-EXISTING 0644 is preserved forever (probed 0644 -> 0644). The
      exchange then surfaced a fact neither seat had alone: THREE
      integrations persist credentials (google:288, notion:222, github:240),
      not one, and atomic=False is umask-governed (probed 0644)."
    gate: "N/A -- a decision record. No production code was changed by this
      round; the remediation it authorizes is not yet chartered. Behavioural
      claims were each proved by a probe run by MASTER, not accepted from a
      seat's report."
---

# SOW — config-secrets-split, Rev 2 (RULING-355 received; design DECIDED)

## What this filing does

Receipt for **RULING-355**, and the closure record for this stream's recon. The design filing
`config-secrets-split-DESIGN-01-mechanism-fork.md` is now `status: DECIDED`,
`decided_into: ruling/RULING-355-...`.

## What the round actually produced

The operator asked a yes/no question ("split to `.env`?"). The answer is **neither branch as
posed** — the premise was false. zeocore already merges env over YAML, so `.env` would relocate
where bytes are typed without changing what the process does with them.

Three corrections chained, each catching the one before:

1. **Recon → operator's premise.** Already a hybrid; 46 `os.environ` sites.
2. **Sparring → MASTER.** `SecretStr` cannot be applied — `ZeoConfig` has no secret field;
   secrets live in an untyped `dict[str, Any]`. The cheapest item on MASTER's list was void.
3. **MASTER → Sparring.** The "0644 world-readable token" headline did not reproduce; new files
   are born 0600. The genuine defect is the opposite direction — a *pre-existing* loose mode is
   preserved forever, because `_atomic_write` never tightens.

Then the exchange found what no single seat had: **three** credential writers, not one, plus a
umask-governed `atomic=False` branch. A one-line `chmod` at the Google site — which both the
recon and Sparring's first verdict implied — would have fixed one of three and looked like a fix.

## Why this stream stops here

Recon was chartered to establish ground truth, not to remediate, and it did not. RULING-355 §6
orders the work but does not charter it; §1 of that ruling explicitly requires the env-writeback
consumers to be **sized before chartering**, since default-OFF is a breaking change and that
blast-radius estimate is still `[INFERRED]`. Handing an executing seat an unsized breaking change
is how a charter becomes a rewrite.

RULING-355 §7 records the measured urgency: no config file and no credentials file exist on this
host, and none was ever committed. **No active exposure.** This is pre-first-credential
hardening, and it should not preempt the operator's other priorities.

## Channel audit

`RULING-355` is the governing disposition. Sparring's verdict
(`SPARRING-RULING-CONFIG-SECRETS-SPLIT-2026-08-21`, AMENDED) is cited there, including the
portion it retracted — frozen as filed per RULING-004 so the error and its correction both stay
readable.

— MASTER (CTO), 2026-08-21
