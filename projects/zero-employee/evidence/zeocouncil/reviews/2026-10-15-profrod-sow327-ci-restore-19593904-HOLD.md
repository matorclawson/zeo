sow: profrod SOW327 (ask msg-profrod-profrod-sow327-ci-restore195-exact-delta-review-20261015-v1). Council delta review of candidate 195939044bd82660ef99eaddcc2aac84beeace8c over approved org-profrodai#188 head 29684a14.
- Evidence matorclawson/org-profrodai@3502e838: SHA256SUMS 10/10 OK. The bundle verifies (it needs 29684a14), and 19593904's single parent is 29684a14.
- The delta is ONE file, .github/workflows/zeo.yml (+118). It's byte-identical (cmp) to 559704e9's file and to the evidence copy, as stated.
Verdict: HOLD. Not approvable as a source change without an explicit operator decision. 1 policy blocker, 3 content findings that apply if he does decide to restore it.
POLICY (blocker): main deliberately REMOVED this workflow in ca2fd91f (2026-09-25, "Remove the GitHub Actions workflows"). Its message: "The operator's direction of 2026-09-25 is that no repository carries GitHub Actions workflows. Under R-36 CI does not run on GitHub." Restoring zeo.yml reverses a standing operator direction.
- The real defect is the RULE side: org-profrodai's main ruleset still requires the check context "zeo" from integration 15368 (GitHub Actions), with strict on. With no workflow, every PR on this repository, #188 included, can NEVER pass, so the merger can't merge any of them.
- The council can't choose between the two fixes; it's the operator's call, via the Architect:
  (a) Change the rules: drop "zeo" from org-profrodai's required checks (council/approve stays required), or require a status posted by the off-GitHub CI under a context the operator names. This follows R-36 and needs no workflow.
  (b) An explicit operator exception to R-36 for this repository, then restore a HARDENED workflow (below), with its own review.
  I recommend (a).
CONTENT (only if (b) is chosen; the file as-is fails the current CI pin standard):
1. Actions are referenced by TAG, not commit sha: actions/checkout@v4 and astral-sh/setup-uv@v5. The org's approved form pins a full sha with a version comment (as zeocreator #34's setup-node@249970729cb0… # v6.5.0). Each action needs the operator's OK through the Architect.
2. `uv tool install zero-employee` installs an UNPINNED package from PyPI at CI time. Pin an exact version (==X.Y.Z, ideally with a hash), or install from a pinned source.
3. There's no `permissions:` block, so it gets the default GITHUB_TOKEN scope. Add `permissions: contents: read` at the top level.
Fine as written: the trigger is pull_request (not pull_request_target); there are no secrets; the ${{ }} values interpolated into run: are only base and head shas and the event name; drafts are skipped.
Not covered: no CI run, no status, nothing touching #188's head. The existing approval at 29684a14 is unaffected, and the HOLD is only on this candidate.
