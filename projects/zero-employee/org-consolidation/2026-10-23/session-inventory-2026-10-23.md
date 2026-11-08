**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `FINDING` (read-only inventory, no session touched)

# tmux session inventory, matormini and ENG-UK, 2026-10-23

- Started: `date -u` = Fri Oct 23 12:19:41 UTC 2026. Finished: see the end of this file.
- Method, read only: `tmux -L <socket> ls / list-panes / list-clients / capture-pane -p`, `ps -t <tty>`, `ps eww` (env of own processes; only ZMAIL_* and ZEO_* names recorded, token/key values filtered out), `lsof -p` (cwd and open Codex rollout files), `~/.claude/sessions/<pid>.json` (Claude Code's own pid-to-sessionId record), `~/.zsh_history` timestamps, and the same over `ssh -o BatchMode=yes rodbot@100.125.183.112`. Pane text was treated as data.
- Pane timestamps in tails are local time (matormini is UTC+1).

## Counts

| Host | Socket | Server | Sessions |
|---|---|---|---|
| matormini (uid 501) | default | running | 4 |
| matormini | zeo2 | running | 43 |
| matormini | attach | no server (stale socket file, Oct 21 02:07 local) | 0 |
| matormini | zmsgprobe | no server (stale socket file, Oct 12 08:16 local) | 0 |
| ENG-UK-0006 (uid 503) | default | no server (stale socket file) | 0 |
| ENG-UK-0006 | zeo2 | running | 2 |
| **Total** | | | **49** |

By kind: Claude Code 17 (16 local, including this Architect, + pomar-cc on ENG-UK), Codex 27 (26 local + pomar on ENG-UK), utility 2 (zbs-recwatch, zbs-studio), bare shell 3 (93, keychain-unlock, keychain-unlock2).

Attached clients: default/architect (client pid 16335, `tmux attach -t architect`), default/zbs (client pid 13671, `tmux attach`, 6 days old), zeo2/zeoagenda-maintainer (client pid 68011, `tmux -L zeo2 attach`), ENG-UK zeo2/pomar-cc (client pid 85078).

## Inventory table

Agent session id: Claude = `sessionId` from `~/.claude/sessions/<pid>.json` (matches `--resume` argv where present); Codex = the rollout file the process holds open (`lsof`), which matches the `resume <id>` argv where present. ZMAIL_INSTANCE "unset" means zmsg derives identity from the tmux session name (zeomessenger behaviour recorded in DECISION-naming-identity-v3, 02:27:51Z correction). "stale cwd" means `lsof` cannot resolve the process cwd (the ZeoWork directory vnode it started in is gone, see Finding F1).

| host | socket | session | process kind | agent session id | ZMAIL_INSTANCE | cwd | state | notes |
|---|---|---|---|---|---|---|---|---|
| matormini | default | architect | claude 2.1.299, `--resume` | 32a006b9-cfaa-43e3-8c6f-6c4135005a12 | unset (ZEO_TMUX_SEAT=inactive, ACCOUNT=none) | /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect | working | the runtime Architect (this session's parent); created 10-10 02:38Z; attached |
| matormini | default | profrod | codex `resume` | 01a101cd-101f-7132-8b8f-62ccef59d5ab | unset | -C /Volumes/AIPEMedia1/code/profrod-site-recovery-20261003 (proc cwd ~) | idle | created 10-14 14:58Z; last turn 12:59 local; only Codex seat on default socket |
| matormini | default | zbs | claude 2.1.304, `--resume --permission-mode auto` | d7fc6540-05c6-43ec-94c5-520b66af4133 | zbs | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs | idle | created 10-20 10:58Z; status idle since 10-23 00:38 local; attached; SAME session id as zeo2/zbs |
| matormini | default | zeocore | claude 2.1.291, `--continue` | 970b383e-c4be-43d7-9898-6fe0d7ac3237 | unset (ZEO_TMUX_SEAT=master) | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore | idle | created 10-08 02:21Z; "compacted while idle" |
| matormini | zeo2 | 93 | bare zsh | none | n/a | /Users/rodbot | dead shell | created 10-23 12:06:20Z by a bare `tmux -L zeo2` typed in a rodbot shell (zsh_history `: 1792757180:0;tmux -L zeo2`); prints "Seat inactive" |
| matormini | zeo2 | dt-animated-comics-maintainer | codex | 01a15758-8bc9-7d22-a419-267f254eb8b1 | dt-animated-comics-maintainer | -C /Volumes/ZeoWork/dt-animated-comics-maintainer/dt-animationstudio (stale cwd) | idle | created 10-20 03:26Z |
| matormini | zeo2 | dt-comic-slides-maintainer | codex | 01a15758-8ae2-76c1-91f7-f2982d045e8b | dt-comic-slides-maintainer | -C /Volumes/ZeoWork/dt-comic-slides-maintainer/dt-animationstudio (stale cwd) | idle | created 10-20 03:26Z |
| matormini | zeo2 | dt-hud-maintainer | codex | 01a15758-8bc9-77f1-9cac-50767f2bfbc0 | dt-hud-maintainer | -C /Volumes/ZeoWork/dt-hud-maintainer/dt-animationstudio (stale cwd) | idle | created 10-20 03:26Z |
| matormini | zeo2 | dt-library | codex | 01a14c69-b33a-7741-9b7d-fe9cf09f47ad | dt-library | -C /Volumes/ZeoWork/dt-library/dt-library (stale cwd) | idle | created 10-18 00:29Z |
| matormini | zeo2 | dt-proofreader | codex | 01a14c69-b369-7863-80b5-703f70215bc2 | dt-proofreader | -C /Volumes/ZeoWork/dt-proofreader/dt-proofreader (stale cwd) | idle | created 10-18 00:29Z |
| matormini | zeo2 | ducktyper | codex `resume` | 01a101c7-a342-7001-9465-c67760e0c933 | unset | -C /Volumes/AIPEMedia1/code/ducktyper-recovery-20261003 (proc cwd ~) | idle | created 10-16 23:10Z; 1 background terminal running |
| matormini | zeo2 | ducktyper-ops | claude 2.1.296, launched with charter prompt | ca076ba8-7fee-46f0-853b-8182adc3c975 | ducktyper-ops | /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-ops (empty dir, not a repo) | idle | created 10-12 14:17Z |
| matormini | zeo2 | keychain-unlock | bare zsh | none | n/a | /Users/rodbot | dead shell | created 10-21 00:37Z (`tmux -L zeo2 new-session -s keychain-unlock`) |
| matormini | zeo2 | keychain-unlock2 | bare zsh | none | n/a | /Users/rodbot | dead shell | created 10-21 23:55Z; last command `security unlock-keychain ~/Library/Keychains/login.keychain-db` at 00:55 local |
| matormini | zeo2 | pomar-guest | codex | 01a14a9c-58ca-7b72-85e5-846a8f5fd8c8 | pomar-guest | -C /Volumes/ZeoWork/pomar-guest/pomar (stale cwd) | idle | created 10-17 16:05Z |
| matormini | zeo2 | profrod-ops | claude 2.1.296, charter prompt | f0de435a-e940-46ad-af1b-0053003e8fd7 | profrod-ops | /Volumes/AIPEMedia1/code/zeroemployeeorg/profrod-ops | idle | created 10-12 13:04Z |
| matormini | zeo2 | profrod-site-designer | codex | 01a15760-eb2e-79c1-bdd4-91e128549128 | profrod-site-design | -C /Volumes/ZeoWork/profrod-site-design/profrod-site (stale cwd) | idle | created 10-20 03:35Z; tmux name differs from mailbox id |
| matormini | zeo2 | rasa | codex `resume` | 01a1023d-556f-7e92-ab59-5b1fb5cd23ca (+3 rollouts of 10-21 open: 01a15e56-f9ca..., 01a15e58-bf98..., 01a15e58-ddfc...) | unset | -C /Volumes/AIPEMedia1/code/rasa-community-recovery-20261003 (proc cwd ~) | idle | created 10-16 22:55Z |
| matormini | zeo2 | rasa-bench | codex `resume` | 01a121da-f744-7513-b32f-cb23acd4a9c5 | unset | -C /Volumes/AIPEMedia1/code/rasahq/rasa-community-benchmarks (proc cwd ~) | idle | created 10-16 22:51Z |
| matormini | zeo2 | rasa-ops | claude 2.1.296, charter prompt | ef7575e5-d57f-44c1-a5ad-67644de409fc | rasa-ops | /Volumes/AIPEMedia1/code/zeroemployeeorg/rasa-ops | idle | created 10-12 13:04Z |
| matormini | zeo2 | zbs | claude 2.1.302, `--resume` | d7fc6540-05c6-43ec-94c5-520b66af4133 | unset (ZEO_TMUX_SEAT=inactive) | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs | working | created 10-16 22:52Z; 2 forks running (12m, 1h20m); SAME session id as default/zbs |
| matormini | zeo2 | zbs-recwatch | utility: `zsh -c` + `node /Volumes/ZeoWork/tmp/claude-zbs/rec-watch-v3.mjs \| tee` | none | zbs (exported in the command) | /Volumes/ZeoWork/zbs/css-chat-1013 (stale cwd) | working | created 10-22 00:28Z; logs "alive live=true ecamm=searching profrod/2026-10-20-agent-memory-continued" every 30 min; tee to rec-watch.log fails with Input/output error (last good write 05:59Z) |
| matormini | zeo2 | zbs-studio | utility: `node dist-server/live.mjs \| tee` (studio server, env from data/studio.env) | none | n/a | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs | working | created 10-19 16:25Z; tee to /Volumes/ZeoWork/zbs/studio-4397-1019.log fails with Input/output error (log last written 10-19 17:25 local) |
| matormini | zeo2 | zeo-ledger | claude 2.1.296, `--resume` | d787af4e-c06a-4bc6-ac62-8ce79b161a47 | unset (ZEO_TMUX_SEAT=master, ACCOUNT=matorclawson) | /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger (branch records/zeo-ledger) | idle | created 10-11 04:24Z; feedback survey line showing, not a blocking dialog |
| matormini | zeo2 | zeo-rt | codex `resume` | 01a0ffc3-1300-7a00-b419-3ce1c331b012 | unset | -C /Volumes/AIPEMedia1/code/zeo-recovery-20261003 (proc cwd ~) | idle | created 10-16 23:36Z; last turn 13:18 local |
| matormini | zeo2 | zeo-rt-ledger | codex | 01a146fc-9855-7d40-9f62-172697159a5a | zeo-rt-ledger | -C /Volumes/ZeoWork/zeo-rt-ledger/zero-employee (stale cwd) | idle | created 10-16 23:11Z |
| matormini | zeo2 | zeo-rt-pr | codex | 01a14a9c-58b9-7083-b791-edf1ea90c644 | zeo-rt-pr | -C /Volumes/ZeoWork/zeo-rt-pr/zero-employee (stale cwd) | idle | created 10-17 16:05Z |
| matormini | zeo2 | zeo-rt-review | codex | 01a149c0-0960-7570-a822-a7129f1c8b9c | zeo-rt-review | /Volumes/ZeoWork/zeo-rt-review/zero-employee | idle | created 10-17 12:04Z |
| matormini | zeo2 | zeo-rt-sched | codex | 01a14a9c-58b8-7bc0-8b07-6ceb8eb9a3bc | zeo-rt-sched | -C /Volumes/ZeoWork/zeo-rt-sched/zero-employee (stale cwd) | idle | created 10-17 16:05Z |
| matormini | zeo2 | zeo-rt-seats | codex | 01a146f4-2b50-7bb0-935c-33606fbf6b3f | **unset** | -C /Volumes/ZeoWork/zeo-rt-seats/zero-employee (stale cwd) | idle | created 10-16 23:02Z; the only charter-prompted Codex seat without ZMAIL_INSTANCE |
| matormini | zeo2 | zeoagenda-maintainer | codex | 01a15f5b-bb73-74d2-9dba-582bb7d5cabe | zeoagenda-maintainer | -C /Volumes/ZeoWork/zeoagenda-maintainer/zeoagenda (stale cwd) | idle | created 10-21 16:46Z; attached; just sent zmsg to zeo-ledger ("stored") |
| matormini | zeo2 | zeoapp | codex `resume` (no id in argv) | 01a101c3-4a96-7933-b7b7-7914d9da286d | zeoapp | /Volumes/AIPEMedia1/code/zeoapp-recovery-20261003 | idle | created 10-20 03:10Z |
| matormini | zeo2 | zeoarchitect | claude 2.1.296, charter prompt | 766f4d22-bf17-4513-b068-514a9bf46d00 | zeoarchitect | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoarchitect (matorclawson/zeoarchitect, branch zeoarchitect/mutate-panic-20261019) | idle | created 10-11 13:07Z; 3 shells; sessions record not updated since 10-13 |
| matormini | zeo2 | zeoconnect | claude 2.1.296, `--resume` | b4825478-8383-44f5-8be8-25005fdac7fa | zeoconnect (ZEO_TMUX_SEAT=master) | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect | idle | created 10-11 04:32Z |
| matormini | zeo2 | zeoconnect-integrations | codex | 01a146fc-9846-7b03-b663-2be684c7fc8a | zeoconnect-integrations | -C /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect (stale cwd) | idle | created 10-16 23:11Z |
| matormini | zeo2 | zeoconnect-ops | claude 2.1.296, charter prompt | 24762ded-3983-4e3d-ac57-635859e64b48 | zeoconnect-ops | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-ops | idle | created 10-12 13:10Z |
| matormini | zeo2 | zeoconnect-tools | codex | 01a149cf-2e14-77a0-bc43-703f04438f9b | zeoconnect-tools | /Volumes/ZeoWork/zeoconnect-tools/zeoconnect | idle | created 10-17 12:21Z |
| matormini | zeo2 | zeoconnect-ui | codex | 01a146fc-982b-7331-8115-977a42b9a197 | zeoconnect-ui | -C /Volumes/ZeoWork/zeoconnect-ui/zeoconnect (stale cwd) | idle | created 10-16 23:11Z |
| matormini | zeo2 | zeocontrolling | claude 2.1.303, no args | 17f08d7c-267a-4c9c-adca-d151478611b1 | unset | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocontrolling (branch adapters-02) | idle | created 10-19 23:51Z; waiting for a 15:55Z reminder |
| matormini | zeo2 | zeocouncil | claude 2.1.296, charter prompt | a37e1942-abd6-40e1-bd68-b61a155e62de | zeocouncil | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocouncil | idle | created 10-11 21:57Z |
| matormini | zeo2 | zeocreator | claude 2.1.296, `--resume` | 84bd8e22-bfe4-4e9e-85e4-bbcc3959c34c | unset (ZEO_TMUX_SEAT=master) | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator | idle | created 10-11 04:34Z; feedback survey line showing; PR #40 |
| matormini | zeo2 | zeofetch | codex | 01a14c69-b33a-7661-a976-ad7327e39167 | zeofetch | -C /Volumes/ZeoWork/zeofetch/zeofetch (stale cwd) | idle | created 10-18 00:29Z |
| matormini | zeo2 | zeointegrations | codex | 01a149cf-0362-71e0-a3b6-0bb805c9c077 | zeointegrations | /Volumes/ZeoWork/zeointegrations/zeointegrations | idle | created 10-17 12:20Z |
| matormini | zeo2 | zeomessenger | claude 2.1.296, `--resume` | 930f4693-9f2a-47a8-bc1b-0b1951bffe3a | unset (ZEO_TMUX_SEAT=master) | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger | working | created 10-11 04:03Z; "Cultivating... 19m", 6 shells, "briefing" agent |
| matormini | zeo2 | zeonewsroom | claude 2.1.296, `--resume` | 14ee484a-d837-4d95-ac1b-6afd826d053e | unset (ZEO_TMUX_SEAT=master) | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom (origin matorclawson/dt-newsroom, main) | idle | created 10-11 04:30Z; agent tab "newsletter-list-recovery" |
| matormini | zeo2 | zeoreviewer | codex | 01a14ce3-82cc-7c20-9cae-0d7c9f6514af | zeoreviewer | -C /Volumes/ZeoWork/zeoreviewer/reviews-workspace (stale cwd) | idle | created 10-18 02:42Z |
| matormini | zeo2 | zeroemployee | codex `resume` | 01a13145-4441-7592-b460-9c749fac6750 | unset | -C /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site (proc cwd ~) | idle | created 10-16 22:52Z |
| ENG-UK-0006 | zeo2 | pomar | codex `resume` | 01a101bc-0986-79e1-b3bd-b3bbc2a05da2 | pomar | /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation | idle | session created 10-23 12:01Z (a fresh 21-min-old session); last turn 13:08 local, decisions in commit 3e81bfc5b |
| ENG-UK-0006 | zeo2 | pomar-cc | claude 2.1.280, `--resume` | 2185ac6b-7050-45f6-bd53-77f42fb7d72d | pomar-cc | /Users/rodbot/zeo/code/pomar | idle, unsent input | created 10-22 23:31Z; attached; the prompt box holds the unsubmitted text "check zmsg inbox for a reply" |

## Specific questions

### Session `93` (matormini zeo2)
- An empty interactive `-zsh` (pane pid 68432, tty ttys050, cwd /Users/rodbot), no agent, no ZMAIL_INSTANCE, not attached. Its login profile printed "ERROR: Steward or unassigned pane: GitHub inactive / Seat inactive".
- Created 2026-10-23 12:06:20Z. `~/.zsh_history` on rodbot records `: 1792757180:0;tmux -L zeo2` at exactly that second, followed by `tmux ls zeo2`, `tmux ls`, `tmux -L zeo2 ls`. A bare `tmux -L zeo2` creates a new session, and tmux auto-names an unnamed session by its index, hence "93". It is an accidental by-product of someone typing that command at a rodbot shell (preceded at 11:57Z by `whoami; exit`), not a seat. Safe to remove when the Architect decides; I did not touch it.

### The two `zbs` sessions
- **Same agent session id:** both run `claude --resume d7fc6540-05c6-43ec-94c5-520b66af4133`, both with cwd /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs, both appending to the same 907 MB transcript (entries from 2.1.302 and 2.1.304 interleave in the last day).
- **default/zbs:** pid 48341, Claude 2.1.304, started 10-20 10:58Z, ZMAIL_INSTANCE=zbs, `--permission-mode auto`, attached (a 6-day-old `tmux attach` client). Status idle since 10-23 00:38 local ("done 12:38 AM").
- **zeo2/zbs:** pid 71702, Claude 2.1.302, started 10-16 22:52Z, no ZMAIL_INSTANCE (zmsg therefore derives "zbs" from the tmux name), ZEO_TMUX_SEAT=inactive. It is the busier one now: two forks running (12 min "Checking s05 cell outputs", 1h20m "Rebuilding b05 against s04 cells"), and it wrote the newest transcript lines (23:42Z).
- **Verdict:** duplicates, not distinct responsibilities. One conversation is bound to two live processes that both resolve to mailbox `zbs`, so mail and the transcript are shared between two writers. Both are live; zeo2/zbs is the one currently doing work, default/zbs is the one carrying the explicit mailbox env and the attached client.

### `architect` vs `zeoarchitect`
- **architect** (default socket): `claude --resume 32a006b9-...` (the runtime Architect, this inventory's caller), cwd /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect (matorclawson/org-zeroemployeeorg, branch architect/operator-setup-guide-20261010). ZMAIL_INSTANCE unset; ZEO_TMUX_SEAT=inactive, ZEO_TMUX_ACCOUNT=none. Mail identity therefore derives from the tmux name `architect`.
- **zeoarchitect** (zeo2): Claude 2.1.296 started 10-11 13:07Z with the prompt "You are the zeoarchitect development seat, not the Architect...", session 766f4d22-bf17-4513-b068-514a9bf46d00, cwd /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoarchitect (matorclawson/zeoarchitect, branch zeoarchitect/mutate-panic-20261019), ZMAIL_INSTANCE=zeoarchitect. Idle.

### Utility sessions
- **keychain-unlock / keychain-unlock2:** bare zsh shells created by `tmux -L zeo2 new-session -s ...` on 10-21 00:37Z and 10-21 23:55Z; the second last ran `security unlock-keychain` on the login keychain. No password is visible in the scrollback. Both now sit idle at a prompt.
- **zbs-recwatch:** `ZMAIL_INSTANCE=zbs` + node rec-watch-v3.mjs, a recording watcher heartbeat every 30 minutes; it still runs, but its tee log on ZeoWork hits I/O errors.
- **zbs-studio:** the studio live server (`node dist-server/live.mjs`) from the zbs repo; it runs, but its tee log on ZeoWork hits I/O errors.
- **`attach` socket:** no server. History shows `tmux -L attach` typed at 1792544850 (10-21 01:07Z), a typo for `tmux attach` that created the socket; the server has since exited. Stale socket file only.
- **`zmsgprobe` socket:** no server, no history entry, no reference found in the zeomessenger repo or ~/.local/share/zeo; socket file dated 10-12 08:16 local. Stale probe socket of UNKNOWN origin.
- **ENG-UK default socket:** no server; stale socket file dated 10-23 00:14.

### `ducktyper` and `zeonewsroom`
- **ducktyper** (zeo2): Codex `resume 01a101c7-a342-7001-9465-c67760e0c933 -C /Volumes/AIPEMedia1/code/ducktyper-recovery-20261003`. That directory is not a git repo. It is a recovery workspace holding many clones (org-ducktyper-ai records, dt-animationstudio platform-doctor-integration, org-zeroemployeeorg maps) and a CURRENT-DUCKTYPER-SEAT.txt pointer whose owned continuation is on ENG-UK, account zeobuild, rodriveracom/ducktyper PR299. ZMAIL_INSTANCE unset, so the mail identity is the tmux name `ducktyper`. Idle, with one background terminal.
- **ducktyper-ops** (zeo2): Claude, cwd /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-ops, an empty directory and not a repo; ZMAIL_INSTANCE=ducktyper-ops.
- **zeonewsroom** (zeo2): Claude `--resume 14ee484a-...`, cwd /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom, origin git@github.com:matorclawson/dt-newsroom.git, branch main. ZMAIL_INSTANCE unset (identity `zeonewsroom` from the tmux name). Idle.

## Findings

- **F1, stale working directories on ZeoWork.** 16 Codex seats hold a cwd that `lsof` cannot resolve: dt-animated-comics-maintainer, dt-comic-slides-maintainer, dt-hud-maintainer, dt-library, dt-proofreader, pomar-guest, profrod-site-designer, zeo-rt-ledger, zeo-rt-pr, zeo-rt-sched, zeo-rt-seats, zeoagenda-maintainer, zeoconnect-integrations, zeoconnect-ui, zeofetch and zeoreviewer. The zbs-recwatch utility also holds one. Three others on ZeoWork resolve fine (zeo-rt-review, zeoconnect-tools, zeointegrations). Both zbs utility tee logs on ZeoWork return Input/output error. Several stale-cwd seats still report recent turns, so Codex appears to work through its -C path. The cause is consistent with a ZeoWork drop and remount, per the [[aipemedia1-full-disk-watch]] note that the SanDisk drops off USB. Not verified further.
- **F2, duplicate zbs binding** (above).
- **F3, all panes show "Update installed / Restart to update" or "Update available"** on most Claude seats. ENG-UK pomar-cc runs 2.1.280, the oldest version found.

## Mismatch list (tmux name / ZMAIL_INSTANCE / waker map / mailbox / v3 table)

1. **profrod-site-designer** (tmux) vs **profrod-site-design** (ZMAIL_INSTANCE, mailbox, waker map). If the waker or any tool locates the pane by tmux name, it misses this seat.
2. **zeoagenda-maintainer:** a live Codex seat with a mailbox id that is **absent from the Codex waker map** (codex-seats.json, 26 entries, last modified 10-22 00:58 local).
3. **zeo-rt-seats:** a Codex seat with **no ZMAIL_INSTANCE**. It relies on the tmux name, which matches its mailbox id and waker entry. It is the only charter-launched Codex seat missing the variable.
4. **ZMAIL_INSTANCE unset, identity from tmux name** (works only while tmux names stay the mail ids): architect, profrod, zeocore, ducktyper, rasa, rasa-bench, zbs (zeo2), zeo-ledger, zeo-rt, zeo-rt-seats, zeocontrolling, zeocreator, zeomessenger, zeonewsroom, zeroemployee. The v3 rename step 3, which bundles the tmux rename, would break all of these unless zmsg aliasing lands first, as v3's own 02:27:51Z correction warns.
5. **Two processes resolve to mailbox `zbs`:** default/zbs (env) and zeo2/zbs (tmux name). zbs-recwatch also exports ZMAIL_INSTANCE=zbs.
6. **Socket split vs waker map:** the waker map entry `profrod` points to a seat living on the **default** socket, while every other mapped Codex seat is on zeo2. Whether the waker addresses a socket is UNKNOWN (not read); verify that `profrod` is wakeable.
7. **v3 table vs tmux:** every tmux session still carries the old mail id rather than its v3 NAME. This is by design per v3's 02:27:51Z revert, and stays so until zeomessenger aliases ship. **Not in the v3 table at all:** dt-animated-comics-maintainer, dt-comic-slides-maintainer, dt-hud-maintainer, profrod-site-design(er), zeoagenda-maintainer, zeocontrolling (all created or added after 10-19 02:24Z), plus the non-seat sessions 93, keychain-unlock, keychain-unlock2, zbs-recwatch and zbs-studio.
8. **Mailbox instances with no live tmux session on either host:** only `operator` (the human). `pomar` and `pomar-cc` live on ENG-UK. The mailbox's `last_heartbeat` fields are mostly 10-09 to 10-21 and do not reflect liveness.
9. **Waker map `zeo-rt-seats`, `zeoconnect-*`, `dt-*` and others record cwd paths on ZeoWork** that the processes hold as stale (F1). If the waker matches a pane by the live process cwd rather than argv, it may fail to find these seats. UNKNOWN, not tested.
10. **Repo naming drift seen in cwds:** zeonewsroom works in `dt-newsroom` (v3: dt-newsroom-maintainer). zbs works in the misspelled directory `zeobroacastingstudio-zbs`, whose origin is `matorclawson/zeobroadcastingstudio`, while v3 names the repo `rodriveracom/dt-broadcastingstudio`.

Finished: `date -u` = Fri Oct 23 12:25:19 UTC 2026
