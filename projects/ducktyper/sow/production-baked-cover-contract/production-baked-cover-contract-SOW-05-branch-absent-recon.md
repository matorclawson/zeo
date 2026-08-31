---
sow: production-baked-cover-contract
project: ducktyper
n: 5
schema_rev: 17
created: '2026-08-31'
updated: '2026-08-31'
supersedes: 4
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: master/ducktyper-p1-window-and-incidents-20260831
last_host: matormini-01.local
last_head_sow_repo: aaf8db26397ef7d31989971ce54f2d72a6dcedca
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
requested_by: "packet-e-board-currency, operator directive 2026-08-31: board-currency repair -- branch-existence recon"
status: FINDING
lifecycle: RECON
issue_first: true
restaufwand: 1
ledger:
  - claim: declared-branch-absent-work-location-unknown
    state: FINDING
    commit: "org@aaf8db26397ef7d31989971ce54f2d72a6dcedca"
    check: "declared branch: stream/production-baked-cover-contract-20260824; git ls-remote --heads git@github.com:rodriveracom/ducktyper.git stream/production-baked-cover-contract-20260824 returns empty; re-verified unfiltered (no --heads), also empty; remote confirmed reachable and answering in the same session (git ls-remote --heads git@github.com:rodriveracom/ducktyper.git main resolves to 5bf36ac204880237426de6ecf52be8637cb9df60)"
    gate: "none -- negative-existence recon, not a runnable test"
---

# SOW-5 — production-baked-cover-contract: declared branch absent, work location unknown

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** FINDING

## What was checked

SOW-4's frontmatter declares `branch: stream/production-baked-cover-contract-20260824`. This branch was tested
against the DuckTyper origin remote (`git@github.com:rodriveracom/ducktyper.git`):

- `git ls-remote --heads git@github.com:rodriveracom/ducktyper.git stream/production-baked-cover-contract-20260824` → empty
- unfiltered `git ls-remote git@github.com:rodriveracom/ducktyper.git stream/production-baked-cover-contract-20260824` → empty
- the remote itself is reachable and answering (`main` resolves to
  `5bf36ac204880237426de6ecf52be8637cb9df60` from the same query form in the
  same session), so this is a genuine absence, not a connectivity failure

## What this does not do

This recon does not speculate about where the branch's work went — merged
and deleted, renamed, force-pushed over, never pushed, or lost. It records
the mechanical fact only: the declared ref does not resolve on origin as of
this filing. Determining the row's actual work location, if any, is a
separate act for whoever picks this row up next, not this recon's to chase.

## What this does not dispute

SOW-4's own claims, evidence, and ledger entries (renders, hashes,
commits it names) are unaffected by this recon and are not disputed here —
only the specific `branch:` pointer is confirmed stale. A future session
resuming this stream should re-derive its actual work location before
trusting the frontmatter `branch:` field, rather than assume the named
branch is where the work still lives.

## Disposition

**FINDING.** Recorded for board currency. Not resolved, not chased further.

All decisions and findings this session are filed in the SOW chain: yes.
