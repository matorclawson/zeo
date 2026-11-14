# Reviewer operator reference plan

sow: zeoreviewer-SOW-01

AUTHORED, NOT APPLIED. Only R1–R3 are live changes. Apply after verified Git-store adoption and idle census; zeo-rt reseats. Do not edit frozen history or credential/session databases.

R1. `/Users/rodbot/.local/share/zeo/messenger/deploy/codex-seats.json:129`, zeoreviewer entry only. Exact replacement text:

    "cwd": "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeoreviewer/zeoreviewer-SOW-01-s2",

R2. `/Users/rodbot/.codex/config.toml:60`. Replace the old projects header with this exact text; preserve the following trust_level value:

    [projects."/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeoreviewer/zeoreviewer-SOW-01-s2"]

R3. Source `/Volumes/ZeoWorkCS/zeoreviewer/reviews-workspace` is a standalone clone, branch `zeoreviewer/reviews-cs-20261028`. It must be imported by the owning operator into the canonical common Git store at exact f9afb1a00cdac0ce8256f2cbc5c0bcda0d94471f and materialized as a registered worktree at `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeoreviewer/zeoreviewer-SOW-01-s2`, branch `zeoreviewer/zeoreviewer-SOW-01-s2`. A filesystem rename alone is invalid. Verify all tracked content, clean ignored/untracked state and complete refs/bundle custody before removing the old store. Preserve archived refs. This is a proposed operator procedure, not an authored executable move line.

The updated SOW frontmatter already records s1 (exists) and s2 (planned). Its exact path is `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeoreviewer/zeoreviewer-SOW-01-s1/projects/zero-employee/sow/zeoreviewer/zeoreviewer-SOW-01-independent-tier-zero-and-tier.md`.

Historical references are immutable: old working-plan.json lines684/1682 (progress-workspace), generated candidate ORG-CHART.json lines3122/3158/6512/11020/11056, prior review records and archive payloads retain original paths. Runtime must regenerate a current chart from the adopted registry; desired_folder and wake_mapping cwd will equal `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeoreviewer/zeoreviewer-SOW-01-s2`. The Oct30 chart is explicitly a NOT-installed candidate and must not be hand-edited.

OPERATIONAL-REFERENCE-HITS.json records the bounded own-path scan: own scripts and Git hooks, LaunchAgents and installed Messenger deploy text (excluding backups); config.toml inspected separately. No direct LaunchAgent or own skill helper matched. No exhaustive scan of other seats or secrets was performed. Installed zeo is an immutable installed binary pin, not one of these checkout paths.
