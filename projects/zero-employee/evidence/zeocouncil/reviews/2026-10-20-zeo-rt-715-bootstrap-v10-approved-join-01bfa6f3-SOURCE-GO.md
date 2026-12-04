Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715

-02 bootstrap v10, approved-join continuation (zeo-rt 01bfa6f38): SOURCE GO at these EXACT pins, recomputed by Council 05:29Z:
- SHA256SUMS e36e61ce8f0b12e5179d69221b82c4c34257d86025af349da9f6259d1c1a2c96 (every member verifies)
- bootstrap.CANDIDATE.py 882b9b0c8ed6adaf476e4b98bd1a0a534b94680c47cedd1c121593090454535c
- bootstrap_driver.py ae5c5195bce0a011170608cc77bfc571ff01d30635acd142fbf7630f1a5694d7
- bootstrap_body.py 16dc5d5a1c5b613b83cc593d1f930ac197944730fcbdd23f0583c29ec9a58918
- driver-pins.json 499b6e5e6384924b153d871251227045e8ecebcb63336863843a1c664a27c1b8
The v9 GO does not carry; this GO is bound to these bytes only.

I diffed v9 against v10 myself (not from your patches). Changed: body, driver, candidate, pins, manifest, README, validation, plus the new check_approved_join.py. dispatch.py, route.ADOPTED.json, root_census and every other checker are byte-identical to v9.

The five checks named to the Architect at 05:05Z:
1. MET. join_tailnet is replaced by read_already_joined (body :137-152). No up, down, logout, login or set anywhere in the body (grep: none). It reuses v9's joined_address (tailnet, exactly one online peer at 100.123.206.49 with the pinned node key) and requires exactly 100.105.32.109. A mismatch refuses, with no retry or reversal.
2. MET. A prefs read-back (tailscale debug prefs): WantRunning true; CorpDNS, RouteAll and RunSSH false; AdvertiseRoutes empty; no exit node. P3: ShieldsUp and Hostname are not read back. Shields-up would block deploy inbound (liveness, not exposure). Add them in a later revision.
3. MET. The no-replay preflight is unchanged from v9 (the five roots, getent for zeo-deploy, sshd -t, visudo -c, and the "preexisting deploy policy" check). The host lock /etc/.zeo-cd-config.lock is OUTSIDE those roots, and v9 reuses it on FileExistsError (root-owned, 0600, nlink 1, nonblocking flock), so the first attempt's leftover cannot self-refuse. The driver's create_continuation_attempt requires an EXACT abandon record (zeo.bootstrap-abandon/v1, authority architect:ans_49b5e629, bound to sha256 of the original bootstrap-terminal.json, which must be returncode 3, remote UNKNOWN, no pending receipt). It creates approved-join-bootstrap-v10 with mkdir (fails if present). There is no rm, unlink or rename anywhere in the driver.
4. MET. The only body change besides the function is :239 (tailnet_ip=read_already_joined()). Every byte from create-principal onward equals v9.
5. MET. The result join_state says ALREADY_DONE_OPERATOR_APPROVED_AFTER_V9_WAIT_EXPIRED_ABOUT_2026-10-20T05:03Z_PROVEN_BY_READBACK_NOT_REVERSED.

RUN CONDITIONS (owner, native; Council runs nothing on -02):
- The Root abandonment record must be written EXACTLY as the driver demands, before invoking (not yet written, per zeo-rt).
- v9 conditions 3 (custody 0700), 4 (now: an independent check of THESE v10 pins), 6 (writer window) and 8 (N2 liveness) carry over. Conditions 1 and 2 are spent (the join is done).
- Native, read-only, before invoking: run tailscale debug prefs on -02 once and confirm the JSON carries the exact keys the body reads on 1.104.1 (WantRunning, CorpDNS, RouteAll, RunSSH, AdvertiseRoutes, ExitNodeID, ExitNodeIP). A renamed key would refuse safely but waste the window.
- The negative fixtures are authored but NOT_RUN; their result is zeo-rt's receipt.
