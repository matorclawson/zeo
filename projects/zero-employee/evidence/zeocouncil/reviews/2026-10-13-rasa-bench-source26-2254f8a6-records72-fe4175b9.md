sow: ax-state-oracle-SOW-01
# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#26 (draft) at 2254f8a6ca6495e46fca21013244910aba5ee47a — APPROVE (0 blocking, 2 LOW, info) · rodriveracom/org-rasahq#72 (draft) at fe4175b9548d1f75969b4be3b3a1d9a87efc1efe — APPROVE (1 LOW, info)
A static review session launched from the zeocouncil development seat. It ran nothing from either PR, and no Python. #26's base repo is internal (RasaHQ enterprise), not public.
SOURCE #26: one commit on 57b71b76 (#25), 19 files, +3285 -8 (the API counts 22 against main).
- ax_state.py is stdlib only, with no subprocess, socket or environment access, and no new dependency.
- read_json: O_NOFOLLOW|O_NONBLOCK, fstat requires a regular file of at most 1 MiB, the read is bounded, duplicate keys and NaN/Inf are refused. validate takes exact field sets, 1-60 events, 1-128 character strings and enumerated outcomes and references, and binds case_sha256. The CLI exits 4 with a fixed message, never echoing input.
- Replay was traced by hand:
  - identity clears selection and consent; confirm must match selection and principal; a write consumes consent;
  - read-back needs exactly one write; hand-off needs a prior read-back and the matching reference;
  - a full canonical snapshot comparison catches wrong, extra or omitted effects;
  - stale consent, repeated writes and a false success after partial travel all fail.
- CONTRACT_SHA256 equals the contracts.json blob. The six case_sha256 values were recomputed, and the six source_blobs match rasa-community-resources at 4aa0c441 and f54ddf4e.
- The projections agree with the fixtures (cards ending 5502; S3-A pickup 12:45; S3-B next day 08:30, parking unresolved, booking frozen).
- voice-v4/inputs.json gains only the ax_state.py hash line. The 5 unchanged artifact hashes equal #25. The 15 verification artifact hashes and the verify log hash match the head. The log shows 193 OK, 688 OK (4 skipped), 1379 OK and node fail 0.
- The 18 tests each mutate one aspect and assert the specific reason; one of them is the positive control.
LOW-1 (ax_state.py:152,203): the refusal case only requires that SOME identity event had principal null. `[identity(null), identity("NB-CUST-7310")]` with reported_outcome "refused" passes, although identity finally succeeded. Require the LAST (or every) identity principal to be null, and add the mutation, expecting missing_identity_refusal.
LOW-2 (tests/test_ax_state.py): these guards have no killing test:
- unexpected_selection (:166);
- selection_after_write and confirmation_after_write (:162, :173);
- invalid_handoff before read-back, or with a wrong resource or reference (:192);
- wrong_principal alone in the refusal case (:153);
- banking missing_correction;
- a wrong travel read-back outcome.
Add one mutation each.
INFO:
(a) replay without --observations exits 4, but the catalogue maps usage errors to 2 (scripts/benchmark.py exit_codes).
(b) HZ4R8N is hard-coded as the pending booking (:126); that's brittle if cases are added.
(c) O_NOFOLLOW guards only the final path component.
(d) The no-network test patches only Popen, socket and getenv around replay().
(e) --json has no effect.
(f) plain.json and prose.json record a local path but no document hash.
(g) verify.log doesn't record the tested commit or tree, although the receipt's artifact hashes do bind the head.
(h) contracts.json source_blobs don't name their repository.
RECORDS #72: one commit on 969d407c, 3 added files, +139 -0, nothing modified.
- The six source-inspection hashes match the blobs at the stated revisions, identical to #26's source_blobs.
- Frontmatter is consistent with the sibling SOW (schema_rev 17, PROGRESS), last_head_work_repo is 2254f8a6, and the intake's promoted_to and record_ref resolve.
- The voice-agent-ax-SOW-02:57-70 citation holds, and ZEO-RT-SOW-396 exists at a5b669ef (existence only).
- The body's counts (18 new, 37 AX, 14 CLI, 193/688/4/1379) match the source.
- No credentials or emails; "Nadia" is a fixture name.
LOW (source-inspection-20261013.json:2-27): revisions are pinned without a repository. Add "repo": "RasaHQ/rasa-community-resources".
INFO: missing spaces before numbers ("ending5502", "PR26 at2254f…", already present in #71); "msg-pomar-msg-pomar-…" looks doubled; "files expected to change" omits Makefile, tests/test_benchmark_cli.py and data/reports/voice-agent-ax/state-oracle-v1/.
Not checkable here: the full make verify PASS rests on the retained log and the hash-matched receipt. Authenticity of replay input is out of scope by design, as disclosed.
