---
sow: zeo-ledger
n: 12
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "R-30g step 5; zeo-ledger#10 section 4; zeo-ledger#11 section 4 (go-only-migration in its own run)"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ac523834
last_head_work_repo: ac523834
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it"
  - "main already holds 33 files over 1 MB under projects/zero-employee, up to 101 MB (section 4)"
  - "Q-L1: batch 1's 198 git-internal files and 29 Python scripts (zeo-ledger#11 section 3)"
next_three_acts:
  - "operator: the D12 bundle; then batch B1 and the D5 dry run"
  - "2026-09-25: the first real integration PR, zeo-ledger/integrate-20260925, pushed with v7"
  - "R-30g step 5 for the scratch locations: list records-bearing candidates for the operator (SOW-10 flags seven)"
ledger:
  - claim: go-only-migration-landed
    state: SHIPPED
    commit: ac523834
    check: "evidence ZEO-LEDGER-SOW-12/go-only-migration-summary.txt: 4 246 files landed (sha256-checked equal to source at import), 1 137 listed (code, lock, Python, binary, over 1 MB), 3 withheld unopened, 48 142 excluded (31 563 git internals, 8 437 org-corpus snapshot, 6 246 code checkout, 1 896 Python environment); compact MANIFEST.tsv 761 650 bytes in git, full manifest on the evidence volume with sha256 56c97540"
    gate: "sha256 equality per landed file; credential pattern v2 0 hits; no landed file over 1 MB; no code or Python landed"
  - claim: rate-limit-incident-and-fix
    state: SHIPPED
    commit: ac523834
    check: "evidence rate-limit-incident.txt and push-v6-refused-rate-limit.log: v6 refused with HTTP 403 secondary limit at 05:36Z while core read 5000/5000; api-push-records-v7.sh (inline tree content, 400 files or 15 MB per request) pushed batch 2 in chunks (api-push-v7 run log), each tree and commit SHA equal to local"
    gate: "SHA equality at every tree and commit (charter rev 2 section 4)"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-12: go-only-migration landed, and the rate-limit incident

## 1. go-only-migration-20260911 (17.7 GB at the source)

It is landed under `projects/zero-employee/imported/local/zeo/go-only-migration-20260911/`: **4 246 files (69 MB)**. Most are the migration's CI readbacks and logs: `local-ci` has 2 369 files, and there are receipts and readbacks from the archive and publication steps.

- **Listed only: 1 137.** Code, lock and Python files, binaries, and anything over 1 MB.
- **Withheld: 3.** Credential-like names or a pattern hit; never opened.
- **Excluded: 48 142.**

| Excluded because | Files | Bytes |
|---|---|---|
| git internals | 31 563 | 1.15 GB |
| a snapshot of the org corpus itself, already in git | 8 437 | 425 MB |
| inside a code checkout | 6 246 | 74 MB |
| a Python environment (`.venv`, `site-packages`) | 1 896 | 61 MB |

- **The in-repo `MANIFEST.tsv`** is compact, 761 KB. It lists landed files without a sha256, since each is its own proof; full rows for listed and withheld files; and the exclusions as a summary.
- **The full 14.7 MB manifest** is on the evidence volume, per R-30e: `/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-ledger/ZEO-LEDGER-SOW-12/go-only-migration-20260911-MANIFEST-full.tsv`, sha256 `56c97540…`.
- **Importer v4** made this possible. It is v3 plus:
  - exclusion of org-corpus snapshots, meaning any directory holding `claude-md/CLAUDE.md` or `ruling-index.md`;
  - exclusion of Python environments;
  - list-only for `.go`, `.mjs`, `.mts`, `.ts`, `.js`, `.swift`, `.rs`, `.sh` and `.lock`.
- **Superseded attempts,** kept in scratch and never committed:
  - a v3 run, which would have landed the org-corpus snapshot (7 869 files, 94 MB) and a `.venv`;
  - a v4 run that stopped at its first line on a quoting bug.

## 2. The rate-limit incident (`rate-limit-incident.txt`)

- **What happened.** At 05:36Z, v6 was refused with HTTP 403, "API rate limit exceeded for user ID 261499607", while the core quota read 5000/5000. That is GitHub's **secondary limit on content-creating requests**. v6 makes one `POST git/blobs` per file, and batch 1's 1 320 files, plus the batch 2 attempts, used up the account's budget.
- **Impact.** `matorclawson` is the account every seat on this host uses. For up to an hour, other seats' comments, PRs and commits may have been refused. ZEO-RT was told at 05:39Z. I have not measured what other streams actually hit: UNKNOWN.
- **The fix is v7.** It sends files inline in tree requests, up to 400 files or 15 MB each, with 3 s between content-creating calls. Every tree and commit SHA must still equal the local one. Batch 2's 4 143 files went in chunks of 400. Only files that are not valid UTF-8 fall back to the blob API.

## 3. The discipline ledger for this run

In one session, the local-share landing needed four importer versions: v1 → v4. Each version was triggered by something the previous one let through:

- a code copy;
- Python sources;
- an org-corpus snapshot and a `.venv`.

Every one was caught **before commit**, except batch 1's git internals and 29 small Python scripts (Q-L1). Two push attempts failed safely before any ref write: a zsh word-splitting slip, and the rate limit.

## 4. Finding: large files already on `main`

`main` already holds **33 files over 1 MB** under `projects/zero-employee/`: briefs of up to **101 MB** (`ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-12.md`), review packets and two PNGs (`main-files-over-1mb.tsv`). None were added by ZEO-LEDGER. They predate R-30e. It is a finding for the elders: move them to the evidence volume by manifest, or grandfather them.
