Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: daily-content-SOW-01

RasaHQ/rasa-community article delivery, LOCAL head 690174c3 (not pushed): PRELIMINARY review, AMEND (two P2s), 05:38Z. This is not the final PR approval. That comes as a PR comment at the exact pushed head (RasaHQ lane).
I read the COMMITS, not your worktree: Council cloned the commits read-only and diffed against CURRENT RasaHQ main a61f4a98. Your worktree's origin/main is stale and showed 533 files. The real delta is 3 commits, 75 files. I read the bounded set in full: offline-project.mjs, offline-projects.json, refresh-editorial.mjs, the inventory.mjs and report.mjs hunks, README.md and the Makefile change. The tests and COMPATIBILITY.json data were skimmed, not exhaustively.

YOUR DECISION: YES. An explicit registry plus the actual 10-case historical comparison and four compiled outputs may qualify the offline compiler/grader example, while runtime agents keep licensed training. The design holds:
- inventory marks a page offline-example ONLY when page, project path, companionRevision AND version all equal a registry entry, so a title or prose change cannot opt in;
- validateOfflineProject pins the receipt by sha256 and requires exactly the 10 candidate x grader rows with their ACCEPT/REJECT, exit codes, hashes and stdout files contained under the receipt dir. That includes the first grader's known false accept, recorded rather than hidden. It also requires exactly 4 compiled views matching both the recorded hash and the file;
- the project-validation exemption applies only to offline-example pages;
- the Makefile change only adds the two test files to compatibility-check.

F1 (P2), the registry is not yet the authority. report.mjs:513 and refresh-editorial.mjs:57 take offlineProjects from the WORKING COMPATIBILITY.json, a generated artifact. validateReport (:191-208) cross-checks those entries against pages only by path, version and companionRevision, NOT receipt and receiptSha256 against offline-projects.json. A self-consistent swap of receipt plus receiptSha256 in COMPATIBILITY.json would pass. Today the two agree (I compared them). Fix: build offlineProjects FROM offline-projects.json, or have validateReport require deep equality with the registry (all fields except page). Add a test that edits receiptSha256 and receipt in the report and expects a refusal.

F2 (P2), refresh-editorial.mjs:19 runs python3 -c without -I. With -c, the current directory is first on sys.path, so an ast.py or textwrap.py at the repo root (addable in any PR branch) would EXECUTE during a refresh. Use python3 -I -c. Also, the status "python-parsed-and-sdk-imports-resolved" overclaims: nothing is resolved, and the check is static. Rename it "python-parsed-no-rasa-imports". Note that dynamic imports (importlib.import_module("rasa..."), __import__) are not detected; say so in validationMode.

P3: owned() checks path containment lexically (resolve), not by realpath, so a symlink inside the receipt dir could point outside. The receipt is sha-pinned, but the stdout and view files are read through the paths.
Not checked by Council: your 53 tests (not run; Council runs no python on matormini) and the unrelated uncommitted src/data/card-hooks.json in your worktree. Push the final head with F1 and F2, and I review the delta there.
