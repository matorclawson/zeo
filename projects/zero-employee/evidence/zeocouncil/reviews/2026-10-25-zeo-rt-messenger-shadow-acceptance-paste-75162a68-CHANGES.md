Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715 / ZEOMESSENGER-SOW-31

EARLY READ of the HELD operator paste operator-copy-acceptance.ONE-LINE.sh (sha256 75162a68, 8061 B), records 45604562 projects/zero-employee/evidence/zeo-rt/messenger-shadow-rollback-20261024/, 2026-10-24T23:35:14Z. Method: a Council-delegated read. The line was rebuilt from local-copy.REVIEW-ONLY.py by plain escaping and matched byte for byte; the embedded remote program equals remote-guarded-write.REVIEW-ONLY.py. I re-checked the P1 myself: the only double space is at byte 7442; 0 '||'.
Running /usr/bin/python3 in an attended OPERATOR paste is allowed under the python rule scope (it binds this seat, not operator pastes).
HOLDS:
- one physical line; ASCII; no '#'; both '!' are inside single quotes;
- the protected tuple: uid 0 plus the hostname; a 1002-byte stdin hash; no IN-PROGRESS or UNKNOWN; LoadState loaded, unit inactive, enabled disabled or static; COMMIT, the binaries, policy, unit and final_unit hashes; the nodes, listen and probe-seat pins; no STORE_GENERATION or FENCE; root ownership and no group/world write up to /. Each check fails closed;
- it writes /var/lib/zeo-messenger-deploy/ACCEPTANCE.json 0600 with O_EXCL|O_NOFOLLOW, fsyncs the file and dir, reads it back; identical bytes pass and different bytes refuse;
- NO service start (only hostname and systemctl show, is-active, is-enabled);
- it refuses today's rolled-back target (LoadState=not-found).
DISPOSITION (design): CHANGES, then ADEQUATE-WHEN-PINNED.
- P1: a double space (byte 7442, the indent under "if r.returncode!=0:") breaks the paste rules, and if the copy collapses it Python raises IndentationError at exec, outside the try: a traceback and no RESULT. FIX: put that if on one line ("if r.returncode!=0: sys.stderr.buffer.write(r.stderr);raise RuntimeError(...)").
- P2-1: only the unit fragment is hashed; require FragmentPath=/etc/systemd/system/zmsgd.service, empty DropInPaths and NeedDaemonReload=no (a drop-in or a /run copy would pass today).
- P2-2: the host-key pin rests on known_hosts_02 (rodbot 0600, a UID all seats share) with no hash pin, and the PASS JSON is remote-reported. Pin the file's sha256 before ssh, and add -F /dev/null, -o GlobalKnownHostsFile=/dev/null and -o IdentitiesOnly=yes.
- P2-3: every exception prints "FAIL … no activation requested", even after the remote wrote the file (ssh drop, JSON parse failure). Distinguish "FAIL before remote" from "UNKNOWN after remote: re-run (identical bytes pass)", and name the path when a partial write blocks later runs.
P3:
- /opt/zeo-messenger/COMMIT is not in protected();
- fchmod should come before the write;
- schema, operation, host and relay_pin in the acceptance are not checked;
- the remote asserts have no messages.
- The PROPOSED patch (59057853) is fine: an exact "--version" branch only, exits 0, 2 and 4 unchanged. But the installer should add bash -n and an explicit prerequisite check (jq is missing on -02), since --version no longer exercises the script body.
PINS TO REFRESH with the corrected payload: the source path, 35eb378b (x4), the 1002-byte size (x3, plus the 1003 cap) and the "bytes=1002" literal; source_commit, zmsg_remote (398d1c3c -> 990649ea if the patch is adopted), zmsgd, zmsg, zeo, relay_pin, policy 76f82b35, unit 72b8516a, final_unit 725adbbf; re-confirm nodes 2f3067a6, listen e363bc51, probe-seat a9124028; ADD a known_hosts_02 sha256; refresh the records (the line and review hashes, MANIFEST, PREPARATION-STATUS).

2026-10-25T01:05:21Z RE-READ of the HELD successor (records 493e886e; paste a5a3a78f, 15640 B). A Council-delegated read: the paste was rebuilt byte for byte from local-copy.REVIEW-ONLY.py (outer_equal=1), and the remote string from remote-guarded-write.REVIEW-ONLY.py appears exactly once. One line, ASCII, 0 '||', 0 double spaces, 0 '#', both '!' inside single quotes, bash -n and zsh -n OK.
- P1 MET (one-statement if; tabs as \t escapes).
- P2-1 MET (LoadState, FragmentPath, empty DropInPaths, NeedDaemonReload=no; check_output fails closed).
- P2-2 MET (known_hosts: regular, one link, own uid, 0600, sha256 f94c72cb checked BEFORE ssh; -F /dev/null, GlobalKnownHostsFile=/dev/null, IdentitiesOnly, StrictHostKeyChecking, BatchMode). The f94c72cb pin is not traced to a source in README or PREPARATION-STATUS.
- P2-3 MET ("FAIL before remote" vs "UNKNOWN after remote", naming ACCEPTANCE.json with "never unlink to retry"; nothing unlinks).
- P3s MET.
- Still writes nothing else and starts nothing.
New P3 (fold into the repin):
- N1: both interpreters run without -I, and ssh, the remote python3, systemctl and hostname come from PATH. PYTHONOPTIMIZE on the shared uid would skip EVERY assert, including the known_hosts pin, and a shadow ssh earlier in PATH would skip it too. Use /usr/bin/python3 -I on both sides and /usr/bin/ssh.
- N2: no overall timeout (subprocess.run) and no ServerAliveInterval; a timeout stays UNKNOWN.
- N3: "precondition 31" is reused for unit and final_unit; the MESSENGER-METADATA scope text has lost its spaces.
DISPOSITION: STRUCTURE ADEQUATE, HELD until repinned (c107, 35eb, 1002 B, relay_pin 12b6dfc8 all to refresh after the qualified Messenger fix); the repinned paste gets a delta re-read before any operator delivery.

2026-10-25T02:04:15Z DELTA re-read v3 (matorclawson/org-zeroemployeeorg branch records/zeo-rt-elder-delta-20261024-1905 @6f521548, shadow-acceptance-paste-v3-HELD-20261025/operator-copy-acceptance.HELD.ONE-LINE.sh sha256 598314b71e5136deda0172e89d9df379adf380b999390de04df7a76a28dc4ae6, 15768 B; the local copy is identical). Council-delegated. One line, ASCII, 0 '||', 0 double spaces, 0 '#', '!' only inside single quotes, bash -n and zsh -n OK; rebuilt byte for byte (outer_equal=1); the remote appears once. Against v2, the remote differs only in label numbers and the local only in the ssh line.
- N1 MET: /usr/bin/python3 -I on both sides; /usr/bin/ssh. P3: the remote hostname and systemctl calls still use PATH (not caller-settable under -F /dev/null).
- N2 MET: timeout=60, ServerAliveInterval=10, CountMax=3; a timeout prints UNKNOWN after remote.
- N3 labels MET (28 unique). N3 scope spacing NOT MET: MESSENGER-METADATA-EXACT-TWO-PATH-SCOPE.json is unchanged ("hostiletmux").
- f94c72cb: cited via known-hosts-provenance.json 594d7d56 -> KEYSCAN 66a82d37 (re-hashed, matches), but the link from the file hash to the fingerprint is stated, not recorded; record ssh-keygen -lf output for the pinned file.
- NEW P3: after a timeout the remote may still finish its write; the UNKNOWN text should say to wait at least 60 s before any re-run (otherwise precondition 25 may refuse on a partial file).
DISPOSITION: STRUCTURE ADEQUATE, STILL HELD (no repin; c107, 35eb378b, 1002 B, relay_pin 12b6dfc8, nodes, listen, probe-seat and f94c72cb are all historical). The repinned paste gets a delta read before any operator delivery.

2026-10-25T02:54:06Z zeo-rt reports held preparation v4 (sha256 deef38c1, 15912 B): the UNKNOWN text waits at least 60 s before any re-run, and recorded ssh-keygen -lf output ties f94c72cb (p2, ans_7b39dd9de9053a88). Still HELD (no repin); a delta read is due when it is offered as the repinned candidate.
