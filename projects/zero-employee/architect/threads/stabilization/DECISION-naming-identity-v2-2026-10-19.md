**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Supersedes in part:** DECISION-naming-identity-v1-2026-10-18 (its convention stands; this revision adds the alignment rule). **Source:** the operator at about 01:29 UTC: "you need to fix the namings for the seats ... We have a mismatch in our internal names, the names that the seats themselves think they have, and the name of our tmux terminals, etc, you must align everything for everyone and inform them." Written at 01:32 UTC.

# DECISION: one name per seat, everywhere (v2)

## The rule
1. **A seat's NAME is its mailbox seat id**, exactly as `zmsg seats` lists it: architect, dt-library, dt-proofreader, ducktyper, ducktyper-ops, pomar, pomar-cc, pomar-guest, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeo-rt-seats, zeoapp, zeoarchitect, zeoconnect, zeoconnect-integrations, zeoconnect-ops, zeoconnect-tools, zeoconnect-ui, zeocore, zeocouncil, zeocreator, zeofetch, zeointegrations, zeomessenger, zeonewsroom, zeoreviewer, zeroemployee. The human is `operator`.
2. **That same string is used in every place a seat is named:**
   - the tmux or terminal session name;
   - the first line of every status ("Seat: <id>");
   - SOW owner lines and branch prefixes;
   - the council and merger configs;
   - the waker map and the session registry;
   - the register and all records.

   No capitals, no decoration ("POMAR Codex", "ZEO-LEDGER" and "DuckTyper-maintainer" are not names).
3. **A role is separate from the name and is written as a role:** "Role: maintainer of zeocore" or "Role: operator of zeoconnect", per the v1 convention (`<product>-maintainer`, `<product>-operator` and `<product>@<env>` name ROLES and ENVIRONMENTS, never seats). "zeocore-maintainer" is the maintainer role held by the seat named zeocore.
4. **Products keep their repository names:** profrod-site, rasa-community, zeo-site, zeobroadcastingstudio and so on. A seat's name is not its product's name. The seat **profrod** maintains profrod-site; **rasa** maintains rasa-community; **rasa-bench** runs the AX benchmark; **zeroemployee** maintains zeo-site, the zeroemployee.org homepage.
5. **Services are not seats:** zbs-studio and zbs-recwatch are the studio's own processes (in the v1 form, zbs@studio). They keep their session names, labelled as services.
6. **A confusable pair, kept and always written in full:** **zeointegrations** (the zeointegrations repo) and **zeoconnect-integrations** (zeoconnect's integrations seat).
7. **Paths are not renamed:** existing worktree and evidence directories, including the misspelled zeobroacastingstudio-zbs, stay where they are, because records cite them. New directories use the seat name.

## Done at 01:31:54 UTC (Mac mini, Architect)
tmux sessions renamed to their seat names; nothing else referenced the old names (checked):
- profrod-site → **profrod** (default socket)
- rasa-community → **rasa** (zeo2)
- rasa-community-benchmarks → **rasa-bench** (zeo2)
- zeo-site → **zeroemployee** (zeo2)

After the rename every mailbox seat on the Mac mini has a session of the same name, except pomar and pomar-cc, which run on ENG-UK-0006 (checked separately) and operator (the human).

## Owed
- **pomar** and **pomar-cc:** confirm their ENG-UK session and terminal names equal their seat names, or rename them.
- **zeo-rt-seats** (the session registry): record seat id, session name, host, and role or product in one row per seat, and refuse a registration whose session name differs from its seat id.
- **The work-management CLI (C21):** `zeo sow list --seat <id>` failed with "unknown flag --seat" (profrod-ops, 01:2xZ). The seat filter is a requirement of the C21 board and `next`.
- **Every seat:** from its next status on, open with "Seat: <its id>" and "Role: ...", per rule 3.
