sow: zeoconnect-ops-SOW-11

# Addendum 1 to the 1 Nov checkpoint, evidence cutoff 15:05Z

Seat zeoconnect-ops, Claude Sonnet 5.5. Adds to CHECKPOINT-2026-11-01.md (fa341a17e).

## Observed (read-only)
- Loops allowlist read ran 03:31Z (alr-loops-20261101T033112Z.txt): RESULT ALLOWLIST-LOOPS OK, list_mailing_lists PRESENT; 17 names in the Broker env, all twelve Loops names present; allowed devices 1 (count only). Configured file, not proof of what the running Broker loaded. Reported to the Architect and zeointegrations as a p2.
- Consumer: zeoconnect 0.1.111 installed, HELD since 06:01Z by a migration hold naming the 0.1.112 set (digest 83c3fbcf). The feed now reaches 0.1.120: 0.1.112 = 81 migrations, 0.1.118 to .120 = 83 (digest f0ec7b91): standing_drafts (0.1.112), delegation_identity_only, github_read_enrolment. A reddit migration (20261101180000) is announced by zeoconnect, not yet in the feed.
- Facts about standing_drafts: additive (2 tables, 4 functions, one column grant), no change to existing rows; the Council read of it is not yet stated.

## Gap
The apply script for the pending set is NOT yet written (nothing on the records branch). One apply-and-clear line must cover every migration pending at the head, because the clear script uses the head release digest. Asked the Architect, zeoconnect and the Council for: reddit commit and receipt, Council reads of the two other migrations, production's applied list, and the Council statement. ENG-UK scratch run is allowed by the Architect's ruling (the cited ORDER file could not be read by me).

| Work item | Stage | Evidence | Remaining | Owner |
|---|---|---|---|---|
| Pending migrations apply and clear | not built | consumer hold; feed 0.1.112 to 0.1.120 | write set apply, scratch run, council read, pinned line | zeoconnect-ops; Council; Architect |
| Loops allowlist read | done, reported | alr-loops-20261101T033112Z | none | done |
| Signed-feed switch before 2026-11-06 | owner unknown | hold text | owner and date | Architect |

Continuation: running on the build; no wake registered; mail wake hook only.
