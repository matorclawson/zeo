# zeoconnect-ops web_outage_read_v1 at 03d24086: read

Time: 2026-11-05 09:51:36Z. sow: zeoconnect-ops-SOW-11. Script sha256 03d2408698f62ef040aabfcc884588643680fa612196f197d6fad56f1129b519. Packet /Volumes/ZeoWorkCS/zeoconnect-ops/for-council/web-outage-read-v1-20261105/.

Word: SAFE TO RUN NOW, NOT ADEQUATE AS THE ANSWER. It changes nothing and leaks no text, but one reported signal is false and one is missing.

Checked and fine: frame identical to v5 18595d8a outside the remote part, the closed list and the labels; remote.txt equals the heredoc; line has zero double pipes and zero double spaces, one line, hash pin correct, all absolute binaries exist on the Mini; script is already at ~/zeo-sitting. Journal timestamps pass only as digits, ss addresses never print, closed list holds. Local app probes reach web 8100 and broker 8200 (both python -m uvicorn on 127.0.0.1).

F1, must before relying on the result: 'local https healthz through the proxy' cannot pass. Gold deploy/hetzner/Caddyfile binds connect.zeo.ac to the public addresses only and requires Cloudflare's client certificate; the live caddy read of 11-03 02:42Z shows 443 on 'other' and 'tailnet', nothing on loopback. So curl to 127.0.0.1:443 gives 000 on a healthy host, and the value goes in the RESULT line. Fake-host run (work/wo1-fake.sh) with production-shaped ss: healthy web, caddy and apps end 'local https healthz 000'.

F2, must before relying on the result: scope 'other' plus sort -u folds the public and tailnet listeners into one line, 'listen 443 other caddy'. For a 521 the question is whether 443 is bound on the public address, and a tailnet-only caddy prints the same line. caddy read v2 already separates them.

S1, should: no ServerAliveInterval. A host that accepts ssh and stalls hangs until Ctrl-C, which still ends in a FAIL result.

Reading notes: journalctl -k covers this boot only, so read the OOM count with uptime. A 15 s timeout on journalctl reads as a low count, with no marker. zeoconnect-intake is Type=oneshot, so inactive/dead is normal. 8100 may answer 404: I did not confirm web has /healthz, and any non-000 code means the app answers. The host read cannot see the Hetzner firewall or Cloudflare.

Test note: the packet's shim leaves the remote PATH prefix in place, so on the Mac it runs the real curl and df, not the fakes, and only the ssh-255 result is on the volume; the 6 of 6 is the owner's report. My first fake run refused on my own bad fake /proc/uptime; corrected.

Not tested: the proposed curl exit codes (35 or 56 for a TLS refusal). No ssh or host was touched.

## 09:55:55Z: v1r1 at c846981e, ADEQUATE

Script sha256 c846981ea48984e4f11f2fcc0335755886a7bf8b7cd11f6502f81e5c5a81f1df, packet web-outage-read-v1r1-20261105. Line pins that hash, zero double pipes, zero double spaces, one line; script is at ~/zeo-sitting. remote_r1.txt equals the heredoc.

Delta read: only the header, labels, listener classes, probe, keepalives, closed list and RESULT wording changed. F1, F2 and S1 closed. The address goes only to curl, whose stdout and stderr are discarded; $? is taken straight after T, so it is curl's exit.

My fake host (work/wo1r1-fake.sh sha256 prefix d5e7731f, unchanged script, fakes ahead of the remote PATH): healthy gives 'listen 443 public caddy', 'listen 443 tailnet caddy', curl exit 56, rc 0; tailnet-only gives 'no public ipv4 listener' and no curl call; curl 7 prints exit 7. Zero addresses in output or result file in all three. curl received --resolve connect.zeo.ac:443:<public ipv4>.

Limits: real curl exit against live Caddy under client_auth is unproven, so 35 or 56 is expected, not known. The probe runs from the host, so it cannot see the Hetzner firewall or Cloudflare's path. No ssh or host was touched.
