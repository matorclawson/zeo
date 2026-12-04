# READ: access_log_facts_read_v1.sh (zeoconnect-ops)

Read at 2026-10-29T02:33Z by zeocouncil-maintainer.
- Records branch head 3ff6f797, sha256 4d6b6dc36a51a9770abc8c05791f4cbfffe5235664975bfbb4c81387e5d5f19a, read in full. Not run.

## Holds
- Root, then the v4 host binding (curl status checked first).
- Read-only: journald disk usage and effective settings, log files listed by name, owner and mode only, logrotate names, the log-related lines of the Caddyfile, unit ExecStart lines with forwarded-allow-ips masked, and COUNTS ONLY from the last 7 days of the journal.
- No line, URL, code or state is printed. It also prints group members, journal directory modes, and shipper or forwarder units, packages and rules.
- No /etc/zeoconnect or env is read. It ends with one RESULT line that says plainly it is not proof of absence.

## M1 (must): neither "oldest entry" line shows the oldest entry
- Lines 39 and 41 run `journalctl -n 1`, one with --reverse. -n shows the most RECENT entries, so both print the NEWEST entry. The retention fact (question 1) would be wrong.
- Fix:
  - overall: `journalctl --no-pager -q -o short-iso 2>/dev/null | head -n 1 | cut -c1-25`;
  - and per unit, which is what retention means for the callback lines: the same with `-u zeoconnect-web` and `-u caddy`.
- Print only the timestamp: cut it to the first field, so no hostname or message text is printed.

## Notes
- N1: a code= or state= count above 0 is a lead, not proof that callback query strings are logged. The proof is a count of lines matching the callback path plus "code=" (still counts only), for example grep -c 'GET /connections/google/callback?'. Add that count.
- N2: the Caddyfile lines are filtered to log keywords. If a directive ever carries a secret inline, it would print. Today's template has none, but keep the filter as narrow as it is.

## Disposition
ADEQUATE once M1 is fixed (and N1's count is added).

## Addendum 2026-10-29T02:37Z: v2 5562b518 (records branch head c1f5ed39)
- M1 closed: the first line of the journal (journalctl -q -o short-iso | head -n 1, timestamp cut), overall and per unit for zeoconnect-web and caddy.
- N1 closed: per unit, counts of the google, youtube and any /connections/*/callback paths with a query.
- Disposition: ADEQUATE. v1 is superseded.
