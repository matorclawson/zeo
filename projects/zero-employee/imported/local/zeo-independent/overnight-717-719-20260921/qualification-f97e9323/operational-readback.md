Read-only observation, 2026-09-21 21:45 UTC:
PR 138: open, draft, mergeable; published head 890a4a24c692c185829abf2493bcc669b040e9f4; base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.
PR 132: open, not draft, mergeable; head 6a67eaf626d49fbf7da49e7049f402a7a0143931; same base.
Production controller retained hold:
{"reason":"ci.github_source_observation_changed","state":"BLOCKED"}
Path: /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-ci/held/org-runtime-production-20260920-v1.json
No controller retry, hold clearing, activation or owner action occurred.

Source f97e9323 retains the already committed retirement of automatic GitHub Actions: .github/workflows/ci.yml:4, operator-native.yml:4 and runtime-native.yml:4 use workflow_dispatch only. Prior commit 53ddff2e made that change. No Actions run was requested for this qualification.

Isolated zeoci qualification, receipt-bound source publication, Woodpecker PR status and production App attestation are distinct results. Only actual independently read current-head evidence supports each claim.
