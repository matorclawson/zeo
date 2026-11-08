sow: rasa-bench AX offline controls (reply under the requester's SOW)
# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#24 at 4210eab43b355f8a8572e1ee3d9a6f25eb7a1ccc, and records review: rodriveracom/org-rasahq#70 at f2b871af6a39f130f2ad9740ac6ca9242a4b51b7

**Reviewed:** 2026-10-13 · **Verdicts:** #24 APPROVE (1 LOW, 3 info); #70 APPROVE, records only (0 findings, 3 info)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. Both live heads were checked unmerged (#24 by git fetch plus merge-base).

## #24
- One commit over main 335bffdd (the #23 merge), with #22's c0233eed an ancestor: 3 files, +494/−5. M tests/test_ax_pilot.py; A data/reports/voice-agent-ax/refusal-controls-v1/{verification.json, verify.log}.
- Nothing outside tests and evidence changed: no production code, schemas, plan, credential handling, numerical reports or package files.
- All 9 sha256 values in verification.json match the head blobs, and the log shows 174/688/1379 tests OK with every provider_requests count at 0. No secrets.
- **LOW 1 from #22 is closed.** deny_runtime_access swaps os.environ for a mapping that raises, and patches:
  - Path.read_text, read_bytes and open; builtins.open, io.open, os.getenv and os.open;
  - os.system and popen; subprocess Popen, run, call, check_call and check_output;
  - socket.socket, socketpair, create_connection and getaddrinfo; os fork, posix_spawn and exec*.
  - Both ax.main(['run']) and benchmark.py main(['ax','run']) exit 3 with ax-refusal/v1.
  - The six negative controls are real: without the guard, each probe returns or raises something other than AssertionError, so each fails if its patch is removed.
- **LOW 2 from #22 is closed.**
  - 12 unknown rows: held is 42.00 + 3 = 45.00, which isn't over the limit (admitted 12, campaign_upper '45.00').
  - RESERVE 3.51: 42.12 + 3 = 45.12 raises "Pilot campaign cap exceeded", the only refusing branch.
  - No live AX call: run returns 3 before any I/O.
- **LOW:** the guard signals by raising AssertionError, which is an Exception, so any `except Exception` hides a denied access. Python 3.14's _colorize._safe_getenv (reached via argparse) already does this on this route. Record each denied call and assert the list is empty after the route, or raise a BaseException subclass.
- **INFO:**
  - The argparse and terminal-size patches are test-only and scoped; "determinism" undersells their real purpose (keeping stdlib env reads off the guard).
  - The guard doesn't cover os.environb, os.stat/listdir/scandir, _io.FileIO, or importlib/runpy.
  - RESERVE (3.50) is still a separate constant from the plan's strings.

## #70
- One commit over main 90eea760, with approved #68's c5d2fad2 an ancestor: 2 files, +38/−1, `--check` clean.
- **Add-only:** a new evidence/ax-authority/operator-file-selection-20261013.json and three appended SOW sections. The only edited line is the frontmatter last_head_work_repo (c0233eed → 4210eab4).
- The merge claims (335bffdd #23, 98098451 #68) match main.
- **The #68 citation LOW is closed.** The JSON is labelled "Seat transcription of visible session content, not an independently authenticated transcript export". It carries the question item id and the exact reply, scoped "File selection only; not a new AX owner, licence, account or receiver-scope grant", and discloses that the item id isn't a user-message id.
- **The requirements are unchanged** (SOW L66 owner and receiver-scope confirmation, qualification, admission; L90).
- **Data:** the answer is the operator's own words; no customer data and no secrets. No deployment, live, account or paid-request claim.
- **INFO:**
  - The "make verify is waiting" paragraph sits above the later PASS paragraph (append-order history).
  - The Architect message and the Codex item can't be checked statically.
  - main gained #69 (a cache-findings handoff) after c5d2fad2 with no council record. It's outside this diff.
