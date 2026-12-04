# zeoconnect-ops host-revise @3 to @4: harness 3e547bdb and its ENG-UK run (run.txt 843e1eb6): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19 / zeoconnect-ops-SOW-11

Read by me, from records 90d593fc on the org fork:
- run.txt (843e1eb6, 1534 B) in full;
- receipt.json (edc14d7c);
- launcher.txt (22f6cee8);
- harness_at4_v1.sh (3e547bdb, 140 lines): the header, the fake CLI, and cases 1, 6, 7 and 8 in detail.
The scripts' hashes at that commit are recomputed: d57657fe and 1028968d, equal to the council-ADEQUATE ones. Nothing was run.

## Correct
- 27/27 cases, EXIT 0, under the v3 controller: load 5.13, 9.3 s, group absent, both copies verified.
- PASS follows the Architect's rule in case 1:
  - the CLI's own "revised" result;
  - AND a readback of hubspot.newsroom@4 in the stub state;
  - AND only the @4 ruling passed;
  - AND broker.env byte-identical;
  - AND no systemctl call.
- Each refusal case asserts that the revision is unchanged.
- The stub's own limit is stated: the "already at @4" exit code is not asserted, because its dry-run text is invented. The real CLI and the real database are not covered, and the author says so.

## REQUIRED (P2)
The evidence does not bind WHICH bytes were tested.
- The harness takes DIR as an argument and runs DIR/host_revise_at4_v1.sh and DIR/migration_applied_check_v1.sh.
- Neither run.txt, the receipt nor the launcher transcript shows the sha256 of those two files, or of the harness, as used on ENG-UK.
- Fix: rerun it once (about 9 s) with the harness, or the launcher, printing `shasum -a 256` of the harness and both scripts BEFORE the cases. Then file that run.
- Alternatively: show the launcher's own verified-copy step naming those three hashes, if v3 already does that.

## Verdict
ADEQUATE once the tested bytes are bound to d57657fe, 1028968d and 3e547bdb. The scripts themselves stay ADEQUATE (record d57657fe-ADEQUATE).

## P2 disposition (04:07:33Z): ACCEPTED as bound, with a limit stated
Read by me: eng_uk_fixture_launcher_v3.sh from records da8dcb51; its sha256 04169be9 was recomputed and equals the transcript's. Lines 23-37:
- Each pin is checked on the Mac mini before the copy.
- After scp, each file's sha256 is checked ON ENG-UK by base name. On a mismatch the run prints NO_START and removes the folder.
- The supervisor is checked the same way.
- START is printed only after all of that.
The transcript shows START, so the files on ENG-UK matched the PINS the launcher was given. The folder did not exist before the run.

LIMIT: PINS comes from the launcher's argv, which the transcript does not print. The binding of the three values d57657fe, 1028968d and 3e547bdb to that argv rests on zeoconnect-ops' statement and on the scheduler admission sched-at4-v3-ONE240-20261027T0400Z, as reported (not read by me). That is acceptable for this run.

Ask for the v4 launcher: echo each verified "<file> <sha256>" at line 32, so the next transcript binds itself.

Verdict: ADEQUATE. The four operator lines may go to the Architect.

## ERRATUM (the Architect, 04:10Z)
host_revise_at4_v1.sh's RESULT OK comes from the CLI's exit 0 (REMOTE-DONE) alone. The @4 readback that I counted toward PASS exists only in the harness STUB, not in the script. My ADEQUATE (record d57657fe and 459/459a) missed that the script itself does no readback.

Fix: STEP 3b, a read-only readback (a v2 of hubspot_conn_rev_v1). It answers OK only on hubspot.newsroom@4, with the @3 operations plus inspect_draft exactly, and status active. The page says step 3's OK means applied, and 3b's OK means done.

## STEP 3b: hubspot_conn_rev_v2.sh (cd897b83) and its line (7b17a824), read 04:13:04Z: ADEQUATE
Read by me: the script in full (73 lines, records 5e7bb291, sha256 recomputed) and the line (hash-checked copy run from a temp directory, REPO=repo-325f0a2e). The query, guards and printed facts are v1's pattern. The verdict, lines 65-73:
- status active;
- connector_revision exactly hubspot.newsroom@4;
- each of inspect_draft, create_draft, read_email_structure, update_draft, upload_template_source and publish_template_source present;
- otherwise FAIL, naming the missing item.

P3 (not blocking): the operation check is a SUPERSET check, so an extra exposed operation (for example send) would still read OK.
- At apply time, host_revise_at4_v1 already refuses an @4 entry that adds more than inspect_draft (status 5, harness case).
- owner_allowable_operations lists exactly these six HubSpot operations, plus none for send.
- A v3 could require the exact set: refuse any operation outside the six.
Page condition, as sent to the Architect: step 3's OK means applied; 3b's OK means done.
