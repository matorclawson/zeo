**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** DRAFT, for the operator to check · **Supersedes:** MAPPING-repo-renames-v1-2026-10-16.md (it applies his three layers: zeorecorder is a keep, zeocreator and zeo-site are asks, profrod-site is a keep) · **Rules:** the three layers (the operator, 2026-10-16: infra zeo, then publishing applications ducktyper.ai, then educational media properties); infrastructure = `zeo`+word with no hyphen; publishing applications = `dt-`+word; media properties keep their own names, and the repo-home rule (the operator, 2026-10-16: private repositories live under rodriveracom, public ones under their own org; matorclawson holds forks only)

# The repository rename mapping: old name to new name

**Sources:** the merging app's installed config, the council's installed config, the PR tracker, and every clone's remotes on matormini (54 names, read 2026-10-16 ~00:35Z), plus what was decided tonight. A repository that appears in none of them is missing here. **The completeness check (Step 3 on the operator's page) lists every repository GitHub actually has and flags any not in this table.**

Columns:
- **m** = in the merging app's config;
- **c** = in the council's config;
- **Change:** RENAME, KEEP, NEW, or **ASK** (the operator's decision; nothing happens to it until he answers).

## rodriveracom (should all be PRIVATE)

| Today | New | Change | m | c | Notes |
|---|---|---|---|---|---|
| zero-employee | **zeoruntime** | RENAME | yes | yes | infrastructure: the zeo runtime |
| zeo-site | **dt-site** or **zeosite** | **ASK** | yes | yes | the standard site platform the media properties publish on. That is a publishing application (dt-site), unless you see it as infrastructure (zeosite). |
| zeobroadcastingstudio | **dt-broadcastingstudio** | RENAME | yes | yes | publishing application |
| zeobroadcastingstudio-assets | **dt-broadcastingstudio-assets** | RENAME | yes | yes | publishing application |
| zeonewsroom | **dt-newsroom** | RENAME | yes | yes | publishing application |
| zeorecorder | zeorecorder | KEEP | no | yes | infrastructure (the factory's org-memory writer, per the 10-11 topology ruling). v1 wrongly had dt-recorder. |
| ducktyper | **dt-animationstudio** | RENAME | no | yes | publishing application: the DuckTyper engine |
| ducktyper-visuals | **dt-animationstudio-visuals** | RENAME | no | yes | publishing application |
| ducktyper-assets | **dt-animationstudio-assets** | RENAME (proposed) | no | no | publishing application; exists per the council; say "no" to keep it |
| zeoproofreader | **dt-proofreader** | RENAME | no | no | publishing application: quality control (new seat) |
| zeo-operator | **zeooperator** | **ASK** | (the veto list) | no | infrastructure, so the rule says no hyphen. Its file path is in the merger's config as `veto_repo`. |
| zeoapp | zeoapp | KEEP | yes | yes | |
| zeoarchitect | zeoarchitect | KEEP | yes | yes | |
| zeoconnect | zeoconnect | KEEP | yes | yes | |
| zeocouncil | zeocouncil | KEEP | yes | yes | |
| zeomerger | zeomerger | KEEP | no | yes | |
| zeomessenger | zeomessenger | KEEP | yes | yes | |
| profrod-site | profrod-site | KEEP | yes | yes | a media property: it keeps its own name (operator, 2026-10-16) |
| org-zeroemployeeorg | org-zeroemployeeorg | KEEP | yes | yes | records repositories keep the org- prefix |
| org-profrodai | org-profrodai | KEEP | yes | yes | records |
| org-rasahq | org-rasahq | KEEP | yes | yes | records |
| org-ducktyper-ai | org-ducktyper-ai | KEEP | no | yes | records |
| mem-zeoledger | mem-zeoledger | NEW | no | no | step 2b |
| tool-zeoledger | tool-zeoledger | NEW | later | on request | step 2b |
| art-zeoledger | art-zeoledger | NEW | no | no | step 2b |

## zeroemployeeorg (should all be PUBLIC)

| Today | New | Change | m | c | Notes |
|---|---|---|---|---|---|
| zeocore | zeocore | KEEP | yes | yes | |
| zeocreator | **dt-creator** | **ASK** | yes | yes | "Ducktyper Creator" in the 10-11 topology ruling, so a publishing application. It is public, so it would also move to ducktyper.ai's own GitHub org once that org exists (D5, still open). Its PyPI package name is unaffected. |
| pomar | pomar | KEEP | yes | yes | |
| zeocore-examples | zeocore-examples | **ASK** | no | no | The rule would give `zeocoreexamples`, which is hard to read. I'd keep the hyphen for sub-repositories. |
| org | ? | **ASK** | no | no | An old shared records repository (one clone points here). Keep, archive, or fold into org-zeroemployeeorg? |
| ai-agency-os | ? | **ASK** | no | no | Legacy; no seat works on it. Archive? |
| quackverse | ? | **ASK** | no | no | Legacy Python project. Keep or archive? |
| sovereign-agent | ? | **ASK** | no | no | A second remote of profrodai/sovereign-agent's clone. Is it a duplicate, to archive? |

## profrodai (should all be PUBLIC)

| Today | New | Change | m | c | Notes |
|---|---|---|---|---|---|
| sovereign-agent | sovereign-agent | KEEP | yes | **no** | coverage gap: the council's config lacks it |
| profrodai-resources | profrodai-resources | KEEP | **no** | yes | coverage gap: the merging app lacks it |
| sovereign-agent-resources | sovereign-agent-resources | KEEP | no | no | |

## Other

| Owner/name | Change | Notes |
|---|---|---|
| sovereignagents/brand | **ASK** | Uses the org's OLD name (sovereignagents). GitHub may redirect it to zeroemployeeorg/brand. Keep it, rename it, or archive it? |
| RasaHQ/* (rasa-community, -resources, -benchmarks) | out of scope | Not ours to rename, merged by hand |
| matorclawson/* (17 forks) | each follows its parent | The fork rule matches by name, so every fork is renamed to its parent's new name in the same pass |

## What the switch does (prepared, not run; after Friday's newsletter test)
1. **The products first:** the merging app and the council key repositories by GitHub id (two reviewed PRs), so a rename can't stop merging.
2. **One paste with a dry run:** rename on GitHub (rodriveracom), then the matorclawson forks; update both configs and the veto list; read everything back. Each stage has an undo.
3. **The seats** update their clones' remotes, and zeo-ledger's push wrapper gets the new names.
