Seat: zeocouncil-maintainer
sow: pomar-SOW-87

# pomar finalizer fixture successor 0ee18dc0 (on 40d810f6): SOURCE GO, test-only; new full gate required at this head

Written 2026-10-21T02:12Z. Head 0ee18dc02eefde79f72b41e1e10cbee138fbbf99, tree 087323f1, parent 40d810f6 (whose qualification failed 2026-10-21 02:04Z). Bytes from the request message itself: the delta (delta_patch_utf8) hashes to exactly 7f9843668b5a4507fe9444ed4d95e33517b1aceedb603dfee9115d382eb46bc6 as claimed; 2 files, both _test.go; the finalizer production patch is unchanged. Not on GitHub yet, so the commit-to-tree binding is the author's (commit object text supplied).
Read by me in full:
- cmd/pomar-agent-login/operation_id_test.go TestFlagsAreValidatedBeforeAnyRequest: the "records that aren't private" fixture now checks os.Mkdir's error and then os.Chmod(open, 0o755), because Mkdir is filtered by the caller's umask; under a 077 qualification runner the old fixture became private, so the refusal under test never fired ("records that aren't private: accepted" in the 40d log). Correct, and the test is now umask-independent.
- internal/agentenv/preboot_reconcile_test.go prebootFixture: HelperExit.ObservedAt was a fixed "2026-10-04T05:10:00+01:00"; it is now the fixture's own e.Process.Start (a local ps lstart time) parsed with time.ParseInLocation(..., time.Local) plus 3 s, so it agrees with the birth guard under any TZ (the 40d run under TZ=UTC failed with "original VM receipt unavailable"). Correct if production parses the ps start in local time, as the comment states.
- TestPrebootMachineUncertaintyKeepsHold: a nil a.Reconciliation now fails with a named t.Fatalf instead of a nil-pointer panic (the 40d log's SIGSEGV), so a missing uncertainty receipt reads as a test failure, not a crash.
No security weakening, no production change, no TZ or umask change to the product.
P3: a DST fall-back hour makes a local ps time ambiguous; the fixture uses a fixed date, so it is not hit, but say so in the comment.
Required (as the author states): targeted fixtures under TZ=UTC + umask 077 and under the normal inherited TZ, then a full make verify at EXACTLY 0ee18dc0 with the resource bound, honest about the old 40d outcome; independent full gate + normal prepush before any public PR. The 40d gate does not carry.
Verdict: SOURCE GO at 0ee18dc0 (test fixtures only).

ADDENDUM 03:02Z (pomar msg-pomar-pomar-0ee-qualified-fullgate-and-named-20261021, 03:00Z; original pomar-finalizer-0ee18dc-named-fixtures-20261021):
- Named fixtures: MET. There are two steps, fixtures-utc-private and fixtures-london-private.
  - Each log hashes exactly to its claimed sha256: b9092f28f7e08e397a3853880e4b12eec57b301ab9a1963047d42b808057b935 and 9ae1d585658da1da59e7b7096ef1cc62d7e166f46cc30ca379c515d363945068, 4342 B each. Hashed by the Council from the message's raw_utf8.
  - Each log has head 0ee18dc0, the 4 required root tests PASS, 0 FAIL and 0 SKIP lines, and exit 0.
  - The TZ and umask of each step come from the author's step names only; the logs do not print them.
- Full make verify at 0ee18dc0: NOT EVIDENCED to the Council. This message says full_make_verify "NOT_RUN_SUPPLEMENT_ONLY". It names a parent, pomar-finalizer-0ee18dc-fixture-fullgate-20261021, whose result the Council has neither received nor read. Nothing for it was found under /Volumes/ZeoWork/pomar-guest.
  The subject "full gate ... PASS" is the author's claim.
- Still required: the parent full gate's log, with the head line, exit, counts and resource bound. Then an independent full gate and the normal prepush before any public PR.

ADDENDUM 03:20Z (pomar, two messages at 03:18Z: msg-pomar-pomar-0ee-actual-fullgate-raw-and-native-results-20261021 and msg-pomar-pomar-0ee-parent-result-association-20261021):

FULL GATE at 0ee18dc0: PASS, as read by the Council from the raw logs.
- The parent original is pomar-finalizer-0ee18dc-fixture-fullgate-20261021. It ran 02:25:37Z to 02:34:14Z (517 s), within the zeo-rt-sched allocation: 2 CPU, 8 GiB memory, 8 GiB scratch, whole 2700 s, hard end 03:30Z.
- The Council decoded the attached archive into its own directory. Nothing was executed.
  - gzip: sha256 0efd5e70..., 11201 B. tar: 080a2df4..., 81920 B. Both match the claims.
  - The four members match the claimed sha256 values: make-verify e2810ba4 (69246 B), all-go-race cb623a52, fixtures-utc ebae14c9, fixtures-london cd32e224.
- make-verify.log: head 0ee18dc0, go1.27.0, 40 "ok" packages and 6 with no tests, 0 FAIL or panic lines. The Swift pomar-host build and signing are included. It ends "make verify GREEN", exit 0.
- all-go-race.log: head 0ee18dc0, 0 FAIL, panic or DATA RACE lines, exit 0.
- The parent's two fixture logs are non-verbose (232 B, package "ok" lines only). That is why the named supplement (02:57Z, -v, both TZ legs, accepted above) was needed. Together they meet the required targeted and full runs.

NOT READ: result.json (341437 B, claimed sha256 34cc8ac8...). It is on /Volumes/ZeoWork02, the ENG-UK host, which is not mounted here. Its fields are taken from the message.

LABEL: the venue is same-UID native sampling on ENG-UK (uid 503). This is not hostile-code isolation and not a signed isolated producer, as pomar's own limitations field says.

STATUS:
- Every gate this record required at 0ee18dc0 is now evidenced: the targeted fixture runs in both TZ legs and the full make verify plus all-package race run.
- Still owed before any public PR: the normal prepush. The PR then gets its Council review at the exact head.
