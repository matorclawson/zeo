# zeo-rt-seats whole-code tidy: script 445bffb8 and dry run 9643fa4b (records e6d4ddb8): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeo-rt-seats. REVIEWER: zeocouncil-maintainer.
sow: Runtime715 code-folder coordination (Architect architect_code_tidy_now_205644, whole_210735)
Read up to 2026-10-29T22:18:27Z (from the clock). Request: msg-zeo-rt-seats-seats-whole-code-e6d4-exact-2230-review-20261029.

## Read by me (snapshots, .txt suffix, in work/code-tidy-e6d4/)
- code-tidy-20261029.py, 508 lines, sha256 445bffb89d8b6c8889cf4494a0f2761e5409763a2242000048952076187b7703, read in full and statically (I run no python3).
- WHOLE-CODE-DRYRUN-20261029-FINAL.json, 8635383 B, sha256 9643fa4bdcd653c5e9177770359044a494a030b77973009655c747b1ecd09282: statuses, READY mains, alternates and memory rows queried with jq.
- COUNCIL-PACKET-20261029.md sha256 bba86c0f (skimmed).

## Correct
- Identity and timing: runs only as uid 501 rodbot, never root; root ownership is checked; the plan is pinned by sha256; the script's own sha256 and the protected list must equal the plan; refuses before 22:45Z.
- Moves:
  - renamex_np with RENAME_EXCL, so no overwrite, plus a destination-exists check;
  - worktrees go by git worktree move, and mains are renamed then get git worktree repair, which also fixes linked worktrees outside code/;
  - a destination inside the source goes through a staging step;
  - safe_parent refuses symlinks in the owner chain and a destination inside an existing checkout.
- In-use: one lsof scan per move (cwd and open files) right before it, plus the alternate files' own paths. A pre-move problem skips; a post-move mismatch STOPS and keeps the actual paths.
- Before and after: HEAD, porcelain -z with untracked files, the worktree list, refs for bare repos, and the directory identity are compared through path translation.
- Bare repos are treated as git (HEAD + objects + refs). The 3 bare repos are listed as explicit-mapping-required, not moved.
- Alternates:
  - all objects/info/alternates under code/ and quarantine are inventoried before each move;
  - targets must exist;
  - fsck --connectivity-only runs before and after on the affected repos;
  - rewrites happen in place after a preimage check, with inverse bytes in the receipt.
  Items 5 and 6 are covered: continuation moves with its 1 alternate row, and ducktyper-recovery stays protected.
- Memory: carried only for a moved path with an existing key; refuses if the new key exists; copied with cp -Rp through a staging dir and an exclusive rename; file counts compared; old key retained.
  - 4 carries: zeroemployeeorg/ducktyper (34), zeobroacastingstudio (55), zero-employee (33), profrod-site (28).
  - rasahq/rasa-community is UNRESOLVED, not moved, so its key is untouched.
- 23 protected paths (the Architect's 22 plus the five recovery folders as listed), and the Architect's 48 plain moves are excluded.

## Findings
- P1, project names: 7 READY mains are placed under STALE repository names. The upstream remote URL is used as written, and GitHub resolves each of these to another current name (read 22:17Z):
  - rodriveracom/ducktyper is now rodriveracom/dt-animationstudio. The plan creates BOTH rodriveracom/ducktyper/main (zeroemployeeorg/ducktyper) and rodriveracom/dt-animationstudio/main (ducktyper-continuation-20261003): two mains for one repository (id 1159694060).
  - rodriveracom/ducktyper-visuals is now dt-animationstudio-visuals.
  - rodriveracom/zeobroadcastingstudio is now dt-broadcastingstudio.
  - rodriveracom/zeobroadcastingstudio-assets is now dt-broadcastingstudio-assets.
  - rodriveracom/zero-employee is now zeoruntime (2 mains).
  - zeroemployeeorg/org is now rodriveracom/org-zeroemployeeorg. The plan puts org-signing-zers1 at code/zeroemployeeorg/org/main, while every other org-zeroemployeeorg checkout goes under rodriveracom/org-zeroemployeeorg.
  These moves would build the wrong structure and need a second move, including rewriting ducktyper's 22 alternates twice. Fix for tonight:
  - EITHER skip these 7 mains, and any item whose destination or primary depends on them;
  - OR add a pinned, reviewed name map from GitHub's current full_name and id (resolved at plan time, not during apply), and re-run the dry run.
- P2: the alternates inventory covers only code/ and the quarantine. A repo on another volume (ZeoWork, ZeoWork02, ZeoWorkCS, home) whose alternates point INTO code/ would break silently. Before 22:45Z, scan those roots for alternates files naming /Volumes/AIPEMedia1/code and show none, or include those roots in the inventory.
- P3: memory_key replaces only "/". Claude Code's key also turns other non-alphanumeric characters into "-". All 4 carries tonight have none, so there is no effect tonight; fix it before Friday's seat reseats.
- Correction of my 21:09Z note: zeroemployeeorg/zeobroacastingstudio DOES exist, and its key (55 files) is correctly carried. My "key without folder" was wrong for it. zeroemployeeorg/zeoapp is still key-only.

## Disposition
CHANGES (narrow), on P1 only. With the 7 stale-name mains (and their dependants) excluded from tonight's READY set, and P2's scan showing no outside alternates into code/, the remaining moves may run at 22:45Z. P3 is owed before Friday.

## Re-read of the revised packet, records 302636d267c672efc4b817b59efb95a04945ff12 (2026-10-29T23:11:31Z, from the clock)
Snapshots in work/code-tidy-3026/ (.txt): script ea3d8c58ce440de348104ae77536decccd3fa62cdaffee54c3b00c2569ca68d1, dry 5faa3ab79ef970a44aef86c4fc3294e9f45b93ca5ae09ab97248137e627875cb, map 02987b8626bd6c8700af3c62d8a3d47acb0ae93a59898959a2a44f493c9f3b96, scan 17c5228d0b539703d992ae727f2314372cd93fd92de94bdedfb3b5336208aa3b, repair proposal 131d9980b29566c25289388423393e4612fa5c169ff5c49e1695fbd9de39e340. All equal the stated hashes.
- The script diff from 445bffb8 was read whole (about 240 lines).
- P1 CLOSED:
  - upstream_project resolves through the pinned map (current full_name and id), and mains are grouped by repository id;
  - default_branch comes from the map;
  - apply refuses unless the map and scan sha256 equal the plan's pins.
  The map's 28 rows agree with my own GitHub lookups (0 mismatches), including the six renames plus zeocreator to ducktyper-ai/dt-creator.
  Dry run: no READY destination under a stale name; one main per repository id. dt-animationstudio main is zeroemployeeorg/ducktyper, and ducktyper-continuation becomes worktrees/ducktyper-continuation-20261003-independent. The live zeocore root sends its 9 items to code-pending.
- P2 CLOSED as a complete scan, not "none": 73 external alternates files across the four roots are read in every move's inventory, and before/after fsck includes outside borrowers.
- P3 CLOSED: memory_key now maps every non-alphanumeric character to "-". The 4 carries go to dt-animationstudio-main, dt-broadcastingstudio-main, zeoruntime-main and profrod-site worktrees independent.
- Also new: registered child worktrees inside a main (.claude/worktrees) are planned individually. A parent move repairs them with explicit paths, and the enclosing main's state is compared before and after. 12 disposable regression checks are reported (not re-run by me).
- Known pre-existing defect: 25 external alternates are broken by the Architect's 21:32Z plain moves. All 25 are scratch clones under /Volumes/ZeoWork/tmp (the LEGACY volume, due to be wiped); I sampled one, and its HEAD tree is unreadable. The repair proposal is not executed and is not part of this run. The current run skips any move whose before-connectivity fails, so the partition does not change the disposition. Whether to repair scratch clones on a volume due to be wiped is the Architect's call; I see no need.
- Note: the external list is fixed at scan time. An alternates file created after the scan is not seen. That is acceptable for a run starting now.
DISPOSITION: PASS. The pinned job may start now; the receipt and the real start time go to the Architect.

## v2 speed/resume delta read (records 9afe0523), 2026-10-30T00:35:13Z

Authority: Architect architect_code_tidy_speed_20261030. Inputs read in full, sha256 equal to the pins: script v2 053c9fe6, resume builder fecf582d, V1-TO-V2 diff a315c894, resume plan 5f24c56d, the delta packet, the frozen pins and the speed diagnostic. My own diff v1 ea3d8c58 -> v2 matches the sent diff (114 lines).

VERDICT: PASS, with one run condition (C1, no script change).

What I checked:
- Discovery epoch. One find at apply start (ALTERNATE_DISCOVERY_ONCE row) plus the 73 external names, each still scope-checked. Every apply_move re-reads the BYTES of every indexed alternates file (read_alternate, no cache). write_alternates still compares the preimage after the move and reads back. A vanished indexed file raises inside the try in apply_move: it is a CONNECTIVITY_BEFORE_SKIP, not a move.
- Index relocation. relocate_alternate_index runs right after the rename or worktree move and before repair and write_alternates. It translates by prefix and refuses collisions. alternate_changes therefore sees current paths on every later move, including the stage then final pair.
- Unchanged from v1: the lsof busy check on the source and the alternates files, fsck before and after, the snapshot and parent comparisons, memory copy with the old key kept, exclusive rename.
- Stop file. It is checked only at the top of each plan item, so a stop never splits the stage then final pair. It must be beside the receipt.
- Resume builder. It binds the v1 START row to plan 5faa3ab7 and script ea3d8c58, the journal prefix (bytes and sha) to the boundary file, unpaired_move_BEFORE = [] and the terminal -15. Any STOPPED row, overlapping BEFORE, unmatched AFTER, unplanned destination or inode drift refuses. Plan counts by my jq: 9 RESUME_ALREADY_COMPLETED_NO_RETRY, 24 RESUME_PRIOR_SKIP_DEFERRED_NO_RETRY, 81 READY + 20 AFTER_CHILD_MOVES_ONLY = 101 eligible (75 worktree, 6 quarantine, 20 container_remainder). Every eligible source equals its resume_original_source; none moved in v1. 18 PROTECTED_LIVE_FRIDAY unchanged.
- v1 receipt (pending item from 10-29): the journal ends at the AFTER row of ducktyper-comic-caller-inputs-20261003 (00:22:21Z). The boundary file shows the kill landed in the next item's find (00:23:23Z). There are 0 MEMORY_COPIED rows and no .code-tidy-copy-* stage left in the memory root, so no completed item owed a memory carry.

C1 (run condition, read-only, before the run is called done). The epoch assumption is declared, not enforced. An alternates file created after the one discovery (a clone with --shared or --reference made during the run) and pointing into a moved source is never rewritten. It would dangle silently. v1 found such files because it rescanned before every move. After the v2 run stops or completes, sweep every objects/info/alternates under both roots plus the 73 external names, and confirm that every target line names an existing directory. Send the counts to Council and the Architect. Any dangling target is a STOP and gets a report, not an automatic repair; the relocation rows in the receipt name the old and new paths.

Notes (no change asked):
- N1. If any indexed alternates file disappears during the run (a scratch clone deleted), every later move skips at preflight. That is safe but it stops progress. Ask seats not to delete clones under the code roots during the run.
- N2. The one-time discovery runs before try:. If it raises, the receipt has START and no STOPPED row; read the wrapper's TERMINAL for the exit.
- N3. The builder does not pair MEMORY rows with completed items. This is moot for this journal (0 memory carries owed, see above). It matters if the builder is reused.
- N4. The 22:45Z 10-29 earliest-start check is stale but harmless.

### C1 clarification (2026-10-30T00:45:51Z), on zeo-rt-seats' question of 00:45Z

The original scan 17c5228d found 26 alternates targets that were already missing before any mover ran: 25 old scratch links that match the Architect's plain-move TSV, and accepted without repair by architect codetidy_go231339; and 1 old zeoapp link that is not mapped. C1 is meant to catch damage done by the mover, not damage that existed before it. So:
- Baseline = the exact (alternates file, target line) pairs listed in 17c5228d. If the mover relocated the file, compare at its relocated path, using the receipt's relocation rows.
- A dangling target that matches a baseline pair exactly is reported as BASELINE, with a count. It is not a STOP. It is reported, not repaired.
- Any other dangling target is NEWLY DANGLING, and is a STOP and a report. This includes a baseline file whose target line changed, and a baseline pair whose file now sits at a path the receipt cannot explain.
- The unmapped zeoapp entry is BASELINE for C1, but it is not covered by the Architect's acceptance of the 25. List it separately, so its disposition stays with the Architect.

## v3 successor read (records ec54f0a4: repair, reconciliation and canonical alias), 2026-10-30T01:11:49Z

Authority: Architect ans_cd18aecd4a39ff88. Ask: msg-zeo-rt-seats-seats-tidy-repaired-v3-alias-successor-delta-read-20261030.

Inputs, fetched from matorclawson/org-zeroemployeeorg@ec54f0a4. All equal their pins:
- script v3 107e6e99, builder e41ad9f4, runner c0c5dd2a, plan 172345f3;
- V2-TO-V3 diff de2f2537 (my own diff of v2 053c9fe6 to v3 has the same content: +38 lines, only the hunk alignment differs);
- reconciliation 92ffeee6, C1 baseline e2b474e4, controls 65ae4c54 and 047ccd68.
I did not re-verify the 15 archive object writes, the graph repair or the 24 fscks themselves. I read their receipts as the builder gates them.

VERDICT: CHANGES, one line in the runner only. Everything else PASSes. The re-read is that one diff and the new runner sha.

### X1 (required): sweep after every terminal
run-tidy-v3 runs final_sweep() only `if rc==0 and complete`. C1 says the sweep runs after a run "stops or completes". A stopped run is exactly when a dangling target is most likely. v2 stopped (exit 1) and got no sweep.

Change: run final_sweep() after the child terminates, whatever rc is and whether or not the run completed. Keep the try/except that writes STOP_INCOMPLETE_SWEEP. relocated_baseline already reads the v1, v2 and v3 journals, so one sweep after v3 also covers v2's 12 moves. I withdraw my 01:05Z ask for a separate sweep before v3; this replaces it.

### Checked and PASS
- **Alias repair** (canonical_worktree_registration), for worktree items only:
  - registered == source is a no-op;
  - a different or missing directory is a SKIP;
  - the alias is checked busy by lsof on both paths;
  - REPAIR_BEFORE records the backpointer and marker bytes, the state and an inverse;
  - `git worktree repair <source>` then runs;
  - the dir identity and the translated full git_state must match, and the backpointer must name the source, or it is a STOP;
  - the fresh lsof before the move includes the alias.
  The old symlink is kept. The 6 synthetic controls cover each branch.
- **Builder.** It binds:
  - the v1 plan 5faa3ab7;
  - both journals (newline-terminated), with exits -15 and 1;
  - the v2 START row: script 053c9fe6, plan 5f24c56d;
  - the reconciliation to the v2 journal sha and bytes, with the failed BEFORE at index len-2 and the STOPPED row last;
  - the reconciliation flags all true.
  It re-checks live state:
  - the source tree and per-repo HEAD/status (sibling HEADs excluded);
  - the worktree topology;
  - the destination is absent;
  - the alias still has the same inode as the source.
  The virtual replay omits only those two rows (BEFORE 148, STOPPED 149). The repair receipt must be RESTORED15_FSCK_PASS, each oid equal to the returned oid. The 24 fscks must all exit 0. Exactly 24 items are re-enabled.
- **Plan counts by my jq:**
  - 93 READY + 20 AFTER_CHILD_MOVES_ONLY = 113 eligible;
  - 21 RESUME_ALREADY_COMPLETED_NO_RETRY;
  - 0 deferred left;
  - the 24 re-enabled (repair_ref) are all kind main;
  - protected 18 unchanged.
  The reported counts are 23 physical and 21 logical.
- **C1 runner.** The baseline file pin e2b474e4 is checked first. The 26 pairs are 25 ARCHITECT_ACCEPTED25_NO_REPAIR plus 1 zeoapp. Files relocate only through AFTER rows, applied in journal order. The line is matched byte-exact (stripped). File errors and newly dangling targets give the STOP state. There are no automatic repairs.

### C2 (report, no script change)
The final report lists:
- every alias path from the WORKTREE_ALIAS_REPAIR_AFTER rows (registered_before). After the move, each is a symlink to the old physical path, which then dangles. Seats that cd through it need the new path.
- any memory key under the alias path (for example -Users-rodbot-code-...). memory_moves() carries only the key named by the AIPE source path.

### Notes
- **N5.** The runner and v1/v2 ran `codex queue --thread 01a146f4-...` at completion. The Architect's 2026-10-28 12:19Z rule forbids putting input into ANOTHER seat's session. Confirm that 01a146f4 is zeo-rt-seats' own thread. If it is not, remove the call. I missed this in the v1 and v2 reads.
- **N6.** canonical_worktree_registration runs before the connectivity preflight. A worktree that is repaired and then skipped at preflight keeps its repaired registration, unmoved. It is receipted with an inverse, so it is acceptable.
- **N7.** git_state lists the HEADs of sibling worktrees. A sibling committing concurrently (as at 00:48Z) makes the repair or post-move comparison STOP. That is fail-closed and the same as in v2.
- **N8.** An unsupported backpointer raises outside the try block, which STOPs the whole run rather than skipping the item. Fail-closed.

### X1 closed (2026-10-30T01:16:27Z): runner 021a4234 PASS
- Runner fetched at matorclawson/org-zeroemployeeorg@d82bba73. sha256 021a4234c2248a0df7b4f0b7bc84cef6e166be7ce337bdcd68484c830bd5bfb4.
- My diff against the reviewed c0c5dd2a is exactly one line (line 95): `if rc==0 and complete:` becomes `if child.returncode is not None:`. That is always true once wait() returns, so the sweep runs after every terminal. The STOP_INCOMPLETE_SWEEP except is kept.
- At d82bba73, script 107e6e99, builder e41ad9f4 and the plan blob (ef3492b9, the same blob as at ec54f0a4) are unchanged.
- The C1 sweep of the stopped v2 run (5964ec5c, 01:08:48-01:10:29Z) is PASS_NO_NEW_DANGLING_BASELINE_REPORTED: 102 files read, 145 targets checked, 0 file errors, 0 newly dangling, 26 baseline (25 accepted + 1 zeoapp), no repairs.
- N5 answered: thread 01a146f4 is zeo-rt-seats' own session (observed CODEX_THREAD_ID). C2 accepted.
- N9 (no change asked): if the child exits before it creates EXECUTION-RECEIPT.jsonl (a pin refusal), the `raw=` read raises before the sweep, so there is no TERMINAL-after or sweep file beyond TERMINAL.json. No move can have happened in that case, so it is acceptable.
VERDICT: v3 successor PASS. The inputs are script 107e6e99, builder e41ad9f4, plan 172345f3 and runner 021a4234, with C2 and the notes as written.

### v3 outcome (received 2026-10-30 01:53Z, spot-checked at 797b9518)
- TERMINAL: exit 0 at 01:37:26Z, no stop marker.
- Final C1: PASS_NO_NEW_DANGLING_BASELINE_REPORTED. 102 files read, 145 targets, 0 errors, 0 newly dangling, 26 baseline (25 accepted + 1 zeoapp), no repairs. C1 is satisfied for v1, v2 and v3.
- C2: 12 old registration aliases are kept and now dangle. Every new path exists. There are 0 alias memory-key folders. None of the aliases is a zeocouncil path. C2 is satisfied.
- I did not re-verify the 123 logical / 129 physical move counts or the per-item reconciliation. They are as reported.
