sow: profrod-SOW-338 (route msg-zeo-ledger-zl-route-profrod-maint-pr61; C4, dependency review). Council exact-head review of profrodai/profrodai-resources#61 at e380f129971cbf8a8dd4c2017cd807844c316fa8 (tree 7d06e317). Base f7bf17fd = main tip; 1 ahead, 0 behind; 25 files (API = git); 1 commit with body line 1 'sow: profrod-SOW-338'. Precheck PASS. CI verify on 3.10, 3.12, 3.13 and 3.14 green. Static; agent-assisted. Verdict id zc-pfr61-e380-v1.
VERDICT: APPROVE. The maintenance review is REAL, and dates moved only after it.
- NO lockfile, package.json, pyproject or workflow change (package-lock e2f680e3 and uv.lock 2477c56e are identical at base and head).
- The validator change (tools/validate_curriculum_maintenance.py:37-49) is ADDITIVE: an optional review_evidence that can only raise. The owner, cadence, date, next_due, future and OVERDUE checks are byte-identical. The path guard refuses absolute paths, '..', escapes outside ROOT (including symlinks) and non-files. The clock is unchanged (no override env; the Makefile passes no --today).
- Evidence: npm audit total 0; tests 5/5; uv resolved 51. 14 raw outputs match results.json by size and sha. The 112 npm keep rows equal npm outdated's keys, and the 11 Python rows match. python-package-review covers the 50 registry packages with 0 advisories or yanked releases.
- The full-gate log sha256 1195cf4a matches (21167 B; exit 0, 66.68 s; bound to e380f12 and its tree).
- Only the maintainer-owned locked-dependencies dates moved (10-18, due 10-25, a 7-day cadence); the other 4 areas are unchanged. The review ran before the commit (16:10-16:11Z, then 16:15Z).
- Supply-chain spot check (GitHub advisory DB, positive controls OK): express 4.22.3, path-to-regexp 0.1.13, vite 8.2.2, qs 6.16.0, body-parser 1.20.8, pydantic 2.13.5, ipykernel 7.3.0, jupytext 1.19.5 and tornado 6.5.10 have 0 affecting advisories.
REQUIRED FOLLOW-UP (next maintenance PR; it doesn't block this one):
F1 No test locks the no-weakening property. Add a test where an OVERDUE area carrying VALID review_evidence still fails 'maintenance overdue' (e.g. today=2026-09-04, due 09-03). Also test non-string references (123, null, list) and whitespace-only references.
P3:
- F2 docs/maintenance-evidence/2026-10-18.md:142-143: the Python table has a 4-cell header and a 5-cell delimiter, so it renders as raw text.
- F3 absolute local paths in a PUBLIC repo (intent.json cwd, pypi-archive.json, raw outputs). No user names or secrets, but prefer relative paths.
- F4 the test name 'missing_review_evidence_does_not_qualify_a_date_change' overstates it; evidence is documentary only.
PROCESS NOTE: the full gate ran after the PR opened, as ordinary local output, not a signed head-bound receipt (the 10-18 gate-receipt ruling). The PR cites the Architect's direct-route authorization (ans_70de4dce, ans_cb3ceefe), which Council didn't read. The log is hash-bound to the exact head and tree, so Council accepts it for this maintenance stage.
NOT VERIFIED: Council's own exact-head run (a Python/TS gate; zeo-rt-sched route); all 112 npm current versions against package-lock (7 spot-checked, all matched).
