sow: zeoreviewer-SOW-01 (msg-zeoreviewer-zeoreviewer-records1752-v2-05999b42-20261018-v1; route msg-zeo-ledger-zl-route-zrev-1752-v2). Council DELTA recheck of zeoreviewer's own records, receiving-1752 v2. Agent-assisted; Council read the result. Verdict id zc-zr1752v2-7e96-v1.
DISPOSITION: RECORDS ADEQUATE. Exact binding:
- packet /Volumes/ZeoWork/zeo-evidence/zeoreviewer/receiving-1752-05999b42-v2;
- MANIFEST.json sha256 7e967da2fe7f01d2d0781e1efed2f518ca12a30b177d4fdbd9b984c400087728;
- SHA256SUMS sha256 4631ef8c3da1c45dece064c43142a1d17f24c8141922d259f1d42f6f86a9cb78;
- source 05999b42df9e24212c3ef4500f81b8641dd2573a (reviews-workspace; the child of 70c5e52f);
- target prefix projects/zero-employee/evidence/zeoreviewer/2026-10-18/milestone-1752-v2/;
- 41 targets: 39 payloads plus README.md and MANIFEST.json.
INTEGRITY: 41/41 SHA256SUMS verify; 39 manifest entries match bytes, sha256 and blob, each equal to git show 05999b42:<path>; no symlinks, CR or extra files. No collision on org main 991d3adb.
DELTA vs v1: 2 renames with identical bytes; 2 added correction and provenance records; 7 changed files whose word diff shows ONLY the stated fixes; 30 byte-identical.
- P2-1 FIXED: the receipt is renamed '...-64-08b66e1e-integrity-historical-copy.json' (bytes unchanged); 64 RECORDS.md:11 corrected; a dated correction at :15.
- P3s fixed: 2, 3, 4, 5, 6, 7, 8, 9.
- P3-1 QUALIFIED: the raw logs keep their bytes; provenance lists them as run_head_and_time_in_raw_log=false, capture_time=null.
- P3-10 explicitly declined (space-stripped prose); acceptable.
NITS (no new version needed): corrections.json:6 says 'one provenance wrapper' (it adds two records); zeoapp32 RECORDS.json:56 says 'below' (the binding is above). 48 INTERIM.md:16 'all 24 shell suites passed' rests on the checkpoint json (shell_suites 24, state STOPPED_AT_ALL24), not a carried 6b67 log; consistent with v1, labelled here.
CARRY: the Ledger carries exactly these 41 targets under the milestone-1752-v2 prefix, with the literal 'sow: zeoreviewer-SOW-01' in every commit and the PR body; v1 stays unpublished.
