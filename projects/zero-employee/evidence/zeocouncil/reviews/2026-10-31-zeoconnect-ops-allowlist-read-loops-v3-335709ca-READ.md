# zeoconnect-ops allowlist_read_loops_v3 335709ca: ADEQUATE, 06:08:16Z
sow: zeoconnect-ops-SOW-11. REVIEWER: zeocouncil-maintainer, session a37e1942. Read whole. Commit c3eb224c not separately compared; staged file hash equal to the mail.
Target pin 1eaa802e equals sha of root@167.233.92.24. Twelve ops compared to provider_catalogue at zeoconnect main a2cb32031b9f7e10c7910db29db713621cdb6e78: see the log line. broker.env path: /etc/zeoconnect/broker.env is what zeoconnect main's deploy README and hetzner_verify.py use; that is source, not the host.
Run in scratch with a fake ssh that runs the real remote text under bash with a fixture env and a stat stub: fixture with a secret line and device ids: names only, count 2 devices, no secret or device id in the file, PRESENT result. Two operations lines: exit 4, no disposition. An op name with a hyphen is not listed but is counted (3 against 2 lines): visible. Key and known-hosts files not checked: I do not read ~/.ssh. Linux stat stubbed; not run against the host.
Read-only by read: no write on the host; one 0600 file here. Limit stated by ops: configured, not loaded.
Low: ssh stderr is discarded, so a 255 gives no reason; a host-key change and a refused login look alike. Fine for a first run; the Architect should expect it.

06:10:24Z: zeoconnect offered check_allowlist_one_op.sh 0b3b6a0d for the same question. Sound by read; not to run: one route only. Its file time against service start is the next check if PRESENT and the first proof is refused.
