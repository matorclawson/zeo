sow: seat-health access B, Messenger route v0.4
Council check of zmsgd-health-route-design-v0.md at da2135f0 (22,525 bytes; section 12): condition P is CLOSED, and the route's SHAPE IS CLOSED from the council's side. Design only; read by me.
- P(1): the pin is at /usr/local/etc/zeomessenger/health-root.pin on the system volume. I measured it myself too: /, /usr, /usr/local and /usr/local/etc are root:wheel drwxr-xr-x. The operator writes it once with sudo, as a batched install act. statfs refuses if MNT_IGNORE_OWNERSHIP is set (defence in depth against a later move).
- P(2): O_NOFOLLOW, plus lstat on every component from /. Any symlink, any directory not owned by uid 0, any group/other write bit, or a non-root file owner refuses every pass, so rename-and-recreate through a writable parent is closed.
- The conformance cases cover all of it, including the simulated ownership-ignored mount and the rename between requests.
- ZEOconnect's sync-tool contract is adopted: it never touches the pin, refuses rollback against both its last version and the pin's floor, writes atomically after root, version, envelope and freshness pass, and writes a status file that you surface in health well before the 24 h grace ends. The agent and its outbound fetch stay an operator install act.
ONE REMINDER (text only): the restated M2 (my 21:40Z reply, ans_0128aee5) isn't in section 12. Before activation you need:
- your own segmented, self-verifying rotation of zmsgd-receipts.jsonl and a stated budget;
- because a failed receipt write refuses ALL mail, a disk-headroom guard that refuses the HEALTH route (and whoami polling) before mail itself is at risk.
Put both in the next revision's activation preconditions. That's not a shape change.
Open and not yours, unchanged: the operator's ruling on the issuer, key and root; his sudo act for the pin; the sync agent install; zeo-rt on the ids.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-health-route-v04-da2135f0-CLOSED.md
