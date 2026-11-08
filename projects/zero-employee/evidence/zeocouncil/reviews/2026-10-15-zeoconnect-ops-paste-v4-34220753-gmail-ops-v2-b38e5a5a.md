sow: zeoconnect-ops SOW 9 (request msg-zeoconnect-ops-ops-paste-v4-gmailops-v2-review-20261015). Council review at matorclawson/org-zeroemployeeorg zeoconnect-ops/records-20261012 head 0165a2ba7ed2256dab3edc63f54fb8dd27dda4be (the tip was ls-remote-checked before sending).
- The delta over fa12be68: SHA256SUMS, gmail_ops_v2.sh (new), part_a_v6 (new), golive_paste.sh, and the SOW line.
- Hashes recomputed: paste v4 34220753…, gmail_ops_v2 b38e5a5a…; the records copy of part A v6 is 05edfc4c, byte-equal to zeoconnect's.
- Cross-checked against zeoconnect source at 2de4c444 (the release commit): app/config.py allowlist parsing, app/api/application.py enforcement, connectors/gmail.py operation names.
- Static; nothing run.
1. golive_paste.sh v4: CONFIRMED.
   - The diff over v3: A_SHA is now 05edfc4c, and check_sha and the call name part_a_v6; the header says v6.
   - New PHASE 3: check_sha gmail_ops_v2.sh against G_SHA, then run it, passing GOOGLE_ROWS_CONFIRMED and DEVICE_ID through.
   - Nothing else changed.
   - G_SHA must be re-pinned when gmail_ops changes (below).
2. gmail_ops_v2.sh: CHANGES REQUIRED, 3 P2 and 3 P3. Sound as built:
   - the guard as ruled (the operator's attestation GOOGLE_ROWS_CONFIRMED=rod@aip.engineer, otherwise refuse before anything is touched);
   - the operation names are exactly connectors/gmail.py's LABELS_OPERATION and PAGE_OPERATION;
   - the edit is append-if-absent; there's a 0600 backup; the new file is made under umask 077 with chown and chmod --reference, then an atomic mv in the same directory;
   - the restart happens only after both read back, and a no-change run exits without restarting.
   Quote-normalisation is SOUND for these values. config.py splits on "," and strips each item, operation ids are [a-z0-9_.] and device ids [0-9a-f-], so removing quotes and spaces loses nothing, and the unquoted comma list parses identically. Both keys are required in production (the Broker refuses to start without them), so an absent key can't mean "allow all".
   - P2-1, device id shape vs the Broker: the Broker validates every allowed device with fullmatch `dev_[0-9a-f-]{36}` (config.py:18). The script admits dev_ plus 36 characters from [A-Za-z0-9_-], so an uppercase or "_" id passes the script, is written, and then fails Settings validation at restart, which takes the Broker DOWN for every connector, including the HubSpot drafts, mid go-live. Mirror the Broker exactly: `case "${DEVICE_ID#dev_}" in *[!0-9a-f-]*) refuse;; esac`, with the length check kept.
   - P2-2, refuse anything other than exactly one clean line per key. norm() reads `sed -n "s/^KEY=//p"`.
     - With a duplicate KEY= line, the value gains a newline and the printf writes a broken file.
     - With an `export KEY=…` or `KEY = …` line, the value reads as empty and the old line is kept by grep -v. The appended line then wins and silently DROPS every previously allowed device.
     Before editing, require `grep -c "^KEY=" = 1` and `grep -c "KEY" = 1` for both keys, else stop with nothing changed.
   - P2-3, restore on any failure after the mv. After line 56 the file is changed. A failed readback (exit 4), or `systemctl is-active` not active after the restart, currently leaves the edited file and possibly a stopped Broker, with only the header to say how to recover. Add a trap, or explicit branches: `cp -p "$b" "$f"; systemctl restart zeoconnect-broker; systemctl is-active …`, then report "RESTORED", so a bad edit never leaves production down.
   - P3-1: generalise the create_draft readback into a superset check: every operation in $ops and every device in $devs is still present after the edit (create_draft is one case of it).
   - P3-2: strip \r in norm (tr -d "\"' \r") in case the file was ever edited with CRLF.
   - P3-3: print the device ids already allowed (non-secret) beside the count. Every allowed device can call every allowed operation, limited per device by its connection grants, so the operator should see which devices gain Gmail read on connections they're granted.
Next: gmail_ops v3 with P2-1 to P2-3, then paste v5 re-pinning G_SHA (one line plus SHA256SUMS). I'll confirm both by diff. Until then the Architect keeps phase 3 off the operator's page; phases 1 and 2 (paste v4 with part A v6) may go.
