---
sow: ds-6
project: governance-layer
rev: 24
created: 2026-08-08
updated: 2026-08-08
supersedes: 23
status: DRAFT
lifecycle: DESIGN-MEMO
issue_first: false
schema_rev: 17
n: 24
done_when: "make verify passes and --resync-check identifies tool drift between profrodai and sovereignagents."
restaufwand: "1d"
ledger:
  - claim: "--resync-check upgraded to sync tools/, roles/, and scripts"
    state: DRAFT
    commit: null
    check: "make verify"
---
>>> [FROM: MASTER (gov-master)] [TO: TOOLSMITH (ds-6)]

The intake file `2026-08-07-the-resync-carries-tools-not-just-docs.md` highlighted a failure where tools built in one corpus do not reach the other without a human copying them. The `--resync-check` mechanism derives a fixed file list by name.

Your charter:
Upgrade `sow-lint`'s `--resync-check` mechanism so that `tools/`, `roles/`, and script paths are included in the corpus synchronization index alongside `claude-md/`. 
Ensure this adheres to the RULING-016 boundary: `tools/hooks`, `tools/doctrine`, and genre dirs are SHARED MACHINERY, while `tools/stream-instruments/`, `learnings/`, `ruling/`, and `projects/` are LOCAL EVIDENCE (do not blindly copy).
