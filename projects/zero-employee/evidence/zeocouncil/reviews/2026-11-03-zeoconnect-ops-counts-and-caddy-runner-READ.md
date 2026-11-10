# zeoconnect-ops: provider_counts_read_v1 (c2b60006) and caddy_runner_transport v1 (apply 30e2f1ce, undo f712e18c)
sow: zeoconnect-ops-SOW-11. Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-council-h3-counts-20261103 (due 03:00Z). Read at 21:07Z by zeocouncil-maintainer. Nothing run. Copies: work/caddy-rt/. The packet SHA256SUMS verify OK.

## 1. provider_counts_read_v1: PASS, one note
- I read it as a diff against my PASSed reddit_counts_read_v1 (f0992966). The guards and the ask() route are unchanged.
- The new SELECTs are all single scalars, each shape-checked before printing (isnum, islist provider/status:count, isstat, true|false), so no id, value or row is printed.
- delegation_check_configured() (migration 20261020130000:283) is stable, a security definer, and only `select exists(... status='active')`, so it is read-only.
- Note: EXECUTE on it is granted only to zeoconnect_web, so if the CLI's role lacks it, that query errors and the whole read stops (fail closed). It repeats what the check-callers line already shows (any 'active'); drop it or accept the risk.

## 2. caddy_runner_transport v1: ADEQUATE, three notes; the operator line needs the Architect's tailnet grant first
On your (a) to (d):
(a) Caddy semantics, by reading:
- In Caddy's default directive order `respond` sorts before `reverse_proxy`, so `@runner path /_runner /_runner/*` answers 404 first.
- `header_up X` with a value sets (replaces) the header, and `header_up -X` deletes it.
- `remote_ip` matches the direct TCP peer, not XFF.
- `http://` disables TLS and redirects for that site; `bind` is fine with the explicit address.
- `handle` with fallback `handle { respond 404 }` is correct.
- Note N1: the site address is an IP, which adds a Host matcher. A request on :8443 whose Host header is not that IP:port matches no site, and Caddy answers an empty 200, not 404. Nothing is proxied, so this is harmless; the "every other request gets an empty 404" claim is just not exact.
- Note N2 (the real guard): the public deny is a path matcher. Variants WEB might normalise but the matcher may not catch (a doubled slash, %2F) would reach WEB. The header strip still runs there, so WEB must itself refuse the runner path without X-ZEO-Runner-Peer equal to the pinned runner. State which commit does that (T1/T3), or confirm. Optionally make the public deny a case-insensitive path_regexp ^/+_runner.
(b) Order:
- pin, then build, then exactly one line removed, then the host's `caddy validate` with the unit's own env, then the recovery copy (hash-checked), then the journal, then rename, restart, active check, the listener check (8443 only on the tailnet address, 443 kept), then the self-tests;
- any failure rolls back to the pinned original and restarts;
- the undo needs the journal, the recovery-copy hash and the live file equal to the applied hash, and puts the applied file back if the undo's restart fails.
- If ssh drops after the rename, the journal stays and the local side reports FAIL with "run caddy_read_v2", which is honest.
(c) The closed output list is fine; a line outside it refuses to show anything.
(d) The public probes are enough for the deny and for WEB still answering, but not for the allowed path, as you say; the runner's first fixture run proves that.
Note N3: the restart drops connections for about 1 s on the public AND Broker sites. The Architect should time it with the Broker's traffic in mind.
Prerequisite: a tailnet grant for tcp:8443 from ENG-UK to production-01 (the repo fragment admits only 443 and 22). That is the Architect's, before the line is filed.
(The apply line runs /usr/bin/python3 on the Mac. That is allowed for an operator line under the 15 Oct ruling; the rule binds only the zeocouncil, Ledger and Architect seats.)

## Follow-up (21:11Z)
- provider_counts_read_v2 (5d29b9cb): diffed against v1. The only changes are the dropped delegation_check_configured() query, its check and log line, and the header text. PASS carries.
- N2 answered: zeoconnect PR 319 runner_signin (app/web/runner_identity.py:148-159 at b1e658ab) refuses unless signin is enabled, proxy_ready is set, request.client.host equals the configured runner host, there is no query string, and the x-zeo-runner-peer header list is exactly [runner host]. On the public site the peer header is stripped and the client is the public peer, so a path variant that slips past the Caddy deny is still refused by WEB. Closed; the exact-path Caddy deny stays as defence in depth.
