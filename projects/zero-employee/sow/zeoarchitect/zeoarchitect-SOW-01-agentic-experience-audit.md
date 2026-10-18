---
sow: zeoarchitect
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: "2026-10-12"
updated: "2026-10-12"
genre: sow
title: "ZEOARCHITECT: agentic experience audit against standard v1, and the PR order that closes the gaps"
done_when: "An agent with no prior context does zeoarchitect's main job end to end (record a review, queue a PR ready, run the merge monitor, publish the board) using only AGENTS.md, `zeoarchitect help --json` and zeoarchitect's own commands; every rule below reads meets"
restaufwand: "six small PRs, in the order of §3, each through zeocouncil"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoarchitect
last_head_work_repo: "380b3aa53b58 (main, with PR 7 merged); PR 8 open at a631f541"
requested_by: "the operator, through the Architect (msg-architect-20261012T121922Z-fb6e96)"
authority: "the operator, 2026-10-12 about 12:12 UTC, verbatim, relayed by the Architect: 'we need to improve for all our products the agentic experience, as this is a massive productivity gain, save us tokens and time'; the standard: projects/zero-employee/design/STANDARD-agentic-experience-v1-2026-10-12.md at 36cd21b9"
---

# ZEOARCHITECT SOW-01: agentic experience audit

## 1. What zeoarchitect is, and who operates it

zeoarchitect is the runtime Architect's own tool. It keeps the journal (an append-only SQLite record), the merge register and the operator's board. It runs the merge monitor and the scheduled jobs, and it installs and starts itself from a verified release.

**Its main operator is already an agent:** the runtime Architect, a Claude Code session. No step needs a human. The gaps below are about how cheaply an agent with no prior context learns and drives the tool, not about removing a human from the loop.

## 2. The audit

Every line of evidence is at `rodriveracom/zeoarchitect` main `380b3aa`, unless it says PR 8.

| # | Rule | Verdict | Evidence |
|---|---|---|---|
| 1 | No prompts by default | **partly** | No command prompts. But `verify`, `export-check`, `threads`, `followups` and `queue-check` read **stdin** when no `--pin`/`--in` is given (`cmd/zeoarchitect/main.go:195-199`, `commands.go:16-18`), so an agent that runs one with no input blocks on the terminal instead of getting a refusal. |
| 2 | Machine-readable output | **partly** | Exactly one command has `--json`: `onboard plan` (`onboard.go:28`). `queue view`, `queue check`, `monitor`, `log`, `act list`, `self check`, `agent status` and `board` print text only, and no schema names exist. |
| 3 | Stable exit codes | **partly** | Every error is exit 1 (`main.go:42`). Exit 3 means "degraded" for `board --watch --once`, `monitor --mail` and `agent status` (`journal_cmds.go:275`, `:386`, `agent.go:175`). There is no distinct code for refused, not found or timed out, and the codes are not listed anywhere machine-readable. |
| 4 | A machine catalogue | **missing** | `help` prints prose (`main.go:101`). `help --json` is not recognized, so an agent learns flags by reading `usage()` text or the source. |
| 5 | Wait, don't poll | **missing** | Every command is synchronous, but the job an agent waits on (until PR X merges and its author is told) has no `wait`. Today the Architect re-runs `monitor` or `log` and reads the output, spending tokens per poll. `board --watch` loops forever; it does not wait for one outcome. |
| 6 | Doctor with next steps | **partly** | `onboard status` and `agent status` (exit 3) report state, but there is no `doctor`. Nothing checks the wrapper, zmsg, the journal, the board checkout and the installed release together, and no failing check prints the command that fixes it. |
| 7 | Errors say what to do | **partly** | Refusals name the cause, and often the next step: `refused: a release is already installed; use self apply` (PR 8). Wrapper and SQLite failures surface raw (`wrapper: ...`, `journal schema: ...`), with no next action. |
| 8 | Idempotent and resumable | **partly** | Journal appends with a source key are idempotent (`internal/journal/journal.go:134`, INSERT OR IGNORE), notices use stable zmsg ids, publish is a no-op when the page is current, and `self apply` of the current release is harmless (PR 8). But `review` and `queue ready` append a new event on every call, so a retried command doubles the history (the state converges; the record does not). |
| 9 | `AGENTS.md` at the root | **missing** | The root holds README.md, Makefile, cmd, docs and internal. There is no AGENTS.md. |
| 10 | One gate | **partly** | `make verify` is the gate (`Makefile:6`), but `test` runs without `-race` (`Makefile:18-19`) and there is no committed pre-push hook. The Architect ran `-race` by hand on PR 6. |

**Summary:** 0 meets, 7 partly, 3 missing.

## 3. The PRs, in order

**Order constraint:** one source PR is open at a time (seat charter), and PR 8 (self and session start) is open now. So PR AX-1 opens once PR 8 merges, and each later one once the previous one merges. Each goes to zeocouncil.

| PR | Rules | What it does |
|---|---|---|
| **AX-1** | 4, 3, 1, 9 | `help --json`, a catalogue of every command, flag, exit code and output schema, generated from the same table the dispatcher uses so the two cannot drift. A documented exit-code set: 0 ok, 1 error, 2 refused (usage or precondition), 3 degraded, 4 not found, 5 timed out. Stdin is read only when piped; on a terminal the command refuses and names `--pin`/`--in`. AGENTS.md at the root. |
| **AX-2** | 2 | `--json` on every reporting command, schemas `zeoarchitect.<thing>/v1`, complete rather than summaries, and listed in the catalogue. |
| **AX-3** | 5 | `zeoarchitect wait merged <owner/repo>#<n> [--notified] --timeout D`. It blocks until the PR merges (and, with `--notified`, its author is told), then returns that outcome and its exit code: 0 done, 5 timed out, 2 closed unmerged. |
| **AX-4** | 10 | `make verify` runs `go test -race`, and a committed pre-push hook (`.githooks/pre-push`, `make hooks`) runs it. |
| **AX-5** | 6 | `zeoarchitect doctor` checks the wrapper, zmsg, the journal, the board checkout, the installed release and the agents. Each failure prints the exact next command, or names who must act. |
| **AX-6** | 7, 8 | Wrapper and journal errors carry a next action. `review` and `queue ready` skip a duplicate of the last event, so a retry is not a second record. |

## 4. Done when

`done_when` above. It is checked by an agent session started with no context and given only the repository's AGENTS.md: it records a review, queues the PR ready, runs `monitor --dry-run`, and prints the board, reading nothing but `help --json`.
