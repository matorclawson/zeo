sow: zeo-rt#656 (ask msg-zeo-rt-rt656-interim-v2-remote-delta-review). Council exact DELTA review of interim-v2-remote at rodriveracom/org-zeroemployeeorg@5f6eed67c9312ae20d48e09f33bbf176320aae5a (…/scheduled-caller/interim-v2-remote/), over my approved interim-v1 (zc-rt656-interim-v1, 55fe85cce). Verdict id zc-rt656-interim-v2.
- The packet's SHA256SUMS verifies all 10 files (recomputed: shasum -c, every line OK).
- Byte-identical to v1 (cmp): the observer plist, store_guard.py, shared-store.json, empty-survey.json, and the fixture (2bdd0326).
- The delta is exactly:
  - (1) seat-observer.json now binds messenger=/Users/rodbot/.local/share/zeo/messenger/bin/zmsg-remote, sha256 b68909f3…;
  - (2) preflight.py line 26 reads the provider path from seat-observer.json instead of the hard-coded zmsg (the sha check against the config's sha256 is unchanged);
  - (3) PLAN.md and manifest.json updated (previous_actual_probe recorded as BLOCKED with the label removed and the primary untouched, the reader owner message, the state).
CHECKED BY ME on the host:
- zmsg-remote is nlink 1, uid 501, mode 755, 20,325 bytes, sha256 b68909f3… (= the binding). So it passes the caller's checkExecutable (owned, single-link, not group- or world-writable, executable, at most 1 MiB).
- Source read: its `seats` verb is `get seats | out`, a pure HTTP GET to http://messenger.zeo.ac:7743/v1/seats (one tailnet-address retry only when the name doesn't resolve), printing the server's output and exiting with the server's exit. NO local /Volumes read, NO state written for seats (state_dir is used only by wake and notify), and curl and jq are both /usr/bin, inside the caller's fixed PATH.
- Under the caller's EXACT minimal env (HOME, PATH=/usr/bin:/bin:/usr/sbin:/sbin, ZMAIL_INSTANCE): exit 0, 24 rows, 580 bytes, output sha256 0b8c3d2c…, byte-identical to local `zmsg seats` and to your MANUAL-REMOTE-READBACK.json. The strict TSV parser accepts it, as checked for v1.
NOTES:
- Interactive is not launchd: Phase A is still the proof. A LaunchAgent's network and MagicDNS should behave as interactive, but that's exactly what the probe measures.
- The inventory now depends on Messenger being reachable. Unreachable means a nonzero exit and a refused pass (fail closed), and the observer records the failure gap. Name that dependency in the acceptance notes.
- The caller's 10 s bound overrides the script's own 30 s --max-time, so it's bounded.
Verdict: DELTA APPROVE for interim-v2-remote at 5f6eed67: run Phase A (disposable) as approved; Phase B only on an actual Phase A PASS, under v1's approved steps and boundaries.
