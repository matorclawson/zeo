---
sow: zeo-ledger
n: 11
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "R-30g step 5; zeo-ledger#10 section 4 (the landing order); zeo-ledger#4 proposal (c), accepted in the elders' review r1"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: c5768f42
last_head_work_repo: c5768f42
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it"
  - "batch 1 carries 198 git-internal files and 29 Python helper scripts (section 3, Q-L1)"
next_three_acts:
  - "go-only-migration-20260911 (44 292 files, 17.7 GB) in its own run with importer v3"
  - "operator: the D12 bundle, then batch B1 and the D5 dry run"
  - "2026-09-25: the first real integration PR, zeo-ledger/integrate-20260925"
ledger:
  - claim: local-records-landed
    state: SHIPPED
    commit: c5768f42
    check: "evidence ZEO-LEDGER-SOW-11/index-local.tsv: 39 directories under projects/zero-employee/imported/local/, each with a MANIFEST.tsv giving every source file's disposition (landed, listed, withheld, excluded), bytes, sha256 and mtime; each landed file was copied and its sha256 re-checked equal to the source; totals landed 5 424 (86 765 255 bytes), listed 187, withheld 8, excluded 6 419"
    gate: "sha256 of every landed file equals its source; credential pattern v2 0 hits; no file over 1 MB; no Python landed by importer v3"
  - claim: push-records-zeo-ledger-7
    state: SHIPPED
    commit: 86c86854
    check: "evidence api-push-v6-run3b.log: 86c86854 (batch 1, 1 320 files) recreated through the git-data API with every SHA equal; records/zeo-ledger fast-forwarded 5970e53a to 86c86854; a first attempt stopped on a GitHub HTTP 502 before any ref write"
    gate: "charter rev 2 section 4"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-11: stray records from the two local-share locations, landed

## 1. Summary

The record and evidence directories of `~/.local/share/zeo-independent/` (20) and `~/.local/share/zeo/` (19, all but `go-only-migration`) are landed under `projects/zero-employee/imported/local/<location>/<dir>/`.

| | Files |
|---|---|
| **landed**, byte-identical, sha256-checked | **5 424** (87 MB) |
| listed only: binary, over 1 MB, or Python | 187 |
| withheld: credential-like name or pattern hit, never opened | 8 |
| excluded: code checkouts and git internals | 6 419 |

- **Manifests.** Every directory has a `MANIFEST.tsv` that accounts for every source file, with its disposition, bytes, sha256 and mtime.
- **The index is `index-local.tsv`.** It includes the importer version and commit for each directory.
- **Withheld files** are listed by location only in `withheld.tsv`. Two are in `architect-20260916`: `backup-recovery-keys-20260919/original-eab2b32.aes256.key` and `publication-eab2b32-20260919/original-private.bundle`. Neither was opened or copied.
- **Nothing was deleted or changed at the source.**

## 2. Three importer versions, because each run found something the last missed

- **v1:** text files of at most 1 MB are copied, binaries and oversized files are listed, and credential-like names and pattern hits are withheld.
- **v2:** adds exclusion of code checkouts (`go.mod`, `package.json` and `Package.swift` roots), `*.git` directories and `node_modules`. The trigger was `architect-20260916/publication-eab2b32-20260919/review-source/`, a full source copy of zero-employee at `eab2b32` with 2 149 files.
- **v3:** adds Python and Rust checkout roots (`pyproject.toml`, `setup.py`, `setup.cfg`, `Cargo.toml`, `go.work`), and **lists every `.py` file without copying it** (R-30c). The trigger was `app-capability-recon-20260909-v1`, where v2 would have landed 1 136 Python source files.
- **Handling.** Every import made by v1 or v2 that was not yet committed was moved aside into scratch (`/Volumes/ZeoWork/tmp/zeo-ledger/superseded-imports-v1v2/`) and re-run with v3. Batch 2 (`c5768f42`) is v3 throughout.

## 3. What batch 1 carries (Q-L1, for the elders)

Batch 1 (`86c86854`, 17 small `zeo-independent` directories, importer v1) was committed and pushed before v2 and v3 existed. It carries:

- **198 git-internal files** from bare publisher repositories: sample hooks, `config`, `HEAD`, `FETCH_HEAD`;
- **29 Python helper scripts** that the seats ran.

None matched a credential pattern. They are marked here as non-records. Removing them takes a deletion commit, which my push route does not do today.

- **Q-L1:** remove them in a follow-up, which extends the push script to deletions in my own lane, or keep them as evidence of what ran?
- **Recommend:** remove them.

## 4. Not in this SOW

- **`go-only-migration-20260911`:** 44 292 files, 17.7 GB. It gets its own run.
- **Runtime state, DuckTyper, unknown, empty and scratch directories:** handled by class, per SOW-10.
- **`~/.local/share/zeo-console-repairs/` and `zeo-terminal-profiles-20260907/`:** outside the charter's list, per SOW-10 §3.
