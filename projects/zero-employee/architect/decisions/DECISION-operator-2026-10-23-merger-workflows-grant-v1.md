**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Recorded by:** the Architect

# Operator decision, 2026-10-23 about 22:23 UTC: the merge bot merges workflow-file PRs too ("grant it")

## The operator's words
> "grant it"

The words answer the Architect's question of about 22:18 UTC, which set out two options:
- the council's recommendation: the operator merges council-approved workflow-file PRs by hand, as his reserved veto;
- "grant it": the merge bot gets the Workflows permission behind an allowlist.

## Context
- The merge bot (mator-merger) could not merge zeocore #182, nor seven other approved PRs that change .github/workflows. Their repositories: sovereign-agent, sovereign-agent-resources, dt-ffmpeg, dt-video, zeocreator (two) and zeointegrations.
- There were two reasons:
  - the installed merger build b7b50d58 has no workflows-token code;
  - GitHub refuses any App change to .github/workflows without workflows write.
- The council advised against the grant (ans_0d2fd6d70bf70005). Workflow files are the release executor, a reserved definition under RULING-471 amendment 1 r5, section 3c. A faulty or compromised merger holding that permission could rewrite release pipelines.
- The operator chose the grant.

## Decided
1. The merger may merge council-approved PRs that change .github/workflows, in the repositories on an explicit allowlist in its config. That is a reserved definition: the operator's decision, recorded here.
2. The allowlist, for now, is every repository the merger already merges. Adding or removing a repository is a config change under the existing install route.
3. A workflows-write token is minted ONLY for a PR that changes .github/workflows, and only for an allowlisted repository (merger main 74f6af6 design). Every other merge keeps the ordinary token.
4. Council approval stays required for every merge. The merger never bypasses the council/approve ruleset (council condition M3 on zeomerger PR 16).
5. The operator's section 3c veto on executor changes is exercised in review, before the council approves. A council approval of a reserved-path change names his answer, as it did for zeocore #182.

## What has to happen
- zeo-ledger: the allowlist in the merger release (config key, default empty), set in the install packet to the current repository list.
- The install itself: the council's packet, plus one operator sudo run.
- Each installation that the allowlist covers must show "Read and write access to code and workflows". profrodai showed it (operator, 21:5x UTC). zeroemployeeorg showed no pending request at 21:13 UTC; its permission list is read back after the install.
