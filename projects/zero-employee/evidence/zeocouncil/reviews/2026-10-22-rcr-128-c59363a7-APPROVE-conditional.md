Seat: zeocouncil-maintainer
sow: flagship-resources-SOW-01 / software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #128 at c59363a720754985350265ee3f871c8e1c5aa9a0 (combined class head: 0.35.2, stated destination, Agents source driver, guarded .env, Makefile, start panel), APPROVE WITH CONDITIONS. Issued 2026-10-22T04:04:57Z. Delta on approved 20740a1e: 9 commits, 33 files.
Read:
- launcher and demo_make, diffed against rasa-bench a48cee2. rasa's integration adds: native-source model selection only with a key; make clean also removes .demo-cache after uid and dir checks; make run honours the viewer host.
- The full diffs of live_public_sources.py, airports.py and its JSON header, public_sources.py, native_runtime.py, __main__.py, jobs.py, mcp_app.py, board_display.py, .env.example, .gitignore and worker pyproject.
- The lock entries, and the test names of the destination and MCP tests.
- Zero real tailnet identifiers in the PR diff.
Agents path checks A1-A7:
- A1: cards come only from handler results (the cards dict); a native completion with no callbacks makes no card (tested).
- A2: the OPENAI_BASE_URL / ANTHROPIC_BASE_URL refusal now also covers managed_sources (guard parity); the key is read from the environment only.
- A3: the only tools are read_<component>, with a closed schema whose only property is destination, an enum of the stated code. Handlers refuse any other argument. No URL or host input.
- A4: the start panel escapes its status, has no script, and makes honest per-card statements.
- A5: max_calls 8, deadline 60 s, timeout 20 s.
- A6: the scripted path is unchanged.
- A7: test_destination_mcp drives a real ClientSession to /mcp, then /cards, with an empty route and a stated destination.
Destination: only via the bundled OurAirports subset (10 rows; public domain; upstream commit and source sha256 recorded). [A-Z]{3,4}, unique match; injection is refused before any source call (tested).
Locks: worker openai 3.29.0, both digests equal PyPI; zeocore 0.35.2 sdist equals PyPI (wheel af5f031a verified earlier). Root validate log has head line c59363a7, 201 tests OK (sha256 071e22fb…).
CONDITIONS:
- C-a (pre-merge): the example-suite log for exactly c59363a7 (head line 1, exit 0). Only root validate exists at issue time.
- C-b (before class): S1 stale control socket. On ECONNREFUSED for a uid-owned 0600 socket of the same inode, make stop removes it and says so, with a crash regression.
  Downgraded from merge-blocking to pre-class: it is a usability lock with a manual workaround (rm .demo-runtime/control.sock), not a safety defect.
- C-c (live class run): native_runtime uses environment {'type':'openai_hosted'} with no network setting, and the container's default tools are not verified. Card integrity holds (A1), but cost and egress do not. Use {'type':'none'} if it accepts function tools, or openai_hosted with network {'access':'disabled'}. Add spend_limit_cents once zeocore #170 (merged) is released.
P3: make setup still requires .env to exist.
