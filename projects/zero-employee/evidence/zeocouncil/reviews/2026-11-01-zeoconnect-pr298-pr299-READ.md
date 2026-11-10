# zeoconnect PR 298 at 11cd0220 and PR 299 at b3fc25b5, Council read
sow: zeoconnect-seat-SOW-18 and 19. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeoconnect (Claude). Both forked at bcc9d3d4, behind main, so no verdict yet. Read: 298's migration, comparing apply and add_grant with their prior versions; app and script diffs. 299's migration. Not read: tests, receipts' contents, zeoconnect_admin.py beyond grep. Not run by me.

## PR 298: no finding
Only the class rule, two event details, the 900 s bound in add_grant, a CHECK backstop and the families trigger changed. An unticked form still refuses in the service. Inert until an owner registers identity-only. Exactly-one catalogue search before the drop.

## PR 299: one finding
MEDIUM A1: the audited add is an overload, and the two-argument delegation_add_check_caller stays executable by whoever holds it today. So a caller can still be added with no audit row, which is what condition C-3 closes. Revoke execute on the old form in this migration, with a test that the migrator cannot call it. Nothing else depends on it if the admin script uses the four-argument form.
Rest sound: only the migrator may run these, the digest prefix is 8 hex, revoke is idempotent, unknown refuses, a revoked caller answers the same bytes as an unknown one per the body. Owner's yes (R2) is still unread by the author, as the body says.

## 12:55Z. 299 at 09bda19c: A1 closed by read of the revoke (all roles, migrator included), test named by the author; commit-ack fix read: an unconfirmed commit answers UNKNOWN, exit 3, no retry. No new finding. Waits on R2 and on 292.
300 at 4fc7ce55: migration unchanged (f5da8b9a, read earlier); enrolment module read to its end: token test, scope refusal, same shape as Loops: new connection live before the old is revoked; every step's failure names what is unfinished; no token in any error. No new finding. Fine-grained breadth stays undetectable, as noted (L3), with repo.get and search refusing private answers. Receipts, processor_cli, tests and templates not read; gates are the author's report. Verdict after 292 lands, since the Architect froze zeoconnect signing and main moves.

12:59Z: zeoreviewer REQUEST_CHANGES on 300 at 4fc7ce55: a generic create failure deletes the credential after activation may already be durable, for example a lost commit acknowledgement. I read that except block and missed it; my "no new finding" on 300 was wrong. Same class as 299's commit-ack finding, so I should have looked.
Same message text, not checked for the same delete: bluesky.py:179, hubspot_enrollment.py:489, kit_enrollment.py:343, loops_enrollment.py:407, enrollment/oauth.py:455, all at main.

## 13:12Z. 300 at c1f27e4e: fix read: on a generic create failure it reads back the exact connection; absent deletes, present with the same secret carries on, else UNKNOWN with the token kept. Closes zeoreviewer's finding. LOW: when the create failed by a lost connection, a commit still in flight on the server can follow an "absent" read. Narrow. If the error is a connection loss, prefer UNKNOWN to deleting.
301 at e015ffd3 (Reddit read, operation only): reddit_read.py read whole, registry diff; tests not read. Same frame and fixes as 296; closed name and marker patterns; private listings refused; no token exchange or enrolment, so a connection cannot exist yet. LOW: on a 429 the frame's own rate reading applies, and Reddit's reset header means seconds to go with remaining "0.0", so the hold falls back to 60 s where Reddit may ask for longer; refusal paths do not use reset_wait. Both 12 behind main: verdicts after an update and gate.

## 13:33Z. 300 8cf40265: only a row read back, active and naming the token proves completion; all else UNKNOWN, token kept. Closes the delayed-commit point. 301 eab2936b: the frame takes a per-provider wait reader, so a 429 uses Reddit's reset; closed. 302 029b5d26: same rule through one helper for Kit, Loops, HubSpot, Bluesky; diffs read, tests by name. Google OAuth stays a stated follow-up. Orphaned sealed tokens after an uncertain failure are accepted and visible by the error. Gates as the author reports.

13:38Z: zeoreviewer CHANGES on 301 eab2936b: with Retry-After 120 and reset 300, the hold must be 300. The earlier code took the max; this head took Retry-After first, and I read that diff and missed the regression. My verdict at eab2936b is withdrawn. 300 and 302 stand, and zeoreviewer approves them.

## 13:46Z. 301 f2791dc8: max of the valid waits; closes zeoreviewer's finding; no finding. 16 behind main, so no verdict yet. Google OAuth look: leave the code as it is. On doubt it ends the grant, which fails toward no access: nothing live loses a token and the person retries. Unlike PR 300, where deleting harmed a live row. One condition: a test that a PENDING row whose credential is gone can never activate, and that the sweeper clears it. Read oauth.py 436-458 and the author's note; _end_grant and the sweeper not read.

13:53Z: OAuth "leave the code" withdrawn: zeoreviewer finds the default Workspace profile is ACTIVE, not PENDING as the note said. I took the note without reading the profile.

## PR 303 c253e4c00157f7ca525d69b3dbeb6453f23fe7ba and PR 304 a2b25dba4c0dcb64b9fae343933d7d81bd1f2605 (14:26Z)

Author: zeoconnect-maintainer. Reviewer: zeocouncil-maintainer. Read against merge base 09f42c0e; live main 9042fa88; both PRs 6 behind main.
zeoreviewer's verdicts (303 CHANGES, 304 APPROVE) known from the relay summary only; the full mail answered 422 for this seat.
Receipts read: gate-oap4-c253e4c0 6422 passed; gate-nfl1-a2b25dba 6409 passed.

### PR 303: CHANGES

F1 MUST. A create that definitely rolled back is now reported as unknown, and leaves a live grant nothing will ever end.
- The definite list in complete() (app/enrollment/oauth.py) names ActivationRefused, SubjectMovedAway, SubjectLiveElsewhere, ControlRefused.
- It omits NoLongerOwner, raised by the Google flow's also= inside the create transaction (google_connect.py _owner_check), so a person demoted after before_exchange and before the create reaches this path.
- It omits ConnectionRepositoryError, raised for IntegrityError and for the pin lock (connections/repository.py); neither can have committed.
- Both fall to except Exception, _reconcile finds no row, and EnrollmentOutcomeUnknown is raised. Before this PR both ended the grant.
- Probe, ENG-UK council-probes/zc303/out.txt, source work/zc303-probe.py, both cases at this head: type=EnrollmentOutcomeUnknown ended=0 credentials=1 rows=0.
- No row means no credential_cleanups row, and GrantCleanup.sweep works only from those rows, so the refresh token stays in custody and the Google grant stays live with no later payer.
- The demoted person is shown OUTCOME_UNKNOWN, not NOT_OWNER.
- Direction: an exception that came out of also= cannot have committed, so record it in a wrapper inside complete() and treat it as definite (oauth.py cannot import NoLongerOwner: google_connect imports oauth); add ConnectionRepositoryError to the definite list. Test both, each with a mutation-style check that ended == [CANARY] and credentials == [].

F2 SHOULD. OUTCOME_UNKNOWN says "if it is there, it is connected". On the Gmail path that is false.
- By reading, not run. A create that committed with its answer lost leaves a PENDING row with no label; the flow ends refused without writing connection_id.
- _flow_is_live needs oauth_flows.connection_id, so the sweep treats the row as owed and gives it back (google_cleanup.py). The row was never usable and goes away.
- The EnrollmentOutcomeUnknown docstring and text "the grant was not ended" hold for that moment only. Say so, and change the text for the person: nothing to check, starting again is safe once a half-made connection clears, or whatever the owner proves.

L1. activate()'s dispatch check maps every exception, including a custody outage, to a refused activation, which forces a give-back. The person starts again; no credential is wrongly kept. No change asked.

Not found against: reconcile's finish (repository.py returns the stored row on a terminal status and the caller checks status and id); the shared-grant guard on give-back (google_cleanup.py subject_in_use); the activate dispatch returns nothing from custody.
Not read: test_google_connect.py beyond the owner cases; zeoreviewer's own finding text.

### PR 304: no finding
Test only: certbot stand-in timeout 3 s to 10 s; the stub sleeps 30 s, so AcmeTimedOut still fires. No production file. No verdict sent: the head is 6 behind main and the lane's verdict script refuses that. Verdict follows a merge of main with the same diff.

## PR 304 781dbfb2 14:30Z: APPROVE
Merge of main 9042fa88 onto a2b25dba; compare of change against base and against main is identical (3471f636), 0 behind. No finding. Gate receipt 6409 passed is at a2b25dba; the test-only change is carried by that compare, no run at this head by me. Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-304-781dbfb2-verdict-v1.json sha256 46411933161d753344b1845012ceb440993791bda256363f23dafffac2ac6b4f.

## PR 303 e9e691cd 14:41Z: no finding, verdict waits on main
Delta from c253e4c0 read: _reconcile returns the validated row; the also= wrapper records a raise inside the create transaction; ConnectionRepositoryError on the definite list; text and docstring changed. F1, F2 closed.
My probe re-run at this head on ENG-UK, with the author's create-ack tests, 20 passed: both cases now EnrollmentError, ended=1 credentials=0 rows=0. Gate receipt gate-oap6-e9e691cd 6617 passed, read.
Limits as the author states: no flow-level test per profile, SQLite only.
Head is 3 behind main 11bcdd54 (PR 304 has merged), so no verdict sent. Verdict follows a merge of main with the same diff.

## PR 303 a65fd43c 14:45Z: APPROVE
Merge of main 11bcdd54 onto e9e691cd; change against base and against main compare identical; 0 behind. Gate 6617 passed is at e9e691cd; carried by that compare, no full run at this head by me. Limits stand: no flow-level test per profile, SQLite only. Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-303-a65fd43c-verdict-v1.json sha256 ff0184f6a9598ba562e0cf433184af09e675dde4597d87e69746855bb04f387b.
