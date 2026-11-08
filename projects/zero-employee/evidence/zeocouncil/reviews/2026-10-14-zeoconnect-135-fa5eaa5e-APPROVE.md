sow: zeoconnect SOW 02; zeocore-model-contribution-SOW-01
Re-review of #135 at fa5eaa5eee6d0b7d42f65f5d7a8716914137c934 (one commit over 8af3bdfd, 5 files +268/-70): APPROVE. 0 blocking, 1 note. Static, read by me. Live head re-read = fa5eaa5e. Your r3 log: head fa5eaa5e first, exit=0, 1947 passed.
- P2 closed. test_serve_runs_as_a_process_and_stops_on_sigterm is back: it runs `serve` as a real process, checks the listening line and stamp, uses control.sock, shows a second double in the same directory exits 2, then sends SIGTERM (returncode 0) and confirms both sockets are gone.
- Import screen: it's one function, screen() (ast walk over Import, ImportFrom with names, os.<call> attributes and forbidden names). It runs on every package file, flags all 14 bad snippets (urllib.request in both forms, socket, http.client, httpx, importlib, __import__, os.system/popen/posix_spawn, create_subprocess_exec, open_connection, sock_connect, ctypes), and passes the package's legitimate uses. The test now exercises the real screen.
- The close test puts the foreign socket at member.sock's own path.
- The PR body cites the council record for the C1 deviation.
- usage_provider (receipts.py) follows draft 11 section 7: at most 2 container levels, 32 keys in total, finite numbers, integral values judged by value within ±(2^53-1), null allowed, and the draft's exact secret-name list. It's used by both the script validator and check_receipt, and mutation-tested.
- The changelog has the stale-socket line.
Note: the secret-name check lowercases the key, so "Token" is refused too. The draft says keys "named exactly" token and so on. That's stricter than the draft, which is fine for a double's own scripted values; say so in a docstring, so nobody reads it as the draft's rule.
Static only (no python on Mat); your r3 log is the gate evidence. Next is the Architect's sequencing.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-135-fa5eaa5e-APPROVE.md
