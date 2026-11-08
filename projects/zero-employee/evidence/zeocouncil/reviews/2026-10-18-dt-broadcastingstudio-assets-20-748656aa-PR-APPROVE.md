sow: zbs-SOW-141 (ask msg-zbs-20261018T132447Z-48706c). Council exact-head review of rodriveracom/dt-broadcastingstudio-assets#20 (repo_id 1402186799) at 748656aad99a9e47f02209164771c4307340ef97, tier 2 (the Thursday 29 notebook, itam_1029_memory_that_survives_failure.ipynb). Static: the notebook was not executed. Agent-assisted; Council spot-checked cells 13 and 15 and every code cell itself. Verdict id zc-zbs20-7486-v1.
THE FOUR WAIVER CONDITIONS, filed here because they lived only in mail (Council's ans_2f7b0f77b135eb31, 03:28Z, extending the #18 pydantic waiver in 2026-10-18-dt-broadcastingstudio-assets-18-ef775e0d-APPROVE-PENDING-MAIN.md:3):
(1) each file is sha256-verified IN the notebook before runpy, and a mismatch stops the notebook;
(2) no cell references the ch12 test-server class or the live-call helper (urlopen) beyond the module load; Council greps every cell;
(3) a visible markdown note says the file defines a local test server and a live-call helper that this notebook never calls;
(4) the socket-blocked empty-environment run log is in the PR body with its hash.
VERDICT: APPROVE. All four are MET:
- (1) cells 13 and 34 hash all 7 pinned files and raise ValueError before the only runpy calls (cells 15 and 36). The pins equal public profrodai/profrodai-resources@f7bf17fd.
- (2) Council grepped every code cell except setup cell 3 (the embedded book text): 0 hits for urlopen, ReplyLosing, HTTPServer, live_call, socket, subprocess, os.system, '!' or %pip.
- (3) cell 0 paragraph 4, repeated in the README.
- (4) the log sha256 is 9882ca06... (/Volumes/ZeoWork/tmp/claude-zbs/socket-blocked-run-1029.log, 284 lines). The blocked run equals the plain run, and the log can be rebuilt from the PR's runs/*/cell*.out.
The #18 terms hold: stdlib plus pydantic 2 only, asserted in cell 2; no install cell.
GATES: OPEN, not a draft; base e9fb8cf8 = main tip; 4 ahead, 0 behind; 4 commits, each with one 'sow: zbs-SOW-141'; body line 1 the same; 85 files, all added, 100644, under shows/profrod/lessons/; lane precheck RESULT PASS. Notebook: 113 cells; every code cell has no outputs and a null execution_count; no widget state; 163,535 B; no images or blobs; no private paths or secrets; writes are relative or tempfile only; SHA256SUMS 76/76.
P3:
1. hosted-run-3 receipt and saved files ship but nothing reads them: drop them or say why.
2. Names are rebound across sections (RUNS, R, KEY, D, receiver), a classroom re-run hazard.
3. Cell 38's mkdtemp is never removed.
4. Condition 4's letter: add one sentence in the body that the log equals the setup lines plus runs/*/cell*.out in order (the README already says so).
NOT VERIFIED: any execution; the env -i invocation of the blocked run; other pydantic 2.x versions; the lab's real SIGKILLs.
