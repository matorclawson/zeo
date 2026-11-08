**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Supersedes:** DECISION-naming-identity-v2-2026-10-19 (which was WRONG: it made the mailbox id the name). **Source:** the operator at about 02:22 UTC: "you have not updated the names across tmux names and also seats ... This one is still called ducktyper in tmux, and it was unaware of its actual new name". His example names: dt-animationstudio-maintainer and dt-broadcasting-studio-maintainer. Written at 02:23:40Z.

# DECISION: a seat is named for its repository and its role (v3)

## The rule
- **NAME = <repository>-<role>.** The repository is the product's GitHub repo name. The role is **maintainer** (builds it) or **operator** (runs or publishes it). A seat that maintains one area of a repo is <repository>-<area>-maintainer.
- **The NAME is used everywhere:** the tmux session, the first "Seat:" line of every status, how the seat refers to itself, SOW owner lines, and new branch prefixes.
- **The mailbox id is ROUTING ONLY** until zeomessenger ships the rename. A seat writes "Seat: dt-animationstudio-maintainer (mail: ducktyper)" until then.

## The mapping (old mailbox id, then the NEW NAME, then the repository)
| Old id | NEW NAME | Repository |
|---|---|---|
| ducktyper | dt-animationstudio-maintainer | rodriveracom/dt-animationstudio |
| ducktyper-ops | dt-animationstudio-operator | rodriveracom/dt-animationstudio |
| zbs | dt-broadcastingstudio-maintainer | rodriveracom/dt-broadcastingstudio |
| zeonewsroom | dt-newsroom-maintainer | rodriveracom/dt-newsroom |
| dt-library | dt-library-maintainer | rodriveracom/dt-library |
| dt-proofreader | dt-proofreader-maintainer | rodriveracom/dt-proofreader |
| zeofetch | zeofetch-maintainer | rodriveracom/zeofetch |
| zeoapp | zeoapp-maintainer | rodriveracom/zeoapp |
| zeomessenger | zeomessenger-maintainer | rodriveracom/zeomessenger |
| zeoconnect | zeoconnect-maintainer | rodriveracom/zeoconnect |
| zeoconnect-ops | zeoconnect-operator | rodriveracom/zeoconnect |
| zeoconnect-ui | zeoconnect-ui-maintainer | rodriveracom/zeoconnect (UI) |
| zeoconnect-tools | zeoconnect-tools-maintainer | rodriveracom/zeoconnect (tools) |
| zeoconnect-integrations | zeoconnect-integrations-maintainer | rodriveracom/zeoconnect (integrations) |
| zeocore | zeocore-maintainer | zeroemployeeorg/zeocore |
| zeocreator | zeocreator-maintainer | zeroemployeeorg/zeocreator |
| zeointegrations | zeointegrations-maintainer | zeroemployeeorg/zeointegrations |
| zeocouncil | zeocouncil-maintainer | rodriveracom/zeocouncil (it also runs the council review lane) |
| zeoarchitect | zeoarchitect-maintainer | rodriveracom/zeoarchitect |
| zeo-ledger | zeomerger-maintainer | rodriveracom/zeomerger (it also carries the org records) |
| zeo-rt | zeoruntime-maintainer | rodriveracom/zeoruntime |
| zeo-rt-ledger | zeoruntime-ledger-maintainer | rodriveracom/zeoruntime (ledger and store) |
| zeo-rt-seats | zeoruntime-seats-maintainer | rodriveracom/zeoruntime (sessions and observer) |
| zeo-rt-sched | zeoruntime-scheduler-maintainer | rodriveracom/zeoruntime (scheduler) |
| zeo-rt-review | zeoruntime-reviewer | rodriveracom/zeoruntime (review) |
| zeo-rt-pr | zeoruntime-contributor | rodriveracom/zeoruntime (PR lint and open) |
| pomar | pomar-maintainer | zeroemployeeorg/pomar |
| pomar-cc | pomar-contributor | zeroemployeeorg/pomar |
| pomar-guest | pomar-guest-maintainer | zeroemployeeorg/pomar (the Ubuntu guest) |
| profrod | profrod-site-maintainer | rodriveracom/profrod-site |
| profrod-ops | profrod-site-operator | rodriveracom/profrod-site |
| rasa | rasa-community-maintainer | RasaHQ/rasa-community |
| rasa-ops | rasa-community-operator | RasaHQ/rasa-community (content) |
| rasa-bench | **rasa-community-benchmarks-maintainer** (v3.1, the seat's correction 02:28Z) | RasaHQ/rasa-community-benchmarks |
| zeroemployee | zeo-site-maintainer | rodriveracom/zeo-site |
| zeoreviewer | zeoreviewer | (the org-wide PR reviewer; no single repo) |
| architect | architect | (the operator's Architect) |

The operator wrote "dt-broadcasting-studio" and "dt-animationsstudio"; the names above use the exact repository spellings (dt-broadcastingstudio, dt-animationstudio). He may correct any row; a correction is applied as v3.1.

## Migration (staged, so nothing breaks)
1. **NOW (Architect):** tmux sessions renamed to the NEW NAMES on the Mac mini.
2. **NOW (every seat):** use the NEW NAME in every status and self-reference, with "(mail: <old id>)" until step 3.
3. **zeomessenger-maintainer, by 2026-10-19 12:00Z:** mailbox rename with aliases. Mail to the new name or the old id reaches the same inbox; seats list under the new name; the waker map and the digest use the new name.
4. **zeomerger-maintainer and zeocouncil-maintainer, by 18:00Z:** register the new names as additional branch prefixes and seats in the merger and council configs (register-first). One reviewed operator line, so old and new prefixes both work.
5. **zeoruntime-ledger-maintainer:** new SOWs use the new owner names; old SOWs are read through this table; no backfill.
6. **zeoruntime-seats-maintainer:** the session registry records name, old id, host, repo and role, and refuses a mismatched session name.

## Correction, 02:27:51 UTC: tmux renames reverted (a technical dependency found)
- **What broke:** zeomessenger reported that zmsg takes a seat's identity from the tmux SESSION NAME when ZMAIL_INSTANCE is unset. The 02:24Z renames broke "who am I" for seats relying on that.
- **Fix:** every Mac mini session was reverted to its mail id at 02:27:51Z.
- **What still stands:** the NAMES in this decision stand for every status and self-reference.
- **Migration step 1 is now bundled with step 3:** the tmux sessions take the new names in the same step as zeomessenger's mailbox aliases, with zmsg resolving the name to the routing id. That step is part of the signed build at the operator's attended install sitting.
- **My lesson:** check how a tool derives identity before renaming what it reads. My earlier dependency check grepped for literal old names and missed this, because zmsg reads the session name dynamically.
