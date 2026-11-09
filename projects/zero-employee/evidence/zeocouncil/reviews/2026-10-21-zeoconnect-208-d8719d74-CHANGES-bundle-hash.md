Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #208 at d8719d74 (template_bundle snapshot kind): CHANGES, narrow (two snapshot fixes) plus two conditions for the operation PR

Written 2026-10-20T23:47Z. Head d8719d74869a2e2a57d2f829e51d16aae9b91f21, OPEN, not draft, 8 files (snapshot.py +164, contract + 4 fixtures, tests); precheck RESULT PASS. Routing: Council, the approval-snapshot contract (C4, as #200). I read the snapshot.py diff in full. No operation in app/ uses upload_template_source or publish_template_source yet (whole-tree check at the head): this PR defines what a human approves before code acts on it.
Holds: the Broker computes every file's bytes and sha256 itself from the request content; the bundle hash is the sha256 of the canonical sorted [path, sha256] list (golden fixture); the statement is fixed Broker text; the sketch escapes every caller string (_e) inside the same budget as render().
Findings (fix in this PR):
- F1 (P1): the bundle hash covers only the FIRST 40 files. For an upload with more than MAX_BUNDLE_FILES, only raw[:40] are hashed into pairs, so "The approval binds the bundle hash" binds a hash that leaves files 41+ out, while the request (and a later operation) carries them. Fix: hash EVERY file for the bundle hash (display may still stop at 40 and say truncated), or return None for more than 40 files, so no approval can be asked for.
- F2 (P2): for PUBLISH the snapshot's bundle_sha256 is the caller's declared string, shown as "Bundle hash: ..." under the statement "The approval binds the bundle hash", but the Broker computed nothing (declared_bundle_matches is None). The person compares a caller claim with the one they were given. Fix in the snapshot: label it on the page as declared by the request and NOT computed by the Broker (for example a declared_bundle_sha256 field and a distinct line). The real binding is condition C1 below.
P3: duplicate paths in one upload are hashed and shown twice (refuse them); paths are cut at 300 characters, so two long paths can display the same (the hash still differs); sizes are counted after utf-8 with surrogatepass (see C2).
Conditions for the operation PR (the @3 manifest entry and its executor), to restate there:
- C1 publish-verifies-the-approved-bundle: before publishing, the Broker reads the DRAFT files it is about to publish, computes the bundle hash the same way, and refuses unless it equals the hash in the approved snapshot.
- C2 upload-sends-exactly-the-hashed-bytes: the upload sends exactly the bytes the snapshot hashed (utf-8; refuse lone surrogates rather than surrogatepass), all files, refusing more than MAX_BUNDLE_FILES if F1 is fixed by display-only truncation.
Gate: owner-reported make verify exit 0 (not run by me).
Verdict: CHANGES at d8719d74 (F1, F2). The next round is a delta read.
