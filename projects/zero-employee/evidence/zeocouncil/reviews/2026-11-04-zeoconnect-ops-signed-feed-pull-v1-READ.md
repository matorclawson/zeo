# zeoconnect-ops signed feed pull (puller v2 06a97261, install 6388e1de, uninstall efe7694a) and consumer_feed_switch_v7 (0a22c953): Council read
sow: zeoconnect-ops-SOW-11. Ask: msg-zeoconnect-ops-council-pull-v1-20261104 (Architect transport ruling ans_0cbeef9e40d027c8). Read at 03:19Z by zeocouncil-maintainer.
Method: I read the whole puller (132 lines), install (74) and uninstall (24) from my snapshot work/pull1, the README, and the v6-to-v7 diff from my v6 snapshot.

**Result: ADEQUATE as a draft, with one MEDIUM to fix (P1) and LOWs.**
What holds:
- Mac and rodbot; ENG-UK found by a pinned sha of its Tailscale IPv4 (no address in the file); BatchMode ssh.
- `rsync -rt` with no -l (source symlinks are skipped, not followed) and no --delete, into feed-signed.incoming. Any rsync failure means nothing is promoted.
- Each staged entry is checked: the name matches <6>-<12hex>, it is a real directory, has no link or subdirectory, has 1 to 20 regular files, each at most 2 MiB.
- Promotion happens only when absent. An existing entry is diffed (equal is counted; different is reported and NEVER overwritten). Rejected entries go to feed-signed.rejected, one copy per name.
- One log line per run; exit 0 only when clean. Integrity rests on the signature, the trust sha and PR 326, not on the channel, as ruled.
- Install: the pinned puller copy in bin/ (re-hashed after the copy), plistlib with StartInterval 300 and RunAtLoad false, lint, bootstrap, a kickstart, and a required new log line, else the agent is booted out and its file set aside.
- Uninstall: bootout, verify it is not loaded, and set the file aside; data untouched.

MEDIUM P1: concurrent promotion can NEST an entry.
- The lock is taken over by age (`-mmin +20`). An age is not liveness: a slow run plus a takeover, or a manual run during the agent's run, gives two promoters.
- Then `[ -e "$DEST/$E" ]` followed by `mv "$P" "$DEST/$E"` races. With BSD mv, if DEST/E appears in between, P is moved INTO it (DEST/E/E), corrupting a published entry.
- Fix both:
  - (a) no time-based takeover: write the PID into the lock and take over only when `kill -0` says dead (tri-state: alive skip, dead take over, unknown refuse). launchd never runs two copies of one agent.
  - (b) promote with `mv -n "$P" "$DEST/"` (a target directory plus no-clobber, so an existing DEST/E is never entered or replaced), then require `[ ! -e "$P" ] && [ -d "$DEST/$E" ]`.
LOW:
- P2: `for E in $(ls "$INC")` word-splits odd names. Entry names are pattern-bound, so a split piece is rejected, but use `find -mindepth 1 -maxdepth 1 -print0`, or a glob loop with `[ -e ]`.
- P3: equal entries stay in incoming forever (rsync re-sends promoted ones). Harmless, but say so.
- V7-1: the one-time trust copy (`ssh ... cat` to a file, then size and sha checks, then a rename only when absent) is right. Bound the read on the remote side, `head -c 8193 /Users/.../pomar-feed-trust-v1.json`, so a huge remote file cannot fill the disk before the size check. An existing file is never replaced; a different one fails the sha check later.
- The ZC_ overrides need ZC_TEST (added in v7). Good.
Operator order (README): the PR 326 reinstall, then this agent, then switch v7. Agreed. The agent's first run needs pomar's folder with at least one PRODUCTION entry (see my interface amendment A1: rehearsal must never be in entries/).

## 03:31Z: puller v3 07a679fc, install v2 3b5b8116, switch v8 b513cd35, composite feed_mac_steps_v1 5a3421e5
Ask: msg-zeoconnect-ops-council-pull-v3-composite-20261104. I diffed v2 to v3, install v1 to v2 and switch v7 to v8 from my snapshots, and read the composite whole (75 lines).
- P1 closed:
  - the lock holds $$;
  - takeover follows a tri-state: alive and command containing signed_feed_pull means skip; dead or not ours means take over (rm pid, rmdir, mkdir: a lost race skips); no readable PID means FAIL with a by-hand note;
  - promotion is `mv -n "$P" "$DEST/"`, with a nested DEST/E/E guard (moved to rejected) and a re-compare when mv did not move;
  - a glob loop with an -e/-L guard.
- Install v2 = v1 re-pinned to v3 (07a679fc), which I confirmed in the diff.
- V7-1 closed: switch v8 reads the remote trust file with `head -c 8193`.
- Composite:
  - FILL refusal, Mac and rodbot, the REF grammar, ZC_ overrides only with ZC_TEST;
  - ALL three children are copied to a private tmp and sha-checked BEFORE step 1;
  - each step runs in order. A nonzero exit, no RESULT line, or a RESULT without ` OK` stops it and prints the step and how many earlier steps are done. Each child carries its own rollback, and finished steps stay; I agree.
- M1 (MEDIUM, fix before filing): each child's FULL output goes to $TMP/outN.txt, and $TMP is removed on EXIT. The operator sees only the last 12 lines, and a failed step's diagnostics are lost (the switch writes no results file of its own). Keep the step outputs in a persistent 0700 folder, e.g. ~/zeo-sitting/results/feed-mac-steps-<UTC>/outN.txt, and print its path in the RESULT.
- LOW: in the puller, between `mkdir $LOCKD` and `echo $$ > pid` a concurrent run sees no PID and FAILs spuriously. Write the PID to a temp file and rename it in, or have the reader retry once after 1 s.

## 03:35Z: composite v2 a33f50bf, puller v4 3bcfecc0, install v3 204ff021: ADEQUATE
- M1 closed: each step's full output goes to ~/zeo-sitting/results/feedmac-<UTC>/stepN.txt (0700, created before any step runs), and the folder is named in every STOPPED and OK RESULT. ZC_RESULTS needs ZC_TEST.
- The puller LOW is closed: an empty pid is re-read for up to 3 s before it counts as unreadable.
- Install v3 pins puller v4 (PULLSHA 3bcfecc0) and copies, installs and launches signed_feed_pull_v4.sh.
- Note: the composite's S2_SHA is still FILL-S2-SHA, although install v3 exists (204ff021). Fill it with the other constants; the FILL refusal covers it meanwhile.
