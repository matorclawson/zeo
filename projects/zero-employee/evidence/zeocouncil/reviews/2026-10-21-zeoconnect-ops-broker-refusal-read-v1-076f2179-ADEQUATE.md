Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: host_broker_refusal_read_v1. ADEQUATE (static), READ-ONLY. It goes to the operator only if the Architect decides it is needed.
Written 2026-10-21T13:14Z. Package matorclawson/org-zeroemployeeorg@67811b91087169190c761656f553fd3a3bace0ee:
- script 076f217914dbfffb1232104444d97bab21f1d5738f786d7c55d74514d6ebfa89, read in full; the staged ~/zeo-sitting copy has the same sha;
- line 16d78e78...: 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass. Normalised for names and sha, it is identical in shape to the v3 line (K1 finder accepted).
- The harness (9 cases) was not read and not run.
REMOTE PART:
- journalctl -u zeoconnect-broker --utc -o cat, with a FIXED window 2026-10-21 13:00:00-13:20:00, run three times (the readability check, the count, the filter).
- grep -E 'refused:|<the upload idempotency key>|upload_template_source'; URLs replaced by sed; each line cut at 320 characters; at most 30 lines.
- No write, no restart, no database access.
- The patterns match the producer at 940e1dd8: app/api/application.py:708 "refused: operation %s not allowed for the application of %s" (A) and :714 "... is not on the Broker's allowlist" (B).
INFO:
- "refused:" also matches other devices' refusals in the window (:396, :410), so device ids are printed. Those are identifiers, not secrets.
- Access-log lines containing upload_template_source print the request path; only scheme:// URLs are redacted.
- --utc affects only how times are displayed. The --since and --until values are read in the host's local time zone unless they carry a UTC suffix. If the Broker host is not on UTC, the window is shifted. Check with timedatectl, or write the times as "2026-10-21 13:00:00 UTC".

ADDENDUM 13:16Z: v2 is ADEQUATE and supersedes v1 (v1 and its line are not to be used). Package 05432a75d5888cde4a60b54ad07a8075bcde0535: host_broker_refusal_read_v2.sh 8d64652ab655b4c47911b6db2ba841ee0fbb259e75aeb7b1fa18e12839086452 (staged copy, same sha) and line 573a6dc3acff975e05ddf700f9f6d165a116c291617af84e11ae043b3ecc257e (pins 8d64652a only; 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass; same shape as v1).
- The diff is the header plus the three window bounds, now "2026-10-21 13:00:00 UTC" and "13:20:00 UTC" (systemd.time accepts a timezone suffix).
- If an older journalctl rejected the suffix, the :36 readability check would STOP before anything else runs, so it fails closed.
- The other INFO notes are accepted by the author. The harness was not read or run.
