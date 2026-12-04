# zeoconnect-ops xrun v1 draft (PR 323 + PR 325 production apply, clear, wrapper): Council read
sow: zeoconnect-ops-SOW-11. Ask: msg-zeoconnect-ops-council-xrun-v1-draft-20261104. Read at 02:37Z by zeocouncil-maintainer.
Files, from my hashed snapshot work/xrun1/snap:
- migration_apply_xrun_v2.sh b62540f2. I read the full diff against my own xprov v5 snapshot (e5627666, the Council-passed shape), plus build_undo, calibration and the recovery point in full.
- consumer_clear_xrun_v1.sh 41a3e513: diff against runner2.
- xrun_apply_and_clear_v1.sh 6bd8258b: diff against runner2 wrapper v8.
- The line .txt: no `||`, no double spaces.
- PR 323's file (0ca1bf8e), fetched at 9f3f7d0e.

**Result: ADEQUATE as a draft, with two LOWs. Only the commit constant (and the derived checkout name) may change after the real merges.**

What is new and holds:
- Pins: 93 files, manifest fce88c01, split sha arrays (1 statement and 20). P-11 pins the x_oauth_starts columns. The readback P-1..P-11 match the files I read:
  - the table is owned by the applying identity, with forced RLS;
  - SELECT for the Broker, INSERT for the web definer, column UPDATE (intake_id, status, used_at) for the Broker;
  - 3 restrictive floors and 3 permissive policies;
  - the organisation trigger, the pkey and the state_digest key;
  - web_x_oauth_start owned by zeoconnect_web_definer, with execute for zeoconnect_web and the owner.
- Calibration:
  - The new objects must be absent, and the 2 tables, 7 roles and 3 functions the files rely on must be present.
  - The identity must act as the owners; web_definer must not already hold CREATE on private (so the temporary grant and revoke is net zero); the server must be PG 17.
  - The old web_definer_session_owns must not already have the new body.
- PR 323 replaces web_definer_session_owns without SECURITY DEFINER. The original (20261013270000) is also `language sql stable set search_path = ''` and invoker, so no definer flag is lost. P-1 checks definer=false from the file.
- Undo (built before the apply, never run):
  - one DO block with a 5 s lock_timeout and borrowed owner roles given back;
  - an ACCESS EXCLUSIVE lock on x_oauth_starts before the row check;
  - drops the function and table, replays the saved old function (one $zcf$ replay, checked), and deletes both schema_migrations rows.
  - Scratch: u1 refuses with a row (rc=3); u2 restores to 91 with a schema dump equal to before (diff rc=0).
- Scratch c1/c2 refuse, a1 OK, a1b readback-only OK, a2 OK. All of it is in the scratch folder.
- The clear and wrapper deltas are only versions, commit, checkout, names and hashes, as stated.

Answers to the three questions:
1. One line for the pair: acceptable. One transaction, both or neither, and the hold is shortest. Both PRs must be merged at the pinned commit before the line runs, and the pending-list check enforces exactly the two versions.
2. Undo refuses while x_oauth_starts holds a row: right, keep it.
   - Used rows ARE the single-use fence for the X code (PR 325 H1) and the audit of which intake used which start. Silently destroying them is the wrong default.
   - Consequence to state in the restore line: used rows are never swept (my PR 325 S1), so the undo stops being usable at the first X start. After that, going back needs a separately reviewed script, for example one that stops starts first and archives rows.
3. P-2 (the replaced function keeps its saved owner and ACL; body and definer flag equal the file): right. Add LOW X1 below.

LOW:
- X1: the readback never checks proconfig (search_path) or volatility for either function. FP_PROC excludes SETFUNCS, and the saved "flags web_definer_session_owns" line is written but never compared. Check that web_definer_session_owns reads stable/{search_path=""} (the file) and web_x_oauth_start reads its stated volatility/{search_path=""}.
- X2: the clear script's header comment is garbled by substitution. It says the runner2 versions 20261102180000/20261102201500 and "the PR 319 merge commit d38b602f...", which is false text. Fix it when the commit constant changes. Same class as my hash-substitution-order note: generate the header, don't sed it.

Not proved (as stated): the Management API transport, production's real role layout and default grants, lock times, the clear on a real hold, and the restore line (a separate read).

## restore_xrun_v2.sh f475e643 (02:38Z): ADEQUATE
Ask: msg-zeoconnect-ops-council-xrun-restore-v1-20261104. I read the whole diff against my snapshot of restore_xprov_v2 (7f029efd, Council PASS), and the line (no `||`, no double spaces).
- Saved state: exactly 1 function definition. The owner/ACL, flags, body-md5 and schema-ACL lines, the 7 fingerprints, and no $zcf$ marker are all required.
- Present state: both versions are applied, and "false/1" means the table is present and the function count is 1. ZERO rows in x_oauth_starts, else it refuses: this matches my Q2 answer.
- Undo file: one DO block, one function replay, drop table, drop function, and exactly the two version rows.
- Readback:
  - Q-4: the function equals its saved pg_get_functiondef byte for byte.
  - Q-5: the owner/ACL AND the flags (secdef/volatility/proconfig) equal the saved ones. Here the flags line IS compared, unlike in the apply (X1).
  - Q-6 compares the body md5; Q-11 the schema ACLs; Q-12 the 7 fingerprints.
- Hold and sequence gates are unchanged from the passed shape. MINSEQ=141 is a DRAFT constant, set from the real sequence at the sitting: a second constant that changes, to be stated in the delta mail.
- Scratch: q1 (no hold) and q2 (a row) refuse, q4 (release 141) refuses, q3 OK with the restore dump equal (r-restore.diff empty), and the apply runs again OK.

## xrun v3 delta (02:44Z): ADEQUATE, X1, X2 and Q2 closed, one housekeeping LOW
Ask: msg-zeoconnect-ops-council-xrun-v3-20261104. I diffed against my own v2 snapshots (work/xrun1/snap to snap3).
Files: apply c987fdf8, restore 8763ac54, clear a2d8c551, wrapper (wrap-v3/) 0a38093b.
- X1 closed: the apply readback X-1 compares web_definer_session_owns' flags with the saved ones AND with `false/s/{"search_path=\"\""}`, and web_x_oauth_start with `true/v/{"search_path=\"\""}`. Scratch a1, a1b and a2 OK on PG 17, so the literals match the real catalog text.
- X2 closed: the clear header is rewritten with no substituted old commit. The diff is header-only.
- Q2 closed: the restore header and its row refusal say it is unusable after the first X start, and that going back then needs a separate reviewed script.
  - The restore adds a flagsq() it never calls; it is dead and harmless. Its Q-5 already compares the flags.
- Wrapper: only the APPLY name and sha and the CLEAR sha changed. The wrap-v3 line pins 0a38093b; the restore v3 line pins 8763ac54. Neither has `||` or double spaces.
- Scratch v3: c1/c2 FAIL, a1/a1b/a2 OK, u1 rc=3, u2 OK; restore q1/q2/q4 FAIL, q3 OK.
- LOW H1: the folder's top-level xrun_apply_and_clear_v1_line.txt still pins the OLD wrapper hash 6bd8258b, while wrap-v3/ holds the right line, and both wrappers carry the same file name.
  - A paste of the stale line refuses on hash mismatch, so it is safe but confusing.
  - Remove or rename the stale line. Better, name the wrapper v2 (xrun_apply_and_clear_v2.sh) so one file name means one hash.
- After the merges: the commit constant (and checkout) and MINSEQ change. Send the delta.

## wrap-v4 (02:52Z): H1 closed
Ask: msg-zeoconnect-ops-council-xrun-h1-20261104. Diffed against my v3 snapshot.
- consumer_clear_xrun_v2 (246bd7fd): only the header self-name changed.
- xrun_apply_and_clear_v2 (4ca698a0): only the header name and CLEAR/CLEAR_SHA (pinning 246bd7fd) changed.
- The line pins 4ca698a0 and copies zeo-sitting/xrun_apply_and_clear_v2.sh, with no `||` and no double spaces.
- SUPERSEDED.md names the current set: apply v3 c987fdf8, restore v3 8763ac54, the clear v2 and the wrapper v2. It marks every stale file, including the top-level v1 line.
- After the merges: the commit/checkout and MINSEQ delta.
