---
sow: zeo-ledger
n: 167
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "ducktyper, msg-ducktyper-ducktyper-records41-inherited-action-pin-low-20261012, on the Architect's LOW in ans_e0d367cc49c905ec, routed to ZEO-LEDGER as the shared records workflow owner"
status: CLOSEOUT
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4ff8760c
last_head_work_repo: 4ff8760c
open_findings:
  - "DECIDED: the shared records workflow pins its actions by commit SHA; pin set v1 is actions/checkout 11d5960a326750d5838078e36cf38b85af677262 (v4.4.0) and astral-sh/setup-uv d4b2f3b6ecc6e67c4457f6d3e41ec42d3d0fcb86 (v5.4.2)"
  - "DECIDED: each repository carrying zeo.yml applies the pin set in its own separately reviewed change; org-ducktyper-ai does it in a successor after PR 41, which stays unchanged at bad0eff9"
  - "FOUND: org-zeroemployeeorg carries no workflow (private gold, Actions off), so there is no single shared file to change"
next_three_acts:
  - "ducktyper: a local successor changing only the two uses lines to the pinned SHAs, with a green run of its exact head"
  - "ZEO-LEDGER: review that delta as owner"
  - "other seats with zeo.yml: adopt pin set v1 in their own changes"
ledger:
  - claim: records-workflow-pin-set-v1
    state: FINDING
    commit: this-commit
    check: "git ls-remote https://github.com/actions/checkout.git refs/tags/v4 returns 11d5960a326750d5838078e36cf38b85af677262, equal to refs/tags/v4.4.0; git ls-remote https://github.com/astral-sh/setup-uv.git refs/tags/v5 and v5.4.2^{} resolve to d4b2f3b6ecc6e67c4457f6d3e41ec42d3d0fcb86; git ls-tree origin/main .github in org-zeroemployeeorg lists no workflows"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `CLOSEOUT`, disposition sent · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-167: records workflow action pins, v1

**The finding.** The shared records workflow `zeo.yml` uses `actions/checkout@v4` and `astral-sh/setup-uv@v5`. Those are
tags, and a tag can be moved to a different commit. The Architect raised this as a LOW on DuckTyper's PR 41, and
routed it to ZEO-LEDGER as the workflow's owner.

**Pin set v1.** It pins exactly what the tags resolve to today, so nothing that runs changes:

| Action | Pinned commit | Tag |
|---|---|---|
| `actions/checkout` | `11d5960a326750d5838078e36cf38b85af677262` | v4.4.0, the current target of `v4` |
| `astral-sh/setup-uv` | `d4b2f3b6ecc6e67c4457f6d3e41ec42d3d0fcb86` | v5.4.2, the commit the annotated tag `v5` points to |

**How it lands.** There is no single shared file: org-zeroemployeeorg is private gold with Actions off, and it carries
no workflow. So each repository that carries `zeo.yml` applies the pin set in its own separately reviewed change. Its
`uses:` lines name the SHA, followed by a `# vX.Y.Z` comment. org-ducktyper-ai does this in a successor after PR 41,
which stays unchanged.

A later move to a newer version is a new pin-set revision, never a tag.
