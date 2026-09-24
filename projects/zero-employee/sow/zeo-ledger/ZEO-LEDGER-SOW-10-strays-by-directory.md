---
sow: zeo-ledger
n: 10
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "R-30g step 5; zeo-ledger#4 proposal (c), accepted in the elders' review r1 (org#734 comment 5804950267: SOW-04 accepted as filed)"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 3bd366d1
last_head_work_repo: 3bd366d1
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it"
  - "two stale launch agents point at missing directories (section 3)"
next_three_acts:
  - "land the record + evidence directories of ~/.local/share/zeo-independent, smallest first, in batches of at most 50 files or 5 MB, each file credential-scanned and hashed"
  - "operator: the D12 bundle, then batch B1 and the D5 dry run"
  - "2026-09-25: the first real integration PR, zeo-ledger/integrate-20260925"
ledger:
  - claim: strays-classified-by-directory
    state: FINDING
    commit: 3bd366d1
    check: "evidence ZEO-LEDGER-SOW-10/strays-by-directory.md and strays-classified.tsv: 100 top-level directories across the four locations, each with files, size, .md count, class, writer and reason; runtime-state marks come from LaunchAgents plist paths (grep of path strings only)"
    gate: "R-30g step 5, directory pass"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-10: the stray locations, classified by directory

## 1. Summary

These are the four locations in R-30g step 5, classified directory by directory, as SOW-04 proposal (c) set out. The table is `strays-by-directory.md`. There are **100 directories** now, not 93: re-pin 2 added four. No file was opened.

| Class | Dirs | Files | What happens to it |
|---|---|---|---|
| runtime-state (live) | 7 | 12 700 | Stays where the runtime reads it; never moved |
| runtime-state (archive) | 2 | 13 | Stays; never deleted |
| runtime-state (admitted binary) | 1 | 124 | Stays: `standing-main-6f26535b-20260920` holds the admitted validator |
| record + evidence | 22 | 10 227 | **Landed next, in batches** (§4) |
| evidence + record | 13 | 45 122 | Landed after that; evidence over 1 MB goes into a manifest |
| evidence | 5 | 321 | Landed, with manifests |
| tool | 1 | 18 | Listed; tools belong in `tools/stream-instruments/` or the work repo |
| DuckTyper (R-9) | 8 | 67 515 | Listed only |
| scratch (R-30e, Claude temp, empty) | 36 | 348 359 | Listed for the operator, never deleted by an actor. Seven directories hold more than 20 `.md` files and are flagged "check before deletion" |
| unknown | 5 | 5 846 | Listed for the operator: `zcp4-20260909`, `org-governance-hook-v1`, `exports`, `operator-custody-20260915-v1`, `profrod-claude-principal-20260911` |

## 2. How runtime state was identified

I grepped every `~/Library/LaunchAgents/*.plist` for path strings only. The live runtime roots are:

- `~/.local/share/zeo/bin`;
- `org-repo-server-20260923`, the new org server from re-pin 2;
- `org-runtime-worker-20260920`;
- `self-deploy-20260923`;
- `supervisor-20260923`;
- `woodpecker-retirement-20260914-v1`, which the DuckTyper worker still reads;
- `zero-employee-ci-gate-20260919`;
- `/Volumes/ZeoWork/runtime`, the DuckTyper server.

## 3. Findings

- **Two stale launch agents** point at directories that do not exist:
  - `org.zeroemployee.zeo.operating` → `runtime-operating-20260909`;
  - `org.zeroemployee.zeo.principal.succession.20260915` → `principal-succession-20260915-v1`.

  Removing a plist is an operator act, and so is ZEO-RT's re-pin work. It is listed here only.
- **Outside the charter's list,** but inside R-30f's `~/.local/share/zeo*`: `zeo-console-repairs/` (21 117 files, 453 MB) and `zeo-terminal-profiles-20260907/`.
- **My own scratch** in `/Volumes/ZeoWork/tmp/zeo-ledger/` holds about 2.2 GB. Most of it is two extracted corpus trees and a scratch board repository from the integration build. All of it is scratch and deletable by the operator at any time. I delete nothing (hard line).

## 4. Next: landing records (R-30g step 5, second pass)

- **Order:** the 22 record + evidence directories of `~/.local/share/zeo-independent/` first, smallest first. Then the principal-era directories of `~/.local/share/zeo/`.
- **Batches:** at most 50 files or 5 MB each.
- **Per file:** the credential scan (pattern v2), sha256, and the 1 MB limit.
- **Where:** `projects/zero-employee/imported/local/<location>/<dir>/…`, verbatim, with a provenance header. Evidence over 1 MB is not copied; it is listed by path, size and sha256.
- **Record:** one index SOW per batch.
- **No actor deletes anything.**
