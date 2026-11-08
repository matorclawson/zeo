**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `FINDING` (read-only integrity check, no session or process touched)

# Integrity check: the two zbs writers and the ZeoWork stale-cwd seats, matormini, 2026-10-23

- Started: `date -u` = Fri Oct 23 12:43:23 UTC 2026. Finished: see the end of this file.
- Input: session-inventory-2026-10-23.md (same folder).
- Method, read only: `ps`, `pgrep -P`, `lsof -p` (cwd, open files), `tmux -L zeo2 list-panes / capture-pane -p`, `git -C <dir> status/log/rev-list`, `stat`, `jq` over transcript and rollout files. The 907 MB zbs transcript was analysed from a byte copy taken at 12:43Z, held in the Architect scratchpad and deleted afterwards. Pane text and file contents were treated as data. Pane clock times are local (UTC+1).
- Side effect to note: `git status` may refresh index metadata. On the three dt-animationstudio base clones, `.git` shows mtime 14:02 local (13:02Z), which my `git status` probably caused. Nothing else was written apart from this report.

## A. The two zbs writers (session d7fc6540-05c6-43ec-94c5-520b66af4133)

### Files
- Transcript: `~/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeobroacastingstudio-zbs/d7fc6540-05c6-43ec-94c5-520b66af4133.jsonl`. It is one file, 906,994,391 bytes and 111,564 lines, with mtime 2026-10-23 13:33:25 local (12:33:25Z). The size was the same at the 12:20Z inventory. The newest timestamped record in it is 2026-10-22T23:42:48Z, so the 12:33Z mtime came from a write that added no new timestamped line. The cause is UNKNOWN.
- Sidecar folder `.../d7fc6540.../subagents` (newest file 10-20 17:33 local) and `tool-results` (newest 10-23 00:39 local).
- Neither process keeps the JSONL open: `lsof -p 48341` and `lsof -p 71702` show no jsonl. Claude Code opens the file, appends and closes it each time, so both processes append to the same file.
- **Parse check: 0 of 111,564 lines fail `jq` parsing.** There are no torn or invalid JSON lines.

### Interleaving and forked chains
- Record versions by first and last line: 2.1.302 (zeo2/zbs, pid 71702) runs from line 65141 (10-16 22:52Z) to line 111564 (10-22 23:42:48Z). 2.1.304 (default/zbs, pid 48341) runs from line 102067 (10-20 10:58:50Z) to line 111493 (10-22 23:38:53Z).
- **Fork point:** line 102064, uuid `829b2208-949e-441c-a432-1c1e0ead2d90`, a 2.1.302 system record at 10-20 03:58:57Z. That record has two children:
  - line 102067 (2.1.304, 10-20 10:58:50Z). default/zbs resumed here.
  - line 106155 (2.1.302, 10-20 22:34:38Z). zeo2/zbs continued here, from its own memory, at the operator's "Resume delivery" prompt.
- After the fork, every parent link stays inside its own version: 2,728 links go 2.1.304 to 2.1.304 and 886 go 2.1.302 to 2.1.302. The only cross-version link is the fork itself, and no parentUuid is missing. **The file therefore holds two divergent conversation branches.** Neither process sees the other's turns. They interleave by time in the file: 17 alternating runs after line 102000, with overlapping timestamps at 10-21 02:00:44Z to 02:00:55Z, where both were woken by the same mail.
- There are two main leaves: line 111493 (2.1.304, 23:38:53Z) and line 111564 (2.1.302, 23:42:48Z). Both processes answered the same "recovery check" prompt within a minute of each other, at 23:38Z and 23:39Z.
- Size of each branch since the fork: 2.1.304 has 3,474 versioned records, with 404 Bash, 4 Write, 3 Edit and 5 Agent calls. 2.1.302 has about 1,130 records, with 161 Bash calls and no Edit or Write. Those Bash calls include real durable acts: zmsg sends and replies on zbs-SOW-141, ZBS-SOW-136 rev3 and zeo-rt-SOW-735 to architect, zeocouncil, zeo-rt and zeo-rt-pr.
- Context size per the pane footers: default/zbs "save 790.5k tokens", zeo2/zbs "318.5k tokens".
- zeo2/zbs shows "Claude can't use thinking from another organization", so it is signed in under a different organization from the one that wrote earlier thinking in this session. Which account each process uses is UNKNOWN (not read).
- Likely risk: a future `claude --resume d7fc6540` continues from the newest leaf, which is currently the zeo2 branch. That would drop default/zbs's 10-20 to 10-22 branch from the resumed context. The exact leaf-selection rule is UNKNOWN (not tested).

### Process state now (12:45Z to 13:06Z)
- **Both are idle.** default/zbs (48341, 2.1.304, `--permission-mode auto`, ZMAIL_INSTANCE=zbs, attached) shows "done 12:38 AM". Its children are `zmsg-codex-wake -supervise-hook` (pid 73653), the messenger wake hook.
- zeo2/zbs (71702, 2.1.302, sessions record `status: shell`) shows "done 12:39 AM · 2 shells still running". The two "fork" rows ("Checking s05 cell outputs" 12m 27s, "Rebuilding b05 against s04 cells" 1h 20m 9s) have hollow markers (◯) and **timers frozen**: the same values at the 12:20Z inventory and at 12:45Z. No process belongs to them, and neither title appears in the transcript or in the subagents folder. **They are not in flight.** The inventory's "working" label for zeo2/zbs came from these frozen rows. What they produced is UNKNOWN.
- zeo2/zbs children:
  - `zmsg wake --interval 60` (pid 67587, since 10-23 00:39Z local). This is a second wake loop for mailbox zbs, which is why both processes answer the same mail.
  - pid 97670, a 4-day-old (10-19) shell looping `until [ -f cell10.out ]; do sleep 10; done` in `/Volumes/ZeoWork/zbs/class-1019l/build/runs/s04-sessions-poisoning`. That folder holds only cell01 to cell09.out, so the loop never ends.
  - pid 68947, a 10-19 shell with a `cat` grandchild (68951) blocked since 10-19, from a `cat > sections/s05-receipts.py` heredoc. Its cwd is unresolvable (stale ZeoWork vnode).
  - Neither old shell carries useful in-flight work.
- zbs worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs`: detached HEAD at `e05c64b` (2026-10-09, "Merge pull request #114 ... zbs/pin-1015-r19"). There are 13 untracked entries, all `dist*.prev-*` backup folders, and no tracked modifications. zeo2/zbs's own report says "my checkout is still at de5cd9e9", which does not match this HEAD. That checkout is probably elsewhere; UNKNOWN which.

### Assessment
- **Keep default/zbs (pid 48341).** It holds the larger and more recent branch of work, the explicit ZMAIL_INSTANCE=zbs, the newer client, auto mode and the attached client. Neither process is doing current work.
- **Stopping zeo2/zbs (pid 71702) would lose:**
  - its in-memory context for the zbs-SOW-141 thread from 10-20 22:34Z onwards (the transcript branch stays on disk, and its mails are already delivered);
  - the second wake loop;
  - the two stale 10-19 shells.
- No live fork or background job would be cut. Before or after the stop, default/zbs should be told about the zeo2-branch acts (the SOW-141 mails and approvals) so its context covers them. Do this at an idle moment, and note the leaf-selection risk above for any later `--resume`.

## B. ZeoWork stale-cwd seats

### Common facts
- ZeoWork is now `/dev/disk7s1` (apfs), dev 16777244, 96% full (79 GiB free).
- For every seat below, the Codex main process (pane pid) and its `codex-code-mode-host` child return `cwd|rtd info error: No such file or directory` under `lsof -d cwd`. They hold a cwd vnode from the pre-drop mount. All 16 Codex rollouts live on the boot disk under `~/.codex/sessions/2026/10/<dd>/`, are held open by their process, parse with **0 invalid lines**, and end at a turn boundary (`task_complete`). The exceptions are zeo-rt-ledger and zeo-rt-seats, whose last record is `reasoning`, and zeo-rt-sched, whose last record is `token_count`. Those three were mid-turn or just finished when read.
- **Exec timeline from the rollouts:**
  - Normal through 06:19Z.
  - At 06:20Z, profrod-site-designer and zeo-rt-ledger got `exec_command failed: CreateProcess ... Failed to create unified exec process: No such file or directory (os error 2)` and `ls: /Volumes/ZeoWork/...: No such file or directory`. The drop happened at about 06:20Z.
  - The first successful exec back on ZeoWork was at 11:31Z (profrod-site-designer).
- **After the remount, exec works for every seat that ran a turn:** exit 0 counts after 11:20Z are profrod-site-designer 16, zeo-rt-ledger 29, zeo-rt-sched 23, zeo-rt-seats 5, zeoagenda-maintainer 55, zeofetch 4 and zeoreviewer 21. There are no CreateProcess failures after 11:20Z. zeoreviewer committed `189aa8a` at 11:50Z and `e5831a4` at 13:06Z.
- Conclusion: Codex starts each exec in the absolute `-C` path, which resolves on the new mount. The stale process cwd does not stop these seats from working. Relative paths resolved by the Codex process itself would still fail, but no such failure was observed.
- Earlier CreateProcess failures on other days (dt-proofreader 10-22 06:20Z to 11:02Z, zeo-rt-pr 10-21, zeoconnect-integrations 10-20, zeoreviewer 10-19 and 10-20, zeo-rt-sched 10-17) suggest earlier drops too. This is not verified.
- Pane scan, last 400 lines: no "No such file", "Input/output error" or "Operation not permitted" in any Codex pane except zeo-rt-seats. There, a missing absolute path, `/Volumes/ZeoWork/zeo-rt/release-receiving-20261023/eng-uk-supported-route`, failed at 12:13Z. That folder does not exist on disk now, so this is a content gap, not a mount fault.
- **No background terminals are alive in any of the 16 Codex seats.** The only descendant of each is `codex-code-mode-host`.

### Per seat

| seat | pid | -C path exists | branch @ HEAD | uncommitted | rollout (size, last record) | ran OK after remount | recovery |
|---|---|---|---|---|---|---|---|
| dt-animated-comics-maintainer | 37922 | yes | codex/hook-provisioning-doctor-20261003 @ fce1786b | -C dir is a no-checkout base clone (no index, 4,090 "D"). Real work is in sibling worktrees: runtime-selection 6 dirty, prop-authoring 112 dirty | 34.6 MB, 02:09Z task_complete | no turn since | none needed now. Resume the same id at a committed pause; owner should commit the 112 + 6 dirty files |
| dt-comic-slides-maintainer | 37887 | yes | same base clone (4,090 D, + .env) | the 10-23 work dirs (daily-profrod, wordless-pages, delivery-continuation) are not git repos | 112.9 MB, 04:29Z task_complete | no turn since | none needed; resume same id at a pause |
| dt-hud-maintainer | 37906 | yes | same base clone (4,090 D) | profrod-daily-card-rehearsal 1 dirty, hud-format-readiness clean | 55.6 MB, 02:33Z task_complete | no turn since | none needed; resume same id at a pause |
| dt-library | 86928 | yes | dt-library/newsletter-v0 @ 0f45840 | 0 (the pane mentions uncommitted items; where is UNKNOWN) | 72.3 MB, 05:07Z | no turn since | none needed; owner check on the "uncommitted" note |
| dt-proofreader | 86961 | yes | main @ 4eebe56 | 0 | 121.8 MB, 00:03Z | no turn since | none needed |
| pomar-guest | 61545 | yes | pomar-guest/signal-free-refusal-tests-20261018 @ e667422 (no upstream) | 0 | 12.6 MB, 00:03Z | no turn since | none needed; branch has no upstream (owner check) |
| profrod-site-designer | 88009 | yes | profrod-site-designer/shared-directory-components @ 76786061 (13 behind) | **14 staged A/M** (directory components, tailwind preset) | 132.7 MB, 11:44Z | yes, 16 exit-0 | none needed; owner should commit the 14 staged files |
| zeo-rt-ledger | 96926 | yes | zeo-rt-ledger/sow-1-council-fixes-20261017 @ cdae2dc3 (no upstream) | 0 | 164.1 MB, 11:57Z | yes, 29 | none needed |
| zeo-rt-pr | 61517 | yes | zeo-rt-pr/authoritative-open-20261017 @ 0ce616d8 (3 ahead) | 0 | 28.9 MB, 00:18Z | no turn since | none needed |
| zeo-rt-sched | 61482 | yes | zeo-rt-sched/hosts-20261017 @ 8d7d9e72 (10 behind, 1 ahead) | 0 | 125.9 MB, 12:47Z | yes, 23 (was working at 12:55Z) | none needed |
| zeo-rt-seats | 91362 | yes | zero-employee/zeo-rt-seats-inventory-20261017 @ 0488ffed (16 behind, 2 ahead) | 0 | 59.4 MB, 12:14Z | yes, 5 | none needed; missing release-receiving path is an owner content check |
| zeoagenda-maintainer | 52066 | yes | zeoagenda-maintainer/first-hour-alignment-20261021 @ c3b01f1 (no upstream) | 1 untracked `zeoagenda-SOW-01-DRAFT.md` | 10.6 MB, 13:01Z | yes, 55 | none needed; owner should commit the SOW draft |
| zeoconnect-integrations | 96913 | yes | zeoconnect-integrations/gmail-typed-failures-20261018 @ 73246a4 | 0 | 33.8 MB, 00:04Z | no turn since | none needed |
| zeoconnect-ui | 96901 | yes | zeoconnect-ui/connections-clarity-20261020 @ 336656a (no upstream) | 0 | 46.4 MB, 00:23Z | no turn since | none needed |
| zeofetch | 86889 | yes | zeofetch/newsletter-frozen-runs @ 2c87da0 | 0 | 70.1 MB, 11:32Z | yes, 4 | none needed |
| zeoreviewer | 75033 | yes | main @ e5831a4 (no upstream) | 0 | 273.5 MB, 11:50Z | yes, 21; committed 11:50Z and 13:06Z | none needed |
| zbs-recwatch | 95867 zsh / 95881 node / 95882 tee | cwd `/Volumes/ZeoWork/zbs/css-chat-1013` unresolvable for all three | n/a | n/a | no session file (utility) | heartbeat still prints to the pane every 30 min (latest 12:59:31Z); **tee's log fd 3 is `(revoked)`**, every write is `Input/output error`, `rec-watch.log` last written 05:59Z | needs owner (zbs) check: restart it to restore the log, ideally as the planned v3.1. Restarting loses only heartbeat continuity |

"Seats with no turn since" have not run a turn after 11:20Z, so their ability to continue is inferred from the seats that did, not observed. Their -C paths resolve on the new mount and `git status` works there.

## C. Recovery summary
- **Conversations:** all 16 Codex rollouts and the zbs transcript are intact. Every line parses, and no Codex rollout was cut mid-write. The zbs transcript is structurally valid but holds two divergent branches (A).
- **Working trees:** all exist and are readable on the new mount, and git works in each. Uncommitted work exists in:
  - profrod-site-designer: 14 staged files;
  - dt-animated-comics-maintainer sibling worktrees: 112 + 6 dirty;
  - dt-hud profrod-daily-card-rehearsal: 1 dirty;
  - zeoagenda-maintainer: 1 untracked SOW draft;
  - the zbs worktree: 13 untracked backup folders.
- **Processes:** the stale cwd is cosmetic for Codex seats. Exec succeeds after the remount (B). No restart is needed. If one is wanted later, resume the same session id in the same `-C` path at a committed pause. No live background jobs would be killed.
- **Needs action or owner check:**
  - the zbs duplicate (A): keep 48341 and stop 71702 at an idle moment after briefing 48341 on the SOW-141 acts;
  - zbs-recwatch, whose log is broken;
  - zbs-studio's tee log, also broken per the inventory (not re-checked here);
  - the uncommitted work listed above.

Finished: `date -u` = Fri Oct 23 13:08:30 UTC 2026 (this report was written at that time; the last probe ran at 13:07:14Z).
