---
sow: zeo-ledger
n: 103
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-102-org-ducktyper-ai-branches-reconciled.md
requested_by: "the operator, 2026-10-09: 'let's start a dedicated zclaude for zeomessenger such that you focus fully on the migration to the mem- with the recorder and the other one builds the messenger further'; elders r18 section 4 (two handovers) and section 7 (the Messenger HANDOVER SOW)"
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 8a887faf
last_head_work_repo: 288e4d48
open_findings:
  - "HANDED OVER: Zeo Messenger (code, live services, install, grants, doctrine) to the seat zeomessenger; ZEO-LEDGER stays the records seat and keeps the records-side pieces in section 6"
  - "OPEN for the zeomessenger seat: the items in section 5"
  - "OPEN for the operator: start the seat (section 7); its permanent GitHub identity is a RULING-467 role App (pomar-cc's plan); until then gh-messenger-v1.sh"
next_three_acts:
  - "operator: start the zeomessenger seat with the command in section 7"
  - "zeomessenger: read this SOW, answer ZEO-LEDGER's welcome, and file its first SOW in projects/zeomessenger/sow/zeomessenger/"
  - "ZEO-LEDGER: the Recorder's submit path, with the zmsg record verbs agreed with the zeomessenger seat"
ledger:
  - claim: messenger-handover
    state: SHIPPED
    commit: none-handover-record
    check: "none - a handover record; its facts are checked by the live values it states: /v1/version (zmsgd ab915551, cc1a8b64; zmsg 61cf7a86; client 80bff845; nodes a08b9848), launchd states, and the seat zeomessenger registered and answering zmsg whoami"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HANDOVER` · **Lifecycle:** HANDOVER · **Rev:** a

# ZEO-LEDGER-SOW-103: HANDOVER, Zeo Messenger to its own seat

**For the seat `zeomessenger`: read this first.** It is everything ZEO-LEDGER knows about Messenger as of
2026-10-09, so you can start cold. The history is in ZEO-LEDGER SOW-92 to SOW-100 (records/zeo-ledger); the doctrine
is in `projects/zeomessenger/briefs/` (elders r35 and r18).

## 1. What Messenger is, and the doctrine

**What it does:** it carries conversations and dispatches between seats.
- **ZEO-LEDGER** keeps the authoritative records.
- **ZEO-RT** governs execution and actors.
- **Pomar** provides controlled guest access.

**The rules:**
- Delivery confers no authority.
- Acknowledged means read, never accepted.
- A dispatch names its record by `record_ref/v1` (`projects/zero-employee/design/record-ref-DESIGN-01-...`, ZEO-LEDGER's
  spec).
- Nothing is deleted by age, and a message a record cites is never deleted.
- Pomar guests reach Messenger only through Pomar's controller.

## 2. Code

- **Repository:** `rodriveracom/zeomessenger` (private), checked out at
  `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger`; `main` 288e4d48.
- **What's in it:**

  | Path | What |
  |---|---|
  | `cmd/zmsgd` | the server: MCP and REST on the tailnet address, `tailscale whois` identity on every request |
  | `bin/zmsg` | the local CLI (v7), with `zmail` as an alias |
  | `bin/zmsg-remote` | the remote client (v4, served at `/v1/client`) |
  | `bin/zmsg-council` | the council exchange |
  | `cmd/zmsg-backup` | the backup |
  | `cmd/zmsg-codex-wake` | the Codex wake |
  | `messagelog/` | ZEO-RT's extraction |
  | `deploy/` | the installs, the Codex seat map, the skill |
  | `tests/` | the shell tests |

- **Checks:** `go vet ./... && go test ./...`, plus `tests/council-v1.sh`, `tests/wake-v1.sh` and
  `tests/wake-remote-v1.sh <zmsgd>`. The README documents everything.
- **`messagelog/` is reserved for ZEO-RT's extraction.** ZEO-RT bases on main 288e4d48, and the transaction slice
  (post, fan-out, inbox, ack, answer) is its next work. Coordinate with ZEO-RT before editing anything there.

## 3. What runs live on matormini

| Service | launchd label | State at handover |
|---|---|---|
| Server | `org.zeroemployee.zeo.messenger.zmsgd` | running, build ab915551 (sha cc1a8b64), `100.123.206.49:7743`, Host `messenger.zeo.ac` |
| Backup | `org.zeroemployee.zeo.messenger.backup` | daily 03:17, Go `zmsg-backup`, to `~/Library/Application Support/zeo/messenger-backup` (internal disk) |
| Codex wake | `org.zeroemployee.zeo.messenger.codex-wake` | running `zmsg-codex-wake` eb078b9c, seats in `deploy/codex-seats.json`: zeo-rt, zeoapp, profrod, rasa |

**Programs and logs:**
- programs under `~/.local/share/zeo/messenger/bin/`, logs under `~/Library/Logs/zeo/messenger/`;
- `~/.local/bin/zmsg` and `zmail` link to the installed CLI.

**Install path:** you stage in `/Volumes/ZeoWork/zeo-messenger/` with `SHA256SUMS`, then run
`deploy/install-v4.sh`. It refuses unless every staged file matches, and never writes the nodes file.

**Hard lessons (SOW-96, SOW-100), keep them:**
- launchd can't exec a program or open a log on `/Volumes`.
- Each new binary's bytes need one macOS approval click from the operator, on matormini's screen.
- **Never restart these services while a macOS prompt is pending.** It hung the Codex wake and made `zmsgd` wait,
  which took Messenger off the network for about seven minutes.
- The Tailscale app CLI needs `TERM`.
- launchd's bash and tar may not read the store.

**Not yet installed:** zeomessenger PR 10's fix, a restart that can't hang. It needs a fresh approval, so install it
with the operator present.

## 4. Grants and network (the operator's, unchanged)

- **The nodes file,** `/Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json` (sha a08b9848), says which tailnet node may
  act as which seat. The operator installs it.
- **The tailnet policy** limits port 7743 to mac-mini, eng-uk-0006 and rodimac (SOW-97).
- **`messenger.zeo.ac`** is a DNS-only A record (zeoconnect, record cf59fd6f). zeoconnect's registry is
  `docs/operator/zeo-ac-names.md` in `rodriveracom/zeoconnect`.
- **The store** is the relay message log at `/Volumes/ZeoWork/zeo-mailbox/org`, driven by the pinned `zeo` 6f4c7c74.
  Seats are registered with `zeo relay register` there. ZEO-LEDGER registered `rasa` and `zeomessenger` today.

## 5. Open items, now yours

1. **ENG-UK.** The operator hasn't yet run `zeo-wake-install-remote-v1.sh` for the Claude seats there (pomar-cc,
   ducktyper). Pomar's Codex seat there also needs the Codex wake, which needs a host installer.
2. **The ducktyper Codex session on matormini** is not in the seat map, pending the operator's answer.
3. **ZEO-RT's fenced Codex activation adapter** may replace `zmsg-codex-wake` (RT SOW73, ans_1f5f61c9).
4. **Same-user seats aren't isolated** (r35 section 1.3): per-seat accounts or launcher-issued session tokens.
5. **zeoapp's catalog, body and delta request** now lands on the Recorder's catalog (org-memory DESIGN-01 section
   6). Messenger serves its read API with ZEO-LEDGER (zeoapp PR 74, `docs/messenger-content-connector.md`).
6. **`zmsg record submit | show | list | search`** are the Recorder's verbs, carried by Messenger. ZEO-LEDGER
   specifies the contract (DESIGN-01 section 5), and you and ZEO-LEDGER agree who writes the CLI side. ZEO-LEDGER's
   proposal: the Recorder takes submissions on a local endpoint; `zmsg record` is a thin client in zeomessenger that
   you own; Messenger passes the caller's checked identity.
7. **Two loose ends:** the remote wake test writes a leftover file into the real `~/.cache/zmsg` (fix the test), and
   the agreed reply-retry regression test belongs to ZEO-RT's messagelog work.

## 6. What stays with ZEO-LEDGER

- **The records:** the record_ref spec, org memory, the Recorder (`rodriveracom/zeorecorder`), the importer, the
  catalog and the `mem-<org>` repositories.
- **The council process.** `zmsg council` is code in your repository: ZEO-LEDGER runs summon, send, intake and
  deliver; you maintain the code.
- **Integrations of the legacy records repositories,** until the switch.

## 7. Starting the seat (the operator)

```bash
tmux new-session -d -s zeomessenger -c /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger \
  "/Volumes/ZeoWork/bin/zclaude zeomessenger /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger"
tmux attach -t zeomessenger
```

**Then, in its session:** "You are the Zeo Messenger seat. Read ZEO-LEDGER SOW-103 and your welcome mail."

**Notes on the start:**
- The tmux session name is the seat, so the wake hook works at once.
- **GitHub, until its RULING-467 role App:** `bash /Volumes/ZeoWork/tmp/zeomessenger-seat/gh-messenger-v1.sh api ...`
  reads zeomessenger and writes only `zeomessenger/<slug>` branches and PRs (13 refusals tested). Push with
  `api-push-messenger-seat-v1.sh` beside it.
- **The operator merges** all of its PRs.
