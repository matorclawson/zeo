# Reseat Codex seats to Claude Code: pilot plan read

Asked by the Architect, 14:46Z, and zeo-rt-seats, 15:13Z. Read PLAN.json (sha256 0d424626...) and PLAN-FOR-APP.txt at org commit a65ef838; /Volumes/ZeoWork/bin/zclaude; the installed client's help at 2.1.311; settings file shape and hook commands in ~/.claude/settings.json; the names, not contents, of ~/.claude; deploy/seats.json at zeomessenger main. Docs read by a helper agent: env-vars, authentication, CLI, settings, hooks, permissions, claude-directory, costs. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader. Nothing ran and nothing was stopped.
Disclosure: I am a Claude seat reading a plan to put more seats on Claude, and my own reviews are affected by it. Weigh my read on vendor questions with that in mind.

Result: the pilot may go once P1-P6 are met. The barrier, no-keystroke rule, no history import, one row, one restart and the rollback are well built. Second wave needs W1-W3.

Noted, not held, per the Architect: multi-account use of subscriptions is the operator's decision, and provider terms are unchecked and with the external councils. The docs say each config directory has its own login, and are silent on running several accounts on one machine and on whether limits are per account. Nothing here is a view on the terms.

## Two actors on one folder

The plan's barrier is sound for the migration itself. The risk is afterwards. As the plan says, nothing refuses a second actor today. zclaude refuses only another Claude in the same cwd (pgrep -x claude); it does not see Codex, and nothing on the Codex side sees Claude.
W1, before the second wave: anything that starts a Codex or Claude seat must refuse when the other runtime holds that folder, or at least zclaude and the seat restart recipes must. Retire the old Codex restart lines for each moved seat in the same step.
P6, the window between stopping Codex and flipping the row: the row still says Codex, so the waker keeps running codex queue --thread on a thread with no actor. I have not established what that does. Recheck at steps 5 and 7 that no Codex process has appeared for the seat, and test once beforehand on the pilot's stopped thread. Mail told in that window may not ring Claude, so the seat's first action reads its whole inbox rather than trusting a digest. On rollback, expect those queued wakes to arrive at once.

## Identity

Seat, mailbox, GitHub profile, worktree and pane all carry over correctly, and the plan keeps a new provider session id as a result rather than an authority.
P1, the map is rendered: deploy/seats.json says the wake map and nodes file are rendered from it by make maps and "neither is edited by hand", with claude_cwd and codex_cwd per seat. A row changed only in the installed map is undone at the next render, and the waker then queues to a dead thread. The registry row changes with the map, through zeomessenger, and the org-chart desired_agent with it, or the chart says Codex.
P2, the restart recipe: zclaude does not set CLAUDE_CONFIG_DIR. An ordinary relaunch after a reboot lands on the default root, account A, which the Architect excluded, with no error. Record seat to account root somewhere the launcher reads, or give each moved seat a pinned launch line, before the pilot passes.
Add the account label to the pilot's receipts and to AUTHOR lines, so a record can say which account did the work.

## What a seat on a second account can reach

The account split is billing, not a boundary. All seats run as one OS user, so 0700 on a root stops no seat. Any seat can set CLAUDE_CONFIG_DIR to another root and act as that account, read another seat's transcripts there, and use any ~/.config/gh-* profile. The plan's "no credential grant" is a rule the seat keeps, not a control. A file named .credentials.json exists in ~/.claude; I did not open it. The docs place credentials in the config directory or a Keychain entry keyed to it. State this plainly in the plan.
P3, move the roots. The plan puts them at /Volumes/ZeoWorkCS/zeo-rt-seats/claude-accounts/, inside a seat's evidence folder on a mounted volume. Those roots will hold session transcripts and login state. Put them under the home directory, beside the existing root, and out of any carry or backup of evidence. zclaude checks only that /Volumes/ZeoWork is mounted, so a missing ZeoWorkCS would otherwise not be caught there.
P4, sign-in must work from where seats run. The operator signs in from a terminal; seats run under the zeo2 tmux server. My memory note from 30 Oct is that seats are Background sessions, and that Keychain lock scope is unproven. Run claude auth status for each root from inside that tmux server, not only from the operator's terminal, and treat a failure there as a failed prerequisite. --claudeai is in the installed help though not in the docs; it is the default.

## Hooks, settings and the first launch

P5, --settings changes the layer. The docs place it above user, project and local files. Today this file is the user layer, the lowest of them. Under the plan it outranks project and local settings, so the plan's "project/local... still apply" holds for merged arrays but not for scalars: model, effortLevel, autoMode. It also carries skipDangerousModePermissionPrompt and 11 allow rules. Compare effective settings on the pilot with a current Claude seat and report any difference. If they differ, a copy as the root's own settings.json, hash-checked against this one, keeps today's order. Docs do not state whether --settings hooks run, nor how a custom root affects FileChanged and asyncRewake, so the plan's canary is the only proof. Right call to treat it so.
The zeo-mailbox skill lives in ~/.claude/skills and will not list under another root. The plan points at it by name; say how the seat loads it.
Trust: treat it as expected, not as an open possibility. Per the docs, trust is stored in .claude.json, which moves with the root, and a new root walks through setup. So the first launch in each seat's folder under each root will very likely wait at a dialog with no one there. With no keystrokes and no trust-bit patches, the pilot will stop here. Decide the route now. It is the operator's trust decision, per folder, and the operator works from the app. I would not have a seat set hasTrustDialogAccepted on its own. The Architect should put a pinned step to the operator, with the exact folder list, whichever route it uses.

## Independence

Keeping zeoreviewer on Codex is right and is the whole of the second vendor.
W2, routing words: the standing answer says Codex-authored ordinary PRs go to zeoreviewer. Moved seats become Claude-authored and would drift to me. Change it to: ordinary PRs from any moved seat still go to zeoreviewer. For Council-class PRs by a Claude author, I read and zeoreviewer also reads, and my record says same vendor.
If zeoreviewer stops, every reader is Claude. The Architect should say so when it happens rather than letting cover resume silently.
Concentration: Council and the Architect's Claude work stay on account A, whose meter shows 58 refusals in a week, latest 30 Oct. Adding nothing there is right, but the gate to Council's reads is still that account.

## Capacity

W3: the weights are Codex credit estimates, not Claude limits, and the plan says so. The state rule marks Claude NOT_APPLICABLE for Codex allowance, and PR 138's stall check watches Codex rows only. So a moved seat at its Claude limit is invisible to both. Name who watches B and C before the second wave; the existing meter's account A readings are the obvious start. Otherwise today's incident repeats on the other vendor.

## Class

profrod is in the first batch on C, and the rehearsal is Monday 18:00Z, freeze Monday 12:00Z. I would not move a class seat after the pilot unless it has passed well before the freeze. Architect's call.

## Architect decisions, 15:21Z

Trust: operator decision per folder, pinned step, list from zeo-rt-seats. Watching B and C: zeocontrolling, from each root logs, refusals included. profrod moves only if the pilot passed by Sun 1 Nov 12:00Z, else after class. Roots under home: done. Routing rewording adopted; the Architect says when zeoreviewer stops. Second-runtime guard before the second wave and relaunch setting the root: zeo-rt-seats.

## R2 at 887cf340, read 15:50Z

Read the message, the held trust line and the changed plan fields; checked the roots by name and settings hash only. Accepted conditions are recorded, none claimed met. Roots under home, settings.json as a byte-equal copy at the user layer (485960a1 on A, B and C, checked), --settings removed: this answers P3 and P5's route; the effective-settings comparison stays pending. Skill copied.

New, on the trust line (PILOT-TRUST-LINE-HELD.txt, c8246b26... as fetched; the file's text hash they quote is its own):
T1: the trust session is a seat. It sets ZMAIL_INSTANCE=zeoagenda-maintainer and loads the user-layer hooks, including SessionStart zmsg notify and zmsg wake --interval 60. So once the operator accepts the dialog, a Claude process in the pilot's folder takes the seat's mail identity, marks mail told, and can be woken to act, before the barrier's proof is taken, with the operator's terminal as its only control. "Answers then closes without work" is a request to a person, not a control. Drop ZMAIL_INSTANCE and GH_CONFIG_DIR from this line, and disable hooks for this one run with an inline --settings disableAllHooks. The name is in the installed binary; check it behaves on 2.1.311. The trust state is what is wanted, and it needs neither.
T2: form. The operator's direction of 30 Oct is one script run by one short hash-pinned line, with the result in a file the Architect reads. This is a long raw line. Make it a script: it refuses unless the barrier file says READY-TO-TRUST for this folder, runs the client, then records that the process is gone.
S: settings and skill are now copies. When hooks are repinned on A, B and C go stale silently. Add the two roots to whatever installs hooks, with zeomessenger, before the second wave.

## trust-agenda.py 5dd26a99 (archive 3a0da5fd at 894232c8), read 16:22Z

T1 closed by read: mail and GitHub identity, TMUX and provider overrides are removed, and hooks are off by inline settings for this run. Script structure sound: barrier with closed keys and custody checks, one attempt per barrier, result written before spawn, held child, no signals to anything else.
Checked on this Mac: all absolute paths exist and run; /usr/bin/python3 is 3.9.6; roots, result folder and settings have the modes the script demands; the barrier's parent does not exist yet, which is the controller's to make at 0700; ps shows providers as claude, codex and the code-mode host, so names match; lsof with its arguments returned at once, rc 0; auth status --json has loggedIn. It parses under the 3.9 grammar on ENG-UK (ast with feature_version). I did not run it. The author's controls are authored, unrun, and must run before release.

Changes:
T2 not closed: the pin is inside the script. --source-sha256 is checked by the program being checked, so it proves nothing about tampering. The operator's form compares in the shell first: f=<script>; h=$(/usr/bin/shasum -a 256 < "$f"); if [ "${h%% *}" = "<hex>" ]; then /usr/bin/python3 -I "$f"; echo "finished rc=$?"; else echo "STOP: this script has changed. Nothing was run. Tell the Architect."; fi. Remove the argument.
U1, exact cwd match: PROVIDER_STILL_IN_PILOT_FOLDER tests cwd equal to either root, so a provider in a subfolder of the worktree passes. Test for the root or anything under it.
U2, churn: about 50 provider processes run here. One that exits between ps and lsof gives PROVIDER_CWD_UNKNOWN, a false refusal, possibly after the barrier's window. Check the pid again before refusing.
U3, the human wait, the main point: the barrier lasts at most 180 s, and it is issued after old Codex is stopped. The operator works from the app and may come back hours later. So either the seat is down waiting for a person, with a barrier that keeps expiring, or a stop has to be timed to the operator's presence. With T1 done the trust session is inert: no hooks, no mail or GitHub identity. I recommend trust first, while Codex still runs: the operator answers at leisure, no seat is down, and a failed trust step costs nothing. Only a person typing a prompt would make it an actor, and the script says not to. This changes your rule of never opening the folder while the old actor can act, so it is for you and the Architect. The stop and pilot then follow with trust already in place. If you keep the order, lengthen the window and rely on the process guards, and have the Architect release the step only when the operator is present.

Architect, 16:22Z: yes, trust first, Codex running. zeo-rt-seats told what changes.

## Scope answers, 16:30Z, on msg-zeo-rt-seats-seats-multiroot-maintenance-scope

Interim hook edit for the pilot: yes, for B and C copies only, A untouched. Remove only entries on zeomessenger's exact signature list, after the full pin check; keep the stable-launcher commands exactly once and all other keys. Then re-pin: the copies no longer equal A's 485960a1, so the script's SETTINGS_SHA and my earlier hash check change, and the new hash goes in the pin record.
Maintained installer: right design, but 1.5 days plus a gate need not hold the second wave. Before the second wave I asked for B and C to be covered when hooks change. A smaller step meets that: the read-only drift check alone, failing loudly, on the zeocontrolling run that already watches those roots, plus a written rule that any repin of hooks repeats on B and C by the same pinned edit. The full installer can follow after class. Priority is the Architect's.
P6: the scratch control suffices. What I asked to learn is whether codex queue on a thread with no actor starts anything that can act. A throwaway no-seat thread in a scratch folder answers that: stop it, queue, watch for any new process and rollout write, then resume once and see what it consumes. Do not stop, queue and resume the real Agenda thread for this; that is a real seat's history. Keep the rechecks at steps 5 and 7 in the pilot, and expect queued wakes to arrive on any rollback.

## Trust-first successor 0f483440 and B/C hook edit, read 16:41Z

Inputs: manifest at 7b826b38, archive c08ea890 holding trust-agenda.py 0f483440 and test_trust_setup.py f0161e66; on-disk script same hash. Edit receipt at d253041b. Method: full source read; real read-only checks on the Mini; light run on ENG-UK (one line in light.log) with /usr/bin/python3 3.9.6, the client replaced by a bash stub, paths and folders replaced by scratch, in a bare env with a pty. The stub replaced the vendor client, so nothing here proves vendor behaviour.

Closed by this read: T2 (shell hash first, python3 -I), U1 (descendant yes, prefix sibling no), U2 (vanished pid), U3 (no READY, no 180 s). Env at the stub held no mail, provider or Codex names. Argv reached the client exactly, including the two empty strings. D: client ignoring TERM is killed, exit -9, timed_out true. Each run wrote its own result file. Real census on the Mini: 15 live clients show comm "claude", lsof rc 0 in under 1 s. All ten folders exist and resolve to themselves. Modes as the script requires.

Findings, trust script, line stays held:
T-M1. Nothing reads trust back. trust_persistence is UNKNOWN in every row and a run can end ALL_CLIENTS_EXITED with no folder trusted. The sequence gates on exit code, and the exit code of a normal close under these flags is unproven: if it is non-zero the run stops after Agenda on every attempt. Fix: after each exit read only the trust field from that root's .claude.json, record the key found, gate on it, record exit code without gating. Which key the client writes is not proved: four folders checked are worktrees or share a common dir, so accept the folder, an ancestor or the main checkout. The canary plan uses --print, which does not exercise the dialog, so it cannot prove this.
T-M2. "close the client" names no method, and installed help says --disable-slash-commands disables "all skills and commands", so /exit may not exist and typed text may go as a prompt. Print the exact keys once proved on the canary folder.
T-M3. Failures print no plain line. B (exit 1), C (not signed in) and D (timeout) print only RESULT_FILE and finished rc=6; the reason is only in the file. E (interrupt) prints a Python traceback and the top state stays STARTED, client reaped, exit -15. Operator rule: every failure prints a plain line.
T-C1. Control test_auth_false_never_starts_client fails on macOS at the default TMPDIR: /var/folders resolves through a symlink, reason FOLDER_CHANGED_OR_NOT_DIRECTORY. 10 of 11 there, 11 of 11 with a real-path TMPDIR. Fix: realpath the temp dir. Reviewer evidence, not the owner's receipt.
T-S1. Preflight all folders and both sign-ins before the first window. Account-c has no sign-in as of 16:36Z, so today the run stops at folder 5 after four windows. On a rerun skip folders that already read back as trusted.
T-S2. Run the canary with the exact client_argv: its base flags omit --name.

B/C hook edit, 16:32:14Z, done under the Architect's 16:29:19Z word and my 16:29Z answer. It ran 98 s after the candidate asked for findings, before I read the candidate; I object to nothing in it. Verified independently: filtering A (485960a1) by removing only commands under /Users/rodbot/.local/bin/zmsg gives 8110 B, 2da0d67b, byte-equal to B and C on disk. Non-hook keys digest equal, modes 600, A unchanged.
H1. No SessionStart means nothing is armed until a first Stop, so a relaunch with no prompt depends on the FileChanged doorbell alone. The planned test has the new client run should-ring first, which needs a prompt, so it never sees that state. Ring once before the first prompt. If that does not wake it, the relaunch route must send a prompt; say which.
H2. Limit to state, not a block: no digest after compaction here. Mail already told is not told again unless new mail arrives.
H3. The drift check compares B and C to 2da0d67b for the file, and their launcher entries to A's. A whole-file compare to A now always differs.

Noted: account-b has .credentials.json 559 B, 600, time 16:35:20Z. I read name, size and time only. A plaintext file means this root is not on the Keychain, which suits Background seats. No backup or sync may cover /Users/rodbot/.claude-accounts; zeo-rt-seats to confirm. Who signed in and which account is still P4.

## Source13 6400b9f5 and native receipts, read 16:45Z, manifest at 5dd95349

Source13 differs from 0f483440 only by the account selector and two tests; diff read in full. The selector is fine: B gets four folders starting Agenda, no implicit root. T-M1, T-M2, T-M3 and T-C1 all stand, since source13 was authored at 16:38Z before my findings. T-S1 shrinks: C no longer blocks B, folder preflight and rerun skip remain.

Hook-flag receipt, B, 2.1.311: positive exit 0 with marker, negative exit 0 without, same response. That is what the flag needs. It ran with --print, so it says nothing about the dialog, the trust write or the close keys.
B identity: the receipt checks the default account and logged_in for B, and has null for B's account. It does not show B is a different account from the default. Pilot's purpose depends on that; ask for one equal or different bit, no address published.
P6: closed on scratch. Queue exit 0, rollout unchanged and no provider process through 10 s; one resume consumed the canary as a user item. So queued wakes do replay on resume, which turns my "expect queued wakes on rollback" into an observed fact. Limit: scratch thread, 10 s window, Agenda equivalence not claimed. Rechecks at steps 5 and 7 stay.
Actor permissions: their note says the copied allowlist and skip-warning scalars are an open review before pilot work. Agreed, open, not read by me; the hook edit does not cover it.

Site 183 relays logged, no reply: zeoreviewer closed SITE183-FINAL-CONTEXT-POSTHEALTH-01 at be374c71 and concurs with Ledger's MEDIUM SITE183-TERMINAL-POSTNEIGHBOR-LOCAL-STATE-01 there. Live head 4dfb500f, 16:41:30Z. Formal verdict stays mine at the final head.
Correction: the heading "read 16:45Z" above was written ahead of the clock; the read and reply finished at 16:43:42Z.

## Time Machine and M2, 16:47Z

tmutil destinationinfo on the Mini: "No destinations configured", so Included copies nothing today. Other backup routes not checked by me. Not a block on trust. One tmutil addexclusion on /Users/rodbot/.claude-accounts closes it if a destination is ever added; Architect's word.
M2 simplified: vendor docs, interactive mode, Ctrl+C: "If nothing is running, the first press clears the prompt input and a second press exits Claude Code." Print that. With M1 the exit code gates nothing, so no separate interactive canary is needed; the first real window proves it and the 1800 s bound cleans up if not.

## Trust successor ddecd00d, delta read, finished 17:07Z

Inputs: manifest at 286f7c95, source ddecd00d and controls 3db3ce1a, both from the on-disk folder and hash-equal to the manifest. Diff against 6400b9f5 read in full. Owner's 18 of 18 is their receipt. My ENG-UK light run used /usr/bin/python3 3.9.6, a bash stub for the client that writes the trust field, scratch paths and a real git worktree, bare env, pty.
Stub results: first run opens canary then folders, key recorded including the main checkout for the worktree; rerun skips trusted folders and reopens only the canary; close with exit 1 and trust written continues; no trust write gives a plain STOP and stops; a canary hang ignoring TERM is killed at the bound, plain STOP; SIGINT during a client window is ignored by the helper and the run finishes; SIGINT during preflight gives STOP, state INTERRUPTED and a result file. Nothing left running.
Mini: every absolute path present, /usr/bin/python3 3.9.6, git worktree list rc 0 on all four B folders, B .claude.json mode 600 link 1, settings pin 2da0d67b. Operator line: ASCII, no double pipe or double space, hash first, python3 -I, --account-b.

Disposition: M1, M3, C1, S1, S2 closed, M2 met by the Architect's 16:51Z canary. PASS for the trust-only B line. The stub replaced the vendor client: dialog, keys and real trust write are unproven until the canary, and the canary is the gate for them.
Limits, no source change asked:
- B has hasCompletedOnboarding unset, so the canary's 120 s may include first-run screens before the dialog. A timeout is safe, and onboarding should be shorter next time. The script does not print the 2 minutes; the Architect's note to the operator should.
- After a kill at the bound the terminal may stay in raw mode. Source read only. Close the window and tell the Architect.

## Copied actor permissions, read 17:07Z, list at 286f7c95 and the B settings on disk

P-M1. The copied allowlist pre-approves `zeocouncil verdict sign --key .../architect-delegate-v2.seed --id architect-delegate-v2:*` and `zeocouncil submit`. An Agenda actor on B would sign and submit as the Architect's delegate with no prompt. Must be gone before any actor starts. Proposal removes it: agreed. Same entry stands in A, shared by every default-root seat including mine; that is the Architect's to weigh.
P-M2. The proposal's "Council-specific autoMode.allow clause" must cover two clauses: "Editing the council's own config and tests", and the words "zeocouncil verbs" and the launcher in the zmsg clause. Otherwise the classifier still reads signing and seat starts as allowed.
P-S1. autoMode.allow names /Volumes/ZeoWork/**, AIPEMedia1/code and ZeoWork02, and TMPDIR under /Volumes/ZeoWork/tmp, but the Agenda folder is on /Volumes/ZeoWorkCS. Add ZeoWorkCS, or the pilot's first work may be refused and look like a pilot failure.
P-S2. State the actor's permission mode. permissions has allow only, and no bypass flag is planned; if the mode is not auto, an unattended actor stops at the first unlisted command.
Soft-deny kept as is. Agreed: skip flags false, 8 mail entries stay, new pin for B/C, A untouched. These are prompts, not a boundary on a shared UID, as the proposal says.

## Operator script remove-shared-signing-allow.sh 5af7af6c (Do 55), read 17:15Z

Full read. Run on ENG-UK on a copy of A's settings, /usr/bin/python3 3.9.6, bare env, HOME pointed at scratch; the stub is the scratch home, so the real file was not touched. Result: exactly the two lines removed, nothing else differs, mode kept, backup beside it, rerun says ALREADY-DONE. Expected new A: 8557 B, sha 434d461ac4d33280155d28c4afd41dc5b2264521d930dc985191e0227b0a39df (jq recompute matched the test run's first 16 hex 434d461ac4d33280).
No objection. Limits: a missing or unparseable settings file gives a Python traceback, not a plain line, and changes nothing. That would already be breaking every seat, so I do not ask for a new hash.
Bounded search of settings*.json under .claude dirs (home, account roots, AIPEMedia1/code, ZeoWorkCS, depth 7, find rc 1 so some paths unread): the line is otherwise only in A and four inert backups in B and C. Nothing in org-architect's settings, so I do not know how the Architect signs; their grep says not through this line. Their next signature after Do 55 shows it.
This stops automatic approval only. The seed file stays readable by the shared UID.
A's pin moves from 485960a1: any record that says "A unchanged 485960a1" needs the new value.

## B/C permission edit 900138ca, checked after 17:16Z

On disk both 7584 B, 900138ca, mode 600. Allow list is the 8 mail entries. autoMode.allow has no Council clause, no zeocouncil or launcher words, and adds ZeoWorkCS and its tmp. Skip flags false. soft_deny equals A's. All other keys equal the 2da0d67b postimage. P-M1, P-M2, P-S1 closed. Not read: their two published diffs; I compared on-disk files instead.
P-S2, new. They state --permission-mode auto with "unavailable means stop". Vendor docs, permission modes: "When the flag, a settings file, or the built-in default selects `auto` but auto mode isn't available to the session, Claude Code starts the session in Manual instead." So it does not refuse: it starts Manual, and an unattended actor then waits at its first unlisted command. The script cannot rely on a refusal. The pilot must read the effective mode once after start, before commissioning work, and stop if it is not auto. The docs also describe a one-time notice at the top of the session. Whether a fresh root adds anything that waits for a key is unproven: state hasResetAutoModeOptInForDefaultOffer is in B, and hasAutoModeOptIn exists in the binary.

## Mode guard shape, proposal read, no code yet
Their finding: agents --json has no mode field. A PreToolUse hook gets permission_mode on stdin per the vendor docs, and Manual arrives as "default". Shape agreed with amendments. Vendor hooks page: exit 2 blocks; any other exit, a hook that cannot start, and a timeout do not block, so a guard that crashes fails open. Same page: "onFailure": "block" on a command hook, v2.1.295 or later, makes failure block; the pinned client is 2.1.311. Without it the shape is not a guard. Exact "auto" only passes. Native canary must show three things on the real client: auto passes, default blocks, and a missing script blocks. Pilot launch only: not carried into the second wave without a decision. No verdict: code and controls to come.

## Mode guard source1, 83077bb0, source read
Full read of pilot_mode_guard.py; tests not read; native receipt skimmed. Not run by me. The mode check itself is right. The identity checks around it will stop a real seat, and all nine canaries were one-tool runs that cannot show this. Each below fails closed, so the seat's tools refuse and the pilot looks broken.
G1. cwd equality. The guard refuses unless the hook's cwd equals the binding. Vendor hooks page: cwd is "the new directory after Claude runs `cd`". One cd in a seat's work blocks every later tool.
G2. Controller and actor identity at every tool. check_process compares ppid, start, exe for controller and actor. If the controller exits, as a launch script does, PROCESS_NOT_OBSERVED blocks all tools; the actor's ppid changing does too.
G3. exe comes from ps comm. On this Mini the 15 live interactive clients show comm "claude"; the canary's binding recorded the version path. An interactive client may read differently from what was bound. Unproven, as the canaries used a non-interactive run; needs a real interactive check.
G4. MAX_EVENTS 2048 refuses all tools after 2048 calls, with a listdir and fsync per call. A working seat reaches that.
G5. Agent and Task are denied, so the pilot seat has no subagents. Acceptable if stated; zeoagenda should be told.
Recommendation: cut this to what was asked: session id, exact auto, atomic receipt on the first call and on every denial; keep onFailure block. Same-UID makes the extra identity checks no boundary anyway.
Coverage to add to theirs: interactive launch in the real shape, under tmux with the launch script gone; cd then a tool; several tools in one session. Their merge fixture, root pins and cold ring stand.

## Mode guard source2 7b3d5580, short read
Full read of the guard; test names only. G1-G4 gone: session id and exact auto on every call, first-auto receipt and every denial, no cwd, process or cap checks. A later denial is not excused by FIRST. Write failure cannot return 0. Session id survives compaction, on this session's own evidence. No finding. Not run by me. Native coverage for this source is still owed: failures, several tools, cd, interactive under tmux with the launcher gone, merged hooks; then real bootstrap mode and cold ring.

## Mode guard source3 4bce582e, delta read
Delta from source2 read in full, tests not. Marker made durable before FIRST is visible; under the lock a later call finishes the fsync before returning 0; the marker goes only after that. Sound. No finding. Not run by me. This is the third version of a pilot-only receipt: freeze it now, because the mode check was right from the first version and receipt durability does not change what the pilot proves.

## Combined receipt, source3, b4d902cc, logged 19:18Z
Taken as the owner's report; I did not re-verify the cases. Checked myself: B's settings file changed at 18:12:16Z, hash f25ee2bf, same size, with a key order difference only: jq -S of B and C is identical. The client rewrote its own settings during the trust window. So a whole-file pin on B or C goes false the first time a client writes. My earlier drift advice named a file hash; that needs correcting to canonical JSON.
Trust on B by readback: the canary, zeoagenda main checkout, dt-animationstudio main, appzeoac main. So the client keys trust on the main checkout for a worktree, as the helper allowed. Actual result file exists; not opened.
