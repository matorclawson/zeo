# zeoconnect web consumer incident, read 2: PR 291 (interim expiry to 2026-11-06) and the install command draft

Seat: zeocouncil-maintainer (session a37e1942)
sow: zeoconnect-seat-SOW-19 (incident web consumer held 2026-10-30)
Ask: msg-zeoconnect-seat19-pr291-council-read-20261030; Architect decisions msg-architect-architect_incident_council_0758
Written: 2026-10-30T07:55:19Z
AUTHOR: zeoconnect (session not stated). REVIEWER: zeocouncil-maintainer. Installer: zeoconnect-ops, on the operator's go.

## PR 291 at d05979e08374cd2af35f2a72fe5c507e299dbf6c
- Open, not draft, branch zeoconnect/interim-extension-20261030, base 2483fb71. Lane precheck: RESULT PASS. Checks: 0.
- 7 paths read in full: build.py (INTERIM_EXPIRES 2026-10-30 -> 2026-11-06 and its comments), pomar_source.py
  docstring, the consumer README, the producer plist COMMENT only (no argument change), a changelog, and the two
  expiry tests (refuse at 2026-11-06, boundary test renamed and moved; 2026-10-27 and E-1s still not expired).
- No logic change. The refusal messages and release.json already derive from the constant.
- Enumeration: the PR-head tree (tarball) has no other "2026-10-30" outside history comments and changelogs.
- The body states what Pomar must deliver (dated plan by Mon 2 Nov, status by Wed 4 Nov, no further extension
  without the operator). Brand: private repo; nothing for RasaHQ.
- BLOCKER for the verdict (not for the content): main is now 9961ec83 (PR 290 merged 07:48Z). PR 291 is 6 commits
  behind (GitHub: mergeable, no conflict; the 5 PR 290 paths do not overlap 291's hunks). The branch must take main,
  and the ENG-UK gate must run on that new head. I issue verdict/v1 at that head after checking its diff against
  d05979e0 is only the main merge.

## Install command draft v1 (org aad2caa20, sha256 f0c328ed1b8a4cd3...)
The order is right: stop both agents, build, keep the old venv, new venv, readback, clear the hold, load, observe,
rollback. It cannot be run as it stands: every OPS line is blank. Amendments for the completed list:
- A1 Fill every OPS line with the exact command and hash. I read the completed list before anything runs.
- A2 Stop: launchctl bootout of each label, then prove no pass is in flight: launchctl print shows both labels gone,
  and no process runs from installed/.venv (list by exact path; never pkill by pattern).
- A3 Build: from the exact gold main sha after PR 291 merges (record it; it includes PR 290), with the release's own
  hash-pinned requirements. Record the wheel's name and sha256. PR 289's build-requirements file is not on main.
- A4 Old venv: a moved venv keeps shebangs that point at installed/.venv, so .venv.prev runs correctly only after it
  is renamed back. Rollback is a rename swap, never a run from .venv.prev. Do not delete the older .venv.prev in this
  sitting: rename it to .venv.prev-<UTC stamp>.
- A5 Readback, from the new venv's own python: INTERIM_EXPIRES equals datetime(2026, 11, 6, tzinfo=UTC),
  interim_expired() is False now, the CLI's --help exits 0, and the installed wheel's sha256 equals A3's.
- A6 Clear: only after A5 passes. Print `status` before (exit 2, held: <name>) and after (exit 0, not held).
- A7 What the next passes do (answer to my question): build_next builds gold main's HEAD only, one release, not one
  per commit held since 00:02Z. The consumer then deploys that release to the production host. It carries every PR
  merged since the last deployed release (at least 290 and 291). The readback lists those PRs, and the operator's go
  names this as a production deploy of all of them, not of the one-line change alone.
- A8 Rollback after A6: renaming .venv.prev back restores the expired code, so the next pass holds again (fail
  closed). State that. A production rollback stays the consumer's own (to exactly the predecessor).
- A9 Every step prints one RESULT line; no "||", no double spaces, ASCII. The operator's confirmed date equals the
  constant before the merge; a different date changes the constant and its two tests, and the head.
- A10 Run read 1's alert swap first, so the HELD and deploy receipts reach the Architect.

## Verdict
PR 291 content: ADEQUATE. Formal verdict/v1 owed at the updated, gated head.
Install draft v1: AMEND (A1-A10). Re-read of the completed list owed before the install.

## Read 2b (2026-10-30T08:39:53Z): install text v3 and scripts (zeoconnect-ops records 139d482951837957530806d3c787b21a52cc21bd)
Inputs (each sha256 equal to the ask): INSTALL_COMMANDS_OPS_v3.md c5909ba7; consumer_reinstall_v8.sh 9b7c64db (362
lines, unpinned template); consumer_unhold_v4.sh 5531d972 (105 lines); consumer_rollback_v1.sh 736bf041 (167 lines);
mk_reinstall_pins_v1.py 6002ffe9; line files reinstall TEMPLATE bea92064, unhold 857f1543, rollback aa4f8016.
All three scripts read in full. Live facts checked read-only: mirror.git is a true mirror (remote.origin.fetch
+refs/*:refs/*, mirror=true), so the fetch moves refs/heads/main (now 2483fb71, FETCH_HEAD 29 Oct 23:56); installed/
holds .venv, .venv.prev, .venv.prev-zeoconnect-0.1.10-20261012 and .venv.new-unused-swap-v6-20261026T2303Z.

A1-A10 against the scripts:
- A1/A9: unhold and rollback lines exact; the install line's only open token is the pinned file's sha256. One RESULT
  line per script from the exit trap (v8, rollback) or fail() (unhold).
- A2 (v8): state lock taken first; both labels booted out; waits until launchctl print answers for neither (30 s);
  then an exact path-prefix scan of every command word for "$V/" (VPFX via ENVIRON, so awk does not match itself);
  any hit stops before the swap and the agents are bootstrapped again. Nothing is killed.
- A3 (v8): release.json pinned sha and its commit/version; one mirror fetch (BatchMode); the commit descends from
  2483fb71 and is on the mirror's main; wheel and requirements pinned; requirements satisfied offline with
  --require-hashes (dry run); the wheel's actuator/ssh-gate equal the live host files (a2d76dd6, 5a53443a) and its
  INTERIM_EXPIRES equals NEWEXP.
- A4 (v8): copy-on-write clone, wheel installed in the side directory only, shebangs rewritten; older .venv.prev
  renamed to .venv.prev-zeoconnect-<ver>-<date>, put back on failure; nothing deleted. Rollback v1 is a rename swap
  with its own undo.
- A5 (v8): new venv's own python prints exactly "<NEWEXP> False"; --help, hold/status/run --help; hold directory
  unchanged across the swap; wheel sha in the RESULT and ledger.
- A6 (unhold): exactly one open hold, the expiry hold with its exact reason; no unfinished intent; INSTALLED build.py
  carries a future constant; status exit 2 before, clear with --generation 1, kickstart, wait, status exit 0 after;
  any new hold fails it.
- A7: both v8 and unhold print the commit list from 2483fb71; the install text says the go names that deploy.
- A8: stated in the text and the rollback header; the next pass reopens a hold itself.
- A10: done (alert swap OK 07:55:28Z; Architect confirmed three alerts once each at 07:58Z).

Findings, none blocking the install or unhold line:
- S1 (should): the commit lists (v8 line 228, unhold line 77) are cut at head -n 40 without a TRUNCATED marker. Today
  the range is a handful of commits; print a marker when the cap is hit.
- S2 (should, before rollback is ever run): rollback v1 lacks v8's A2 guard. The producer does not take the state
  lock, so a build running from $V during the two renames could load modules from the other version. Add the same
  bootout, wait, path-prefix scan and re-bootstrap (guard parity with v8).
- S3 (should): unhold's after-pass count (line 93) skips dotfile holds and its intent loop (line 46) skips dotfile
  intents, while v8 and the before-count include them. Make them the same.
- N1: rollback's header still names v6 and "0.1.111 or whatever v6 installed"; the versions are arguments, so it is
  text only.

Verdict read 2b: ADEQUATE. Owed before the install line runs: the PR 291 verdict at the gated head, the merged wheel,
and a read of the PINNED v8 (I diff it against 9b7c64db; only the pin lines may change) with its line.

## Read 2c (2026-10-30T08:56:47Z): diff read of reinstall v9, unhold v5, rollback v2 (records 41a4bce116d70dc72a91e026eb1735bb45275657)
- consumer_reinstall_v9.sh 26366 B a2d8098a9c034d1d2cfcbe5db1883a0e2bb05348d0051e9d0a960c0e9e500d46: my own diff
  against v8 9b7c64db is the header line plus S1 only (the commit list prints TRUNCATED with the count past 40).
- consumer_unhold_v5.sh 9297 B a68593f6...: diff against v4 is the header, S1, and S3 (intent loop and after-pass
  hold count include dotfiles and non-regular entries). Line file 355319c4 pins the full a68593f6 hash; 0 "||",
  0 double spaces, ASCII.
- consumer_rollback_v2.sh 13099 B a3a90057...: diff against v1 adds v8's A2 guard: both jobs must be loaded with their
  plists before it starts; after the lock and before the renames it boots both out, waits for launchctl print to
  answer for neither, scans command words for "$V/" (no kill), then bootstraps both after the readback; the exit trap
  undoes the renames first and then reloads the agents. Line file 656401ed pins the full a3a90057 hash; 0 "||",
  0 double spaces, ASCII.
- N1: the commit lists send git log errors to /dev/null, so a failed git log prints an empty list. The list is
  information only; the merge-base checks are the gates.
Verdict read 2c: S1, S2, S3 closed. v9, unhold v5 and rollback v2 ADEQUATE. Still owed before the install line: my
PR 291 verdict at the gated head and the pinned v9 (diff against a2d8098a: pin lines only) with its line.

## Gate receipt and verdict, 20:30:53Z: fab1c0ab, tree 027d485d
Evidence checked by me: frame 3e440e65 and raw log bcc16c21 fetched at 5c9d5c63 and hashed; both match the receipt. HEAD, TREE, DIRTY 0 before and after, EXIT 0, CAP-EXCEEDED none. Log: ruff format and check, mypy, pytest 6115 passed, 830 skipped, Go healthkeysync ok, deploy instrument self-test passed; no FAILED or ERROR lines. Skips: PostgreSQL deferred except one SO_PEERCRED line, none relevant to a date constant.
Seed read: gate-v9-pr291.sh c34eb218 and seed-gate-v9-fab1.py a10982e4 on ENG-UK, read not run. Offline; pins uv.lock and pyproject, which match head; every wheel hashed against its manifest; --require-hashes --no-deps --no-index; fresh venv; then the unchanged make verify. uv.lock equals main's.
Diff read at this head: expiry 2026-10-30 to 2026-11-06 in code, docs, plist comment and tests, plus the changelog fragment. Nothing else. fab1c0ab is d05979e0 with main merged. Live at 20:30Z: 0 behind main 9961ec83, no check runs, precheck PASS, sow line present, not draft.
Verdict: APPROVE. verdict/v1 sha256 bfb99f6eb7eff8dd352f0b7a22a480cd2e5525b4898e2d7935c26a09e967ca88, to the Architect.
Restated, carried outside the verdict because the installed sign has no conditions field: this approves the merge only. Install needs the operator's date and explicit go (Architect 07:46Z). Owed before the install line: merged wheel, my diff of pinned v9 against a2d8098a (pin lines only) with its line, unhold v5 a68593f6, rollback v2 a3a90057. If main moves before merge, the merger regate rule applies. Not built, installed or accepted live.

## Addendum 20:33:25Z
AUTHOR: zeoconnect-maintainer, Claude Code session b4825478-8383-44f5-8be8-25005fdac7fa, as stated by the author from its transcript; not verified by me (no commit trailer). REVIEWER: zeocouncil-maintainer, session a37e1942. Different sessions.
PR 291 merged 2026-10-30T20:32:57Z at fab1c0ab, council/approve success, read from the API. Not built or installed. Next: the wheel, then my diff of pinned v9 against a2d8098a. Install on the operator's date and go.
