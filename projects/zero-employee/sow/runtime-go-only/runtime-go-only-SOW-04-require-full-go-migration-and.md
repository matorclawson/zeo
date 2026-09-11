---
sow: runtime-go-only
n: 4
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: example-org/org
work_repo: example-org/zero-employee
requested_by: operator directive 2026-09-11 full Go migration and elders review PR
  plus issue
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — full migration directive captured; proposal prepared for elders review

## Latest directive and supersession

The Operator explicitly directs migration of every Python runtime/tooling responsibility to Go and removal of all Python code from the active zero-employee repository. Retired Python must move to a separate repository that is marked archived. The Swift zeo-app implementation remains Swift. This overrides SOW03 and language-architecture Rev2's optional-Python-tooling recommendation. The previous analyses and independent submissions remain preserved as history, not scope exceptions.

The Operator explicitly requests an org PR containing this review/proposal and a new issue linking the proposal for elders review. This is the current publication scope. No runtime migration, live deployment or archive completion is claimed by the reporting PR.

## Concrete proposal

Canonical proposal: `projects/zero-employee/briefs/ZEO-RUNTIME-FULL-GO-MIGRATION-PROPOSAL-2026-09-11-REV-1.md`, SHA256 `487c3ddfcfc823955358d929f5f576aa718abc8614c014ee5e7b99c6cd6eb473`, 165 lines. It includes source evidence, the decided destination, zero-Python scope including embedded code and app helpers, shared Go state ownership, binary deployment, six execution stages, a private archived-repository contract, 18 observable acceptance cases, and eight elders review questions.

Source baseline remains product a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8, clean on direct inspection. Tracked Python file count was freshly rechecked as190; this excludes embedded-code inventory and is not a completion metric. `projects/zeo-runtime.toml` still declares Go and Python. App support includes an installer DMG Python helper and eight Python window harnesses. Product PR111 remains a0276e140b2000fce56f9f4e5765e216848d8567; org PR686 remains open at f76e77e269ce567addaec242e0b28d108ec7d462. The migration preserves the outstanding staffing contract and its separate qualification obligations.

## Publication isolation and review

The previously unpushed reporting branch was rebased onto freshly fetched origin/main b2a9fa737de1a1c16593643e1499d65006b4baf7, replaying only this successor's two report commits. Unmerged predecessor staffing changes were not pulled into the new proposal PR. The predecessor worktrees and untracked draft are preserved.

Existing zeoapp Master and Sparring received an artifact notification for bounded proposal review and the explicit supersession of optional-tooling retention. Their new proposal reviews are pending; earlier language-boundary reviews are included with attribution and corrections. Elders review will have a stable commit-pinned proposal link, the PR and a concise issue body. No fabricated sign-off or actor identity is recorded.

## Verification and next acts

Proposal whitespace check passed; no product source changed and no candidate runtime tests/builds ran. Before publication, run the canonical SOW doctor and ordinary pre-push governance gate. Then push the report branch, create the org PR, verify its head/file list, create the elders issue with the immutable proposal URL, and read both remote objects back. Actual URLs and head are recorded in the following SOW.

All decisions and findings in this session are filed in the SOW chain: yes. Full migration implementation remains necessary after proposal review; this filing does not close it.
