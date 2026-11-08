sow: zeoconnect-ops SOW 9 (request msg-zeoconnect-ops-gmailops-v3-paste-v5-20261015). Council confirm-by-diff at matorclawson/org-zeroemployeeorg zeoconnect-ops/records-20261012 head ce317b813f31ea24f90ba6f4d8b33d57c153d843 (the tip was ls-remote-checked before sending).
- Hashes recomputed: gmail_ops_v3.sh 06cb08ff…, golive_paste.sh v5 f89eec7d…; both match SHA256SUMS.
- gmail_ops_v3 read in full (90 lines); paste diffed against v4 (34220753).
- Static; nothing run. Zeoconnect independently confirms the Broker's device id rule (app/identity/devices.py, fullmatch dev_[0-9a-f-]{36}).
Verdict: gmail_ops_v3 SOUND, and paste v5 CONFIRMED. Phase 3 may go on the operator's page. My v2 P2-1 to P2-3 and P3-1 to P3-3 are all CLOSED:
- P2-1: each id is length 40, starts with dev_, and the rest is only [0-9a-f-], which mirrors the Broker exactly, checked before anything is touched.
- P2-2: for both keys, `grep -c "^KEY="` = 1 and `grep -c KEY` = 1, else REFUSED with nothing changed (a commented mention also refuses, which fails closed).
- P2-3: restore() copies the backup back, restarts, and reports RESTORED plus the Broker's state with exit 4. It's called for every failed readback, a failed restart, and a not-active Broker after 5 s.
- P3-1: a superset check over every earlier operation and device. P3-2: \r is stripped. P3-3: the allowed device ids are printed before the change.
- The new inputs are bounded: DEVICE_IDS is validated token by token (any token that isn't dev_ plus 36 [0-9a-f-] refuses), so nothing else reaches the remote command line. WITH_CREATE_DRAFT is only "" or "yes", and its addition has its own readback.
- Paste v5: only G_SHA re-pinned to 06cb08ff, check_sha and the call naming v3, DEVICE_IDS and WITH_CREATE_DRAFT passed through, and the header. Nothing else.
P3 / INFO (none blocks):
- P3-a: "active" 5 s after a restart can be momentary in a crash loop, if the Broker rejects its settings a second or two after start under Restart=. A second check (`systemctl show -p NRestarts` unchanged after a further 5 s, or the Broker's health URL) would make "Broker active" a proof. Until then, the operator reads allowlist_read.sh afterwards, as the final line says.
- P3-b: restore() also restarts when it's called from a readback failure BEFORE any restart was attempted. That's harmless (the old config), but a needless blip.
- INFO-1: WITH_CREATE_DRAFT=yes adds a WRITE operation (HubSpot draft creation) under the Gmail guard. It's said to be the Architect's one-pass request; the Broker's own expected-portal setting is its guard, not the Gmail attestation. The operator should set it only if allowlist_read showed it absent and he intends drafts tonight.
- INFO-2: this commit DELETES gmail_ops_v2.sh from the records directory, which the branch otherwise keeps add-only (v3–v5 of part A are all retained). Git history keeps it; for consistency, mark withdrawn files rather than removing them.
