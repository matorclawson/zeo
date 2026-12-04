Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17 / ZEONEWSROOM-SOW-56

# zeoconnect #209 at c4bba2d5 (template upload + publish): APPROVE with one post-deploy liveness condition

Written 2026-10-21T00:20Z. Head c4bba2d5772aad8abe183402f04363d3f3bccd6d, OPEN, not draft, 0 behind main (main merged: e2036491, which brings #208, #207 and #210); precheck RESULT PASS. Delta from ed1d6874 (2026-10-21-zeoconnect-209-ed1d6874-CHANGES-narrow.md) read by me file by file:
- N1 MET: main merged; test_the_digest_equals_the_approval_snapshots_bundle_hash cross-checks bundle_digest against #208's snapshot.bundle_hash; make verify at this head: log /Volumes/ZeoWork/zeo-evidence/zeonewsroom/template-write-make-verify-3.log (sha256 7f2ccefb279db4b1dc893c4e271282d4591cee635790001f59e6aad38251c9e8), first line "head: c4bba2d5...", 3161 passed (owner's run).
- written recorded on the AMBIGUOUS path (a TemplateWriteFailed cause records {"outcome":"unknown", "written": [...]}), with a test for a lost reply.
- _SEGMENT.fullmatch (a trailing newline no longer passes), with a "segment full match" mutant.
- Byte-exact round trip: "﻿café..., 日本, CRLF" content travels as exact UTF-8 and reads back unchanged; mutants for the sent-bytes codec (utf-16), the read codec (latin-1 and utf-8-sig, which drops the BOM), the read environment (published instead of draft), the digest separators and the written record. Mutation log /Volumes/ZeoWork/zeo-evidence/zeonewsroom/template-write-mutation-3.log (sha256 c90838afb8ef1c85c6aa3133b4fbcbab5e32cff43b316340991ecef58bd04c88): "head: c4bba2d5...", 67 mutants, 0 survived, 0 errors.
Carried from the earlier rounds: C1 (publish recomputes the approved bundle from draft before any write and PUTs the very bytes it hashed) and C2 (upload sends exactly the hashed bytes) MET; publish needs its own approval; draft and published environments are constants; host pinned; a partial live publish is AMBIGUOUS. The publish exception per the Architect's ruling (template files only, never an email, one approval per publish). Production still needs the owner's @2 to @3 manifest entry, and publish's owner-allowable row comes in a later migration.
Condition (sidecar, post_deploy): first-live-draft-readback-matches (HubSpot may alter draft bytes, which would make every publish refuse; safe but dead).
Follow-ups kept (P3): pre-call custody failures reported AMBIGUOUS; no total deadline on the PUT loop; upload FAILED_SAFE after a partial draft write (documented draft-only); the preview's "writes nothing" wording.
When #209 merges, #208's sidecar conditions C1 and C2 are satisfied by it; I reissue that sidecar then.

ADDENDUM 12:01Z: RULING on post_deploy first-live-draft-readback-matches (the Architect's question, msg-architect-20261021T115843Z-488026; 0.1.47 is live).
- Option (1) is ACCEPTED: publish's own digest check counts as the read-back.
- The Council verified this in app/connectors/hubspot_template_write.py at zeoconnect main:
  - the publish path calls writer.read_draft(path) for every path (:512), an HTTP GET of HubSpot's STORED draft bytes (:265-290, streamed with the MAX_FILE_BYTES cap);
  - it recomputes bundle_digest over THOSE bytes and refuses "digest_differs" (:517-518) BEFORE any write to the published environment;
  - the UTF-8 decode and re-encode round-trips valid UTF-8 exactly.
- So the first live PUBLISH is itself the read-back. Success proves that digest(read-back) equals the approved bundle digest. "publish_refused:digest_differs" means nothing was published: report it, and do not relax the check.
- The condition becomes SATISFIED when the first live publish of the real bundle succeeds. The evidence is that execution's recorded result: execution id, bundle digest, and an outcome other than publish_refused, read back from newsletter_results. If it refuses digest_differs, the condition stays unsatisfied and the cause (HubSpot altering the bytes) goes to zeoconnect and the Architect.
- Option (2), a read_template_source operation, is not required.
