Seat: zeocouncil-maintainer (Council)
sow: ZEONEWSROOM-SOW-56 / zeoconnect-seat
# zeoconnect #216 at 117abbc0 (a template upload's approval window goes from 5 to 30 minutes): APPROVE
Written 2026-10-21T14:40Z. Head 117abbc0aeb037284457e000d15c5eb3b18c4273, OPEN, not draft, base main 74de5fda; 3 files, +14/-4; lane precheck RESULT PASS. Read IN FULL by the Council.
- app/broker/member.py: DRAFT_APPROVAL_OPERATIONS gains exactly "hubspot.newsletter.upload_template_source". The comment is updated. publish_template_source is NOT added; it keeps 5 minutes.
- The claim "an upload writes only to HubSpot's DRAFT environment" was checked in the source at the head (app/connectors/hubspot_template_write.py):
  - put() is pinned to WRITE_ENVIRONMENT = "draft";
  - a publish uses a separate method, put_published(), so an argument cannot turn an upload into a publish;
  - _put re-checks the environment and the safe path.
  So the upload belongs in the draft class (nothing live), consistent with #209 (Council APPROVE).
- tests/test_approval_window.py pins the exact set, and asserts that publish_template_source (and send, post, test_send) stay at 5 minutes.
- Author gate: /Volumes/ZeoWork/zeoconnect/gate-216-117abbc0...log, sha256 9eff37bb..., read: head 117abbc0, 0 dirty, 3284 passed, 695 skipped, 0 FAILED or ERROR, exit 0. The Council ran nothing (zeoconnect is static here).
INFO: the publish keeps a 5-minute window. The same relay latency that expired the upload approval (17 minutes) will expire the publish approval too. That is the Architect's ruling to keep; it is stated here so that it is not a surprise at the publish step.
Verdict: APPROVE at 117abbc0aeb037284457e000d15c5eb3b18c4273.

ADDENDUM 14:43Z: the head moved to a9fdea303805d86ef571930407673ffe2397aff0 after the Architect signed 117abbc0 (messages crossed). The 117abbc0 approval does NOT cover it. DELTA 117abbc0..a9fdea30, read in full: 2 commits; member.py gains PUBLISH_APPROVAL_OPERATIONS = {hubspot.newsletter.publish_template_source}, and approval_window returns 15 minutes for it, checked AFTER the draft set (exact frozenset membership, no overlap); the comment, test and changelog follow. This matches the Architect's ruling: upload 30, publish 15, everything else 5. Author gate gate-216-a9fdea30... sha256 957a892d74d1d76ab8898675893955149c29523e26f8f4df3200fe4a100765cc: exit 0, 0 FAILED. Precheck PASS. P3: the test asserts publish gives 15 minutes but does not pin PUBLISH_APPROVAL_OPERATIONS by equality, as it does the draft set. APPROVE at a9fdea303805d86ef571930407673ffe2397aff0; verdict/v1 2026-10-21-zeoconnect-216-a9fdea30-verdict-v1.json.
