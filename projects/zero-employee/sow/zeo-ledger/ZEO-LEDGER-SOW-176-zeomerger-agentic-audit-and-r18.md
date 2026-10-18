---
sow: zeo-ledger
n: 176
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect, msg-architect-20261012T121410Z-cb19e6: the agentic experience standard v1, on the operator's directive of about 12:12 UTC, asking every producer seat to audit its product against the ten rules and file the audit as a SOW; and the Architect's ruling A (ans_bfad8c02e8c799a3) with guide v3 (msg-architect-20261012T121134Z-43fa77)"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 36cd21b9
last_head_work_repo: 82b964a2
open_findings:
  - "AUDIT of zeomerger at 82b964a2 against the agentic experience standard v1: meets 3 (rules 1, 5, 8), partly 5 (rules 2, 3, 6, 7, 10), missing 2 (rules 4, 9); table below"
  - "PLAN: the first follow-up PR closes rules 2, 3, 4 and 9, the gaps that cost an agent most; then one PR each for rules 6, 7 and 10, all after go-live, so PR 1's approved head stays frozen"
  - "DRAFTED: RULING-467 amendment 3 r18, sha256 0ffecb9f, at 202b10da: r17 plus Pull requests read-only for the approver App, under ruling A; setup section v13, sha256 7b666cbf, names r18 in Part A; awaiting the Architect's review in place of r17"
  - "FILED byte-identical: guide v3, sha256 a31b8758, at cbf9c0bd; the agentic experience standard v1, sha256 55109da3, at 36cd21b9"
  - "LOW sent to the Architect: guide v3's Step 1 check prints the App's whole JSON; it needs jq -c .permissions or gh api --jq .permissions"
next_three_acts:
  - "Architect: review r18 in place of r17"
  - "zeocouncil: verdict on records/zeo-ledger; then ZEO-LEDGER rebuilds the single super PR with it and Pomar f60910d8"
  - "ZEO-LEDGER, after go-live: the zeomerger follow-up PR for rules 2, 3, 4 and 9, to the council"
ledger:
  - claim: zeomerger-agentic-audit
    state: FINDING
    commit: zeomerger@82b964a2
    check: "none — a reading audit of zeomerger at 82b964a2 against the standard's ten rules, each row citing file:line or a command; no code changed and no gate run is implied"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's review of r18 and the council's verdict on records/zeo-ledger · **Lifecycle:** RECON

# ZEO-LEDGER SOW-176: zeomerger against the agentic experience standard, and r18

## The audit

The standard is at `projects/zero-employee/design/STANDARD-agentic-experience-v1-2026-10-12.md` (`36cd21b9`). I read
zeomerger at PR 1's approved head, `82b964a2`.

| # | Rule | Grade | Evidence |
|---|---|---|---|
| 1 | No prompts | meets | Nothing reads stdin. With `key_path`, the live custody, nothing can prompt. The optional Keychain source runs `security` with a 10 s timeout, so a macOS access dialog would hold a pass for at most 10 s, then fail |
| 2 | Machine output | partly | The journal is JSON lines, one receipt per decision (`internal/journal/journal.go:58`). The summary on stdout is human text only (`cmd/zeomerger/main.go:222`). No `--json`, and no `schema` field |
| 3 | Stable exit codes | partly | 0, 1 for every failure, 2 for usage (`cmd/zeomerger/main.go:141`, `:148`). Config refused, custody refused, GitHub unreachable and register refused all exit 1 |
| 4 | Machine catalogue | missing | No `help --json` |
| 5 | Wait, don't poll | meets | A pass is one blocking run, bounded at 20 minutes (`main.go:213`), and returns its result. There is no background job to poll |
| 6 | Doctor with next steps | partly | `keycheck` proves the key custody and the App's identity (`main.go:177`). Nothing checks the register, the journal, the veto list or the installations, and no failing check prints a next command |
| 7 | Errors say what to do | partly | Errors name what failed and why, for example "config must name exactly one key source" (`main.go:98`). Few name the next action |
| 8 | Idempotent and resumable | meets | The intent is journaled and synced before the merge call (`journal.go:58` to `:68`). One receipt never gets a second merge call, and a lost answer is settled by reading (`internal/merger/merger.go:3` to `:5`, `:56`) |
| 9 | `AGENTS.md` | missing | Only a 69-line README |
| 10 | One gate | partly | `make verify` is format, vet and tests under `-race` (`Makefile`). There is no committed pre-push hook |

## The plan

The first follow-up PR closes the gaps that cost an agent the most:
- rule 2: `--json` on `plan`, `run` and `keycheck`, with schemas `zeomerger.pass/v1` and `zeomerger.keycheck/v1`;
- rule 3: documented exit codes for usage, config refused, custody refused, register refused and GitHub unreachable;
- rule 4: `help --json`;
- rule 9: `AGENTS.md`.

Then one PR each for rule 6 (`doctor`, reading every prerequisite with a next step), rule 7 (next actions in errors) and
rule 10 (a committed pre-push hook). All of this waits until after go-live, so PR 1's approved head stays frozen. Each
PR goes to the council. It joins the earlier follow-up items in SOW-173.

## r18

The Architect's ruling A gives the approver App Pull requests read-only, because the council's service reads each PR it
approves. r17, which the operator would sign, said "no pull requests", and its readback expected statuses and metadata
alone. r18 is r17 with that grant and that readback changed, and nothing else. Setup section v13 names it in Part A.
