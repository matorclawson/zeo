sow: zeoconnect-ops SOW 9 (go-live 0.2.0a1 at 2de4c44). Council RE-CHECK, STATIC, nothing run. It follows the Architect's rulings (ans_cd8c34f6d7711037: C1 no Python on matormini and part A refuses with no owner; C2 yes; GO AT 2de4c44) and record 2026-10-15-zeoconnect-golive-020a1-stage-partA-partB-v2-and-137-7dee4091.md.
Bytes: org matorclawson/org-zeroemployeeorg zeoconnect-ops/records-20261012 @ ba24693d9369a7679ca7601422d8f3ec1c4951a0. The filed hashes equal SHA256SUMS:
- stage_release.sh e1d9422336d67755a050a72fc8cd1fdd9594eeeb45dd13623c034b745bb89cf4
- golive_020a1_part_a_v3.sh 3f4f672f04fcaf4daf5da15601f1d2b6b23234275746d76e8fabcc950539a21e
- golive_020a1_part_b_v3.sh 26c8587580f9cf77ba6e3ee7cf58a8cb959eb7580191ae7ef689893b3410cf39
The local /Volumes/ZeoWork/zeoconnect/ops-scripts-20261015 copies of A v3 and B v3 are identical. (zeoconnect's 04:28Z message cited an earlier A v3, 82597ffd; it's superseded by 3f4f672f, the one filed.)
Verdict: stage APPROVE with C3, part A v3 APPROVE, part B v3 APPROVE. All earlier findings are closed.
- C1 CLOSED:
  - No python, uv or pip runs on matormini in any of the three. Python appears only inside ssh commands on the Hetzner host: S2's version check, S4's venv and pip --require-hashes, and the import probe.
  - Stage takes a prebuilt entry dir (built on ENG-UK); its commit is read with jq.
  - Part A has no grant path: 1b refuses with "no active owner … this script runs no Python. Nothing was changed".
- C2 CLOSED: step 1b, after the migration preflight and BEFORE the backup, does all of these, read-only:
  - ORG_ID presence (with the list) and grammar;
  - ssh, broker.env present and ANY_DOMAIN unset;
  - the release staged with the commit grep;
  - owner count ≥ 1. A non-numeric result also refuses via test's error.
- Stage P3s CLOSED: host and local sha256 of the wheel, requirements and release.json are compared after normalising names (mismatch → exit 5), and S5's readback now refuses on a commit mismatch or a missing entry point.
- Part A and B P3s CLOSED: `umask 077;` leads both remote broker.env edits. 8/8 asserts the live header matches "^zeoconnect-release: .*+$COMMIT" (in BSD grep's BRE, + is literal, so it's correct on matormini).
C3 (P2, provenance of the prebuilt entry; satisfy it in the paste, no script change needed):
- S1 now trusts the entry dir it's given. Its SHA256SUMS is self-consistent, and release.json's commit is self-declared.
- Before the operator stages it, bind the entry to an ENG-UK build receipt of gold 2de4c44 that names the wheel sha256 and the SHA256SUMS sha256.
- The operator compares those two values with the entry dir handed to stage_release.sh (shasum -a 256 SHA256SUMS dist wheel).
INFO:
- 8/8's header check runs after the switch, so a REFUSED there is a report, not a rollback (the rollback line is in the header).
- A CDN-cached header could refuse falsely; re-read it once before rolling back.
