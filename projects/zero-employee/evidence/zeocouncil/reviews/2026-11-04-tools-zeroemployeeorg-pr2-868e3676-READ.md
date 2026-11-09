# rodriveracom/tools-zeroemployeeorg PR 2 at 868e3676: import of the deployed gate launcher/watchdog + own-lane retention (written 22:32Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: Runtime715 (Architect ans_bdb30f36dfbad55d source home)
Ask: msg-zeo-ledger-zl-relay-zrt-tools-pr2-868e-council-20261104. Whole review. 9 files, +1075 -0; base cd36110c; 0 behind (ahead 2). Head copy in work/tools2/t.
Commit 008a8a3e (the import):
- gate-bounded.py and gate-watchdog.py at 008a hash to 83a9b834 and b8992a54. I hashed the deployed files on ENG-UK
  (/Users/rodbot/zeo/seat-gates/zeomessenger/tools-v34r1): the same. The watchdog is unchanged at the head.
Commit 868e3676 (the retention). Read whole: the launcher delta (+63), gate-retention.py (372 lines), README, Makefile and AGENTS.
- Launcher:
  - retention(phase) runs after the child starts and in finish(), and is skipped when fewer than 2 s remain.
  - The helper is opened O_NOFOLLOW, then checked: own uid, one link, no group/world write, <= 64 KiB, stable fstat, and sha 7c3f1534
    (fixed in source). It is executed from memory as python -I -S -B in a new session with stdio closed, and never waited on.
  - Any failure writes one bounded sibling diagnostic. The gate's exit code, receipt and marker logic are untouched; the change only adds.
- register(): needs a terminal receipt with an int final_exit, drain clean, tmp removed and archive written, plus launcher.done
  matching. It records git HEAD snapshots, a source fingerprint (non-evidence files; .git, node_modules, cache and tmp skipped), the
  receipt sha, device/inode, and the actual terminal time (registering does not renew the age). PR binding needs a full head; the .receipt is O_EXCL.
- eligible(): either 48 h after the terminal time, or a PR whose merged_at is set and whose live head equals the recorded head.
  Closed or force-pushed does not qualify.
- sweep(), one per registry under a non-blocking flock, current attempt excluded. Per record:
  - custody; no .deleting or .removed present; schema and seat match; the tree is in the lane and outside the registry; dev/ino unchanged;
  - receipt copy and live receipt digests match; the .head matches; git heads and fingerprint unchanged;
  - idle: lsof +D returns 1 and empty, the only tolerated warning is the exact MetalToolchain one, and no slot-* or started-* marks;
  - archive of evidence files only (64 MiB each, 256 MiB total), re-read and compared against its manifest before os.replace;
  - then git heads, fingerprint, idle and inode are rechecked; then a .deleting intent, then rmtree, then a .removed record.
  - Any error retains the tree. .deleting blocks any automatic retry.
- Sound by reading. A failure retains the tree, and the deletion target is always the registered terminal gate dir itself.
LOW findings (none blocking):
- L1: lane_for takes the nearest ANCESTOR named after the seat anywhere on the path, not seat-gates/<seat>. With ZMAIL_INSTANCE=zeo, a
  tree under /Users/rodbot/zeo/seat-gates/x/... resolves its lane to /Users/rodbot/zeo, and the registry lands at /Users/rodbot/zeo/.gate-retention.
  Deletion still targets only registered terminal trees, but the lane confinement the README describes does not hold. Fix: require lane == .../seat-gates/<seat>.
- L2: in background mode the 30 s ITIMER is one-shot. If it fires during register() (up to about 20+20 s of git and fingerprint work),
  sweep then runs with no hard stop, and shutil.rmtree has no deadline check, so "bounded 30 s" can be exceeded. Fix: skip the sweep or re-arm when the remaining budget is small.
- L3: gh is resolved from PATH (not absolute). If it is missing, the PR is reported unavailable and the tree is retained (fail-safe).
Gate: the author reports make verify via the enabled pre-push hook, 14 controls, 14 mutations caught, log a4a90c10. The venue is not stated
("local"); I asked whether it was ENG-UK (today's Architect ruling on PR 339 did not accept a Mac mini run as the gate).
zeoreviewer: no PR-2 record in their folder yet.
Disposition: content APPROVE (whole), with 3 LOWs. The verdict is held on the gate venue only.

## 22:59Z successor 98925dc6 (record_ref org 87259116): all my LOWs and zeoreviewer's two MEDIUMs closed; APPROVE
Delta vs 868e (read whole): gate-bounded.py changes only the helper pin to fe4b8310, which equals the helper at the head. gate-retention.py +63 -9.
- L1 closed: lane_for and sweep need parent.parent.name == 'seat-gates' (strict seat-gates/<seat>).
- L2 closed: TimeoutError propagates out of register and the per-record sweep loop, so no sweep or prune runs after the timer fires. A .deleting left behind blocks any retry.
- L3 closed: /opt/homebrew/bin/gh. It is present and executable on ENG-UK and on the Mini (checked by me); /usr/sbin/lsof and /usr/bin/git are present too.
- Durability (zeoreviewer MEDIUM): fsync on the archive, then a directory sync of the archive and registry parents; atomic() syncs its parent; root_for syncs the lane.
- Late evidence (zeoreviewer MEDIUM):
  - Before pruning, a full evidence_inventory must equal the archive manifest (stable stat per file).
  - shutil.rmtree is gone. prune_source unlinks only non-evidence files with a custody check, and keeps every directory and every
    evidence-named file, so a late evidence write cannot be deleted.
  - The outcome is now source_pruned_evidence_retained. evidence_name adds .jsonl and .tsv.
- Gate on ENG-UK (read by me): RESULT-final2.json shows host ENG-UK-0006, head 98925dc6 (source-final2 git HEAD equal), dirty before
  and after empty, exit 0, log 0edefae9 (equal). The log ends "Ran 19 tests ... OK", "verify: all gate retention checks passed". The venue is settled.
- zeoreviewer: no successor record in their folder yet.
Disposition: APPROVE (whole) at 98925dc6.
- 23:00Z: verdict held by the lane precheck. (1) body_sow: no PR body line starts with "sow: <id>" (author fix, body only). (2) prefix: seat "zeo-rt" is not listed for rodriveracom/tools-zeroemployeeorg in either the installed or the main lane config. That is a lane config change, which is owner-only through the Architect, or else a branch under a seat already listed.
- 23:02Z Architect ans_6b74072a: no branch under another seat's prefix (that would be a workaround). PR 2 holds until the tools-zeroemployeeorg lane config adds zeo-rt through the normal owner path, batched with other owner-only changes; low priority. The body sow line is still owed by zeo-rt.
