---
sow: zeo-ledger
n: 90
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-89-the-architect-state-path-and-asks.md
requested_by: "the operator, 2026-10-09: ok then go and create the architect, write the startup script; then the permission rule he added for that script"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7ee12315
last_head_work_repo: 121d6bad
open_findings:
  - "OPEN for the elders: amend or adopt charter rev c now that the Architect runs under it on the operator's instruction (SOW-89 A1 to A5 stand)"
  - "OPEN for ZEO-RT: Stage B, the managed endpoint, with the four inputs RT listed (734 6074255504)"
next_three_acts:
  - "the Architect: introduce itself to the operator and take his first instruction"
  - "elders: A1 to A5, and any amendment to rev c"
  - "ZEO-RT: Stage B when the coordinator is live"
ledger:
  - claim: architect-stage-a-running
    state: SHIPPED
    commit: 7ee12315
    check: "bash start-architect-v1.sh printed STARTED at 2026-10-09T04:37:39Z; tmux capture-pane of session architect shows Claude Code reading charter rev c at 7ee1231595d9e1a7e10541d3fa70e917a9ab59eb, then orienting (started-at.txt)"
  - claim: architect-github-wrapper-refuses-all-but-reads-and-comments
    state: SHIPPED
    commit: 7ee12315
    check: "gh-architect-v1.sh: PUT merge, POST git/refs, a comment on an unlisted thread, another repository, a comment with a second field and graphql all refused with exit 40 before gh was called; a GET on pulls/800 allowed, exit 0 (gh-architect-selftest-log.tsv)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SHIPPED` · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-90: the Architect started, Stage A

**The Architect is running** on matormini, in tmux session `architect`, since 2026-10-09 04:37:39Z, under charter rev c (`7ee12315`). The operator talks to it with `tmux attach -t architect`.

## 1. How

- **Authority:** the operator's instruction ("go and create the architect, write the startup script"), and the permission rule he added himself for this one script. ZEO-LEDGER ran the script.
- **The kit** is in `/Volumes/ZeoWork/zeo-evidence/architect/stage-a-kit-v1/`, copied into this SOW's evidence:
  - `architect.seat-manifest.json`, in Pomar's `pomar.seat-manifest/v1` shape;
  - `boot-prompt-v1.md`;
  - `gh-architect-v1.sh`;
  - `start-architect-v1.sh`.
- **Its checkout** is a detached worktree of org `main` at `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect`.
- **Claude Code runs with its normal permission handling.** Nothing skips it.

## 2. Its limits

- **GitHub** only through `gh-architect-v1.sh`: reads of the org records repo, and comments on the listed seat threads. Merges, refs, other repositories, extra fields and graphql all refuse before `gh` is called (self-test in `gh-architect-selftest-log.tsv`).
- **Its record** is `/Volumes/ZeoWork/zeo-evidence/architect/threads/`. It writes no records repo.

## 3. Why not Pomar, and why not `zeo stream up`

- **Pomar's seat launcher** (`pomar seat up` and `attach`, POMAR-CC-SOW-15 and 16) is designed, not built: SOW 15 §2.2 lists the terminal, the seat concept and the minter as missing. r52 also bars a Pomar guest from holding `matorclawson`, which is this seat's identity. **The manifest uses Pomar's shape,** so the seat can move once that exists.
- **`zeo stream up`** (RT, 734 6074255504) needs a host launcher, which doesn't exist on matormini. It would also create and push `records/architect` for a seat whose charter forbids writing records.

## 4. Still open

- **The elders** may amend rev c. An amendment they post on #734 wins over the text, and the boot prompt says so.
- **Stage B** is RT's: a managed endpoint, the named message context, the device, and a live coordinator (734 6074255504).
