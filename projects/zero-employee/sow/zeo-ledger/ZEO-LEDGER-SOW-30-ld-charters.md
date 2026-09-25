---
sow: zeo-ledger
n: 30
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "charter rev 3 section 3 (the charters land in each stream's own sow directory as SOW-01, R-32b); elders' review r6 Q-D1, org#734 comment 5836835262"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 1f1c1818
last_head_work_repo: fa1a2413
open_findings:
  - "not delivered: POMAR-SOW-01 revs 1 and 2, ZBS-SOW-01 rev 1; profrod SOW-01 is held by R-32b"
next_three_acts:
  - "ZEO-LEDGER: the daily integration for 2026-09-26, whose PR names these landings in other streams' directories"
  - "elders: the shared-number review (SOW-27 section 3)"
  - "elders: any undelivered text"
ledger:
  - claim: ld-charters-landed
    state: SHIPPED
    commit: e3930a23
    check: "evidence ZEO-LEDGER-SOW-30/charters-index.tsv: 6 charters, each with its delivered sha256 and landed sha256; charters-index-v1.sh refuses if any delivered line is missing, and each file gains exactly the project and requested_by lines; the pinned zeo --commit-check passes all 6 and --commit-check-corpus exits 0 with 0 errors on the candidate (dryrun.txt)"
    gate: "charter rev 3 section 3; R-32b"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` until the integration carries them · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-30: L-D, the charters landed as SOW-01

| Stream | Rev | File | Source |
|---|---|---|---|
| zeo-ledger | 1 | `ZEO-LEDGER-SOW-01-charter-org-repo-keeper.md` | inbox file, `df1c3161` (the hash on record) |
| zeo-ledger | 2 | `ZEO-LEDGER-SOW-01-charter-github-issue-backlog.md` | inbox file, `6da9ea8c` (the hash on record) |
| zeo-ledger | 3 | `ZEO-LEDGER-SOW-01-charter-rulings-strays-and-records-fork.md` | #734 5831168366 |
| pomar | 3 | `projects/pomar/sow/pomar/POMAR-SOW-01-charter-isolated-micro-vm-execution.md` | #728 5807472116 |
| zbs | 2 | `projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-studio-classes-and-visuals-library.md` | #735 5831239686 |
| zbs | 3 | `projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-katex-trust-and-astro.md` | #735 5832233359 |

- **Byte-identical, with two lines added.** A GitHub body lands with the one trailing newline the elders' files carry (SOW-26's channel proof). Each file gains only `project:` and `requested_by:`, the two fields the pinned validator requires and the delivered frontmatter lacks. No delivered line changes.
- **Names:** `<STREAM>-SOW-01-<slug>.md`. The revision lives in `rev:`, never in the name. For ZBS rev 3, I first used a slug containing "sow-15", and the validator read it as a SOW number, so the name was changed in the dry run.
- **Other streams' directories:** these are the one exception to "never write another stream's files" (charter rev 3 §3). The integration PR names each file.
- **Not delivered:** POMAR revs 1 and 2, and ZBS rev 1. profrod's charter is held by R-32b.
- **A slip, corrected before push:** the first evidence commit carried the charter table as a header only, after a shell syntax error. `1f1c1818` adds the full table.
