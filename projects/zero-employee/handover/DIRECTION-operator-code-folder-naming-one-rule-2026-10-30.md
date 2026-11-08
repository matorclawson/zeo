**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** `ACTIVE`

# Operator direction, 30 Oct 02:35 UTC: one naming rule for the code folders

He pasted both listings and wrote: "i see a lot around dt-animationstudio and profrod-site left ... we are not being consistent with the naming, with zero-employee-worktrees likely being worktrees from zeoruntime".

He is right on both points (zero-employee is zeoruntime's old name).

## The one rule (agreed 29 Oct, now enforced on every folder)

- `code/<github-org>/<github-repo>/main` is the one main checkout; `code/<github-org>/<github-repo>/worktrees/<seat-or-topic>` holds every other working copy.
- `<github-org>` is the owner of the original repository (the fork's parent), in lower case: rodriveracom, zeroemployeeorg, profrodai, ducktyper-ai, rasahq. `<github-repo>` is its current name on GitHub.
- No seat names, old repo names, typos or date suffixes as top folders. Recovery and preservation copies go to code-quarantine-20261028 (nothing deleted). Material that is not code (for example SA_Media) goes to the media vault or quarantine.

## Target for code/zeroemployeeorg (as found at 02:35)

| now | becomes |
|---|---|
| org-architect, org-ledger, org-zeocontrolling, zeoconnect-ops/org | rodriveracom/org-zeroemployeeorg/worktrees/architect, zeo-ledger, zeocontrolling, zeoconnect-ops |
| zeoconnect, zeomessenger, zeoagenda, zeo-site, zeoarchitect, zeocontrolling, zeocouncil, doorbells | rodriveracom/<same>/main |
| zeonewsroom | rodriveracom/dt-newsroom/main |
| zeobroacastingstudio-zbs | rodriveracom/zeobroadcastingstudio/worktrees/zbs |
| profrod-ops/profrod-site | rodriveracom/profrod-site/worktrees/profrod-ops |
| zero-employee-worktrees, zeo-rt-review | rodriveracom/zeoruntime/worktrees/<topic>, or quarantine on zeo-rt's word |
| rasa-ops/fork | rasahq/rasa-community/worktrees/rasa-ops |
| sovereign-agent | profrodai/sovereign-agent/main |
| zeocore, zeocreator, zeointegrations, pomar, quackverse, ai-agency-os | stay in zeroemployeeorg/<repo>/main (+ worktrees) |
| brand | owner question: its remote rodriveracom/zeroemployee-brand no longer resolves |
| SA_Media, ducktyper-ops (empty) | media vault or quarantine |

Top level: aipengineer goes under rodriveracom; the dated ducktyper-*, profrod-*, recovery, ci-cost and pr7364 folders go under their repo's worktrees or to quarantine by their owners' answers (due Fri 12:00Z).

## Dates

Seat working folders move one seat at a time from Fri 30 Oct 06:00Z (the Architect last); owner answers Fri 12:00Z; both listings follow the rule by **Fri 30 Oct 14:00Z**, checked by the Architect with ls the same hour.

## Addendum 1, 02:40Z: the org folder is the thematic home, not the GitHub owner (operator, about 02:45 UTC)

His words: "we should remember that they are under rodriveracom simply for the rulesets, as they are private repos, but thematically, they belong to zeroemployeeorg or profrodai or ducktyper-ai".

This replaces "org = the original repository's owner" above. **`<org>` is the property the repo belongs to**, by the three layers he ruled on 11 and 16 Oct: factory (zeroemployeeorg), publishing applications (ducktyper-ai), media properties (profrodai, rasahq, aipengineer and the others). The repo name stays its current GitHub name.

| repo (current GitHub name) | folder |
|---|---|
| org-zeroemployeeorg, zeoconnect, zeomessenger, zeoagenda, zeo-site, zeoarchitect, zeocontrolling, zeocouncil, doorbells, zeoruntime, zeoapp, zeocore, pomar, zeointegrations, quackverse, ai-agency-os, zeoerp | zeroemployeeorg/<repo> |
| dt-newsroom, zeobroadcastingstudio, zeocreator, ducktyper, dt-animationstudio and every dt-* repo | ducktyper-ai/<repo> |
| profrod-site, profrodai-resources, sovereign-agent, org-profrodai | profrodai/<repo> |
| rasa-community, rasa-community-resources, org-rasahq | rasahq/<repo> |
| aipengineer-site, org-aipengineer | aipengineer/<repo> |
| repos that belong to none of these (personal ones such as dreamhuggers-expenses) | rodriveracom/<repo> |

So the rows in the first table that said rodriveracom/... now read zeroemployeeorg/..., ducktyper-ai/... or profrodai/... by this table. The dates are unchanged (both listings follow the rule by Fri 30 Oct 14:00Z).

**Correction, 02:53Z:** zeobroadcastingstudio is now named dt-broadcastingstudio on GitHub (id 1375044344), so its folder is ducktyper-ai/dt-broadcastingstudio. Every folder takes the name the GitHub API returns at the time of the move, not a name from this record's examples.
