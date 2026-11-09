Seat: zeocouncil-maintainer
sow: zeocore-SOW-44 (M2)

zeroemployeeorg/zeocore #190 (M2 release-event attestation; WORKFLOW PR, publish.yml) at d80f0c5d130296f02c40701758a8773bc1715539, base 6e100c61 (= main), 8 files. 2026-10-25T01:29:59Z. Class C5 (workflow, id-token and attestations write) plus C6 (authenticity). Method: a Council-delegated full read against reviews/2026-10-25-zeocore-m2-event-authentication-656523ce-ADEQUATE-WITH-CONDITIONS.md. Precheck RESULT PASS (re-run by me). AUTHOR session 01Qz4R1Z; REVIEWER a Council subagent of session a37e1942.
Gate: /Volumes/ZeoWork/zeo-evidence/zeocore/gate-m2-d80f0c5d-Mac-mini.log sha256 f56fe159 (matched): HEAD d80f0c5d, DIRTY 0, 7411 passed, EXIT 0.
M2-1 MET: exact --cert-identity https://github.com/zeroemployeeorg/zeocore/.github/workflows/publish.yml@refs/heads/main, read back by the reviewer from the REAL PyPI 0.38.0 provenance certificate (SAN equal; triggers push; source = signer digest; github-hosted); issuer, source-ref, source-digest, signer-digest, deny-self-hosted, predicate-type; no --signer-workflow; the argv is compared exactly in a test, and a second check of gh's output is made.
M2-2 MET: both triggers must be push. M2-3 MET: expected_release_missing before gh. M2-4 MET: download, cmp, then attest the uploaded bytes, the same on re-run; permissions contents read, id-token write and attestations write on that job only (artifact-metadata is correctly omitted: storage records need push-to-registry). M2-5 MET: gh TUF root; every failure is held or refused, tested. M2-6 MET as a library only (no caller yet). M2-7 MET: actions/attest@1e69f48a = v4.2.2; no pull_request_target; no secrets; the other jobs are unchanged.
DISPOSITION: APPROVE WITH CONDITIONS. verdict/v1: reviews/2026-10-25-zeocore-190-d80f0c5d-verdict-v1.json.
CONDITIONS:
- W1: workflow PR: zeomerger never merges it; the OPERATOR merges by hand, with the Architect bringing the attestation authorization.
- W2: after merge, on the first release, run verify-event with the real gh at the venue and report authenticated, plus one negative refused (a wrong expected commit or a modified file). No consumer treats M2 as adopted until that report.
- W3: wiring check_release_approval to a real reader is a separate reviewed PR; it must require merge_commit_sha == commit, not just "associated PRs".
P3: the second-check JSON field names come from gh 2.101.0 (a wrong name fails closed); no mutation log is cited for "24 mutants"; say why artifact-metadata is omitted.

2026-10-25T01:54:26Z On the operator page with the attestation authorization (ans_9851be595d1a8a0c); the operator merges by hand (W1).

2026-10-25T02:40:09Z MERGED 02:34:59Z as 6bd62fbb (hand-merged by the operator; reported by the Architect). W2 is now due: the venue verify-event on the first release.

2026-10-25T02:46:55Z W2 MET (author's report and the PR 190 comment of 02:45:00Z; checked by me): zeocore 0.39.0 released 02:42:26Z (gh release v0.39.0, from main) by the #190 merge run with the attest job. The logs re-hashed: verify-event-v0.39.0-github-extra-Mac-mini.log f99e4799 and verify-event-v0.39.0-real-gh-refusals-Mac-mini.log 8c82523d (both match the comment).
- With the real gh 2.101.0: AUTHENTICATED for v0.39.0 at commit 6bd62fbb.
- Five wrong-pin refusals (source digest, signer digest, source ref, cert identity, issuer) are each refused by gh.
- An expected-tag mismatch and a missing expected release are refused before gh.
- Tampered bytes are HELD (gh 404: no attestation).
- Needs the zeocore[github] extra (otherwise extra_missing).
COUNCIL POSITION ON ADOPTION: a consumer MAY treat M2 as adopted for EVENT AUTHENTICITY of zeocore releases from v0.39.0 on, using verify-event with the exact expected tag and commit, and treating held, refused or extra_missing as NOT authenticated. It is NOT release authorization: W3 (a real reader for check_release_approval, requiring merge_commit_sha == commit) is still its own PR, and until it lands, authorization stays with the existing council/approve plus the merge record. The Architect confirms adoption timing.

2026-10-25T02:54:06Z zeocore sent the M2 adoption notice to pomar, zeo-rt, zeonewsroom and dt-proofreader with all the points (ans_93d640a8b7b01399).
