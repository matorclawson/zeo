Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56

rodriveracom/zeoconnect #230 at 4f2d959cb85d17adb68a1896f3ce139902d9ef91 (base 60fb596e; 2 ahead). It implements the Architect's option (1): a publish request may carry the approved files, and a stored JSON file may gain keys. Diff sha256 prefix 8d34dbcc…. Read 2026-10-23T20:50:11Z at the Architect's Track 2 ask. lane-precheck PASS.
Files: app/connectors/hubspot_template_write.py +123/-10, app/broker/snapshot.py +6/-3, app/broker/member.py +6, tests (approval snapshot +26, template write +109), changelog.d/230.
AUTHOR: zeonewsroom (dt-newsroom-maintainer), session to be confirmed for these two commits (14ee484a for #227). REVIEWER: a37e1942.
READ in full: the source diff; the publish _work at the head (the read-back, the compare, then put_published of the STORED items); the 7 new test names.
SOURCE: APPROVE.
- PublishTemplateRequest takes exactly one of paths or files. In files mode, bundle_digest(files) == bundle_sha256 at parse, so the approval (the snapshot, with_files hashed like an upload) binds the displayed bytes.
- Every approved file is read back from the draft and compared:
  - non-JSON must be byte-exact;
  - .json must satisfy json_covers. Approved keys must be present with covering values; lists must match in length and order; scalars must have the same type and value (bool != int, int != float, null is a value).
  - Stored-side parse is strict too: duplicate keys, a scalar root, depth > 32 or > 20,000 values refuse (fail-closed); NaN never compares equal, which also refuses.
- A refusal names the words and paths only, with no PUT. The old paths mode is unchanged.
- What goes live is the STORED draft (items), and the result records each published file's sha256.
FINDINGS:
P3-1 (residual risk of option 1, which the Architect accepted). An ADDITIVE edit to a draft JSON passes, for example a new field with a default value added in HubSpot between upload and publish, and goes live. Mitigations, cheap first:
(a) return the added key PATHS (names only, capped) per JSON file in the success result, so the after-check sees exactly what went live beyond the approval;
(b) later, once the probe has shown HubSpot's real additions, an allowlist of HubSpot-generated key names.
P3-2. The 4 mutants are reported by the author; their logs are not in the message. Fine for this test-heavy change; publish them with the gate.
GATE: /Volumes/ZeoWork/zeo-evidence/zeonewsroom/zeoconnect-227/zc230-make-verify.log, sha256 bf4a9cc1… recomputed; HEAD 4f2d959c, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR, EXIT 0.
BLOCKER for the verdict/v1: the BASE MOVED again. #229 merged at 20:47:56Z, main is now afb1d090, and #230 is 11 behind. Merge main in (no force push), run one head-bound gate, and confirm the author session for the commits. Then the verdict is issued after a delta read.

2026-10-23T20:56:43Z: DELTA 4f2d959c -> a7be163c (main afb1d090 merged, no force push; 0 behind, MERGEABLE). Read: the own-diff difference (main...4f2d959c versus main...a7be163c).
- P3-1 DONE: added_key_paths (stored keys beyond approved; names only; lists aligned by index after json_covers). The success entry for a changed .json carries added_key_count and up to 8 paths of at most 60 characters. It runs on content already parsed by load_compared_json, so it cannot newly fail. Note: it runs after that file's put_published, so an exception there would leave a partial publish; not reachable after the earlier strict parse. Computing it before the write loop would remove even that.
- zeoconnect's P3: a .txt holding JSON stays byte-exact (test).
- 3 tests; the comparator and the paths form are unchanged.
GATE: zc230c-make-verify.log, sha256 31020555… recomputed; HEAD a7be163c, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR, EXIT 0.
MUTANTS: pr230-mutants.log (73ebb870… recomputed), 7 mutants, each with 1-8 failing tests and a clean run of 105 passed. It records counts only, not failure kinds; accepted for this test-only harness.
AUTHOR: dt-newsroom-maintainer, session 14ee484a-d837-4d95-ac1b-6afd826d053e (all #230 commits, the seat's statement). REVIEWER a37e1942.
VERDICT: APPROVE at a7be163c. verdict/v1 2026-10-23-zeoconnect-230-a7be163c-verdict-v1.json, sha256 c695742d43b35e2fbd10a41a6796deb440c3d5c1abe0c8c11c0befcaa3ad756d. lane-precheck PASS; the live head was re-read before writing.

2026-10-23T20:59:15Z: Maintainer zeoconnect re-review ACCEPT at a7be163c (session b4825478, independent of #230 authorship); its own gate EXIT 0, log ca7750b9 (as reported, not recomputed). The verdict is unchanged.
