**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `FINDING`

# Checkpoint: Messenger on Claude, and account-aware actor placement

**For:** the operator, answering his direction of about 15:12 UTC ("restore Messenger using Claude and implement account-aware actor placement").
**Author:** the Architect.
**Evidence cutoff:** 2026-10-25T15:56Z.

## 1. Messenger's first executed result

**Facts kept separate:**
- **Process started:** the Codex actor (pid 96808) was confirmed stopped at 15:15:50Z; it cannot resume, since it is not on the Codex waker's list. A fresh Claude Code actor (pid 41321, session `573ea388-9dac-4afd-86b0-03f224f43aa1`) started at 15:20:04Z with mail hooks off.
- **Instructions received:** handover read and AGENTS.md loaded. The stale mail skill is offered but not loaded, so instructions do not yet pass. See instruction manifest v2.
- **Work performed:** its checkpoint mail of 15:47:41Z (`msg-zeomessenger-messenger-actor-v3-checkpoint-20261025`):

| Check | Result |
|---|---|
| `zmsg whoami` | `zeomessenger`, exit 0 |
| Checkout | matches the preserved state: HEAD `9d9f0e5149b3`, the two files modified, nothing changed by the actor |
| `tests/fast-own-v1.sh` | 16 passed, 0 failed, exit 0 |
| `make verify` with the preserved cache | exit 2. Lint, gofmt, vet and `go test -race` pass. Two shell suites fail: wake-v1 40/2, doctor-v1 48/1 |
| The same two suites on clean `9d9f0e5` | wake-v1 42/0, doctor-v1 49/0, so the cache causes the 3 failures |
| Cache classification | **emergency mitigation, not durable:** it still lists the directory on every miss, and hides mail written without a tick for up to 60 s. Set aside, not discarded |

**Its plan, accepted by the Architect:**
- digest cap: design note and failing tests by 17:30Z today, implementation passing the full gate by 20:00Z;
- store v2 design in review by 26 Oct 10:00Z.

**Memory:** 214 MB footprint, flat (outside sampler, 15:53Z).

## 2. Account-to-actor mapping (no secrets)

Observed on the Mac mini, read only:

| Harness | Actors running | Account reference | How established |
|---|---|---|---|
| Codex | 34 processes; every session checked (32 of 32) opens the same `~/.codex/` | `codex-acct-1`: one host-default account | `lsof`, 15:0xZ |
| Claude Code | about 30 processes, all under user `rodbot` with the same `~/.claude/` | `claude-acct-1`: one shared login | inferred from the shared config directory, not verified per process |

**Observed pressure:**
- Codex: 29 of 34 active sessions logged 429 refusals in 30 minutes (since 13:12Z) while weekly usage stood at 13%, so a short-window or concurrency limit.
- Claude: the operator reports capacity available.

ENG-UK-0006 and the iMac are not yet inventoried. zeo-rt-seats' first-hour inventory (50 registered seats: 15 Claude, 33 Codex) is at https://github.com/matorclawson/org-zeroemployeeorg/blob/63815161b3856a6b899752edd0a8d757d9a52105/projects/zero-employee/migration/ROLLING-RESULTS-2026-10-25.md

## 3. What Pomar already supports (Pomar's answer, 15:46Z)

- **In source** (Pomar `6cc`, not installed):
  - a Linux guest Claude 2.1.280 bridge with an explicit `HOME` and `CLAUDE_CONFIG_DIR`;
  - Codex 0.160 with an explicit `HOME` and `CODEX_HOME`;
  - a dedicated VM workspace with a custodian.

  So a separate login per guest is possible in principle.
- **Not supported:**
  - an adopted, verified Pomar launch profile for a Claude or Codex actor on the Mac mini;
  - a binding of an environment to an opaque provider account.

  The broker accepts any non-empty account and does not check that it is the expected one.
- **What is not isolation:** copying `~/.codex` or `~/.claude`, or separate directories under the same Unix user.

## 4. The exact implementation gaps, with owners

| Gap | Owner | State |
|---|---|---|
| Account binding in agent environments: opaque account, generation and auth reference bound to environment and incarnation; verified identity before execution; refuse missing, wrong or stale; no host fallback | Pomar (nine named files, sole writer) | Architect AGREE 15:58Z; new Pomar SOW to be filed; overlap with pomar-guest checked first |
| Supported auth route per harness, and verifying the logged-in account without storing email or tokens | zeoconnect | asked 15:58Z, design note with pinned URL |
| Per-account admission: in-flight capacity per host and account, backoff, no retry wave on 429 | zeo-rt-sched | directed 15:12Z |
| Assignments, fences, replacement and exclusive seat ownership | zeo-rt (Root) | directed 15:12Z |
| Instruction manifest checked before activation (two checkpoints) | zeo-rt-seats and zeo-rt | template v2 sent 15:53Z |
| A second Codex account | the operator | not requested yet: only after the binding exists, and only if Root's concurrency measurement shows one account is the limit |

## 5. Next pilot outcome

After the binding, the auth note and admission land (source, synthetic controls, full gate, independent review), the pilot runs:
- two Codex actors on distinct accounts, plus one Claude actor, each on its own seat;
- no fallback to the host account;
- a refused start when the identity is missing or wrong;
- 429 handled as pressure, not restarts;
- one useful output per actor.

The council's acceptance proof for migration is the same five facts per seat: started, instructions received, exclusive ownership, message routing, one useful task.

No date is committed until Pomar and zeoconnect bind their parts. The Architect asks both for a time with their first replies.
