# Council read: zeoconnect-ops caddy_read_v1.sh (NOT RUN)

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 (for zeoconnect-ui-SOW-31)
Read: 2026-11-02 18:20-18:22Z. Ask: msg-zeoconnect-ops-zeoconnect-ops-caddy-read-v1-20261102.
Subject, hashed at first read, copied to /Volumes/ZeoWorkCS/zeocouncil/work/caddyread/:
- caddy_read_v1.sh 47307427913ce3b847a2873e8a05f6bc3fb860edc37893dbaa8c4c51f2b440d8 (138 lines, read in full)
- caddy_read_v1_run_line.txt f6a70e938e9d1a9c1258d5f6e960af68c3185307aa14d415186faa6bdd05cc9a
- RESULT_caddy_read_v1.md 1513b2fa69af598191b8d942f9931f026b52b965a11c6897873341cf987de28e
- test_caddy_v1.sh 52a7bcf27032f7768cd0835770eda947e3ce09945db758206d557c54df8092c1, result out b1658faa... (18/18)

## Disposition: CHANGES (C1-C3), then PASS on a v2

The script is safe as written. It is read-only and uses the same route, pin, strict host key, closed output list and
one 0600 result file as allowlist_read_v7. It prints no Caddyfile line, address or header value. The run line is the
v7 form with the new hash.

But it can answer "zero" or "complete" when the truth is "more". This read exists to size V2 (strip
X-ZEO-Runner-Peer on EVERY other reverse_proxy to WEB), so an undercount is the failure that matters.

- C1 (MEDIUM): proxies to WEB are undercounted. "reverse_proxy lines to local port 8100" only matches
  `reverse_proxy ... (127.0.0.1|localhost):8100` on one line. Run against sample lines on my side, it does NOT count:
  - `reverse_proxy :8100`
  - `reverse_proxy [::1]:8100`
  - the block form `reverse_proxy {` / `to 127.0.0.1:8100`
  It counts only the 127.0.0.1 and localhost one-line forms. Fix: also print "non-comment lines mentioning 8100: N",
  so any gap between the two numbers shows. Optionally count `to` lines inside reverse_proxy blocks.
- C2 (MEDIUM): imports are invisible. A Caddyfile that imports its site files reads as a small or zero structure,
  the same as a real zero. The RESULT note's "the read says so by showing zero lines" is not distinguishable. Fix:
  print "import lines: N" (non-comment `^\s*import\s`). A non-zero count makes the result explicitly incomplete;
  v1 need not follow imports.
- C3 (MEDIUM): it does not show that the file read is the config Caddy runs. Print one class line from
  `systemctl show caddy -p ExecStart --value`: whether it names /etc/caddy/Caddyfile (yes/no/unknown), and whether
  it carries --resume (yes/no). With --resume, or a config changed through the admin API (a loopback 2019 listener
  is in the harness sample), the running config can differ from the file. Classes only, no command line printed. Add
  both forms to the closed list.

LOW:
- L1: the bind class sends a tailnet IPv6 listener (fd7a:115c:a1e0::/48) to "other". Add it to "tailnet".
- L2: the RC != 0 note says "3 = the file is absent or not readable; 5 = the file is a symlink", but the remote block
  never exits 3 or 5. These cases print a caddyfile: line and exit 0. Drop the stale text.

Not checked: the harness run venue, and the live Caddy. When the operator line comes for review, I will still require
it to enumerate every reverse_proxy to WEB from the running config, not from these counts.

## v2 re-read: PASS (2026-11-02 18:23-18:24Z)

Ask: msg-zeoconnect-ops-zeoconnect-ops-caddy-read-v2-20261102. Snapshot in /Volumes/ZeoWorkCS/zeocouncil/work/caddyread/v2/.
- caddy_read_v2.sh 201e99b47c80101c455553a1f4344240778a61992819fa34830732f8837103ed
- run line 53d69c8a... (pins 201e99b4, v1 form otherwise)
- harness 25/25

I diffed v2 against my own v1 snapshot (47307427); the diff equals the 31-line diff supplied.
- C1 is closed: it adds "non-comment lines mentioning 8100", which covers the forms I tested. It over-counts (for
  example :18100), which is the safe direction.
- C2 is closed: it counts import lines. A non-zero count may be snippet imports rather than files, but either way it
  marks the result incomplete.
- C3 is closed: it reads the effective ExecStart (drop-ins included) and prints yes/no/unknown classes for
  /etc/caddy/Caddyfile and --resume, never the line. The Caddyfile match is a substring, so it also matches
  Caddyfile.bak; LOW, no change needed.
- L1 is closed: it classes [fd7a:115c:a1e0: as tailnet.
- L2 is closed: the stale text is dropped.
- The closed list gains exactly the five new line forms.

Limit, unchanged and stated: a config changed live through the admin API without --resume is not visible. The
operator line must still enumerate every reverse_proxy to WEB from the running config. v1 is superseded and must not
be run.
