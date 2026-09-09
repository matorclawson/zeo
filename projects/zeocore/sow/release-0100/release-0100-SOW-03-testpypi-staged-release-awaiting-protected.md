---
sow: release-0100
n: 3
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Versioned release passes full gates, TestPyPI and PyPI exact-version smoke
  checks, tag and GitHub release exist, and maintained resources migrate and pass
  their full gate
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/zeocore
requested_by: operator new PyPI release and full sovereign-agent-resources update
  2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Advances SOW02. Release PR63 https://github.com/profrodai/zeocore/pull/63 has exact head cbb875e42a4f6d56e6eefa8cd0095d46c71c2862, based on main 807b5adb458cac4e7c6eefcd35587bf2dbd31685. GitHub reports REVIEW_REQUIRED; all PR checks pass. Release and docs commit b8516acf plus optional-local-SDK import repair cbb875e4 are pushed normally. Final local full gate: 4020 passed, four skips, 16 warnings, 90.26 percent coverage. Normal pre-push repeats the full gate successfully. The optional-SDK regression blocks both Google and requests imports with calibrated positive controls, then executes the real fake Drive example. Hosted publish smoke imports marketing, native profiles, Gemini and managed environments from the base wheel.

TestPyPI workflow run34298781271 https://github.com/profrodai/zeocore/actions/runs/34298781271 completed successfully at cbb875e4: full verify, build, OIDC publication and exact-version/floor installation smoke all green. Production PyPI and GitHub-release jobs correctly skipped for testpypi dispatch. Independently downloaded both index artifacts, verified advertised hashes and installed the wheel in a fresh Python3.14 environment. Base imports pass with Google SDKs, requests and notebook runtime absent. After installing only authoring extras, all six resources labs pass again against the actual staged wheel. No provider credentials, newsletter delivery or billed Gemini operation were used.

Staged wheel SHA256 8a7158e0bdf9183d496cf197893cb267094f1af5557c6c29875e89c4b08694ee, 714371 bytes, equals the locally qualified wheel exactly. Staged sdist SHA256 c36cce3e90062537f3d677e7761fab4cbb696eecfeb785fad4bfc83259cf131e, 1495972 bytes. Its outer hash differs from the local working-directory build: enumeration found exactly four local-only derived import-linter cache files. The staged archive is cache-free; all837 shared file payloads match. Its836 tracked files equal git HEAD bytes; the remaining PKG-INFO is generated metadata. This is an explicit archive-inventory qualification, not an identical-sdist claim.

Resources worktree remains principal/zcp3/release-0100-20260909 based on origin/main0aa22c1. Its complete candidate is preserved in the flat review packet and local worktree; it is not committed as a falsely working0.9.0 resource. New release labs use0.10-only APIs; root pin migration remains guarded until real PyPI availability. TestPyPI existence does not satisfy that guard. Seven existing direct Zeocore consumers have additionally executed their smoke against the candidate0.10 wheel, with temporary installed replacements restored to their original frozen0.9 locks afterwards. The new eighth direct consumer passes both local and staged0.10 wheels. The two other resources retain Sovereign Agent1.4.0 and the immutable Creator/Zeocore0.9.0 exception.

The full catalog audit found two apps with install-only checks. Added independent check_examples_v1.py consumers to data_cleaning and metrics_tracker and wired their smoke metadata. The first checks the manually counted15/14 input fixtures, two11-row output CSVs and normalized unique contacts. The second checks two exact arithmetic results, actual stored weeks and invalid requests leaving the database unchanged. Both pass at current0.9 and candidate0.10. Existing demo scripts remain intact. All nine pre-existing resources now have executed behavioral smokes; new resource passes staged-wheel smoke. Updated all existing README verification metadata from actual installed distributions, fixed stale Python3.10/checkout instructions, corrected the unsupported Sheets/Slides implication and non-exact install example, and linked provider-specific test/production account guides. Runtime-generation and live-account claims remain excluded.

Next actions after protected acceptance: fetch main and verify it contains cbb875e4 without unrelated rollback; require its final hosted checks; verify real PyPI0.10.0 remains unused with a live positive control. Do not rerun the original both-index FREE gate expecting TestPyPI0.10.0 to be absent; staging has consumed it. Create annotated v0.10.0 at the accepted verified commit and push the tag through the normal release workflow. Monitor full verification, PyPI OIDC publish, exact-version install smoke and GitHub release; independently verify metadata, downloads and fresh installed examples. Then run make migrate PACKAGE=zeocore VERSION=0.10.0 in resources, re-lock every maintained project, update verification metadata and remove the release-lab candidate notice only after actual published-package checks. Run make verify STRICT=1 KEEP_GOING=1 with all ten resources. Commit only the fully verified catalog, open one resources PR incorporating PR14/16, and close those predecessors after the replacement is published, preserving branches. Do not alter the immutable Creator dependency or frozen snapshots silently.

The sole immediate Operator action is normal protected acceptance of PR63. The release request already authorizes subsequent publication and migration; no extra release permission is needed. The merge skill explicitly says Do not merge yourself on a protected trunk, and GitHub reports REVIEW_REQUIRED. No admin bypass or self-approval is permitted. Flat packet release-0100-review-cbb875e4-v1-20260909.md includes all changed source/resource bytes, supporting consumer source, exact evidence and this SOW. Publish its commit-pinned download in a dedicated GitHub issue and PR63; keep prior elder packets as history. Tag, real PyPI publication, GitHub release and final resource migration are not yet complete. All decisions this session are filed in this SOW chain: yes.
