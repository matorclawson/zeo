---
sow: authoring-substrate
n: 3
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Three reviewable green substrate PRs and immutable verified elder evidence
  precede consumer release migration
restaufwand: Executor PR, reference consumer, elder packet, release checkpoint
sow_repo: example-org/org
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-08
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

ZeoCore PR A is open as https://github.com/profrodai/zeocore/pull/59, code eb443e24 and CI repair a542afe4. Full local make verify passes 3962 tests with 4 skips and coverage 90.27%. All GitHub checks are green at a542afe42266dee2d79ace64ba30717899618d0e; protected review remains REVIEW_REQUIRED.

The first CI run correctly failed: the Ubuntu runner lacked the external Pandoc executable needed by the newly real conversion tests. Added explicit Pandoc installation; no test skip or lowered gate. The premature first PR create raced the pre-push hook and failed because the branch was not yet remote; after the full push completed, PR creation succeeded. This was command sequencing, not authentication or repository administration.

PR A implementation decisions: preserve low-level conversion details and legacy path methods; new exclusive output paths with full hashes; strict directory promotion after every required item succeeds; optional failures remain ordered; duplicate identifiers/destinations, traversal, symlinks, path aliases, nested/case-folded output collisions fail. Text parser-generated IDs are not declared IDs; new receipt conversions assign deterministic IDs, and IPYNB pair comparison checks declared IDs. Unknown notebook/cell metadata and attachments are hash-compared. Parity uses diagnostic Markdown pairs and IPYNB pairs; cross-format transport metadata is not silently ignored. Pandoc structure never implies human visual approval; HTML imports create new review drafts.

Executor worktree is /Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-notebook-execution-20260909 on principal/notebook-execution-20260909, based on PR A. Approved notebook dependencies are installed only as an optional extra. Real-kernel controls pass all 19 cases: syntax, assertion, ordinary exception, missing kernel, crash, cell timeout, whole-run timeout, stale unevaluated output, fresh state, filtered synthetic secrets, and cleanup of actual kernel/child PIDs after success/failure/timeouts/crash. Incomplete Python syntax is reported by IPython as _IncompleteInputError; classification now names it as syntax failure. Preflight errors remain distinct.

Executor full make verify passes 3981 tests, 4 skips, coverage 90.12%. The only subsequent change makes CI run on stacked PR target branches; full re-gate is running. Parent and kernel use temporary HOME/config, a private kernelspec and local IPC; only the Python kernel in the declared environment is provisioned. Process/network isolation remains UNAVAILABLE. Standard child cleanup is proved; hostile daemonization and an OS sandbox are not claimed. Supplied-code execution is not learning evidence.

Next: open separately reviewable PR B; implement PR C fixture and reference consumer under IntegrationEnvironment test/production roots. Migration into ZeoTutorial remains sequenced after the supported ZeoCore release under issue 639, not weakened with private imports. Prepare a flat packet and post an anonymously hash-verified immutable download to organization issue 639. All session decisions/findings are filed in this chain: yes.
