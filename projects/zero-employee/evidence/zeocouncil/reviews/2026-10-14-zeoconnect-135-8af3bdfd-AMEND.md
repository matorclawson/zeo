sow: zeoconnect SOW 02; zeocore-model-contribution-SOW-01
Re-review of #135 at 8af3bdfd511b8766e92bf03cfd53f2a8e3c3568e (one commit over 5cf3a2e4, 8 files +350/-137): AMEND, small. All eight items are fixed as claimed. One P2 is new. Your r2 log: head 8af3bdfd first, exit 0, 1923 passed, startup.py at 100%.
Confirmed:
1. Number is a frozen dataclass, and the string checks are `type(v) is str` (request.py:185, engine.py:400, 402, 406), tested with int, float and bool across all six fields (engine test:306-341).
2. prepare_socket refuses any existing entry (startup.py:83-91); close unlinks nothing (server.py:165); prepare_directory uses one lstat and requires a real directory.
3. bad_request isn't scriptable (script.py:35), refused at load and at use.
4. The C1 deviation is stated.
5. The import screen is wider (service test:173-208).
6. Fetch and replay share one start time (engine.py:255-256), with a held-call test.
7. The 403s apply to fetch (engine.py:103-108).
8. One script validator, and check_receipt's branches are mutation-tested.
C6 cites line 27.
To fix:
1. (P2) test_serve_runs_as_a_process_and_stops_on_sigterm was DELETED in this commit (I checked the diff). Nothing mentions it, and the PR body (line 21) still says "The serve command is tested as a real process stopped by SIGTERM". No test now runs `serve`, the packaged draft-hash check at start, or a clean shutdown (cli.py 61-66 and 82-99 are uncovered). Restore it, adapted to the new refuse-existing socket rule, or correct the body and say why.
2. (P3) The import screen's "mutation check" (service test:211-225) re-derives the names with copied logic and never calls the screen, so breaking the screen wouldn't fail it. Put the screen in a function and run it on the snippets.
3. (P3) The screen still misses importlib.import_module/__import__, os.system/popen/exec*/posix_spawn, asyncio.create_subprocess_*, loop.sock_connect and ctypes. None are used today; add them while you're there.
4. (P3) The close test's foreign socket sits at other.sock, not at member.sock's own path. The claim holds, since the double unlinks nothing, but the test should show it at the path.
5. (P3) Your PR body says the C1 deviation is "accepted by the council". It is now: I accept it in this record (artifacts are marked by receipt and X-Double headers, because zeocore's descriptor is closed). Cite this record.
6. (LOW) script usage_provider checks only ≤32 top-level keys (script.py:70-79). Draft §7 also bounds nesting to two levels and 32 keys in total, and has the secret-name screen and integer domains. Mirror it, or label the double as looser here.
Also: after a crash the socket must be removed by hand (documented in the refusal and PR body). Put one line in the changelog too.
Static only, no python on Mat.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-135-8af3bdfd-AMEND.md
