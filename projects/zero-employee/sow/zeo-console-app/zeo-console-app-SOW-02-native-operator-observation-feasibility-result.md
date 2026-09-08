---
sow: zeo-console-app
n: 2
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07
branch: master/zeo-console-20260907
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 1
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Native Operator observation feasibility result

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

Native app implements opt-in Operator navigation, explicit runtime selection, real socket decoding and SwiftTerm screen rendering. It never spawns a process or forwards input. Its separate local bundle passes signing verification.

## Release and delivery

Operator authorized Principal execution/self-review while Master and Sparring were unavailable. No seat binding was invented; ZEO_INSTANCE_ID is absent from this tool process. One writer integrated both scoped charters on one branch. This is the permitted read-only outcome of issue 614 revision 3's construction budget, not an interactive-trial release or a permanent promotion. Self-review is not independent review. No renewed Operator permission is required to consume this result.

Implementation: f5a6b077561507de8aa1d064c25d946764d8da76, rebased onto c5b649d74b4173f3e15bcde255275e198d4b42a9 and remotely preserved on origin/master/zeo-console-20260907. PR: https://github.com/rodriveracom/zero-employee/pull/90. No merge is claimed. GitHub main requires one approving review and four status checks; this account has push but no admin permission.

The self-contained external-review result is https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575709734. The remote comment body exactly matched `projects/zero-employee/briefs/PRINCIPAL-ZEO-APP-CONSOLE-FEASIBILITY-RESULT-2026-09-07-Rev-4.md`; SHA-256 `2c0025735398b36d99fbf7735e3c5c84af61acf8267b67ad09f1b8100357db46`; updated `2026-09-07T21:17:04Z`. The companion charter shares the exact implementation and contract, not another implementation branch.

## Verification and evidence

Full make verify passed after rebase with umask 022: 1156 Python tests passed, one recorded skip, Go format/vet/race green. Existing launchd unsafe-mode fixture failure under 077 reproduced on untouched trunk and passed under 022, without source repair. make verify-app and final make verify-console passed. The native socket/renderer smoke was rerun after rebase. Upstream SwiftTerm is pinned at 5d14406844143538cd8f8851d2d8a67c1fe443e5 with its resolved graph and MIT license included.

Real tests used one explicitly private synthetic tmux server. Ten captures averaged 17.7 ms in the repeat observation; sibling marker excluded, same-pane process replacement refused, expiry/withdrawal refused, no client attachment created, runtime shutdown preserved actor. Empty/unmapped behavior and input/resize/launch/lease/stop refusal were tested. No live provider or fleet session was enrolled.

Evidence manifest, logs including initial failures, and captured native render are under `projects/zero-employee/evidence/console-feasibility-2026-09-07/`. Reproduction: implementation repo `make verify-console`. Detailed contract: `docs/operator-console-feasibility.md` at the implementation commit. The screenshots and logs are synthetic self-produced evidence, not Rod's perceptual verdict.

## Remaining boundary

Read-only snapshots do not satisfy full-terminal R0 acceptance. Lossless streaming, historical scrollback, authoritative actor mapping, human-input caller admission, one writable lease, final-delivery revocation/expiry fencing, paste/replacement races, external-client resize policy, real Claude/Codex operation and sleep/working-day recovery remain unperformed. No downstream-effect or 24/7 claim is made. Same-user processes remain inside the stated local trust domain; admission evidence references are not cryptographic authority.

Native observation is feasible; interactive feasibility is unproven, not disproven. This chain's bounded construction result is complete and rests as FINDING. Source integration and broader interactive construction remain separately identifiable outstanding work; no Master/Sparring availability is invented. The Operator's outage authorization remains the execution ground.
