---
sow: master
project: ducktyper
corpus: org
rev: a
n: 49
predecessor: master-SOW-48-stale-flag-evidence-for-dag.md
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "48"
status: FINDING
lifecycle: DECISION-RECORD
issue_first: true
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
done_when: "the three surviving branches merge to main and their worktrees are removed - the merge act awaits either the git-merge deny removal or the operator's sitting"
restaufwand: 1
ledger:
  - claim: "SEVEN BRANCHES CLASSIFIED BY MEASUREMENT, FOUR RETIRED WITH ARCHIVE-BEFORE-DELETE [SHIPPED] - operator directive 2026-08-16. Measured unique/behind vs origin/main c4003799 for all seven. Retired: feat/animated-variants (0 unique, merged long since) and feat/props (0 unique) tagged archive/integrated/*; feat/cli-lint (1 unique, superseded by v2 per CLI-LINT-SOW-03) tagged archive/superseded/*; feat/palette-census-recon (1 unique = a063e504, the operator's preservation commit) tagged archive/recon/*. All four tags pushed to origin, all four local branches deleted, worktrees ducktyper-cli-lint and ducktyper-palette-census removed. Survivors, merge-ready: feat/cli-lint-v2 b5b50395 (0 behind), feat/voice-cast-002 38490e35, feat/gate-cli 5420d49d - all three on origin, all three gate-verified in their own SOWs"
    state: SHIPPED
    commit: ducktyper@c4003799
    check: "git tag -l 'archive/*' lists the four; git ls-remote origin lists the four tags plus exactly three feat/ heads; git worktree list shows main plus exactly the three survivor worktrees; git rev-list counts pasted in-session"
    gate: "none - branch topology act, no code changed; each survivor's own SOW carries its verify evidence"
  - claim: "SESSION CAPABILITY MAP UNDER THE NEW REGIME, MEASURED NOT ASSUMED [FINDING] - own-branch and tag pushes OPEN (four tags + feat/cli-lint-v2 pushed by this seat, its first sanctioned pushes); trunk push DENIED by the semantic hook for main in EVERY repo the session touches, including the org sows trunk; git merge/rebase/reset --hard still glob-denied. Two consequences for the operator: (1) the three merges still need either the git-merge deny removed or the operator's sitting; (2) the hook collaterally blocks the SOWS trunk push for all seats - org filings pile up locally until an operator push, inverting the RULING-007 durability doctrine for the one repo whose trunk every seat is SUPPOSED to reach. The hook's own deny message promises a 'passed gate' path that does not exist in its code - aspiration, not mechanism"
    state: FINDING
    commit: self
    check: "hook read to EOF at .claude/hooks/check-trunk-push.sh (no gate-token branch exists in the code); org trunk push attempt denied with the hook's message, pasted in-session; tag and branch pushes succeeded same session"
    gate: "none - capability measurement"
---

# master SOW-49 — the consolidation pass, this seat's half, and the two decisions it surfaces

The operator's half (cursor absorb integration, verify-full green, c4003799 pushed, cursor branch
archived-then-deleted) is recorded in the operator's own summary. This SOW records the seat's
half: the seven-branch classification (ledger 1) and the capability map the new push regime
produces (ledger 2). The two open decisions ride to the operator: unlock `git merge` for the
Master seat or run the three-merge sitting; and repo-scope the trunk-push hook (or implement its
promised passed-gate path) so the sows trunk stays seat-pushable while work-repo trunks stay
guarded.

- ducktyper Master (AGENT, RULING-206), 2026-08-16
