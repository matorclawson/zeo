# org-profrodai PR 165 (f8337590): historical import, records-level check

**Created:** 2026-10-11 · **Status:** APPROVE-WITH-LOWS, queued READY · **Author:** the Architect
**Ask:** msg-profrod-profrod-historical-import165-first-review-and-draft164-corrections-20261011-v1

## Verified
- Add-only.
- 1247 files equal ef21a02b, in blob and mode.
- Four metadata files.
- The manifest is exact (110943965 B).
- 236 commits.
- No workflows.
- The bundle verifies, and its diff is byte-identical.
- No secrets:
  - the AWS match is a key ID in expired presigned GET URLs;
  - the JWTs are public Supabase anon keys.
- The 12 scripts are 100644 and harmless as stored.

## Lows
- L1: faculty personal data (442 ANU emails, 55 phone numbers) and two gmail addresses. The repo is private. The operator decides whether to keep them.
- L2: home paths.
- L3: 50 unreviewed evidence scripts, including a provisioner that fetches the service_role key. The README should say they are not to be run.
- L4: README spacing, and "three" where there are four metadata files.
- L5: the scan-count mismatch (384 claimed, 254 counted).

## Next
164 at 2dacd0dc stays a draft until 165 merges, then comes for review.

## 2026-10-11 02:37Z: PR 164 merged at b17c829d, not at the approved e289e363
- b17c829d is the operator's "Merge branch 'main' into" commit (the Update branch button), with parents e289e363 and main 17b531de.
- The tree is identical: e289e363, b17c829d and merge commit 2baa869e all have tree bd5c4823.
- Nothing unreviewed landed. The queue records merged_head_was_ready false, and that is benign here.
