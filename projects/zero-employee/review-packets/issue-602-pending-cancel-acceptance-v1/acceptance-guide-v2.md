**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** PR92 bounded implementation ACCEPTED; full restoration remains open

# PR92 acceptance and precise evidence correction

Both external reviewers accept the pending-cancellation implementation reviewed
at 94ee8896f19d81e9691aae36869a656e7424cd59, with no blocking code defect.
Their complete comments are preserved below. One nonblocking documentation
correction is implemented at 1f6589eb855e0de588eb3ecbadf877f73f20c0b6: the tests
inject error returns at hooks after successful storage operations. They do not
interrupt the process or force write, sync or link system calls to fail.
The complete corrected document and exact patch are included in this file.
Full verification exposed an existing launchd test-fixture defect: under this
shell's umask077, mkdir0755 created a safe0700 directory, so the unsafe-directory
test correctly observed admission and incorrectly failed. Before the fix, the
same test passed under022; a direct filesystem probe observed0700 under077.
The fixture now explicitly chmods0755 and asserts that mode before Install.
The launchd race suite passes under both masks. The full gate was rerun after
this correction. Both the failed first log and successful logs are appended.
No runtime behavior changed, and no new technical acceptance round is requested.
The final correction commit is supplied in the companion source manifest.
This guide supersedes the initial v1 draft, which preceded the fixture discovery.

The Operator merged PR92 on 2026-09-08 at 00:01:47Z, merge
39284d881a7ee2a71cbc7b84e6f90e64a6ea2c93. Its final head
5fcba6cfde4270df82ac367ac9263b5797ba47e5 integrates PR91 via 019d998,
adding the app console fixes from cd50216. The ten-file pending-cancellation
implementation is unchanged from the reviewed head; the final head and merge
have identical trees. All four required checks on that final head passed;
deep governance was SKIPPED. The separate Operator approval and successful merge
resolve the PR92 integration constraint recorded in SOW24 and the older packet.
They do not retroactively turn an issue review into a GitHub approving review.

This flat file retains the entire previously reviewed 652328-byte packet, then
appends all complete changed or additional source files from the PR91 integration
and these documentation/test corrections, plus the complete launchd package. A companion manifest points to exact byte
ranges for the complete CURRENT sources, each checked against Git objects.
Historical source sections are clearly separated from their current replacements.
Historical canaries remain evidence at 94ee8896. The new local full-gate log is
included at the end and applies to the final correction source tree identified
in the manifest. PR92 CI applies to 5fcba6c.

The second review's linked attachment returned HTTP 404 when fetched directly.
Its complete issue comment is preserved; no unseen attachment content is claimed.
The second reviewer describes O_EXCL append protection: the actual implementation
creates the temporary file exclusively, then publishes the event using an exclusive
hard link. The review is retained verbatim, with that mechanism qualified here.

Accepted scope: explicit pending permission revocation; same journal lock as
redemption; permanent old-ID and nonce fences; idempotent receipt and safe replay;
fresh target/workspace reservation reuse; preservation of active and unknown
processes. Cancellation does not stop execution or establish target vacancy.

Remaining restoration: post-activation recovery and retirement, the complete
process-crash and acknowledgement matrix, actual provider and transport evidence,
and controlled cutover/rollback including old readers refusing CANCELLED journals.
The same-UID API remains a cooperative operator boundary: a seat process can call
cancel-pending against another pending seat. It is not per-seat effect authority.
An ACTIVATED launch without a surviving child still retains its reservation.
No production actor or journal has been changed by this acceptance/correction.
The previous Claude authentication failure remains unresolved; the login-completion
question has no answer, and no failed authentication operation was retried.

Standing Operator Judge Dredd execution authority remains active. This receipt
closes the PR92 review response; it does not claim restored Master and Sparring.
